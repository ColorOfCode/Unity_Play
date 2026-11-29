using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;
using UnityEngine.SceneManagement;
public static class HsinMaterialAudit {
 [Serializable] public class Report {public string scene;public bool dirty;public Item[] renderers;}
 [Serializable] public class Item {public string name;public string mesh;public int vertices;public int[] uvCounts;public Slot[] slots;}
 [Serializable] public class Slot {public int index;public string name;public string path;public string shader;public long indices;}
 [MenuItem("Tools/Hsin/Audit All Imported Materials")]
 public static void Run(){
 try {
 var scene=SceneManager.GetActiveScene();var rows=new List<Item>();
 foreach(var renderer in scene.GetRootGameObjects().SelectMany(x=>x.GetComponentsInChildren<Renderer>(true))) {
  Mesh mesh=renderer is SkinnedMeshRenderer?((SkinnedMeshRenderer)renderer).sharedMesh:renderer.GetComponent<MeshFilter>()?.sharedMesh;
  if(!mesh)continue;
  var uvs=new int[8];for(int i=0;i<8;i++){var list=new List<Vector4>();mesh.GetUVs(i,list);uvs[i]=list.Count;}
  rows.Add(new Item{name=renderer.name,mesh=mesh.name,vertices=mesh.vertexCount,uvCounts=uvs,slots=renderer.sharedMaterials.Select((m,i)=>new Slot{index=i,name=m?m.name:"",shader=m?m.shader.name:"",path=AssetDatabase.GetAssetPath(m),indices=i<mesh.subMeshCount?mesh.GetIndexCount(i):0}).ToArray()});
 }
 Directory.CreateDirectory(Path.GetFullPath("Temp/HsinAllMaterialTransfer"));
 File.WriteAllText(Path.GetFullPath("Temp/HsinAllMaterialTransfer/imported_slots.json"),JsonUtility.ToJson(new Report{scene=scene.path,dirty=scene.isDirty,renderers=rows.ToArray()},true));
 Debug.Log("[Hsin] Full imported material audit finished.");
 }catch(Exception e){Debug.LogException(e);}
 }
}


