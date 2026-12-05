using System;
using UnityEngine;

[ExecuteAlways, DisallowMultipleComponent]
public sealed class HsinShaderBindings : MonoBehaviour
{
    public enum SkinEnvironmentMode { FollowSkybox, Disabled, Enabled }
    [Header("Shared Face / Body Skin Lighting")]
    [Tooltip("FollowSkybox: use scene environment only when Lighting / Environment has a Skybox Material. Disabled: calibrate Blender-style skin without sky lighting.")]
    public SkinEnvironmentMode skinEnvironment = SkinEnvironmentMode.FollowSkybox;
    [Range(0,2)] public float skinEnvironmentStrength = 1;
    [Range(0,1)] public float skinReflectionStrength = 0.2f;
    [Header("Character Local Shadows (Body + Head)")]
    public bool hairLocalShadows = true;
    [Range(512,4096)] public int hairShadowResolution = 4096;
    [Range(512,4096)] public int headShadowResolution = 4096;
    [Range(0,1)] public float hairShadowStrength = 1;
    [Tooltip("World-space depth bias in metres; independent of character shadow depth range.")]
    [Range(0,0.003f)] public float hairShadowBias = 0.00015f;
    [Range(0,4)] public float hairShadowSoftness = 1.5f;
    HsinHairLocalShadows localHairShadows;
    public Texture HeadShadowDebugTexture { get { return localHairShadows?.HeadDebugTexture; } }
    public Texture HairShadowDebugTexture { get { return localHairShadows?.DebugTexture; } }
    Renderer[] skinRenderers;
    public Transform headBone;
    public Vector3 headForwardLocal = Vector3.forward;
    public Vector3 headRightLocal = Vector3.right;
    public Renderer[] targets = Array.Empty<Renderer>();
    MaterialPropertyBlock block;
    void OnEnable() {
        CacheSkinRenderers(); UpdateBindings();
        UnityEngine.Rendering.RenderPipelineManager.beginCameraRendering-=BeforeCameraRendering;
        UnityEngine.Rendering.RenderPipelineManager.beginCameraRendering+=BeforeCameraRendering;
    }
    void OnDisable() { localHairShadows?.Dispose();localHairShadows=null; UnityEngine.Rendering.RenderPipelineManager.beginCameraRendering-=BeforeCameraRendering; }
    void BeforeCameraRendering(UnityEngine.Rendering.ScriptableRenderContext context,Camera camera) { UpdateBindings();if(localHairShadows==null)localHairShadows=new HsinHairLocalShadows(this);localHairShadows.Update(camera); }
    public void RenderLocalShadows(Camera camera) { localHairShadows?.RenderPrepared(camera); }
    void OnValidate() { CacheSkinRenderers(); UpdateBindings(); }
    void CacheSkinRenderers() {
        var found=new System.Collections.Generic.List<Renderer>();
        foreach(var renderer in GetComponentsInChildren<Renderer>(true))
            foreach(var material in renderer.sharedMaterials)
                if(material && (material.shader.name=="Hsin/Blender/Body Skin" || material.shader.name=="Hsin/Blender/Shared Face 06")) { found.Add(renderer);break; }
        skinRenderers=found.ToArray();localHairShadows?.Cache();
    }
    void LateUpdate() { UpdateBindings(); }
    public void UpdateBindings()
    {
        if(block==null)block=new MaterialPropertyBlock();
        bool environment=skinEnvironment==SkinEnvironmentMode.Enabled || (skinEnvironment==SkinEnvironmentMode.FollowSkybox && RenderSettings.skybox);
        float environmentAmount=environment?skinEnvironmentStrength:0;
        float reflectionAmount=environment?skinReflectionStrength:0;
        if(skinRenderers==null)CacheSkinRenderers();
        foreach(var skinRenderer in skinRenderers) {
            if(!skinRenderer)continue;
            skinRenderer.GetPropertyBlock(block);
            block.SetFloat("_SkinEnvironmentInfluence",environmentAmount);
            block.SetFloat("_SkinReflectionInfluence",reflectionAmount);
            skinRenderer.SetPropertyBlock(block);
        }
        var forward=headBone?headBone.TransformDirection(headForwardLocal).normalized:transform.forward;
        var right=headBone?headBone.TransformDirection(headRightLocal).normalized:transform.right;
        foreach(var renderer in targets) {
            if(!renderer)continue;
            Mesh mesh=renderer is SkinnedMeshRenderer?((SkinnedMeshRenderer)renderer).sharedMesh:renderer.GetComponent<MeshFilter>()?.sharedMesh;
            if(!mesh)continue;
            renderer.GetPropertyBlock(block);
            block.SetVector("_BoundsMin",mesh.bounds.min);
            block.SetVector("_BoundsSize",mesh.bounds.size);
            block.SetVector("_HeadForward",forward);
            block.SetVector("_HeadRight",right);
            // Head-attached origin makes the extra hair lobe follow animation and character scale.
            var hairHead=headBone?headBone:transform;
            var headScale=hairHead.lossyScale;
            float hairScale=(Mathf.Abs(headScale.x)+Mathf.Abs(headScale.y)+Mathf.Abs(headScale.z))/3f;
            block.SetVector("_HairHeadOriginWS",new Vector4(hairHead.position.x,hairHead.position.y,hairHead.position.z,hairScale));
            BindBangsOutline(renderer,block);
            renderer.SetPropertyBlock(block);
        }
    }
    static void BindBangsOutline(Renderer renderer,MaterialPropertyBlock properties)
    {
        if(renderer.name!="Hsin.Xin.Bangs")return;
        var source=renderer.sharedMaterial;
        if(!source||!source.HasProperty("_BangsOpacity"))return;
        // Separate property names leave the base hair and its existing depth
        // pass untouched, while keeping the restored contour's alpha in sync.
        properties.SetTexture("_BangsOutlineMask",source.GetTexture("_Tex3"));
        properties.SetVector("_BangsOutlineParams",new Vector4(source.GetFloat("_DefaultUV"),source.GetFloat("_BangsOpacity"),source.GetFloat("_BangsOpacityStrength"),source.GetColor("_Tint").a));
        properties.SetVector("_BangsOutlineRamp",new Vector4(source.GetVector("_P55").x,source.GetVector("_P56").x,0,0));
        properties.SetVector("_BangsOutlineMaskWeights",source.GetVector("_P54"));
        properties.SetVector("_BangsOutlineLow",source.GetVector("_P57"));
        properties.SetVector("_BangsOutlineHigh",source.GetVector("_P58"));
    }
}
