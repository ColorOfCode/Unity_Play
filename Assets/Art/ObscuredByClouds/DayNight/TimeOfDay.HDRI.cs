using UDSUnity;
using UnityEngine;
using UnityEngine.Rendering;

namespace ObscuredByClouds.Gameplay
{
    public sealed partial class TimeOfDay
    {
        public enum CloudSkyMode { VolumetricClouds, DynamicClouds2D, HDRI }
        [Header("HDRI 天空")]
        [Tooltip("HDRI 模式使用的天空材质。保留其贴图、旋转、基础色调和曝光，并叠加 Clouds Background Color / Brightness。")]
        public Material HDRISkybox;
        [SerializeField, HideInInspector] bool useHDRISky;
        Material hdriSource, hdriInstance;
        Shader hdriHorizonFogShader;

        public CloudSkyMode SelectedSkyMode => useHDRISky ? CloudSkyMode.HDRI
            : VolumetricClouds && VolumetricClouds.skyMode==UDSVolumetricClouds.CloudMode.DynamicClouds2D
                ? CloudSkyMode.DynamicClouds2D : CloudSkyMode.VolumetricClouds;

        public void SetCloudSkyMode(CloudSkyMode mode)
        {
            if(SelectedSkyMode==mode)return;
            useHDRISky=mode==CloudSkyMode.HDRI;
            if(!useHDRISky && VolumetricClouds)
                VolumetricClouds.SetCloudMode(mode==CloudSkyMode.DynamicClouds2D
                    ? UDSVolumetricClouds.CloudMode.DynamicClouds2D : UDSVolumetricClouds.CloudMode.VolumetricClouds);
            lastEnvironmentTime=float.NegativeInfinity;
            ApplyTimeOfDay();
        }

        Material ApplyHDRISky(Color color,float brightness)
        {
            if(!HDRISkybox)return SkyboxMaterial;
            if(!hdriInstance || hdriSource!=HDRISkybox)
            {
                ReleaseHDRISky(); hdriSource=HDRISkybox;
                hdriInstance=new Material(HDRISkybox){name=HDRISkybox.name+" (TimeOfDay)",hideFlags=HideFlags.HideAndDontSave};
            }
            hdriInstance.shader = HDRISkybox.shader;
            hdriInstance.CopyPropertiesFromMaterial(HDRISkybox);
            if(hdriInstance.HasProperty("_Tint"))
                hdriInstance.SetColor("_Tint",HDRISkybox.GetColor("_Tint")*color);
            if(hdriInstance.HasProperty("_Exposure"))
                hdriInstance.SetFloat("_Exposure",HDRISkybox.GetFloat("_Exposure")*Mathf.Max(0,brightness));
            if (Shader.GetGlobalFloat("_ObcTodWaterFogInfluence") > 0 && HDRISkybox.shader.name == "Skybox/Cubemap")
            {
                if (!hdriHorizonFogShader) hdriHorizonFogShader = Resources.Load<Shader>("TimeOfDayHDRISky");
                if (hdriHorizonFogShader) hdriInstance.shader = hdriHorizonFogShader;
            }
            return hdriInstance;
        }

        void ReleaseHDRISky()
        {
            if(hdriInstance && RenderSettings.skybox==hdriInstance)RenderSettings.skybox=SkyboxMaterial;
            CoreUtils.Destroy(hdriInstance);hdriInstance=null;hdriSource=null;
        }
    }
}
