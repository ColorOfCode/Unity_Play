using System.Collections.Generic;
using UnityEngine;using UnityEngine.Rendering;using UnityEngine.Rendering.Universal;
// Reuse the existing alpha-depth shader without overwriting scene depth.
public sealed class Q2Bangs2DepthFeature:ScriptableRendererFeature {
 sealed class DepthPass:ScriptableRenderPass {
  static readonly int DepthId=Shader.PropertyToID("_Q2_BangsNearestDepthTexture");
  readonly MaterialPropertyBlock outlineBlock=new MaterialPropertyBlock();
  readonly Dictionary<Material,Material> cache=new Dictionary<Material,Material>();
  public void Dispose(){foreach(var m in cache.Values)CoreUtils.Destroy(m);cache.Clear();}
  public override void OnCameraSetup(CommandBuffer cmd,ref RenderingData data){
   var d=data.cameraData.cameraTargetDescriptor;d.colorFormat=RenderTextureFormat.Depth;d.depthBufferBits=32;d.msaaSamples=1;d.bindMS=false;
   cmd.GetTemporaryRT(DepthId,d,FilterMode.Point);ConfigureTarget(new RenderTargetIdentifier(DepthId));ConfigureClear(ClearFlag.Depth,Color.black);
  }
  public override void Execute(ScriptableRenderContext context,ref RenderingData data){
   var shader=Resources.Load<Shader>("HsinBangsNearestDepth");if(!shader)return;
   var cmd=CommandBufferPool.Get("Q2 Bangs2 nearest surface");try{foreach(var r in Object.FindObjectsOfType<Renderer>()){
    var m=r.sharedMaterial;if(!r.enabled||!m||m.shader.name!="Quadratic2/Bangs/Q2_Bangs_ASE")continue;
    // Renderer-local binding: follow the Q2 shader, independent of object name.
    // Preserve the head vectors and other existing per-renderer bindings.
    r.GetPropertyBlock(outlineBlock);
    outlineBlock.SetTexture("_BangsOutlineMask",m.GetTexture("_Tex3"));
    outlineBlock.SetVector("_BangsOutlineParams",new Vector4(m.GetFloat("_Q2_101"),.35f,1,1));
    outlineBlock.SetVector("_BangsOutlineRamp",new Vector4(m.GetFloat("_Q2_105"),m.GetFloat("_Q2_107"),0,0));
    outlineBlock.SetVector("_BangsOutlineMaskWeights",new Vector4(1,0,0,0));
    outlineBlock.SetColor("_BangsOutlineLow",m.GetColor("_Q2_106"));
    outlineBlock.SetColor("_BangsOutlineHigh",m.GetColor("_Q2_108"));
    r.SetPropertyBlock(outlineBlock);
    if(!cache.TryGetValue(m,out var depth)||!depth){depth=CoreUtils.CreateEngineMaterial(shader);cache[m]=depth;}
    depth.SetTexture("_Tex3",m.GetTexture("_Tex3"));depth.SetFloat("_DefaultUV",m.GetFloat("_Q2_101"));depth.SetFloat("_BangsOpacity",.35f);depth.SetFloat("_BangsOpacityStrength",1);depth.SetFloat("_Cutoff",.01f);
    depth.SetVector("_P54",new Vector4(1,0,0,0));depth.SetVector("_P55",new Vector4(m.GetFloat("_Q2_105"),0,0,0));depth.SetVector("_P56",new Vector4(m.GetFloat("_Q2_107"),0,0,0));depth.SetColor("_P57",m.GetColor("_Q2_106"));depth.SetColor("_P58",m.GetColor("_Q2_108"));cmd.DrawRenderer(r,depth,0,0);
   }cmd.SetGlobalTexture(DepthId,new RenderTargetIdentifier(DepthId));cmd.SetGlobalFloat("_Q2_BangsDepthAvailable",1);context.ExecuteCommandBuffer(cmd);
   }finally{CommandBufferPool.Release(cmd);}
  }
  public override void OnCameraCleanup(CommandBuffer cmd){cmd.ReleaseTemporaryRT(DepthId);cmd.SetGlobalFloat("_Q2_BangsDepthAvailable",0);}
 }
 DepthPass pass;
 public override void Create(){pass?.Dispose();pass=new DepthPass{renderPassEvent=RenderPassEvent.BeforeRenderingTransparents};}
 protected override void Dispose(bool disposing){pass?.Dispose();}
 public override void AddRenderPasses(ScriptableRenderer renderer,ref RenderingData data){if(data.cameraData.cameraType!=CameraType.Reflection&&data.cameraData.cameraType!=CameraType.Preview)renderer.EnqueuePass(pass);}
}
