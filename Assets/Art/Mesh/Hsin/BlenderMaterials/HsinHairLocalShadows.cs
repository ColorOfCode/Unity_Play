using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;

// Kept under its original name to preserve existing component references.
// Two character-local maps: full silhouette and a head detail region.
public sealed class HsinHairLocalShadows : IDisposable {
 readonly HsinShaderBindings owner;
 readonly List<Renderer> renderers=new List<Renderer>();
 readonly MaterialPropertyBlock block=new MaterialPropertyBlock();
 readonly List<Material> fallbackMaterials=new List<Material>();
 sealed class Map { public RenderTexture texture;public Matrix4x4 uv,raster;public Vector4 depth,geometry; }
 readonly Map body=new Map(),head=new Map();
 Renderer face;bool preparedActive;
 public Texture DebugTexture=>body.texture;
 public Texture HeadDebugTexture=>head.texture;
 public HsinHairLocalShadows(HsinShaderBindings binding){owner=binding;Cache();}
 public void Cache(){renderers.Clear();renderers.AddRange(owner.GetComponentsInChildren<Renderer>(true));face=renderers.Find(r=>r.name=="Hsin.Xin.Faces");}
 static Light MainLight(){if(RenderSettings.sun&&RenderSettings.sun.isActiveAndEnabled&&RenderSettings.sun.type==LightType.Directional)return RenderSettings.sun;Light best=null;float energy=-1;foreach(var l in UnityEngine.Object.FindObjectsOfType<Light>())if(l.isActiveAndEnabled&&l.type==LightType.Directional){float e=l.intensity*l.color.maxColorComponent;if(e>energy){energy=e;best=l;}}return best;}
 public void Update(Camera camera){
  if(camera.cameraType==CameraType.Reflection||camera.cameraType==CameraType.Preview)return;
  var light=MainLight();bool active=owner.hairLocalShadows&&owner.hairShadowStrength>0&&light&&light.shadowStrength>0&&light.intensity>0&&light.shadows!=LightShadows.None;
  Bounds bounds=new Bounds();bool any=false;foreach(var r in renderers)if(Casts(r)){if(!any){bounds=r.bounds;any=true;}else bounds.Encapsulate(r.bounds);}active&=any;
  if(active){
   Ensure(body,owner.hairShadowResolution,"Hsin whole character local shadow");Ensure(head,owner.headShadowResolution,"Hsin head detail local shadow");
   var focus=face?face.bounds:new Bounds(owner.headBone?owner.headBone.position:bounds.center,Vector3.one*.2f);
   float scale=Mathf.Max(.01f,owner.transform.lossyScale.magnitude/Mathf.Sqrt(3));focus.Expand(.18f*scale);
   PrepareMap(light,bounds,bounds,body);PrepareMap(light,focus,bounds,head);
  }
  preparedActive=active;
  foreach(var r in renderers)if(r){r.GetPropertyBlock(block);Bind(body,block,"");Bind(head,block,"Head");block.SetVector("_HsinHairLocalShadowParams",active&&r.receiveShadows?new Vector4(owner.hairShadowBias,owner.hairShadowSoftness,owner.hairShadowStrength*light.shadowStrength,1):Vector4.zero);block.SetVector("_HsinCharacterToLight",light?-light.transform.forward:Vector3.up);r.SetPropertyBlock(block);}
 }
 static void Ensure(Map map,int resolution,string name){resolution=Mathf.ClosestPowerOfTwo(Mathf.Clamp(resolution,512,4096));if(map.texture&&map.texture.width==resolution)return;if(map.texture){map.texture.Release();Destroy(map.texture);}map.texture=new RenderTexture(resolution,resolution,0,name.Contains("head detail")?RenderTextureFormat.RGFloat:RenderTextureFormat.RFloat,RenderTextureReadWrite.Linear){name=name,hideFlags=HideFlags.HideAndDontSave,filterMode=FilterMode.Point,wrapMode=TextureWrapMode.Clamp};map.texture.Create();}
 static void Bind(Map m,MaterialPropertyBlock p,string suffix){p.SetTexture("_HsinHairLocal"+suffix+"ShadowTex",m.texture?(Texture)m.texture:Texture2D.whiteTexture);p.SetMatrix("_HsinHairLocal"+suffix+"WorldToUV",m.uv);p.SetVector("_HsinHairLocal"+suffix+"DepthPlane",m.depth);p.SetVector("_HsinHairLocal"+suffix+"Geometry",m.geometry);}
 public void RenderPrepared(Camera camera){if(!preparedActive||camera.cameraType==CameraType.Reflection||camera.cameraType==CameraType.Preview)return;RenderMap(body);RenderMap(head);}
 void PrepareMap(Light light,Bounds region,Bounds all,Map map){
  Vector3 toLight=-light.transform.forward;float distance=Mathf.Max(.3f,all.extents.magnitude+Vector3.Distance(region.center,all.center)+.1f);
  Vector3 up=Mathf.Abs(Vector3.Dot(toLight,Vector3.up))>.95f?Vector3.forward:Vector3.up;
  var view=Matrix4x4.Scale(new Vector3(1,1,-1))*Matrix4x4.TRS(region.center+toLight*distance,Quaternion.LookRotation(-toLight,up),Vector3.one).inverse;
  float width=.01f,height=.01f;for(int x=-1;x<=1;x+=2)for(int y=-1;y<=1;y+=2)for(int z=-1;z<=1;z+=2){var p=view.MultiplyPoint3x4(region.center+Vector3.Scale(region.extents,new Vector3(x,y,z)));width=Mathf.Max(width,Mathf.Abs(p.x)+.005f);height=Mathf.Max(height,Mathf.Abs(p.y)+.005f);}
  float near=.005f,far=distance*2+.1f,range=far-near;var raster=GL.GetGPUProjectionMatrix(Matrix4x4.Ortho(-width,width,-height,height,near,far),true)*view;
  var uv=Matrix4x4.identity;uv.m00=.5f;uv.m03=.5f;uv.m11=SystemInfo.graphicsUVStartsAtTop?-.5f:.5f;uv.m13=.5f;map.uv=uv*raster;map.raster=raster;
  map.depth=new Vector4(-view.m20/range,-view.m21/range,-view.m22/range,(-view.m23-near)/range);
  map.geometry=new Vector4(1f/map.texture.width,2*Mathf.Max(width,height)/map.texture.width,1f/range,0);
 }
 void RenderMap(Map map){
  var cmd=new CommandBuffer{name="Hsin character local shadow"};var previous=RenderTexture.active;
  try{
   cmd.SetRenderTarget(map.texture);cmd.SetViewport(new Rect(0,0,map.texture.width,map.texture.height));cmd.ClearRenderTarget(false,true,Color.white);
   cmd.SetGlobalMatrix("_HsinHairLocalRasterVP",map.raster);cmd.SetGlobalVector("_HsinHairLocalRasterDepthPlane",map.depth);
   int fallbackIndex=0;
   foreach(var r in renderers)if(Casts(r)){
    cmd.SetGlobalFloat("_HsinCharacterCasterIsFace",r.name=="Hsin.Xin.Faces"?1:0);var mats=r.sharedMaterials;var mesh=r is SkinnedMeshRenderer?((SkinnedMeshRenderer)r).sharedMesh:r.GetComponent<MeshFilter>()?.sharedMesh;if(!mesh)continue;
    for(int slot=0;slot<Mathf.Min(mesh.subMeshCount,mats.Length);slot++){
     var m=mats[slot];if(!m||m.shader.name=="Hsin/Blender/Body Line")continue;
     int pass=m.FindPass("CharacterLocalShadow");
     if(pass>=0){cmd.DrawRenderer(r,m,slot,pass);continue;}
     var shader=Resources.Load<Shader>("HsinHairLocalShadowDepth");if(!shader)continue;
     while(fallbackMaterials.Count<=fallbackIndex)fallbackMaterials.Add(new Material(shader){hideFlags=HideFlags.HideAndDontSave});
     var depthMat=fallbackMaterials[fallbackIndex++];bool alpha=m.IsKeywordEnabled("_ALPHATEST_ON");
     depthMat.SetFloat("_UseAlpha",alpha?1:0);depthMat.SetFloat("_Cutoff",m.HasProperty("_Cutoff")?m.GetFloat("_Cutoff"):.5f);depthMat.SetTexture("_AlphaTex",m.HasProperty("_BaseMap")?m.GetTexture("_BaseMap"):Texture2D.whiteTexture);depthMat.SetVector("_AlphaTex_ST",m.HasProperty("_BaseMap")?new Vector4(m.GetTextureScale("_BaseMap").x,m.GetTextureScale("_BaseMap").y,m.GetTextureOffset("_BaseMap").x,m.GetTextureOffset("_BaseMap").y):new Vector4(1,1,0,0));
     cmd.DrawRenderer(r,depthMat,slot,0);
    }
   }
   Graphics.ExecuteCommandBuffer(cmd);
  }finally{cmd.Release();RenderTexture.active=previous;}
 }
 static bool Casts(Renderer r)=>r&&r.enabled&&r.gameObject.activeInHierarchy&&r.shadowCastingMode!=ShadowCastingMode.Off;
 public void Dispose(){foreach(var r in renderers)if(r){r.GetPropertyBlock(block);block.SetVector("_HsinHairLocalShadowParams",Vector4.zero);r.SetPropertyBlock(block);}foreach(var map in new[]{body,head})if(map.texture){map.texture.Release();Destroy(map.texture);map.texture=null;}foreach(var m in fallbackMaterials)Destroy(m);fallbackMaterials.Clear();}
 static void Destroy(UnityEngine.Object o){if(!o)return;if(Application.isPlaying)UnityEngine.Object.Destroy(o);else UnityEngine.Object.DestroyImmediate(o);}
}
