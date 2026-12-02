Shader "Hsin/Blender/Fur Cards"
{
Properties {
 [MainTexture] _BaseMap ("Fur Color (UV0)",2D)="white"{}
 _CoverageMap ("Fur Coverage (UV2, Linear)",2D)="white"{}
 [MainColor] _Tint ("Fur Tint",Color)=(1,1,1,1)
 _BrightValue ("Bright Fur Value",Range(0,3))=1.2
 _DarkValue ("Dark Fur Value",Range(0,3))=.5
 _RampStart ("Lighting Ramp Start",Float)=.203637004
 _RampEnd ("Lighting Ramp End",Float)=.50181824
 _EnvironmentStrength ("Environment Influence",Range(0,1))=0
 _Opacity ("Feather Opacity",Range(0,1))=1
 [HideInInspector] _SrcBlend ("Source Blend",Float)=1
 [HideInInspector] _DstBlend ("Destination Blend",Float)=10
 [HideInInspector] _ZWrite ("Depth Write",Float)=0
}
SubShader {
 Tags {"RenderPipeline"="UniversalPipeline" "RenderType"="Transparent" "Queue"="Transparent"}
 HLSLINCLUDE
 #define HSIN_HAIR_LOCAL_SHADOWS
 #include "HsinNodeRuntime.hlsl"
 CBUFFER_START(UnityPerMaterial)
 float4 _Tint;
 float _BrightValue,_DarkValue,_RampStart,_RampEnd,_EnvironmentStrength,_Opacity;
 float _SrcBlend,_DstBlend,_ZWrite;
 CBUFFER_END
 TEXTURE2D(_BaseMap);TEXTURE2D(_CoverageMap);
 float3 _LightDirection,_LightPosition;
 HSVaryings FurVert(HSAttributes v){
  HSVaryings o=(HSVaryings)0;UNITY_SETUP_INSTANCE_ID(v);UNITY_TRANSFER_INSTANCE_ID(v,o);UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
  VertexPositionInputs p=GetVertexPositionInputs(v.positionOS.xyz);
  o.positionCS=p.positionCS;o.posWS=p.positionWS;o.N=TransformObjectToWorldNormal(v.normalOS);
  o.uv01.xy=v.uv0;o.uv23.xy=v.uv2;o.fog=ComputeFogFactor(p.positionCS.z);return o;
 }
 float FurOpacity(HSVaryings i){
  #if defined(_FUR_CORE)
  return 1;
  #else
  float3 mask=SAMPLE_TEXTURE2D(_CoverageMap,sampler_Hsin_linear_repeat,i.uv23.xy).rgb;
  // Blender connects the non-colour image's RGB output, not its alpha output.
  return saturate(dot(mask,float3(.2126,.7152,.0722))*_Opacity);
  #endif
 }
 float3 FurIrradiance(float3 pos,float3 normal,float localShadow){
  Light light=GetMainLight(HSShadowCoord(pos),pos,half4(1,1,1,1));
  light.shadowAttenuation=HsinCharacterShadowAttenuation(light.shadowAttenuation,localShadow);
  float3 result=light.color*saturate(dot(normal,light.direction))*light.distanceAttenuation*light.shadowAttenuation;
  #if defined(_ADDITIONAL_LIGHTS) || defined(_ADDITIONAL_LIGHTS_VERTEX)
  for(uint li=0;li<(uint)GetAdditionalLightsCount();li++){
   Light extra=GetAdditionalLight(li,pos,half4(1,1,1,1));
   result+=extra.color*saturate(dot(normal,extra.direction))*extra.distanceAttenuation*extra.shadowAttenuation;
  }
  #endif
  result+=max(0,SampleSH(normal))*_EnvironmentStrength;
  return result*INV_PI;
 }
 half4 FurFrag(HSVaryings i,bool front:SV_IsFrontFace):SV_Target{
  UNITY_SETUP_INSTANCE_ID(i);UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(i);
  float alpha=FurOpacity(i)*_Tint.a;clip(alpha-0.0001);
  float3 painted=SAMPLE_TEXTURE2D(_BaseMap,sampler_Hsin_linear_repeat,i.uv01.xy).rgb;
  float3 rawNormal=normalize(i.N),geoNormal=rawNormal*(front?1:-1);
  // Blender's Backfacing Mix chooses -Normal on the front, +Normal on the
  // already-flipped back: both sides therefore use -raw mesh normal.
  float localShadow=HsinHairLocalShadow(i.posWS,geoNormal);
  float3 light=FurIrradiance(i.posWS,-rawNormal,localShadow);
  #if defined(_FUR_CORE)
  // Active core graph: Bright/Contrast(-.3,0) -> Diffuse -> black/white ramp.
  // Blender brightness is an absolute offset, not a percentage.
  float3 diffuseColor=max(0,painted-.3);
  #else
  // Active feather graph uses a constant .8 Diffuse BSDF input.
  float3 diffuseColor=float3(.8,.8,.8);
  #endif
  float luminance=dot(light*diffuseColor,float3(.2126,.7152,.0722));
  float t=saturate((luminance-_RampStart)/max(_RampEnd-_RampStart,1e-7));
  // The feather's white->black ramp and swapped mix inputs reduce to this
  // same expression as the core's black->white ramp. Neutral HSV is omitted.
  float3 color=painted*lerp(_BrightValue,_DarkValue,t)*_Tint.rgb;
  return half4(MixFog(color,i.fog)*alpha,alpha);
 }
 void FurShadowCoverage(HSVaryings i){
  float alpha=FurOpacity(i)*_Tint.a;
  // Deterministic light-raster coverage: no frame/time noise and no solid cards.
  float threshold=frac(52.9829189*frac(dot(floor(i.positionCS.xy),float2(.06711056,.00583715))));
  clip(alpha-max(.0001,threshold));
 }
 HSVaryings FurShadowVert(HSAttributes v){
  HSVaryings o=FurVert(v);float3 ld=_LightDirection;
  #if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
  ld=normalize(_LightPosition-o.posWS);
  #endif
  float3 n=normalize(o.N);n*=dot(n,ld)<0?-1:1;
  o.positionCS=TransformWorldToHClip(ApplyShadowBias(o.posWS,n,ld));
  #if UNITY_REVERSED_Z
  o.positionCS.z=min(o.positionCS.z,UNITY_NEAR_CLIP_VALUE);
  #else
  o.positionCS.z=max(o.positionCS.z,UNITY_NEAR_CLIP_VALUE);
  #endif
  return o;
 }
 half4 FurShadowFrag(HSVaryings i):SV_Target{UNITY_SETUP_INSTANCE_ID(i);FurShadowCoverage(i);return 0;}
 HSVaryings FurCharacterShadowVert(HSAttributes v){HSVaryings o=FurVert(v);o.positionCS=mul(_HsinHairLocalRasterVP,float4(o.posWS,1));return o;}
 float4 FurCharacterShadowFrag(HSVaryings i):SV_Target{
  UNITY_SETUP_INSTANCE_ID(i);FurShadowCoverage(i);
  float depth=dot(_HsinHairLocalRasterDepthPlane,float4(i.posWS,1));
  depth=saturate(depth+4.0*max(abs(ddx(depth)),abs(ddy(depth))));return float4(depth,depth,0,0);
 }
 half4 FurDepthFrag(HSVaryings i):SV_Target{UNITY_SETUP_INSTANCE_ID(i);clip(FurOpacity(i)-.5);return 0;}
 half4 FurNormalsFrag(HSVaryings i,bool front:SV_IsFrontFace):SV_Target{
  UNITY_SETUP_INSTANCE_ID(i);clip(FurOpacity(i)-.5);float3 n=normalize(i.N)*(front?1:-1);
  #if defined(_GBUFFER_NORMALS_OCT)
  return half4(PackFloat2To888(saturate(PackNormalOctQuadEncode(n)*.5+.5)),0);
  #else
  return half4(n,0);
  #endif
 }
 ENDHLSL
 // Keep character shadow at pass 0, consistent with the other character shaders.
 Pass {Name "CharacterLocalShadow" Tags {"LightMode"="HsinCharacterLocalShadow"} Cull Off ZWrite Off ZTest Always Blend One One BlendOp Min ColorMask RG
 HLSLPROGRAM
 #pragma target 4.5
 #pragma vertex FurCharacterShadowVert
 #pragma fragment FurCharacterShadowFrag
 #pragma multi_compile_instancing
 #pragma shader_feature_local_fragment _FUR_CORE
 ENDHLSL }
 Pass {Name "Forward" Tags {"LightMode"="UniversalForwardOnly"} Cull Off ZWrite[_ZWrite] Blend[_SrcBlend][_DstBlend]
 HLSLPROGRAM
 #pragma target 4.5
 #pragma vertex FurVert
 #pragma fragment FurFrag
 #pragma multi_compile_instancing
 #pragma shader_feature_local_fragment _FUR_CORE
 #pragma multi_compile_fog
 #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
 #pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
 #pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
 #pragma multi_compile_fragment _ _SHADOWS_SOFT
 ENDHLSL }
 Pass {Name "ShadowCaster" Tags {"LightMode"="ShadowCaster"} Cull Off ZWrite On ColorMask 0
 HLSLPROGRAM
 #pragma target 4.5
 #pragma vertex FurShadowVert
 #pragma fragment FurShadowFrag
 #pragma multi_compile_instancing
 #pragma shader_feature_local_fragment _FUR_CORE
 #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW
 ENDHLSL }
 Pass {Name "DepthOnly" Tags {"LightMode"="DepthOnly"} Cull Off ZWrite On ColorMask 0
 HLSLPROGRAM
 #pragma target 4.5
 #pragma vertex FurVert
 #pragma fragment FurDepthFrag
 #pragma multi_compile_instancing
 #pragma shader_feature_local_fragment _FUR_CORE
 ENDHLSL }
 Pass {Name "DepthNormals" Tags {"LightMode"="DepthNormals"} Cull Off ZWrite On
 HLSLPROGRAM
 #pragma target 4.5
 #pragma vertex FurVert
 #pragma fragment FurNormalsFrag
 #pragma multi_compile_instancing
 #pragma shader_feature_local_fragment _FUR_CORE
 #pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
 ENDHLSL }
}
CustomEditor "HsinFurShaderGUI"
FallBack Off
}
