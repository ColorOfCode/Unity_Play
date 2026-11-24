using System;
using System.Collections.Generic;
using System.Reflection;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace UDSUnity
{
    [ExecuteAlways, DisallowMultipleComponent]
    [AddComponentMenu("Rendering/UDS Volumetric Clouds")]
    public sealed partial class UDSVolumetricClouds : MonoBehaviour
    {
        [Serializable] public class SourceParameter { public string sourceName, shaderName; public int size; public float[] value; }
        [Header("Migrated DemoMap resources")]
        public Material cloudMaterial;
        public Light sun;
        public SourceParameter[] sourceParameters;
        [Header("Cloud layer (meters)")]
        [Min(0)] public float bottomAltitude=600.9f;
        [Min(1)] public float layerHeight=700;
        [Range(0,10), Tooltip("UE Cloud Coverage, original DemoMap = 3.8")] public float cloudCoverage=3.8f;
        [Min(.01f)] public float cloudScale=12000;
        [Range(0,3)] public float densityMultiplier=1;
        [Range(0,3)] public float erosionMultiplier=1;
        [Range(0,3)] public float detailMultiplier=1;
        [Header("Cloud animation")]
        public bool animate=true;
        [HideInInspector]
        public Vector3 windVelocity=new Vector3(0,0,24);
        [HideInInspector]
        [Range(0,3)] public float evolutionSpeed=1;
        [Header("Lighting")]
        [Min(0)] public float lightIntensity=5;
        [Min(0)] public float ambientIntensity=4;
        [ColorUsage(false,true)] public Color topAmbient=new Color(.0386444f,.0582128f,.1019205f);
        [ColorUsage(false,true)] public Color bottomAmbient=new Color(.0257629f,.0388085f,.0679470f);
        [Range(0,1)] public float multipleScattering=.85f;
        [Header("Quality")]
        [Range(32,256)] public int raySteps=128;
        [Range(1,12)] public int shadowSteps=5;
        [Range(.25f,1)] public float resolutionScale=.5f;
        [Min(1000)] public float maxDistance=35000;
        [Min(1)] public float shadowDistance=156;
        public bool renderInSceneView=true;
        public double animationTime { get { return elapsedSeconds; } set { SetPreviewTime(value); } }
        double lastClock;
        readonly List<List<ScriptableRendererFeature>> attached=new List<List<ScriptableRendererFeature>>();
        UDSCloudRendererFeature liveFeature;
        static readonly FieldInfo Features=typeof(ScriptableRenderer).GetField("m_RendererFeatures",BindingFlags.Instance|BindingFlags.NonPublic);
        internal static UDSVolumetricClouds Active { get; private set; }
        void OnEnable() {
            Active=this;lastClock=Time.realtimeSinceStartupAsDouble;
            InitializeMovement();
            liveFeature=ScriptableObject.CreateInstance<UDSCloudRendererFeature>();
            liveFeature.hideFlags=HideFlags.HideAndDontSave;liveFeature.Create();
            RenderPipelineManager.beginCameraRendering+=BeforeCamera;
        }
        void BeforeCamera(ScriptableRenderContext context,Camera camera) { PrepareCamera(camera); }
        // URP 12 has no public API for adding a feature to an already-created renderer.
        // Only its live feature list is touched; no renderer asset or project setting is modified.
        public void PrepareCamera(Camera camera) {
            if(!isActiveAndEnabled || !liveFeature || !(GraphicsSettings.currentRenderPipeline is UniversalRenderPipelineAsset))return;
            if(Features==null) { Debug.LogError("UDS clouds require the URP 12 renderer feature list.",this);return; }
            var renderer=camera.GetUniversalAdditionalCameraData().scriptableRenderer;
            var list=Features.GetValue(renderer) as List<ScriptableRendererFeature>;
            if(list!=null && !list.Contains(liveFeature)) { list.Add(liveFeature);attached.Add(list); }
        }
        void Update() {
            double now=Time.realtimeSinceStartupAsDouble;
            if(animate && (Application.isPlaying || previewCloudMovementInEditor))AdvanceCloudMovement(Application.isPlaying?Time.deltaTime:Math.Max(0,now-lastClock));
            lastClock=now;
        }
        void OnDisable() {
            if(Active==this)Active=null;
            RenderPipelineManager.beginCameraRendering-=BeforeCamera;
            foreach(var list in attached)list.Remove(liveFeature);
            attached.Clear();
            if(liveFeature) { liveFeature.Dispose();CoreUtils.Destroy(liveFeature); }
        }
        internal void Apply(Material material, Camera camera) {
            if(sourceParameters!=null)foreach(var p in sourceParameters) {
                if(p.value==null || p.value.Length<4)continue;
                if(p.size==1)material.SetFloat(p.shaderName,p.value[0]);
                else material.SetVector(p.shaderName,new Vector4(p.value[0],p.value[1],p.value[2],p.value[3]));
            }
            Vector4 phase=material.GetVector("_UDS_Clouds_Position");
            phase+=MovementOffsetUE(cloudScale*100);
            material.SetVector("_UDS_Clouds_Position",phase);
            material.SetFloat("_UDS_Clouds_B_Time",material.GetFloat("_UDS_Clouds_B_Time")+FormationOffset);
            material.SetFloat("_UDS_Clouds_B_Speed",formationChangeSpeed);
            material.SetFloat("_UDS_Bottom_Altitude",bottomAltitude*100);
            material.SetFloat("_UDS_Top_Altitude",(bottomAltitude+layerHeight)*100);
            material.SetFloat("_UDS_Clouds_Scale",Mathf.Max(1,cloudScale)*100);
            material.SetFloat("_UDS_Cloud_Density",Mathf.Clamp(1.311f+(cloudCoverage-3.8f)*.3f,0,3));
            material.SetFloat("_UDS_3D_Erosion",1.2f*erosionMultiplier);
            material.SetFloat("_UDS_High_Frequency_Noise",.24f*detailMultiplier);
            material.SetVector("_UDSQuality",new Vector4(raySteps,shadowSteps,maxDistance,cloudCoverage<=0?0:densityMultiplier));
            material.SetVector("_UDSScattering",new Vector4(.85f,.4f,.65f,multipleScattering));
            material.SetFloat("_UDSShadowDistance",shadowDistance);
            material.SetFloat("_UDSLightIntensity",lightIntensity);
            material.SetFloat("_UDSAmbientIntensity",ambientIntensity);
            material.SetColor("_UDSTopAmbient",topAmbient);
            material.SetColor("_UDSBottomAmbient",bottomAmbient);
            material.SetVector("_UDSAlbedo",Vector3.one*.225f);
            material.SetVector("_UDSSunDirection",sun?-sun.transform.forward:new Vector3(.587785f,.700629f,-.404508f));
            material.SetColor("_UDSSunColor",sun?sun.color.linear*sun.intensity:Color.white);
            material.SetVector("_UDSCamera",camera.transform.position);
            material.SetMatrix("_UDSInverseVP",(GL.GetGPUProjectionMatrix(camera.projectionMatrix,true)*camera.worldToCameraMatrix).inverse);
        }
    }
}
