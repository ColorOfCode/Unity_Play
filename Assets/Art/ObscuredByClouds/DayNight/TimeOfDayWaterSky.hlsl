#ifndef OBC_TIME_OF_DAY_WATER_SKY_INCLUDED
#define OBC_TIME_OF_DAY_WATER_SKY_INCLUDED
#include "TimeOfDaySky.hlsl"
TEXTURECUBE(_ShuimianHorizonSky);
SAMPLER(sampler_ShuimianHorizonSky);
float4 _ShuimianHorizonSkyHDR, _ShuimianHorizonSkyTint, _ShuimianHorizonParams;
float _ShuimianHorizonProcedural, _ShuimianHorizonSkyMip;
float _ShuimianHorizonDayNightHDRI;
float4 _ShuimianHDRITint;
float _ShuimianHDRIExposure;
float3 SampleObcWaterSky(float3 ray, float mip)
{
    ray = normalize(ray);
    if (_ShuimianHorizonProcedural > .5) return EvaluateObcTimeOfDaySky(ray);
    float s, c; sincos(_ShuimianHorizonParams.w, s, c);
    float3 skyRay = float3(c * ray.x - s * ray.z, ray.y, s * ray.x + c * ray.z);
    half4 encoded = SAMPLE_TEXTURECUBE_LOD(_ShuimianHorizonSky, sampler_ShuimianHorizonSky, skyRay, mip + _ShuimianHorizonSkyMip);
    float3 color = DecodeHDREnvironment(encoded, _ShuimianHorizonSkyHDR);
    if (_ShuimianHorizonDayNightHDRI > .5)
    {
        #ifdef UNITY_COLORSPACE_GAMMA
            const float tintScale = 2;
        #else
            const float tintScale = 4.5947938;
        #endif
        color *= _ShuimianHDRITint.rgb * _ShuimianHDRIExposure * tintScale;
    }
    else color *= _ShuimianHorizonSkyTint.rgb;
    return ApplyObcHorizonFog(color, ray);
}
#endif
