#ifndef HSIN_SKIN_ENVIRONMENT_INCLUDED
#define HSIN_SKIN_ENVIRONMENT_INCLUDED
#include "HsinHairLocalShadowReceiver.hlsl"
// A shared additive environment response for the face and body skin.
// Keep sky radiance out of the artist's toon-shadow and highlight thresholds.
float3 HsinSkinDiffuseIrradiance(float3 positionWS,float3 normalWS,float localShadow,float castStrength)
{
    #if defined(_MAIN_LIGHT_SHADOWS_SCREEN)
    float4 shadowCoord=ComputeScreenPos(TransformWorldToHClip(positionWS));
    #else
    float4 shadowCoord=TransformWorldToShadowCoord(positionWS);
    #endif
    Light light=GetMainLight(shadowCoord,positionWS,half4(1,1,1,1));
    light.shadowAttenuation=lerp(1.0,HsinCharacterShadowAttenuation(light.shadowAttenuation,localShadow),castStrength);
    float3 diffuse=0.05.xxx+light.color*saturate(dot(normalWS,light.direction))*light.distanceAttenuation*light.shadowAttenuation*INV_PI;
    #if defined(_ADDITIONAL_LIGHTS)
    for(uint index=0;index<(uint)GetAdditionalLightsCount();index++){
        Light extra=GetAdditionalLight(index,positionWS,half4(1,1,1,1));
        diffuse+=extra.color*saturate(dot(normalWS,extra.direction))*extra.distanceAttenuation*lerp(1.0,extra.shadowAttenuation,castStrength)*INV_PI;
    }
    #endif
    return diffuse;
}
float HsinSkinCastShadow(float3 positionWS,float3 normalWS){
 #if defined(_MAIN_LIGHT_SHADOWS_SCREEN)
 float4 coord=ComputeScreenPos(TransformWorldToHClip(positionWS));
 #else
 float4 coord=TransformWorldToShadowCoord(positionWS);
 #endif
 return HsinCharacterMainShadow(GetMainLight(coord).shadowAttenuation,positionWS,normalWS);
}
float3 HsinApplySkinEnvironment(float3 shaded,float3 baseColor,float3 normalWS,float3 viewWS,float3 positionWS,float ao,float diffuseInfluence,float reflectionInfluence)
{
    float3 ambient=max(0,SampleSH(normalWS))*0.8;
    float3 reflected=GlossyEnvironmentReflection(reflect(-viewWS,normalWS),positionWS,0.415,ao);
    return shaded+baseColor*ambient*ao*diffuseInfluence+reflected*0.35*reflectionInfluence;
}
#endif
