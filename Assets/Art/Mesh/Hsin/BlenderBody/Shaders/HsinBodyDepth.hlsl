#ifndef HSIN_BODY_DEPTH_INCLUDED
#define HSIN_BODY_DEPTH_INCLUDED
float3 _LightDirection;
float3 _LightPosition;
Varyings HsinShadowVertex(Attributes i) {
    Varyings o=HsinVertex(i);
    float3 ld=_LightDirection;
    #if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
    ld=normalize(_LightPosition-o.positionWS);
    #endif
    o.positionCS=TransformWorldToHClip(ApplyShadowBias(o.positionWS,normalize(o.normalWS),ld));
    #if UNITY_REVERSED_Z
    o.positionCS.z=min(o.positionCS.z,UNITY_NEAR_CLIP_VALUE);
    #else
    o.positionCS.z=max(o.positionCS.z,UNITY_NEAR_CLIP_VALUE);
    #endif
    return o;
}
half4 HsinDepthFragment(Varyings i):SV_Target { return 0; }
half4 HsinNormalFragment(Varyings i):SV_Target {
    float3 n=normalize(i.normalWS);
    #if defined(_GBUFFER_NORMALS_OCT)
    float2 oct=PackNormalOctQuadEncode(n);
    return half4(PackFloat2To888(saturate(oct*0.5+0.5)),0);
    #else
    return half4(n,0);
    #endif
}
#endif
