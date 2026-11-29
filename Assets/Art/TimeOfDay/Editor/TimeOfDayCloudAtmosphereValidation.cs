using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using ObscuredByClouds.Gameplay;
using Shuimian.Gameplay;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;
using Object=UnityEngine.Object;

namespace ObscuredByClouds.EditorTools
{
    [InitializeOnLoad]
    public static class TimeOfDayCloudAtmosphereValidation
    {
        const string Root="Assets/Art/TimeOfDay", Reports=Root+"/Reports/Atmosphere";
        static bool pending,baseline;
        static TimeOfDayCloudAtmosphereValidation(){EditorApplication.update+=Poll;}
        static void Poll(){
            if(pending || EditorApplication.isCompiling || EditorApplication.isUpdating || EditorApplication.isPlayingOrWillChangePlaymode)return;
            foreach(var kind in new[]{"Before","After"}){
                string path=Root+"/CaptureAtmosphere"+kind+".request";
                if(!File.Exists(path))continue;
                AssetDatabase.DeleteAsset(path); baseline=kind=="Before"; pending=true;
                RenderPipelineManager.beginFrameRendering+=Capture; EditorApplication.QueuePlayerLoopUpdate();SceneView.RepaintAll();break;
            }
        }
        static int Changed(Color[] a,Color[] b){int count=0;for(int i=0;i<a.Length;i++)if(Mathf.Abs(a[i].r-b[i].r)+Mathf.Abs(a[i].g-b[i].g)+Mathf.Abs(a[i].b-b[i].b)>.025f)count++;return count;}
        static void Capture(ScriptableRenderContext context,Camera[] cameras){
            RenderPipelineManager.beginFrameRendering-=Capture;
            var scene=EditorSceneManager.GetActiveScene();
            var c=scene.GetRootGameObjects().SelectMany(g=>g.GetComponentsInChildren<TimeOfDay>(true)).Single();
            var waters=scene.GetRootGameObjects().SelectMany(g=>g.GetComponentsInChildren<ShuimianWaterMesh>(true)).ToArray();
            string json=JsonUtility.ToJson(c),cloudJson=JsonUtility.ToJson(c.VolumetricClouds);
            var motion=c.VolumetricClouds.CaptureMovementState();
            var waterJson=waters.Select(w=>JsonUtility.ToJson(w)).ToArray();
            Camera camera=null;RenderTexture target=null;GameObject blocker=null;Material blockerMaterial=null;
            var oldRT=RenderTexture.active;var report=new List<string>();bool passed=true;
            Action<string,bool> check=(name,value)=>{report.Add(name+"="+value);passed&=value;};
            try{
                Directory.CreateDirectory(Reports);
                c.ProgressTime=false;c.UpdateEnvironment=false;c.Timeline=15;
                c.VolumetricClouds.animate=false;c.VolumetricClouds.SetPreviewTime(0);
                foreach(var w in waters){w.previewWavesInEditor=false;w.waveTimeScale=0;}
                var go=new GameObject("Atmosphere validation camera"){hideFlags=HideFlags.HideAndDontSave};camera=go.AddComponent<Camera>();
                camera.CopyFrom(Camera.main);camera.enabled=false;camera.clearFlags=CameraClearFlags.Skybox;camera.fieldOfView=60;camera.farClipPlane=100000;camera.nearClipPlane=.5f;
                target=new RenderTexture(960,540,24,RenderTextureFormat.ARGBHalf);target.Create();camera.targetTexture=target;c.PrepareVolumetricCamera(camera);
                var images=new Dictionary<string,Color[]>();
                Action<string> render=name=>{
                    c.ApplyTimeOfDay();foreach(var w in waters)w.PrepareSurface(camera,0);
                    UniversalRenderPipeline.RenderSingleCamera(context,camera);context.Submit();RenderTexture.active=target;
                    var image=new Texture2D(target.width,target.height,TextureFormat.RGB24,false,false);image.ReadPixels(new Rect(0,0,target.width,target.height),0,0);image.Apply();
                    images[name]=image.GetPixels();File.WriteAllBytes(Reports+"/"+(baseline?"Before_":"After_")+name+".png",image.EncodeToPNG());Object.DestroyImmediate(image);RenderTexture.active=oldRT;
                };
                float bottom=c.VolumetricClouds.bottomAltitude,layer=c.VolumetricClouds.layerHeight;
                foreach(var view in new[]{new Vector2(80,2),new Vector2(900,25),new Vector2(3000,45),new Vector2(5000,90)}){
                    camera.transform.SetPositionAndRotation(new Vector3(0,view.x,-10),Quaternion.Euler(view.y,0,0));
                    string name="Height_"+view.x;render(name);
                    check(name+" waterWorldHeightFixed",waters.All(w=>Mathf.Abs(w.SurfaceRenderer.transform.position.y-w.transform.position.y)<.001f));
                    check(name+" cloudWorldHeightFixed",c.VolumetricClouds.bottomAltitude==bottom && c.VolumetricClouds.layerHeight==layer);
                }
                float coverage=c.VolumetricClouds.cloudCoverage;
                if(!baseline) {
                    camera.transform.SetPositionAndRotation(new Vector3(8000,5000,8000),Quaternion.Euler(90,0,0));
                    render("High_Offset");c.VolumetricClouds.cloudCoverage=0;render("High_Offset_Clear");c.VolumetricClouds.cloudCoverage=coverage;
                    report.Add("offsetCloudPixels="+Changed(images["High_Offset"],images["High_Offset_Clear"]));
                    camera.transform.SetPositionAndRotation(new Vector3(0,5000,-10),Quaternion.Euler(90,0,0));
                }
                c.VolumetricClouds.cloudCoverage=0;render("Height_5000_Clear");c.VolumetricClouds.cloudCoverage=coverage;
                int topDownClouds=Changed(images["Height_5000"],images["Height_5000_Clear"]);report.Add("topDownCloudPixels="+topDownClouds);
                if(!baseline)check("Clouds composite over sea from above",topDownClouds>500);
                camera.transform.SetPositionAndRotation(new Vector3(0,3000,-10),Quaternion.Euler(45,0,0));
                c.VolumetricClouds.cloudCoverage=0;render("Height_3000_Clear");c.VolumetricClouds.cloudCoverage=coverage;
                camera.transform.SetPositionAndRotation(new Vector3(0,80,-10),Quaternion.Euler(2,0,0));
                var settings=new SerializedObject(c);var strength=settings.FindProperty("CloudFogStrength");
                if(strength!=null){strength.floatValue=0;settings.ApplyModifiedPropertiesWithoutUndo();render("Low_FogOff");strength.floatValue=1;settings.ApplyModifiedPropertiesWithoutUndo();render("Low_FogOn");int changed=Changed(images["Low_FogOff"],images["Low_FogOn"]);report.Add("fogChangedPixels="+changed);check("Cloud fog affects distant pixels",changed>500);}
                c.VolumetricClouds.cloudCoverage=0;render("Low_Clear");c.VolumetricClouds.cloudCoverage=coverage;
                blocker=GameObject.CreatePrimitive(PrimitiveType.Cube);blocker.hideFlags=HideFlags.HideAndDontSave;blocker.transform.position=camera.transform.position+camera.transform.forward*20;blocker.transform.localScale=Vector3.one*8;
                blockerMaterial=new Material(Shader.Find("Universal Render Pipeline/Unlit"));blockerMaterial.SetColor("_BaseColor",Color.red);blocker.GetComponent<Renderer>().sharedMaterial=blockerMaterial;
                render("Foreground");c.VolumetricClouds.cloudCoverage=0;render("Foreground_Clear");c.VolumetricClouds.cloudCoverage=coverage;
                float error=0;for(int y=260;y<280;y++)for(int x=470;x<490;x++){int i=y*960+x;error=Mathf.Max(error,Mathf.Abs(images["Foreground"][i].r-images["Foreground_Clear"][i].r));}
                check("Opaque foreground depth preserved",error<.01f);
                var messages=ShaderUtil.GetShaderMessages(c.VolumetricClouds.cloudMaterial.shader);check("Cloud shader errors zero",messages.All(m=>m.severity.ToString()!="Error"));
                foreach(var m in messages)report.Add(m.severity+": "+m.message);
                if(waters.Length>0)check("Water shader errors zero",ShaderUtil.GetShaderMessages(waters[0].sourceMaterial.shader).All(m=>m.severity.ToString()!="Error"));
            }catch(Exception e){passed=false;report.Add(e.ToString());Debug.LogException(e);}
            finally{
                RenderTexture.active=oldRT;if(camera){camera.targetTexture=null;Object.DestroyImmediate(camera.gameObject);}if(target){target.Release();Object.DestroyImmediate(target);}if(blocker)Object.DestroyImmediate(blocker);if(blockerMaterial)Object.DestroyImmediate(blockerMaterial);
                JsonUtility.FromJsonOverwrite(json,c);JsonUtility.FromJsonOverwrite(cloudJson,c.VolumetricClouds);c.VolumetricClouds.RestoreMovementState(motion);
                for(int i=0;i<waters.Length;i++)JsonUtility.FromJsonOverwrite(waterJson[i],waters[i]);
                c.ApplyTimeOfDay();pending=false;
                report.Insert(0,"passed="+passed);File.WriteAllText(Reports+"/"+(baseline?"Before":"After")+"_validation.txt",string.Join("\n",report));
                EditorApplication.delayCall+=()=>{AssetDatabase.Refresh();SceneView.RepaintAll();};Debug.Log("TIME_OF_DAY_ATMOSPHERE_VALIDATED "+passed);
            }
        }
    }
}
