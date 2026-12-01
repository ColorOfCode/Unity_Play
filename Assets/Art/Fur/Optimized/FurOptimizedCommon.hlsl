#ifndef FUR_OPTIMIZED_COMMON_INCLUDED
#define FUR_OPTIMIZED_COMMON_INCLUDED
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

CBUFFER_START(UnityPerMaterial)
float4 _MainTex_ST, _Furnoise_ST, _FlowMap_ST, _FurMaskTex_ST;
half4 _Color, _OcclusionColor, _SPColor1, _SPColor2;
float4 _ForceGlobal, _SpecExp;
float _FurLength, _GravityStrength, _GroomStrength, _LengthVariation;
float _MaskPower, _StrandDensity, _StrandRadius, _TipRadius, _NoiseVariation;
float _RootAO, _Specular, _Transmission, _RimStrength, _Cutoff;
float _StrandWidth, _StrandTipWidth, _HairsPerTriangle, _ShellCount;
CBUFFER_END
TEXTURE2D(_MainTex); SAMPLER(sampler_MainTex);
TEXTURE2D(_Furnoise); SAMPLER(sampler_Furnoise);
TEXTURE2D(_FlowMap); SAMPLER(sampler_FlowMap);
TEXTURE2D(_FurMaskTex); SAMPLER(sampler_FurMaskTex);
UNITY_INSTANCING_BUFFER_START(FurProps)
    UNITY_DEFINE_INSTANCED_PROP(float, _Offset)
#if defined(FUR_CONNECTED_STRANDS)
    UNITY_DEFINE_INSTANCED_PROP(float4x4, _PreviousLayerMatrix)
    UNITY_DEFINE_INSTANCED_PROP(float, _HairBatchStart)
#endif
UNITY_INSTANCING_BUFFER_END(FurProps)

struct FurAttributes
{
    float4 positionOS : POSITION;
    float3 normalOS : NORMAL;
    float4 tangentOS : TANGENT;
    float2 uv : TEXCOORD0;
    UNITY_VERTEX_INPUT_INSTANCE_ID
};
struct FurVaryings
{
    float4 positionCS : SV_POSITION;
    float3 positionWS : TEXCOORD0;
    half3 normalWS : TEXCOORD1;
    half3 strandWS : TEXCOORD2;
    float2 uv : TEXCOORD3;
    half fog : TEXCOORD4;
#if defined(FUR_CONNECTED_STRANDS)
    half2 ribbon : TEXCOORD5;
#endif
    UNITY_VERTEX_INPUT_INSTANCE_ID
    UNITY_VERTEX_OUTPUT_STEREO
};
float FurLayer()
{
#if FUR_SHELL
    return saturate(UNITY_ACCESS_INSTANCED_PROP(FurProps, _Offset));
#else
    return 0.0;
#endif
}
float FurMask(float2 uv)
{
    float value = SAMPLE_TEXTURE2D(_FurMaskTex, sampler_FurMaskTex,
        uv * _FurMaskTex_ST.xy + _FurMaskTex_ST.zw).r;
    return pow(saturate(value), max(_MaskPower, 0.01));
}

// Every shell samples the same root UV. Only radius changes with height:
// no independently scrolling/offset noise that disconnects adjacent layers.
float2 FurHash(float2 p)
{
    float3 q = frac(float3(p.xyx) * float3(0.1031, 0.1030, 0.0973));
    q += dot(q, q.yzx + 33.33);
    return frac((q.xx + q.yz) * q.zy);
}
float FurCoverage(float2 uv, float layer)
{
    float mask = FurMask(uv);
    float2 grid = uv * max(_StrandDensity, 1.0);
    float2 cell = floor(grid);
    float2 local = frac(grid);
    float nearest = 4.0;
    float seed = 0.5;
    [unroll] for (int y = -1; y <= 1; ++y)
    {
        [unroll] for (int x = -1; x <= 1; ++x)
        {
            float2 neighbor = float2(x, y);
            float2 random = FurHash(cell + neighbor);
            float2 delta = neighbor + 0.15 + 0.7 * random - local;
            float distanceSq = dot(delta, delta);
            if (distanceSq < nearest) { nearest = distanceSq; seed = random.x; }
        }
    }
    float noise = SAMPLE_TEXTURE2D(_Furnoise, sampler_Furnoise,
        uv * _Furnoise_ST.xy + _Furnoise_ST.zw).r;
    float variation = lerp(1.0, lerp(0.7, 1.15, noise), _NoiseVariation);
    float radius = lerp(_StrandRadius, _TipRadius, pow(layer, 0.8));
    radius *= lerp(0.8, 1.15, seed) * variation;
    float distanceToRoot = sqrt(nearest);
    float footprint = max(length(ddx(grid)), length(ddy(grid)));
    float aa = max(0.5 * footprint, 0.001);
    float coverage = 1.0 - smoothstep(radius - aa, radius + aa, distanceToRoot);
    return coverage * smoothstep(0.005, 0.08, mask);
}

float FurSurfaceCoverage(FurVaryings input, float layer)
{
#if defined(FUR_CONNECTED_STRANDS)
    float edge = abs(input.ribbon.x);
    float aa = clamp(fwidth(edge), 0.001, 1.0);
    return (1.0 - smoothstep(1.0 - aa, 1.0 + aa, edge))
        * smoothstep(0.005, 0.08, FurMask(input.uv));
#else
    return FurCoverage(input.uv, layer);
#endif
}

void FurGeometryAtLayer(FurAttributes input, float layer, out float3 positionOS, out float3 strandOS)
{
    float3 normal = normalize(input.normalOS);
    float3 tangent = SafeNormalize(input.tangentOS.xyz);
    float3 bitangent = cross(normal, tangent) * input.tangentOS.w;
    float4 groom = SAMPLE_TEXTURE2D_LOD(_FlowMap, sampler_FlowMap,
        input.uv * _FlowMap_ST.xy + _FlowMap_ST.zw, 0);
    float2 flow = groom.rg * 2.0 - 1.0;
    float3 comb = (tangent * flow.x + bitangent * flow.y) * _GroomStrength;
    // Keep the original normal/gravity bending law; add surface grooming.
    float3 bend = (_ForceGlobal.xyz - normal) * _GravityStrength + comb;
    float mask = SAMPLE_TEXTURE2D_LOD(_FurMaskTex, sampler_FurMaskTex,
        input.uv * _FurMaskTex_ST.xy + _FurMaskTex_ST.zw, 0).r;
    float lengthScale = pow(saturate(mask), max(_MaskPower, 0.01));
    lengthScale *= lerp(1.0, lerp(0.7, 1.0, groom.b), _LengthVariation);
    positionOS = input.positionOS.xyz;
#if FUR_SHELL
    positionOS += (normal * layer + bend * layer * layer) * _FurLength * lengthScale;
#endif
    strandOS = SafeNormalize(normal + 2.0 * bend * layer);
}
FurVaryings FurVertex(FurAttributes input)
{
    FurVaryings output = (FurVaryings)0;
    UNITY_SETUP_INSTANCE_ID(input);
    UNITY_TRANSFER_INSTANCE_ID(input, output);
    UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);
    float3 positionOS, strandOS;
    FurGeometryAtLayer(input, FurLayer(), positionOS, strandOS);
    output.positionWS = TransformObjectToWorld(positionOS);
    output.positionCS = TransformWorldToHClip(output.positionWS);
    output.normalWS = TransformObjectToWorldNormal(input.normalOS);
    output.strandWS = TransformObjectToWorldDir(strandOS);
    output.uv = input.uv;
    output.fog = ComputeFogFactor(output.positionCS.z);
    return output;
}
float FurLobe(float3 tangent, float3 halfVector, float exponent)
{
    float dotTH = clamp(dot(tangent, halfVector), -1.0, 1.0);
    float sinTH = sqrt(saturate(1.0 - dotTH * dotTH));
    return smoothstep(-1.0, 0.0, dotTH) * pow(max(sinTH, 0.0001), max(exponent, 1.0));
}
half3 FurLight(Light light, half3 normal, half3 strand, half3 view, half3 albedo, float layer)
{
    float ndl = dot(normal, light.direction);
    float3 halfway = SafeNormalize(light.direction + view);
    float3 primary = SafeNormalize(strand + normal * _SpecExp.z);
    float3 secondary = SafeNormalize(strand + normal * _SpecExp.w);
    half3 spec = FurLobe(primary, halfway, _SpecExp.x) * _SPColor1.rgb;
    spec += FurLobe(secondary, halfway, _SpecExp.y) * _SPColor2.rgb;
    spec *= _Specular * lerp(0.08, 0.25, layer) * saturate(ndl * 0.5 + 0.5);
    half transmission = pow(saturate(dot(-light.direction, view)), 4.0);
    transmission *= saturate(-ndl) * _Transmission * layer;
    half rim = pow(1.0 - saturate(dot(normal, view)), 3.0);
    half3 diffuse = albedo * (saturate(ndl) + transmission);
    return (diffuse + spec + albedo * rim * _RimStrength * saturate(ndl))
        * light.color * light.distanceAttenuation * light.shadowAttenuation;
}
half4 FurFragment(FurVaryings input) : SV_Target
{
    UNITY_SETUP_INSTANCE_ID(input);
    UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
    float layer = FurLayer();
#if defined(FUR_CONNECTED_STRANDS)
    layer = input.ribbon.y;
#endif
    half alpha = 1.0;
#if FUR_SHELL
    alpha = FurSurfaceCoverage(input, layer);
    clip(alpha - _Cutoff);
#endif
    half3 normal = normalize(input.normalWS);
    half3 strand = normalize(input.strandWS);
    half3 view = SafeNormalize(GetWorldSpaceViewDir(input.positionWS));
    half3 albedo = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex,
        input.uv * _MainTex_ST.xy + _MainTex_ST.zw).rgb * _Color.rgb;
    float root = FurMask(input.uv) * (1.0 - layer) * (1.0 - layer);
    half3 rootTint = lerp(half3(1,1,1), _OcclusionColor.rgb, root * 0.45);
    half ao = lerp(1.0, _RootAO, root);
    half3 color = SampleSH(normal) * albedo * rootTint * ao;
#if defined(_MAIN_LIGHT_SHADOWS_SCREEN)
    float4 shadowCoord = ComputeScreenPos(TransformWorldToHClip(input.positionWS));
#else
    float4 shadowCoord = TransformWorldToShadowCoord(input.positionWS);
#endif
    Light mainLight = GetMainLight(shadowCoord, input.positionWS, unity_ProbesOcclusion);
    color += FurLight(mainLight, normal, strand, view, albedo * rootTint, layer);
#if defined(_ADDITIONAL_LIGHTS) || defined(_ADDITIONAL_LIGHTS_VERTEX)
    uint lightCount = GetAdditionalLightsCount();
    for (uint i = 0u; i < lightCount; ++i)
    {
        Light light = GetAdditionalLight(i, input.positionWS, unity_ProbesOcclusion);
        color += FurLight(light, normal, strand, view, albedo * rootTint, layer);
    }
#endif
    color = MixFog(color, input.fog);
    return half4(color, alpha);
}

float3 _LightDirection, _LightPosition;
FurVaryings FurShadowVertex(FurAttributes input)
{
    FurVaryings output = FurVertex(input);
    float3 direction = _LightDirection;
#if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
    direction = normalize(_LightPosition - output.positionWS);
#endif
    output.positionCS = TransformWorldToHClip(ApplyShadowBias(output.positionWS,
        normalize(output.normalWS), direction));
#if UNITY_REVERSED_Z
    output.positionCS.z = min(output.positionCS.z, UNITY_NEAR_CLIP_VALUE);
#else
    output.positionCS.z = max(output.positionCS.z, UNITY_NEAR_CLIP_VALUE);
#endif
    return output;
}
half4 FurDepthFragment(FurVaryings input) : SV_Target
{
    UNITY_SETUP_INSTANCE_ID(input);
    half alpha = 1.0;
#if FUR_SHELL
    alpha = FurSurfaceCoverage(input, FurLayer());
    clip(alpha - _Cutoff);
#endif
    return half4(0, 0, 0, alpha);
}
half4 FurDepthNormalsFragment(FurVaryings input) : SV_Target
{
    UNITY_SETUP_INSTANCE_ID(input);
    half alpha = 1.0;
#if FUR_SHELL
    alpha = FurSurfaceCoverage(input, FurLayer());
    clip(alpha - _Cutoff);
#endif
    half3 normal = normalize(input.normalWS);
#if defined(_GBUFFER_NORMALS_OCT)
    float2 octNormal = PackNormalOctQuadEncode(normal);
    return half4(PackFloat2To888(saturate(octNormal * 0.5 + 0.5)), alpha);
#else
    return half4(normal, alpha);
#endif
}
#endif
