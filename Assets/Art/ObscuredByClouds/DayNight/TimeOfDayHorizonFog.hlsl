#ifndef OBC_TIME_OF_DAY_HORIZON_FOG_INCLUDED
#define OBC_TIME_OF_DAY_HORIZON_FOG_INCLUDED
float _ObcTodWaterFogInfluence;
float4 _ObcTodHorizonFogColor;
float _ObcTodHorizonFogSinWidth;
float ObcHorizonFogWeight(float3 worldDirection)
{
    float height = abs(normalize(worldDirection).y);
    float width = max(.0001, _ObcTodHorizonFogSinWidth);
    // A small fully fogged core keeps very bright HDR skies from bleeding
    // through the exact horizon; both edges still fade with zero slope.
    float band = 1.0 - smoothstep(width * .15, width, height);
    return band * saturate(_ObcTodWaterFogInfluence);
}
float3 ApplyObcHorizonFog(float3 color, float3 worldDirection)
{
    return lerp(color, _ObcTodHorizonFogColor.rgb, ObcHorizonFogWeight(worldDirection));
}
#endif
