Shader "Hsin/Blender/Bangs Outline"
{
 Properties {
  [MainColor] _OutlineColor("Outline Color",Color)=(0.21585622,0.25818297,0.34192038,1)
  _OutlineWidth("Outline Width",Range(0,0.003))=0.0005
  [HideInInspector] _BangsOutlineMask("Linked Bangs Opacity Mask",2D)="white"{}
  [HideInInspector] _BangsOutlineParams("UV, Opacity, Strength, Tint Alpha",Vector)=(0,.35,1,1)
  [HideInInspector] _BangsOutlineRamp("Mask Ramp Start / End",Vector)=(.01,.99,0,0)
  [HideInInspector] _BangsOutlineMaskWeights("Mask Channels",Vector)=(1,0,0,0)
  [HideInInspector] _BangsOutlineLow("Mask Ramp Low",Vector)=(.35,.35,.35,1)
  [HideInInspector] _BangsOutlineHigh("Mask Ramp High",Vector)=(1,1,1,1)
 }
 SubShader {
  Tags {"RenderPipeline"="UniversalPipeline" "RenderType"="Transparent" "Queue"="Transparent+1"}
  Pass {
   Name "BangsOutline"
   Tags {"LightMode"="SRPDefaultUnlit"}
   Cull Front ZWrite Off ZTest LEqual Blend SrcAlpha OneMinusSrcAlpha
   HLSLPROGRAM
   #pragma target 3.5
   #pragma editor_sync_compilation
   #pragma vertex Vert
   #pragma fragment Frag
   #pragma multi_compile_instancing
   #pragma multi_compile_fog
   #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
   TEXTURE2D(_BangsOutlineMask);SAMPLER(sampler_Hsin_linear_repeat);
   CBUFFER_START(UnityPerMaterial)
   float4 _OutlineColor,_BangsOutlineParams,_BangsOutlineRamp,_BangsOutlineMaskWeights,_BangsOutlineLow,_BangsOutlineHigh;
   float _OutlineWidth;
   CBUFFER_END
   struct Attributes {float4 positionOS:POSITION;float3 normalOS:NORMAL;float2 uv0:TEXCOORD0;float2 uv1:TEXCOORD1;float2 uv2:TEXCOORD2;float2 uv3:TEXCOORD3;float2 uv4:TEXCOORD4;UNITY_VERTEX_INPUT_INSTANCE_ID};
   struct Varyings {float4 positionCS:SV_POSITION;float2 uv:TEXCOORD0;float fog:TEXCOORD1;UNITY_VERTEX_INPUT_INSTANCE_ID UNITY_VERTEX_OUTPUT_STEREO};
   Varyings Vert(Attributes i){
    Varyings o=(Varyings)0;UNITY_SETUP_INSTANCE_ID(i);UNITY_TRANSFER_INSTANCE_ID(i,o);UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
    // The current FBX contains only the hair surface. Recreate the former
    // inverted shell in this draw, after Unity has applied skinning.
    float3 p=TransformObjectToWorld(i.positionOS.xyz);
    float scale=length(TransformObjectToWorldDir(float3(1,0,0),false));
    p+=TransformObjectToWorldNormal(i.normalOS)*(_OutlineWidth*scale);
    o.positionCS=TransformWorldToHClip(p);o.fog=ComputeFogFactor(o.positionCS.z);
    int channel=(int)round(_BangsOutlineParams.x);
    o.uv=channel==1?i.uv1:channel==2?i.uv2:channel==3?i.uv3:channel==4?i.uv4:i.uv0;return o;
   }
   half4 Frag(Varyings i):SV_Target{
    UNITY_SETUP_INSTANCE_ID(i);UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(i);
    // Match the base Bangs graph's alpha, without changing its nearest-depth
    // pass. In particular the outline never writes opaque depth over eyes.
    float mask=dot(SAMPLE_TEXTURE2D(_BangsOutlineMask,sampler_Hsin_linear_repeat,i.uv),_BangsOutlineMaskWeights);
    float ramp=saturate((mask-_BangsOutlineRamp.x)/max(_BangsOutlineRamp.y-_BangsOutlineRamp.x,1e-7));
    float value=dot(lerp(_BangsOutlineLow.rgb,_BangsOutlineHigh.rgb,ramp),float3(.2126,.7152,.0722));
    float opacity=lerp(1.0,lerp(_BangsOutlineParams.y,1.0,saturate((value-.35)/.65)),_BangsOutlineParams.z);
    float alpha=saturate(opacity*_BangsOutlineParams.w*_OutlineColor.a);clip(alpha-.0001);
    return half4(MixFog(_OutlineColor.rgb,i.fog),alpha);
   }
   ENDHLSL
  }
 }
 FallBack Off
}
