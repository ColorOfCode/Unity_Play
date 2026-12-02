using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;
using UnityEngine.Rendering.Universal.Internal;

namespace ObscuredByClouds.Gameplay
{
    // Owned and disposed by TimeOfDay, independently of the source cloud renderer singleton.
    public sealed class TimeOfDayCloudRendererFeature : ScriptableRendererFeature
    {
        internal TimeOfDay owner;
        CloudPass pass;
        DepthOnlyPass depthPass;
        RenderTargetHandle depthHandle;
        public override void Create() {
            depthHandle.Init("_TodCloudSceneDepth");
            depthPass=new DepthOnlyPass(RenderPassEvent.BeforeRenderingTransparents,RenderQueueRange.opaque,-1);
            pass = new CloudPass();
        }
        public override void AddRenderPasses(ScriptableRenderer renderer, ref RenderingData data)
        {
            if(owner && owner.SelectedSkyMode==TimeOfDay.CloudSkyMode.HDRI)return;
            if (!owner || !owner.isActiveAndEnabled || !owner.VolumetricClouds || !owner.VolumetricClouds.SelectedCloudMaterial) return;
            var camera=data.cameraData.camera;
            if (camera.cameraType==CameraType.Preview || camera.cameraType==CameraType.Reflection
                || data.cameraData.renderType==CameraRenderType.Overlay || camera.orthographic || camera.stereoEnabled) return;
            if (camera.cameraType==CameraType.SceneView && !owner.VolumetricClouds.renderInSceneView) return;
            // Below the cloud base, foreground transparent foliage must blend over the sky.
            // Above it, retain the late composite so clouds remain visible over transparent seas.
            pass.renderPassEvent=owner.VolumetricClouds.skyMode==UDSUnity.UDSVolumetricClouds.CloudMode.DynamicClouds2D
                || camera.transform.position.y<owner.VolumetricClouds.bottomAltitude
                ? RenderPassEvent.BeforeRenderingTransparents
                : (RenderPassEvent)((int)RenderPassEvent.AfterRenderingTransparents+1);
            // SSAO's DepthNormals prepass omits custom shaders with only DepthOnly.
            // Reuse URP's single-sample DepthOnly pass, including alpha clipping and wind.
            depthPass.renderPassEvent=(RenderPassEvent)((int)pass.renderPassEvent-1);
            depthPass.Setup(data.cameraData.cameraTargetDescriptor,depthHandle);
            renderer.EnqueuePass(depthPass);
            pass.owner=owner; pass.renderer=renderer; renderer.EnqueuePass(pass);
        }
        sealed class CloudPass : ScriptableRenderPass
        {
            internal TimeOfDay owner;
            internal ScriptableRenderer renderer;
            readonly int buffer=Shader.PropertyToID("_TimeOfDayCloudBuffer");
            readonly int sourceBuffer=Shader.PropertyToID("_UDSCloudBuffer");
            Material material, source;
            bool allocated;
            public override void OnCameraSetup(CommandBuffer cmd, ref RenderingData data)
            {
                allocated=false;
                if(owner.VolumetricClouds.skyMode==UDSUnity.UDSVolumetricClouds.CloudMode.DynamicClouds2D)return;
                var desc=data.cameraData.cameraTargetDescriptor;
                float scale=owner.VolumetricClouds.resolutionScale;
                desc.width=Mathf.Max(1,Mathf.RoundToInt(desc.width*scale)); desc.height=Mathf.Max(1,Mathf.RoundToInt(desc.height*scale));
                desc.depthBufferBits=0; desc.msaaSamples=1; desc.colorFormat=RenderTextureFormat.ARGBHalf;
                cmd.GetTemporaryRT(buffer,desc,FilterMode.Bilinear);
                allocated=true;
            }
            public override void Execute(ScriptableRenderContext context, ref RenderingData data)
            {
                if (!owner || !owner.VolumetricClouds) return;
                var clouds=owner.VolumetricClouds;
                if (source!=clouds.SelectedCloudMaterial || !material)
                {
                    CoreUtils.Destroy(material); source=clouds.SelectedCloudMaterial;
                    material=new Material(source) { hideFlags=HideFlags.HideAndDontSave };
                }
                bool dynamic2D=clouds.skyMode==UDSUnity.UDSVolumetricClouds.CloudMode.DynamicClouds2D;
                if(dynamic2D)clouds.Apply2D(material,data.cameraData.camera);
                else clouds.Apply(material,data.cameraData.camera);
                material.SetVector("_TodCloudFog",new Vector4(RenderSettings.fog?owner.CloudFogStrength:0,
                    (float)RenderSettings.fogMode,RenderSettings.fogStartDistance,RenderSettings.fogEndDistance));
                material.SetVector("_TodCloudFogShape",new Vector4(Mathf.Max(1,owner.CloudFogDistanceScale),
                    Mathf.Max(100,owner.CloudFogHeight),RenderSettings.fogDensity,owner.transform.position.y));
                Color fog=RenderSettings.fogColor;
                if(QualitySettings.activeColorSpace==ColorSpace.Linear)fog=fog.linear;
                material.SetColor("_TodCloudFogColor",fog);
                var sea=owner.CloudSeaSurface;
                material.SetVector("_TodCloudSeaPlane",new Vector4(sea && sea.gameObject.activeInHierarchy?1:0,sea?sea.position.y:0,0,0));
                material.SetMatrix("_UDSInverseVP",(data.cameraData.GetGPUProjectionMatrix()*data.cameraData.GetViewMatrix()).inverse);
                var cmd=CommandBufferPool.Get("TimeOfDay Clouds");
                if(dynamic2D)
                {
                    CoreUtils.SetRenderTarget(cmd,renderer.cameraColorTarget,ClearFlag.None);
                    cmd.DrawProcedural(Matrix4x4.identity,material,0,MeshTopology.Triangles,3);
                    context.ExecuteCommandBuffer(cmd);CommandBufferPool.Release(cmd);return;
                }
                CoreUtils.SetRenderTarget(cmd,new RenderTargetIdentifier(buffer),ClearFlag.Color,Color.clear);
                cmd.DrawProcedural(Matrix4x4.identity,material,0,MeshTopology.Triangles,3);
                cmd.SetGlobalTexture(sourceBuffer,new RenderTargetIdentifier(buffer));
                CoreUtils.SetRenderTarget(cmd,renderer.cameraColorTarget,ClearFlag.None);
                cmd.DrawProcedural(Matrix4x4.identity,material,1,MeshTopology.Triangles,3);
                context.ExecuteCommandBuffer(cmd); CommandBufferPool.Release(cmd);
            }
            public override void OnCameraCleanup(CommandBuffer cmd) { if(allocated)cmd.ReleaseTemporaryRT(buffer); }
            internal void Dispose() { CoreUtils.Destroy(material); }
        }
        protected override void Dispose(bool disposing) { pass?.Dispose(); }
    }
}
