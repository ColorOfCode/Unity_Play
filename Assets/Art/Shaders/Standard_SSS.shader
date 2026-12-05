// Standalone skin shading for Unity 2021.3 / URP 12. No ASE dependency.
Shader "URP/Standard_SSS"
{
    Properties
    {
        _BaseMap("Base Color", 2D) = "white" {}
        _SpecularMap("Specular Mask (R)", 2D) = "white" {}
        _Specular("Specular", Range(0,1)) = 0.5
        _RoughnessMap("Roughness Mask (R)", 2D) = "white" {}
        _Lobe0Roughness("Lobe 0 Roughness", Range(0,1)) = 0.5
        _Lobe1Roughness("Lobe 1 Roughness", Range(0,1)) = 0.4
        _LobeMix("Lobe 0 Weight", Range(0,1)) = 0.85
        [Normal] _NormalMap("Normal Map", 2D) = "bump" {}
        _Normal("Normal Strength", Range(0,2)) = 1
        [Toggle(_DETAIL_NORMAL_ON)] _UseDetailNormal("Enable Detail Normal", Float) = 0
        [Normal][NoScaleOffset] _DetailNormal("Detail Normal", 2D) = "bump" {}
        _DetailTilling("Detail Tiling", Float) = 15
        _DetailNormalStrength("Detail Strength", Range(0,2)) = 1
        _DetailMask("Detail Mask (R)", 2D) = "black" {}
        [NoScaleOffset] _SSSLUT("Scattering LUT", 2D) = "white" {}
        _SSSRange("Scattering Range", Range(0,1)) = 0.3
        _SSSPower("Curvature Strength", Float) = 5
        _SSSStrength("SSS Strength (0 Off / 1 Original)", Range(0,4)) = 1
        _SSSWidth("SSS Width", Range(0.25,3)) = 1
        _SSSColor("SSS Scatter Tint", Color) = (1,1,1,1)
        [Enum(Off,0,Curvature,1,SaturatedCurvature,2,DirectDiffuse,3,AddedScattering,4)] _SSSDebugMode("SSS Debug View", Float) = 0
        _BlurNormalMip("Scattering Normal Mip", Range(0,8)) = 4
        _SSSShadowLift("Scattering Shadow Lift", Range(0,1)) = 0.2
        _SSSShadowTint("Scattering Shadow Tint", Color) = (0.11,0.025,0.012,1)
        _EnvRotation("Environment Rotation", Range(0,360)) = 0
        _Occlusion("Screen Space AO Strength", Range(0,1)) = 1
        _ReflectionShadowStrength("Main Shadow on Reflections", Range(0,1)) = 1
        [Toggle(_CLEARCOAT_ON)] _UseClearCoat("Enable Oil Layer", Float) = 0
        _ClearCoat("Oil Layer Weight", Range(0,1)) = 0
        _ClearCoatRoughness("Oil Layer Roughness", Range(0,1)) = 0
        _ClearCoatMask("Oil Layer Mask (R)", 2D) = "white" {}
        [Toggle(_DIFFUSE_OFF)] _DIFFUSE_OFF("Disable Direct Diffuse", Float) = 0
        [Toggle(_SPECULAR_OFF)] _SPECULAR_OFF("Disable Direct Specular", Float) = 0
        [Toggle(_SH_OFF)] _SH_OFF("Disable Indirect Diffuse", Float) = 0
        [Toggle(_IBL_OFF)] _IBL_OFF("Disable Environment Specular", Float) = 0
        [Toggle(_SSS_OFF)] _SSS_OFF("Disable Scattering", Float) = 0
        [HideInInspector] _QueueOffset("Queue Offset", Float) = 0
        [HideInInspector][NoScaleOffset] unity_Lightmaps("Lightmaps", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_LightmapsInd("Directional Lightmaps", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_ShadowMasks("Shadow Masks", 2DArray) = "" {}
    }
    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" "Queue"="Geometry" }
        Cull Back
        ZWrite On
        ZTest LEqual

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/CommonMaterial.hlsl"
        #if defined(_CLUSTERED_RENDERING) && defined(_LIGHT_COOKIES)
            // URP 12's implicit cookie-atlas gradients cannot compile inside the
            // divergent clustered loop on DX11. Replace only that sampling helper;
            // leave URP's cookie coordinates, formats and light indices intact.
            #define SampleAdditionalLightsCookieAtlasTexture SkinUnusedImplicitCookieSample
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LightCookie/LightCookieInput.hlsl"
            #undef SampleAdditionalLightsCookieAtlasTexture
            real4 SampleAdditionalLightsCookieAtlasTexture(float2 uv)
            {
                return SAMPLE_TEXTURE2D_LOD(_AdditionalLightsCookieAtlasTexture, sampler_AdditionalLightsCookieAtlasTexture, uv, 0);
            }
        #endif
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

        // Identical material buffer in every pass: SRP Batcher compatible.
        CBUFFER_START(UnityPerMaterial)
            float4 _BaseMap_ST, _SpecularMap_ST, _RoughnessMap_ST;
            float4 _NormalMap_ST, _DetailMask_ST, _ClearCoatMask_ST;
            float4 _SSSShadowTint, _SSSColor;
            float _Specular, _Lobe0Roughness, _Lobe1Roughness, _LobeMix;
            float _Normal, _DetailTilling, _DetailNormalStrength, _BlurNormalMip;
            float _SSSRange, _SSSPower, _SSSShadowLift, _EnvRotation;
            float _SSSStrength, _SSSWidth, _SSSDebugMode;
            float _Occlusion, _ReflectionShadowStrength, _ClearCoat, _ClearCoatRoughness;
            float _UseDetailNormal, _UseClearCoat;
            float _QueueOffset;
        CBUFFER_END
        TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);
        TEXTURE2D(_SpecularMap); SAMPLER(sampler_SpecularMap);
        TEXTURE2D(_RoughnessMap); SAMPLER(sampler_RoughnessMap);
        TEXTURE2D(_NormalMap); SAMPLER(sampler_NormalMap);
        TEXTURE2D(_DetailNormal); SAMPLER(sampler_DetailNormal);
        TEXTURE2D(_DetailMask); SAMPLER(sampler_DetailMask);
        TEXTURE2D(_ClearCoatMask); SAMPLER(sampler_ClearCoatMask);
        TEXTURE2D(_SSSLUT); SAMPLER(sampler_LinearClamp);

        struct SkinAttributes
        {
            float4 positionOS : POSITION;
            float3 normalOS : NORMAL;
            float4 tangentOS : TANGENT;
            float2 uv : TEXCOORD0;
            float2 lightmapUV : TEXCOORD1;
            float2 dynamicLightmapUV : TEXCOORD2;
            UNITY_VERTEX_INPUT_INSTANCE_ID
        };
        struct SkinVaryings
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
        SkinVaryings SkinVertex(SkinAttributes input)
        {
            SkinVaryings output = (SkinVaryings)0;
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
        float3 SkinNormalTS(float2 uv)
        {
            float3 n = UnpackNormalScale(SAMPLE_TEXTURE2D(_NormalMap, sampler_NormalMap, TRANSFORM_TEX(uv, _NormalMap)), _Normal);
            #if defined(_DETAIL_NORMAL_ON)
                float mask = SAMPLE_TEXTURE2D(_DetailMask, sampler_DetailMask, TRANSFORM_TEX(uv, _DetailMask)).r;
                float3 detail = UnpackNormalScale(SAMPLE_TEXTURE2D(_DetailNormal, sampler_DetailNormal, uv * _DetailTilling), _DetailNormalStrength);
                n = lerp(n, BlendNormalRNM(normalize(n), normalize(detail)), mask);
            #endif
            return normalize(n);
        }
        float3 SkinBlurNormalTS(float2 uv)
        {
            float3 n = UnpackNormalScale(SAMPLE_TEXTURE2D_LOD(_NormalMap, sampler_NormalMap, TRANSFORM_TEX(uv, _NormalMap), _BlurNormalMip), _Normal);
            #if defined(_DETAIL_NORMAL_ON)
                float mask = SAMPLE_TEXTURE2D(_DetailMask, sampler_DetailMask, TRANSFORM_TEX(uv, _DetailMask)).r;
                float3 detail = UnpackNormalScale(SAMPLE_TEXTURE2D_LOD(_DetailNormal, sampler_DetailNormal, uv * _DetailTilling, _BlurNormalMip), _DetailNormalStrength);
                n = lerp(n, BlendNormalRNM(normalize(n), normalize(detail)), mask);
            #endif
            return normalize(n);
        }
        float3 SkinToWorld(float3 normalTS, SkinVaryings input)
        {
            float3 n = normalize(input.normalWS);
            float3 t = normalize(input.tangentWS.xyz);
            float3 b = cross(n, t) * input.tangentWS.w;
            return normalize(mul(normalTS, float3x3(t, b, n)));
        }
        float SkinPow4(float x) { float x2 = x * x; return x2 * x2; }
        float3 SkinFresnel(float3 f0, float cosine)
        {
            float x = 1.0 - saturate(cosine);
            float x2 = x * x;
            float fc = x2 * x2 * x;
            return saturate(50.0 * f0.g) * fc + (1.0 - fc) * f0;
        }
        float SkinDistribution(float roughness, float noH)
        {
            float a2 = SkinPow4(roughness);
            // Avoid cancellation at NoH=1 and tiny roughness. Keep GGX in float.
            float d = max((1.0 - noH * noH) + noH * noH * a2, 1e-8);
            return a2 / max(PI * d * d, 1e-16);
        }
        float SkinVisibility(float roughness, float noV, float noL)
        {
            float a = roughness * roughness;
            float v = noL * (noV * (1.0 - a) + a);
            float l = noV * (noL * (1.0 - a) + a);
            return 0.5 / max(v + l, 1e-6);
        }
        float3 SkinMultiBounce(float3 albedo, float ao)
        {
            float3 a = 2.0404 * albedo - 0.3324;
            float3 b = -4.7951 * albedo + 0.6417;
            float3 c = 2.7552 * albedo + 0.6903;
            return max(ao, ((ao * a + b) * ao + c) * ao);
        }
        half3 SkinEnvironment(float3 r, float3 positionWS, float roughness, float3 f0, float noV)
        {
            const half4 c0 = half4(-1, -0.0275, -0.572, 0.022);
            const half4 c1 = half4(1, 0.0425, 1.04, -0.04);
            half4 p = roughness * c0 + c1;
            half a004 = min(p.x * p.x, exp2(-9.28 * noV)) * p.x + p.y;
            half2 ab = half2(-1.04, 1.04) * a004 + p.zw;
            ab.y *= saturate(50.0 * f0.g);
            return GlossyEnvironmentReflection(r, positionWS, roughness, 1.0) * (f0 * ab.x + ab.y);
        }
        struct SkinSurface
        {
            float3 albedo, f0, n, blurN, v;
            float r0, r1, weight, curvature, coat, coatRoughness;
        };
        float3 SkinLight(SkinSurface s, Light light, float directAO)
        {
            float noL = dot(s.n, light.direction);
            float3 h = SafeNormalize(light.direction + s.v);
            float noH = saturate(dot(s.n, h));
            float noV = max(abs(dot(s.n, s.v)), 1e-5);
            float voH = saturate(dot(s.v, h));
            float shadow = saturate(light.shadowAttenuation);
            float3 lambert = saturate(noL).xxx;
            float3 diffuse = 0;
            #if !defined(_DIFFUSE_OFF)
                #if defined(_SSS_OFF)
                    float3 scattering = saturate(noL).xxx;
                    float3 diffuseShadow = shadow.xxx;
                #else
                    // Widen the response independently of the clamped curvature axis.
                    float width = max(_SSSWidth, 0.25);
                    float sharpU = (noL / width) * 0.5 + 0.5;
                    float blurU = (dot(s.blurN, light.direction) / width) * 0.5 + 0.5;
                    // Preserve the original three-tap LUT response and its color grading.
                    // A LUT represents a function, not spatial surface detail. Explicit
                    // mip zero also avoids undefined gradients in clustered light loops.
                    float3 lut0 = SAMPLE_TEXTURE2D_LOD(_SSSLUT, sampler_LinearClamp, float2(blurU, s.curvature), 0).rgb;
                    float3 lut1 = SAMPLE_TEXTURE2D_LOD(_SSSLUT, sampler_LinearClamp, float2(lerp(blurU, sharpU, 0.2), s.curvature), 0).rgb;
                    float3 lut2 = SAMPLE_TEXTURE2D_LOD(_SSSLUT, sampler_LinearClamp, float2(lerp(blurU, sharpU, 0.6), s.curvature), 0).rgb;
                    float3 lutResponse = (lut0 + lut1 + lut2) / 3.0;
                    float3 delta = lutResponse - lambert;
                    float strength = max(_SSSStrength, 0.0);
                    // 0 = ordinary diffuse; 1 + white tint + width 1 = old LUT.
                    // Above 1 amplify added scattering without amplifying energy loss.
                    float3 scattering = max(0.0.xxx, lambert + min(delta, 0.0.xxx) * saturate(strength)
                        + max(delta, 0.0.xxx) * max(_SSSColor.rgb, 0.0.xxx) * strength);
                    float3 sssShadow = lerp(_SSSShadowTint.rgb, 1.0.xxx, saturate(shadow + _SSSShadowLift));
                    float3 diffuseShadow = lerp(shadow.xxx, sssShadow, saturate(strength));
                #endif
                diffuse = s.albedo * scattering * diffuseShadow;
            #endif
            // These views use the same per-light evaluation, including attenuation,
            // light layers and AO, but omit highlights and environment lighting.
            if (_SSSDebugMode > 2.5)
            {
                if (_SSSDebugMode > 3.5)
                {
                    float3 baseline = 0;
                    #if !defined(_DIFFUSE_OFF)
                        baseline = s.albedo * lambert * shadow;
                    #endif
                    diffuse = max(diffuse - baseline, 0.0.xxx);
                }
                return diffuse * light.color * light.distanceAttenuation * directAO;
            }
            float3 specular = 0;
            #if !defined(_SPECULAR_OFF)
                float d = lerp(SkinDistribution(s.r1, noH), SkinDistribution(s.r0, noH), s.weight);
                specular = d * SkinVisibility((s.r0 + s.r1) * 0.5, noV, saturate(noL)) * SkinFresnel(s.f0, voH);
                // Retain the original highlight intensity convention, but use unmodified shadows.
                specular *= saturate(noL) * shadow * PI;
            #endif
            float3 coat = 0;
            #if defined(_CLEARCOAT_ON)
                float coatNoL = saturate(dot(s.blurN, light.direction));
                float coatNoV = max(abs(dot(s.blurN, s.v)), 1e-5);
                float coatNoH = saturate(dot(s.blurN, h));
                float3 fresnel = SkinFresnel(float3(0.04, 0.04, 0.04), voH) * s.coat;
                diffuse *= 1.0 - fresnel;
                specular *= 1.0 - fresnel;
                #if !defined(_SPECULAR_OFF)
                    coat = SkinDistribution(s.coatRoughness, coatNoH) * SkinVisibility(s.coatRoughness, coatNoV, coatNoL) * fresnel;
                    coat *= coatNoL * shadow * PI;
                #endif
            #endif
            // Attenuate EVERY layer, including shadow-scattered diffuse and the oil layer.
            return (diffuse + specular + coat) * light.color * light.distanceAttenuation * directAO;
        }
        ENDHLSL

        Pass
        {
            Name "ForwardSkin"
            Tags { "LightMode"="UniversalForwardOnly" }
            HLSLPROGRAM
            #pragma target 4.5
            #pragma vertex SkinVertex
            #pragma fragment SkinFragment
            #pragma multi_compile_instancing
            #pragma multi_compile_fog
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
            #pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
            #pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
            #pragma multi_compile_fragment _ _SHADOWS_SOFT
            #pragma multi_compile_fragment _ _SCREEN_SPACE_OCCLUSION
            #pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING
            #pragma multi_compile_fragment _ _REFLECTION_PROBE_BOX_PROJECTION
            #pragma multi_compile_fragment _ _LIGHT_LAYERS
            #pragma multi_compile_fragment _ _LIGHT_COOKIES
            #pragma multi_compile _ _CLUSTERED_RENDERING
            #pragma multi_compile _ LIGHTMAP_ON
            #pragma multi_compile _ DYNAMICLIGHTMAP_ON
            #pragma multi_compile _ DIRLIGHTMAP_COMBINED
            #pragma multi_compile _ LIGHTMAP_SHADOW_MIXING
            #pragma multi_compile _ SHADOWS_SHADOWMASK
            #pragma shader_feature_local_fragment _DETAIL_NORMAL_ON
            #pragma shader_feature_local_fragment _CLEARCOAT_ON
            #pragma shader_feature_local_fragment _DIFFUSE_OFF
            #pragma shader_feature_local_fragment _SPECULAR_OFF
            #pragma shader_feature_local_fragment _SH_OFF
            #pragma shader_feature_local_fragment _IBL_OFF
            #pragma shader_feature_local_fragment _SSS_OFF

            half4 SkinFragment(SkinVaryings input) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                SkinSurface s = (SkinSurface)0;
                s.albedo = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, TRANSFORM_TEX(input.uv, _BaseMap)).rgb;
                s.f0 = (SAMPLE_TEXTURE2D(_SpecularMap, sampler_SpecularMap, TRANSFORM_TEX(input.uv, _SpecularMap)).r * _Specular * 0.08).xxx;
                float roughnessMask = SAMPLE_TEXTURE2D(_RoughnessMap, sampler_RoughnessMap, TRANSFORM_TEX(input.uv, _RoughnessMap)).r;
                s.r0 = clamp(roughnessMask * _Lobe0Roughness, 0.01, 1.0);
                s.r1 = clamp(roughnessMask * _Lobe1Roughness, 0.01, 1.0);
                s.weight = saturate(_LobeMix);
                s.n = SkinToWorld(SkinNormalTS(input.uv), input);
                s.blurN = s.n;
                #if (!defined(_SSS_OFF) && !defined(_DIFFUSE_OFF)) || defined(_CLEARCOAT_ON)
                    s.blurN = SkinToWorld(SkinBlurNormalTS(input.uv), input);
                #endif
                s.v = GetWorldSpaceNormalizeViewDir(input.positionWS);
                // Evaluate derivatives before light loops or debug branches.
                float3 geomNormal = normalize(input.normalWS);
                float dn = length(abs(ddx(geomNormal)) + abs(ddy(geomNormal)));
                float dp = length(abs(ddx(input.positionWS)) + abs(ddy(input.positionWS)));
                float rawCurvature = _SSSRange + dn / max(dp, 1e-6) * 0.001 * max(_SSSPower, 0.0);
                s.curvature = saturate(rawCurvature);
                if (_SSSDebugMode > 0.5 && _SSSDebugMode < 2.5)
                {
                    float3 debugColor = s.curvature.xxx;
                    if (_SSSDebugMode > 1.5 && rawCurvature >= 1.0)
                        debugColor = float3(1, 0, 0);
                    return half4(debugColor, 1);
                }
                #if defined(_CLEARCOAT_ON)
                    s.coat = saturate(SAMPLE_TEXTURE2D(_ClearCoatMask, sampler_ClearCoatMask, TRANSFORM_TEX(input.uv, _ClearCoatMask)).r * _ClearCoat);
                    s.coatRoughness = clamp(_ClearCoatRoughness, 0.01, 1.0);
                #endif
                InputData inputData = (InputData)0;
                inputData.positionWS = input.positionWS;
                inputData.normalWS = s.n;
                inputData.viewDirectionWS = s.v;
                inputData.normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(input.positionCS);
                #if defined(_MAIN_LIGHT_SHADOWS_SCREEN)
                    inputData.shadowCoord = ComputeScreenPos(TransformWorldToHClip(input.positionWS));
                #else
                    inputData.shadowCoord = TransformWorldToShadowCoord(input.positionWS);
                #endif
                inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUV);
                #if defined(DYNAMICLIGHTMAP_ON)
                    inputData.bakedGI = SAMPLE_GI(input.lightmapUV, input.dynamicLightmapUV, input.vertexSH, s.n);
                #else
                    inputData.bakedGI = SAMPLE_GI(input.lightmapUV, input.vertexSH, s.n);
                #endif
                half4 shadowMask = CalculateShadowMask(inputData);
                Light mainLight = GetMainLight(inputData.shadowCoord, input.positionWS, shadowMask);
                MixRealtimeAndBakedGI(mainLight, s.n, inputData.bakedGI);
                float ao = 1, directAO = 1;
                #if defined(_SCREEN_SPACE_OCCLUSION)
                    AmbientOcclusionFactor factors = GetScreenSpaceAmbientOcclusion(inputData.normalizedScreenSpaceUV);
                    ao = lerp(1.0, factors.indirectAmbientOcclusion, _Occlusion);
                    directAO = lerp(1.0, factors.directAmbientOcclusion, _Occlusion);
                #endif
                uint meshRenderingLayers = GetMeshRenderingLightLayer();
                float3 color = 0;
                if (IsMatchingLightLayer(mainLight.layerMask, meshRenderingLayers))
                    color += SkinLight(s, mainLight, directAO);
                #if defined(_ADDITIONAL_LIGHTS)
                    uint pixelLightCount = GetAdditionalLightsCount();
                    #if USE_CLUSTERED_LIGHTING
                        for (uint lightIndex = 0; lightIndex < min(_AdditionalLightsDirectionalCount, MAX_VISIBLE_LIGHTS); ++lightIndex)
                        {
                            Light light = GetAdditionalLight(lightIndex, input.positionWS, shadowMask);
                            if (IsMatchingLightLayer(light.layerMask, meshRenderingLayers))
                                color += SkinLight(s, light, directAO);
                        }
                    #endif
                    LIGHT_LOOP_BEGIN(pixelLightCount)
                        Light light = GetAdditionalLight(lightIndex, input.positionWS, shadowMask);
                        if (IsMatchingLightLayer(light.layerMask, meshRenderingLayers))
                            color += SkinLight(s, light, directAO);
                    LIGHT_LOOP_END
                #endif
                if (_SSSDebugMode > 2.5)
                    return half4(color, 1);
                #if defined(_ADDITIONAL_LIGHTS_VERTEX) && !defined(_DIFFUSE_OFF)
                    color += input.fogAndVertexLight.yzw * s.albedo * directAO;
                #endif
                float3 indirectDiffuse = 0, indirectSpecular = 0, indirectCoat = 0;
                #if !defined(_SH_OFF)
                    indirectDiffuse = inputData.bakedGI * s.albedo * SkinMultiBounce(s.albedo, ao);
                #endif
                #if !defined(_IBL_OFF)
                    float noV = max(abs(dot(s.n, s.v)), 1e-5);
                    float averageRoughness = (s.r0 + s.r1) * 0.5;
                    float specAO = saturate(pow(max(noV + ao, 1e-5), averageRoughness * averageRoughness) - 1.0 + ao);
                    // Retain the existing reflection art direction, with an explicit control.
                    specAO *= lerp(1.0, max(mainLight.shadowAttenuation, 0.35), _ReflectionShadowStrength);
                    float3 specMultiAO = SkinMultiBounce(s.f0, specAO);
                    float sn, cs;
                    sincos(radians(_EnvRotation), sn, cs);
                    float3 r = reflect(-s.v, s.n);
                    r = float3(r.x * cs - r.z * sn, r.y, r.x * sn + r.z * cs);
                    indirectSpecular = lerp(SkinEnvironment(r, input.positionWS, s.r1, s.f0, noV), SkinEnvironment(r, input.positionWS, s.r0, s.f0, noV), s.weight) * specMultiAO;
                    #if defined(_CLEARCOAT_ON)
                        float coatNoV = max(abs(dot(s.blurN, s.v)), 1e-5);
                        float3 coatR = reflect(-s.v, s.blurN);
                        // Keep the original oil-layer environment orientation.
                        indirectCoat = SkinEnvironment(coatR, input.positionWS, s.coatRoughness, float3(0.04,0.04,0.04), coatNoV) * s.coat * specMultiAO;
                    #endif
                #endif
                #if defined(_CLEARCOAT_ON)
                    float3 energyLoss = SkinFresnel(float3(0.04,0.04,0.04), abs(dot(s.blurN, s.v))) * s.coat;
                    indirectDiffuse *= 1.0 - energyLoss;
                    indirectSpecular *= 1.0 - energyLoss;
                #endif
                color += indirectDiffuse + indirectSpecular + indirectCoat;
                // Direct output: no second Lit/PBR evaluation disguised as emission.
                return half4(MixFog(color, input.fogAndVertexLight.x), 1);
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
            #pragma vertex SkinShadowVertex
            #pragma fragment SkinShadowFragment
            #pragma multi_compile_instancing
            #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW
            float3 _LightDirection, _LightPosition;
            float4 SkinShadowVertex(SkinAttributes input) : SV_POSITION
            {
                UNITY_SETUP_INSTANCE_ID(input);
                float3 p = TransformObjectToWorld(input.positionOS.xyz);
                float3 n = TransformObjectToWorldNormal(input.normalOS);
                #if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
                    float3 l = SafeNormalize(_LightPosition - p);
                #else
                    float3 l = _LightDirection;
                #endif
                float4 clip = TransformWorldToHClip(ApplyShadowBias(p, n, l));
                #if UNITY_REVERSED_Z
                    clip.z = min(clip.z, UNITY_NEAR_CLIP_VALUE);
                #else
                    clip.z = max(clip.z, UNITY_NEAR_CLIP_VALUE);
                #endif
                return clip;
            }
            half4 SkinShadowFragment() : SV_Target { return 0; }
            ENDHLSL
        }
        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode"="DepthOnly" }
            ColorMask 0
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex SkinDepthVertex
            #pragma fragment SkinDepthFragment
            #pragma multi_compile_instancing
            struct DepthVaryings
            {
                float4 positionCS : SV_POSITION;
                UNITY_VERTEX_OUTPUT_STEREO
            };
            DepthVaryings SkinDepthVertex(SkinAttributes input)
            {
                DepthVaryings output = (DepthVaryings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);
                output.positionCS = TransformObjectToHClip(input.positionOS.xyz);
                return output;
            }
            half4 SkinDepthFragment() : SV_Target { return 0; }
            ENDHLSL
        }
        Pass
        {
            Name "DepthNormals"
            Tags { "LightMode"="DepthNormalsOnly" }
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex SkinVertex
            #pragma fragment SkinDepthNormalsFragment
            #pragma multi_compile_instancing
            #pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
            #pragma shader_feature_local_fragment _DETAIL_NORMAL_ON
            half4 SkinDepthNormalsFragment(SkinVaryings input) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                float3 n = SkinToWorld(SkinNormalTS(input.uv), input);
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
            #pragma vertex UniversalVertexMeta
            #pragma fragment SkinMetaFragment
            #pragma shader_feature EDITOR_VISUALIZATION
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/UniversalMetaPass.hlsl"
            half4 SkinMetaFragment(Varyings input) : SV_Target
            {
                MetaInput meta = (MetaInput)0;
                meta.Albedo = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, input.uv).rgb;
                meta.Emission = 0;
                return UniversalFragmentMeta(input, meta);
            }
            ENDHLSL
        }
    }
    Fallback "Hidden/Universal Render Pipeline/FallbackError"
}
