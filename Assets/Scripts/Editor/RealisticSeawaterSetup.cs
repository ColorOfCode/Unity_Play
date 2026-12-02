using System;
using System.Collections.Generic;
using System.IO;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;
using UnityEngine.SceneManagement;
using Object = UnityEngine.Object;

namespace Shuimian.Gameplay.Editor
{
    public static class RealisticSeawaterSetup
    {
        public const string MenuPath = "Tools/水环境搭建/写实水搭建";
        const string TemplateGuid = "dd1ef59a76c618947925868787233662";
        const string UndoLabel = "搭建写实水环境";

        // ReplaceMMOAoter has priority 2000; this group follows it in Tools.
        [MenuItem(MenuPath, false, 2001)]
        static void SetupMenu()
        {
            try
            {
                bool created = TrySetupActiveScene(out var water, out string message);
                if (water) { Selection.activeGameObject = water.gameObject; EditorGUIUtility.PingObject(water); }
                EditorUtility.DisplayDialog(created ? "写实水搭建完成" : "水环境搭建", message, "确定");
            }
            catch (Exception exception)
            {
                Debug.LogException(exception);
                EditorUtility.DisplayDialog("写实水搭建失败", "已撤销本次搭建。\n" + exception.Message, "确定");
            }
        }

        public static bool TrySetupActiveScene(out ShuimianWaterMesh water, out string message)
        {
            water = null;
            var scene = SceneManager.GetActiveScene();
            if (EditorApplication.isPlayingOrWillChangePlaymode || PrefabStageUtility.GetCurrentPrefabStage() != null
                || !scene.IsValid() || !scene.isLoaded || EditorSceneManager.IsPreviewScene(scene))
            {
                message = "请在普通场景的编辑模式中搭建写实水。";
                return false;
            }
            var existing = FindInScene<ShuimianWaterMesh>(scene);
            if (existing.Count > 0)
            {
                water = existing[0];
                message = "当前场景已有写实水环境，无需重复搭建。\n已选中现有水面。";
                return false;
            }
            var pipeline = QualitySettings.renderPipeline ? QualitySettings.renderPipeline : GraphicsSettings.renderPipelineAsset;
            if (!(pipeline is UniversalRenderPipelineAsset))
            {
                message = "当前写实水使用 URP，请先启用项目的 URP 渲染管线。";
                return false;
            }
            string templatePath = AssetDatabase.GUIDToAssetPath(TemplateGuid);
            var prefab = AssetDatabase.LoadAssetAtPath<GameObject>(templatePath);
            var settings = prefab ? prefab.GetComponent<ShuimianWaterMesh>() : null;
            if (!settings || !settings.enabled || !prefab.activeSelf || !settings.sourceMaterial || !settings.sourceMaterial.shader)
                throw new InvalidOperationException("Realistic seawater.prefab 或其水面材质缺失。");
            if (settings.enableWaves && (!settings.spectrumShader || !settings.fftShader || !settings.combineShader))
                throw new InvalidOperationException("FFT 波浪计算资源缺失。");
            if (settings.enableShipInteraction && !settings.shipWakeShader)
                throw new InvalidOperationException("船行波浪与尾迹计算资源缺失。");
            Material underwater = settings.underwaterMaterial ? settings.underwaterMaterial : Resources.Load<Material>("ShuimianUnderwater");
            if (settings.enableUnderwater && (!underwater || !underwater.shader
                || !Resources.Load<Shader>("UnderwaterMaskURP") || !Resources.Load<Shader>("UnderwaterEffectURP")))
                throw new InvalidOperationException("水下材质或水下遮罩/效果 Shader 缺失。");
            if (settings.enableMeshShoreline && !Resources.Load<Shader>("Shuimian/ShoreGeometryDepth"))
                throw new InvalidOperationException("模型岸线深度 Shader 缺失。");

            string folder = Path.GetDirectoryName(templatePath).Replace('\\', '/') + "/Generated";
            var createdAssets = new List<string>();
            GameObject staging = null, root = null;
            Undo.IncrementCurrentGroup();
            int group = Undo.GetCurrentGroup();
            Undo.SetCurrentGroupName(UndoLabel);
            try
            {
                if (!AssetDatabase.IsValidFolder(folder))
                    AssetDatabase.CreateFolder(Path.GetDirectoryName(folder).Replace('\\', '/'), "Generated");
                string sceneName = string.IsNullOrEmpty(scene.name) ? "Untitled" : scene.name;
                foreach (char invalid in Path.GetInvalidFileNameChars()) sceneName = sceneName.Replace(invalid, '_');
                var surfaceMaterial = CloneMaterial(settings.sourceMaterial, folder, "Realistic seawater_" + sceneName, createdAssets);
                var underwaterMaterial = underwater ? CloneMaterial(underwater, folder, "Realistic seawater_Underwater_" + sceneName, createdAssets) : null;
                staging = new GameObject("Realistic seawater setup staging") { hideFlags = HideFlags.HideAndDontSave };
                staging.SetActive(false);
                SceneManager.MoveGameObjectToScene(staging, scene);
                root = (GameObject)PrefabUtility.InstantiatePrefab(prefab, staging.transform);
                root.name = "Realistic seawater";
                water = root.GetComponent<ShuimianWaterMesh>();
                water.sourceMaterial = surfaceMaterial;
                water.underwaterMaterial = underwaterMaterial;
                PrefabUtility.RecordPrefabInstancePropertyModifications(water);
                root.transform.SetParent(null, false);
                Undo.RegisterCreatedObjectUndo(root, UndoLabel);

                int cameras = 0, ships = 0;
                foreach (var camera in FindInScene<Camera>(scene))
                {
                    if ((camera.gameObject.hideFlags & HideFlags.DontSave) != 0 || camera.cameraType != CameraType.Game) continue;
                    var data = camera.GetComponent<UniversalAdditionalCameraData>();
                    if (!data) data = Undo.AddComponent<UniversalAdditionalCameraData>(camera.gameObject);
                    if (data.renderType == CameraRenderType.Overlay) continue;
                    Undo.RecordObject(data, UndoLabel);
                    data.requiresDepthOption = CameraOverrideOption.On;
                    data.requiresColorOption = CameraOverrideOption.On;
                    RecordChange(data);
                    cameras++;
                }
                if (water.enableShipInteraction)
                foreach (var controller in FindInScene<ShipController>(scene))
                {
                    var floating = controller.GetComponent<ShuimianShipFloat>();
                    var wake = controller.GetComponent<ShuimianShipWake>();
                    if ((floating && floating.water && floating.water != water) || (wake && wake.water && wake.water != water)) continue;
                    if (!floating) floating = Undo.AddComponent<ShuimianShipFloat>(controller.gameObject);
                    if (!wake) wake = Undo.AddComponent<ShuimianShipWake>(controller.gameObject);
                    Undo.RecordObjects(new Object[] { floating, wake }, UndoLabel);
                    floating.water = water;
                    if (!floating.controller) floating.controller = controller;
                    wake.water = water;
                    if (!wake.controller) wake.controller = controller;
                    RecordChange(floating); RecordChange(wake);
                    ships++;
                }
                RecordChange(water);
                foreach (string path in createdAssets) AssetDatabase.SaveAssetIfDirty(AssetDatabase.LoadMainAssetAtPath(path));
                EditorSceneManager.MarkSceneDirty(scene);
                Undo.CollapseUndoOperations(group);
                message = "已生成 Realistic seawater 预制体实例，完整保留当前水面的参数及功能。\n"
                    + "已配置 " + cameras + " 个相机的深度/颜色输入，连接 " + ships + " 艘船的浮力与尾迹。\n"
                    + "水面和水下材质为当前场景独立副本。请保存场景；Ctrl+Z 可撤销搭建。";
                return true;
            }
            catch
            {
                Undo.RevertAllDownToGroup(group);
                if (root) Object.DestroyImmediate(root);
                foreach (string path in createdAssets) AssetDatabase.DeleteAsset(path);
                water = null;
                throw;
            }
            finally { if (staging) Object.DestroyImmediate(staging); }
        }

        static Material CloneMaterial(Material source, string folder, string name, List<string> created)
        {
            string path = AssetDatabase.GenerateUniqueAssetPath(folder + "/" + name + ".mat");
            var material = new Material(source) { name = Path.GetFileNameWithoutExtension(path) };
            AssetDatabase.CreateAsset(material, path);
            created.Add(path);
            return material;
        }
        static void RecordChange(Object target)
        {
            EditorUtility.SetDirty(target);
            if (PrefabUtility.IsPartOfPrefabInstance(target)) PrefabUtility.RecordPrefabInstancePropertyModifications(target);
        }
        static List<T> FindInScene<T>(Scene scene) where T : Component
        {
            var result = new List<T>();
            foreach (var root in scene.GetRootGameObjects()) result.AddRange(root.GetComponentsInChildren<T>(true));
            return result;
        }
    }
}
