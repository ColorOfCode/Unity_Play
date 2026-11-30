using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

// Runs after URP has prepared the frame, before opaque character shading;
// nearest-surface bangs depth runs after opaques, before alpha blending.
public sealed class HsinCharacterRenderFeature:ScriptableRendererFeature {
 sealed class ShadowPass:ScriptableRenderPass {
  public override void Execute(ScriptableRenderContext context,ref RenderingData data){
   #if UNITY_EDITOR
   bool asyncCompilation=UnityEditor.ShaderUtil.allowAsyncCompilation;UnityEditor.ShaderUtil.allowAsyncCompilation=false;
   #endif
   try{foreach(var b in Object.FindObjectsOfType<HsinShaderBindings>())if(b.isActiveAndEnabled)b.RenderLocalShadows(data.cameraData.camera);}
   finally{
    #if UNITY_EDITOR
    UnityEditor.ShaderUtil.allowAsyncCompilation=asyncCompilation;
    #endif
   }
  }
 }
 sealed class BangsPass:ScriptableRenderPass {
  readonly Dictionary<Material,Material> depthMaterials=new Dictionary<Material,Material>();
  static readonly int Mask=Shader.PropertyToID("_Tex3");
  static readonly int[] Scalars={Shader.PropertyToID("_DefaultUV"),Shader.PropertyToID("_BangsOpacity"),Shader.PropertyToID("_BangsOpacityStrength"),Shader.PropertyToID("_Cutoff")};
  static readonly int[] Vectors={Shader.PropertyToID("_P54"),Shader.PropertyToID("_P55"),Shader.PropertyToID("_P56"),Shader.PropertyToID("_P57"),Shader.PropertyToID("_P58")};
  Shader depthShader;
  Material DepthMaterial(Material source){
   if(!source)return null;
   if(!depthShader)depthShader=Resources.Load<Shader>("HsinBangsNearestDepth");
   if(!depthShader||!depthShader.isSupported)return null;
   if(!depthMaterials.TryGetValue(source,out var depth)||!depth){depth=CoreUtils.CreateEngineMaterial(depthShader);depthMaterials[source]=depth;}
   depth.SetTexture(Mask,source.GetTexture(Mask));
   foreach(int id in Scalars)depth.SetFloat(id,source.GetFloat(id));
   foreach(int id in Vectors)depth.SetVector(id,source.GetVector(id));
   return depth;
  }
  public void Dispose(){foreach(var m in depthMaterials.Values)CoreUtils.Destroy(m);depthMaterials.Clear();}
  public override void Execute(ScriptableRenderContext context,ref RenderingData data){
   if(data.cameraData.cameraType==CameraType.Preview)return;
   var cmd=CommandBufferPool.Get("Hsin bangs nearest transparent surface");
   try{foreach(var b in Object.FindObjectsOfType<HsinShaderBindings>())if(b.isActiveAndEnabled)foreach(var r in b.GetComponentsInChildren<Renderer>())if(r.enabled&&r.name=="Hsin.Xin.Bangs"){
    // A dedicated one-pass shader isolates depth from the large hair graph's
    // async compilation. Both this shader and Unity's loading fallback use
    // pass 0; never queue the original material's nonzero pass index.
    var depth=DepthMaterial(r.sharedMaterial);
    if(depth&&depth.passCount>0)cmd.DrawRenderer(r,depth,0,0);
   }context.ExecuteCommandBuffer(cmd);}
   finally{CommandBufferPool.Release(cmd);}
  }
 }
 ShadowPass shadows;BangsPass bangs;
 public override void Create(){bangs?.Dispose();shadows=new ShadowPass{renderPassEvent=RenderPassEvent.BeforeRenderingOpaques};bangs=new BangsPass{renderPassEvent=RenderPassEvent.BeforeRenderingTransparents};}
 protected override void Dispose(bool disposing){bangs?.Dispose();bangs=null;}
 public override void AddRenderPasses(ScriptableRenderer renderer,ref RenderingData data){if(data.cameraData.cameraType==CameraType.Reflection||data.cameraData.cameraType==CameraType.Preview)return;renderer.EnqueuePass(shadows);renderer.EnqueuePass(bangs);}
}
