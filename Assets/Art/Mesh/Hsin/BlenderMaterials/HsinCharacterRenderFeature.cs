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
  public override void Execute(ScriptableRenderContext context,ref RenderingData data){
   if(data.cameraData.cameraType==CameraType.Preview)return;
   #if UNITY_EDITOR
   // The editor's temporary loading shader has only pass 0. Resolve the
   // requested depth pass synchronously before queuing its pass index.
   bool asyncCompilation=UnityEditor.ShaderUtil.allowAsyncCompilation;UnityEditor.ShaderUtil.allowAsyncCompilation=false;
   #endif
   var cmd=CommandBufferPool.Get("Hsin bangs nearest transparent surface");
   try{foreach(var b in Object.FindObjectsOfType<HsinShaderBindings>())foreach(var r in b.GetComponentsInChildren<Renderer>())if(r.enabled&&r.name=="Hsin.Xin.Bangs"){
    var m=r.sharedMaterial;int pass=m?m.FindPass("BangsNearestDepth"):-1;
    if(pass>=0){
     #if UNITY_EDITOR
     if(!m.SetPass(pass))continue;
     #endif
     cmd.DrawRenderer(r,m,0,pass);
    }
   }context.ExecuteCommandBuffer(cmd);}
   finally{CommandBufferPool.Release(cmd);
    #if UNITY_EDITOR
    UnityEditor.ShaderUtil.allowAsyncCompilation=asyncCompilation;
    #endif
   }
  }
 }
 ShadowPass shadows;BangsPass bangs;
 public override void Create(){shadows=new ShadowPass{renderPassEvent=RenderPassEvent.BeforeRenderingOpaques};bangs=new BangsPass{renderPassEvent=RenderPassEvent.BeforeRenderingTransparents};}
 public override void AddRenderPasses(ScriptableRenderer renderer,ref RenderingData data){if(data.cameraData.cameraType==CameraType.Reflection||data.cameraData.cameraType==CameraType.Preview)return;renderer.EnqueuePass(shadows);renderer.EnqueuePass(bangs);}
}
