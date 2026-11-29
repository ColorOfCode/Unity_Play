using System;
using System.IO;
using System.Linq;
using System.Text;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;
public static class HsinHairV2Review {
 const string Dir="Temp/HsinHairV2Review";
 [MenuItem("Tools/Hsin/Review Hair Highlights And Local Shadows")] public static void Menu(){Run("review");}
 static void Run(string label){
  Directory.CreateDirectory(Dir);var b=UnityEngine.Object.FindObjectOfType<HsinShaderBindings>();var all=b.GetComponentsInChildren<Renderer>(true);var hair=all.Where(r=>r.name=="Hsin.Xin.Bangs"||r.name=="Hsin.Xin.Hiar").ToArray();var face=all.First(r=>r.name=="Hsin.Xin.Faces");var materials=hair.Select(r=>r.sharedMaterials[0]).Distinct().ToArray();var log=new StringBuilder();
  var pipeline=GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;log.AppendLine("Pipeline="+AssetDatabase.GetAssetPath(pipeline)+" shadowDistance="+pipeline.shadowDistance+" shadowResolution="+pipeline.mainLightShadowmapResolution);foreach(var m in materials)log.AppendLine(m.name+" exponent="+m.GetFloat("_HairHighlightExponent")+" normalized="+m.GetFloat("_HairHighlightSharpness")+" undercoat="+m.GetFloat("_HairUndercoatStrength"));
  if(label=="migrate"){
   foreach(var m in materials){File.WriteAllText(Dir+"/before_"+m.name+".json",EditorJsonUtility.ToJson(m,true));Undo.RecordObject(m,"Normalize hair highlight sharpness");float exponent=m.GetFloat("_HairHighlightExponent");float sharp=Mathf.Clamp01((Mathf.Log(Mathf.Max(exponent,8),2)-3)/14);m.SetFloat("_HairHighlightSharpness",sharp);EditorUtility.SetDirty(m);AssetDatabase.SaveAssetIfDirty(m);log.AppendLine("MIGRATE "+m.name+" "+exponent+" -> "+sharp);}
   File.WriteAllText(Dir+"/migrate.txt",log.ToString());return;
  }
  var saved=hair.Select(r=>{var p=new MaterialPropertyBlock();r.GetPropertyBlock(p);return p;}).ToArray();bool local=b.hairLocalShadows;var faceBlock=new MaterialPropertyBlock();face.GetPropertyBlock(faceBlock);var meshRefs=all.Select(r=>r is SkinnedMeshRenderer?((SkinnedMeshRenderer)r).sharedMesh:r.GetComponent<MeshFilter>()?.sharedMesh).ToArray();
  try{
   b.UpdateBindings();Capture(label+"_current",b,0);
   b.hairLocalShadows=false;Capture(label+"_local_off",b,0);b.hairLocalShadows=true;Capture(label+"_local_on",b,0);
   if(b.HairShadowDebugTexture is RenderTexture)SaveTexture((RenderTexture)b.HairShadowDebugTexture,label+"_atlas");
   Set(hair,p=>{p.SetFloat("_HairHighlightDebug",2);});Capture(label+"_lit_mask",b,0);
   Set(hair,p=>{p.SetFloat("_HairHighlightDebug",1);});Capture(label+"_highlight_masked",b,0);
   Set(hair,p=>{p.SetFloat("_HairHighlightDebug",0);p.SetFloat("_HairUndercoatStrength",0);});Capture(label+"_undercoat_off",b,0);
   Set(hair,p=>{p.SetFloat("_HairUndercoatStrength",.8f);p.SetColor("_HairUndercoatColor",new Color(.08f,.14f,.40f,1));p.SetFloat("_HairUndercoatUpperWidth",.9f);p.SetFloat("_HairUndercoatLowerWidth",.9f);});Capture(label+"_undercoat_on",b,0);
   Set(hair,p=>p.SetColor("_HairUndercoatColor",new Color(.4f,.05f,.05f,1)));Capture(label+"_undercoat_red",b,0);
   Set(hair,p=>{p.SetFloat("_HairHighlightDebug",4);p.SetFloat("_HairUndercoatUpperWidth",.85f);p.SetFloat("_HairUndercoatLowerWidth",.15f);});Capture(label+"_undercoat_upper",b,0);
   Set(hair,p=>{p.SetFloat("_HairUndercoatUpperWidth",.15f);p.SetFloat("_HairUndercoatLowerWidth",.85f);});Capture(label+"_undercoat_lower",b,0);
   Set(hair,p=>{p.SetFloat("_HairHighlightDebug",1);p.SetFloat("_HairHighlightSharpness",.1f);p.SetFloat("_HairSecondaryStrength",0);});Capture(label+"_sharp01",b,0);
   Set(hair,p=>p.SetFloat("_HairHighlightSharpness",.65f));Capture(label+"_sharp065",b,0);
   Set(hair,p=>p.SetFloat("_HairHighlightSharpness",1));Capture(label+"_sharp1",b,0);
   for(int i=0;i<hair.Length;i++)hair[i].SetPropertyBlock(saved[i]);Capture(label+"_quarter",b,1);Capture(label+"_low",b,2);
   var light=RenderSettings.sun?RenderSettings.sun:UnityEngine.Object.FindObjectsOfType<Light>().First(l=>l.type==LightType.Directional);var oldRotation=light.transform.rotation;try{var f=b.headBone.TransformDirection(b.headForwardLocal).normalized;var r=b.headBone.TransformDirection(b.headRightLocal).normalized;var up=Vector3.Cross(f,r).normalized;light.transform.rotation=Quaternion.LookRotation(-(f*.5f+r*.8f+up*.65f).normalized,up);Capture(label+"_side_light",b,0);b.hairLocalShadows=false;Capture(label+"_side_local_off",b,0);b.hairLocalShadows=true;Set(hair,p=>p.SetFloat("_HairHighlightDebug",2));Capture(label+"_side_lit_mask",b,0);Set(hair,p=>p.SetFloat("_HairHighlightDebug",1));Capture(label+"_side_highlight",b,0);}finally{light.transform.rotation=oldRotation;}
  }finally{b.hairLocalShadows=local;for(int i=0;i<hair.Length;i++)hair[i].SetPropertyBlock(saved[i]);face.SetPropertyBlock(faceBlock);b.UpdateBindings();SceneView.RepaintAll();}
  var variants=new ShaderVariantCollection();foreach(var shader in materials.Select(m=>m.shader).Concat(new[]{face.sharedMaterials[0].shader,Shader.Find("Hsin/Blender/Body Skin")})){
   foreach(var keywords in new[]{new string[0],new[]{"_MAIN_LIGHT_SHADOWS","_SHADOWS_SOFT","_SCREEN_SPACE_OCCLUSION"},new[]{"_MAIN_LIGHT_SHADOWS_CASCADE","_SHADOWS_SOFT","_ADDITIONAL_LIGHTS","_ADDITIONAL_LIGHT_SHADOWS","_SCREEN_SPACE_OCCLUSION"},new[]{"_MAIN_LIGHT_SHADOWS_SCREEN","_REFLECTION_PROBE_BLENDING","_REFLECTION_PROBE_BOX_PROJECTION"}})variants.Add(new ShaderVariantCollection.ShaderVariant(shader,PassType.ScriptableRenderPipeline,keywords));variants.Add(new ShaderVariantCollection.ShaderVariant(shader,PassType.ShadowCaster,new[]{"_CASTING_PUNCTUAL_LIGHT_SHADOW"}));}
  variants.WarmUp();log.AppendLine("Variants="+variants.variantCount+" warm="+variants.isWarmedUp);
  foreach(var shader in materials.Select(m=>m.shader).Concat(new[]{face.sharedMaterials[0].shader,Shader.Find("Hsin/Blender/Body Skin"),Shader.Find("Hidden/Hsin/Hair Local Shadow Depth")}))foreach(var msg in ShaderUtil.GetShaderMessages(shader)){log.AppendLine(msg.severity+" "+msg.file+":"+msg.line+" "+msg.message);if(msg.severity.ToString()=="Error")throw new Exception(msg.message);}
  if(!all.Select(r=>r is SkinnedMeshRenderer?((SkinnedMeshRenderer)r).sharedMesh:r.GetComponent<MeshFilter>()?.sharedMesh).SequenceEqual(meshRefs))throw new Exception("Mesh changed");log.AppendLine("PASS. Mesh references and user material settings retained; property blocks and local-shadow option restored. No scene save.");File.WriteAllText(Dir+"/"+label+".txt",log.ToString());
 }
 static void Set(Renderer[] rs,Action<MaterialPropertyBlock> change){foreach(var r in rs){var p=new MaterialPropertyBlock();r.GetPropertyBlock(p);change(p);r.SetPropertyBlock(p);}}
 static void Capture(string name,HsinShaderBindings b,int angle){var prev=RenderTexture.active;GameObject go=null;RenderTexture rt=null;Texture2D tex=null;try{go=new GameObject("Hsin v2 review"){hideFlags=HideFlags.HideAndDontSave};var c=go.AddComponent<Camera>();c.clearFlags=CameraClearFlags.SolidColor;c.backgroundColor=new Color(.11f,.13f,.16f);c.orthographic=true;c.orthographicSize=.205f;c.nearClipPlane=.01f;c.farClipPlane=2000;var f=b.headBone.TransformDirection(b.headForwardLocal).normalized;var r=b.headBone.TransformDirection(b.headRightLocal).normalized;var up=Vector3.Cross(f,r).normalized;var face=b.GetComponentsInChildren<Renderer>(true).First(x=>x.name=="Hsin.Xin.Faces");var center=face.bounds.center+up*.035f;var outward=angle==1?(f+r*.65f).normalized:angle==2?(f+r*.35f-up*.45f).normalized:f;c.transform.position=center+outward*3;c.transform.LookAt(center,up);rt=new RenderTexture(1100,1200,24,RenderTextureFormat.ARGB32,RenderTextureReadWrite.sRGB){antiAliasing=4};rt.Create();c.targetTexture=rt;c.Render();RenderTexture.active=rt;tex=new Texture2D(rt.width,rt.height,TextureFormat.RGB24,false,false);tex.ReadPixels(new Rect(0,0,rt.width,rt.height),0,0);tex.Apply();File.WriteAllBytes(Dir+"/"+name+".png",tex.EncodeToPNG());}finally{RenderTexture.active=prev;if(go)UnityEngine.Object.DestroyImmediate(go);if(rt){rt.Release();UnityEngine.Object.DestroyImmediate(rt);}if(tex)UnityEngine.Object.DestroyImmediate(tex);}}
 static void SaveTexture(RenderTexture rt,string name){var prev=RenderTexture.active;var tex=new Texture2D(rt.width,rt.height,TextureFormat.RGBA32,false,true);try{RenderTexture.active=rt;tex.ReadPixels(new Rect(0,0,rt.width,rt.height),0,0);tex.Apply();var pixels=tex.GetPixels();for(int i=0;i<pixels.Length;i++)pixels[i]=new Color(pixels[i].r,pixels[i].r,pixels[i].r,1);tex.SetPixels(pixels);tex.Apply();File.WriteAllBytes(Dir+"/"+name+".png",tex.EncodeToPNG());}finally{RenderTexture.active=prev;UnityEngine.Object.DestroyImmediate(tex);}}
}
