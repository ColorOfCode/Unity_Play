// Standalone translucent stockings for Unity 2021.3 / URP 12.
Shader "URP/Standard_Stocking_translucent"
{
    Properties
    {
        _DiffuseMap("Fabric Color", 2D) = "white" {}
        _Diffuse("Fabric Tint", Color) = (1,1,1,1)
        _Specular("Specular", Range(0,1)) = 0.5
        _Anisotropy("Anisotropy", Range(-1,1)) = 0
        _NormalAniso("Normal Influence on Strand Direction", Float) = 0
        [Toggle(_STOCKING_ROUGHNESS_MAP)] _UseRoughnessMap("Use Roughness Map", Float) = 0
        _RoungnessMap("Roughness (R)", 2D) = "white" {}
        _Roughness("Roughness", Range(0,1)) = 1
        _MinRoughness("Minimum Roughness", Range(0.01,0.1)) = 0.02
        _SpecularAA("Specular Anti Aliasing", Range(0,1)) = 0
        [Toggle(_STOCKING_NORMAL)] _UseNormalMap("Use Normal Map", Float) = 0
        [Normal] _NormalMap("Normal Map", 2D) = "bump" {}
        _Normal("Normal Strength", Float) = 1
        [Toggle(_STOCKING_HEIGHT)] _UseHeightMap("Use Height Detail", Float) = 0
        _HighMap("Height (R)", 2D) = "white" {}
        _HighOffset("Height Sample Offset", Float) = 1
        _High("Height Strength", Float) = 1
        [Toggle] _SwitchNormalFace("Flip Backface Normal", Float) = 1
        _DensityMap("Fabric Density (R)", 2D) = "white" {}
        _Density("Fabric Density", Range(0,2)) = 1
        _TransColor("Transmission Tint", Color) = (0,0,0,1)
        _RimScale("Rim Density", Range(0,1)) = 0
        _RimPower("Rim Power", Range(0.01,8)) = 1
        _RimBias("Rim Bias", Range(-1,1)) = 0
        [Toggle(_STOCKING_SCENE_COLOR)] _UseSceneColor("Use Opaque Background Transmission", Float) = 1
        _AOintensity("Screen Space AO Strength", Range(0,1)) = 1
        _EnvRotation("Environment Rotation", Range(0,360)) = 360
        [Toggle(_STOCKING_ALPHA_MAP)] _UseAlphaMap("Use Coverage Map", Float) = 0
        _AlphaMap("Coverage (R)", 2D) = "white" {}
        _Alpha("Coverage Strength", Range(0,1)) = 1
        [Toggle(_STOCKING_ALPHA_CLIP)] _AlphaClip("Enable Coverage Clipping", Float) = 1
        _AlphaClipshold("Coverage Cutoff", Range(0,1)) = 0.5
        _Dither("Coverage Dither", Range(0,1)) = 0
        [Enum(UnityEngine.Rendering.CullMode)] _CullMode("Cull Mode", Float) = 2
        [HideInInspector] _QueueOffset("Queue Offset", Float) = 0
        [HideInInspector][NoScaleOffset] unity_Lightmaps("Lightmaps", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_LightmapsInd("Directional Lightmaps", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_ShadowMasks("Shadow Masks", 2DArray) = "" {}
    }
    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="Transparent" "Queue"="Transparent" }
        Cull [_CullMode]
        ZWrite Off
        ZTest LEqual
        HLSLINCLUDE
        #define _SURFACE_TYPE_TRANSPARENT 1
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/CommonMaterial.hlsl"
        #if defined(_CLUSTERED_RENDERING) && defined(_LIGHT_COOKIES)
            // Explicit LOD avoids implicit gradients in URP 12 divergent cookie loops.
            #define SampleAdditionalLightsCookieAtlasTexture StockingUnusedImplicitCookieSample
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LightCookie/LightCookieInput.hlsl"
            #undef SampleAdditionalLightsCookieAtlasTexture
            real4 SampleAdditionalLightsCookieAtlasTexture(float2 uv)
            {
                return SAMPLE_TEXTURE2D_LOD(_AdditionalLightsCookieAtlasTexture, sampler_AdditionalLightsCookieAtlasTexture, uv, 0);
            }
        #endif
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareOpaqueTexture.hlsl"
        // All passes use the same unconditional material buffer layout.
        CBUFFER_START(UnityPerMaterial)
            float4 _DiffuseMap_ST, _Diffuse, _RoungnessMap_ST, _NormalMap_ST;
            float4 _HighMap_ST, _DensityMap_ST, _AlphaMap_ST, _TransColor;
            float _Specular, _Anisotropy, _NormalAniso, _Roughness;
            float _MinRoughness, _SpecularAA, _Normal, _HighOffset;
            float _High, _SwitchNormalFace, _Density, _RimScale;
            float _RimPower, _RimBias, _AOintensity, _EnvRotation;
            float _Alpha, _AlphaClipshold, _Dither, _CullMode;
            float _UseRoughnessMap, _UseNormalMap, _UseHeightMap, _UseSceneColor;
            float _UseAlphaMap, _AlphaClip, _QueueOffset;
        CBUFFER_END
        TEXTURE2D(_DiffuseMap); SAMPLER(sampler_DiffuseMap);
        TEXTURE2D(_RoungnessMap); SAMPLER(sampler_RoungnessMap);
        TEXTURE2D(_NormalMap); SAMPLER(sampler_NormalMap);
        TEXTURE2D(_HighMap); SAMPLER(sampler_HighMap);
        TEXTURE2D(_DensityMap); SAMPLER(sampler_DensityMap);
        TEXTURE2D(_AlphaMap); SAMPLER(sampler_AlphaMap);
        struct StockingAttributes
        {
            float4 positionOS : POSITION;
            float3 normalOS : NORMAL;
            float4 tangentOS : TANGENT;
            float2 uv : TEXCOORD0;
            float2 lightmapUV : TEXCOORD1;
            float2 dynamicLightmapUV : TEXCOORD2;
            UNITY_VERTEX_INPUT_INSTANCE_ID
        };
        struct StockingVaryings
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
        float3 StockingNormalize(float3 value, float3 fallback)
        {
            float l2 = dot(value,value);
            return l2 > 1e-12 ? value * rsqrt(max(l2,1e-12)) : fallback;
        }
        float3 StockingPerpendicular(float3 n)
        {
            return StockingNormalize(cross(abs(n.y)<0.99 ? float3(0,1,0) : float3(1,0,0),n),float3(1,0,0));
        }
        void StockingBasis(float3 n, float3 direction, out float3 t, out float3 b)
        {
            t = StockingNormalize(direction - n * dot(direction,n), StockingPerpendicular(n));
            b = StockingNormalize(cross(n,t), StockingPerpendicular(n));
        }
        float StockingCoverage(float2 uv, float2 pixel)
        {
            float coverage = saturate(_Alpha);
            #if defined(_STOCKING_ALPHA_MAP)
                // Filter coverage normally, allowing mipmaps at a distance.
                coverage = saturate(SAMPLE_TEXTURE2D(_AlphaMap,sampler_AlphaMap,uv*_AlphaMap_ST.xy+_AlphaMap_ST.zw).r * _Alpha);
            #endif
            if (_Dither > 0)
            {
                const float bayer[16] = {1,9,3,11,13,5,15,7,4,12,2,10,16,8,14,6};
                uint2 p = (uint2)max(pixel,0.0) & 3u;
                float threshold = bayer[p.y*4u+p.x] * (1.0/16.0);
                coverage = lerp(coverage,step(threshold,coverage),saturate(_Dither));
            }
            return coverage;
        }
        void StockingClip(float coverage)
        {
            #if defined(_STOCKING_ALPHA_CLIP)
                clip(coverage - max(saturate(_AlphaClipshold),1e-5));
            #endif
        }
        float3 StockingNormalTS(float2 uv, float faceSign)
        {
            float3 n = float3(0,0,1);
            #if defined(_STOCKING_NORMAL)
                n = UnpackNormalScale(SAMPLE_TEXTURE2D(_NormalMap,sampler_NormalMap,uv*_NormalMap_ST.xy+_NormalMap_ST.zw),_Normal);
                n.z = lerp(1.0,n.z,saturate(_Normal));
            #endif
            #if defined(_STOCKING_HEIGHT)
                float2 hUV = uv*_HighMap_ST.xy+_HighMap_ST.zw;
                // Preserve the existing art-directed height response and UV spacing.
                float delta = _HighOffset*_HighOffset*_HighOffset*0.1;
                float h = SAMPLE_TEXTURE2D(_HighMap,sampler_HighMap,hUV).r;
                float dx = SAMPLE_TEXTURE2D(_HighMap,sampler_HighMap,hUV+float2(delta,0)).r-h;
                float dy = SAMPLE_TEXTURE2D(_HighMap,sampler_HighMap,hUV+float2(0,delta)).r-h;
                float3 heightNormal = StockingNormalize(float3(-dx*_High,-dy*_High,1),float3(0,0,1));
                n = StockingNormalize(float3(n.xy*heightNormal.z+heightNormal.xy*n.z,n.z*heightNormal.z),float3(0,0,1));
            #endif
            return StockingNormalize(n,float3(0,0,1)) * lerp(1.0,faceSign,saturate(_SwitchNormalFace));
        }
        struct StockingSurface
        {
            float3 albedo, f0, normal, view, tangent, bitangent;
            float roughness, ax, ay, density;
        };
        float StockingDensity(float textureDensity, float noV)
        {
            float rim = saturate(pow(saturate(1.0-saturate(noV)),max(_RimPower,0.01))+_RimBias);
            return saturate(max(textureDensity*max(_Density,0.0),rim*_RimScale));
        }
        float StockingRoughness(float roughness, float3 n)
        {
            float variance = dot(ddx(n),ddx(n))+dot(ddy(n),ddy(n));
            float r2 = roughness*roughness;
            // Zero AA preserves the legacy response at ordinary roughness values.
            return clamp(sqrt(r2+min(variance*max(_SpecularAA,0.0),0.18)),max(_MinRoughness,0.01),1.0);
        }
        StockingSurface StockingPrepare(StockingVaryings input, float faceSign)
        {
            StockingSurface s = (StockingSurface)0;
            float3 geometricNormal = StockingNormalize(input.normalWS,float3(0,0,1));
            float3 meshT,meshB;
            StockingBasis(geometricNormal,input.tangentWS.xyz,meshT,meshB);
            meshB *= input.tangentWS.w < 0 ? -1.0 : 1.0;
            float3 nTS = StockingNormalTS(input.uv,faceSign);
            s.normal = StockingNormalize(meshT*nTS.x+meshB*nTS.y+geometricNormal*nTS.z,geometricNormal);
            s.view = StockingNormalize(GetWorldSpaceViewDir(input.positionWS),s.normal);
            float3 strandTS = StockingNormalize(float3(1,0,nTS.x*_NormalAniso),float3(1,0,0));
            StockingBasis(s.normal,meshT*strandTS.x+geometricNormal*strandTS.z,s.tangent,s.bitangent);
            s.albedo = max(SAMPLE_TEXTURE2D(_DiffuseMap,sampler_DiffuseMap,input.uv*_DiffuseMap_ST.xy+_DiffuseMap_ST.zw).rgb*_Diffuse.rgb,0.0);
            s.f0 = (saturate(_Specular)*0.08).xxx;
            float r = _Roughness;
            #if defined(_STOCKING_ROUGHNESS_MAP)
                r *= SAMPLE_TEXTURE2D(_RoungnessMap,sampler_RoungnessMap,input.uv*_RoungnessMap_ST.xy+_RoungnessMap_ST.zw).r;
            #endif
            s.roughness = StockingRoughness(saturate(r),s.normal);
            float alpha = s.roughness*s.roughness;
            float anisotropy = clamp(_Anisotropy,-0.99,0.99);
            s.ax = max(alpha*(1.0+anisotropy),0.001);
            s.ay = max(alpha*(1.0-anisotropy),0.001);
            float densityMap = SAMPLE_TEXTURE2D(_DensityMap,sampler_DensityMap,input.uv*_DensityMap_ST.xy+_DensityMap_ST.zw).r;
            s.density = StockingDensity(densityMap,dot(geometricNormal,s.view));
            return s;
        }
        float StockingD(float ax, float ay, float noH, float toH, float boH)
        {
            float a2 = ax*ay;
            float3 v = float3(ay*toH,ax*boH,a2*noH);
            float ratio = a2/max(dot(v,v),1e-20);
            // Keep GGX distribution arithmetic in float, including the square.
            return INV_PI*a2*ratio*ratio;
        }
        float3 StockingFresnel(float3 f0, float voH)
        {
            float x = 1.0-saturate(voH), x2 = x*x;
            float fc = x2*x2*x;
            return saturate(50.0*f0.g)*fc+(1.0-fc)*f0;
        }
        float3 StockingDirect(StockingSurface s, Light light)
        {
            float noL = saturate(dot(s.normal,light.direction));
            if (noL <= 0 || light.distanceAttenuation <= 0 || light.shadowAttenuation <= 0) return 0;
            float3 h = StockingNormalize(light.direction+s.view,s.normal);
            float noV = max(abs(dot(s.normal,s.view)),1e-5);
            float d = StockingD(s.ax,s.ay,saturate(dot(s.normal,h)),dot(s.tangent,h),dot(s.bitangent,h));
            float visV = noL*length(float3(s.ax*dot(s.tangent,s.view),s.ay*dot(s.bitangent,s.view),noV));
            float visL = noV*length(float3(s.ax*dot(s.tangent,light.direction),s.ay*dot(s.bitangent,light.direction),noL));
            float vis = 0.5/max(visV+visL,1e-7);
            float3 specular = d*vis*StockingFresnel(s.f0,dot(s.view,h));
            // Preserve the legacy PI convention: diffuse = albedo * NoL.
            return (s.albedo+PI*specular)*noL*light.color*light.distanceAttenuation*light.shadowAttenuation;
        }
        float3 StockingMultiBounce(float3 color, float ao)
        {
            float3 a = 2.0404*color-0.3324, b = -4.7951*color+0.6417, c = 2.7552*color+0.6903;
            return max(ao,((ao*a+b)*ao+c)*ao);
        }
        float StockingAO(float sampledAO)
        {
            return lerp(1.0,saturate(sampledAO),saturate(_AOintensity));
        }
        float3 StockingReflection(StockingSurface s)
        {
            float3 direction = _Anisotropy >= 0 ? s.bitangent : s.tangent;
            float3 bent = s.view-direction*dot(s.view,direction);
            bent = lerp(s.normal,bent,saturate(abs(_Anisotropy)));
            float3 r = reflect(-s.view,StockingNormalize(bent,s.normal));
            float sn,cs;
            sincos(radians(_EnvRotation),sn,cs);
            return float3(r.x*cs-r.z*sn,r.y,r.x*sn+r.z*cs);
        }
        float3 StockingIndirect(StockingSurface s, float3 positionWS, float3 bakedGI, float ao)
        {
            float noV = max(abs(dot(s.normal,s.view)),1e-5);
            float specAO = saturate(pow(max(noV+ao,1e-5),s.roughness*s.roughness)-1.0+ao);
            const float4 c0 = float4(-1,-0.0275,-0.572,0.022), c1 = float4(1,0.0425,1.04,-0.04);
            float4 r = s.roughness*c0+c1;
            float a004 = min(r.x*r.x,exp2(-9.28*noV))*r.x+r.y;
            float2 ab = float2(-1.04,1.04)*a004+r.zw;
            ab.y *= saturate(50.0*s.f0.g);
            // Apply reflection AO once, rather than occluding the probe twice.
            float3 reflection = GlossyEnvironmentReflection(StockingReflection(s),positionWS,s.roughness,1.0);
            return bakedGI*s.albedo*StockingMultiBounce(s.albedo,ao)
                +reflection*(s.f0*ab.x+ab.y)*StockingMultiBounce(s.f0,specAO);
        }
        float3 StockingComposite(float3 fabric, float3 background, float density)
        {
            return lerp(_TransColor.rgb*background,fabric,saturate(density));
        }
        StockingVaryings StockingVertex(StockingAttributes input)
        {
            StockingVaryings output = (StockingVaryings)0;
            UNITY_SETUP_INSTANCE_ID(input);
            UNITY_TRANSFER_INSTANCE_ID(input,output);
            UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);
            VertexPositionInputs p = GetVertexPositionInputs(input.positionOS.xyz);
            VertexNormalInputs n = GetVertexNormalInputs(input.normalOS,input.tangentOS);
            output.positionCS = p.positionCS;
            output.positionWS = p.positionWS;
            output.normalWS = n.normalWS;
            output.tangentWS = half4(n.tangentWS,input.tangentOS.w*GetOddNegativeScale());
            output.uv = input.uv;
            output.fogAndVertexLight = half4(ComputeFogFactor(p.positionCS.z),VertexLighting(p.positionWS,n.normalWS));
            OUTPUT_LIGHTMAP_UV(input.lightmapUV,unity_LightmapST,output.lightmapUV);
            OUTPUT_SH(n.normalWS,output.vertexSH);
            #if defined(DYNAMICLIGHTMAP_ON)
                output.dynamicLightmapUV = input.dynamicLightmapUV*unity_DynamicLightmapST.xy+unity_DynamicLightmapST.zw;
            #endif
            return output;
        }
        ENDHLSL
        Pass
        {
            Name "ForwardStocking"
            Tags { "LightMode"="UniversalForwardOnly" }
            Blend SrcAlpha OneMinusSrcAlpha, One OneMinusSrcAlpha
            HLSLPROGRAM
            #pragma target 4.5
            #pragma vertex StockingVertex
            #pragma fragment StockingFragment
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
            #pragma shader_feature_local_fragment _STOCKING_NORMAL
            #pragma shader_feature_local_fragment _STOCKING_HEIGHT
            #pragma shader_feature_local_fragment _STOCKING_ROUGHNESS_MAP
            #pragma shader_feature_local_fragment _STOCKING_ALPHA_MAP
            #pragma shader_feature_local_fragment _STOCKING_ALPHA_CLIP
            #pragma shader_feature_local_fragment _STOCKING_SCENE_COLOR
            half4 StockingFragment(StockingVaryings input, FRONT_FACE_TYPE face : FRONT_FACE_SEMANTIC) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy,unity_LODFade.x);
                #endif
                float coverage = StockingCoverage(input.uv,input.positionCS.xy);
                StockingClip(coverage);
                StockingSurface s = StockingPrepare(input,IS_FRONT_VFACE(face,1.0,-1.0));
                InputData inputData = (InputData)0;
                inputData.positionWS = input.positionWS;
                inputData.normalWS = s.normal;
                inputData.viewDirectionWS = s.view;
                inputData.normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(input.positionCS);
                // Transparent surfaces must sample the shadow atlas, not the opaque screen shadow.
                inputData.shadowCoord = TransformWorldToShadowCoord(input.positionWS);
                inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUV);
                #if defined(DYNAMICLIGHTMAP_ON)
                    inputData.bakedGI = SAMPLE_GI(input.lightmapUV,input.dynamicLightmapUV,input.vertexSH,s.normal);
                #elif defined(LIGHTMAP_ON)
                    inputData.bakedGI = SAMPLE_GI(input.lightmapUV,input.vertexSH,s.normal);
                #else
                    inputData.bakedGI = SampleSH(s.normal);
                #endif
                half4 shadowMask = CalculateShadowMask(inputData);
                Light mainLight = GetMainLight(inputData.shadowCoord,input.positionWS,shadowMask);
                MixRealtimeAndBakedGI(mainLight,s.normal,inputData.bakedGI);
                uint layers = GetMeshRenderingLightLayer();
                float3 fabric = 0;
                if (IsMatchingLightLayer(mainLight.layerMask,layers)) fabric += StockingDirect(s,mainLight);
                #if defined(_ADDITIONAL_LIGHTS)
                    uint pixelLightCount = GetAdditionalLightsCount();
                    #if USE_CLUSTERED_LIGHTING
                        for (uint lightIndex=0; lightIndex<min(_AdditionalLightsDirectionalCount,MAX_VISIBLE_LIGHTS); ++lightIndex)
                        {
                            Light light = GetAdditionalLight(lightIndex,input.positionWS,shadowMask);
                            if (IsMatchingLightLayer(light.layerMask,layers)) fabric += StockingDirect(s,light);
                        }
                    #endif
                    LIGHT_LOOP_BEGIN(pixelLightCount)
                        Light light = GetAdditionalLight(lightIndex,input.positionWS,shadowMask);
                        if (IsMatchingLightLayer(light.layerMask,layers)) fabric += StockingDirect(s,light);
                    LIGHT_LOOP_END
                #endif
                #if defined(_ADDITIONAL_LIGHTS_VERTEX)
                    fabric += input.fogAndVertexLight.yzw*s.albedo;
                #endif
                float sampledAO = 1.0;
                #if defined(_SCREEN_SPACE_OCCLUSION)
                    // Match the original underlay AO option; URP disables its generic AO helper for transparency.
                    sampledAO = SampleAmbientOcclusion(inputData.normalizedScreenSpaceUV);
                #endif
                fabric += StockingIndirect(s,input.positionWS,inputData.bakedGI,StockingAO(sampledAO));
                float3 color = fabric;
                #if defined(_STOCKING_SCENE_COLOR)
                    color = StockingComposite(fabric,SampleSceneColor(inputData.normalizedScreenSpaceUV),s.density);
                #else
                    // Conventional alpha fallback when the camera does not supply an opaque color texture.
                    coverage *= s.density;
                #endif
                return half4(MixFog(clamp(color,0.0,HALF_MAX),input.fogAndVertexLight.x),coverage);
            }
            ENDHLSL
        }
        // These passes are available to explicit renderer features. The standard URP
        // opaque prepass does not automatically draw this transparent-queue material.
        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode"="DepthOnly" }
            ZWrite On
            ColorMask 0
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex StockingVertex
            #pragma fragment StockingDepthFragment
            #pragma multi_compile_instancing
            #pragma multi_compile _ LOD_FADE_CROSSFADE
            #pragma shader_feature_local_fragment _STOCKING_ALPHA_MAP
            #pragma shader_feature_local_fragment _STOCKING_ALPHA_CLIP
            half4 StockingDepthFragment(StockingVaryings input) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy,unity_LODFade.x);
                #endif
                StockingClip(StockingCoverage(input.uv,input.positionCS.xy));
                return 0;
            }
            ENDHLSL
        }
        Pass
        {
            Name "DepthNormals"
            Tags { "LightMode"="DepthNormalsOnly" }
            ZWrite On
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex StockingVertex
            #pragma fragment StockingNormalsFragment
            #pragma multi_compile_instancing
            #pragma multi_compile _ LOD_FADE_CROSSFADE
            #pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
            #pragma shader_feature_local_fragment _STOCKING_NORMAL
            #pragma shader_feature_local_fragment _STOCKING_HEIGHT
            #pragma shader_feature_local_fragment _STOCKING_ALPHA_MAP
            #pragma shader_feature_local_fragment _STOCKING_ALPHA_CLIP
            half4 StockingNormalsFragment(StockingVaryings input, FRONT_FACE_TYPE face : FRONT_FACE_SEMANTIC) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy,unity_LODFade.x);
                #endif
                StockingClip(StockingCoverage(input.uv,input.positionCS.xy));
                float3 n = StockingPrepare(input,IS_FRONT_VFACE(face,1.0,-1.0)).normal;
                #if defined(_GBUFFER_NORMALS_OCT)
                    return half4(PackFloat2To888(saturate(PackNormalOctQuadEncode(n)*0.5+0.5)),0);
                #else
                    return half4(n,0);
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
            #pragma vertex StockingMetaVertex
            #pragma fragment StockingMetaFragment
            #pragma shader_feature EDITOR_VISUALIZATION
            #pragma shader_feature_local_fragment _STOCKING_ALPHA_MAP
            #pragma shader_feature_local_fragment _STOCKING_ALPHA_CLIP
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/MetaInput.hlsl"
            struct StockingMetaVaryings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                #if defined(EDITOR_VISUALIZATION)
                    float2 vizUV : TEXCOORD1;
                    float4 lightCoord : TEXCOORD2;
                #endif
            };
            StockingMetaVaryings StockingMetaVertex(StockingAttributes input)
            {
                StockingMetaVaryings output = (StockingMetaVaryings)0;
                output.positionCS = UnityMetaVertexPosition(input.positionOS.xyz,input.lightmapUV,input.dynamicLightmapUV);
                output.uv = input.uv;
                #if defined(EDITOR_VISUALIZATION)
                    UnityEditorVizData(input.positionOS.xyz,input.uv,input.lightmapUV,input.dynamicLightmapUV,output.vizUV,output.lightCoord);
                #endif
                return output;
            }
            half4 StockingMetaFragment(StockingMetaVaryings input) : SV_Target
            {
                // Coverage in baking is UV based; never bake the camera's Bayer pattern or scene color.
                float coverage = saturate(_Alpha);
                #if defined(_STOCKING_ALPHA_MAP)
                    coverage = saturate(SAMPLE_TEXTURE2D(_AlphaMap,sampler_AlphaMap,input.uv*_AlphaMap_ST.xy+_AlphaMap_ST.zw).r*_Alpha);
                #endif
                StockingClip(coverage);
                float density = saturate(SAMPLE_TEXTURE2D(_DensityMap,sampler_DensityMap,input.uv*_DensityMap_ST.xy+_DensityMap_ST.zw).r*_Density);
                MetaInput meta = (MetaInput)0;
                meta.Albedo = SAMPLE_TEXTURE2D(_DiffuseMap,sampler_DiffuseMap,input.uv*_DiffuseMap_ST.xy+_DiffuseMap_ST.zw).rgb*_Diffuse.rgb*density*coverage;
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
