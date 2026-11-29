using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using ObscuredByClouds.Gameplay;
using UDSUnity;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;
using UnityEngine.SceneManagement;
using Object = UnityEngine.Object;

namespace ObscuredByClouds.EditorTools
{
    public static class TimeOfDayCloudValidation
    {
        const string Reports = TimeOfDayCloudSetup.Root + "/Reports";
        static bool pending;
        public static void Run()
        {
            if (pending) return;
            pending = true; RenderPipelineManager.beginFrameRendering += Capture;
            EditorApplication.QueuePlayerLoopUpdate(); SceneView.RepaintAll();
        }
        static int Changed(Color[] a, Color[] b)
        {
            int count = 0;
            for (int i = 0; i < a.Length; i++)
                if (Mathf.Abs(a[i].r-b[i].r) + Mathf.Abs(a[i].g-b[i].g) + Mathf.Abs(a[i].b-b[i].b) > .025f) count++;
            return count;
        }
        static Gradient Constant(Color color)
        {
            var gradient = new Gradient();
            gradient.SetKeys(new[] { new GradientColorKey(color, 0), new GradientColorKey(color, 1) }, new[] { new GradientAlphaKey(1, 0), new GradientAlphaKey(1, 1) });
            return gradient;
        }
        static string NonCloudState(TimeOfDay c)
        {
            var light = c.SunLight.GetComponent<Light>();
            return JsonUtility.ToJson(new State {
                sunRotation=c.SunLight.rotation, lightColor=light.color, lightIntensity=light.intensity,
                sky=RenderSettings.ambientSkyColor, equator=RenderSettings.ambientEquatorColor, ground=RenderSettings.ambientGroundColor,
                fog=RenderSettings.fogColor, fogDensity=RenderSettings.fogDensity, fogStart=RenderSettings.fogStartDistance, fogEnd=RenderSettings.fogEndDistance,
                reflection=RenderSettings.reflectionIntensity
            });
        }
        [Serializable] class State { public Quaternion sunRotation; public Color lightColor,sky,equator,ground,fog; public float lightIntensity,fogDensity,fogStart,fogEnd,reflection; }

        static void Capture(ScriptableRenderContext context, Camera[] cameras)
        {
            RenderPipelineManager.beginFrameRendering -= Capture;
            var scene = SceneManager.GetActiveScene();
            var c = scene.GetRootGameObjects().SelectMany(g=>g.GetComponentsInChildren<TimeOfDay>(true)).SingleOrDefault();
            Camera camera = null; RenderTexture rt = null; GameObject blocker = null; Material blockerMaterial = null;
            string originalJson = null, cloudJson = null; double[] motion = null;
            var oldRT = RenderTexture.active;
            var report = new List<string>(); bool passed = true;
            Action<string,bool> check = (name,value) => { report.Add(name+"="+value); passed &= value; };
            try
            {
                Directory.CreateDirectory(Reports);
                if (!c || !c.VolumetricClouds || !Camera.main) throw new Exception("Expected TimeOfDay, dedicated volume clouds and Main Camera.");
                var clouds = c.VolumetricClouds;
                originalJson = JsonUtility.ToJson(c); cloudJson = JsonUtility.ToJson(clouds); motion = clouds.CaptureMovementState();
                c.ProgressTime = false; c.UpdateEnvironment = false;
                clouds.animate = false; clouds.randomizeCloudFormationOnRun = false; clouds.SetPreviewTime(0);
                var main = Camera.main;
                camera = new GameObject("DayNight cloud validation camera") { hideFlags=HideFlags.HideAndDontSave }.AddComponent<Camera>();
                camera.CopyFrom(main); camera.enabled = false; camera.clearFlags=CameraClearFlags.Skybox;
                camera.transform.position = new Vector3(main.transform.position.x, Mathf.Max(80, main.transform.position.y), main.transform.position.z);
                camera.transform.rotation = Quaternion.Euler(-12, main.transform.eulerAngles.y, 0);
                rt = new RenderTexture(960,540,24,RenderTextureFormat.ARGBHalf); rt.Create(); camera.targetTexture=rt; c.PrepareVolumetricCamera(camera);
                var images = new Dictionary<string,Color[]>();
                Action<string> render = name => {
                    c.ApplyTimeOfDay();
                    UniversalRenderPipeline.RenderSingleCamera(context,camera); context.Submit();
                    RenderTexture.active=rt;
                    var image=new Texture2D(rt.width,rt.height,TextureFormat.RGB24,false,false);
                    image.ReadPixels(new Rect(0,0,rt.width,rt.height),0,0); image.Apply(); RenderTexture.active=oldRT;
                    images[name]=image.GetPixels(); File.WriteAllBytes(Reports+"/"+name+".png",image.EncodeToPNG()); Object.DestroyImmediate(image);
                };
                foreach (float hour in new[]{0f,6f,12f,18f})
                {
                    c.Timeline=hour; render("Hour_"+hour.ToString("00"));
                    check("Hour "+hour+" staticSkyCloudsDisabled", c.SkyboxMaterial.GetFloat("_CloudsBackgroundBrightness")==0 && Shader.GetGlobalVector("_ObcTodBackgroundParams").z==0);
                    Color expected=c.CloudsBackgroundColor.Evaluate(Mathf.Clamp01(c.SunElevation*.5f+.5f)).linear;
                    Vector4 actual=Shader.GetGlobalVector("_ObcTodVolumeCloudTint");
                    check("Hour "+hour+" colorCurve",(new Vector3(expected.r,expected.g,expected.b)-new Vector3(actual.x,actual.y,actual.z)).magnitude<.00001f);
                    check("Hour "+hour+" brightnessCurve",Mathf.Abs(Shader.GetGlobalFloat("_ObcTodVolumeCloudBrightness")-Mathf.Max(0,c.CloudsBackgroundBrightness.Evaluate(c.SunElevation)))<.00001f);
                    check("Hour "+hour+" sharedSunMoonLight",clouds.sun==c.SunLight.GetComponent<Light>());
                }
                c.Timeline=12; c.CloudsBackgroundColor=Constant(Color.white); c.CloudsBackgroundBrightness=AnimationCurve.Constant(-1,1,1); render("Clouds_White");
                string lighting=NonCloudState(c);
                c.CloudsBackgroundColor=Constant(new Color(1,.05f,.05f)); render("Clouds_Red");
                c.CloudsBackgroundColor=Constant(new Color(.05f,.05f,1)); render("Clouds_Blue");
                check("Color controls rendered cloud pixels",Changed(images["Clouds_Red"],images["Clouds_Blue"])>500);
                c.CloudsBackgroundColor=Constant(Color.white); c.CloudsBackgroundBrightness=AnimationCurve.Constant(-1,1,.15f); render("Clouds_Dim");
                check("Brightness controls rendered cloud pixels",Changed(images["Clouds_White"],images["Clouds_Dim"])>500);
                check("Cloud controls preserve main light fog ambient reflection",NonCloudState(c)==lighting);
                c.CloudsBackgroundBrightness=AnimationCurve.Constant(-1,1,1);
                float coverage=clouds.cloudCoverage; clouds.cloudCoverage=0; render("NoClouds"); clouds.cloudCoverage=coverage;
                check("Volume clouds visible",Changed(images["Clouds_White"],images["NoClouds"])>500);
                blocker=GameObject.CreatePrimitive(PrimitiveType.Cube); blocker.hideFlags=HideFlags.HideAndDontSave;
                blocker.transform.position=camera.transform.position+camera.transform.forward*20; blocker.transform.localScale=Vector3.one*8;
                blockerMaterial=new Material(Shader.Find("Universal Render Pipeline/Unlit")); blockerMaterial.SetColor("_BaseColor",new Color(.8f,.08f,.03f)); blocker.GetComponent<Renderer>().sharedMaterial=blockerMaterial;
                render("Foreground_Clouds"); clouds.cloudCoverage=0; render("Foreground_Clear"); clouds.cloudCoverage=coverage;
                float error=0; for(int y=260;y<280;y++)for(int x=470;x<490;x++) {int i=y*960+x; error=Mathf.Max(error,Mathf.Abs(images["Foreground_Clouds"][i].r-images["Foreground_Clear"][i].r));}
                check("Foreground depth occlusion",error<.01f);
                var messages=ShaderUtil.GetShaderMessages(clouds.cloudMaterial.shader);
                check("Shader supported",clouds.cloudMaterial.shader.isSupported);
                check("Shader compile errors zero",messages.All(m=>m.severity.ToString()!="Error"));
                foreach(var message in messages) report.Add(message.severity+": "+message.message);
            }
            catch(Exception e) { passed=false; report.Add(e.ToString()); Debug.LogException(e); }
            finally
            {
                RenderTexture.active=oldRT;
                if(camera) { camera.targetTexture=null; Object.DestroyImmediate(camera.gameObject); }
                if(rt) { rt.Release(); Object.DestroyImmediate(rt); }
                if(blocker)Object.DestroyImmediate(blocker); if(blockerMaterial)Object.DestroyImmediate(blockerMaterial);
                if(c && originalJson!=null)
                {
                    JsonUtility.FromJsonOverwrite(originalJson,c);
                    JsonUtility.FromJsonOverwrite(cloudJson,c.VolumetricClouds); c.VolumetricClouds.RestoreMovementState(motion);
                    c.ApplyTimeOfDay();
                }
            }
            // Exercise the real one-click tool in a disposable additive scene, including Undo/Redo and idempotency.
            if(c)
            {
                Scene temporary=default; string materialPath=null;
                try
                {
                    c.enabled=false;
                    temporary=EditorSceneManager.NewScene(NewSceneSetup.EmptyScene,NewSceneMode.Additive); SceneManager.SetActiveScene(temporary);
                    bool created=TimeOfDayPbrSceneSetup.TrySetupActiveScene(out var installed,out var message);
                    if(installed && installed.SkyboxMaterial) materialPath=AssetDatabase.GetAssetPath(installed.SkyboxMaterial);
                    check("One-click installs volume clouds",created && installed && installed.VolumetricClouds && installed.HasVolumetricCloudRenderer && !installed.VolumetricClouds.enabled);
                    check("One-click uses dedicated cloud shader",installed && installed.VolumetricClouds.cloudMaterial.shader.name=="ObscuredByClouds/TimeOfDay Volumetric Clouds");
                    check("One-click static clouds disabled",installed && installed.SkyboxMaterial.GetFloat("_CloudsBackgroundBrightness")==0);
                    bool duplicate=TimeOfDayPbrSceneSetup.TrySetupActiveScene(out var again,out var duplicateMessage);
                    check("One-click idempotent",!duplicate && again==installed && temporary.GetRootGameObjects().SelectMany(g=>g.GetComponentsInChildren<UDSVolumetricClouds>(true)).Count()==1);
                    Undo.PerformUndo();
                    check("One-click undo removes cloud hierarchy",temporary.GetRootGameObjects().All(g=>g.GetComponentsInChildren<TimeOfDay>(true).Length==0));
                    Undo.PerformRedo();
                    check("One-click redo restores cloud hierarchy",temporary.GetRootGameObjects().SelectMany(g=>g.GetComponentsInChildren<TimeOfDay>(true)).Any(t=>t.VolumetricClouds));
                }
                catch(Exception e) { passed=false;report.Add("Builder: "+e);Debug.LogException(e); }
                finally
                {
                    if(temporary.IsValid())EditorSceneManager.CloseScene(temporary,true);
                    SceneManager.SetActiveScene(scene);
                    if(!string.IsNullOrEmpty(materialPath))AssetDatabase.DeleteAsset(materialPath);
                    c.enabled=true; c.ApplyTimeOfDay();
                    EditorUtility.SetDirty(c); PrefabUtility.RecordPrefabInstancePropertyModifications(c.VolumetricClouds);
                    EditorSceneManager.MarkSceneDirty(scene); EditorSceneManager.SaveScene(scene);
                }
            }
            report.Insert(0,"passed="+passed); File.WriteAllText(Reports+"/validation.txt",string.Join("\n",report));
            pending=false; EditorApplication.delayCall+=()=>AssetDatabase.Refresh(); Selection.activeGameObject=c?c.gameObject:null;
            Debug.Log("TIME_OF_DAY_CLOUDS_VALIDATED "+passed);
        }
    }
}
