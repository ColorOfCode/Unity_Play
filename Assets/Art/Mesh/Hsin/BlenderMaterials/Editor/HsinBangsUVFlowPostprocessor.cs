using System;
using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

// Derived fibre directions in the imported UV0 tangent frame. UV0..UV4,
// geometry, skinning and blend shapes remain untouched. The extra stream
// interpolates with the mesh and its tangent frame follows skinning.
public sealed class HsinBangsUVFlowPostprocessor:AssetPostprocessor {
 const string Model="Assets/Art/Mesh/Hsin/Hsin01.fbx";
 public override uint GetVersion(){return 1;}
 void OnPostprocessModel(GameObject root){
  if(assetPath!=Model)return;
  foreach(var r in root.GetComponentsInChildren<SkinnedMeshRenderer>(true))
   if(r.name=="Hsin.Xin.Bangs"&&r.sharedMesh)Bake(r.sharedMesh);
 }
 static void Bake(Mesh mesh){
  int count=mesh.vertexCount;var positions=mesh.vertices;var normals=mesh.normals;var tangents=mesh.tangents;
  if(normals.Length!=count||tangents.Length!=count){Debug.LogWarning("Hsin Bangs UV flow requires imported normals and tangents.");return;}
  for(int ch=5;ch<8;ch++){var existing=new List<Vector4>();mesh.GetUVs(ch,existing);if(existing.Count>0){Debug.LogWarning("Hsin Bangs UV flow skipped: source UV5..UV7 are reserved for existing data.");return;}}
  var originalUV=new List<Vector4>[5];for(int ch=0;ch<5;ch++){originalUV[ch]=new List<Vector4>();mesh.GetUVs(ch,originalUV[ch]);}
  var packed=new Vector4[3][];for(int k=0;k<3;k++)packed[k]=new Vector4[count];
  var triangles=mesh.triangles;int validMask=0;
  for(int ch=0;ch<5;ch++){
   var uv=originalUV[ch];if(uv.Count!=count)continue;var sums=new Vector3[count];bool valid=false;
   for(int ti=0;ti<triangles.Length;ti+=3){
    int a=triangles[ti],b=triangles[ti+1],c=triangles[ti+2];var e1=positions[b]-positions[a];var e2=positions[c]-positions[a];
    var d1=uv[b]-uv[a];var d2=uv[c]-uv[a];float det=d1.x*d2.y-d1.y*d2.x;
    if(Mathf.Abs(det)<=1e-12f)continue;
    var flow=(e2*d1.x-e1*d2.x)/det;float area=Vector3.Cross(e1,e2).magnitude;
    if(flow.sqrMagnitude<=1e-16f||area<=1e-12f)continue;flow=flow.normalized*area;
    sums[a]+=flow;sums[b]+=flow;sums[c]+=flow;valid=true;
   }
   if(!valid)continue;validMask|=1<<ch;
   for(int i=0;i<count;i++){
    var n=normals[i].normalized;var t=new Vector3(tangents[i].x,tangents[i].y,tangents[i].z);t=Vector3.ProjectOnPlane(t,n).normalized;
    var bitangent=Vector3.Cross(n,t)*(tangents[i].w<0?-1:1);var flow=Vector3.ProjectOnPlane(sums[i],n);
    var coeff=new Vector2(Vector3.Dot(flow,t),Vector3.Dot(flow,bitangent));if(coeff.sqrMagnitude>1e-16f)coeff.Normalize();
    int slot=ch/2;if((ch&1)==0){packed[slot][i].x=coeff.x;packed[slot][i].y=coeff.y;}else{packed[slot][i].z=coeff.x;packed[slot][i].w=coeff.y;}
   }
  }
  for(int i=0;i<count;i++){packed[2][i].z=validMask;packed[2][i].w=1;}
  for(int ch=0;ch<3;ch++)mesh.SetUVs(ch+5,new List<Vector4>(packed[ch]));
  for(int ch=0;ch<5;ch++){var check=new List<Vector4>();mesh.GetUVs(ch,check);if(!check.SequenceEqual(originalUV[ch]))throw new InvalidOperationException("Hsin UV flow modified source UV"+ch);}
  if(mesh.vertexCount!=count||!mesh.vertices.SequenceEqual(positions)||!mesh.normals.SequenceEqual(normals)||!mesh.tangents.SequenceEqual(tangents))throw new InvalidOperationException("Hsin UV flow modified source geometry");
 }
}
