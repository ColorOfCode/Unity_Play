using System;
using System.IO;
using System.Linq;
using System.Text;
using System.Collections.Generic;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.SceneManagement;

public static class HsinAllMaterialTransfer
{
 const string Folder="Assets/Art/Mesh/Hsin/BlenderMaterials";
 const string ScenePath="Assets/Art/Mesh/Hsin/二次元角色Hsin_Scene.unity";
 static string Audit=>Path.GetFullPath("Temp/HsinAllMaterialTransfer");
 [Serializable] public class Manifest {public Spec[] materials;public TextureImport[] textureImports;}
 [Serializable] public class Spec {public string name,shader,mode;public float defaultUV;public bool line,cull;public Parameter[] @params;public TextureSlot[] textures;public string[] uvnames;}
 [Serializable] public class Parameter {public string property;public float[] value;}
 [Serializable] public class TextureSlot {public string property,asset;}
 [Serializable] public class TextureImport {public string name;public bool linear;}
 static Vector3 ViewForward(){var camera=Camera.main;var f=camera?camera.transform.forward:Vector3.forward;f.y=0;return f.sqrMagnitude>0.1f?f.normalized:Vector3.forward;}
 [MenuItem("Tools/Hsin/Validate Shared Shader Variants")]
 public static void ValidateVariants(){Directory.CreateDirectory(Audit);var log=new StringBuilder();var variants=new ShaderVariantCollection();foreach(var shaderName in Read().materials.Where(s=>!s.line).Select(s=>s.shader).Distinct()){
  var shader=Shader.Find(shaderName);
  foreach(var kw in new[]{new string[0],new[]{"_MAIN_LIGHT_SHADOWS","_SHADOWS_SOFT"},new[]{"_MAIN_LIGHT_SHADOWS_CASCADE","_SHADOWS_SOFT","_ADDITIONAL_LIGHTS","_ADDITIONAL_LIGHT_SHADOWS","_SCREEN_SPACE_OCCLUSION"},new[]{"_MAIN_LIGHT_SHADOWS_SCREEN","_REFLECTION_PROBE_BLENDING","_REFLECTION_PROBE_BOX_PROJECTION"}})variants.Add(new ShaderVariantCollection.ShaderVariant(shader,PassType.ScriptableRenderPipeline,kw));
  variants.Add(new ShaderVariantCollection.ShaderVariant(shader,PassType.ShadowCaster,new[]{"_CASTING_PUNCTUAL_LIGHT_SHADOW"}));
 }
 variants.WarmUp();log.AppendLine("Shared variants="+variants.variantCount+" warmed="+variants.isWarmedUp);File.WriteAllText(Path.Combine(Audit,"variants.txt"),log.ToString());CheckShaders(Read());}
 static void FixFaceAndReview(){Directory.CreateDirectory(Audit);try{
  var faceMat=AssetDatabase.LoadAssetAtPath<Material>(Folder+"/Materials/Hsin.Xin.Faces.mat");faceMat.SetFloat("_DefaultUV",0);EditorUtility.SetDirty(faceMat);
  var binding=Root().GetComponent<HsinShaderBindings>();binding.headForwardLocal=Vector3.forward;binding.headRightLocal=Vector3.right;binding.UpdateBindings();EditorUtility.SetDirty(binding);
  AssetDatabase.SaveAssets();Review();ValidateVariants();
 }catch(Exception e){File.WriteAllText(Path.Combine(Audit,"fix_error.txt"),e.ToString());Debug.LogException(e);}}
 static Manifest Read(){return JsonUtility.FromJson<Manifest>(File.ReadAllText(Folder+"/HsinMaterialManifest.json"));}
 static bool Fur(Renderer r){return r.sharedMaterials.Any(m=>m && m.name.IndexOf("Fur",StringComparison.OrdinalIgnoreCase)>=0);}
 static GameObject Root(){var scene=SceneManager.GetActiveScene();if(scene.path!=ScenePath)throw new InvalidOperationException("Open the requested Hsin scene.");var roots=scene.GetRootGameObjects().Where(x=>x.GetComponentsInChildren<Renderer>(true).Any(r=>r.name=="Hsin.Xin.Body")).ToArray();if(roots.Length!=1)throw new InvalidOperationException("Expected one Hsin character root.");return roots[0];}
 static Material SourceBody()=>AssetDatabase.LoadAssetAtPath<Material>("Assets/Art/Mesh/Hsin/BlenderBody/Materials/Hsin.Xin.Body.mat");
 static void ImportTextures(Manifest manifest){
  foreach(var info in manifest.textureImports){var path=Folder+"/Textures/"+info.name;var ti=AssetImporter.GetAtPath(path) as TextureImporter;if(ti==null)throw new FileNotFoundException(path);
   if(ti.sRGBTexture==!info.linear && ti.textureType==TextureImporterType.Default && ti.textureCompression==TextureImporterCompression.Uncompressed && ti.maxTextureSize==4096)continue;
   ti.sRGBTexture=!info.linear;ti.textureType=TextureImporterType.Default;ti.alphaSource=TextureImporterAlphaSource.FromInput;ti.alphaIsTransparency=false;ti.textureCompression=TextureImporterCompression.Uncompressed;ti.maxTextureSize=4096;ti.mipmapEnabled=true;ti.SaveAndReimport();
  }
 }
 static void CheckShaders(Manifest manifest){var log=new StringBuilder();bool failed=false;foreach(var name in manifest.materials.Select(m=>m.shader).Distinct().Concat(new[]{"Hsin/Blender/Body Skin","Hsin/Blender/Body Nails"})){
  var shader=Shader.Find(name);log.AppendLine(name+" supported="+(shader&&shader.isSupported));if(!shader||!shader.isSupported){failed=true;continue;}
  foreach(var e in ShaderUtil.GetShaderMessages(shader)){log.AppendLine(e.severity+": "+e.message+" @"+e.file+":"+e.line);if(e.severity.ToString()=="Error")failed=true;}
 }File.WriteAllText(Path.Combine(Audit,"shader_check.txt"),log.ToString());if(failed)throw new InvalidOperationException("Shader check failed; see Temp/HsinAllMaterialTransfer/shader_check.txt");}
 [MenuItem("Tools/Hsin/Apply Remaining Materials (Exclude Fur)")]
 public static void Apply(){
  Directory.CreateDirectory(Audit);
  try{
   var root=Root();var manifest=Read();ImportTextures(manifest);CheckShaders(manifest);
   var renderers=root.GetComponentsInChildren<Renderer>(true);var originalMeshes=renderers.ToDictionary(r=>r.GetInstanceID(),r=>r is SkinnedMeshRenderer?((SkinnedMeshRenderer)r).sharedMesh:r.GetComponent<MeshFilter>()?.sharedMesh);
   var originalFur=renderers.Where(Fur).ToDictionary(r=>r.GetInstanceID(),r=>r.sharedMaterials.Select(m=>m?m.GetInstanceID():0).ToArray());
   if(!File.Exists(Path.Combine(Audit,"scene_before.unity")))File.Copy(ScenePath,Path.Combine(Audit,"scene_before.unity"));
   if(!Directory.Exists(Folder+"/Materials"))AssetDatabase.CreateFolder(Folder,"Materials");
   var materialMap=new Dictionary<string,Material>();
   foreach(var spec in manifest.materials){
    string path=Folder+"/Materials/"+spec.name+".mat";var mat=AssetDatabase.LoadAssetAtPath<Material>(path);var shader=Shader.Find(spec.shader);
    if(!mat){mat=new Material(shader){name=spec.name};AssetDatabase.CreateAsset(mat,path);}else mat.shader=shader;
    foreach(var p in spec.@params){float[] v=p.value;mat.SetVector(p.property,new Vector4(v[0],v.Length>1?v[1]:0,v.Length>2?v[2]:0,v.Length>3?v[3]:0));}
    foreach(var t in spec.textures){var tex=AssetDatabase.LoadAssetAtPath<Texture2D>(t.asset);if(!tex)throw new FileNotFoundException(t.asset);mat.SetTexture(t.property,tex);}
    if(!spec.line){
     mat.SetColor("_Tint",Color.white);mat.SetFloat("_LightGain",1);mat.SetFloat("_DefaultUV",spec.name=="Hsin.Xin.Faces"?0:spec.defaultUV);mat.SetFloat("_Cull",spec.cull?2:0);mat.SetFloat("_Cutoff",0.1f);
     bool transparent=spec.mode=="transparent",clip=spec.mode=="cutout";
     mat.SetFloat("_AlphaClip",clip?1:0);mat.SetFloat("_SrcBlend",transparent?(float)BlendMode.SrcAlpha:(float)BlendMode.One);mat.SetFloat("_DstBlend",transparent?(float)BlendMode.OneMinusSrcAlpha:0);mat.SetFloat("_ZWrite",transparent?0:1);
     mat.SetOverrideTag("RenderType",transparent?"Transparent":clip?"TransparentCutout":"Opaque");mat.renderQueue=transparent?3000:clip?2450:2000;
     if(spec.name=="Hsin.Xin.Bangs")mat.SetFloat("_ZWrite",1);
     foreach(var uv in spec.uvnames??Array.Empty<string>()){int index=uv=="UV0"?0:uv=="UV1"?1:uv=="UV2"?2:uv=="UV3"?3:0;mat.SetFloat("_UV_"+uv,index);}
    }else mat.renderQueue=2001;
    EditorUtility.SetDirty(mat);materialMap[spec.name]=mat;
   }
   var skin=SourceBody();if(!skin)throw new FileNotFoundException("Existing body skin material");
   string faceSkinPath=Folder+"/Materials/Hsin.Xin.Body.FaceUV.mat";var faceSkin=AssetDatabase.LoadAssetAtPath<Material>(faceSkinPath);if(!faceSkin){faceSkin=new Material(skin){name="Hsin.Xin.Body.FaceUV"};AssetDatabase.CreateAsset(faceSkin,faceSkinPath);}else faceSkin.CopyPropertiesFromMaterial(skin);faceSkin.SetFloat("_UVChannel",4);EditorUtility.SetDirty(faceSkin);
   int changedSlots=0,changedRenderers=0;var mapping=new StringBuilder();var bound=new List<Renderer>();
   foreach(var r in renderers){if(Fur(r)){mapping.AppendLine("SKIP FUR "+r.name);continue;}var materials=r.sharedMaterials;bool changed=false;
    for(int i=0;i<materials.Length;i++){
     string name=materials[i]?materials[i].name:"";
     if(name=="Hsin.Xin.Body"&&r.name=="Hsin.Xin.Faces"){materials[i]=faceSkin;changed=true;changedSlots++;mapping.AppendLine(r.name+"["+i+"] -> Body skin (face UV4)");}
     else if(name=="Hsin.Body_Line"&&r.name=="Hsin.Xin.Faces"){materials[i]=AssetDatabase.LoadAssetAtPath<Material>("Assets/Art/Mesh/Hsin/BlenderBody/Materials/Hsin.Body_Line.mat");changed=true;changedSlots++;}
     else if(materialMap.TryGetValue(name,out var replacement)){materials[i]=replacement;changed=true;changedSlots++;mapping.AppendLine(r.name+"["+i+"] "+name+" -> "+replacement.shader.name);}
    }
    if(changed){Undo.RecordObject(r,"Transfer Blender Hsin Materials");r.sharedMaterials=materials;PrefabUtility.RecordPrefabInstancePropertyModifications(r);EditorUtility.SetDirty(r);changedRenderers++;bound.Add(r);}
   }
   var binding=root.GetComponent<HsinShaderBindings>();if(!binding)binding=Undo.AddComponent<HsinShaderBindings>(root);
   binding.targets=bound.ToArray();binding.headBone=root.GetComponentsInChildren<Transform>(true).FirstOrDefault(t=>t.name=="head.x")??root.GetComponentsInChildren<Transform>(true).FirstOrDefault(t=>t.name.Equals("head",StringComparison.OrdinalIgnoreCase));
   // Imported head.x +Z is face forward and +X is the Unity right basis.
   // The SDF graph converts these axes to the source Blender conventions.
   binding.headForwardLocal=Vector3.forward;binding.headRightLocal=Vector3.right;binding.UpdateBindings();EditorUtility.SetDirty(binding);
   foreach(var r in renderers){var mesh=r is SkinnedMeshRenderer?((SkinnedMeshRenderer)r).sharedMesh:r.GetComponent<MeshFilter>()?.sharedMesh;if(mesh!=originalMeshes[r.GetInstanceID()])throw new InvalidOperationException("Mesh changed: "+r.name);if(originalFur.TryGetValue(r.GetInstanceID(),out var old)&&!old.SequenceEqual(r.sharedMaterials.Select(m=>m?m.GetInstanceID():0)))throw new InvalidOperationException("Fur materials changed: "+r.name);}
   AssetDatabase.SaveAssets();EditorSceneManager.MarkSceneDirty(root.scene);EditorSceneManager.SaveScene(root.scene);SceneView.RepaintAll();
   mapping.AppendLine("RENDERERS="+changedRenderers+" SLOTS="+changedSlots+" NEW_MATERIALS="+(materialMap.Count+1)+" SKIPPED_FUR_RENDERERS="+originalFur.Count+" HEAD="+(binding.headBone?binding.headBone.name:"root fallback"));
   File.WriteAllText(Path.Combine(Audit,"mapping.txt"),mapping.ToString());
   Review();
   Debug.Log("[Hsin] Remaining non-fur materials transferred and saved. "+changedRenderers+" renderers, "+changedSlots+" slots.");
  }catch(Exception ex){File.WriteAllText(Path.Combine(Audit,"error.txt"),ex.ToString());Debug.LogException(ex);}
 }
 [MenuItem("Tools/Hsin/Verify Remaining Material Migration")]
 public static void FinalAudit(){Directory.CreateDirectory(Audit);var root=Root();var m=Read();CheckShaders(m);var log=new StringBuilder();var failures=new List<string>();int fur=0,remaining=0;
 foreach(var renderer in root.GetComponentsInChildren<Renderer>(true)){
  if(Fur(renderer)){fur++;foreach(var mat in renderer.sharedMaterials)log.AppendLine("PRESERVED FUR "+renderer.name+" / "+mat.name+" / "+AssetDatabase.GetAssetPath(mat));continue;}
  for(int i=0;i<renderer.sharedMaterials.Length;i++){var mat=renderer.sharedMaterials[i];if(!mat){failures.Add("Null material: "+renderer.name+"["+i+"]");continue;}var path=AssetDatabase.GetAssetPath(mat);if(path.EndsWith(".fbx",StringComparison.OrdinalIgnoreCase)){remaining++;failures.Add("Unconverted imported material: "+renderer.name+" / "+mat.name);}}
 }
 foreach(var spec in m.materials){var mat=AssetDatabase.LoadAssetAtPath<Material>(Folder+"/Materials/"+spec.name+".mat");if(!mat||mat.shader.name!=spec.shader)failures.Add("Material/shader mismatch: "+spec.name);else foreach(var t in spec.textures)if(!mat.GetTexture(t.property))failures.Add("Missing texture: "+spec.name+" / "+t.property);}
 foreach(var tex in m.textureImports){var importer=AssetImporter.GetAtPath(Folder+"/Textures/"+tex.name)as TextureImporter;if(!importer||importer.sRGBTexture==tex.linear||importer.textureType!=TextureImporterType.Default)failures.Add("Texture import mismatch: "+tex.name);}
 var bindings=root.GetComponent<HsinShaderBindings>();if(!bindings||!bindings.headBone)failures.Add("Missing head basis binding");
 log.AppendLine("PRESERVED_FUR_RENDERERS="+fur+" UNCONVERTED_NON_FUR="+remaining+" MATERIALS="+m.materials.Length+" PLUS_FACE_SKIN=1");
 log.AppendLine("SAVED="+!root.scene.isDirty+" HEAD="+(bindings&&bindings.headBone?bindings.headBone.name:"missing"));log.AppendLine("FAILURES="+failures.Count);foreach(var f in failures)log.AppendLine(f);
 File.WriteAllText(Path.Combine(Audit,"final_audit.txt"),log.ToString());if(failures.Count>0)throw new InvalidOperationException(string.Join("\n",failures));Debug.Log("[Hsin] Final material audit passed: no remaining non-fur FBX materials; fur preserved.");
 }
 [MenuItem("Tools/Hsin/Review All Material Effects")]
 public static void Review(){
  Directory.CreateDirectory(Audit);var root=Root();CheckShaders(Read());
  var bounds=new Bounds(root.transform.position+Vector3.up*0.9f,Vector3.zero);foreach(var r in root.GetComponentsInChildren<Renderer>(true))if(r.enabled)bounds.Encapsulate(r.bounds);
  Capture("full_front",bounds.center,ViewForward(),Mathf.Max(1.03f,bounds.extents.y*1.08f));
  Capture("full_angle",bounds.center,Quaternion.Euler(0,25,0)*ViewForward(),Mathf.Max(1.03f,bounds.extents.y*1.08f));
  var face=root.GetComponentsInChildren<Renderer>(true).FirstOrDefault(r=>r.name=="Hsin.Xin.Faces");if(face)Capture("face",face.bounds.center+Vector3.up*0.05f,ViewForward(),0.23f);
  EditorSceneManager.SaveScene(root.scene);CheckShaders(Read());
 }
 static void Capture(string name,Vector3 center,Vector3 forward,float size){GameObject go=null;RenderTexture rt=null;Texture2D tex=null;var previous=RenderTexture.active;
  try{go=new GameObject("Hsin Material Review Camera"){hideFlags=HideFlags.HideAndDontSave};var camera=go.AddComponent<Camera>();camera.clearFlags=CameraClearFlags.SolidColor;camera.backgroundColor=new Color(.18f,.2f,.24f);camera.orthographic=true;camera.orthographicSize=size;camera.nearClipPlane=.01f;camera.farClipPlane=40;camera.transform.position=center-forward*4;camera.transform.LookAt(center,Vector3.up);rt=new RenderTexture(1600,1800,24,RenderTextureFormat.ARGB32,RenderTextureReadWrite.sRGB){antiAliasing=4};rt.Create();camera.targetTexture=rt;camera.Render();RenderTexture.active=rt;tex=new Texture2D(rt.width,rt.height,TextureFormat.RGB24,false,false);tex.ReadPixels(new Rect(0,0,rt.width,rt.height),0,0);tex.Apply();File.WriteAllBytes(Path.Combine(Audit,name+".png"),tex.EncodeToPNG());}
  finally{RenderTexture.active=previous;if(go)UnityEngine.Object.DestroyImmediate(go);if(rt){rt.Release();UnityEngine.Object.DestroyImmediate(rt);}if(tex)UnityEngine.Object.DestroyImmediate(tex);}
 }
}





