#ifndef HSIN_BODY_COMMON_INCLUDED
#define HSIN_BODY_COMMON_INCLUDED
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
#include "HsinBlenderNodes.hlsl"
#include "../../BlenderMaterials/Shaders/HsinSkinEnvironment.hlsl"

TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);
TEXTURE2D(_NeckMask); SAMPLER(sampler_NeckMask);
TEXTURE2D(_NeckMask2); SAMPLER(sampler_NeckMask2);
TEXTURE2D(_BlushMask); SAMPLER(sampler_BlushMask);
TEXTURE2D(_BodyMask); SAMPLER(sampler_BodyMask);
TEXTURE2D(_DetailMap); SAMPLER(sampler_DetailMap);
CBUFFER_START(UnityPerMaterial)
float4 _BaseMap_ST;
float4 _BaseColor;
float _LightScale, _LightBias, _Roughness, _SpecularStrength;
float _DetailStrength, _AOWeight, _EnvironmentSpecular, _Cull;
float _UVChannel;
float _SkinEnvironmentInfluence, _SkinReflectionInfluence;
float _SkinShadowSoftness,_SkinRimSoftness,_SkinRimStrength,_SkinDebug;
float _SkinScreenAOInfluence;
float4 _BaseMap_TexelSize,_NeckMask_TexelSize,_NeckMask2_TexelSize;
float4 _BlushMask_TexelSize,_BodyMask_TexelSize,_DetailMap_TexelSize,_BoundsMin,_BoundsSize;
CBUFFER_END
#if !defined(HSIN_NAILS)
#include "HsinBodyFiltering.hlsl"
#endif

struct Attributes {
    float4 positionOS : POSITION;
    float3 normalOS : NORMAL;
    float2 uv : TEXCOORD0;
    float2 uv4 : TEXCOORD4;
    UNITY_VERTEX_INPUT_INSTANCE_ID
};
struct Varyings {
    float4 positionCS : SV_POSITION;
    float3 positionWS : TEXCOORD0;
    half3 normalWS : TEXCOORD1;
    float2 uv : TEXCOORD2;
    float fog : TEXCOORD3;
    float3 positionOS : TEXCOORD4;
    UNITY_VERTEX_INPUT_INSTANCE_ID
    UNITY_VERTEX_OUTPUT_STEREO
};
Varyings HsinVertex(Attributes i) {
    Varyings o = (Varyings)0;
    UNITY_SETUP_INSTANCE_ID(i);
    UNITY_TRANSFER_INSTANCE_ID(i,o);
    UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
    VertexPositionInputs p = GetVertexPositionInputs(i.positionOS.xyz);
    o.positionCS=p.positionCS; o.positionWS=p.positionWS;
    o.normalWS=TransformObjectToWorldNormal(i.normalOS);
    o.uv=TRANSFORM_TEX((_UVChannel>3.5?i.uv4:i.uv),_BaseMap); o.fog=ComputeFogFactor(p.positionCS.z);
    o.positionOS=i.positionOS.xyz;
    return o;
}
float HsinPow5(float x) { float xx=x*x; return xx*xx*x; }
float HsinBW(float3 c) { return dot(c,float3(0.2126,0.7152,0.0722)); }
float HsinFresnel(float nv) {
    // Blender Layer Weight Blend=0.5: eta=1/(1-blend)=2.
    float ct=sqrt(1.0-(1.0-nv*nv)*0.25);
    float rs=(nv-2.0*ct)/(nv+2.0*ct);
    float rp=(2.0*nv-ct)/(2.0*nv+ct);
    return (rs*rs+rp*rp)*0.5;
}
float3 HsinHSV(float3 c,float hue,float saturation,float value) {
    float4 K=float4(0,-1.0/3,2.0/3,-1);
    float4 p=lerp(float4(c.bg,K.wz),float4(c.gb,K.xy),step(c.b,c.g));
    float4 q=lerp(float4(p.xyw,c.r),float4(c.r,p.yzx),step(p.x,c.r));
    float d=q.x-min(q.w,q.y);
    float3 hsv=float3(abs(q.z+(q.w-q.y)/(6*d+1e-10)),d/(q.x+1e-10),q.x);
    hsv.x=frac(hsv.x+hue-0.5); hsv.y=saturate(hsv.y*saturation); hsv.z*=value;
    float3 rgb=saturate(abs(frac(hsv.xxx+float3(0,2.0/3,1.0/3))*6-3)-1);
    return hsv.z*lerp(1.0.xxx,rgb,hsv.y);
}
float3 HsinDirectSpec(float3 n,float3 v,Light l,float f0) {
    float3 h=SafeNormalize(v+l.direction);
    float nv=max(0.001,saturate(dot(n,v))), nl=saturate(dot(n,l.direction));
    float nh=saturate(dot(n,h)), vh=saturate(dot(v,h));
    float roughness=_Roughness;
    #if !defined(HSIN_NAILS)
    float variance=max(dot(ddx(n),ddx(n)),dot(ddy(n),ddy(n)));
    roughness=sqrt(saturate(roughness*roughness+min(.1,variance*.25)));
    #endif
    float a=max(0.002,roughness*roughness), a2=a*a;
    float denom=nh*nh*(a2-1)+1;
    float D=a2/(PI*denom*denom+1e-7);
    float G=0.5/max(nl*sqrt(nv*nv*(1-a2)+a2)+nv*sqrt(nl*nl*(1-a2)+a2),1e-5);
    float F=f0+(1-f0)*HsinPow5(1-vh);
    return min(D*G*F*nl,20.0)*l.color*l.distanceAttenuation*l.shadowAttenuation;
}
void HsinLighting(float3 pos,float3 n,float3 specN,float3 v,float2 screenUV,float f0,out float diffuse,out float3 spec,out float ao) {
    float4 shadowCoord=TransformWorldToShadowCoord(pos);
    #if defined(_MAIN_LIGHT_SHADOWS_SCREEN)
    shadowCoord=ComputeScreenPos(TransformWorldToHClip(pos));
    #endif
    Light key=GetMainLight(shadowCoord,pos,half4(1,1,1,1));
    key.shadowAttenuation=HsinCharacterMainShadow(key.shadowAttenuation,pos,n);
    #if defined(HSIN_NAILS)
    float3 irradiance=max(0,SampleSH(n));
    #else
    // Blender's neutral world is 0.05; the visible red gradient is camera-only.
    // Real sky radiance is applied consistently to both face and body below.
    float3 irradiance=0.05.xxx;
    #endif
    #if defined(HSIN_NAILS)
    float lambertNormalization=1.0;
    #else
    float lambertNormalization=INV_PI;
    #endif
    irradiance+=key.color*saturate(dot(n,key.direction))*key.distanceAttenuation*key.shadowAttenuation*lambertNormalization;
    spec=HsinDirectSpec(specN,v,key,f0);
    #if defined(_ADDITIONAL_LIGHTS)
    uint count=GetAdditionalLightsCount();
    for(uint li=0;li<count;li++) {
        Light l=GetAdditionalLight(li,pos,half4(1,1,1,1));
        irradiance+=l.color*saturate(dot(n,l.direction))*l.distanceAttenuation*l.shadowAttenuation*lambertNormalization;
        spec+=HsinDirectSpec(specN,v,l,f0);
    }
    #endif
    ao=1;
    #if defined(_SCREEN_SPACE_OCCLUSION)
    AmbientOcclusionFactor aof=GetScreenSpaceAmbientOcclusion(screenUV);
    #if defined(HSIN_NAILS)
    ao=aof.indirectAmbientOcclusion;
    #else
    // Screen-space AO changes when occluders leave the camera frustum.
    // Keep it optional for skin: both the source AO tint and shared sky
    // response must use this same weight, not only the tint strength.
    ao=lerp(1.0,aof.indirectAmbientOcclusion,saturate(_SkinScreenAOInfluence));
    #endif
    #endif
    diffuse=HsinBW(0.8*irradiance)*_LightScale+_LightBias;
    float nv=saturate(dot(specN,v));
    float envF=f0+(1-f0)*HsinPow5(1-nv);
    #if defined(HSIN_NAILS)
    spec+=GlossyEnvironmentReflection(reflect(-v,specN),pos,_Roughness,ao)*envF*_EnvironmentSpecular;
    #endif
    spec*=_SpecularStrength;
}
float HsinNoise(float3 p) {
    float3 i=floor(p),f=frac(p); f=f*f*(3-2*f);
    float4 h=frac(sin(float4(dot(i,float3(127.1,311.7,74.7)),dot(i+float3(1,0,0),float3(127.1,311.7,74.7)),dot(i+float3(0,1,0),float3(127.1,311.7,74.7)),dot(i+float3(1,1,0),float3(127.1,311.7,74.7))))*43758.5453);
    return lerp(lerp(h.x,h.y,f.x),lerp(h.z,h.w,f.x),f.y);
}
float3 HsinBump(float3 pos,float3 n,float h,float strength) {
    float3 sx=ddx(pos),sy=ddy(pos);
    float3 r1=cross(sy,n),r2=cross(n,sx);
    float det=dot(sx,r1);
    float3 grad=sign(det)*(ddx(h)*r1+ddy(h)*r2);
    return normalize(abs(det)*n-strength*grad);
}
half4 HsinFragment(Varyings i):SV_Target {
    UNITY_SETUP_INSTANCE_ID(i);
    UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(i);
    float3 n=normalize(i.normalWS),v=GetWorldSpaceNormalizeViewDir(i.positionWS);
    float3 specN=n;
    #if !defined(HSIN_NAILS)
    specN=HsinSkinDetailNormal(i.positionWS,i.positionOS,n,i.uv);
    #endif
    float lightValue,ao; float3 spec;
    #if defined(HSIN_NAILS)
    HsinLighting(i.positionWS,n,specN,v,GetNormalizedScreenSpaceUV(i.positionCS),1,lightValue,spec,ao);
    float3 base=NailsColor(HsinBW(SAMPLE_TEXTURE2D(_BaseMap,sampler_BaseMap,i.uv).rgb))*_BaseColor.rgb;
    float3 shaded=lerp(base,HsinHSV(base,0.5,1.05,0.4),NailsShadow(lightValue).r);
    float rim=NailsRim(HsinFresnel(saturate(dot(n,v)))).r;
    shaded=lerp(shaded,max(shaded,base+0.005),rim);
    float hs=spec.b;
    float high=lerp(saturate((hs-0.05)/0.9),step(0.5,hs),0.2);
    float3 color=shaded+(base+0.005)*high;
    #else
    HsinLighting(i.positionWS,n,specN,v,GetNormalizedScreenSpaceUV(i.positionCS),0.35,lightValue,spec,ao);
    float3 tex=HsinSkinCubic(TEXTURE2D_ARGS(_BaseMap,sampler_BaseMap),i.uv,_BaseMap_TexelSize).rgb;
    float3 base=float3(BodyCurve(tex.r),BodyCurve(tex.g),BodyCurve(tex.b));
    base*=float3(0.938679338,0.854993522,0.938686013);
    base*=lerp(1.0.xxx,float3(0.791292846,0.603827834,0.603827536),HsinBW(HsinSkinCubic(TEXTURE2D_ARGS(_NeckMask2,sampler_NeckMask2),i.uv,_NeckMask2_TexelSize).rgb));
    base=lerp(base,float3(0.679556668,0.376262963,0.376262963),HsinBW(HsinSkinCubic(TEXTURE2D_ARGS(_NeckMask,sampler_NeckMask),i.uv,_NeckMask_TexelSize).rgb));
    base*=lerp(1.0.xxx,float3(0.9,0.45,0.45),HsinBW(HsinSkinCubic(TEXTURE2D_ARGS(_BlushMask,sampler_BlushMask),i.uv,_BlushMask_TexelSize).rgb));
    base*=lerp(1.0.xxx,float3(0.835387468,0.723789155,0.699512839),HsinBW(HsinSkinCubic(TEXTURE2D_ARGS(_BodyMask,sampler_BodyMask),i.uv,_BodyMask_TexelSize).rgb));
    base*=_BaseColor.rgb;
    float3 shaded=base*lerp(1.0.xxx,float3(0.887923419,0.773291171,0.773291171),BodyAO(ao).r*_AOWeight);
    float3 shadowTint=lerp(1.0.xxx,HsinSkinShadowColor(lightValue),HsinSkinShadowMask(lightValue));
    shaded*=shadowTint;
    float rim=HsinSkinRim(HsinFresnel(abs(dot(n,v))));
    shaded=lerp(shaded,base+0.1,rim);
    float3 highlight=lerp(base,HsinHSV(base,0.65,0.6,1.4),0.5);
    float specMask=HsinSkinHighlight(HsinBW(spec));
    float3 color=lerp(shaded,highlight,specMask);
    if(_SkinDebug>.5&&_SkinDebug<1.5)return half4(shadowTint,1);
    if(_SkinDebug>1.5&&_SkinDebug<2.5)return half4(rim.xxx,1);
    if(_SkinDebug>2.5&&_SkinDebug<3.5)return half4(specMask.xxx,1);
    if(_SkinDebug>3.5)return half4(specN*.5+.5,1);
    color=HsinApplySkinEnvironment(color,base,n,v,i.positionWS,ao,_SkinEnvironmentInfluence,_SkinReflectionInfluence*_EnvironmentSpecular);
    #endif
    return half4(MixFog(color,i.fog),1);
}
#endif


