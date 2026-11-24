// Standalone eye shading for Unity 2021.3 / URP 12. No ASE dependency.
Shader "URP/Standard_Eye"
{
    Properties
    {
        [Toggle(_EYE_IRIS)] _EnableIris("Enable Iris and Refraction", Float) = 1
        _ScalebyCenter("Eyeball UV Scale", Float) = 1
        _IrisRadius("Iris Radius", Range(0,0.5)) = 0.155
        _PupilScale("Pupil Scale", Range(0,1)) = 1
        _PupilCenterRadius("Pupil Center Transition", Range(0.005,0.15)) = 0.025
        _LimbusScale("Limbus Scale", Float) = 2
        _LimbusPow("Limbus Power", Float) = 5
        _IOR("Cornea IOR", Range(1.0003,2.5)) = 1.45
        _IrisDepthScale("Iris Depth Scale", Float) = 1
        [NoScaleOffset] _MidPlaneHeightMap("Midplane Height (R)", 2D) = "white" {}
        [Normal] _EyeDirection("Eye Direction", 2D) = "bump" {}
        [Toggle(_SCLERA_SSS)] _UseScleraSSS("Enable Sclera Scattering", Float) = 1
        [NoScaleOffset] _SSSLUT("Sclera Scattering LUT", 2D) = "white" {}
        _ScleraSSSRow("Sclera LUT Row", Range(0,1)) = 0.9
        _ShadowLift("Diffuse Shadow Lift", Range(0,1)) = 0.2
        _ShadowTint("Diffuse Shadow Tint", Color) = (0.11,0.025,0.012,1)
        _ScreenSpaceAO("Screen Space AO Strength", Range(0,1)) = 1
        _ReflectionShadowStrength("Main Shadow on Reflections", Range(0,1)) = 1
        _EnvRotation("Environment Rotation", Range(0,360)) = 0
        [NoScaleOffset] _ScleraMap("Sclera Color", 2D) = "white" {}
        _ScleraBrightness("Sclera Brightness", Float) = 1
        [Toggle(_SCLERA_NORMAL_ON)] _UseScleraNormal("Enable Sclera Normal", Float) = 1
        [Normal][NoScaleOffset] _SceleraNormalMap("Sclera Normal", 2D) = "bump" {}
        _SceleraNormalUVScale("Sclera Normal UV Scale", Float) = 1
        _SceleraNormalStrength("Sclera Normal Strength", Range(0,2)) = 1
        _ScleraRoughness("Sclera Roughness", Range(0,1)) = 0.25
        _ScleraSpecular("Sclera Specular", Range(0,1)) = 0.25
        _CorneaSpecular("Cornea Specular", Range(0,1)) = 0.5
        _CorneaRoughness("Cornea Roughness", Range(0,1)) = 0.02
        _MinRoughness("Minimum Roughness", Range(0.01,0.1)) = 0.02
        _SpecularAA("Specular Anti Aliasing", Range(0,1)) = 0.5
        [NoScaleOffset] _IrisColorMap("Iris Color", 2D) = "white" {}
        _IrisBrightness("Iris Brightness", Float) = 1
        [Normal][NoScaleOffset] _IrisNormalMap("Iris Normal", 2D) = "bump" {}
        _IrisNormalUVScale("Iris Normal UV Scale", Float) = 1
        _IrisNormalStrength("Iris Normal Strength", Range(0,2)) = 1
        _IrisConcavityScale("Iris Concavity Scale", Range(0,4)) = 0
        _IrisConcavityPow("Iris Concavity Power", Range(0.1,0.5)) = 0.25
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
            // URP 12 cookie gradients are invalid inside divergent DX11 clustered loops.
            #define SampleAdditionalLightsCookieAtlasTexture EyeUnusedImplicitCookieSample
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LightCookie/LightCookieInput.hlsl"
            #undef SampleAdditionalLightsCookieAtlasTexture
            real4 SampleAdditionalLightsCookieAtlasTexture(float2 uv)
            {
                return SAMPLE_TEXTURE2D_LOD(_AdditionalLightsCookieAtlasTexture, sampler_AdditionalLightsCookieAtlasTexture, uv, 0);
            }
        #endif
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
        CBUFFER_START(UnityPerMaterial)
            float4 _EyeDirection_ST, _ShadowTint;
            float _ScalebyCenter, _IrisRadius, _PupilScale, _PupilCenterRadius;
            float _LimbusScale, _LimbusPow, _IOR, _IrisDepthScale;
            float _EnvRotation, _ScleraBrightness, _SceleraNormalUVScale, _SceleraNormalStrength;
            float _ScleraRoughness, _ScleraSpecular, _CorneaSpecular, _CorneaRoughness;
            float _IrisBrightness, _IrisNormalUVScale, _IrisNormalStrength, _IrisConcavityScale;
            float _IrisConcavityPow, _ScleraSSSRow, _ShadowLift, _ScreenSpaceAO;
            float _ReflectionShadowStrength, _MinRoughness, _SpecularAA, _EnableIris;
            float _UseScleraSSS, _UseScleraNormal, _QueueOffset;
        CBUFFER_END
        TEXTURE2D(_ScleraMap); SAMPLER(sampler_ScleraMap);
        TEXTURE2D(_SceleraNormalMap); SAMPLER(sampler_SceleraNormalMap);
        TEXTURE2D(_IrisColorMap); SAMPLER(sampler_IrisColorMap);
        TEXTURE2D(_IrisNormalMap); SAMPLER(sampler_IrisNormalMap);
        TEXTURE2D(_MidPlaneHeightMap); SAMPLER(sampler_MidPlaneHeightMap);
        TEXTURE2D(_EyeDirection); SAMPLER(sampler_EyeDirection);
        TEXTURE2D(_SSSLUT); SAMPLER(sampler_LinearClamp);
        struct EyeAttributes
        {
            float4 positionOS : POSITION;
            float3 normalOS : NORMAL;
            float4 tangentOS : TANGENT;
            float2 uv : TEXCOORD0;
            float2 lightmapUV : TEXCOORD1;
            float2 dynamicLightmapUV : TEXCOORD2;
            UNITY_VERTEX_INPUT_INSTANCE_ID
        };
        struct EyeVaryings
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
        float3 EyeNormalize(float3 value, float3 fallback)
        {
            float lengthSquared = dot(value, value);
            return lengthSquared > 1e-10 ? value * rsqrt(max(lengthSquared, 1e-10)) : fallback;
        }
        float3 EyePerpendicular(float3 n)
        {
            return EyeNormalize(cross(n, abs(n.y) < 0.99 ? float3(0,1,0) : float3(1,0,0)), float3(1,0,0));
        }
        float2 EyeScaleUV(float2 uv, float scale)
        {
            return (uv - 0.5) / max(abs(scale), 1e-4) + 0.5;
        }
        float2 EyePupilUV(float2 uv, float scale)
        {
            float2 delta = uv - 0.5;
            float radius = length(delta);
            if (radius < 1e-6) return float2(0.5,0.5);
            scale = max(scale, 0.0);
            float sourceRadius;
            if (scale <= 1.0)
            {
                // Match the legacy mapping outside the pupil center; smoothly
                // restore the missing central disk without normalizing a zero vector.
                float centerBlend = smoothstep(0.0, max(_PupilCenterRadius, 1e-4), radius);
                sourceRadius = min(radius, 0.5) * scale + 0.5 * (1.0 - scale) * centerBlend;
            }
            else
                sourceRadius = 0.5 * pow(saturate(radius * 2.0), min(scale, 8.0));
            return 0.5 + delta * (sourceRadius / radius);
        }
        float EyeIrisMask(float2 eyeUV)
        {
            #if defined(_EYE_IRIS)
                if (_IrisRadius <= 1e-4) return 0.0;
                return smoothstep(0.0, 1.0, (_IrisRadius - length(eyeUV - 0.5)) / 0.045);
            #else
                return 0.0;
            #endif
        }
        float3 EyeRefraction(float3 n, float3 view, float ior)
        {
            n = EyeNormalize(n, float3(0,0,1));
            view = EyeNormalize(view, n);
            float eta = 1.00029 / max(ior, 1.00029);
            float facing = clamp(dot(n, view), -1.0, 1.0);
            float root = sqrt(max(1.0 - eta * eta * (1.0 - facing * facing), 1e-6));
            return EyeNormalize(eta * view + (root - eta * facing) * n, n);
        }
        void EyeRefractUV(float2 uv, float3 n, float3 view, float3 direction, float3 tangent, float depth, out float2 irisUV, out float concavity)
        {
            irisUV = float2(0.5,0.5);
            concavity = 0;
            if (_IrisRadius <= 1e-4) return;
            direction = EyeNormalize(direction, n);
            float cosAlpha = clamp(dot(view, direction), -1.0, 1.0);
            float distanceScale = max(depth, 0.0) / lerp(0.325, 1.0, cosAlpha * cosAlpha);
            float3 ray = EyeRefraction(n, view, _IOR) * distanceScale;
            float3 t = EyeNormalize(tangent - dot(tangent, direction) * direction, EyePerpendicular(direction));
            float3 b = EyeNormalize(cross(direction, t), EyePerpendicular(direction));
            float2 refracted = uv + _IrisRadius * float2(-dot(ray, t), dot(ray, b));
            irisUV = (refracted - 0.5) / max(_IrisRadius, 1e-4) * 0.5 + 0.5;
            concavity = length(refracted - 0.5) * _IrisRadius;
        }
        float3x3 EyeTBN(EyeVaryings input)
        {
            float3 n = EyeNormalize(input.normalWS, float3(0,0,1));
            float3 t = EyeNormalize(input.tangentWS.xyz, EyePerpendicular(n));
            return float3x3(t, cross(n, t) * input.tangentWS.w, n);
        }
        float3 EyeSurfaceNormalTS(float2 uv, float mask)
        {
            float3 n = float3(0,0,1);
            #if defined(_SCLERA_NORMAL_ON)
                n = UnpackNormalScale(SAMPLE_TEXTURE2D(_SceleraNormalMap, sampler_SceleraNormalMap, EyeScaleUV(uv, _SceleraNormalUVScale)), _SceleraNormalStrength);
                n.z = lerp(1.0, n.z, saturate(_SceleraNormalStrength));
            #endif
            return lerp(n, float3(0,0,1), mask);
        }
        struct EyeSurface
        {
            float3 albedo, f0, normal, view, irisNormal, causticNormal;
            float irisMask, roughness;
        };
        float3 EyeIrisColor(float2 uv)
        {
            float ring = saturate(length((uv - 0.5) * max(_LimbusScale, 0.0)));
            float limbus = saturate(1.0 - pow(ring, max(_LimbusPow, 1e-3)));
            return SAMPLE_TEXTURE2D(_IrisColorMap, sampler_IrisColorMap, uv).rgb * _IrisBrightness * limbus;
        }
        EyeSurface EyePrepare(EyeVaryings input)
        {
            EyeSurface s = (EyeSurface)0;
            float2 eyeUV = EyeScaleUV(input.uv, _ScalebyCenter);
            s.irisMask = EyeIrisMask(eyeUV);
            float3x3 tbn = EyeTBN(input);
            float3 geometricNormal = tbn[2];
            float3 normalTS = EyeSurfaceNormalTS(input.uv, s.irisMask);
            s.normal = EyeNormalize(mul(normalTS, tbn), geometricNormal);
            s.view = GetWorldSpaceNormalizeViewDir(input.positionWS);
            s.albedo = SAMPLE_TEXTURE2D(_ScleraMap, sampler_ScleraMap, eyeUV).rgb * _ScleraBrightness;
            s.irisNormal = s.normal;
            s.causticNormal = s.normal;
            #if defined(_EYE_IRIS)
                // This uniform branch also handles artists setting radius to zero
                // before updating material keywords. No radius division is evaluated.
                if (_IrisRadius > 1e-4)
                {
                    float3 directionTS = UnpackNormalScale(SAMPLE_TEXTURE2D(_EyeDirection, sampler_EyeDirection, TRANSFORM_TEX(input.uv, _EyeDirection)), 1.0);
                    float3 direction = EyeNormalize(mul(directionTS, tbn), geometricNormal);
                    float2 referenceUV = float2(_ScalebyCenter * _IrisRadius + 0.5, 0.5);
                    float referenceHeight = SAMPLE_TEXTURE2D_LOD(_MidPlaneHeightMap, sampler_MidPlaneHeightMap, referenceUV, 0).r;
                    float height = SAMPLE_TEXTURE2D(_MidPlaneHeightMap, sampler_MidPlaneHeightMap, input.uv).r;
                    float depth = max(height - referenceHeight, 0.0) * max(_IrisDepthScale, 0.0);
                    float2 irisUV;
                    float concavity;
                    EyeRefractUV(eyeUV, geometricNormal, s.view, direction, tbn[0], depth, irisUV, concavity);
                    s.albedo = lerp(s.albedo, EyeIrisColor(EyePupilUV(irisUV, _PupilScale)), s.irisMask);
                    float3 irisTS = UnpackNormalScale(SAMPLE_TEXTURE2D(_IrisNormalMap, sampler_IrisNormalMap, EyePupilUV(irisUV, _IrisNormalUVScale)), _IrisNormalStrength);
                    irisTS.z = lerp(1.0, irisTS.z, saturate(_IrisNormalStrength));
                    s.irisNormal = EyeNormalize(mul(BlendNormal(irisTS, directionTS), tbn), direction);
                    float amount = pow(max(concavity * max(_IrisConcavityScale, 0.0), 0.0), max(_IrisConcavityPow, 0.01)) * s.irisMask;
                    s.causticNormal = EyeNormalize(lerp(direction, -s.normal, saturate(amount)), direction);
                }
            #endif
            s.f0 = (0.08 * lerp(_ScleraSpecular, _CorneaSpecular, s.irisMask)).xxx;
            float roughness = clamp(lerp(_ScleraRoughness, _CorneaRoughness, s.irisMask), max(_MinRoughness, 0.01), 1.0);
            float3 dx = ddx(s.normal), dy = ddy(s.normal);
            float variance = _SpecularAA * min(max(dot(dx, dx), dot(dy, dy)), 0.1);
            float roughness2 = roughness * roughness;
            s.roughness = sqrt(sqrt(saturate(roughness2 * roughness2 + variance)));
            return s;
        }
        float3 EyeFresnel(float3 f0, float cosine)
        {
            float x = 1.0 - saturate(cosine);
            float x2 = x * x;
            float fc = x2 * x2 * x;
            return saturate(50.0 * f0.g) * fc + (1.0 - fc) * f0;
        }
        float3 EyeGGX(float roughness, float3 f0, float noH, float noV, float noL, float voH)
        {
            float a = max(roughness * roughness, 1e-4);
            float a2 = a * a;
            float d = max((1.0 - noH * noH) + noH * noH * a2, 1e-8);
            float distribution = a2 / max(PI * d * d, 1e-16);
            float visibility = 0.5 / max(noL * (noV * (1.0 - a) + a) + noV * (noL * (1.0 - a) + a), 1e-6);
            return distribution * visibility * EyeFresnel(f0, voH);
        }
        float3 EyeDirect(EyeSurface s, Light light, float directAO)
        {
            float3 h = EyeNormalize(s.view + light.direction, s.normal);
            float noH = saturate(dot(s.normal, h));
            float noV = max(saturate(dot(s.normal, s.view)), 1e-5);
            float noL = saturate(dot(s.normal, light.direction));
            float voH = saturate(dot(s.view, h));
            float shadow = saturate(light.shadowAttenuation);
            float3 diffuseShadow = lerp(_ShadowTint.rgb, 1.0.xxx, saturate(shadow + _ShadowLift));
            float3 diffuseNoL;
            #if defined(_SCLERA_SSS)
                diffuseNoL = SAMPLE_TEXTURE2D_LOD(_SSSLUT, sampler_LinearClamp, float2(dot(s.normal, light.direction) * 0.5 + 0.5, _ScleraSSSRow), 0).rgb;
            #else
                diffuseNoL = noL.xxx;
                diffuseShadow = shadow.xxx;
            #endif
            #if defined(_EYE_IRIS)
                float irisNoL = saturate(dot(s.irisNormal, light.direction));
                float power = lerp(12.0, 1.0, irisNoL);
                float caustic = 0.3 + (0.8 + 0.2 * (power + 1.0)) * pow(saturate(dot(s.causticNormal, light.direction)), power);
                diffuseNoL = lerp(diffuseNoL, irisNoL * caustic, s.irisMask);
            #endif
            float corneaFresnel = EyeFresnel(float3(0.04,0.04,0.04), voH).r * s.irisMask;
            float3 diffuse = s.albedo * diffuseNoL * diffuseShadow * (1.0 - corneaFresnel);
            float3 specular = EyeGGX(s.roughness, s.f0, noH, noV, noL, voH) * (PI * shadow * noL);
            // Distance attenuation applies to diffuse scattering AND specular.
            return (diffuse + specular) * light.color * light.distanceAttenuation * directAO;
        }
        float3 EyeMultiBounce(float3 color, float ao)
        {
            float3 a = 2.0404 * color - 0.3324;
            float3 b = -4.7951 * color + 0.6417;
            float3 c = 2.7552 * color + 0.6903;
            return max(ao, ((ao * a + b) * ao + c) * ao);
        }
        half3 EyeEnvironment(float3 reflection, float3 positionWS, float roughness, float3 f0, float noV)
        {
            const half4 c0 = half4(-1,-0.0275,-0.572,0.022);
            const half4 c1 = half4(1,0.0425,1.04,-0.04);
            half4 r = roughness * c0 + c1;
            half a004 = min(r.x * r.x, exp2(-9.28 * noV)) * r.x + r.y;
            half2 ab = half2(-1.04,1.04) * a004 + r.zw;
            ab.y *= saturate(50.0 * f0.g);
            return GlossyEnvironmentReflection(reflection, positionWS, roughness, 1.0) * (f0 * ab.x + ab.y);
        }
        EyeVaryings EyeVertex(EyeAttributes input)
        {
            EyeVaryings output = (EyeVaryings)0;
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
        ENDHLSL
        Pass
        {
            Name "ForwardEye"
            Tags { "LightMode"="UniversalForwardOnly" }
            HLSLPROGRAM
            #pragma target 4.5
            #pragma vertex EyeVertex
            #pragma fragment EyeFragment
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
            #pragma shader_feature_local_fragment _EYE_IRIS
            #pragma shader_feature_local_fragment _SCLERA_SSS
            #pragma shader_feature_local_fragment _SCLERA_NORMAL_ON
            half4 EyeFragment(EyeVaryings input) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy, unity_LODFade.x);
                #endif
                EyeSurface s = EyePrepare(input);
                InputData inputData = (InputData)0;
                inputData.positionWS = input.positionWS;
                inputData.normalWS = s.normal;
                inputData.viewDirectionWS = s.view;
                inputData.normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(input.positionCS);
                #if defined(_MAIN_LIGHT_SHADOWS_SCREEN)
                    inputData.shadowCoord = ComputeScreenPos(TransformWorldToHClip(input.positionWS));
                #else
                    inputData.shadowCoord = TransformWorldToShadowCoord(input.positionWS);
                #endif
                inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUV);
                #if defined(DYNAMICLIGHTMAP_ON)
                    inputData.bakedGI = SAMPLE_GI(input.lightmapUV, input.dynamicLightmapUV, input.vertexSH, s.normal);
                #elif defined(LIGHTMAP_ON)
                    inputData.bakedGI = SAMPLE_GI(input.lightmapUV, input.vertexSH, s.normal);
                #else
                    inputData.bakedGI = SampleSH(s.normal);
                #endif
                half4 shadowMask = CalculateShadowMask(inputData);
                Light mainLight = GetMainLight(inputData.shadowCoord, input.positionWS, shadowMask);
                MixRealtimeAndBakedGI(mainLight, s.normal, inputData.bakedGI);
                float ao = 1, directAO = 1;
                #if defined(_SCREEN_SPACE_OCCLUSION)
                    AmbientOcclusionFactor factors = GetScreenSpaceAmbientOcclusion(inputData.normalizedScreenSpaceUV);
                    ao = lerp(1.0, factors.indirectAmbientOcclusion, _ScreenSpaceAO);
                    directAO = lerp(1.0, factors.directAmbientOcclusion, _ScreenSpaceAO);
                #endif
                uint layers = GetMeshRenderingLightLayer();
                float3 color = 0;
                if (IsMatchingLightLayer(mainLight.layerMask, layers)) color += EyeDirect(s, mainLight, directAO);
                #if defined(_ADDITIONAL_LIGHTS)
                    uint pixelLightCount = GetAdditionalLightsCount();
                    #if USE_CLUSTERED_LIGHTING
                        for (uint lightIndex=0; lightIndex<min(_AdditionalLightsDirectionalCount, MAX_VISIBLE_LIGHTS); ++lightIndex)
                        {
                            Light light = GetAdditionalLight(lightIndex, input.positionWS, shadowMask);
                            if (IsMatchingLightLayer(light.layerMask, layers)) color += EyeDirect(s, light, directAO);
                        }
                    #endif
                    LIGHT_LOOP_BEGIN(pixelLightCount)
                        Light light = GetAdditionalLight(lightIndex, input.positionWS, shadowMask);
                        if (IsMatchingLightLayer(light.layerMask, layers)) color += EyeDirect(s, light, directAO);
                    LIGHT_LOOP_END
                #endif
                #if defined(_ADDITIONAL_LIGHTS_VERTEX)
                    color += input.fogAndVertexLight.yzw * s.albedo * directAO;
                #endif
                float noV = max(abs(dot(s.normal, s.view)), 1e-5);
                float specAO = saturate(pow(max(noV + ao, 1e-5), s.roughness * s.roughness) - 1.0 + ao);
                specAO *= lerp(1.0, max(mainLight.shadowAttenuation, 0.3), _ReflectionShadowStrength);
                float3 reflection = reflect(-s.view, s.normal);
                float sn, cs;
                sincos(radians(_EnvRotation), sn, cs);
                reflection = float3(reflection.x * cs - reflection.z * sn, reflection.y, reflection.x * sn + reflection.z * cs);
                color += s.albedo * inputData.bakedGI * EyeMultiBounce(s.albedo, ao);
                color += EyeEnvironment(reflection, input.positionWS, s.roughness, s.f0, noV) * EyeMultiBounce(s.f0, specAO);
                return half4(MixFog(min(color, HALF_MAX), input.fogAndVertexLight.x), 1);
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
            #pragma vertex EyeShadowVertex
            #pragma fragment EyeShadowFragment
            #pragma multi_compile_instancing
            #pragma multi_compile _ LOD_FADE_CROSSFADE
            #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW
            float3 _LightDirection, _LightPosition;
            struct EyeShadowVaryings { float4 positionCS : SV_POSITION; };
            EyeShadowVaryings EyeShadowVertex(EyeAttributes input)
            {
                UNITY_SETUP_INSTANCE_ID(input);
                EyeShadowVaryings output;
                float3 p = TransformObjectToWorld(input.positionOS.xyz);
                float3 n = TransformObjectToWorldNormal(input.normalOS);
                #if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
                    float3 l = EyeNormalize(_LightPosition - p, float3(0,1,0));
                #else
                    float3 l = _LightDirection;
                #endif
                output.positionCS = TransformWorldToHClip(ApplyShadowBias(p, n, l));
                #if UNITY_REVERSED_Z
                    output.positionCS.z = min(output.positionCS.z, UNITY_NEAR_CLIP_VALUE);
                #else
                    output.positionCS.z = max(output.positionCS.z, UNITY_NEAR_CLIP_VALUE);
                #endif
                return output;
            }
            half4 EyeShadowFragment(EyeShadowVaryings input) : SV_Target
            {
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
            #pragma vertex EyeDepthVertex
            #pragma fragment EyeDepthFragment
            #pragma multi_compile_instancing
            #pragma multi_compile _ LOD_FADE_CROSSFADE
            struct EyeDepthVaryings { float4 positionCS : SV_POSITION; UNITY_VERTEX_OUTPUT_STEREO };
            EyeDepthVaryings EyeDepthVertex(EyeAttributes input)
            {
                EyeDepthVaryings output = (EyeDepthVaryings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);
                output.positionCS = TransformObjectToHClip(input.positionOS.xyz);
                return output;
            }
            half4 EyeDepthFragment(EyeDepthVaryings input) : SV_Target
            {
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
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
            #pragma vertex EyeVertex
            #pragma fragment EyeNormalsFragment
            #pragma multi_compile_instancing
            #pragma multi_compile _ LOD_FADE_CROSSFADE
            #pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
            #pragma shader_feature_local_fragment _EYE_IRIS
            #pragma shader_feature_local_fragment _SCLERA_NORMAL_ON
            half4 EyeNormalsFragment(EyeVaryings input) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy, unity_LODFade.x);
                #endif
                float mask = EyeIrisMask(EyeScaleUV(input.uv, _ScalebyCenter));
                float3 n = EyeNormalize(mul(EyeSurfaceNormalTS(input.uv, mask), EyeTBN(input)), normalize(input.normalWS));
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
            #pragma vertex EyeMetaVertex
            #pragma fragment EyeMetaFragment
            #pragma shader_feature EDITOR_VISUALIZATION
            #pragma shader_feature_local_fragment _EYE_IRIS
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/MetaInput.hlsl"
            struct EyeMetaVaryings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                #if defined(EDITOR_VISUALIZATION)
                    float2 vizUV : TEXCOORD1;
                    float4 lightCoord : TEXCOORD2;
                #endif
            };
            EyeMetaVaryings EyeMetaVertex(EyeAttributes input)
            {
                EyeMetaVaryings output = (EyeMetaVaryings)0;
                output.positionCS = UnityMetaVertexPosition(input.positionOS.xyz, input.lightmapUV, input.dynamicLightmapUV);
                output.uv = input.uv;
                #if defined(EDITOR_VISUALIZATION)
                    UnityEditorVizData(input.positionOS.xyz, input.uv, input.lightmapUV, input.dynamicLightmapUV, output.vizUV, output.lightCoord);
                #endif
                return output;
            }
            half4 EyeMetaFragment(EyeMetaVaryings input) : SV_Target
            {
                float2 eyeUV = EyeScaleUV(input.uv, _ScalebyCenter);
                float3 albedo = SAMPLE_TEXTURE2D(_ScleraMap, sampler_ScleraMap, eyeUV).rgb * _ScleraBrightness;
                #if defined(_EYE_IRIS)
                    if (_IrisRadius > 1e-4)
                    {
                        float2 irisUV = (eyeUV - 0.5) / max(_IrisRadius, 1e-4) * 0.5 + 0.5;
                        albedo = lerp(albedo, EyeIrisColor(EyePupilUV(irisUV, _PupilScale)), EyeIrisMask(eyeUV));
                    }
                #endif
                MetaInput meta = (MetaInput)0;
                meta.Albedo = albedo;
                meta.Emission = 0;
                #if defined(EDITOR_VISUALIZATION)
                    meta.VizUV = input.vizUV;
                    meta.LightCoord = input.lightCoord;
                #endif
                return UnityMetaFragment(meta);
            }
            ENDHLSL
        }
    }
    Fallback "Hidden/Universal Render Pipeline/FallbackError"
}
