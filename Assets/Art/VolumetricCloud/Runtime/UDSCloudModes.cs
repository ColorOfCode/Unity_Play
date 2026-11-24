using System;
using UnityEngine;

namespace UDSUnity
{
    public sealed partial class UDSVolumetricClouds
    {
        public enum CloudMode { [InspectorName("Volumetric Clouds")] VolumetricClouds, [InspectorName("2D Dynamic Clouds")] DynamicClouds2D }
        [Header("Sky Mode")]
        public CloudMode skyMode=CloudMode.VolumetricClouds;
        public Material dynamicCloudMaterial;
        public SourceParameter[] cloud2DSourceParameters;
        [Header("Cloud Movement — shared by both modes")]
        [Tooltip("UE Cloud Speed. 0 freezes translation and time-driven formation changes.")]
        [Range(0,5)] public float cloudSpeed=0;
        [Tooltip("UE direction convention: 0 = Unity +Z, 90 = +X, 180 = -Z, 270 = -X.")]
        [Range(0,360)] public float cloudDirection=180;
        [Tooltip("Manual phase shifts the cloud position and formation, even while Cloud Speed is zero.")]
        public float cloudPhase=0;
        [Min(0)] public float formationChangeSpeed=.7f;
        public bool randomizeCloudFormationOnRun=true;
        [Tooltip("0 generates a new random formation each run; a nonzero seed makes it repeatable.")]
        public int cloudRandomSeed=0;
        public bool previewCloudMovementInEditor=true;
        public bool cloudsMoveWithTimeOfDay=false;
        [Min(0)] public float timeOfDayMovementMultiplier=1;
        [Tooltip("Optional external clock input. Update with SetTimeOfDayHours; this component does not advance the sun.")]
        [Range(0,24)] public float timeOfDayHours=9.6f;
        [Header("2D Dynamic Clouds")]
        [Min(0)] public float soften2DCloudLayer1=0;
        [Min(0)] public float soften2DCloudLayer2=0;
        [Min(0)] public float sharpen2DCloudOuterEdge=0;
        [Min(.01f)] public float cloud2DTiling=3.5f;
        public bool useSingle2DCloudLayer=false;
        [Range(0,1)] public float cloud2DHeight=.5f;
        [Min(0)] public float cloud2DOvercastTexture=2;
        [Min(0)] public float soften2DCloudHorizon=2;
        public Texture2D cloud2DFormationTexture;
        [Min(0)] public float cloud2DSunShaderIntensity=.35f;
        [Min(0)] public float cloud2DDirectionalLightingIntensity=3;
        [Min(0)] public float cloud2DSunHighlightRadiusScale=1;
        [Range(0,1)] public float cloud2DOpacity=1;
        [Min(0)] public float cloud2DHorizonDensityMultiplier=1.1f,cloud2DZenithDensityMultiplier=.9f;
        [Range(0,1)] public float cloud2DLatitudeGradientPosition=.25f;
        [Min(.01f)] public float cloud2DLatitudeGradientWidth=50;
        [Min(0)] public float cloud2DAroundSunDensityMultiplier=1,cloud2DAroundSunDensityExponent=25;
        [Min(0)] public float cloud2DAroundMoonDensityMultiplier=1,cloud2DAroundMoonDensityExponent=45;
        [Min(0)] public float cloud2DShadingOffset=1;
        public Light moon;
        public AnimationCurve cloud2DShineIntensityCurve=AnimationCurve.Linear(0,.25f,1,1);
        public AnimationCurve cloud2DSunHighlightIntensityCurve=AnimationCurve.Linear(0,50,1,50);
        public AnimationCurve cloud2DSunHighlightRadiusCurve=AnimationCurve.Linear(0,.0375f,1,.3f);
        [ColorUsage(false,true)] public Color cloud2DLightColor=new Color(.9f,.94f,1);
        [ColorUsage(false,true)] public Color cloud2DDarkColor=new Color(.24f,.30f,.42f);
        [Min(0)] public float cloud2DLightingExposure=2.5f;
        public bool showRuntimeModeSwitch=true;
        [HideInInspector] public int cloudModesVersion;

        double elapsedSeconds,formationClock,panX,panY,panZ;
        double randomX,randomY,randomFormation,clockDays;
        bool initializedMovement;
        float lastClockHours=9.6f;
        void InitializeMovement() {
            if(initializedMovement)return;
            initializedMovement=true;
            if(Application.isPlaying && randomizeCloudFormationOnRun) {
                var random=cloudRandomSeed==0?new System.Random():new System.Random(cloudRandomSeed);
                randomX=random.NextDouble()*10;randomY=random.NextDouble()*10;randomFormation=random.NextDouble()*1000;
            }
            lastClockHours=timeOfDayHours;
        }
        public void SetCloudMode(CloudMode mode) { skyMode=mode; }
        public void SetTimeOfDayHours(float hours) {
            hours=Mathf.Repeat(hours,24);
            if(hours-lastClockHours < -12)clockDays+=24;
            if(hours-lastClockHours > 12)clockDays-=24;
            timeOfDayHours=lastClockHours=hours;
        }
        public void AdvanceCloudMovement(double seconds) {
            if(seconds<=0 || double.IsNaN(seconds) || double.IsInfinity(seconds))return;
            elapsedSeconds+=seconds;
            double step=seconds*cloudSpeed;
            double radians=(cloudDirection-180)*Math.PI/180;
            panX+=Math.Cos(radians)*.02*step;panY+=Math.Sin(radians)*.02*step;
            panZ-=.25*.02*step;
            formationClock+=step;
        }
        public void SetPreviewTime(double seconds) {
            elapsedSeconds=formationClock=panX=panY=panZ=0;
            randomX=randomY=randomFormation=0;
            AdvanceCloudMovement(Math.Max(0,seconds));
        }
        double SharedPhase { get {return cloudPhase+(cloudsMoveWithTimeOfDay?((clockDays+timeOfDayHours)*100/25)*timeOfDayMovementMultiplier:0); } }
        internal float FormationOffset { get {return (float)(formationClock+SharedPhase+randomFormation); } }
        internal Vector4 MovementOffsetUE(float panScale) {
            double radians=(cloudDirection-180)*Math.PI/180,phase=SharedPhase;
            return new Vector4((float)((panX+randomX+Math.Cos(radians)*.02*phase)*panScale),(float)((panY+randomY+Math.Sin(radians)*.02*phase)*panScale),(float)((panZ-.25*.02*phase)*panScale),0);
        }
        public Vector4 NormalizedMovementState {get{return MovementOffsetUE(1);}}
        public double[] CaptureMovementState() {return new[]{elapsedSeconds,formationClock,panX,panY,panZ,randomX,randomY,randomFormation,clockDays,(double)lastClockHours};}
        public void RestoreMovementState(double[] s) {
            if(s==null || s.Length<10)return;
            elapsedSeconds=s[0];formationClock=s[1];panX=s[2];panY=s[3];panZ=s[4];randomX=s[5];randomY=s[6];randomFormation=s[7];clockDays=s[8];lastClockHours=(float)s[9];
        }
        internal Material SelectedCloudMaterial {get{return skyMode==CloudMode.DynamicClouds2D?dynamicCloudMaterial:cloudMaterial;}}
        float SourceFloat(string name,float fallback) {
            if(sourceParameters!=null)foreach(var p in sourceParameters)if(p.sourceName==name && p.value!=null && p.value.Length>0)return p.value[0];
            return fallback;
        }
        internal void Apply2D(Material mat,Camera camera) {
            if(cloud2DSourceParameters!=null)foreach(var p in cloud2DSourceParameters) {
                if(p.value==null || p.value.Length<4)continue;
                if(p.size==1)mat.SetFloat(p.shaderName,p.value[0]);
                else mat.SetVector(p.shaderName,new Vector4(p.value[0],p.value[1],p.value[2],p.value[3]));
            }
            Vector4 origin=Vector4.zero;
            if(sourceParameters!=null)foreach(var p in sourceParameters)if(p.sourceName=="Clouds Position" && p.value.Length>=4)origin=new Vector4(p.value[0],p.value[1],p.value[2],0)*(2565320.1f/(cloudScale*100));
            mat.SetVector("_C2CloudPosition",origin+MovementOffsetUE(2565320.1f));
            mat.SetFloat("_C2FormationTime",SourceFloat("Clouds B Time",0)+FormationOffset);
            mat.SetFloat("_C2_Clouds_B_Speed",formationChangeSpeed);
            mat.SetFloat("_C2_Cloud_Density",Mathf.Clamp(1.596f+(cloudCoverage-3.8f)*.3f,0,3));
            mat.SetFloat("_C2Coverage",cloudCoverage);
            mat.SetFloat("_C2_Cloud_Tiling",cloud2DTiling);
            mat.SetFloat("_C2_Cloud_Height",cloud2DHeight);
            mat.SetFloat("_C2_Soften_Cloud_Layer_1",1+soften2DCloudLayer1);
            mat.SetFloat("_C2_Soften_Cloud_Layer_2",1+soften2DCloudLayer2);
            mat.SetFloat("_C2_Cloud_Sharpness",1+sharpen2DCloudOuterEdge);
            mat.SetFloat("_C2SingleLayer",useSingle2DCloudLayer?1:0);
            mat.SetFloat("_C2OvercastTexture",cloud2DOvercastTexture);
            mat.SetFloat("_C2_Soften_Horizon",soften2DCloudHorizon);
            mat.SetFloat("_C2_Cloud_Opacity",cloud2DOpacity);
            mat.SetFloat("_C2_Horizon_Density_Multiplier",cloud2DHorizonDensityMultiplier);
            mat.SetFloat("_C2_Zenith_Density_Multiplier",cloud2DZenithDensityMultiplier);
            mat.SetFloat("_C2_Latitude_Gradient_Position",cloud2DLatitudeGradientPosition);
            mat.SetFloat("_C2_Latitude_Gradient_Width",100/Mathf.Max(.01f,cloud2DLatitudeGradientWidth));
            mat.SetFloat("_C2_Around_Sun_Density_Multiplier",cloud2DAroundSunDensityMultiplier);
            mat.SetFloat("_C2_Around_Sun_Density_Exponent",cloud2DAroundSunDensityExponent);
            mat.SetFloat("_C2_Around_Moon_Density_Multiplier",cloud2DAroundMoonDensityMultiplier);
            mat.SetFloat("_C2_Around_Moon_Density_Exponent",cloud2DAroundMoonDensityExponent);
            mat.SetFloat("_C2_2D_Clouds_Shading_Offset",-.028f*cloud2DShadingOffset);
            Vector3 sunForward=sun?sun.transform.forward:new Vector3(-.588f,-.701f,.405f);
            Vector3 moonForward=moon?moon.transform.forward:-sunForward;
            mat.SetVector("_C2SunVector",new Vector4(sunForward.z,sunForward.x,sunForward.y,0));
            mat.SetVector("_C2MoonVector",new Vector4(moonForward.z,moonForward.x,moonForward.y,0));
            mat.SetVector("_C2_Shading_Offset_Vector",new Vector4(sunForward.z,sunForward.x,sunForward.y,0));
            float curvePosition=Mathf.Clamp01(.5f-.5f*sunForward.y);
            mat.SetFloat("_C2_Shine_Intensity",cloud2DShineIntensityCurve.Evaluate(curvePosition));
            mat.SetFloat("_C2_Sun_Highlight_Intensity",cloud2DSunHighlightIntensityCurve.Evaluate(curvePosition));
            mat.SetFloat("_C2_Sun_Highlight_Radius",cloud2DSunHighlightRadiusCurve.Evaluate(curvePosition)*cloud2DSunHighlightRadiusScale);
            mat.SetFloat("_C2_Sun_Brightness",cloud2DSunShaderIntensity);
            mat.SetFloat("_C2_Sun_Lighting_Intensity",cloud2DDirectionalLightingIntensity);
            Color light=sun?sun.color.linear*sun.intensity:Color.white;
            mat.SetColor("_C2LightColor",cloud2DLightColor*light*cloud2DLightingExposure);
            mat.SetColor("_C2DarkColor",cloud2DDarkColor*cloud2DLightingExposure);
            if(cloud2DFormationTexture)mat.SetTexture("_CloudsBase",cloud2DFormationTexture);
            mat.SetVector("_UDSCamera",camera.transform.position);
        }
        void OnGUI() {
            if(!Application.isPlaying || !showRuntimeModeSwitch || Active!=this)return;
            GUILayout.BeginArea(new Rect(16,16,295,94),GUI.skin.box);
            GUILayout.Label("UDS Cloud Mode");GUILayout.BeginHorizontal();
            if(GUILayout.Toggle(skyMode==CloudMode.VolumetricClouds,"Volumetric Clouds",GUI.skin.button))skyMode=CloudMode.VolumetricClouds;
            if(GUILayout.Toggle(skyMode==CloudMode.DynamicClouds2D,"2D Dynamic Clouds",GUI.skin.button))skyMode=CloudMode.DynamicClouds2D;
            GUILayout.EndHorizontal();GUILayout.Label("Cloud Speed: "+cloudSpeed.ToString("0.00"));
            cloudSpeed=GUILayout.HorizontalSlider(cloudSpeed,0,3);GUILayout.EndArea();
        }
    }
}
