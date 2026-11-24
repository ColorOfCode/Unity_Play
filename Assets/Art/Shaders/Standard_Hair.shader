// Standalone hair cards for Unity 2021.3 / URP 12. No ASE runtime/editor dependency.
Shader "URP/Standard_Hair"
{
    Properties
    {
        _BaseMap("Base Color", 2D) = "white" {}
        _Specular("Primary Reflection", Range(0,1)) = 0.5
        _Roughness("Roughness", Range(0,1)) = 0.5
        _Scatter("Multiple Scattering", Range(0,1)) = 0.5
        _OpacityMap("Opacity (R)", 2D) = "white" {}
        _AlphaLevel("Opacity Strength", Float) = 1
        _Cutoff("Cutoff", Range(0,1)) = 0.3
        _ShadowCutoff("Shadow Cutoff", Range(0,1)) = 0.1
        _Dither("Dither", Range(0,1)) = 0
        _IDMAP("Strand Variation (B)", 2D) = "white" {}
        [Toggle(_IDMAP_ON)] _UseIDMap("Use Strand Variation Map", Float) = 0
        _Noise("Strand Variation Strength", Range(0,1)) = 0.1
        _FlowMap("Strand Flow (RG)", 2D) = "white" {}
        [Toggle(_FLOWMAP_ON)] _FLOWMAP("Use Flow Map", Float) = 0
        _ChangeColorMaps("Color Atlas (10 Rows)", 2D) = "white" {}
        _ChangeScatterMaps("Scattering Atlas (10 Rows)", 2D) = "white" {}
        _ChangeAmount("Color Selection", Range(1,10)) = 1
        [Toggle(_CHANGECOLOR_ON)] _CHANGECOLOR("Use Color Atlas", Float) = 0
        _ShadowScatter("Shadow Scattering", Range(0,1)) = 1
        _ScreenSpaceAO("Screen Space AO Strength", Range(0,1)) = 1
        _AmbientNormalBlend("Ambient Surface Normal Blend", Range(0,1)) = 0
        [Toggle(_HAIR_IBL)] _UseEnvironmentSpecular("Enable Environment Specular", Float) = 0
        _EnvironmentSpecular("Environment Specular Strength", Range(0,2)) = 1
        _EnvRotation("Environment Rotation", Range(0,360)) = 0
        [HideInInspector] _QueueOffset("Queue Offset", Float) = 0
        [HideInInspector][NoScaleOffset] unity_Lightmaps("Lightmaps", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_LightmapsInd("Directional Lightmaps", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_ShadowMasks("Shadow Masks", 2DArray) = "" {}
    }
    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="TransparentCutout" "Queue"="Geometry" }
        Cull Off
        ZWrite On
        ZTest LEqual

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #if defined(_CLUSTERED_RENDERING) && defined(_LIGHT_COOKIES)
            // URP 12's implicit cookie gradients cannot be used in its divergent
            // clustered loop on DX11. Keep URP's coordinates and use explicit LOD.
            #define SampleAdditionalLightsCookieAtlasTexture HairUnusedImplicitCookieSample
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LightCookie/LightCookieInput.hlsl"
            #undef SampleAdditionalLightsCookieAtlasTexture
            real4 SampleAdditionalLightsCookieAtlasTexture(float2 uv)
            {
                return SAMPLE_TEXTURE2D_LOD(_AdditionalLightsCookieAtlasTexture, sampler_AdditionalLightsCookieAtlasTexture, uv, 0);
            }
        #endif
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

        // One unconditional layout shared by every pass, including shadow/meta.
        CBUFFER_START(UnityPerMaterial)
            float4 _BaseMap_ST, _OpacityMap_ST, _IDMAP_ST, _FlowMap_ST;
            float _Specular, _Roughness, _Scatter, _AlphaLevel;
            float _Cutoff, _ShadowCutoff, _Dither, _Noise;
            float _ChangeAmount, _ShadowScatter, _ScreenSpaceAO, _AmbientNormalBlend;
            float _EnvironmentSpecular, _EnvRotation, _UseIDMap, _UseEnvironmentSpecular;
            float _QueueOffset;
        CBUFFER_END
        TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);
        TEXTURE2D(_OpacityMap); SAMPLER(sampler_OpacityMap);
        TEXTURE2D(_IDMAP); SAMPLER(sampler_IDMAP);
        TEXTURE2D(_FlowMap); SAMPLER(sampler_FlowMap);
        TEXTURE2D(_ChangeColorMaps); SAMPLER(sampler_ChangeColorMaps);
        TEXTURE2D(_ChangeScatterMaps); SAMPLER(sampler_ChangeScatterMaps);

        struct HairAttributes
        {
            float4 positionOS : POSITION;
            float3 normalOS : NORMAL;
            float4 tangentOS : TANGENT;
            float2 uv : TEXCOORD0;
            float2 lightmapUV : TEXCOORD1;
            float2 dynamicLightmapUV : TEXCOORD2;
            UNITY_VERTEX_INPUT_INSTANCE_ID
        };
        struct HairVaryings
        {
            float4 positionCS : SV_POSITION;
            float3 positionWS : TEXCOORD0;
            half3 normalWS : TEXCOORD1;
            half4 tangentWS : TEXCOORD2;
            float2 uv : TEXCOORD3;
            half4 fogAndVertexLight : TEXCOORD4;
            DECLARE_LIGHTMAP_OR_SH(lightmapUV, vertexSH, 5);
            #if defined(DYNAMICLIGHTMAP_ON)
                float2 dynamicLightmapUV : TEXCOORD6;
            #endif
            UNITY_VERTEX_INPUT_INSTANCE_ID
            UNITY_VERTEX_OUTPUT_STEREO
        };
        struct HairDepthVaryings
        {
            float4 positionCS : SV_POSITION;
            float2 uv : TEXCOORD0;
            UNITY_VERTEX_INPUT_INSTANCE_ID
            UNITY_VERTEX_OUTPUT_STEREO
        };
        float3 HairNormalize(float3 value, float3 fallback)
        {
            float lengthSquared = dot(value, value);
            return lengthSquared > 1e-10 ? value * rsqrt(max(lengthSquared, 1e-10)) : fallback;
        }
        float3 HairPerpendicular(float3 strand)
        {
            float3 axis = abs(strand.y) < 0.99 ? float3(0,1,0) : float3(1,0,0);
            return HairNormalize(cross(strand, axis), float3(0,0,1));
        }
        float HairBayer(float2 pixelPosition)
        {
            const float bayer[16] = {1,9,3,11,13,5,15,7,4,12,2,10,16,8,14,6};
            uint2 pixel = (uint2)pixelPosition & 3u;
            return bayer[pixel.y * 4u + pixel.x] * (1.0 / 16.0);
        }
        float HairCoverageThreshold(float cutoff, float dither, float bayer)
        {
            // Algebraically equivalent to the old clip for nonzero coverage at
            // existing material settings, but a Bayer value can never create hair
            // where opacity is zero. At full dither use coverage against Bayer.
            dither = saturate(dither);
            if (dither >= 0.999) return bayer;
            return max((cutoff - dither * bayer) / max(1.0 - dither, 0.001), 1e-5);
        }
        float HairClip(float2 uv, float2 pixelPosition, float cutoff)
        {
            float coverage = max(0.0, SAMPLE_TEXTURE2D(_OpacityMap, sampler_OpacityMap, TRANSFORM_TEX(uv, _OpacityMap)).r * _AlphaLevel);
            clip(coverage - HairCoverageThreshold(cutoff, _Dither, HairBayer(pixelPosition)));
            return saturate(coverage);
        }
        void HairColor(float2 uv, out float3 color, out float scatter)
        {
            #if defined(_CHANGECOLOR_ON)
                float selection = clamp(_ChangeAmount, 1.0, 10.0) - 1.0;
                float2 atlasUV = frac(uv);
                atlasUV.y = clamp(atlasUV.y, 0.1, 0.9);
                float2 uv0 = float2(atlasUV.x, (atlasUV.y + floor(selection)) * 0.1);
                float2 uv1 = float2(atlasUV.x, (atlasUV.y + ceil(selection)) * 0.1);
                float weight = frac(selection);
                color = lerp(SAMPLE_TEXTURE2D(_ChangeColorMaps, sampler_ChangeColorMaps, uv0).rgb, SAMPLE_TEXTURE2D(_ChangeColorMaps, sampler_ChangeColorMaps, uv1).rgb, weight);
                scatter = lerp(SAMPLE_TEXTURE2D(_ChangeScatterMaps, sampler_ChangeScatterMaps, uv0).r, SAMPLE_TEXTURE2D(_ChangeScatterMaps, sampler_ChangeScatterMaps, uv1).r, weight);
            #else
                color = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, TRANSFORM_TEX(uv, _BaseMap)).rgb;
                scatter = _Scatter;
            #endif
            color = saturate(color);
            scatter = saturate(scatter);
        }
        float3 HairStrand(float2 uv, HairVaryings input)
        {
            float3 geometricNormal = normalize(input.normalWS);
            float3 tangent = HairNormalize(input.tangentWS.xyz, HairPerpendicular(geometricNormal));
            float3 bitangent = cross(geometricNormal, tangent) * input.tangentWS.w;
            #if defined(_FLOWMAP_ON)
                float2 flow = SAMPLE_TEXTURE2D(_FlowMap, sampler_FlowMap, TRANSFORM_TEX(uv, _FlowMap)).rg * 2.0 - 1.0;
            #else
                float2 flow = float2(0,1);
            #endif
            #if defined(_IDMAP_ON)
                float id = SAMPLE_TEXTURE2D(_IDMAP, sampler_IDMAP, TRANSFORM_TEX(uv, _IDMAP)).b;
            #else
                // The old shader's default white ID map produces a constant tilt.
                float id = 1.0;
            #endif
            float3 strandTS = HairNormalize(float3(flow, (id * 2.0 - 1.0) * _Noise), float3(0,1,0));
            return HairNormalize(mul(strandTS, float3x3(tangent, bitangent, geometricNormal)), bitangent);
        }
        HairVaryings HairVertex(HairAttributes input)
        {
            HairVaryings output = (HairVaryings)0;
            UNITY_SETUP_INSTANCE_ID(input);
            UNITY_TRANSFER_INSTANCE_ID(input, output);
            UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);
            VertexPositionInputs p = GetVertexPositionInputs(input.positionOS.xyz);
            VertexNormalInputs n = GetVertexNormalInputs(input.normalOS, input.tangentOS);
            output.positionCS = p.positionCS;
            output.positionWS = p.positionWS;
            output.normalWS = n.normalWS;
            output.tangentWS = half4(n.tangentWS, input.tangentOS.w * GetOddNegativeScale());
            output.uv = input.uv;
            output.fogAndVertexLight = half4(ComputeFogFactor(p.positionCS.z), VertexLighting(p.positionWS, n.normalWS));
            OUTPUT_LIGHTMAP_UV(input.lightmapUV, unity_LightmapST, output.lightmapUV);
            OUTPUT_SH(n.normalWS, output.vertexSH);
            #if defined(DYNAMICLIGHTMAP_ON)
                output.dynamicLightmapUV = input.dynamicLightmapUV * unity_DynamicLightmapST.xy + unity_DynamicLightmapST.zw;
            #endif
            return output;
        }
        HairDepthVaryings HairDepthVertex(HairAttributes input)
        {
            HairDepthVaryings output = (HairDepthVaryings)0;
            UNITY_SETUP_INSTANCE_ID(input);
            UNITY_TRANSFER_INSTANCE_ID(input, output);
            UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);
            output.positionCS = TransformObjectToHClip(input.positionOS.xyz);
            output.uv = input.uv;
            return output;
        }
        float HairAsin(float value)
        {
            value = clamp(value, -1.0, 1.0);
            float x = abs(value);
            float arcCos = (-0.156583 * x + HALF_PI) * sqrt(max(1.0 - x, 0.0));
            return HALF_PI - (value >= 0.0 ? arcCos : PI - arcCos);
        }
        float HairGaussian(float width, float theta)
        {
            width = max(width, 1e-4);
            float x = theta / width;
            return exp(-0.5 * x * x) / (sqrt(TWO_PI) * width);
        }
        float HairFresnel(float cosine)
        {
            const float f0 = 0.04652057; // ((1 - 1.55) / (1 + 1.55))^2
            float x = 1.0 - saturate(cosine);
            float x2 = x * x;
            return f0 + (1.0 - f0) * x2 * x2 * x;
        }
        struct HairSurface
        {
            float3 color, logColor, absorption, sqrtColor, scatterTint;
            float3 strand, view, projectedView;
            float sinThetaV, asinThetaV, roughnessSquared, scatter;
        };
        HairSurface HairPrepare(float3 color, float scatter, float3 strand, float3 view)
        {
            HairSurface s;
            s.color = saturate(color);
            s.logColor = log(max(s.color, 1e-4));
            // B=0.3 in the original color-to-absorption fit. RGB remains RGB.
            const float absorptionDenominator = 5.969 - 0.215 * 0.3 + 2.532 * 0.09 - 10.73 * 0.027 + 5.574 * 0.0081 + 0.245 * 0.00243;
            float3 absorption = s.logColor / absorptionDenominator;
            s.absorption = absorption * absorption;
            s.sqrtColor = sqrt(s.color);
            s.scatterTint = max(s.color / max(Luminance(s.color), 1e-4), 1e-4);
            s.strand = strand;
            s.view = view;
            s.sinThetaV = clamp(dot(strand, view), -1.0, 1.0);
            s.asinThetaV = HairAsin(s.sinThetaV);
            s.projectedView = HairNormalize(view - strand * s.sinThetaV, HairPerpendicular(strand));
            float roughness = clamp(_Roughness, 1.0 / 255.0, 1.0);
            s.roughnessSquared = roughness * roughness;
            s.scatter = saturate(scatter);
            return s;
        }
        float3 HairBSDF(HairSurface s, float3 lightDirection, float shadow, float backlit, float area)
        {
            float sinThetaL = clamp(dot(s.strand, lightDirection), -1.0, 1.0);
            float cosThetaD = max(cos(0.5 * abs(s.asinThetaV - HairAsin(sinThetaL))), 1e-3);
            float3 projectedLight = lightDirection - sinThetaL * s.strand;
            float3 projectedView = s.view - s.sinThetaV * s.strand;
            float cosPhi = clamp(dot(projectedLight, projectedView) * rsqrt(max(dot(projectedLight, projectedLight) * dot(projectedView, projectedView) + 1e-4, 1e-4)), -1.0, 1.0);
            float cosHalfPhi = sqrt(saturate(0.5 + 0.5 * cosPhi));
            float sumTheta = sinThetaL + s.sinThetaV;
            float voL = clamp(dot(s.view, lightDirection), -1.0, 1.0);
            // R: surface reflection. Constant scale/shift is folded at compile time.
            const float sa = -0.069942847;
            const float ca = 0.997551000;
            float shift = 2.0 * sa * (ca * cosHalfPhi * sqrt(saturate(1.0 - s.sinThetaV * s.sinThetaV)) + sa * s.sinThetaV);
            float mpR = HairGaussian((area + s.roughnessSquared) * sqrt(2.0) * cosHalfPhi, sumTheta - shift);
            float3 result = mpR * 0.25 * cosHalfPhi * HairFresnel(sqrt(saturate(0.5 + 0.5 * voL))) * _Specular * 2.0 * lerp(1.0, backlit, saturate(-voL));
            // TT: transmission through the fiber, with corrected RGB absorption.
            float nPrime = 1.19 / cosThetaD + 0.36 * cosThetaD;
            float a = rcp(nPrime);
            float h = cosHalfPhi * (1.0 + a * (0.6 - 0.8 * cosPhi));
            float fTT = HairFresnel(cosThetaD * sqrt(saturate(1.0 - h * h)));
            float mpTT = HairGaussian(area + s.roughnessSquared * 0.5, sumTheta - 0.035);
            float ha = h * a;
            float3 transmission = exp(-s.absorption * 2.0 * abs(1.0 - ha * ha / cosThetaD));
            result += mpTT * exp(-3.65 * cosPhi - 3.98) * (1.0 - fTT) * (1.0 - fTT) * transmission * backlit;
            // TRT: one internal reflection.
            float fTRT = HairFresnel(cosThetaD * 0.5);
            float mpTRT = HairGaussian(area + s.roughnessSquared * 2.0, sumTheta - 0.14);
            result += mpTRT * exp(17.0 * cosPhi - 16.78) * (1.0 - fTRT) * (1.0 - fTRT) * fTRT * exp(s.logColor * (0.8 / cosThetaD));
            // The original soft Kajiya-Kay multiple-scattering approximation.
            float kajiyaDiffuse = 1.0 - abs(sinThetaL);
            float wrappedNoL = saturate((dot(s.projectedView, lightDirection) + 1.0) * 0.25);
            float diffuseScatter = INV_PI * lerp(wrappedNoL, kajiyaDiffuse, 0.33) * s.scatter;
            float3 tint = pow(s.scatterTint, 1.0 - saturate(shadow));
            result += max(s.sqrtColor * diffuseScatter * tint, 0.0);
            return max(result, 0.0);
        }
        float3 HairDirect(HairSurface s, Light light, float directAO)
        {
            float shadow = saturate(light.shadowAttenuation);
            float3 bsdf = HairBSDF(s, light.direction, shadow, 1.0, 0.0);
            // Keep the legacy shadow-scattering appearance with an explicit control.
            float lift = lerp(0.5, 0.3, s.scatter) * _ShadowScatter;
            float litShadow = lerp(shadow, saturate(shadow + lift), saturate(dot(s.view, light.direction)));
            return bsdf * light.color * (PI * litShadow * light.distanceAttenuation * directAO);
        }
        ENDHLSL

        Pass
        {
            Name "ForwardHair"
            Tags { "LightMode"="UniversalForwardOnly" }
            HLSLPROGRAM
            #pragma target 4.5
            #pragma vertex HairVertex
            #pragma fragment HairFragment
            #pragma multi_compile_instancing
            #pragma multi_compile_fog
            #pragma multi_compile _ LOD_FADE_CROSSFADE
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
            #pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
            #pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
            #pragma multi_compile_fragment _ _SHADOWS_SOFT
            #pragma multi_compile_fragment _ _SCREEN_SPACE_OCCLUSION
            #pragma multi_compile_fragment _ _LIGHT_LAYERS
            #pragma multi_compile_fragment _ _LIGHT_COOKIES
            #pragma multi_compile _ _CLUSTERED_RENDERING
            #pragma multi_compile _ LIGHTMAP_ON
            #pragma multi_compile _ DYNAMICLIGHTMAP_ON
            #pragma multi_compile _ DIRLIGHTMAP_COMBINED
            #pragma multi_compile _ LIGHTMAP_SHADOW_MIXING
            #pragma multi_compile _ SHADOWS_SHADOWMASK
            #pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING
            #pragma multi_compile_fragment _ _REFLECTION_PROBE_BOX_PROJECTION
            #pragma shader_feature_local_fragment _FLOWMAP_ON
            #pragma shader_feature_local_fragment _CHANGECOLOR_ON
            #pragma shader_feature_local_fragment _IDMAP_ON
            #pragma shader_feature_local_fragment _HAIR_IBL

            half4 HairFragment(HairVaryings input, FRONT_FACE_TYPE frontFace : FRONT_FACE_SEMANTIC) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                // Do not evaluate the expensive fiber model for empty card pixels.
                HairClip(input.uv, input.positionCS.xy, _Cutoff);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy, unity_LODFade.x);
                #endif
                float3 color;
                float scatter;
                HairColor(input.uv, color, scatter);
                float3 strand = HairStrand(input.uv, input);
                float3 surfaceNormal = normalize(input.normalWS) * IS_FRONT_VFACE(frontFace, 1.0, -1.0);
                float3 view = GetWorldSpaceNormalizeViewDir(input.positionWS);
                HairSurface s = HairPrepare(color, scatter, strand, view);
                InputData inputData = (InputData)0;
                inputData.positionWS = input.positionWS;
                inputData.normalWS = surfaceNormal;
                inputData.viewDirectionWS = view;
                inputData.normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(input.positionCS);
                #if defined(_MAIN_LIGHT_SHADOWS_SCREEN)
                    inputData.shadowCoord = ComputeScreenPos(TransformWorldToHClip(input.positionWS));
                #else
                    inputData.shadowCoord = TransformWorldToShadowCoord(input.positionWS);
                #endif
                inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUV);
                float3 ambientNormal = HairNormalize(lerp(strand, surfaceNormal, _AmbientNormalBlend), surfaceNormal);
                #if defined(LIGHTMAP_ON) || defined(DYNAMICLIGHTMAP_ON)
                    #if defined(DYNAMICLIGHTMAP_ON)
                        inputData.bakedGI = SAMPLE_GI(input.lightmapUV, input.dynamicLightmapUV, input.vertexSH, ambientNormal);
                    #else
                        inputData.bakedGI = SAMPLE_GI(input.lightmapUV, input.vertexSH, ambientNormal);
                    #endif
                #else
                    inputData.bakedGI = SampleSH(ambientNormal);
                #endif
                half4 shadowMask = CalculateShadowMask(inputData);
                Light mainLight = GetMainLight(inputData.shadowCoord, input.positionWS, shadowMask);
                MixRealtimeAndBakedGI(mainLight, surfaceNormal, inputData.bakedGI);
                float ao = 1, directAO = 1;
                #if defined(_SCREEN_SPACE_OCCLUSION)
                    AmbientOcclusionFactor factors = GetScreenSpaceAmbientOcclusion(inputData.normalizedScreenSpaceUV);
                    ao = lerp(1.0, factors.indirectAmbientOcclusion, _ScreenSpaceAO);
                    directAO = lerp(1.0, factors.directAmbientOcclusion, _ScreenSpaceAO);
                #endif
                uint layers = GetMeshRenderingLightLayer();
                float3 lighting = 0;
                if (IsMatchingLightLayer(mainLight.layerMask, layers)) lighting += HairDirect(s, mainLight, directAO);
                #if defined(_ADDITIONAL_LIGHTS)
                    uint pixelLightCount = GetAdditionalLightsCount();
                    #if USE_CLUSTERED_LIGHTING
                        for (uint lightIndex=0; lightIndex<min(_AdditionalLightsDirectionalCount, MAX_VISIBLE_LIGHTS); ++lightIndex)
                        {
                            Light light = GetAdditionalLight(lightIndex, input.positionWS, shadowMask);
                            if (IsMatchingLightLayer(light.layerMask, layers)) lighting += HairDirect(s, light, directAO);
                        }
                    #endif
                    LIGHT_LOOP_BEGIN(pixelLightCount)
                        Light light = GetAdditionalLight(lightIndex, input.positionWS, shadowMask);
                        if (IsMatchingLightLayer(light.layerMask, layers)) lighting += HairDirect(s, light, directAO);
                    LIGHT_LOOP_END
                #endif
                #if defined(_ADDITIONAL_LIGHTS_VERTEX)
                    lighting += input.fogAndVertexLight.yzw * s.sqrtColor * s.scatter * directAO;
                #endif
                lighting += TWO_PI * HairBSDF(s, s.projectedView, 1.0, 0.0, 0.2) * inputData.bakedGI * ao;
                #if defined(_HAIR_IBL)
                    // Optional cylinder-normal environment approximation. Disabled
                    // on migrated materials, matching the original SH-only model.
                    float3 r = reflect(-view, s.projectedView);
                    float sn, cs;
                    sincos(radians(_EnvRotation), sn, cs);
                    r = float3(r.x * cs - r.z * sn, r.y, r.x * sn + r.z * cs);
                    float noV = saturate(dot(s.projectedView, view));
                    lighting += GlossyEnvironmentReflection(r, input.positionWS, clamp(_Roughness, 0.01, 1.0), ao) * HairFresnel(noV) * _Specular * _EnvironmentSpecular;
                #endif
                return half4(MixFog(min(lighting, HALF_MAX), input.fogAndVertexLight.x), 1);
            }
            ENDHLSL
        }
        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode"="ShadowCaster" }
            ColorMask 0
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex HairShadowVertex
            #pragma fragment HairShadowFragment
            #pragma multi_compile_instancing
            #pragma multi_compile _ LOD_FADE_CROSSFADE
            #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW
            float3 _LightDirection, _LightPosition;
            HairDepthVaryings HairShadowVertex(HairAttributes input)
            {
                HairDepthVaryings output = (HairDepthVaryings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_TRANSFER_INSTANCE_ID(input, output);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);
                float3 p = TransformObjectToWorld(input.positionOS.xyz);
                float3 n = TransformObjectToWorldNormal(input.normalOS);
                #if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
                    float3 l = HairNormalize(_LightPosition - p, float3(0,1,0));
                #else
                    float3 l = _LightDirection;
                #endif
                output.positionCS = TransformWorldToHClip(ApplyShadowBias(p, n, l));
                #if UNITY_REVERSED_Z
                    output.positionCS.z = min(output.positionCS.z, UNITY_NEAR_CLIP_VALUE);
                #else
                    output.positionCS.z = max(output.positionCS.z, UNITY_NEAR_CLIP_VALUE);
                #endif
                output.uv = input.uv;
                return output;
            }
            half4 HairShadowFragment(HairDepthVaryings input) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                HairClip(input.uv, input.positionCS.xy, _ShadowCutoff);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy, unity_LODFade.x);
                #endif
                return 0;
            }
            ENDHLSL
        }
        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode"="DepthOnly" }
            ColorMask 0
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex HairDepthVertex
            #pragma fragment HairDepthFragment
            #pragma multi_compile_instancing
            #pragma multi_compile _ LOD_FADE_CROSSFADE
            half4 HairDepthFragment(HairDepthVaryings input) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                HairClip(input.uv, input.positionCS.xy, _Cutoff);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy, unity_LODFade.x);
                #endif
                return 0;
            }
            ENDHLSL
        }
        Pass
        {
            Name "DepthNormals"
            Tags { "LightMode"="DepthNormalsOnly" }
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex HairVertex
            #pragma fragment HairNormalsFragment
            #pragma multi_compile_instancing
            #pragma multi_compile _ LOD_FADE_CROSSFADE
            #pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
            half4 HairNormalsFragment(HairVaryings input, FRONT_FACE_TYPE frontFace : FRONT_FACE_SEMANTIC) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                HairClip(input.uv, input.positionCS.xy, _Cutoff);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy, unity_LODFade.x);
                #endif
                // Surface normals serve AO; the strand axis serves the fiber BSDF.
                float3 n = normalize(input.normalWS) * IS_FRONT_VFACE(frontFace, 1.0, -1.0);
                #if defined(_GBUFFER_NORMALS_OCT)
                    float2 oct = saturate(PackNormalOctQuadEncode(n) * 0.5 + 0.5);
                    return half4(PackFloat2To888(oct), 0);
                #else
                    return half4(n, 0);
                #endif
            }
            ENDHLSL
        }
        Pass
        {
            Name "Meta"
            Tags { "LightMode"="Meta" }
            Cull Off
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex HairMetaVertex
            #pragma fragment HairMetaFragment
            #pragma shader_feature EDITOR_VISUALIZATION
            #pragma shader_feature_local_fragment _CHANGECOLOR_ON
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/UniversalMetaPass.hlsl"
            Varyings HairMetaVertex(Attributes input)
            {
                Varyings output = UniversalVertexMeta(input);
                output.uv = input.uv0;
                return output;
            }
            half4 HairMetaFragment(Varyings input) : SV_Target
            {
                // Bake the real opacity silhouette; no screen-dependent Bayer pattern.
                float coverage = SAMPLE_TEXTURE2D(_OpacityMap, sampler_OpacityMap, TRANSFORM_TEX(input.uv, _OpacityMap)).r * _AlphaLevel;
                clip(coverage - max(_Cutoff, 1e-5));
                float3 color;
                float scatter;
                HairColor(input.uv, color, scatter);
                MetaInput meta = (MetaInput)0;
                meta.Albedo = color;
                meta.Emission = 0;
                return UniversalFragmentMeta(input, meta);
            }
            ENDHLSL
        }
    }
    Fallback "Hidden/Universal Render Pipeline/FallbackError"
}
