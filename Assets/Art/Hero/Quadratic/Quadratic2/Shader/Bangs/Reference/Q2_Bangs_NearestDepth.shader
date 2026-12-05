Shader "Hidden/Quadratic2/Bangs/Nearest Depth Reference"
{
 Properties {
  _Tex3("Bangs Opacity Mask",2D)="white"{}
  _DefaultUV("UV Channel",Float)=0
  _BangsOpacity("Transparent Area Opacity",Float)=0.35
  _BangsOpacityStrength("Transparency Strength",Float)=1
  _Cutoff("Depth Cutoff",Float)=0.1
  _P54("Mask Channels",Vector)=(1,0,0,0)
  _P55("Ramp Start",Vector)=(0.01,0,0,0)
  _P56("Ramp End",Vector)=(0.99,0,0,0)
  _P57("Ramp Start Color",Vector)=(0.35,0.35,0.35,1)
  _P58("Ramp End Color",Vector)=(1,1,1,1)
 }
 SubShader {
  Tags {"RenderPipeline"="UniversalPipeline"}
  Pass {
   Name "BangsNearestDepth"
   Cull Off ZWrite On ZTest LEqual ColorMask 0
   HLSLPROGRAM
   #pragma target 3.5
   #pragma editor_sync_compilation
   #pragma vertex Vert
   #pragma fragment Frag
   #pragma multi_compile_instancing
   #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
   TEXTURE2D(_Tex3);SAMPLER(sampler_Hsin_linear_repeat);
   CBUFFER_START(UnityPerMaterial)
   float4 _P54,_P55,_P56,_P57,_P58;
   float _DefaultUV,_BangsOpacity,_BangsOpacityStrength,_Cutoff;
   CBUFFER_END
   struct Attributes {float4 positionOS:POSITION;float2 uv0:TEXCOORD0;float2 uv1:TEXCOORD1;float2 uv2:TEXCOORD2;float2 uv3:TEXCOORD3;float2 uv4:TEXCOORD4;UNITY_VERTEX_INPUT_INSTANCE_ID};
   struct Varyings {float4 positionCS:SV_POSITION;float2 uv:TEXCOORD0;UNITY_VERTEX_INPUT_INSTANCE_ID UNITY_VERTEX_OUTPUT_STEREO};
   Varyings Vert(Attributes i){
    Varyings o=(Varyings)0;UNITY_SETUP_INSTANCE_ID(i);UNITY_TRANSFER_INSTANCE_ID(i,o);UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
    o.positionCS=TransformObjectToHClip(i.positionOS.xyz);
    int channel=(int)round(_DefaultUV);o.uv=channel==1?i.uv1:channel==2?i.uv2:channel==3?i.uv3:channel==4?i.uv4:i.uv0;return o;
   }
   half4 Frag(Varyings i):SV_Target {
    UNITY_SETUP_INSTANCE_ID(i);UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(i);
    // Exact alpha-only subset of HSGraphHair / HSDepth, with the same
    // property names so renderer property-block overrides remain valid.
    float mask=dot(SAMPLE_TEXTURE2D(_Tex3,sampler_Hsin_linear_repeat,i.uv),_P54);
    float4 ramp=lerp(_P57,_P58,saturate((mask-_P55.x)/max(_P56.x-_P55.x,1e-7)));
    float value=dot(ramp.rgb,float3(0.2126,0.7152,0.0722));
    float opacity=lerp(1.0,lerp(_BangsOpacity,1.0,saturate((value-.35)/.65)),_BangsOpacityStrength);
    clip(opacity-max(_Cutoff,.01));return 0;
   }
   ENDHLSL
  }
 }
 FallBack Off
}
