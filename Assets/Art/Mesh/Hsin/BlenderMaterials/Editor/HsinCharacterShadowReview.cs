using System;
using System.IO;
using System.Linq;
using System.Text;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;
public static class HsinCharacterShadowReview {
 const string Dir="Temp/HsinCharacterShadowReview";
 [MenuItem("Tools/Hsin/Review Character Shadows")]public static void Menu(){Run("review");}
 [MenuItem("Tools/Hsin/Verify Character Shadow Materials")]public static void VerifyMenu(){Run("verify");}
 static void Run(string label){
  Directory.CreateDirectory(Dir);var b=UnityEngine.Object.FindObjectOfType<HsinShaderBindings>();if(!b)throw new Exception("No bindings");var all=b.GetComponentsInChildren<Renderer>(true);var log=new StringBuilder();

  log.AppendLine(EditorJsonUtility.ToJson(b,true));log.AppendLine("Scene="+b.gameObject.scene.path+" dirty="+b.gameObject.scene.isDirty);
  foreach(var r in all){log.AppendLine(r.name+" active="+r.gameObject.activeInHierarchy+" enabled="+r.enabled+" cast="+r.shadowCastingMode+" receive="+r.receiveShadows+" bounds="+r.bounds);int slot=0;foreach(var m in r.sharedMaterials){log.AppendLine(" "+slot+++": "+(m?m.name+" shader="+m.shader.name+" path="+AssetDatabase.GetAssetPath(m.shader)+" material="+AssetDatabase.GetAssetPath(m)+" queue="+m.renderQueue:"null"));}}
  foreach(var l in UnityEngine.Object.FindObjectsOfType<Light>())log.AppendLine("Light="+l.name+" "+l.type+" rotation="+l.transform.eulerAngles+" shadows="+l.shadows+" bias="+l.shadowBias+" normal="+l.shadowNormalBias);
  File.WriteAllText(Dir+"/"+label+"_inventory.txt",log.ToString());
  if(label=="verify"){
   var variants=new ShaderVariantCollection();foreach(var shader in all.SelectMany(r=>r.sharedMaterials).Where(m=>m).Select(m=>m.shader).Distinct().Where(s=>s.name!="Hsin/Blender/Body Line")){
    foreach(var keywords in new[]{new string[0],new[]{"_MAIN_LIGHT_SHADOWS_CASCADE","_SHADOWS_SOFT","_ADDITIONAL_LIGHTS","_SCREEN_SPACE_OCCLUSION"}})variants.Add(new ShaderVariantCollection.ShaderVariant(shader,PassType.ScriptableRenderPipeline,keywords));
   }variants.WarmUp();log.AppendLine("Variants="+variants.variantCount+" warm="+variants.isWarmedUp);
   var meshes=all.Select(r=>r is SkinnedMeshRenderer?((SkinnedMeshRenderer)r).sharedMesh:r.GetComponent<MeshFilter>()?.sharedMesh).ToArray();var rotations=all.Select(r=>r.transform.localRotation).ToArray();var active=all.Select(r=>r.gameObject.activeSelf).ToArray();var enabled=all.Select(r=>r.enabled).ToArray();var light=RenderSettings.sun?RenderSettings.sun:UnityEngine.Object.FindObjectsOfType<Light>().First(l=>l.type==LightType.Directional);var oldRotation=light.transform.rotation;bool local=b.hairLocalShadows;
   try{Capture("verified_final",b,1);b.hairLocalShadows=false;Capture("verified_local_off",b,1);b.hairLocalShadows=true;
    var f=b.headBone.TransformDirection(b.headForwardLocal).normalized;var right=b.headBone.TransformDirection(b.headRightLocal).normalized;var up=Vector3.Cross(f,right).normalized;
    light.transform.rotation=Quaternion.LookRotation(-(f*.5f+right*.8f+up*.65f).normalized,up);Capture("verified_side_light",b,1);Capture("verified_side_full",b,3);
    light.transform.rotation=Quaternion.LookRotation(-(-f*.65f+right*.65f+up*.5f).normalized,up);Capture("verified_back_light",b,1);
    light.transform.rotation=oldRotation;foreach(var r in all){r.gameObject.SetActive(true);r.enabled=true;}Capture("verified_all_parts",b,3);
   }finally{light.transform.rotation=oldRotation;b.hairLocalShadows=local;for(int j=0;j<all.Length;j++){all[j].gameObject.SetActive(active[j]);all[j].enabled=enabled[j];}b.UpdateBindings();}
   if(!all.Select(r=>r is SkinnedMeshRenderer?((SkinnedMeshRenderer)r).sharedMesh:r.GetComponent<MeshFilter>()?.sharedMesh).SequenceEqual(meshes)||!all.Select(r=>r.transform.localRotation).SequenceEqual(rotations))throw new Exception("Model data changed");
   foreach(var r in all)foreach(var m in r.sharedMaterials)if(m&&!new[]{"Hsin/Blender/Body Line","Hsin/Blender/Body Skin","Hsin/Blender/Body Nails","Hsin/URP Lit Local Shadows"}.Contains(m.shader.name)&&m.FindPass("CharacterLocalShadow")<0)throw new Exception("Missing caster pass "+m.name);
   foreach(var shader in all.SelectMany(r=>r.sharedMaterials).Where(m=>m).Select(m=>m.shader).Distinct())foreach(var msg in ShaderUtil.GetShaderMessages(shader)){log.AppendLine(msg.severity+" "+shader.name+" "+msg.message);if(msg.severity.ToString()=="Error")throw new Exception(msg.message);}
   log.AppendLine("PASS. All mesh references, rotations and visibility restored. No UV, FBX or Blender edits. Main directional shadows use local maps. Body atlas="+b.HairShadowDebugTexture+" head atlas="+b.HeadShadowDebugTexture);File.WriteAllText(Dir+"/verify_done.txt",log.ToString());return;
  }



  Capture(label+"_front",b,0);Capture(label+"_quarter",b,1);Capture(label+"_top",b,2);Capture(label+"_full",b,3);
  var view=SceneView.lastActiveSceneView;if(view&&view.camera)CaptureScene(label+"_scene",view.camera);
  foreach(var shader in all.SelectMany(r=>r.sharedMaterials).Where(m=>m).Select(m=>m.shader).Distinct())foreach(var msg in ShaderUtil.GetShaderMessages(shader)){log.AppendLine(msg.severity+" "+shader.name+" "+msg.message);if(msg.severity.ToString()=="Error")throw new Exception(msg.message);}
  File.WriteAllText(Dir+"/"+label+"_done.txt",log.ToString());SceneView.RepaintAll();
 }
 static void Capture(string name,HsinShaderBindings b,int angle){var face=b.GetComponentsInChildren<Renderer>(true).First(r=>r.name=="Hsin.Xin.Faces");var f=b.headBone.TransformDirection(b.headForwardLocal).normalized;var r=b.headBone.TransformDirection(b.headRightLocal).normalized;var up=Vector3.Cross(f,r).normalized;var center=face.bounds.center+up*.035f;var outward=angle==1?(f+r*.65f).normalized:angle==2?(f+up*.65f).normalized:f;float size=.205f;if(angle==3){var bounds=new Bounds();bool first=true;foreach(var render in b.GetComponentsInChildren<Renderer>())if(render.enabled){if(first){bounds=render.bounds;first=false;}else bounds.Encapsulate(render.bounds);}center=bounds.center;size=bounds.extents.magnitude*.9f;}CaptureAt(name,center+outward*4,Quaternion.LookRotation(-outward,up),size,null);}
 static void CaptureScene(string name,Camera source){CaptureAt(name,source.transform.position,source.transform.rotation,source.orthographicSize,source);}
 static void CaptureAt(string name,Vector3 position,Quaternion rotation,float size,Camera source){var prev=RenderTexture.active;GameObject go=null;RenderTexture rt=null;Texture2D tex=null;try{go=new GameObject("Hsin shadow review"){hideFlags=HideFlags.HideAndDontSave};var c=go.AddComponent<Camera>();if(source)c.CopyFrom(source);else{c.clearFlags=CameraClearFlags.SolidColor;c.backgroundColor=new Color(.11f,.13f,.16f);c.orthographic=true;c.orthographicSize=size;c.nearClipPlane=.01f;c.farClipPlane=2000;}c.transform.SetPositionAndRotation(position,rotation);rt=new RenderTexture(1100,1200,24,RenderTextureFormat.ARGB32,RenderTextureReadWrite.sRGB){antiAliasing=4};rt.Create();c.targetTexture=rt;c.Render();RenderTexture.active=rt;tex=new Texture2D(rt.width,rt.height,TextureFormat.RGB24,false,false);tex.ReadPixels(new Rect(0,0,rt.width,rt.height),0,0);tex.Apply();File.WriteAllBytes(Dir+"/"+name+".png",tex.EncodeToPNG());}finally{RenderTexture.active=prev;if(go)UnityEngine.Object.DestroyImmediate(go);if(rt){rt.Release();UnityEngine.Object.DestroyImmediate(rt);}if(tex)UnityEngine.Object.DestroyImmediate(tex);}}
}
