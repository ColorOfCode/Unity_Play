using System;
using System.Collections.Generic;
using System.IO;
using ObscuredByClouds.Gameplay;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;
using Object = UnityEngine.Object;

namespace ObscuredByClouds.EditorTools
{
    /// <summary>Installs the saved ObscuredByClouds lighting configuration into the active scene.</summary>
    public static class TimeOfDayPbrSceneSetup
    {
        public const string MenuPath = "Tools/场景环境搭建/昼夜变换_PBR搭建";
        const string TemplateGuid = "bc2ea09cc38741eb87477e116f48b7a1";
        const string UndoLabel = "搭建昼夜变换 PBR 环境";

        [MenuItem(MenuPath, false, 2000)]
        static void SetupFromMenu()
        {
            try
            {
                bool created = TrySetupActiveScene(out var controller, out var message);
                if (controller)
                {
                    Selection.activeGameObject = controller.gameObject;
                    EditorGUIUtility.PingObject(controller);
                }
                EditorUtility.DisplayDialog(created ? "搭建完成" : "场景环境搭建", message, "确定");
            }
            catch (Exception exception)
            {
                Debug.LogException(exception);
                EditorUtility.DisplayDialog("搭建失败", "已撤回本次场景修改。\n" + exception.Message, "确定");
            }
        }

        // Kept separate from the dialog so automation can exercise the actual installation path.
        public static bool TrySetupActiveScene(out TimeOfDay controller, out string message)
        {
            controller = null;
            var scene = SceneManager.GetActiveScene();
            if (EditorApplication.isPlayingOrWillChangePlaymode)
            {
                message = "请先退出运行模式，再搭建昼夜环境。";
                return false;
            }
            if (PrefabStageUtility.GetCurrentPrefabStage() != null || !scene.IsValid()
                || !scene.isLoaded || EditorSceneManager.IsPreviewScene(scene))
            {
                message = "请在普通场景中执行搭建；当前处于预制体编辑或预览模式。";
                return false;
            }

            // Traverse only this scene, including disabled components and inactive child objects.
            var existing = FindInScene<TimeOfDay>(scene);
            if (existing.Count > 0)
            {
                controller = existing[0];
                if (!controller.VolumetricClouds)
                {
                    Undo.IncrementCurrentGroup();
                    int upgradeGroup = Undo.GetCurrentGroup();
                    Undo.SetCurrentGroupName(UndoLabel);
                    Undo.RecordObject(controller, UndoLabel);
                    TimeOfDayCloudSetup.AttachClouds(controller, true);
                    controller.ApplyTimeOfDay();
                    EditorSceneManager.MarkSceneDirty(scene);
                    Undo.CollapseUndoOperations(upgradeGroup);
                    message = "已为现有 TimeOfDay 补齐体积云；原有昼夜参数保持不变。请保存场景。";
                    return true;
                }
                message = "当前场景已有该环境（TimeOfDay），无需重复搭建。\n已为你选中现有组件。";
                return false;
            }
            for (int i = 0; i < SceneManager.sceneCount; i++)
            {
                var other = SceneManager.GetSceneAt(i);
                if (other == scene || !other.isLoaded) continue;
                foreach (var candidate in FindInScene<TimeOfDay>(other))
                {
                    if (!candidate.isActiveAndEnabled) continue;
                    message = "已加载场景「" + other.name + "」中已有启用的 TimeOfDay。\n"
                        + "请先卸载该场景或禁用其 TimeOfDay，再搭建，避免两套昼夜环境同时控制天空与光照。";
                    return false;
                }
            }

            string templatePath = AssetDatabase.GUIDToAssetPath(TemplateGuid);
            var template = AssetDatabase.LoadAssetAtPath<GameObject>(templatePath);
            var settings = template ? template.GetComponent<TimeOfDay>() : null;
            var sun = settings && settings.SunLight ? settings.SunLight.GetComponent<Light>() : null;
            if (!settings || !settings.enabled || template.activeSelf || !settings.SkyboxMaterial
                || !settings.SkyboxMaterial.shader || !settings.MoonTexture
                || !sun || sun.type != LightType.Directional || !sun.enabled
                || !sun.transform.IsChildOf(template.transform))
                throw new InvalidOperationException("昼夜环境模板或依赖资源缺失，请检查 TimeOfDay_PBR_Template.prefab。");

            string dayNightFolder = Path.GetDirectoryName(Path.GetDirectoryName(templatePath)).Replace('\\', '/');
            string outputFolder = dayNightFolder + "/Generated";
            string materialPath = null;
            Material skybox = null;
            GameObject root = null;
            Undo.IncrementCurrentGroup();
            int undoGroup = Undo.GetCurrentGroup();
            Undo.SetCurrentGroupName(UndoLabel);
            try
            {
                // RenderSettings is a scene-owned serialized object, so fog/sky/ambient changes undo together.
                Undo.RegisterCompleteObjectUndo(Unsupported.GetRenderSettings(), UndoLabel);
                if (!AssetDatabase.IsValidFolder(outputFolder))
                    AssetDatabase.CreateFolder(dayNightFolder, "Generated");
                string sceneName = string.IsNullOrEmpty(scene.name) ? "Untitled" : scene.name;
                foreach (char invalid in Path.GetInvalidFileNameChars()) sceneName = sceneName.Replace(invalid, '_');
                materialPath = AssetDatabase.GenerateUniqueAssetPath(outputFolder + "/Skybox_" + sceneName + ".mat");
                skybox = new Material(settings.SkyboxMaterial) { name = Path.GetFileNameWithoutExtension(materialPath) };
                AssetDatabase.CreateAsset(skybox, materialPath);

                // The template is intentionally inactive: ExecuteAlways must not touch its shared material.
                root = (GameObject)PrefabUtility.InstantiatePrefab(template, scene);
                PrefabUtility.UnpackPrefabInstance(root, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
                controller = root.GetComponent<TimeOfDay>();
                controller.SkyboxMaterial = skybox;
                root.name = "TimeOfDay";
                TimeOfDayCloudSetup.AttachClouds(controller, false);

                int replacedLights = 0;
                foreach (var light in FindInScene<Light>(scene))
                {
                    if (light.type != LightType.Directional || !light.enabled
                        || light.transform.IsChildOf(root.transform)) continue;
                    Undo.RegisterCompleteObjectUndo(light, UndoLabel);
                    light.enabled = false;
                    PrefabUtility.RecordPrefabInstancePropertyModifications(light);
                    replacedLights++;
                }

                // Match the source scene's fog distances; colors/ambient/reflection follow TimeOfDay's curves.
                RenderSettings.fog = true;
                RenderSettings.fogMode = FogMode.Linear;
                RenderSettings.fogDensity = .001f;
                RenderSettings.fogStartDistance = Mathf.Max(0, controller.FogStartDistance);
                RenderSettings.fogEndDistance = Mathf.Max(RenderSettings.fogStartDistance + .01f, controller.FogEndDistance);
                RenderSettings.ambientIntensity = 1f;
                root.SetActive(true);
                controller.ApplyTimeOfDay();
                // Register the fully configured hierarchy so Redo restores the material and enabled state.
                Undo.RegisterCreatedObjectUndo(root, UndoLabel);
                EditorUtility.SetDirty(skybox);
                AssetDatabase.SaveAssetIfDirty(skybox);
                EditorSceneManager.MarkSceneDirty(scene);
                Undo.CollapseUndoOperations(undoGroup);
                SceneView.RepaintAll();
                EditorApplication.QueuePlayerLoopUpdate();
                message = "已在当前场景搭建昼夜变换 PBR 环境。\n"
                    + "已复制原场景的天空、太阳/月光、环境光、雾色和间接光曲线。\n"
                    + "已使用体积云替换静态云；Clouds Background Color / Brightness 控制云的昼夜颜色和亮度。\n"
                    + "在 TimeOfDay 组件中调整 Timeline；勾选 Progress Time 可在运行时自动变化。\n"
                    + (replacedLights > 0 ? "已停用原场景的 " + replacedLights + " 盏平行光，避免重复照明。\n" : "")
                    + "场景已标记为修改，请保存。可使用 Ctrl+Z 撤销搭建。";
                return true;
            }
            catch
            {
                // Also handles failures before the created-object undo was registered.
                if (root) Object.DestroyImmediate(root);
                Undo.RevertAllDownToGroup(undoGroup);
                if (!string.IsNullOrEmpty(materialPath) && AssetDatabase.LoadAssetAtPath<Material>(materialPath))
                    AssetDatabase.DeleteAsset(materialPath);
                else if (skybox) Object.DestroyImmediate(skybox);
                controller = null;
                throw;
            }
        }

        static List<T> FindInScene<T>(Scene scene) where T : Component
        {
            var result = new List<T>();
            foreach (var root in scene.GetRootGameObjects())
                result.AddRange(root.GetComponentsInChildren<T>(true));
            return result;
        }
    }
}
