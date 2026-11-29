Shader "Hidden/Hsin/Hair Local Shadow Depth"
{
 Properties{_AlphaTex("Alpha",2D)="white"{} _UseAlpha("Use Alpha",Float)=0 _Cutoff("Cutoff",Float)=0.1}
 SubShader{Tags{"RenderPipeline"="UniversalPipeline"}
 Pass{Cull Off ZWrite Off ZTest Always Blend One One BlendOp Min ColorMask RG
 HLSLPROGRAM
 #pragma target 4.5
 #pragma vertex Vert
 #pragma fragment Frag
 #pragma multi_compile_instancing
 #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
 TEXTURE2D(_AlphaTex);SAMPLER(sampler_AlphaTex);
 float _HsinCharacterCasterIsFace;float4x4 _HsinHairLocalRasterVP;float4 _HsinHairLocalRasterDepthPlane;
 CBUFFER_START(UnityPerMaterial)
 float _UseAlpha,_Cutoff;float4 _AlphaTex_ST;
 CBUFFER_END
 struct A{float4 positionOS:POSITION;float2 uv:TEXCOORD0;UNITY_VERTEX_INPUT_INSTANCE_ID};
 struct V{float4 positionCS:SV_POSITION;float2 uv:TEXCOORD0;float depth:TEXCOORD1;};
 V Vert(A v){UNITY_SETUP_INSTANCE_ID(v);V o;float4 p=float4(TransformObjectToWorld(v.positionOS.xyz),1);o.positionCS=mul(_HsinHairLocalRasterVP,p);o.uv=v.uv*_AlphaTex_ST.xy+_AlphaTex_ST.zw;o.depth=dot(_HsinHairLocalRasterDepthPlane,p);return o;}
 float4 Frag(V i):SV_Target{if(_UseAlpha>0.5)clip(SAMPLE_TEXTURE2D(_AlphaTex,sampler_AlphaTex,i.uv).a-_Cutoff);float depth=i.depth+4.0*max(abs(ddx(i.depth)),abs(ddy(i.depth)));depth=saturate(depth);return float4(depth,lerp(depth,1.0,_HsinCharacterCasterIsFace),0,0);}
 ENDHLSL}
 }FallBack Off
}
