using UDSUnity;
using System;
using System.Collections.Generic;
using System.Reflection;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace ObscuredByClouds.Gameplay
{
    public sealed partial class TimeOfDay
    {
        [Header("昼夜体积云实例")]
        [Tooltip("由昼夜搭建工具配置的独立实例；原 VolumetricCloud 场景、材质和脚本不受影响。云层高度、密度、运动与质量可在此子对象上调整。")]
        public UDSVolumetricClouds VolumetricClouds;
        [Header("体积云远景雾化")]
        [Range(0,1), Tooltip("云层随当前昼夜雾色渐隐的强度；0 关闭。不会改变地面雾的距离。")]
        public float CloudFogStrength = 1;
        [Min(1), Tooltip("云层通常在数千米外，因此对原雾距离使用独立倍率；越小，远云越早融入雾中。")]
        public float CloudFogDistanceScale = 65;
        [Min(100), Tooltip("低空雾随高度衰减的高度尺度（米）。高空俯视时不会将整个云层雾白。")]
        public float CloudFogHeight = 1800;
        [HideInInspector] public Transform CloudSeaSurface;
        double nextSeaSearch;

        static readonly int VolumeTint = Shader.PropertyToID("_ObcTodVolumeCloudTint");
        static readonly int VolumeBrightness = Shader.PropertyToID("_ObcTodVolumeCloudBrightness");
        static readonly int VolumeEnvironment = Shader.PropertyToID("_ObcTodVolumeCloudsEnabled");
        static readonly FieldInfo RendererFeatures = typeof(ScriptableRenderer).GetField("m_RendererFeatures", BindingFlags.Instance | BindingFlags.NonPublic);
        readonly List<List<ScriptableRendererFeature>> volumeRenderers = new List<List<ScriptableRendererFeature>>();
        TimeOfDayCloudRendererFeature volumeFeature;
        double lastVolumeClock;
        bool volumeClockInitialized;
        public bool HasVolumetricCloudRenderer => volumeFeature;

        void ApplyVolumetricClouds(Color color, float brightness, Light keyLight)
        {
            Shader.SetGlobalFloat(VolumeEnvironment,SelectedSkyMode==CloudSkyMode.HDRI || !VolumetricClouds ? 0 : 1);
            if (!VolumetricClouds) return;
            VolumetricClouds.sun = keyLight;
            // Source component supplies data only. TimeOfDay owns registration and movement.
            if (VolumetricClouds.enabled) VolumetricClouds.enabled = false;
            if (!volumeFeature)
            {
                volumeFeature = ScriptableObject.CreateInstance<TimeOfDayCloudRendererFeature>();
                volumeFeature.hideFlags = HideFlags.HideAndDontSave;
                volumeFeature.owner = this; volumeFeature.Create();
                RenderPipelineManager.beginCameraRendering -= PrepareVolumetricCamera;
                RenderPipelineManager.beginCameraRendering += PrepareVolumetricCamera;
            }
            double now = Application.IsPlaying(gameObject) ? Time.timeAsDouble : Time.realtimeSinceStartupAsDouble;
            if(!CloudSeaSurface && now>=nextSeaSearch) {
                nextSeaSearch=now+1;
                foreach(var water in UnityEngine.Object.FindObjectsOfType<Shuimian.Gameplay.ShuimianWaterMesh>())
                    if(water.isActiveAndEnabled && water.gameObject.scene==gameObject.scene){CloudSeaSurface=water.transform;break;}
            }
            if (!volumeClockInitialized)
            {
                volumeClockInitialized = true; lastVolumeClock = now;
                if (Application.IsPlaying(gameObject) && VolumetricClouds.randomizeCloudFormationOnRun)
                {
                    var random = VolumetricClouds.cloudRandomSeed == 0 ? new System.Random() : new System.Random(VolumetricClouds.cloudRandomSeed);
                    var state = VolumetricClouds.CaptureMovementState();
                    state[5] = random.NextDouble()*10; state[6] = random.NextDouble()*10; state[7] = random.NextDouble()*1000;
                    VolumetricClouds.RestoreMovementState(state);
                }
            }
            if (VolumetricClouds.animate && (Application.IsPlaying(gameObject) || VolumetricClouds.previewCloudMovementInEditor))
                VolumetricClouds.AdvanceCloudMovement(Math.Max(0, now-lastVolumeClock));
            lastVolumeClock = now;
            if (VolumetricClouds.cloudsMoveWithTimeOfDay)
                VolumetricClouds.SetTimeOfDayHours(Timeline);
            Color linear = color.linear;
            Shader.SetGlobalVector(VolumeTint, new Vector4(linear.r, linear.g, linear.b, 1));
            Shader.SetGlobalFloat(VolumeBrightness, Mathf.Max(0, brightness));
        }

        void DisableVolumetricClouds()
        {
            ReleaseHDRISky();
            Shader.SetGlobalFloat(VolumeEnvironment, 0);
            RenderPipelineManager.beginCameraRendering -= PrepareVolumetricCamera;
            foreach (var list in volumeRenderers) list.Remove(volumeFeature);
            volumeRenderers.Clear();
            if (volumeFeature) { volumeFeature.Dispose(); CoreUtils.Destroy(volumeFeature); }
            volumeFeature = null; volumeClockInitialized = false;
            if (VolumetricClouds && VolumetricClouds.transform.IsChildOf(transform))
                VolumetricClouds.enabled = false;
        }

        // The source component is disabled because TimeOfDay owns rendering.
        // Honor its existing optional runtime switch without enabling a second renderer.
        void OnGUI()
        {
            if (!Application.IsPlaying(gameObject) || !isActiveAndEnabled || !VolumetricClouds
                || !VolumetricClouds.showRuntimeModeSwitch) return;
            GUILayout.BeginArea(new Rect(16,16,420,94),GUI.skin.box);
            GUILayout.Label("UDS Cloud Mode"); GUILayout.BeginHorizontal();
            if (GUILayout.Toggle(SelectedSkyMode==CloudSkyMode.VolumetricClouds,"Volumetric Clouds",GUI.skin.button))
                SetCloudSkyMode(CloudSkyMode.VolumetricClouds);
            if (GUILayout.Toggle(SelectedSkyMode==CloudSkyMode.DynamicClouds2D,"2D Dynamic Clouds",GUI.skin.button))
                SetCloudSkyMode(CloudSkyMode.DynamicClouds2D);
            if (GUILayout.Toggle(SelectedSkyMode==CloudSkyMode.HDRI,"HDRI",GUI.skin.button))SetCloudSkyMode(CloudSkyMode.HDRI);
            GUILayout.EndHorizontal();
            GUILayout.EndArea();
        }

        void PrepareVolumetricCamera(ScriptableRenderContext context, Camera camera) { PrepareVolumetricCamera(camera); }
        public void PrepareVolumetricCamera(Camera camera)
        {
            if (!this || !isActiveAndEnabled || !volumeFeature || !VolumetricClouds
                || !(GraphicsSettings.currentRenderPipeline is UniversalRenderPipelineAsset) || RendererFeatures == null) return;
            var renderer = camera.GetUniversalAdditionalCameraData().scriptableRenderer;
            var features = RendererFeatures.GetValue(renderer) as List<ScriptableRendererFeature>;
            if (features != null && !features.Contains(volumeFeature)) { features.Add(volumeFeature); volumeRenderers.Add(features); }
        }
    }
}
