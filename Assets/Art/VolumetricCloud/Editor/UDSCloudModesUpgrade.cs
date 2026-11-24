using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using UnityEngine;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;
using Object=UnityEngine.Object;

namespace UDSUnity.Editor
{
    [InitializeOnLoad]
    public static class UDSCloudModesUpgrade
    {
        const string Root="Assets/Art/VolumetricCloud";
        static bool capturing;
        [Serializable] class Parameters {public UDSVolumetricClouds.SourceParameter[] items;}
        [Serializable] class CurveSamples {public float[] samples;}
        [Serializable] class Curves {public CurveSamples Shine_Intensity,Sun_Highlight_Intensity,Sun_Highlight_Radius;}
        static UDSCloudModesUpgrade() {EditorApplication.update+=Poll;}
        static void Poll() {
            if(EditorApplication.isCompiling || EditorApplication.isUpdating || EditorApplication.isPlayingOrWillChangePlaymode)return;
            string path=Root+"/Source/UpgradeModes.request";
            if(File.Exists(path)) {
                AssetDatabase.DeleteAsset(path);
                try {Upgrade();}catch(Exception e){File.WriteAllText(Root+"/Reports/cloud-modes-error.txt",e.ToString());Debug.LogException(e);}
            }
            path=Root+"/Source/ValidateModes.request";
            if(File.Exists(path) && !capturing) {AssetDatabase.DeleteAsset(path);Validate();}
        }
        static Texture2D Import2D(string name) {
            string path=Root+"/Textures/"+name+".asset";
            var texture=AssetDatabase.LoadAssetAtPath<Texture2D>(path);if(texture)return texture;
            byte[] bytes=File.ReadAllBytes(Root+"/Source/"+name+".dds.bytes");
            int h=BitConverter.ToInt32(bytes,12),w=BitConverter.ToInt32(bytes,16),format=BitConverter.ToInt32(bytes,128);
            if(format!=87 && format!=91 && format!=61)throw new Exception("Unexpected source texture format "+format);
            byte[] raw=new byte[bytes.Length-148];Buffer.BlockCopy(bytes,148,raw,0,raw.Length);
            if(format!=61)for(int i=0;i<raw.Length;i+=4){byte b=raw[i];raw[i]=raw[i+2];raw[i+2]=b;}
            texture=new Texture2D(w,h,format==61?TextureFormat.R8:TextureFormat.RGBA32,true,format!=91){name=name,wrapMode=TextureWrapMode.Repeat,filterMode=FilterMode.Trilinear};
            texture.SetPixelData(raw,0);texture.Apply(true,true);AssetDatabase.CreateAsset(texture,path);return texture;
        }
        static AnimationCurve Curve(float[] samples) {
            if(samples==null || samples.Length<2)throw new Exception("Missing source curve samples.");
            int n=samples.Length;var keys=new Keyframe[n];
            for(int i=0;i<n;i++) {
                float slope=i==0?(samples[1]-samples[0])*(n-1):i==n-1?(samples[i]-samples[i-1])*(n-1):(samples[i+1]-samples[i-1])*(n-1)*.5f;
                keys[i]=new Keyframe((float)i/(n-1),samples[i],slope,slope);
            }
            return new AnimationCurve(keys){preWrapMode=WrapMode.ClampForever,postWrapMode=WrapMode.ClampForever};
        }
        [MenuItem("Tools/Volumetric Clouds/Upgrade 2D Clouds and Movement")]
        public static void Upgrade() {
            var scene=EditorSceneManager.GetActiveScene();
            if(scene.path!=Root+"/Scene VolumetricCloud.unity")throw new Exception("Open Scene VolumetricCloud before upgrading.");
            var c=scene.GetRootGameObjects().SelectMany(g=>g.GetComponentsInChildren<UDSVolumetricClouds>(true)).Single();
            Directory.CreateDirectory(Root+"/Reports");
            var shader=AssetDatabase.LoadAssetAtPath<Shader>(Root+"/Shaders/UDS2DDynamicClouds.shader");
            if(!shader)throw new Exception("Missing 2D cloud shader.");
            string matPath=Root+"/Materials/UDS_DemoMap_2DDynamicClouds.mat";
            var material=AssetDatabase.LoadAssetAtPath<Material>(matPath);
            if(!material){material=new Material(shader){name="UDS_DemoMap_2DDynamicClouds"};AssetDatabase.CreateAsset(material,matPath);}
            material.shader=shader;
            material.SetTexture("_CloudsBase",Import2D("clouds_diverse"));
            material.SetTexture("_OvercastNoise",Import2D("CloudsTurbulence"));
            Undo.RecordObject(c,"Add 2D cloud mode and shared movement");
            c.dynamicCloudMaterial=material;
            c.cloud2DFormationTexture=material.GetTexture("_CloudsBase") as Texture2D;
            c.cloud2DSourceParameters=JsonUtility.FromJson<Parameters>(File.ReadAllText(Root+"/Source/Cloud2DUniforms.json")).items;
            if(c.cloudModesVersion<1) {
                c.cloudSpeed=0;c.cloudDirection=180;c.cloudPhase=0;c.formationChangeSpeed=.7f;
                c.skyMode=UDSVolumetricClouds.CloudMode.DynamicClouds2D;
                var curves=JsonUtility.FromJson<Curves>(File.ReadAllText(Root+"/Source/Cloud2DCurves.json"));
                c.cloud2DShineIntensityCurve=Curve(curves.Shine_Intensity.samples);
                c.cloud2DSunHighlightIntensityCurve=Curve(curves.Sun_Highlight_Intensity.samples);
                c.cloud2DSunHighlightRadiusCurve=Curve(curves.Sun_Highlight_Radius.samples);
                c.cloudModesVersion=1;
            }
            if(c.cloudModesVersion<2) {c.cloud2DLightingExposure=2.5f;c.cloudModesVersion=2;}
            if(c.cloudModesVersion<3) {c.cloudRandomSeed=0;c.cloudModesVersion=3;}
            EditorUtility.SetDirty(material);EditorUtility.SetDirty(c);
            EditorSceneManager.MarkSceneDirty(scene);EditorSceneManager.SaveScene(scene);
            PrefabUtility.SaveAsPrefabAsset(c.gameObject,Root+"/Prefabs/UDS_VolumetricClouds.prefab");
            PrefabUtility.SaveAsPrefabAsset(c.gameObject,Root+"/Prefabs/UDS_CloudModes.prefab");
            AssetDatabase.SaveAssets();Selection.objects=new Object[]{c.gameObject};ActiveEditorTracker.sharedTracker.ForceRebuild();
            var editor=UnityEditor.Editor.CreateEditor(c);
            File.WriteAllText(Root+"/Reports/cloud-modes-inspector.txt","Editor="+editor.GetType().FullName+"\nSelection="+Selection.objects.Length+"\nCustomInspector="+typeof(UDSCloudModesInspector).AssemblyQualifiedName);
            Object.DestroyImmediate(editor);
            File.WriteAllText(Root+"/Reports/cloud-modes-install.txt","2D Dynamic Clouds + shared Cloud Movement\nScene="+scene.path+"\nPreserved existing camera, sun, volume density, lighting and quality settings.\nInitial shared movement matches supplied UE settings: speed=0, direction=180, phase=0, formation=0.7.\n");
            Debug.Log("CODEX_CLOUD_MODES_UPGRADED");Validate();
        }
        [MenuItem("Tools/Volumetric Clouds/Validate Both Modes and Movement")]
        public static void Validate() {
            if(capturing)return;capturing=true;
            RenderPipelineManager.beginFrameRendering+=Capture;
            EditorApplication.QueuePlayerLoopUpdate();SceneView.RepaintAll();
        }
        static int Changed(Color[] a,Color[] b,float threshold=.03f) {
            int n=0;for(int i=0;i<a.Length;i++)if(Mathf.Abs(a[i].r-b[i].r)+Mathf.Abs(a[i].g-b[i].g)+Mathf.Abs(a[i].b-b[i].b)>threshold)n++;return n;
        }
        static void Capture(ScriptableRenderContext context,Camera[] cameras) {
            RenderPipelineManager.beginFrameRendering-=Capture;
            var c=Object.FindObjectOfType<UDSVolumetricClouds>();var oldRT=RenderTexture.active;
            Camera camera=null;RenderTexture rt=null;GameObject blocker=null;Material blockerMat=null;
            string serialized=null;double[] motion=null;
            try {
                if(!c || !Camera.main)throw new Exception("Expected a cloud controller and Main Camera.");
                serialized=JsonUtility.ToJson(c);motion=c.CaptureMovementState();
                c.animate=false;c.randomizeCloudFormationOnRun=false;c.cloudPhase=0;c.cloudDirection=180;c.formationChangeSpeed=.7f;c.cloudSpeed=0;
                var source=Camera.main;var go=new GameObject("Cloud Modes Validation Camera"){hideFlags=HideFlags.HideAndDontSave};camera=go.AddComponent<Camera>();
                camera.CopyFrom(source);camera.transform.SetPositionAndRotation(source.transform.position,source.transform.rotation);camera.enabled=false;
                rt=new RenderTexture(960,540,24,RenderTextureFormat.ARGBHalf);rt.Create();camera.targetTexture=rt;c.PrepareCamera(camera);
                var images=new Dictionary<string,Color[]>();
                Action<string> render=name=>{
                    UniversalRenderPipeline.RenderSingleCamera(context,camera);context.Submit();RenderTexture.active=rt;
                    var image=new Texture2D(rt.width,rt.height,TextureFormat.RGB24,false,false);image.ReadPixels(new Rect(0,0,rt.width,rt.height),0,0);image.Apply();RenderTexture.active=oldRT;
                    images[name]=image.GetPixels();File.WriteAllBytes(Root+"/Reports/"+name+".png",image.EncodeToPNG());Object.DestroyImmediate(image);
                };
                var report=new List<string>();bool passed=true;
                foreach(var mode in new[]{UDSVolumetricClouds.CloudMode.DynamicClouds2D,UDSVolumetricClouds.CloudMode.VolumetricClouds}) {
                    string prefix=mode==UDSVolumetricClouds.CloudMode.DynamicClouds2D?"2D":"Volume";
                    c.skyMode=mode;c.cloudSpeed=0;c.cloudPhase=0;c.formationChangeSpeed=.7f;c.SetPreviewTime(0);render(prefix+"_Default");
                    c.SetPreviewTime(60);render(prefix+"_SpeedZero_60s");
                    int frozen=Changed(images[prefix+"_Default"],images[prefix+"_SpeedZero_60s"]);report.Add(prefix+" speedZeroChangedPixels="+frozen);passed &= frozen==0;
                    c.cloudSpeed=.35f;c.SetPreviewTime(60);render(prefix+"_Wind_60s");
                    int wind=Changed(images[prefix+"_Default"],images[prefix+"_Wind_60s"]);report.Add(prefix+" windChangedPixels="+wind);passed &= wind>500;
                    c.cloudSpeed=0;c.SetPreviewTime(0);c.cloudPhase=30;render(prefix+"_Phase30");
                    int phase=Changed(images[prefix+"_Default"],images[prefix+"_Phase30"]);report.Add(prefix+" phaseChangedPixels="+phase);passed &= phase>500;
                    c.cloudPhase=0;c.formationChangeSpeed=0;render(prefix+"_FormationZero");
                    int formation=Changed(images[prefix+"_Default"],images[prefix+"_FormationZero"]);report.Add(prefix+" formationChangedPixels="+formation);passed &= formation>500;
                    c.formationChangeSpeed=.7f;
                }
                c.skyMode=UDSVolumetricClouds.CloudMode.DynamicClouds2D;c.cloudPhase=0;c.cloudSpeed=0;c.SetPreviewTime(0);
                c.useSingle2DCloudLayer=true;render("2D_SingleLayer");c.useSingle2DCloudLayer=false;
                int single=Changed(images["2D_Default"],images["2D_SingleLayer"]);report.Add("2D singleLayerChangedPixels="+single);passed &= single>100;
                float coverage=c.cloudCoverage;c.cloudCoverage=0;render("2D_Clear");c.cloudCoverage=coverage;
                int visible=Changed(images["2D_Default"],images["2D_Clear"]);report.Add("2D cloudPixels="+visible);passed &= visible>500;
                blocker=GameObject.CreatePrimitive(PrimitiveType.Cube);blocker.hideFlags=HideFlags.HideAndDontSave;blocker.transform.position=source.transform.position+source.transform.forward*20;blocker.transform.localScale=Vector3.one*8;
                blockerMat=new Material(Shader.Find("Universal Render Pipeline/Unlit"));blockerMat.SetColor("_BaseColor",new Color(.8f,.08f,.03f));blocker.GetComponent<Renderer>().sharedMaterial=blockerMat;
                render("2D_Depth");c.cloudCoverage=0;render("2D_Depth_Clear");c.cloudCoverage=coverage;
                float depthError=0;for(int y=260;y<280;y++)for(int x=470;x<490;x++){int i=y*960+x;depthError=Mathf.Max(depthError,Mathf.Abs(images["2D_Depth"][i].r-images["2D_Depth_Clear"][i].r));}
                report.Add("2D foregroundDepthError="+depthError);passed &= depthError<.01f;
                c.cloudSpeed=1;c.cloudDirection=180;c.SetPreviewTime(10);Vector4 p1=c.NormalizedMovementState;
                c.cloudSpeed=2;c.SetPreviewTime(10);Vector4 p2=c.NormalizedMovementState;
                float ratioError=(p2-p1*2).magnitude;passed &= ratioError<.00001f;report.Add("motion speedRatioError="+ratioError);
                c.cloudSpeed=1;c.cloudDirection=0;c.SetPreviewTime(10);Vector4 reverse=c.NormalizedMovementState;
                float oppositeError=new Vector2(p1.x+reverse.x,p1.y+reverse.y).magnitude;passed &= oppositeError<.00001f;report.Add("motion directionOppositeError="+oppositeError);
                c.skyMode=UDSVolumetricClouds.CloudMode.VolumetricClouds;Vector4 before=c.NormalizedMovementState;c.skyMode=UDSVolumetricClouds.CloudMode.DynamicClouds2D;float switchError=(c.NormalizedMovementState-before).magnitude;
                passed &= switchError==0;report.Add("motion modeSwitchStateError="+switchError);
                c.cloudSpeed=0;c.cloudPhase=0;c.cloudDirection=180;c.SetPreviewTime(0);c.cloudsMoveWithTimeOfDay=true;c.timeOfDayHours=6;
                Vector4 clock6=c.NormalizedMovementState;c.timeOfDayHours=7;Vector4 clock7=c.NormalizedMovementState;
                float clockError=Mathf.Abs((clock7-clock6).x-.08f);passed &= clockError<.00001f;report.Add("motion timeOfDayPhaseError="+clockError);
                foreach(var shader in new[]{c.dynamicCloudMaterial.shader,c.cloudMaterial.shader}) {
                    var messages=ShaderUtil.GetShaderMessages(shader);int errors=messages.Count(m=>m.severity.ToString()=="Error");
                    report.Add(shader.name+" supported="+shader.isSupported+" errors="+errors);passed &= shader.isSupported && errors==0;
                    foreach(var m in messages)report.Add(m.severity+": "+m.message+" "+m.file+":"+m.line);
                }
                report.Insert(0,"passed="+passed);File.WriteAllText(Root+"/Reports/cloud-modes-validation.txt",string.Join("\n",report));Debug.Log("CODEX_CLOUD_MODES_VALIDATED "+passed);
            }catch(Exception e){File.WriteAllText(Root+"/Reports/cloud-modes-error.txt",e.ToString());Debug.LogException(e);}
            finally {
                if(c && serialized!=null){JsonUtility.FromJsonOverwrite(serialized,c);c.RestoreMovementState(motion);}
                RenderTexture.active=oldRT;if(camera){camera.targetTexture=null;Object.DestroyImmediate(camera.gameObject);}if(rt){rt.Release();Object.DestroyImmediate(rt);}if(blocker)Object.DestroyImmediate(blocker);if(blockerMat)Object.DestroyImmediate(blockerMat);
                if(c) {EditorUtility.SetDirty(c);EditorSceneManager.SaveScene(c.gameObject.scene);}
                capturing=false;AssetDatabase.Refresh();
            }
        }
    }
}
