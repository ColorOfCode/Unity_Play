using System;
using System.Linq;
using UnityEditor;
using UnityEngine;
public static class HairQuadraticTools {
 public const string ShaderName="HairShaders/HairShader2_AS_RRF_Mod1_Quadratic";
 public static Mesh MeshOf(Renderer r){return r is SkinnedMeshRenderer?((SkinnedMeshRenderer)r).sharedMesh:r.GetComponent<MeshFilter>()?.sharedMesh;}
 public static void Fit(Material material,Renderer renderer){
  var mesh=MeshOf(renderer);if(!mesh)return;
  Vector3 axis=renderer.transform.InverseTransformDirection(Vector3.up).normalized;
  var b=mesh.bounds;float min=float.PositiveInfinity,max=float.NegativeInfinity;
  for(int i=0;i<8;i++){var p=b.center+Vector3.Scale(b.extents,new Vector3((i&1)==0?-1:1,(i&2)==0?-1:1,(i&4)==0?-1:1));float h=Vector3.Dot(p,axis);min=Mathf.Min(min,h);max=Mathf.Max(max,h);}
  material.SetVector("_QuadraticHeightAxis",axis);material.SetVector("_QuadraticHeightRange",new Vector4(min,max,0,0));
 }
 [MenuItem("Tools/Hair Shader/Quadratic/Fit Ring Height To Selected Mesh")]
 public static void FitSelected(){
  int fitted=0;foreach(var go in Selection.gameObjects)foreach(var r in go.GetComponentsInChildren<Renderer>(true))foreach(var m in r.sharedMaterials.Where(m=>m&&m.shader.name==ShaderName).Distinct()){
   Undo.RecordObject(m,"Fit Quadratic hair ring height");Fit(m,r);EditorUtility.SetDirty(m);fitted++;
  }
  if(fitted==0)Debug.LogWarning("Select a hair mesh using the Quadratic shader, then run Fit Ring Height To Selected Mesh.");
  else {AssetDatabase.SaveAssets();Debug.Log("Fitted Quadratic ring height for "+fitted+" material assignments.");}
 }
}
