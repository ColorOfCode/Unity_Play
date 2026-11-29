using System;
using System.IO;
using System.Linq;
using System.Text;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

public static class HsinSkinReview
{
 const string Dir="Temp/HsinSkinReview";
 [MenuItem("Tools/Hsin/Verify Unified Skin Lighting")]
 public static void Menu(){Run("final");}
 static void Run(string label){
  Directory.CreateDirectory(Dir);var b=UnityEngine.Object.FindObjectOfType<HsinShaderBindings>();var rs=b.GetComponentsInChildren<Renderer>(true);var face=rs.OfType<SkinnedMeshRenderer>().First(r=>r.name=="Hsin.Xin.Faces");var body=rs.OfType<SkinnedMeshRenderer>().First(r=>r.name=="Hsin.Xin.Body");var log=new StringBuilder();
  var data=AssetDatabase.LoadAssetAtPath<ScriptableRendererData>("Assets/Settings/URP-HighFidelity-Renderer.asset");var ao=data.rendererFeatures.First(x=>x.name=="SSAO");
  ao.SetActive(true);var settings=new SerializedObject(ao);settings.FindProperty("m_Settings.DirectLightingStrength").floatValue=0;settings.FindProperty("m_Settings.Source").enumValueIndex=1;settings.FindProperty("m_Settings.SampleCount").intValue=16;settings.ApplyModifiedPropertiesWithoutUndo();EditorUtility.SetDirty(ao);AssetDatabase.SaveAssets();
  log.AppendLine("SSAO active="+ao.isActive+" radius="+settings.FindProperty("m_Settings.Radius").floatValue+" intensity="+settings.FindProperty("m_Settings.Intensity").floatValue+" Source=DepthNormals samples=16 direct strength=0 (material controls occlusion tint)");
  var f=b.headBone.TransformDirection(b.headForwardLocal).normalized;var right=b.headBone.TransformDirection(b.headRightLocal).normalized;var up=Vector3.Cross(f,right).normalized;
  var mesh=new Mesh();face.BakeMesh(mesh);var vs=mesh.vertices;var jawPts=mesh.GetIndices(0).Distinct().Select(i=>face.transform.TransformPoint(vs[i])).OrderBy(p=>Vector3.Dot(p,up)).Take(60).ToArray();var jaw=jawPts.Aggregate(Vector3.zero,(a,v)=>a+v)/jawPts.Length;UnityEngine.Object.DestroyImmediate(mesh);
  var enabled=rs.Select(r=>r.enabled).ToArray();var meshes=rs.OfType<SkinnedMeshRenderer>().Select(r=>r.sharedMesh).ToArray();var fur=rs.Where(r=>r.name.Contains("Fur")).ToDictionary(r=>r,r=>r.sharedMaterials);
  var oldSky=RenderSettings.skybox;var oldProbe=RenderSettings.ambientProbe;var oldMode=b.skinEnvironment;var oldReflection=RenderSettings.reflectionIntensity;Material testSky=null;
  try{
   foreach(var r in rs)if(r!=face&&r!=body)r.enabled=false;
   // Baseline requested by the user: no sky, with the source material's AO response.
   RenderSettings.skybox=null;b.skinEnvironment=HsinShaderBindings.SkinEnvironmentMode.FollowSkybox;b.UpdateBindings();CheckBindings(b,face,body,0,log);
   Capture(label+"_sky_off_jaw",jaw-up*.03f,(f+right*.7f-up*.5f).normalized,.14f);Capture(label+"_sky_off_close",jaw-up*.01f,(f+right*.95f-up*.1f).normalized,.07f);Capture(label+"_sky_off_front",face.bounds.center-up*.10f,f,.30f);
   testSky=new Material(Shader.Find("Skybox/Procedural")){hideFlags=HideFlags.HideAndDontSave};RenderSettings.skybox=testSky;RenderSettings.reflectionIntensity=0;
   var blue=new SphericalHarmonicsL2();blue.AddAmbientLight(new Color(.10f,.18f,.32f));RenderSettings.ambientProbe=blue;b.UpdateBindings();CheckBindings(b,face,body,b.skinEnvironmentStrength,log);Capture(label+"_blue_sky",face.bounds.center-up*.10f,f,.30f);
   var warm=new SphericalHarmonicsL2();warm.AddAmbientLight(new Color(.32f,.18f,.10f));RenderSettings.ambientProbe=warm;b.UpdateBindings();Capture(label+"_warm_sky",face.bounds.center-up*.10f,f,.30f);
   b.skinEnvironment=HsinShaderBindings.SkinEnvironmentMode.Disabled;b.UpdateBindings();CheckBindings(b,face,body,0,log);Capture(label+"_sky_forced_off",face.bounds.center-up*.10f,f,.30f);
  }finally{RenderSettings.skybox=oldSky;RenderSettings.ambientProbe=oldProbe;RenderSettings.reflectionIntensity=oldReflection;b.skinEnvironment=oldMode;b.UpdateBindings();for(int i=0;i<rs.Length;i++)if(rs[i])rs[i].enabled=enabled[i];if(testSky)UnityEngine.Object.DestroyImmediate(testSky);SceneView.RepaintAll();}
  if(!rs.OfType<SkinnedMeshRenderer>().Select(r=>r.sharedMesh).SequenceEqual(meshes))throw new Exception("Mesh reference changed");foreach(var pair in fur)if(!pair.Key.sharedMaterials.SequenceEqual(pair.Value))throw new Exception("Fur material changed");
  var warmVariants=new ShaderVariantCollection();foreach(var name in new[]{"Hsin/Blender/Body Skin","Hsin/Blender/Body Nails","Hsin/Blender/Shared Face 06"}){var shader=Shader.Find(name);foreach(var keywords in new[]{new string[0],new[]{"_MAIN_LIGHT_SHADOWS","_SHADOWS_SOFT","_SCREEN_SPACE_OCCLUSION"},new[]{"_MAIN_LIGHT_SHADOWS_CASCADE","_SHADOWS_SOFT","_ADDITIONAL_LIGHTS","_ADDITIONAL_LIGHT_SHADOWS","_SCREEN_SPACE_OCCLUSION"},new[]{"_MAIN_LIGHT_SHADOWS_SCREEN","_SCREEN_SPACE_OCCLUSION","_REFLECTION_PROBE_BLENDING","_REFLECTION_PROBE_BOX_PROJECTION"}})warmVariants.Add(new ShaderVariantCollection.ShaderVariant(shader,PassType.ScriptableRenderPipeline,keywords));warmVariants.Add(new ShaderVariantCollection.ShaderVariant(shader,PassType.ShadowCaster,new[]{"_CASTING_PUNCTUAL_LIGHT_SHADOW"}));}
  warmVariants.WarmUp();log.AppendLine("Skin shader variants="+warmVariants.variantCount+" warmed="+warmVariants.isWarmedUp);HsinAllMaterialTransfer.ValidateVariants();
  foreach(var name in new[]{"Hsin/Blender/Body Skin","Hsin/Blender/Body Nails","Hsin/Blender/Shared Face 06"})foreach(var msg in ShaderUtil.GetShaderMessages(Shader.Find(name))){log.AppendLine(msg.severity+" "+msg.message);if(msg.severity.ToString()=="Error")throw new Exception(msg.message);}
  log.AppendLine("Mesh references and fur materials unchanged. Sky/SH/reflections and renderer visibility restored. No scene save.");log.AppendLine("PASS");File.WriteAllText(Dir+"/"+label+"_verification.txt",log.ToString());Debug.Log("[Hsin] Unified skin lighting verification passed.");
 }
 static void CheckBindings(HsinShaderBindings b,Renderer face,Renderer body,float expected,StringBuilder log){var p=new MaterialPropertyBlock();foreach(var r in new[]{face,body}){r.GetPropertyBlock(p);var actual=p.GetFloat("_SkinEnvironmentInfluence");log.AppendLine(r.name+" shared environment="+actual+" expected="+expected);if(Mathf.Abs(actual-expected)>1e-5f)throw new Exception("Environment mismatch "+r.name);}}
 static void Capture(string name,Vector3 center,Vector3 outward,float size){var prev=RenderTexture.active;GameObject go=null;RenderTexture rt=null;Texture2D tex=null;try{go=new GameObject("Hsin skin review"){hideFlags=HideFlags.HideAndDontSave};var c=go.AddComponent<Camera>();c.clearFlags=CameraClearFlags.SolidColor;c.backgroundColor=new Color(.12f,.13f,.15f);c.orthographic=true;c.orthographicSize=size;c.nearClipPlane=.01f;c.farClipPlane=20;c.transform.position=center+outward*3;c.transform.LookAt(center,Vector3.up);rt=new RenderTexture(1000,1200,24,RenderTextureFormat.ARGB32,RenderTextureReadWrite.sRGB){antiAliasing=4};rt.Create();c.targetTexture=rt;c.Render();RenderTexture.active=rt;tex=new Texture2D(rt.width,rt.height,TextureFormat.RGB24,false,false);tex.ReadPixels(new Rect(0,0,rt.width,rt.height),0,0);tex.Apply();File.WriteAllBytes(Dir+"/"+name+".png",tex.EncodeToPNG());}finally{RenderTexture.active=prev;if(go)UnityEngine.Object.DestroyImmediate(go);if(rt){rt.Release();UnityEngine.Object.DestroyImmediate(rt);}if(tex)UnityEngine.Object.DestroyImmediate(tex);}}
}

