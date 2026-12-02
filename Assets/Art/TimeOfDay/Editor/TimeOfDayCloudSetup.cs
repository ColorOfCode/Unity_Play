using System;
using System.IO;
using System.Linq;
using ObscuredByClouds.Gameplay;
using UDSUnity;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;
using Object = UnityEngine.Object;

namespace ObscuredByClouds.EditorTools
{
    [InitializeOnLoad]
    public static class TimeOfDayCloudSetup
    {
        public const string Root = "Assets/Art/TimeOfDay";
        public const string CloudPrefab = Root + "/Prefabs/TimeOfDay_VolumetricClouds.prefab";
        public const string DynamicCloudMaterial = Root + "/Materials/TimeOfDay_2DDynamicClouds.mat";
        const string SourceScene = "Assets/Art/VolumetricCloud/Scene VolumetricCloud.unity";
        const string Template = "Assets/Art/ObscuredByClouds/DayNight/Editor/TimeOfDay_PBR_Template.prefab";
        static TimeOfDayCloudSetup() { EditorApplication.update += Poll; }
        static void Poll()
        {
            if (EditorApplication.isCompiling || EditorApplication.isUpdating || EditorApplication.isPlayingOrWillChangePlaymode) return;
            string request = Root + "/InstallClouds.request";
            if (File.Exists(request))
            {
                AssetDatabase.DeleteAsset(request);
                try { InstallCurrentScene(); }
                catch (Exception e) { Directory.CreateDirectory(Root + "/Reports"); File.WriteAllText(Root + "/Reports/integration-error.txt", e.ToString()); Debug.LogException(e); }
            }
            request = Root + "/ValidateClouds.request";
            if (File.Exists(request)) { AssetDatabase.DeleteAsset(request); TimeOfDayCloudValidation.Run(); }
            request = Root + "/UpdateCloudAtmosphere.request";
            if (File.Exists(request)) { AssetDatabase.DeleteAsset(request); UpdateAtmosphere(); }
        }

        public static void UpdateAtmosphere()
        {
            var scene=SceneManager.GetActiveScene();
            var controller=scene.GetRootGameObjects().SelectMany(g=>g.GetComponentsInChildren<TimeOfDay>(true)).Single();
            EditorUtility.SetDirty(controller);controller.ApplyTimeOfDay();
            EditorSceneManager.MarkSceneDirty(scene);EditorSceneManager.SaveScene(scene);
            var template=PrefabUtility.LoadPrefabContents(Template);
            try{PrefabUtility.SaveAsPrefabAsset(template,Template);}
            finally{PrefabUtility.UnloadPrefabContents(template);}
            AssetDatabase.SaveAssets();
        }

        // Called by the actual one-click builder, including its existing-controller upgrade path.
        public static UDSVolumetricClouds AttachClouds(TimeOfDay controller, bool registerUndo)
        {
            if(!controller.HDRISkybox){
                if(registerUndo)Undo.RecordObject(controller,"配置 HDRI 天空");
                controller.HDRISkybox=AssetDatabase.LoadAssetAtPath<Material>("Assets/Art/ObscuredByClouds/Skybox_HDRI.mat");
                EditorUtility.SetDirty(controller);PrefabUtility.RecordPrefabInstancePropertyModifications(controller);
            }
            if (controller.VolumetricClouds) { Configure2DClouds(controller.VolumetricClouds,registerUndo); return controller.VolumetricClouds; }
            var prefab = AssetDatabase.LoadAssetAtPath<GameObject>(CloudPrefab);
            if (!prefab) throw new InvalidOperationException("Missing TimeOfDay volumetric cloud prefab: " + CloudPrefab);
            var root = (GameObject)PrefabUtility.InstantiatePrefab(prefab, controller.gameObject.scene);
            root.transform.SetParent(controller.transform, false);
            var clouds = root.GetComponent<UDSVolumetricClouds>();
            clouds.sun = controller.SunLight ? controller.SunLight.GetComponent<Light>() : null;
            controller.VolumetricClouds = clouds;
            clouds.enabled = false;
            Configure2DClouds(clouds,false);
            if (registerUndo) Undo.RegisterCreatedObjectUndo(root, "添加昼夜体积云");
            EditorUtility.SetDirty(controller);
            PrefabUtility.RecordPrefabInstancePropertyModifications(controller);
            PrefabUtility.RecordPrefabInstancePropertyModifications(clouds);
            return clouds;
        }

        public static bool Configure2DClouds(UDSVolumetricClouds clouds,bool registerUndo)
        {
            bool materialMissing=!clouds.dynamicCloudMaterial
                || clouds.dynamicCloudMaterial.shader.name=="VolumetricCloud/UDS 2D Dynamic Clouds URP";
            bool parametersMissing=clouds.cloud2DSourceParameters==null||clouds.cloud2DSourceParameters.Length==0;
            if(!materialMissing&&!parametersMissing)return false;
            if(registerUndo)Undo.RecordObject(clouds,"修复昼夜云模式切换");
            if(materialMissing)clouds.dynamicCloudMaterial=AssetDatabase.LoadAssetAtPath<Material>(DynamicCloudMaterial);
            if(parametersMissing)
            {
                var source=AssetDatabase.LoadAssetAtPath<GameObject>("Assets/Art/VolumetricCloud/Prefabs/UDS_CloudModes.prefab").GetComponent<UDSVolumetricClouds>();
                clouds.cloud2DSourceParameters=source.cloud2DSourceParameters.Select(p=>new UDSVolumetricClouds.SourceParameter
                    {sourceName=p.sourceName,shaderName=p.shaderName,size=p.size,value=p.value==null?null:(float[])p.value.Clone()}).ToArray();
            }
            EditorUtility.SetDirty(clouds);PrefabUtility.RecordPrefabInstancePropertyModifications(clouds);return true;
        }

        public static void InstallCurrentScene()
        {
            var scene = SceneManager.GetActiveScene();
            if (scene.path != Root + "/TimeOfDay Scene.unity") throw new InvalidOperationException("请先打开 TimeOfDay Scene 场景。");
            var controller = scene.GetRootGameObjects().SelectMany(g => g.GetComponentsInChildren<TimeOfDay>(true)).Single();
            Directory.CreateDirectory(Root + "/Prefabs"); Directory.CreateDirectory(Root + "/Materials"); Directory.CreateDirectory(Root + "/Reports");
            AssetDatabase.Refresh();
            var shader = AssetDatabase.LoadAssetAtPath<Shader>(Root + "/Shaders/TimeOfDayVolumetricClouds.shader");
            if (!shader) throw new InvalidOperationException("Missing TimeOfDay cloud shader.");
            string materialPath = Root + "/Materials/TimeOfDay_VolumetricClouds.mat";
            var material = AssetDatabase.LoadAssetAtPath<Material>(materialPath);
            if (!material)
            {
                var original = AssetDatabase.LoadAssetAtPath<Material>("Assets/Art/VolumetricCloud/Materials/UDS_DemoMap_VolumetricClouds.mat");
                material = new Material(original) { name = "TimeOfDay_VolumetricClouds" };
                material.shader = shader; AssetDatabase.CreateAsset(material, materialPath);
            }
            material.shader = shader;
            GameObject copy = null;
            Scene preview = default;
            try
            {
                preview = EditorSceneManager.OpenScene(SourceScene, OpenSceneMode.Additive);
                var original = preview.GetRootGameObjects().SelectMany(g => g.GetComponentsInChildren<UDSVolumetricClouds>(true)).Single();
                copy = new GameObject("Volumetric Clouds"); copy.SetActive(false);
                var clouds = copy.AddComponent<UDSVolumetricClouds>();
                EditorUtility.CopySerialized(original, clouds);
                clouds.cloudMaterial = material; clouds.sun = null; clouds.moon = null;
                clouds.skyMode = UDSVolumetricClouds.CloudMode.VolumetricClouds;
                clouds.showRuntimeModeSwitch = false;
                clouds.dynamicCloudMaterial=AssetDatabase.LoadAssetAtPath<Material>(DynamicCloudMaterial);
                Configure2DClouds(clouds,false);
                clouds.enabled = false;
                // Save an active cloud prefab without ever activating the temporary copy in the user's scene.
                copy.SetActive(true);
                PrefabUtility.SaveAsPrefabAsset(copy, CloudPrefab);
            }
            finally
            {
                if (copy) Object.DestroyImmediate(copy);
                if (preview.IsValid()) EditorSceneManager.CloseScene(preview, true);
                SceneManager.SetActiveScene(scene);
            }

            // Update the existing inactive one-click template without changing any of its daylight curves.
            var template = PrefabUtility.LoadPrefabContents(Template);
            try
            {
                var settings = template.GetComponent<TimeOfDay>();
                AttachClouds(settings, false);
                settings.VolumetricClouds.enabled = false;
                PrefabUtility.SaveAsPrefabAsset(template, Template);
            }
            finally { PrefabUtility.UnloadPrefabContents(template); }
            Undo.RecordObject(controller, "接入昼夜体积云");
            var currentClouds = AttachClouds(controller, true);
            currentClouds.enabled = false;
            controller.ApplyTimeOfDay();
            EditorUtility.SetDirty(material); EditorUtility.SetDirty(controller);
            PrefabUtility.RecordPrefabInstancePropertyModifications(currentClouds);
            AssetDatabase.SaveAssets(); EditorSceneManager.MarkSceneDirty(scene); EditorSceneManager.SaveScene(scene);
            Selection.activeGameObject = controller.gameObject;
            File.WriteAllText(Root + "/Reports/install.txt", "Installed dedicated TimeOfDay volumetric cloud instance and shader variant.\nSource=" + SourceScene + "\nSource cloud scripts, shaders, materials, scene and prefabs unchanged.\nExisting TimeOfDay curves, lights, fog, camera and water retained.\nUpdated inactive one-click template and existing-controller upgrade path.\n");
            TimeOfDayCloudValidation.Run();
        }
    }
}
