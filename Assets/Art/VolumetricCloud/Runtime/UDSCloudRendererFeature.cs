using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace UDSUnity
{
    public sealed class UDSCloudRendererFeature : ScriptableRendererFeature
    {
        CloudPass pass;
        public override void Create() { pass=new CloudPass { renderPassEvent=RenderPassEvent.BeforeRenderingTransparents }; }
        public override void AddRenderPasses(ScriptableRenderer renderer,ref RenderingData data) {
            var settings=UDSVolumetricClouds.Active;
            if(!settings || !settings.isActiveAndEnabled || !settings.SelectedCloudMaterial)return;
            var camera=data.cameraData.camera;
            if(camera.cameraType==CameraType.Preview || camera.cameraType==CameraType.Reflection || data.cameraData.renderType==CameraRenderType.Overlay)return;
            if(camera.cameraType==CameraType.SceneView && !settings.renderInSceneView)return;
            if(camera.orthographic || camera.stereoEnabled)return;
            pass.settings=settings;
            pass.renderer=renderer;
            renderer.EnqueuePass(pass);
        }
        sealed class CloudPass : ScriptableRenderPass
        {
            internal UDSVolumetricClouds settings;
            internal ScriptableRenderer renderer;
            readonly int buffer=Shader.PropertyToID("_UDSCloudBuffer");
            Material material;
            Material source;
            bool allocated;
            public CloudPass() { ConfigureInput(ScriptableRenderPassInput.Depth); }
            public override void OnCameraSetup(CommandBuffer cmd,ref RenderingData data) {
                allocated=false;
                if(settings.skyMode==UDSVolumetricClouds.CloudMode.DynamicClouds2D)return;
                var desc=data.cameraData.cameraTargetDescriptor;
                desc.width=Mathf.Max(1,Mathf.RoundToInt(desc.width*settings.resolutionScale));
                desc.height=Mathf.Max(1,Mathf.RoundToInt(desc.height*settings.resolutionScale));
                desc.depthBufferBits=0;desc.msaaSamples=1;desc.colorFormat=RenderTextureFormat.ARGBHalf;
                cmd.GetTemporaryRT(buffer,desc,FilterMode.Bilinear);
                allocated=true;
            }
            public override void Execute(ScriptableRenderContext context,ref RenderingData data) {
                if(source!=settings.SelectedCloudMaterial || !material) {
                    CoreUtils.Destroy(material);
                    source=settings.SelectedCloudMaterial;
                    material=new Material(source) {hideFlags=HideFlags.HideAndDontSave};
                }
                if(settings.skyMode==UDSVolumetricClouds.CloudMode.DynamicClouds2D)settings.Apply2D(material,data.cameraData.camera);
                else settings.Apply(material,data.cameraData.camera);
                material.SetMatrix("_UDSInverseVP",(data.cameraData.GetGPUProjectionMatrix()*data.cameraData.GetViewMatrix()).inverse);
                var cmd=CommandBufferPool.Get("UDS Clouds / "+settings.skyMode);
                if(settings.skyMode==UDSVolumetricClouds.CloudMode.DynamicClouds2D) {
                    CoreUtils.SetRenderTarget(cmd,renderer.cameraColorTarget,ClearFlag.None);
                    cmd.DrawProcedural(Matrix4x4.identity,material,0,MeshTopology.Triangles,3);
                    context.ExecuteCommandBuffer(cmd);CommandBufferPool.Release(cmd);return;
                }
                CoreUtils.SetRenderTarget(cmd,new RenderTargetIdentifier(buffer),ClearFlag.Color,Color.clear);
                cmd.DrawProcedural(Matrix4x4.identity,material,0,MeshTopology.Triangles,3);
                cmd.SetGlobalTexture(buffer,new RenderTargetIdentifier(buffer));
                CoreUtils.SetRenderTarget(cmd,renderer.cameraColorTarget,ClearFlag.None);
                cmd.DrawProcedural(Matrix4x4.identity,material,1,MeshTopology.Triangles,3);
                context.ExecuteCommandBuffer(cmd);
                CommandBufferPool.Release(cmd);
            }
            public override void OnCameraCleanup(CommandBuffer cmd) { if(allocated)cmd.ReleaseTemporaryRT(buffer); }
            internal void Dispose() { CoreUtils.Destroy(material); }
        }
        protected override void Dispose(bool disposing) { pass?.Dispose(); }
    }
}
