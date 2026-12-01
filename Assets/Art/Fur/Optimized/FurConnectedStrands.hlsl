#ifndef FUR_CONNECTED_STRANDS_GEOMETRY_INCLUDED
#define FUR_CONNECTED_STRANDS_GEOMETRY_INCLUDED

struct FurStrandControl
{
    float4 positionOS : SV_POSITION;
    float3 normalOS : TEXCOORD0;
    float4 tangentOS : TEXCOORD1;
    float2 uv : TEXCOORD2;
    UNITY_VERTEX_INPUT_INSTANCE_ID
    UNITY_VERTEX_OUTPUT_STEREO
};
FurStrandControl FurStrandVertex(FurAttributes input)
{
    FurStrandControl output = (FurStrandControl)0;
    UNITY_SETUP_INSTANCE_ID(input);
    UNITY_TRANSFER_INSTANCE_ID(input, output);
    UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);
    output.positionOS = input.positionOS;
    output.normalOS = input.normalOS;
    output.tangentOS = input.tangentOS;
    output.uv = input.uv;
    return output;
}

FurVaryings FurRibbonVertex(FurAttributes root, float3 center, float3 side,
    float halfWidth, float edge, float height, float3 strand, float3 normal)
{
    FurVaryings output = (FurVaryings)0;
    UNITY_TRANSFER_INSTANCE_ID(root, output);
    UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);
    output.positionWS = center + side * halfWidth * edge;
    output.positionCS = TransformWorldToHClip(output.positionWS);
#if defined(FUR_STRAND_SHADOW)
    float3 lightDirection = _LightDirection;
#if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
    lightDirection = SafeNormalize(_LightPosition - output.positionWS);
#endif
    output.positionCS = TransformWorldToHClip(ApplyShadowBias(output.positionWS, normal, lightDirection));
#if UNITY_REVERSED_Z
    output.positionCS.z = min(output.positionCS.z, UNITY_NEAR_CLIP_VALUE);
#else
    output.positionCS.z = max(output.positionCS.z, UNITY_NEAR_CLIP_VALUE);
#endif
#endif
    output.normalWS = normal;
    output.strandWS = strand;
    output.uv = root.uv;
    output.fog = ComputeFogFactor(output.positionCS.z);
    output.ribbon = half2(edge, height);
    return output;
}

// One quad per hair per layer bridges the previous and current shell exactly.
// Root positions depend only on UVs, so animation cannot change their identity.
[maxvertexcount(48)]
void FurStrandGeometry(triangle FurStrandControl input[3], inout TriangleStream<FurVaryings> stream)
{
    UNITY_SETUP_INSTANCE_ID(input[0]);
    float height = FurLayer();
    float previousHeight = max(0.0, height - rcp(max(_ShellCount, 1.0)));
    float4x4 previousMatrix = UNITY_ACCESS_INSTANCED_PROP(FurProps, _PreviousLayerMatrix);
    float2 triangleSeed = input[0].uv * 17.17 + input[1].uv * 37.31 + input[2].uv * 71.73;
    float hairStart = UNITY_ACCESS_INSTANCED_PROP(FurProps, _HairBatchStart);
    float totalHairs = max(1.0, floor(_HairsPerTriangle));
    // Each invocation emits at most 48 vertices; further invocations add roots.
    int hairs = (int)min(12.0, max(0.0, totalHairs - hairStart));
    float objectScale = length(mul((float3x3)GetObjectToWorldMatrix(), float3(1,0,0)));
    [loop] for (int hair = 0; hair < hairs; ++hair)
    {
        float hairId = hairStart + hair;
        float2 random = FurHash(triangleSeed + float2(hairId * 7.23, hairId * 0.37));
        float rootX = sqrt(random.x);
        float3 bary = float3(1.0 - rootX, rootX * (1.0 - random.y), rootX * random.y);
        FurAttributes root = (FurAttributes)0;
        UNITY_TRANSFER_INSTANCE_ID(input[0], root);
        root.positionOS = input[0].positionOS * bary.x + input[1].positionOS * bary.y + input[2].positionOS * bary.z;
        root.positionOS.w = 1.0;
        root.normalOS = SafeNormalize(input[0].normalOS * bary.x + input[1].normalOS * bary.y + input[2].normalOS * bary.z);
        root.tangentOS.xyz = SafeNormalize(input[0].tangentOS.xyz * bary.x + input[1].tangentOS.xyz * bary.y + input[2].tangentOS.xyz * bary.z);
        root.tangentOS.w = input[0].tangentOS.w;
        root.uv = input[0].uv * bary.x + input[1].uv * bary.y + input[2].uv * bary.z;
        float mask = SAMPLE_TEXTURE2D_LOD(_FurMaskTex, sampler_FurMaskTex,
            root.uv * _FurMaskTex_ST.xy + _FurMaskTex_ST.zw, 0).r;
        if (mask <= 0.005) continue;
        float3 beginOS, endOS, ignored;
        FurGeometryAtLayer(root, previousHeight, beginOS, ignored);
        FurGeometryAtLayer(root, height, endOS, ignored);
        float3 beginWS = mul(previousMatrix, float4(beginOS, 1.0)).xyz;
        float3 endWS = TransformObjectToWorld(endOS);
        float3 strand = SafeNormalize(endWS - beginWS);
        float3 normal = TransformObjectToWorldNormal(root.normalOS);
        float3 view = SafeNormalize(GetWorldSpaceViewDir((beginWS + endWS) * 0.5));
#if defined(FUR_STRAND_SHADOW)
        view = _LightDirection;
#if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
        view = SafeNormalize(_LightPosition - (beginWS + endWS) * 0.5);
#endif
#endif
        float3 side = SafeNormalize(cross(strand, view));
        float widthScale = objectScale * lerp(0.65, 1.1, random.y);
        float beginWidth = lerp(_StrandWidth, _StrandTipWidth, pow(previousHeight, 0.75)) * widthScale;
        float endWidth = lerp(_StrandWidth, _StrandTipWidth, pow(height, 0.75)) * widthScale;
        stream.Append(FurRibbonVertex(root, beginWS, side, beginWidth, -1, previousHeight, strand, normal));
        stream.Append(FurRibbonVertex(root, beginWS, side, beginWidth,  1, previousHeight, strand, normal));
        stream.Append(FurRibbonVertex(root, endWS, side, endWidth, -1, height, strand, normal));
        stream.Append(FurRibbonVertex(root, endWS, side, endWidth,  1, height, strand, normal));
        stream.RestartStrip();
    }
}
#endif
