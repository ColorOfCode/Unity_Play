// Targets Unity 2021.3 / Universal RP 12.1.x.
// Standard_Lit base rendering, TriForge wind, character bending/recovery and day/night GI.
Shader "URP/Standard_Lit_grass"
{
    Properties
    {
        [Header(Surface)]
        [Enum(UnityEngine.Rendering.CullMode)] _Cull("Cull Mode", Float) = 0
        [Toggle(_ALPHATEST_ON)] _AlphaClip("Alpha Clipping", Float) = 1
        _Cutoff("Cutoff", Range(0,1)) = 0.5
        [ToggleOff(_RECEIVE_SHADOWS_OFF)] _ReceiveShadows("Receive Shadows", Float) = 1

        [Header(Material)]
        [MainTexture] _BaseMap("Base Map", 2D) = "white" {}
        [MainColor] _BaseColor("Base Color", Color) = (1,1,1,1)
        _BaseColorIntensity("Base Color Intensity (RGB only)", Float) = 1
        [NoScaleOffset] _MetallicGlossMap("ORM Mask (R AO, G Roughness, B Metal)", 2D) = "white" {}
        _Metallic("Metallic", Range(0,1)) = 0
        _Roughness("Roughness Scale", Range(0,2)) = 1
        [Normal][NoScaleOffset] _BumpMap("Normal Map", 2D) = "bump" {}
        _BumpScale("Normal Scale", Range(0,2)) = 1
        _Occlusion("Occlusion Strength", Range(0,1)) = 1

        [Header(Indirect Lighting)]
        _SHScale("Indirect Diffuse Scale (Lightmap and Probes)", Float) = 1
        _IBLScale("Indirect Specular Scale", Float) = 1
        _EnvRotation("Environment Rotation (Unboxed Probes Only)", Range(0,360)) = 0
        [ToggleOff(_SPECULARHIGHLIGHTS_OFF)] _SpecularHighlights("Specular Highlights", Float) = 1
        [ToggleOff(_ENVIRONMENTREFLECTIONS_OFF)] _EnvironmentReflections("Environment Reflections", Float) = 1

        [Header(Grass Wind)]
        _WindMultiplier("Wind Multiplier", Range(0,4)) = 1
        _WindDirectionRandomness("Wind Direction Randomness", Range(0,1)) = 0.15
        _DetailBendingIntensity("Detail Bending Intensity", Range(0,1)) = 0
        _DetailBendingScale("Detail Bending Scale", Float) = 5

        [Header(Character Interaction)]
        _OBCGrassMeshBase("Mesh Base", Float) = 0
        _OBCGrassMeshHeight("Mesh Height", Float) = 1
    }

    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" "Queue"="Geometry" "UniversalMaterialType"="Lit" "IgnoreProjector"="True" "DisableBatching"="True" }
        LOD 300

        HLSLINCLUDE
        // Normal mapping is always available, including after changing shaders.
        #define _NORMALMAP 1
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/SurfaceInput.hlsl"
        #if defined(_CLUSTERED_RENDERING)
            // URP 12's cookie atlas uses implicit derivatives. Those cannot be used
            // inside a per-pixel clustered while-loop on D3D11. Isolate that sampler
            // and use explicit LOD 0 for the atlas; other texture samplers are unchanged.
            #define SampleAdditionalLightsCookieAtlasTexture StandardUnusedImplicitCookieAtlas
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LightCookie/LightCookieInput.hlsl"
            #undef SampleAdditionalLightsCookieAtlasTexture
            real4 SampleAdditionalLightsCookieAtlasTexture(float2 uv)
            {
                return SAMPLE_TEXTURE2D_LOD(_AdditionalLightsCookieAtlasTexture,
                    sampler_AdditionalLightsCookieAtlasTexture, uv, 0);
            }
        #endif
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
        #include "Assets/Art/ObscuredByClouds/Lighting/OBCIndirectControl.hlsl"

        // Identical layout in every pass: compatible with the SRP Batcher.
        CBUFFER_START(UnityPerMaterial)
            float4 _BaseMap_ST;
            half4 _BaseColor;
            float _BaseColorIntensity;
            float _SHScale;
            float _IBLScale;
            float _EnvRotation;
            half _Metallic;
            half _Roughness;
            half _BumpScale;
            half _Occlusion;
            half _Cutoff;
            half _Cull;
            half _AlphaClip;
            half _ReceiveShadows;
            half _SpecularHighlights;
            half _EnvironmentReflections;
            float _WindMultiplier;
            float _WindDirectionRandomness;
            float _DetailBendingIntensity;
            float _DetailBendingScale;
            float _OBCGrassMeshBase;
            float _OBCGrassMeshHeight;
        CBUFFER_END
        TEXTURE2D(_MetallicGlossMap);
        SAMPLER(sampler_MetallicGlossMap);


        // Existing TopDownWind component owns these globals; zero strength means no wind.
        float3 TD_WindDirection;
        float TD_WindStrength;

        float3 Grassmod3D289(float3 x) { return x - floor(x / 289.0) * 289.0; }
        float4 Grassmod3D289(float4 x) { return x - floor(x / 289.0) * 289.0; }
        float4 Grasspermute4(float4 x) { return Grassmod3D289((x * 34.0 + 1.0) * x); }
        float4 GrasstaylorInvSqrt(float4 r) { return 1.79284291400159 - r * 0.85373472095314; }
        
        float Grasssnoise3D(float3 v)
        {
            const float2 C = float2(1.0 / 6.0, 1.0 / 3.0);
            float3 i = floor(v + dot(v, C.yyy));
            float3 x0 = v - i + dot(i, C.xxx);
            float3 g = step(x0.yzx, x0.xyz);
            float3 l = 1.0 - g;
            float3 i1 = min(g.xyz, l.zxy);
            float3 i2 = max(g.xyz, l.zxy);
            float3 x1 = x0 - i1 + C.xxx;
            float3 x2 = x0 - i2 + C.yyy;
            float3 x3 = x0 - 0.5;
            i = Grassmod3D289(i);
            float4 p = Grasspermute4(Grasspermute4(Grasspermute4(
                i.z + float4(0.0, i1.z, i2.z, 1.0)) +
                i.y + float4(0.0, i1.y, i2.y, 1.0)) +
                i.x + float4(0.0, i1.x, i2.x, 1.0));
            float4 j = p - 49.0 * floor(p / 49.0); // mod(p,7*7)
            float4 x_ = floor(j / 7.0);
            float4 y_ = floor(j - 7.0 * x_); // mod(j,N)
            float4 x = (x_ * 2.0 + 0.5) / 7.0 - 1.0;
            float4 y = (y_ * 2.0 + 0.5) / 7.0 - 1.0;
            float4 h = 1.0 - abs(x) - abs(y);
            float4 b0 = float4(x.xy, y.xy);
            float4 b1 = float4(x.zw, y.zw);
            float4 s0 = floor(b0) * 2.0 + 1.0;
            float4 s1 = floor(b1) * 2.0 + 1.0;
            float4 sh = -step(h, 0.0);
            float4 a0 = b0.xzyw + s0.xzyw * sh.xxyy;
            float4 a1 = b1.xzyw + s1.xzyw * sh.zzww;
            float3 g0 = float3(a0.xy, h.x);
            float3 g1 = float3(a0.zw, h.y);
            float3 g2 = float3(a1.xy, h.z);
            float3 g3 = float3(a1.zw, h.w);
            float4 norm = GrasstaylorInvSqrt(float4(dot(g0, g0), dot(g1, g1), dot(g2, g2), dot(g3, g3)));
            g0 *= norm.x;
            g1 *= norm.y;
            g2 *= norm.z;
            g3 *= norm.w;
            float4 m = max(0.6 - float4(dot(x0, x0), dot(x1, x1), dot(x2, x2), dot(x3, x3)), 0.0);
            m = m * m;
            m = m * m;
            float4 px = float4(dot(x0, g0), dot(x1, g1), dot(x2, g2), dot(x3, g3));
            return 42.0 * dot(m, px);
        }
        
        // ---------------- Rotate around axis (TreeTopDown wind) ----------------
        float3 GrassRotateAroundAxis(float3 center, float3 original, float3 u, float angle)
        {
            original -= center;
            float C = cos(angle);
            float S = sin(angle);
            float t = 1 - C;
            float m00 = t * u.x * u.x + C;
            float m01 = t * u.x * u.y - S * u.z;
            float m02 = t * u.x * u.z + S * u.y;
            float m10 = t * u.x * u.y + S * u.z;
            float m11 = t * u.y * u.y + C;
            float m12 = t * u.y * u.z - S * u.x;
            float m20 = t * u.x * u.z - S * u.y;
            float m21 = t * u.y * u.z + S * u.x;
            float m22 = t * u.z * u.z + C;
            float3x3 finalMatrix = float3x3(m00, m01, m02, m10, m11, m12, m20, m21, m22);
            return mul(finalMatrix, original) + center;
        }
        
        
        float3 ApplyGrassWind(float3 positionOS, float uv2y)
        {
            // UV2.y is the authored grass wind bend mask.
            if (TD_WindStrength * _WindMultiplier == 0.0 || uv2y == 0.0)
                return positionOS;
            float3 dirWS = TD_WindDirection;
            if (dirWS.x == 0.0 && dirWS.z == 0.0)
                dirWS = float3(1.0, 0.0, 0.0);
            float3 axis = lerp(normalize(TransformWorldToObjectDir(dirWS)), dirWS, _WindDirectionRandomness);
            float3 pivotWS = TransformObjectToWorld(float3(0.0, 0.0, 0.0));
            float2 pannerMain = _Time.y * float2(0.12, 0.0) + pivotWS.xz / 50.0;
            float mainBend = Grasssnoise3D(float3(pannerMain, 0.0) * 3.0) * 0.5 + 0.1;
            float detailBend = 0.0;
            // Skip detail noise when its intensity is zero.
            [branch] if (_DetailBendingIntensity != 0.0)
            {
                float3 positionWS = TransformObjectToWorld(positionOS);
                float2 pannerDetail = _Time.y * 0.6 * float2(-0.1, 0.1)
                    + positionWS.xz / max(abs(_DetailBendingScale), 0.001);
                detailBend = _DetailBendingIntensity * (Grasssnoise3D(float3(pannerDetail, 0.0) * 10.0) * 0.5 + 0.5);
            }
            float3 rotated = GrassRotateAroundAxis(float3(0.0, 0.0, 0.0), positionOS, axis,
                radians((mainBend + detailBend) * 30.0));
            return positionOS + uv2y * (rotated - positionOS) * (TD_WindStrength * _WindMultiplier);
        }


        // Same global character/trail inputs as TerrainGrassInteraction.
        int _OBCGrassPointCount;
        float4 _OBCGrassPoints[9];
        float4 _OBCGrassDirections[9];
        float4 _OBCGrassBend;
        
        float3 ApplyGrassInteraction(float3 displacedOS, float3 originalOS, float3 pivotWS)
        {
            float baseY = _OBCGrassMeshBase;
            float mask = saturate((originalOS.y - baseY) / max(_OBCGrassMeshHeight, 0.001));
            if (_OBCGrassPointCount <= 0 || mask <= 0.0001) return displacedOS;
            float3 rootWS = TransformObjectToWorld(float3(0, baseY, 0));
            float influence = 0;
            float2 pushDirection = float2(0, 1);
            [loop] for (int i = 0; i < min(_OBCGrassPointCount, 9); ++i)
            {
                float4 impactPoint = _OBCGrassPoints[i];
                float2 away = rootWS.xz - impactPoint.xz;
                float distanceToCharacter = length(away);
                float falloff = saturate(1 - distanceToCharacter / max(impactPoint.w, 0.1));
                falloff = falloff * falloff * (3 - 2 * falloff);
                float vertical = 1 - smoothstep(_OBCGrassBend.y * 0.5, _OBCGrassBend.y, abs(rootWS.y - impactPoint.y));
                float weight = falloff * vertical * _OBCGrassDirections[i].z;
                if (weight <= influence) continue;
                float2 motion = _OBCGrassDirections[i].xy;
                float2 radial = distanceToCharacter > 0.03 ? away / distanceToCharacter : motion;
                float2 direction = radial + motion * 0.25;
                pushDirection = direction / max(length(direction), 0.001);
                influence = weight;
            }
            float angle = min(1.3962634, _OBCGrassBend.x) * influence * sqrt(mask);
            float scaleY = length(float3(unity_ObjectToWorld._m01, unity_ObjectToWorld._m11, unity_ObjectToWorld._m21));
            float heightWS = max(0, originalOS.y - baseY) * scaleY;
            float3 positionWS = TransformObjectToWorld(displacedOS);
            positionWS.xz += pushDirection * (sin(angle) * heightWS);
            positionWS.y -= (1 - cos(angle)) * heightWS;
            return TransformWorldToObject(positionWS);
        }
        
        float3 ApplyGrassDeformation(float3 positionOS, float bendMask)
        {
            float3 displacedOS = ApplyGrassWind(positionOS, bendMask);
            return ApplyGrassInteraction(displacedOS, positionOS, TransformObjectToWorld(float3(0,0,0)));
        }

        // Stock depth/shadow inputs do not have UV2; adapt this mesh input to each pass.
        struct GrassAttributes
        {
            float4 positionOS : POSITION;
            float3 normalOS : NORMAL;
            float4 tangentOS : TANGENT;
            float2 texcoord : TEXCOORD0;
            float2 bendUV : TEXCOORD1;
            UNITY_VERTEX_INPUT_INSTANCE_ID
        };

        // This same initializer is consumed by the forward and official Lit Meta passes.
        void InitializeStandardLitSurfaceData(float2 uv, out SurfaceData surface)
        {
            surface = (SurfaceData)0;
            half4 baseSample = SampleAlbedoAlpha(uv, TEXTURE2D_ARGS(_BaseMap, sampler_BaseMap));
            surface.alpha = Alpha(baseSample.a, _BaseColor, _Cutoff);
            surface.albedo = max(baseSample.rgb * _BaseColor.rgb * max(_BaseColorIntensity, 0.0), 0.0);
            half4 mask = SAMPLE_TEXTURE2D(_MetallicGlossMap, sampler_MetallicGlossMap, uv);
            // ORM: R = AO, G = perceptual roughness, B = metallic.
            surface.metallic = saturate(mask.b * _Metallic);
            surface.smoothness = 1.0h - saturate(mask.g * _Roughness);
            surface.occlusion = lerp(1.0h, saturate(mask.r), saturate(_Occlusion));
            surface.normalTS = SampleNormal(uv, TEXTURE2D_ARGS(_BumpMap, sampler_BumpMap), _BumpScale);
        }
        ENDHLSL

        Pass
        {
            Name "ForwardLit"
            // Both shaders deliberately retain their own lighting in Deferred renderers.
            Tags { "LightMode"="UniversalForwardOnly" }
            Blend One Zero
            ZWrite On
            Cull [_Cull]

            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex StandardVertex
            #pragma fragment StandardFragment
            #pragma shader_feature_local_fragment _ALPHATEST_ON
            #pragma shader_feature_local _RECEIVE_SHADOWS_OFF
            #pragma shader_feature_local_fragment _SPECULARHIGHLIGHTS_OFF
            #pragma shader_feature_local_fragment _ENVIRONMENTREFLECTIONS_OFF
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
            #pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
            #pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
            #pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING
            #pragma multi_compile_fragment _ _REFLECTION_PROBE_BOX_PROJECTION
            #pragma multi_compile_fragment _ _SHADOWS_SOFT
            #pragma multi_compile_fragment _ _SCREEN_SPACE_OCCLUSION
            #pragma multi_compile _ _LIGHT_LAYERS
            #pragma multi_compile_fragment _ _LIGHT_COOKIES
            #pragma multi_compile _ _CLUSTERED_RENDERING
            #pragma multi_compile _ LIGHTMAP_SHADOW_MIXING
            #pragma multi_compile _ SHADOWS_SHADOWMASK
            #pragma multi_compile _ DIRLIGHTMAP_COMBINED
            #pragma multi_compile _ LIGHTMAP_ON
            #pragma multi_compile _ DYNAMICLIGHTMAP_ON
            #pragma multi_compile_fog
            #pragma multi_compile_instancing
            #pragma instancing_options renderinglayer

            // Reuse URP 12 vertex transforms, tangent frame, GI UVs and shadowmask input.
            // Its unused stock fragment is renamed; our actual fragment follows below.
            #define _Surface 0.0h
            #define LitPassFragment StandardUnusedStockFragment
            #include "Packages/com.unity.render-pipelines.universal/Shaders/LitForwardPass.hlsl"
            #undef LitPassFragment
            #undef _Surface

            half3 StandardDirect(BRDFData brdf, Light light, half3 normalWS, half3 viewWS)
            {
                // Stock URP 12 Lit direct-light BRDF.
                return LightingPhysicallyBased(brdf, light, normalWS, viewWS);
            }

            half3 StandardGI(BRDFData brdf, InputData data, half occlusion)
            {
                // Initialize the result before branching so every variant has a defined output.
                half3 gi = half3(0.0h, 0.0h, 0.0h);
                float globalStrength = OBCGlobalIndirectStrength();
                [branch] if (globalStrength > 0.0)
                {
                    float diffuseStrength = max(_SHScale, 0.0) * globalStrength;
                    float specularStrength = max(_IBLScale, 0.0) * globalStrength;
                    half3 reflection = reflect(-data.viewDirectionWS, data.normalWS);
                    // A room's box projection is geometric. Do not rotate it out of alignment.
                    #if !defined(_REFLECTION_PROBE_BOX_PROJECTION)
                        float sineAngle, cosineAngle;
                        sincos(radians(_EnvRotation), sineAngle, cosineAngle);
                        reflection.xz = float2(reflection.x * cosineAngle - reflection.z * sineAngle,
                                               reflection.x * sineAngle + reflection.z * cosineAngle);
                    #endif
                    half3 indirectSpecular = GlossyEnvironmentReflection(reflection, data.positionWS,
                        brdf.perceptualRoughness, 1.0h);
                    half NoV = saturate(dot(data.normalWS, data.viewDirectionWS));
                    half fresnel = Pow4(1.0h - NoV);
                    // URP's standard environment BRDF; AO is applied exactly once.
                    gi = EnvironmentBRDF(brdf, data.bakedGI * diffuseStrength,
                        indirectSpecular * specularStrength, fresnel);
                    if (IsOnlyAOLightingFeatureEnabled())
                        gi = half3(1,1,1);
                }
                return gi * occlusion;
            }

            // URP 12 UniversalFragmentPBR flow with isolated direct BRDF and GI art controls.
            half4 StandardPBR(InputData data, SurfaceData surface)
            {
                BRDFData brdf;
                InitializeBRDFData(surface, brdf);
                half4 shadowMask = CalculateShadowMask(data);
                AmbientOcclusionFactor ao = CreateAmbientOcclusionFactor(data, surface);
                uint layers = GetMeshRenderingLightLayer();
                Light mainLight = GetMainLight(data, shadowMask, ao);
                MixRealtimeAndBakedGI(mainLight, data.normalWS, data.bakedGI);
                LightingData lighting = CreateLightingData(data, surface);
                lighting.giColor = StandardGI(brdf, data, ao.indirectAmbientOcclusion);
                if (IsMatchingLightLayer(mainLight.layerMask, layers))
                    lighting.mainLightColor = StandardDirect(brdf, mainLight, data.normalWS, data.viewDirectionWS);

                #if defined(_ADDITIONAL_LIGHTS)
                    uint count = GetAdditionalLightsCount();
                    #if USE_CLUSTERED_LIGHTING
                        for (uint lightIndex = 0; lightIndex < min(_AdditionalLightsDirectionalCount, MAX_VISIBLE_LIGHTS); ++lightIndex)
                        {
                            Light light = GetAdditionalLight(lightIndex, data, shadowMask, ao);
                            if (IsMatchingLightLayer(light.layerMask, layers))
                                lighting.additionalLightsColor += StandardDirect(brdf, light, data.normalWS, data.viewDirectionWS);
                        }
                    #endif
                    // URP 12's clustered loop macro requires this exact variable name.
                    InputData inputData = data;
                    LIGHT_LOOP_BEGIN(count)
                        Light light = GetAdditionalLight(lightIndex, data, shadowMask, ao);
                        if (IsMatchingLightLayer(light.layerMask, layers))
                            lighting.additionalLightsColor += StandardDirect(brdf, light, data.normalWS, data.viewDirectionWS);
                    LIGHT_LOOP_END
                #endif
                #if defined(_ADDITIONAL_LIGHTS_VERTEX)
                    // Standard URP per-vertex fallback: diffuse only, no additional shadows.
                    lighting.vertexLightingColor = data.vertexLighting * brdf.diffuse;
                #endif
                return CalculateFinalColor(lighting, 1.0h);
            }

            Varyings StandardVertex(Attributes input)
            {
                UNITY_SETUP_INSTANCE_ID(input);
                input.positionOS.xyz = ApplyGrassDeformation(input.positionOS.xyz, input.staticLightmapUV.y);
                Varyings output = LitPassVertex(input);
                #if defined(_ADDITIONAL_LIGHTS_VERTEX)
                    // Add light-layer filtering to the standard per-vertex fallback.
                    UNITY_SETUP_INSTANCE_ID(input);
                    half3 vertexLighting = 0;
                    uint layers = GetMeshRenderingLightLayer();
                    uint count = GetAdditionalLightsCount();
                    LIGHT_LOOP_BEGIN(count)
                        Light light = GetAdditionalLight(lightIndex, output.positionWS);
                        if (IsMatchingLightLayer(light.layerMask, layers))
                            vertexLighting += LightingLambert(light.color * light.distanceAttenuation,
                                light.direction, output.normalWS);
                    LIGHT_LOOP_END
                    output.fogFactorAndVertexLight.yzw = vertexLighting;
                #endif
                return output;
            }

            half4 StandardFragment(Varyings input, FRONT_FACE_TYPE face : FRONT_FACE_SEMANTIC) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                SurfaceData surface;
                InitializeStandardLitSurfaceData(input.uv, surface);
                // Flip the complete shading normal on the back of a two-sided thin surface.
                surface.normalTS *= IS_FRONT_VFACE(face, 1.0h, -1.0h);
                InputData data;
                InitializeInputData(input, surface.normalTS, data);
                SETUP_DEBUG_TEXTURE_DATA(data, input.uv, _BaseMap);
                half4 color = StandardPBR(data, surface);
                color.rgb = MixFog(color.rgb, data.fogCoord);
                // Opaque output; coverage was handled by the shared Alpha() test above.
                color.a = 1.0h;
                return color;
            }
            ENDHLSL
        }

        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode"="ShadowCaster" }
            ZWrite On
            ZTest LEqual
            ColorMask 0
            Cull [_Cull]
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex GrassShadowVertex
            #pragma fragment ShadowPassFragment
            #pragma shader_feature_local_fragment _ALPHATEST_ON
            #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW
            #pragma multi_compile_instancing
            #include "Packages/com.unity.render-pipelines.universal/Shaders/ShadowCasterPass.hlsl"
            Varyings GrassShadowVertex(GrassAttributes input)
            {
                UNITY_SETUP_INSTANCE_ID(input);
                Attributes stock = (Attributes)0;
                UNITY_TRANSFER_INSTANCE_ID(input, stock);
                stock.positionOS = float4(ApplyGrassDeformation(input.positionOS.xyz, input.bendUV.y), input.positionOS.w);
                stock.normalOS = input.normalOS;
                stock.texcoord = input.texcoord;
                return ShadowPassVertex(stock);
            }
            ENDHLSL
        }

        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode"="DepthOnly" }
            ZWrite On
            ColorMask 0
            Cull [_Cull]
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex GrassDepthVertex
            #pragma fragment DepthOnlyFragment
            #pragma shader_feature_local_fragment _ALPHATEST_ON
            #pragma multi_compile_instancing
            #include "Packages/com.unity.render-pipelines.universal/Shaders/DepthOnlyPass.hlsl"
            Varyings GrassDepthVertex(GrassAttributes input)
            {
                UNITY_SETUP_INSTANCE_ID(input);
                Attributes stock = (Attributes)0;
                UNITY_TRANSFER_INSTANCE_ID(input, stock);
                stock.position = float4(ApplyGrassDeformation(input.positionOS.xyz, input.bendUV.y), input.positionOS.w);
                stock.texcoord = input.texcoord;
                return DepthOnlyVertex(stock);
            }
            ENDHLSL
        }

        Pass
        {
            Name "DepthNormals"
            Tags { "LightMode"="DepthNormalsOnly" }
            ZWrite On
            Cull [_Cull]
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex StandardDepthNormalsVertex
            #pragma fragment StandardDepthNormalsFragment
            #pragma shader_feature_local_fragment _ALPHATEST_ON
            #pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
            #pragma multi_compile_instancing
            #include "Packages/com.unity.render-pipelines.universal/Shaders/LitDepthNormalsPass.hlsl"

            Varyings StandardDepthNormalsVertex(GrassAttributes input)
            {
                UNITY_SETUP_INSTANCE_ID(input);
                Attributes stock = (Attributes)0;
                UNITY_TRANSFER_INSTANCE_ID(input, stock);
                stock.positionOS = float4(ApplyGrassDeformation(input.positionOS.xyz, input.bendUV.y), input.positionOS.w);
                stock.normal = input.normalOS;
                stock.tangentOS = input.tangentOS;
                stock.texcoord = input.texcoord;
                Varyings output = DepthNormalsVertex(stock);
                UNITY_TRANSFER_INSTANCE_ID(input, output);
                return output;
            }

            half4 StandardDepthNormalsFragment(Varyings input, FRONT_FACE_TYPE face : FRONT_FACE_SEMANTIC) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                Alpha(SampleAlbedoAlpha(input.uv, TEXTURE2D_ARGS(_BaseMap, sampler_BaseMap)).a, _BaseColor, _Cutoff);
                half3 normalTS = SampleNormal(input.uv, TEXTURE2D_ARGS(_BumpMap, sampler_BumpMap), _BumpScale);
                normalTS *= IS_FRONT_VFACE(face, 1.0h, -1.0h);
                float3 bitangent = input.tangentWS.w * cross(input.normalWS, input.tangentWS.xyz);
                float3 normalWS = NormalizeNormalPerPixel(TransformTangentToWorld(normalTS,
                    half3x3(input.tangentWS.xyz, bitangent, input.normalWS)));
                #if defined(_GBUFFER_NORMALS_OCT)
                    float2 oct = PackNormalOctQuadEncode(normalWS);
                    half3 packed = PackFloat2To888(saturate(oct * 0.5 + 0.5));
                    return half4(packed, 0);
                #else
                    return half4(normalWS, 0);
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
            #pragma fragment UniversalFragmentMetaLit
            #pragma shader_feature EDITOR_VISUALIZATION
            #pragma shader_feature_local_fragment _ALPHATEST_ON
            #include "Packages/com.unity.render-pipelines.universal/Shaders/LitMetaPass.hlsl"
            ENDHLSL
        }
    }
    FallBack "Hidden/Universal Render Pipeline/FallbackError"
    CustomEditor "StandardURPShaderGUI"
}