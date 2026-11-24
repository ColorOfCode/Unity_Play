using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;
using Object=UnityEngine.Object;

namespace UDSUnity.Editor
{
    [InitializeOnLoad]
    public static class UDSCloudMigration
    {
        const string Root="Assets/Art/VolumetricCloud";
        const string ScenePath=Root+"/Scene VolumetricCloud.unity";
        static bool capturing;
        [Serializable] class Parameters { public UDSVolumetricClouds.SourceParameter[] items; }
        static UDSCloudMigration() { EditorApplication.update+=Poll; }
        static void Poll() {
            if(EditorApplication.isCompiling || EditorApplication.isUpdating || EditorApplication.isPlayingOrWillChangePlaymode)return;
            string request=Root+"/Source/Install.request";
            if(File.Exists(request)) {
                AssetDatabase.DeleteAsset(request);
                try { Install(); }
                catch(Exception e) { File.WriteAllText(Root+"/Reports/install-error.txt",e.ToString());Debug.LogException(e); }
            }
            string check=Root+"/Source/Validate.request";
            if(File.Exists(check) && !capturing) { AssetDatabase.DeleteAsset(check); Validate(); }
        }
        static T Save<T>(T asset,string path) where T:Object {
            var old=AssetDatabase.LoadAssetAtPath<T>(path);
            if(old) { EditorUtility.CopySerialized(asset,old);Object.DestroyImmediate(asset);return old; }
            AssetDatabase.CreateAsset(asset,path);return asset;
        }
        static Texture ImportTexture(string name,bool volume) {
            string path=Root+"/Textures/"+name+".asset";
            var existing=AssetDatabase.LoadAssetAtPath<Texture>(path);
            if(existing)return existing;
            byte[] dds=File.ReadAllBytes(Root+"/Source/"+name+".dds.bytes");
            if(BitConverter.ToUInt32(dds,0)!=0x20534444 || BitConverter.ToUInt32(dds,84)!=0x30315844)throw new Exception("Expected DX10 DDS: "+name);
            int height=BitConverter.ToInt32(dds,12),width=BitConverter.ToInt32(dds,16),depth=Math.Max(1,BitConverter.ToInt32(dds,24));
            int format=BitConverter.ToInt32(dds,128);
            TextureFormat unityFormat;
            if(format==87 || format==91)unityFormat=TextureFormat.RGBA32;
            else if(format==61)unityFormat=TextureFormat.R8;
            else if(format==10)unityFormat=TextureFormat.RGBAHalf;
            else throw new Exception("Unsupported DDS format "+format);
            byte[] raw=new byte[dds.Length-148];Buffer.BlockCopy(dds,148,raw,0,raw.Length);
            if(format==87 || format==91)for(int i=0;i<raw.Length;i+=4) { byte b=raw[i];raw[i]=raw[i+2];raw[i+2]=b; }
            Texture result;
            if(volume) {
                var t=new Texture3D(width,height,depth,unityFormat,true);
                t.SetPixelData(raw,0);t.Apply(true,true);result=t;
            } else {
                var t=new Texture2D(width,height,unityFormat,false,true);
                t.LoadRawTextureData(raw);t.Apply(false,true);result=t;
            }
            result.name=name;
            result.wrapMode=name=="Cloud_Profile" || name=="CloudLayersMap" || name=="CloudPaintTarget"?TextureWrapMode.Clamp:TextureWrapMode.Repeat;
            result.filterMode=volume?FilterMode.Trilinear:FilterMode.Bilinear;
            return Save(result,path);
        }
        [MenuItem("Tools/Volumetric Clouds/Install DemoMap migration")]
        public static void Install() {
            var scene=EditorSceneManager.GetActiveScene();
            if(scene.path!=ScenePath)throw new Exception("Open "+ScenePath+" before installing. No other scene will be edited.");
            if(scene.isDirty)throw new Exception("The target scene has unsaved changes. Save them before installation.");
            foreach(string f in new[]{"Textures","Materials","Settings","Prefabs","Reports"})Directory.CreateDirectory(Root+"/"+f);
            AssetDatabase.Refresh();
            var shader=AssetDatabase.LoadAssetAtPath<Shader>(Root+"/Shaders/UDSVolumetricClouds.shader");
            if(!shader)throw new Exception("Cloud shader unavailable.");
            var mat=new Material(shader) {name="UDS_DemoMap_VolumetricClouds"};
            mat.SetTexture("_Formation",ImportTexture("FormationVolume",true));
            mat.SetTexture("_DetailNoise",ImportTexture("3D_Cells_64",true));
            mat.SetTexture("_CloudProfile",ImportTexture("Cloud_Profile",false));
            mat.SetTexture("_LayerMap",ImportTexture("CloudLayersMap",false));
            mat.SetTexture("_CloudPaint",ImportTexture("CloudPaintTarget",false));
            mat=Save(mat,Root+"/Materials/UDS_DemoMap_VolumetricClouds.mat");
            var original=GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;
            if(!original)throw new Exception("The project must use URP 12.");
            var root=scene.GetRootGameObjects().FirstOrDefault(g=>g.name=="Ultra Dynamic Sky - Volumetric Clouds");
            if(!root)root=new GameObject("Ultra Dynamic Sky - Volumetric Clouds");
            var clouds=root.GetComponent<UDSVolumetricClouds>();if(!clouds)clouds=root.AddComponent<UDSVolumetricClouds>();
            clouds.cloudMaterial=mat;
            clouds.sourceParameters=JsonUtility.FromJson<Parameters>(File.ReadAllText(Root+"/Source/Uniforms.json")).items;
            clouds.sun=Object.FindObjectsOfType<Light>().FirstOrDefault(l=>l.gameObject.scene==scene && l.type==LightType.Directional);
            if(clouds.sun) {
                clouds.sun.transform.rotation=Quaternion.LookRotation(new Vector3(-.587785f,-.700629f,.404508f));
                clouds.sun.intensity=1;clouds.sun.color=new Color(1,.97f,.91f);RenderSettings.sun=clouds.sun;
            }
            var camera=scene.GetRootGameObjects().SelectMany(g=>g.GetComponentsInChildren<Camera>()).FirstOrDefault(c=>c.CompareTag("MainCamera"));
            if(camera) {
                camera.transform.position=new Vector3(6.578032f,1.727175f,3.20252f);
                camera.transform.rotation=Quaternion.Euler(-19.868424f,16.04143f,0);
                camera.farClipPlane=100000;camera.clearFlags=CameraClearFlags.Skybox;
            }
            // A simple cloud-free backdrop lets the migrated cloud volume be inspected without another sky system.
            var sky=new Material(Shader.Find("Skybox/Procedural")) {name="CloudPreview_Background"};
            sky.SetFloat("_SunSize",.035f);sky.SetFloat("_AtmosphereThickness",.9f);sky.SetFloat("_Exposure",1.15f);
            sky=Save(sky,Root+"/Materials/CloudPreview_Background.mat");RenderSettings.skybox=sky;
            RenderSettings.ambientMode=AmbientMode.Trilight;RenderSettings.ambientSkyColor=new Color(.4f,.55f,.8f);
            RenderSettings.ambientEquatorColor=new Color(.22f,.27f,.34f);RenderSettings.ambientGroundColor=new Color(.1f,.1f,.1f);
            clouds.enabled=false;clouds.enabled=true;
            EditorUtility.SetDirty(clouds);
            AssetDatabase.SaveAssets();EditorSceneManager.MarkSceneDirty(scene);EditorSceneManager.SaveScene(scene);
            PrefabUtility.SaveAsPrefabAsset(root,Root+"/Prefabs/UDS_VolumetricClouds.prefab");
            Selection.activeGameObject=root;
            if(SceneView.lastActiveSceneView && camera)SceneView.lastActiveSceneView.LookAt(camera.transform.position+camera.transform.forward*500,camera.transform.rotation,500);
            File.WriteAllText(Root+"/Reports/install.txt","Installed into "+scene.path+"\nUnity "+Application.unityVersion+"\nSource: DemoMap, Volumetric Clouds mode only.\n");
            Debug.Log("CODEX_UDS_INSTALLED "+ScenePath);
            File.WriteAllText(Root+"/Source/Validate.request","validate");
        }
        [MenuItem("Tools/Volumetric Clouds/Validate and capture")]
        public static void Validate() {
            UDSCloudModesUpgrade.Validate();
        }
        static void Capture(ScriptableRenderContext context,Camera[] cameras) {
            RenderPipelineManager.beginFrameRendering-=Capture;
            var savedRT=RenderTexture.active;
            Camera camera=null;RenderTexture rt=null;UDSVolumetricClouds clouds=null;
            GameObject blocker=null;Material blockerMaterial=null;
            float coverage=0;bool animated=false;double time=0;
            try {
                clouds=Object.FindObjectOfType<UDSVolumetricClouds>();
                if(!clouds)throw new Exception("No cloud controller.");
                var source=Camera.main;if(!source)throw new Exception("No Main Camera.");
                var go=new GameObject("UDS validation camera") {hideFlags=HideFlags.HideAndDontSave};
                camera=go.AddComponent<Camera>();camera.CopyFrom(source);camera.transform.SetPositionAndRotation(source.transform.position,source.transform.rotation);
                camera.enabled=false;
                rt=new RenderTexture(960,540,24,RenderTextureFormat.ARGBHalf);rt.Create();camera.targetTexture=rt;
                clouds.PrepareCamera(camera);
                coverage=clouds.cloudCoverage;animated=clouds.animate;time=clouds.animationTime;clouds.animate=false;clouds.animationTime=0;
                var results=new List<string>();
                Color[] original=null,clear=null,overcast=null,wind=null,occlusion=null,occlusionClear=null;
                foreach(string variant in new[]{"DemoMap","Clear","Overcast","Wind_60s","InsideClouds","AboveClouds","DepthOcclusion","DepthOcclusion_Clear"}) {
                    camera.transform.SetPositionAndRotation(source.transform.position,source.transform.rotation);
                    if(variant=="InsideClouds")camera.transform.position=new Vector3(source.transform.position.x,950,source.transform.position.z);
                    if(variant=="AboveClouds") {camera.transform.position=new Vector3(source.transform.position.x,1800,source.transform.position.z);camera.transform.rotation=Quaternion.Euler(30,16.04143f,0);}
                    clouds.animationTime=variant=="Wind_60s"?60:0;
                    clouds.cloudCoverage=variant=="Clear"?0:variant=="Overcast"?10:coverage;
                    float density=clouds.densityMultiplier;
                    if(variant=="Clear" || variant=="DepthOcclusion_Clear")clouds.densityMultiplier=0;
                    if(variant=="DepthOcclusion") {
                        blocker=GameObject.CreatePrimitive(PrimitiveType.Cube);blocker.name="UDS temporary depth validation";blocker.hideFlags=HideFlags.HideAndDontSave;
                        blocker.transform.position=source.transform.position+source.transform.forward*20;blocker.transform.localScale=Vector3.one*8;
                        blockerMaterial=new Material(Shader.Find("Universal Render Pipeline/Unlit"));blockerMaterial.SetColor("_BaseColor",new Color(.8f,.08f,.03f));
                        blocker.GetComponent<Renderer>().sharedMaterial=blockerMaterial;
                    }
                    UniversalRenderPipeline.RenderSingleCamera(context,camera);context.Submit();
                    RenderTexture.active=rt;
                    var image=new Texture2D(rt.width,rt.height,TextureFormat.RGB24,false,false);
                    image.ReadPixels(new Rect(0,0,rt.width,rt.height),0,0);image.Apply();RenderTexture.active=savedRT;
                    File.WriteAllBytes(Root+"/Reports/"+variant+".png",image.EncodeToPNG());
                    var pixels=image.GetPixels();
                    if(variant=="DemoMap")original=pixels;else if(variant=="Clear")clear=pixels;else if(variant=="Overcast")overcast=pixels;
                    else if(variant=="Wind_60s")wind=pixels;else if(variant=="DepthOcclusion")occlusion=pixels;else if(variant=="DepthOcclusion_Clear")occlusionClear=pixels;
                    Object.DestroyImmediate(image);clouds.densityMultiplier=density;
                }
                int changed=0,coverageChanged=0,pink=0,windChanged=0;
                for(int i=0;i<original.Length;i++) {
                    if(Mathf.Abs(original[i].r-clear[i].r)+Mathf.Abs(original[i].g-clear[i].g)+Mathf.Abs(original[i].b-clear[i].b)>.03f)changed++;
                    if(Mathf.Abs(original[i].r-overcast[i].r)+Mathf.Abs(original[i].g-overcast[i].g)+Mathf.Abs(original[i].b-overcast[i].b)>.03f)coverageChanged++;
                    if(original[i].r>.95f && original[i].b>.95f && original[i].g<.05f)pink++;
                    if(Mathf.Abs(original[i].r-wind[i].r)+Mathf.Abs(original[i].g-wind[i].g)+Mathf.Abs(original[i].b-wind[i].b)>.03f)windChanged++;
                }
                float depthError=0;
                for(int y=260;y<280;y++)for(int x=470;x<490;x++) {
                    int k=y*960+x;depthError=Mathf.Max(depthError,Mathf.Abs(occlusion[k].r-occlusionClear[k].r)+Mathf.Abs(occlusion[k].g-occlusionClear[k].g)+Mathf.Abs(occlusion[k].b-occlusionClear[k].b));
                }
                var messages=ShaderUtil.GetShaderMessages(clouds.cloudMaterial.shader);
                foreach(var m in messages)results.Add(m.severity+": "+m.message+" at "+m.file+":"+m.line);
                bool shaderErrors=messages.Any(m=>m.severity.ToString()=="Error");
                bool passed=!shaderErrors && changed>original.Length/100 && coverageChanged>original.Length/100 && windChanged>original.Length/100 && depthError<.01f && pink<10;
                results.Insert(0,"passed="+passed+"\ncloudPixels="+changed+"/"+original.Length+"\ncoverageChangedPixels="+coverageChanged+"\nwindChangedPixels="+windChanged+"\nforegroundDepthError="+depthError+"\npinkPixels="+pink+"\nshaderSupported="+clouds.cloudMaterial.shader.isSupported);
                results.Add("FormationVolume="+clouds.cloudMaterial.GetTexture("_Formation").width+"x"+clouds.cloudMaterial.GetTexture("_Formation").height+"x"+((Texture3D)clouds.cloudMaterial.GetTexture("_Formation")).depth);
                results.Add("DetailNoise="+((Texture3D)clouds.cloudMaterial.GetTexture("_DetailNoise")).depth);
                File.WriteAllText(Root+"/Reports/validation.txt",string.Join("\n",results));
                Debug.Log("CODEX_UDS_VALIDATED "+passed);
            } catch(Exception e) { File.WriteAllText(Root+"/Reports/validation-error.txt",e.ToString());Debug.LogException(e); }
            finally {
                if(clouds) { clouds.cloudCoverage=coverage;clouds.animate=animated;clouds.animationTime=time; }
                RenderTexture.active=savedRT;
                if(camera) {camera.targetTexture=null;Object.DestroyImmediate(camera.gameObject);}
                if(blocker)Object.DestroyImmediate(blocker);
                if(blockerMaterial)Object.DestroyImmediate(blockerMaterial);
                if(rt) {rt.Release();Object.DestroyImmediate(rt);}
                capturing=false;AssetDatabase.Refresh();
            }
        }
    }
}
