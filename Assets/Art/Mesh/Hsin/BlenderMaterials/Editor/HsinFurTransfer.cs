using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using System.Text;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering;

// A separate, scoped transfer: never reapplies the face/body/hair migration.
public static class HsinFurTransfer {
 const string Folder="Assets/Art/Mesh/Hsin/BlenderMaterials";
 const string ScenePath="Assets/Art/Mesh/Hsin/二次元角色Hsin_Scene.unity";
 const string Dir="Temp/HsinFurTransfer";
 const string ShaderName="Hsin/Blender/Fur Cards";
 const string ColorPath="Assets/Art/Mesh/Hsin/textures/T_R2T1XinMd10011Tail_D.png";
 const string MaskPath=Folder+"/Textures/HsinFur_Coverage_Linear.png";
 static HsinShaderBindings Root(){var roots=UnityEngine.Object.FindObjectsOfType<HsinShaderBindings>();return roots.Single(x=>x.gameObject.scene.path==ScenePath);}
 static Renderer[] Targets(HsinShaderBindings root){return new[]{"Hsin.Xin.Arm_Fur","Hsin.Xin.Ear_Fur"}.Select(name=>root.GetComponentsInChildren<Renderer>(true).Single(r=>r.name==name)).ToArray();}
 static Mesh Mesh(Renderer r){return r is SkinnedMeshRenderer sk?sk.sharedMesh:r.GetComponent<MeshFilter>()?.sharedMesh;}
 static string Slots(Renderer r){return string.Join("|",r.sharedMaterials.Select(m=>m?AssetDatabase.GetAssetPath(m)+"#"+m.name:"null"));}
 static void ImportTexture(string path,bool srgb){
  AssetDatabase.ImportAsset(path,ImportAssetOptions.ForceSynchronousImport);
  var t=(TextureImporter)AssetImporter.GetAtPath(path);
  t.textureType=TextureImporterType.Default;t.sRGBTexture=srgb;t.alphaSource=TextureImporterAlphaSource.FromInput;t.alphaIsTransparency=false;
  t.textureCompression=TextureImporterCompression.Uncompressed;t.maxTextureSize=4096;t.mipmapEnabled=true;t.filterMode=FilterMode.Trilinear;t.anisoLevel=8;t.wrapMode=TextureWrapMode.Repeat;t.SaveAndReimport();
 }
 static Material CreateMaterial(bool core){
  string name=core?"Hsin.Xin.Arm_Fur.02":"Hsin.Xin.Arm_Fur.01",path=Folder+"/Materials/"+name+".mat";
  var shader=Shader.Find(ShaderName);if(!shader||!shader.isSupported)throw new InvalidOperationException("Fur shader is missing or unsupported");
  var m=AssetDatabase.LoadAssetAtPath<Material>(path);
  if(m){File.Copy(path,Dir+"/"+name+"_previous.mat",true);Undo.RecordObject(m,"Transfer Blender fur material");m.shader=shader;}
  else{m=new Material(shader){name=name};AssetDatabase.CreateAsset(m,path);}
  m.SetTexture("_BaseMap",AssetDatabase.LoadAssetAtPath<Texture2D>(ColorPath));m.SetTexture("_CoverageMap",AssetDatabase.LoadAssetAtPath<Texture2D>(MaskPath));
  m.SetColor("_Tint",Color.white);m.SetFloat("_BrightValue",1.2000000476837158f);m.SetFloat("_DarkValue",.5f);
  m.SetFloat("_RampStart",core?0:.2036370038986206f);m.SetFloat("_RampEnd",core?.20363712310791016f:.5018182396888733f);
  m.SetFloat("_EnvironmentStrength",0);m.SetFloat("_Opacity",1);
  m.SetFloat("_SrcBlend",(float)BlendMode.One);m.SetFloat("_DstBlend",core?(float)BlendMode.Zero:(float)BlendMode.OneMinusSrcAlpha);m.SetFloat("_ZWrite",core?1:0);
  if(core)m.EnableKeyword("_FUR_CORE");else m.DisableKeyword("_FUR_CORE");
  m.SetOverrideTag("RenderType",core?"Opaque":"Transparent");m.renderQueue=core?2000:3000;m.enableInstancing=true;
  EditorUtility.SetDirty(m);AssetDatabase.SaveAssetIfDirty(m);return m;
 }
 [MenuItem("Tools/Hsin/Apply Fur Materials (Arms and Ears Only)")]
 public static void Apply(){
  if(EditorApplication.isPlayingOrWillChangePlaymode)throw new InvalidOperationException("Apply fur materials in Edit Mode");
  Directory.CreateDirectory(Dir);var root=Root();var targets=Targets(root);var all=root.GetComponentsInChildren<Renderer>(true);
  var originalMeshes=all.ToDictionary(r=>r.GetInstanceID(),r=>Mesh(r));var originalSlots=all.ToDictionary(r=>r.GetInstanceID(),Slots);
  foreach(var r in targets){var mesh=Mesh(r);var uv=new List<Vector2>();mesh.GetUVs(2,uv);if(uv.Count!=mesh.vertexCount)throw new InvalidOperationException("Missing UV2 coverage coordinates on "+r.name);int slots=r.name=="Hsin.Xin.Arm_Fur"?2:1;if(mesh.subMeshCount!=slots)throw new InvalidOperationException("Unexpected fur submesh count");}
  if(!File.Exists(Dir+"/scene_before_disk.unity"))File.Copy(ScenePath,Dir+"/scene_before_disk.unity");
  // Save-as-copy captures existing unsaved user work without replacing/reloading it.
  if(!File.Exists(Dir+"/scene_before_live.unity"))EditorSceneManager.SaveScene(root.gameObject.scene,Dir+"/scene_before_live.unity",true);
  // Reuse the existing Unity colour texture without changing its importer.
  ImportTexture(MaskPath,false);
  var feather=CreateMaterial(false);var core=CreateMaterial(true);
  foreach(var r in targets){
   Undo.RecordObjects(new UnityEngine.Object[]{r,r.gameObject},"Transfer Blender fur materials");
   r.sharedMaterials=r.name=="Hsin.Xin.Arm_Fur"?new[]{feather,core}:new[]{feather};r.gameObject.SetActive(true);r.enabled=true;
   PrefabUtility.RecordPrefabInstancePropertyModifications(r);PrefabUtility.RecordPrefabInstancePropertyModifications(r.gameObject);EditorUtility.SetDirty(r);
  }
  foreach(var r in all){if(Mesh(r)!=originalMeshes[r.GetInstanceID()])throw new InvalidOperationException("Fur transfer changed a mesh");if(!targets.Contains(r)&&Slots(r)!=originalSlots[r.GetInstanceID()])throw new InvalidOperationException("Non-fur material changed: "+r.name);}
  root.UpdateBindings();EditorSceneManager.MarkSceneDirty(root.gameObject.scene);EditorSceneManager.SaveScene(root.gameObject.scene);SceneView.RepaintAll();
  Inspect();CheckShaders();File.WriteAllText(Dir+"/applied.txt","Applied only Arm_Fur[0,1] and Ear_Fur[0]. Shared feather material and shared shader. Scene saved; meshes/UVs and non-fur assignments preserved.");
  Debug.Log("[Hsin] Blender arm/ear fur transferred: 2 materials, 1 shared shader, 3 slots.");
 }
 [MenuItem("Tools/Hsin/Inspect Fur Materials")]
 public static void Inspect(){
  Directory.CreateDirectory(Dir);var root=Root();var log=new StringBuilder();log.AppendLine("Scene="+root.gameObject.scene.path+" dirty="+root.gameObject.scene.isDirty+" localShadows="+root.hairLocalShadows);
  foreach(var r in Targets(root)){
   var mesh=Mesh(r);log.AppendLine(r.name+" active="+r.gameObject.activeSelf+" enabled="+r.enabled+" mesh="+mesh.name+" vertices="+mesh.vertexCount+" submeshes="+mesh.subMeshCount+" bounds="+r.bounds);
   for(int ch=0;ch<4;ch++){var uv=new List<Vector2>();mesh.GetUVs(ch,uv);log.AppendLine("UV"+ch+" count="+uv.Count);}
   for(int k=0;k<r.sharedMaterials.Length;k++){var m=r.sharedMaterials[k];log.AppendLine("slot "+k+" "+m.name+" / "+m.shader.name+" / "+AssetDatabase.GetAssetPath(m)+" queue="+m.renderQueue);}
  }
  File.WriteAllText(Dir+"/inspection.txt",log.ToString());
 }
 public static void CheckShaders(){
  var shader=Shader.Find(ShaderName);if(!shader)throw new InvalidOperationException("Fur shader not found");
  bool old=ShaderUtil.allowAsyncCompilation;ShaderUtil.allowAsyncCompilation=false;
  var log=new StringBuilder();try{
   var variants=new ShaderVariantCollection();
   foreach(bool core in new[]{false,true})foreach(var keys in new[]{new string[0],new[]{"INSTANCING_ON"},new[]{"_MAIN_LIGHT_SHADOWS_CASCADE","_SHADOWS_SOFT"},new[]{"_ADDITIONAL_LIGHTS","_ADDITIONAL_LIGHT_SHADOWS"}}){var kk=core?keys.Concat(new[]{"_FUR_CORE"}).ToArray():keys;variants.Add(new ShaderVariantCollection.ShaderVariant(shader,PassType.ScriptableRenderPipeline,kk));}
   variants.WarmUp();log.AppendLine("Variants="+variants.variantCount+" warmed="+variants.isWarmedUp);
   foreach(var msg in ShaderUtil.GetShaderMessages(shader)){log.AppendLine(msg.severity+" "+msg.message);if(msg.severity.ToString()=="Error")throw new InvalidOperationException(msg.message);}
   var material=AssetDatabase.LoadAssetAtPath<Material>(Folder+"/Materials/Hsin.Xin.Arm_Fur.01.mat");
   log.AppendLine("Shader supported="+shader.isSupported+" passes="+(material?material.passCount:0));
  }finally{ShaderUtil.allowAsyncCompilation=old;File.WriteAllText(Dir+"/shader_check.txt",log.ToString());}
 }
 public static void Capture(string label){
  Directory.CreateDirectory(Dir);var root=Root();var targets=Targets(root);var head=root.headBone?root.headBone:root.transform;
  var f=head.TransformDirection(root.headForwardLocal).normalized;var right=head.TransformDirection(root.headRightLocal).normalized;var up=Vector3.Cross(f,right).normalized;
  bool old=ShaderUtil.allowAsyncCompilation;ShaderUtil.allowAsyncCompilation=false;
  try{foreach(var r in targets){foreach(float a in new[]{0f,45f}){var outward=(f*Mathf.Cos(a*Mathf.Deg2Rad)+right*Mathf.Sin(a*Mathf.Deg2Rad)).normalized;CaptureCamera(label+"_"+r.name+"_"+a,r.bounds.center,outward,up,Mathf.Max(r.bounds.extents.magnitude*1.12f,.06f));}}}
  finally{ShaderUtil.allowAsyncCompilation=old;}
 }
 static void CaptureCamera(string name,Vector3 center,Vector3 outward,Vector3 up,float size){
  var previous=RenderTexture.active;GameObject go=null;RenderTexture rt=null;Texture2D image=null;
  try{go=new GameObject("Fur transfer review"){hideFlags=HideFlags.HideAndDontSave};var c=go.AddComponent<Camera>();c.clearFlags=CameraClearFlags.SolidColor;c.backgroundColor=new Color(.07f,.085f,.105f);c.orthographic=true;c.orthographicSize=size;c.nearClipPlane=.01f;c.farClipPlane=2000;c.transform.SetPositionAndRotation(center+outward*4,Quaternion.LookRotation(-outward,up));rt=new RenderTexture(1024,768,24,RenderTextureFormat.ARGB32,RenderTextureReadWrite.sRGB){antiAliasing=4};rt.Create();c.targetTexture=rt;c.Render();RenderTexture.active=rt;image=new Texture2D(rt.width,rt.height,TextureFormat.RGB24,false,false);image.ReadPixels(new Rect(0,0,rt.width,rt.height),0,0);image.Apply();File.WriteAllBytes(Dir+"/"+name+".png",image.EncodeToPNG());}
  finally{RenderTexture.active=previous;if(go)UnityEngine.Object.DestroyImmediate(go);if(rt){rt.Release();UnityEngine.Object.DestroyImmediate(rt);}if(image)UnityEngine.Object.DestroyImmediate(image);}
 }
}
