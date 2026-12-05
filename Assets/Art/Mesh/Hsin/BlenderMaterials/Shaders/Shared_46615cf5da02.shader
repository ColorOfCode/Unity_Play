Shader "Hsin/Blender/Shared Tail 08"
{
Properties{
[MainColor] _Tint ("Overall Tint", Color) = (1,1,1,1)
_LightGain ("Light Response", Range(0,2)) = 1
_SrcBlend ("Source Blend", Float) = 1
_DstBlend ("Destination Blend", Float) = 0
_ZWrite ("Write Depth", Float) = 1
_Cull ("Cull Mode", Float) = 0
_AlphaClip ("Alpha Clip", Float) = 0
_Cutoff ("Alpha Cutoff", Range(0,1)) = 0.1
[HideInInspector] _DefaultUV ("Default UV Channel", Float) = 0
[HideInInspector] _BoundsMin ("Bounds Min", Vector) = (0,0,0,0)
[HideInInspector] _BoundsSize ("Bounds Size", Vector) = (1,1,1,0)
[HideInInspector] _HeadForward ("Head Forward", Vector) = (0,0,1,0)
[HideInInspector] _HeadRight ("Head Right", Vector) = (1,0,0,0)
[HideInInspector] _P0("Node _P0",Vector)=(0.5,0,0,0)
[HideInInspector] _P1("Node _P1",Vector)=(1,0,0,0)
[HideInInspector] _P2("Node _P2",Vector)=(1,0,0,0)
[HideInInspector] _P3("Node _P3",Vector)=(1,0,0,0)
[HideInInspector] _P4("Node _P4",Vector)=(0.5,0,0,0)
[HideInInspector] _P5("Node _P5",Vector)=(1,0,0,0)
[HideInInspector] _P6("Node _P6",Vector)=(0.400000006,0,0,0)
[HideInInspector] _P7("Node _P7",Vector)=(1,0,0,0)
[HideInInspector] _P8("Node _P8",Vector)=(0.800000012,0.800000012,0.800000012,1)
[HideInInspector] _P9("Node _P9",Vector)=(0,0,0,0)
[HideInInspector] _P10("Node _P10",Vector)=(1,0,0,0)
[HideInInspector] _P11("Node _P11",Vector)=(0,1,0,0)
[HideInInspector] _P12("Node _P12",Vector)=(1,0,0,0)
[HideInInspector] _P13("Node _P13",Vector)=(1,0,0,0)
[HideInInspector] _P14("Node _P14",Vector)=(0.75,0,0,0)
[HideInInspector] _P15("Node _P15",Vector)=(0.218181759,0,0,0)
[HideInInspector] _P16("Node _P16",Vector)=(0.334090799,0,0,0)
[HideInInspector] _P17("Node _P17",Vector)=(0.345454395,0,0,0)
[HideInInspector] _P18("Node _P18",Vector)=(1,1,1,1)
[HideInInspector] _P19("Node _P19",Vector)=(0.499999762,0.499999762,0.499999762,1)
[HideInInspector] _P20("Node _P20",Vector)=(0,0,0,1)
[HideInInspector] _P21("Node _P21",Vector)=(0,0,0,1)
[HideInInspector] _P22("Node _P22",Vector)=(0.00999999978,0,0,0)
[HideInInspector] _P23("Node _P23",Vector)=(0.99000001,0,0,0)
[HideInInspector] _P24("Node _P24",Vector)=(0,0,0,1)
[HideInInspector] _P25("Node _P25",Vector)=(1,1,1,1)
[HideInInspector] _P26("Node _P26",Vector)=(0.800000012,0.800000012,0.800000012,1)
[HideInInspector] _P27("Node _P27",Vector)=(0,0,0,0)
[HideInInspector] _P28("Node _P28",Vector)=(0.218181759,0,0,0)
[HideInInspector] _P29("Node _P29",Vector)=(0.345454395,0,0,0)
[HideInInspector] _P30("Node _P30",Vector)=(0.5,0.5,0.5,1)
[HideInInspector] _P31("Node _P31",Vector)=(0,0,0,1)
[HideInInspector] _P32("Node _P32",Vector)=(1,0,0,0)
[HideInInspector] _P33("Node _P33",Vector)=(1,0,0,0)
[HideInInspector] _P34("Node _P34",Vector)=(1,0,0,0)
[HideInInspector] _P35("Node _P35",Vector)=(0.00999999978,0,0,0)
[HideInInspector] _P36("Node _P36",Vector)=(0.910000026,0,0,0)
[HideInInspector] _P37("Node _P37",Vector)=(0,0,0,1)
[HideInInspector] _P38("Node _P38",Vector)=(1,1,1,1)
_Tex0("T_R2T1XinMd10011Tail_D.png",2D)="white"{}
_Tex1("T_R2T1XinMd10011Tail_N.png",2D)="white"{}
_Tex2("T_R2T1XinMd10011Tail_ID.png",2D)="white"{}
}
SubShader{Tags{"RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" "Queue"="Geometry"}
HLSLINCLUDE
#include "HsinNodeRuntime.hlsl"
CBUFFER_START(UnityPerMaterial)
float4 _Tint,_BoundsMin,_BoundsSize,_HeadForward,_HeadRight;
float _LightGain,_SrcBlend,_DstBlend,_ZWrite,_Cull,_AlphaClip,_Cutoff,_DefaultUV;
float4 _P0;
float4 _P1;
float4 _P2;
float4 _P3;
float4 _P4;
float4 _P5;
float4 _P6;
float4 _P7;
float4 _P8;
float4 _P9;
float4 _P10;
float4 _P11;
float4 _P12;
float4 _P13;
float4 _P14;
float4 _P15;
float4 _P16;
float4 _P17;
float4 _P18;
float4 _P19;
float4 _P20;
float4 _P21;
float4 _P22;
float4 _P23;
float4 _P24;
float4 _P25;
float4 _P26;
float4 _P27;
float4 _P28;
float4 _P29;
float4 _P30;
float4 _P31;
float4 _P32;
float4 _P33;
float4 _P34;
float4 _P35;
float4 _P36;
float4 _P37;
float4 _P38;
CBUFFER_END
TEXTURE2D(_Tex0); SAMPLER(sampler_Tex0);
TEXTURE2D(_Tex1); SAMPLER(sampler_Tex1);
TEXTURE2D(_Tex2); SAMPLER(sampler_Tex2);

HSVaryings HSVert(HSAttributes v){HSVaryings o=(HSVaryings)0;
UNITY_SETUP_INSTANCE_ID(v);
UNITY_TRANSFER_INSTANCE_ID(v,o);
UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
VertexPositionInputs p=GetVertexPositionInputs(v.positionOS.xyz);
o.positionCS=p.positionCS;o.posWS=p.positionWS;
o.posOS=v.positionOS.xyz;o.N=TransformObjectToWorldNormal(v.normalOS);
o.T=half4(TransformObjectToWorldDir(v.tangentOS.xyz),v.tangentOS.w*GetOddNegativeScale());
o.uv01=float4(v.uv0,v.uv1);o.uv23=float4(v.uv2,v.uv3);
o.uv4=v.uv4;o.color=v.color;o.fog=ComputeFogFactor(p.positionCS.z);return o;}
HSContext HSCtx(HSVaryings i,bool front){HSContext c=(HSContext)0;
c.uv0=i.uv01.xy;c.uv1=i.uv01.zw;
c.uv2=i.uv23.xy;c.uv3=i.uv23.zw;
c.uv4=i.uv4;
c.posWS=i.posWS;c.posOS=i.posOS;
c.N=normalize(i.N)*(front?1:-1);
c.geoN=c.N;
c.T=normalize(i.T.xyz);
c.B=cross(c.N,c.T)*i.T.w;
c.V=GetWorldSpaceNormalizeViewDir(c.posWS);
c.L=normalize(_MainLightPosition.xyz);
c.viewRay=mul((float3x3)UNITY_MATRIX_V,-c.V);
c.generated=(i.posOS-_BoundsMin.xyz)/HSNonZero3(_BoundsSize.xyz);
c.color=i.color;
c.backface=front?0:1;c.screenUV=GetNormalizedScreenSpaceUV(i.positionCS);
c.ao=1;
c.localShadow=HsinHairLocalShadow(c.posWS,c.geoN);
#if defined(_SCREEN_SPACE_OCCLUSION)
c.ao=GetScreenSpaceAmbientOcclusion(c.screenUV).indirectAmbientOcclusion;
#endif
return c;}
float3 _LightDirection,_LightPosition;
HSVaryings HSShadowVert(HSAttributes v){HSVaryings o=HSVert(v);
float3 ld=_LightDirection;
#if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
ld=normalize(_LightPosition-o.posWS);
#endif
o.positionCS=TransformWorldToHClip(ApplyShadowBias(o.posWS,normalize(o.N),ld));
#if UNITY_REVERSED_Z
o.positionCS.z=min(o.positionCS.z,UNITY_NEAR_CLIP_VALUE);
#else
o.positionCS.z=max(o.positionCS.z,UNITY_NEAR_CLIP_VALUE);
#endif
return o;}

#ifndef HSIsShadow
#define HSIsShadow 0.0
#endif
#include "Graph_46615cf5da02.hlsl"

half4 HSFrag(HSVaryings i,bool front:
SV_IsFrontFace):SV_Target
{UNITY_SETUP_INSTANCE_ID(i);
UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(i);
 
float4 s=HSGraph(HSCtx(i,front));
if(_AlphaClip>0.5)clip(s.a-_Cutoff);
 else clip(s.a-0.0001);
float3 color=s.rgb/max(s.a,0.0001)*_Tint.rgb*_LightGain;
return half4(MixFog(color,i.fog),saturate(s.a*_Tint.a));

 
}
half4 HSDepth(HSVaryings i,bool front:SV_IsFrontFace):SV_Target{float4 s=HSGraph(HSCtx(i,front));
clip(s.a-max(_Cutoff,0.01));return 0;}
half4 HSNormals(HSVaryings i,bool front:SV_IsFrontFace):SV_Target{float4 s=HSGraph(HSCtx(i,front));
clip(s.a-max(_Cutoff,0.01));float3 n=normalize(i.N)*(front?1:-1);
#if defined(_GBUFFER_NORMALS_OCT)
return half4(PackFloat2To888(saturate(PackNormalOctQuadEncode(n)*0.5+0.5)),0);
#else
return half4(n,0);
#endif

}

HSVaryings HSCharacterShadowVert(HSAttributes v){HSVaryings o=HSVert(v);o.positionCS=mul(_HsinHairLocalRasterVP,float4(o.posWS,1));return o;}
float4 HSCharacterShadowFrag(HSVaryings i,bool front:SV_IsFrontFace):SV_Target
{
 float alpha=saturate(HSGraph(HSCtx(i,front)).a * _Tint.a);
 if(_AlphaClip>.5)clip(alpha-max(_Cutoff,.01));else clip(alpha-.01);
 // Stable light-space coverage for transparent hair/tattoos, matching transparent shadows.
 if(_AlphaClip<.5 && alpha<.999){float2 p=floor(i.positionCS.xy);float threshold=frac(52.9829189*frac(dot(p,float2(.06711056,.00583715))));
 clip(alpha-threshold);}
 float depth=dot(_HsinHairLocalRasterDepthPlane,float4(i.posWS,1));
 // Slope-scale caster offset uses the actual rasterized surface, independent of artist-edited toon normals.
 depth+=4.0*max(abs(ddx(depth)),abs(ddy(depth)));
 depth=saturate(depth);
 return float4(depth,lerp(depth,1.0,_HsinCharacterCasterIsFace),0,0);
 
}

ENDHLSL

Pass{Name "CharacterLocalShadow" Tags{"LightMode"="HsinCharacterLocalShadow"} Cull Off ZWrite Off ZTest Always Blend One One BlendOp Min ColorMask RG
HLSLPROGRAM
#pragma target 4.5
#pragma vertex HSCharacterShadowVert
#pragma fragment HSCharacterShadowFrag
#pragma multi_compile_instancing
ENDHLSL}

Pass{Name "Forward" Tags{"LightMode"="UniversalForwardOnly"} Cull[_Cull] ZWrite[_ZWrite] Blend[_SrcBlend][_DstBlend]
HLSLPROGRAM
#pragma target 4.5
#pragma vertex HSVert
#pragma fragment HSFrag
#pragma multi_compile_instancing
#pragma multi_compile_fog
#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
#pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
#pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
#pragma multi_compile_fragment _ _SHADOWS_SOFT
#pragma multi_compile_fragment _ _SCREEN_SPACE_OCCLUSION
#pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING
#pragma multi_compile_fragment _ _REFLECTION_PROBE_BOX_PROJECTION
ENDHLSL}
Pass{Name "ShadowCaster" Tags{"LightMode"="ShadowCaster"} Cull[_Cull] ZWrite On ColorMask 0
HLSLPROGRAM
#pragma target 4.5
#pragma vertex HSShadowVert
#pragma fragment HSDepth
#pragma multi_compile_instancing
#pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW
ENDHLSL}
Pass{Name "DepthOnly" Tags{"LightMode"="DepthOnly"} Cull[_Cull] ZWrite On ColorMask 0
HLSLPROGRAM
#pragma target 4.5
#pragma vertex HSVert
#pragma fragment HSDepth
#pragma multi_compile_instancing
ENDHLSL}
Pass{Name "DepthNormals" Tags{"LightMode"="DepthNormals"} Cull[_Cull] ZWrite On
HLSLPROGRAM
#pragma target 4.5
#pragma vertex HSVert
#pragma fragment HSNormals
#pragma multi_compile_instancing
#pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
ENDHLSL}
}FallBack Off}
