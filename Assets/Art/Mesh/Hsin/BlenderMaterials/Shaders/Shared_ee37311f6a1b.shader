Shader "Hsin/Blender/Shared Hair 01"
{
Properties{
[ToggleUI] _HairOriginalEnabled ("Enable Original Highlight", Float) = 1
_HairOriginalStrength ("Original Highlight Strength", Range(0,10)) = 1
_HairOriginalWidth ("Original Highlight Width", Range(0,1)) = 0.5
_HairSourceSpecularGain ("Blender Original Specular Calibration", Range(0,8)) = 1
_HairOriginalNormalStrength ("Original Normal Strength", Range(0,2)) = 0.75
[Enum(UV0,0,UV1,1,UV2,2,UV3,3,UV4,4)] _HairOriginalUV ("Original Highlight UV Channel", Float) = 0
_HairOriginalUVTransform ("Original UV Tiling XY Offset ZW", Vector) = (1,1,0,0)
_HairOriginalHNRed ("Original HN Red Channel Weights", Vector) = (1,0,0,0)
_HairOriginalHNGreen ("Original HN Green Channel Weights", Vector) = (0,1,0,0)
_HairOriginalHNInvert ("Original HN Invert Green", Range(0,1)) = 1
_HairOriginalHNBlue ("Original HN Blue", Range(0,1)) = 1
_HairOriginalCoat ("Original Clear Coat", Range(0,1)) = 0
_HairOriginalCoatRoughness ("Original Clear Coat Roughness", Range(0,1)) = 0
_HairOriginalCoatNormal ("Original Coat Normal Tangent Space (Zero Uses Mesh)", Vector) = (0,0,0,0)
[Header(Bangs Transparency)]
_BangsOpacity ("Transparent Area Opacity", Range(0,1)) = 0.35
_BangsOpacityStrength ("Blender Transparency Strength", Range(0,1)) = 1
[Header(Hair Diffuse Shading)]
_HairDiffuseNormalInfluence ("Diffuse Normal Detail", Range(0,1)) = 0.2
_HairShadeStrength ("Diffuse Shade Contrast", Range(0,1)) = 0.4
_HairShadowSoftness ("Hair Shade Transition Softness", Range(0,0.25)) = 0.16
[Header(Extra Anisotropic Hair Highlight)]
[ToggleUI] _HairHighlightEnabled ("Enable Extra Anisotropic Highlight", Float) = 1
_HairHighlightStrength ("Highlight Strength (0 = Original)", Range(0,10)) = 0.8
[HDR] _HairHighlightColor ("Highlight Color", Color) = (1,1,1,1)
_HairHighlightWidth ("Highlight Width", Range(0,1)) = 0.4
_HairHighlightDarkInfluence ("Dark Region Influence (0 Ignore - 1 Full)", Range(0,1)) = 1
[HideInInspector] _HairHighlightExponent ("Legacy Highlight Exponent", Float) = 120
[HideInInspector] _HairHighlightMaskThreshold ("Highlight Lit Mask Threshold", Range(0,0.95)) = 0.5
[HideInInspector] _HairHighlightMaskSoftness ("Highlight Lit Mask Softness", Range(0.001,0.5)) = 0.15
[Header(Highlight Undercoat)]
_HairUndercoatStrength ("Undercoat Strength", Range(0,10)) = 0.35
_HairUndercoatColor ("Undercoat Color", Color) = (0.20,0.24,0.32,1)
_HairUndercoatWidth ("Undercoat Width", Range(0,1)) = 0.6
_HairUndercoatOffset ("Undercoat Band Offset", Range(-0.5,0.5)) = 0
_HairHighlightShift ("Highlight Band Position", Range(-1,1)) = 0.12
_HairSecondaryStrength ("Secondary Strength", Range(0,10)) = 0.12
_HairSecondaryWidth ("Secondary Width", Range(0,1)) = 0.58
_HairSecondaryOffset ("Secondary Band Offset", Range(-0.5,0.5)) = 0.18
_HairBandViewFalloff ("Band View Falloff (0 Ring - 1 Focused)", Range(0,1)) = 0.5
_HairRadialNormalBlend ("Mesh Normal Blend", Range(0,1)) = 0.23
_HairDetailNormalStrength ("Existing Strand Normal Detail", Range(0,1)) = 0.3
[Header(Strand Direction)]
[Enum(UV0,0,UV1,1,UV2,2,UV3,3,UV4,4)] _HairStrandUV ("Strand UV Channel", Float) = 0
[Enum(U,0,V,1)] _HairUVFlowAxis ("Strand Direction Axis", Float) = 1
_HairUVFlowStrength ("UV Direction Influence", Range(0,1)) = 1
[Header(Strand Noise)]
[Enum(UV0,0,UV1,1,UV2,2,UV3,3,UV4,4)] _HairNoiseUV ("Noise UV Channel", Float) = 0
_HairStrandNoise ("Strand Noise Strength (0 = Off)", Range(0,0.3)) = 0.08
_HairStrandTiling ("Noise Tiling XY", Vector) = (90,2,0,0)
_HairChromaticTint ("Green Pink Fringe", Range(0,1)) = 0.12
_HairCenterOffset ("Sphere Center In Head Space", Vector) = (0,0.04,0,0)
[Enum(Normal,0,Highlight,1,LitMask,2,LocalShadow,3,Undercoat,4,Strands,5,FlowDirection,6)] _HairHighlightDebug ("Hair Debug View", Float) = 0
[HideInInspector] _HairHeadOriginWS ("Head Origin And Scale", Vector) = (0,0,0,0)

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
[HideInInspector] _P5("Node _P5",Vector)=(1.25,0,0,0)
[HideInInspector] _P6("Node _P6",Vector)=(0.5,0,0,0)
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
_P21("Original Hue",Vector)=(0.5,0,0,0)
_P22("Original Saturation",Vector)=(1.5,0,0,0)
_P23("Original Value",Vector)=(1.5,0,0,0)
_P24("Original Color Factor",Vector)=(1,0,0,0)
_P25("Original Brightness",Vector)=(3,0,0,0)
_P26("Original Contrast",Vector)=(1.5,0,0,0)
_P27("Original Red Mask Channel Weights",Vector)=(1,0,0,0)
_P28("Original Red Mask Ramp Start",Vector)=(0.00999999978,0,0,0)
_P29("Original Red Mask Ramp End",Vector)=(0.99000001,0,0,0)
_P30("Original Red Mask Start Color",Color)=(0,0,0,1)
_P31("Original Red Mask End Color",Color)=(1,1,1,1)
[HDR] _P32("Original BSDF Base Color",Color)=(0,0,0,1)
[HDR] _P33("Original BSDF Specular Color",Color)=(0.25,0.25,0.25,1)
_P34("Original Roughness Channel Weights",Vector)=(0,1,0,0)
_P35("Original Roughness Ramp Start",Vector)=(0.00999999978,0,0,0)
_P36("Original Roughness Ramp End",Vector)=(0.99000001,0,0,0)
_P37("Original Roughness Start Color",Color)=(1,1,1,1)
_P38("Original Roughness End Color",Color)=(0,0,0,1)
[HDR] _P39("Original Emissive Color",Color)=(0,0,0,1)
_P40("Original BSDF Transparency",Vector)=(0,0,0,0)
_P41("Original Specular Ramp Start",Vector)=(0.0500000007,0,0,0)
_P42("Original Specular Ramp End",Vector)=(0.550000012,0,0,0)
_P43("Original Specular Ramp Start Color",Color)=(0,0,0,1)
_P44("Original Specular Ramp End Color",Color)=(1,1,1,1)
_P45("Original Red Mask Blend",Vector)=(1,0,0,0)
_P46("Original Blue Mask Channel Weights",Vector)=(0,0,1,0)
_P47("Original Blue Mask Ramp Start",Vector)=(0.00999999978,0,0,0)
_P48("Original Blue Mask Ramp End",Vector)=(0.99000001,0,0,0)
_P49("Original Blue Mask Start Color",Color)=(0,0,0,1)
_P50("Original Blue Mask End Color",Color)=(1,1,1,1)
_P51("Original Blue Mask Blend",Vector)=(1,0,0,0)
[HideInInspector] _P52("Node _P52",Vector)=(1,0,0,0)
[HideInInspector] _P53("Node _P53",Vector)=(1,0,0,0)
[HideInInspector] _P54("Node _P54",Vector)=(1,0,0,0)
[HideInInspector] _P55("Node _P55",Vector)=(0.00999999978,0,0,0)
[HideInInspector] _P56("Node _P56",Vector)=(0.99000001,0,0,0)
[HideInInspector] _P57("Node _P57",Vector)=(0.349999994,0.349999994,0.349999994,1)
[HideInInspector] _P58("Node _P58",Vector)=(1,1,1,1)
_Tex0("T_R2T1XinMd10011Bangs_D.png",2D)="white"{}
_Tex1("T_R2T1XinMd10011Bangs_HN.png",2D)="white"{}
_Tex2("T_R2T1XinMd10011Bangs_HM.png",2D)="white"{}
_Tex3("T_R2T1XinMd10011Bangs_FTM.png",2D)="white"{}
}
SubShader{Tags{"RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" "Queue"="Geometry"}
HLSLINCLUDE
#define HSIN_BANGS_HIGHLIGHT_V3 1
#define HSIN_HAIR_LOCAL_SHADOWS
#include "HsinNodeRuntime.hlsl"
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"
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
float4 _P39;
float4 _P40;
float4 _P41;
float4 _P42;
float4 _P43;
float4 _P44;
float4 _P45;
float4 _P46;
float4 _P47;
float4 _P48;
float4 _P49;
float4 _P50;
float4 _P51;
float4 _P52;
float4 _P53;
float4 _P54;
float4 _P55;
float4 _P56;
float4 _P57;
float4 _P58;
float4 _HairHighlightColor,_HairCenterOffset,_HairHeadOriginWS,_HairStrandTiling;
float _HairHighlightEnabled;
float _HairSecondaryOffset,_HairBandViewFalloff,_HairHighlightWidth,_HairSecondaryWidth;
float _HairHighlightStrength,_HairHighlightExponent,_HairHighlightShift,_HairSecondaryStrength;
float _HairRadialNormalBlend,_HairDetailNormalStrength,_HairStrandNoise,_HairChromaticTint,_HairHighlightDebug;
float _HairSourceSpecularGain;
float _HairOriginalEnabled,_HairOriginalStrength,_HairOriginalWidth;
float _HairOriginalNormalStrength,_HairOriginalUV,_HairOriginalHNInvert,_HairOriginalHNBlue;
float4 _HairOriginalUVTransform,_HairOriginalHNRed,_HairOriginalHNGreen;
float _HairOriginalCoat,_HairOriginalCoatRoughness;
float4 _HairOriginalCoatNormal;
float4 _Tex2_TexelSize;
float _HairShadowSoftness,_HairDiffuseNormalInfluence,_HairShadeStrength;
float4 _Tex1_TexelSize;
float _HairHighlightMaskThreshold,_HairHighlightMaskSoftness;
float _HairUndercoatStrength,_HairUndercoatWidth,_HairUndercoatOffset,_HairStrandUV;
float _HairUVFlowAxis,_HairUVFlowStrength,_HairNoiseUV,_HairHighlightDarkInfluence;
float4 _HairUndercoatColor;
float _BangsOpacity,_BangsOpacityStrength;
CBUFFER_END
TEXTURE2D(_Tex0);
TEXTURE2D(_Tex1);
TEXTURE2D(_Tex2);
TEXTURE2D(_Tex3);

HSVaryings HSVert(HSAttributes v){HSVaryings o=(HSVaryings)0;UNITY_SETUP_INSTANCE_ID(v);UNITY_TRANSFER_INSTANCE_ID(v,o);UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);VertexPositionInputs p=GetVertexPositionInputs(v.positionOS.xyz);o.positionCS=p.positionCS;o.posWS=p.positionWS;o.posOS=v.positionOS.xyz;o.N=TransformObjectToWorldNormal(v.normalOS);o.T=half4(TransformObjectToWorldDir(v.tangentOS.xyz),v.tangentOS.w*GetOddNegativeScale());o.uv01=float4(v.uv0,v.uv1);o.uv23=float4(v.uv2,v.uv3);o.uv4=v.uv4;o.hairFlow01=v.hairFlow01;o.hairFlow23=v.hairFlow23;o.hairFlow4=v.hairFlow4;o.color=v.color;o.fog=ComputeFogFactor(p.positionCS.z);return o;}
HSContext HSCtx(HSVaryings i,bool front){HSContext c=(HSContext)0;c.uv0=i.uv01.xy;c.uv1=i.uv01.zw;c.uv2=i.uv23.xy;c.uv3=i.uv23.zw;c.uv4=i.uv4;c.hairFlow01=i.hairFlow01;c.hairFlow23=i.hairFlow23;c.hairFlow4=i.hairFlow4;c.posWS=i.posWS;c.posOS=i.posOS;c.N=normalize(i.N)*(front?1:-1);c.geoN=c.N;c.T=normalize(i.T.xyz)*(front?1:-1);c.B=cross(c.N,c.T)*i.T.w*(front?1:-1);c.V=GetWorldSpaceNormalizeViewDir(c.posWS);c.L=normalize(_MainLightPosition.xyz);c.viewRay=mul((float3x3)UNITY_MATRIX_V,-c.V);c.generated=(i.posOS-_BoundsMin.xyz)/HSNonZero3(_BoundsSize.xyz);c.color=i.color;c.backface=front?0:1;c.screenUV=GetNormalizedScreenSpaceUV(i.positionCS);c.ao=1;c.localShadow=HsinHairLocalShadow(c.posWS,c.geoN);
#if defined(_SCREEN_SPACE_OCCLUSION)
// SSAO belongs to the opaque surface stored in the prepass, not to
// this alpha-blended card. Reject samples from a different depth layer.
float rawDepth=SampleSceneDepth(c.screenUV);
float opaqueDepth=LinearEyeDepth(rawDepth,_ZBufferParams);
if(unity_OrthoParams.w>.5){
 #if UNITY_REVERSED_Z
 rawDepth=1.0-rawDepth;
 #endif
 opaqueDepth=lerp(_ProjectionParams.y,_ProjectionParams.z,rawDepth);
}
float hairDepth=-TransformWorldToView(c.posWS).z;
float depthTolerance=max(0.0002,abs(_HairHeadOriginWS.w)*0.001);
float layerDistance=abs(opaqueDepth-hairDepth)/depthTolerance;
float aoConfidence=exp2(-4.0*layerDistance*layerDistance);
c.ao=lerp(1.0,GetScreenSpaceAmbientOcclusion(c.screenUV).indirectAmbientOcclusion,aoConfidence);
#endif
return c;}
float3 _LightDirection,_LightPosition;
HSVaryings HSShadowVert(HSAttributes v){HSVaryings o=HSVert(v);float3 ld=_LightDirection;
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
#include "HsinHairShading.hlsl"
#include "Graph_ee37311f6a1b.hlsl"

#include "HsinHairHighlight.hlsl"

half4 HSFrag(HSVaryings i,bool front:SV_IsFrontFace):SV_Target{UNITY_SETUP_INSTANCE_ID(i);UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(i);HSContext ctx=HSCtx(i,front);float hairLitMask;float4 s=HSGraphHair(ctx,hairLitMask);if(_AlphaClip>0.5)clip(s.a-_Cutoff);else clip(s.a-0.0001);if(_HairHighlightDebug>6.5 && _HairHighlightDebug<7.5)return half4(s.a.xxx,1);float3 color=s.rgb/max(s.a,0.0001)*_Tint.rgb*_LightGain;float4 hn=HsinHairCubicNormal(TEXTURE2D_ARGS(_Tex1,sampler_Hsin_linear_repeat),HSUV(ctx,_DefaultUV).xy,_Tex1_TexelSize);float3 hairNormal=HSNormalMap(ctx,float4(hn.r,1.0-hn.g,1.0,1.0),_P14.x);float3 painted=SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,HSUV(ctx,_DefaultUV).xy).rgb;float paintedLit=smoothstep(0.015,0.18,dot(painted,float3(0.2126,0.7152,0.0722)));color=HsinAddHairHighlight(ctx,color,hairNormal,hairLitMask,paintedLit);return half4(MixFog(color,i.fog),saturate(s.a*_Tint.a));}
half4 HSDepth(HSVaryings i,bool front:SV_IsFrontFace):SV_Target{float4 s=HSGraph(HSCtx(i,front));clip(s.a-max(_Cutoff,0.01));return 0;}
half4 HSNormals(HSVaryings i,bool front:SV_IsFrontFace):SV_Target{float4 s=HSGraph(HSCtx(i,front));clip(s.a-max(_Cutoff,0.01));float3 n=normalize(i.N)*(front?1:-1);
#if defined(_GBUFFER_NORMALS_OCT)
return half4(PackFloat2To888(saturate(PackNormalOctQuadEncode(n)*0.5+0.5)),0);
#else
return half4(n,0);
#endif
}

HSVaryings HSCharacterShadowVert(HSAttributes v){HSVaryings o=HSVert(v);o.positionCS=mul(_HsinHairLocalRasterVP,float4(o.posWS,1));return o;}
float4 HSCharacterShadowFrag(HSVaryings i,bool front:SV_IsFrontFace):SV_Target{
 float alpha=saturate(HSGraph(HSCtx(i,front)).a*_Tint.a);
 if(_AlphaClip>.5)clip(alpha-max(_Cutoff,.01));else clip(alpha-.01);
 // Stable light-space coverage for transparent hair/tattoos, matching transparent shadows.
 if(_AlphaClip<.5 && alpha<.999){float2 p=floor(i.positionCS.xy);float threshold=frac(52.9829189*frac(dot(p,float2(.06711056,.00583715))));clip(alpha-threshold);}
 float depth=dot(_HsinHairLocalRasterDepthPlane,float4(i.posWS,1));
 // Slope-scale caster offset uses the actual rasterized surface, independent of artist-edited toon normals.
 depth+=4.0*max(abs(ddx(depth)),abs(ddy(depth)));depth=saturate(depth);return float4(depth,lerp(depth,1.0,_HsinCharacterCasterIsFace),0,0);
}

ENDHLSL

Pass{Name "CharacterLocalShadow" Tags{"LightMode"="HsinCharacterLocalShadow"} Cull Off ZWrite Off ZTest Always Blend One One BlendOp Min ColorMask RG
HLSLPROGRAM
#pragma target 4.5
#pragma vertex HSCharacterShadowVert
#pragma fragment HSCharacterShadowFrag
#pragma multi_compile_instancing
ENDHLSL}

Pass{Name "BangsNearestDepth" Tags{"LightMode"="HsinBangsNearestDepth"} Cull Off ZWrite On ZTest LEqual ColorMask 0
HLSLPROGRAM
#pragma target 4.5
#pragma vertex HSVert
#pragma fragment HSDepth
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
}CustomEditor "HsinBangsShaderGUI"
FallBack Off}
