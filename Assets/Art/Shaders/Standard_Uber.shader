// Standalone layered PBR with iridescence for Unity 2021.3 / URP 12.
Shader "URP/Standard_Uber"
{
    Properties
    {
        [Enum(UnityEngine.Rendering.CullMode)] _CullMode("Cull Mode", Float) = 0
        _DiffuseMap("Base Color", 2D) = "white" {}
        _Diffuse("Base Tint", Color) = (1,1,1,1)
        [Toggle(_UBER_METALLIC_MAP)] _UseMetallicMap("Use Metallic Map", Float) = 0
        _MetallicMap("Metallic (R)", 2D) = "white" {}
        _Metallic("Metallic", Range(0,1)) = 1
        _Specular("Dielectric Specular", Range(0,1)) = 0.5
        [Toggle(_UBER_ROUGHNESS_MAP)] _UseRoughnessMap("Use Roughness Map", Float) = 0
        _RoughnessMap("Roughness (R)", 2D) = "white" {}
        _Roughness("Roughness", Range(0,1)) = 1
        [Toggle(_UBER_NORMAL)] _UseNormalMap("Use Normal Map", Float) = 0
        [Normal] _NormalMap("Normal Map", 2D) = "bump" {}
        _Normal("Normal Strength", Float) = 1
        [Toggle(_UBER_HEIGHT)] _UseHeightMap("Use Height Detail", Float) = 0
        _HeightMap("Height (R)", 2D) = "white" {}
        _HeightOffset("Height Sample Offset", Float) = 1
        _Height("Height Strength", Float) = 1
        [Enum(Off,0,On,1)] _SwitchNormalByFace("Flip Backface Normal", Float) = 1
        [Toggle(_UBER_COAT)] _UseClearCoat("Enable Clear Coat", Float) = 0
        _ClearCoat("Clear Coat", Range(0,1)) = 0
        _ClearCoatRoughness("Clear Coat Roughness", Range(0,1)) = 0
        _CoatLightingCorrection("Coat Light and Shadow Response", Range(0,1)) = 1
        [Toggle(_UBER_IRIDESCENCE)] _UseIridescence("Enable Iridescence", Float) = 0
        _Iridescence("Direct Light Iridescence", Range(0,1)) = 0
        _IridescenceIBL("Environment Iridescence", Range(0,1)) = 0
        _IridescenceThickness("Iridescence Thickness", Range(0,1)) = 0
        _EnvRotation("Base Environment Rotation", Range(0,360)) = 0
        _ScreenSpaceAO("Screen Space AO Strength", Range(0,1)) = 1
        _ReflectionRoughnessFloor("Reflection Filtering Roughness", Range(0,0.3)) = 0.15
        _MinRoughness("Minimum Roughness", Range(0.01,0.1)) = 0.02
        _SpecularAA("Base Specular Anti Aliasing", Range(0,1)) = 0.5
        _CoatSpecularAA("Coat Specular Anti Aliasing", Range(0,1)) = 0.5
        [Toggle(_UBER_ALPHA_MAP)] _UseAlphaMap("Use Coverage Map", Float) = 0
        _AlphaMap("Coverage (R)", 2D) = "white" {}
        _Alpha("Coverage Strength", Range(0,1)) = 1
        [Toggle(_UBER_ALPHA_CLIP)] _AlphaClip("Enable Coverage Clipping", Float) = 1
        _AlphaClipThreshold("Coverage Cutoff", Range(0,1)) = 0.5
        _Dither("Coverage Dither", Range(0,1)) = 0
        [HideInInspector] _QueueOffset("Queue Offset", Float) = 0
        [HideInInspector][NoScaleOffset] unity_Lightmaps("Lightmaps", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_LightmapsInd("Directional Lightmaps", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_ShadowMasks("Shadow Masks", 2DArray) = "" {}
    }
    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" "Queue"="Geometry" }
        Cull [_CullMode]
        ZWrite On
        ZTest LEqual
        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/CommonMaterial.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/BSDF.hlsl"
        #if defined(_CLUSTERED_RENDERING) && defined(_LIGHT_COOKIES)
            // URP 12 cookie sampling needs explicit LOD inside divergent clustered loops.
            #define SampleAdditionalLightsCookieAtlasTexture UberUnusedImplicitCookieSample
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LightCookie/LightCookieInput.hlsl"
            #undef SampleAdditionalLightsCookieAtlasTexture
            real4 SampleAdditionalLightsCookieAtlasTexture(float2 uv)
            {
                return SAMPLE_TEXTURE2D_LOD(_AdditionalLightsCookieAtlasTexture, sampler_AdditionalLightsCookieAtlasTexture, uv, 0);
            }
        #endif
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
        CBUFFER_START(UnityPerMaterial)
            float4 _DiffuseMap_ST, _Diffuse, _MetallicMap_ST, _RoughnessMap_ST;
            float4 _NormalMap_ST, _HeightMap_ST, _AlphaMap_ST;
            float _Metallic, _Specular, _Roughness, _Normal;
            float _HeightOffset, _Height, _SwitchNormalByFace, _ClearCoat;
            float _ClearCoatRoughness, _CoatLightingCorrection, _Iridescence, _IridescenceIBL;
            float _IridescenceThickness, _EnvRotation, _ScreenSpaceAO, _MinRoughness;
            float _SpecularAA, _CoatSpecularAA, _Alpha, _AlphaClipThreshold;
            float _Dither, _CullMode, _UseMetallicMap, _UseRoughnessMap;
            float _UseNormalMap, _UseHeightMap, _UseClearCoat, _UseIridescence;
            float _UseAlphaMap, _AlphaClip, _QueueOffset, _ReflectionRoughnessFloor;
        CBUFFER_END
        TEXTURE2D(_DiffuseMap); SAMPLER(sampler_DiffuseMap);
        TEXTURE2D(_MetallicMap); SAMPLER(sampler_MetallicMap);
        TEXTURE2D(_RoughnessMap); SAMPLER(sampler_RoughnessMap);
        TEXTURE2D(_NormalMap); SAMPLER(sampler_NormalMap);
        TEXTURE2D(_HeightMap); SAMPLER(sampler_HeightMap);
        TEXTURE2D(_AlphaMap); SAMPLER(sampler_AlphaMap);

        struct UberAttributes
        {
            float4 positionOS : POSITION;
            float3 normalOS : NORMAL;
            float4 tangentOS : TANGENT;
            float2 uv : TEXCOORD0;
            float2 lightmapUV : TEXCOORD1;
            float2 dynamicLightmapUV : TEXCOORD2;
            UNITY_VERTEX_INPUT_INSTANCE_ID
        };
        struct UberVaryings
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
        float3 UberNormalize(float3 value, float3 fallback)
        {
            float l2 = dot(value,value);
            return l2 > 1e-12 ? value * rsqrt(max(l2,1e-12)) : fallback;
        }
        float3 UberPerpendicular(float3 n)
        {
            return UberNormalize(cross(abs(n.y)<0.99 ? float3(0,1,0) : float3(1,0,0),n),float3(1,0,0));
        }
        void UberBasis(float3 n, float3 direction, out float3 t, out float3 b)
        {
            t = UberNormalize(direction - n * dot(direction,n), UberPerpendicular(n));
            b = UberNormalize(cross(n,t), UberPerpendicular(n));
        }
        float UberCoverage(float2 uv, float2 pixel)
        {
            float coverage = saturate(_Alpha);
            #if defined(_UBER_ALPHA_MAP)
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
        void UberClip(float coverage)
        {
            #if defined(_UBER_ALPHA_CLIP)
                clip(coverage - max(saturate(_AlphaClipThreshold),1e-5));
            #endif
        }
        float3 UberNormalTS(float2 uv, float faceSign)
        {
            float3 n = float3(0,0,1);
            #if defined(_UBER_NORMAL)
                n = UnpackNormalScale(SAMPLE_TEXTURE2D(_NormalMap,sampler_NormalMap,uv*_NormalMap_ST.xy+_NormalMap_ST.zw),_Normal);
                n.z = lerp(1.0,n.z,saturate(_Normal));
            #endif
            #if defined(_UBER_HEIGHT)
                float2 hUV = uv*_HeightMap_ST.xy+_HeightMap_ST.zw;
                // Preserve the existing art-directed height response and UV spacing.
                float delta = _HeightOffset*_HeightOffset*_HeightOffset*0.1;
                float h = SAMPLE_TEXTURE2D(_HeightMap,sampler_HeightMap,hUV).r;
                float dx = SAMPLE_TEXTURE2D(_HeightMap,sampler_HeightMap,hUV+float2(delta,0)).r-h;
                float dy = SAMPLE_TEXTURE2D(_HeightMap,sampler_HeightMap,hUV+float2(0,delta)).r-h;
                float3 heightNormal = UberNormalize(float3(-dx*_Height,-dy*_Height,1),float3(0,0,1));
                n = UberNormalize(float3(n.xy*heightNormal.z+heightNormal.xy*n.z,n.z*heightNormal.z),float3(0,0,1));
            #endif
            return UberNormalize(n,float3(0,0,1)) * lerp(1.0,faceSign,saturate(_SwitchNormalByFace));
        }
        struct UberSurface
        {
            float3 albedo, diffuse, f0, normal, coatNormal, view, iridescence, viewDx, viewDy;
            float roughness, coatRoughness, coat, noV, coatNoV;
        };
        float UberFilterRoughness(float roughness, float3 n, float strength)
        {
            float variance = dot(ddx(n),ddx(n))+dot(ddy(n),ddy(n));
            // Filter GGX alpha squared (perceptual roughness to the fourth power).
            float r2 = roughness*roughness;
            return clamp(sqrt(sqrt(r2*r2+min(variance*max(strength,0.0),0.18))),max(_MinRoughness,0.01),1.0);
        }
        float3 UberIridescence(float3 f0, float noV, float coat)
        {
            float topIOR = lerp(1.0,1.5,saturate(coat));
            float transmittedCos = sqrt(max(1.0+(noV*noV-1.0)/(topIOR*topIOR),0.0));
            float viewAngle = lerp(noV,transmittedCos,saturate(coat));
            // Same URP thin-film model and artistic thickness scale as ASE_Uber.
            return EvalIridescence(topIOR,saturate(viewAngle),saturate(_IridescenceThickness),clamp(f0,0.0,0.9999));
        }
        UberSurface UberPrepare(UberVaryings input, float faceSign)
        {
            UberSurface s = (UberSurface)0;
            float3 geometricNormal = UberNormalize(input.normalWS,float3(0,0,1));
            float3 t,b;
            UberBasis(geometricNormal,input.tangentWS.xyz,t,b);
            b *= input.tangentWS.w<0 ? -1.0 : 1.0;
            float3 nTS = UberNormalTS(input.uv,faceSign);
            s.normal = UberNormalize(t*nTS.x+b*nTS.y+geometricNormal*nTS.z,geometricNormal);
            // The original clear coat uses the unperturbed, unflipped mesh normal.
            s.coatNormal = geometricNormal;
            s.view = UberNormalize(GetWorldSpaceViewDir(input.positionWS),s.normal);
            // Explicit derivatives are captured before divergent light loops.
            s.viewDx = ddx(s.view); s.viewDy = ddy(s.view);
            s.noV = saturate(abs(dot(s.normal,s.view))+1e-5);
            s.coatNoV = saturate(abs(dot(s.coatNormal,s.view))+1e-5);
            s.albedo = max(SAMPLE_TEXTURE2D(_DiffuseMap,sampler_DiffuseMap,input.uv*_DiffuseMap_ST.xy+_DiffuseMap_ST.zw).rgb*_Diffuse.rgb,0.0);
            float metallic = _Metallic;
            #if defined(_UBER_METALLIC_MAP)
                metallic *= SAMPLE_TEXTURE2D(_MetallicMap,sampler_MetallicMap,input.uv*_MetallicMap_ST.xy+_MetallicMap_ST.zw).r;
            #endif
            metallic = saturate(metallic);
            s.diffuse = s.albedo*(1.0-metallic);
            s.f0 = lerp((saturate(_Specular)*0.08).xxx,saturate(s.albedo),metallic);
            float roughness = _Roughness;
            #if defined(_UBER_ROUGHNESS_MAP)
                roughness *= SAMPLE_TEXTURE2D(_RoughnessMap,sampler_RoughnessMap,input.uv*_RoughnessMap_ST.xy+_RoughnessMap_ST.zw).r;
            #endif
            s.roughness = UberFilterRoughness(saturate(roughness),s.normal,_SpecularAA);
            s.coatRoughness = UberFilterRoughness(saturate(_ClearCoatRoughness),s.coatNormal,_CoatSpecularAA);
            #if defined(_UBER_COAT)
                s.coat = saturate(_ClearCoat);
            #endif
            #if defined(_UBER_IRIDESCENCE)
                // This depends on surface/view only. Reuse once for every light and IBL.
                s.iridescence = UberIridescence(s.f0,s.noV,s.coat);
            #endif
            return s;
        }
        float3 UberFresnel(float3 f0, float voH)
        {
            float x = 1.0-saturate(voH), x2=x*x;
            float fc = x2*x2*x;
            return saturate(50.0*f0.g)*fc+(1.0-fc)*f0;
        }
        float UberD(float roughness, float noH)
        {
            float a = roughness*roughness, a2 = a*a;
            // Avoid cancellation in (NoH*a2-NoH)*NoH+1 near a sharp highlight.
            float d = max(1.0-noH*noH,0.0)+noH*noH*a2;
            return a2/max(PI*d*d,1e-20);
        }
        float UberVisibility(float roughness, float noV, float noL)
        {
            float a=roughness*roughness;
            float v=noL*(noV*(1.0-a)+a), l=noV*(noL*(1.0-a)+a);
            return 0.5/max(v+l,1e-7);
        }
        float UberViewFilteredRoughness(float roughness, float3 h, float halfLength, UberSurface s, float strength)
        {
            float3 hx=(s.viewDx-h*dot(h,s.viewDx))/max(halfLength,1e-4);
            float3 hy=(s.viewDy-h*dot(h,s.viewDy))/max(halfLength,1e-4);
            float variance=dot(hx,hx)+dot(hy,hy);
            float r2=roughness*roughness;
            return min(sqrt(sqrt(r2*r2+min(variance*max(strength,0.0),0.18))),1.0);
        }
        float3 UberDirect(UberSurface s, Light light)
        {
            float3 halfVector=s.view+light.direction;
            float3 h=UberNormalize(halfVector,s.normal);
            float roughness=UberViewFilteredRoughness(s.roughness,h,length(halfVector),s,_SpecularAA);
            float coatRoughness=UberViewFilteredRoughness(s.coatRoughness,h,length(halfVector),s,_CoatSpecularAA);
            float noL = saturate(dot(s.normal,light.direction));
            float noH = saturate(dot(s.normal,h));
            float voH = saturate(dot(s.view,h));
            float3 f = UberFresnel(s.f0,voH);
            #if defined(_UBER_IRIDESCENCE)
                f = lerp(f,s.iridescence,saturate(_Iridescence));
            #endif
            float3 baseBRDF = s.diffuse*INV_PI+UberD(roughness,noH)*UberVisibility(roughness,s.noV,noL)*f;
            float attenuation = light.distanceAttenuation*light.shadowAttenuation;
            float3 color = baseBRDF*(PI*noL)*light.color*attenuation;
            #if defined(_UBER_COAT)
                float3 energyLoss = UberFresnel(float3(0.04,0.04,0.04),voH)*s.coat;
                color *= 1.0-energyLoss;
                float coatNoH = saturate(dot(s.coatNormal,h));
                float coatNoL = saturate(dot(s.coatNormal,light.direction));
                float3 coatLobe = UberD(coatRoughness,coatNoH)*UberVisibility(coatRoughness,s.coatNoV,coatNoL)*energyLoss;
                // Migrated materials use 0 to retain the old highlight brightness.
                // New materials default to 1: coat follows light color, NdotL and attenuation.
                float3 response = lerp(1.0.xxx,PI*coatNoL*light.color*attenuation,saturate(_CoatLightingCorrection));
                color += coatLobe*response;
            #endif
            return color;
        }
        float3 UberMultiBounce(float3 color, float ao)
        {
            float3 a=2.0404*color-0.3324,b=-4.7951*color+0.6417,c=2.7552*color+0.6903;
            return max(ao,((ao*a+b)*ao+c)*ao);
        }
        float3 UberEnvironmentBRDF(float3 f0, float roughness, float noV)
        {
            const float4 c0=float4(-1,-0.0275,-0.572,0.022),c1=float4(1,0.0425,1.04,-0.04);
            float4 r=roughness*c0+c1;
            float a004=min(r.x*r.x,exp2(-9.28*noV))*r.x+r.y;
            float2 ab=float2(-1.04,1.04)*a004+r.zw;
            ab.y*=saturate(50.0*f0.g);
            return f0*ab.x+ab.y;
        }
        float UberSpecularAO(float noV, float roughness, float ao)
        {
            return saturate(pow(max(noV+ao,1e-5),roughness*roughness)-1.0+ao);
        }
        float3 UberRotate(float3 r)
        {
            float sn,cs;sincos(radians(_EnvRotation),sn,cs);
            return float3(r.x*cs-r.z*sn,r.y,r.x*sn+r.z*cs);
        }
        float3 UberIndirect(UberSurface s, float3 positionWS, float3 bakedGI, float ao)
        {
            float3 envF0=s.f0;
            float environmentRoughness=max(s.roughness,saturate(_ReflectionRoughnessFloor));
            float coatEnvironmentRoughness=max(s.coatRoughness,saturate(_ReflectionRoughnessFloor));
            #if defined(_UBER_IRIDESCENCE)
                envF0=lerp(envF0,s.iridescence,saturate(_IridescenceIBL));
            #endif
            float3 specularAO=UberMultiBounce(envF0,UberSpecularAO(s.noV,s.roughness,ao));
            float3 color=bakedGI*s.diffuse*UberMultiBounce(s.diffuse,ao);
            float3 reflection=GlossyEnvironmentReflection(UberRotate(reflect(-s.view,s.normal)),positionWS,environmentRoughness,1.0);
            // Reflection occlusion is applied once, with the original multibounce tint.
            color+=reflection*UberEnvironmentBRDF(envF0,environmentRoughness,s.noV)*specularAO;
            #if defined(_UBER_COAT)
                float3 coatReflection=GlossyEnvironmentReflection(reflect(-s.view,s.coatNormal),positionWS,coatEnvironmentRoughness,1.0);
                float3 energyLoss=UberFresnel(float3(0.04,0.04,0.04),s.coatNoV)*s.coat;
                color*=1.0-energyLoss;
                color+=coatReflection*UberEnvironmentBRDF(float3(0.04,0.04,0.04),coatEnvironmentRoughness,s.coatNoV)*s.coat*specularAO;
            #endif
            return color;
        }

        UberVaryings UberVertex(UberAttributes input)
        {
            UberVaryings output = (UberVaryings)0;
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
            Name "ForwardUber"
            Tags { "LightMode"="UniversalForwardOnly" }
            HLSLPROGRAM
            #pragma target 4.5
            #pragma vertex UberVertex
            #pragma fragment UberFragment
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
            #pragma shader_feature_local_fragment _UBER_NORMAL
            #pragma shader_feature_local_fragment _UBER_HEIGHT
            #pragma shader_feature_local_fragment _UBER_ROUGHNESS_MAP
            #pragma shader_feature_local_fragment _UBER_METALLIC_MAP
            #pragma shader_feature_local_fragment _UBER_COAT
            #pragma shader_feature_local_fragment _UBER_IRIDESCENCE
            #pragma shader_feature_local_fragment _UBER_ALPHA_MAP
            #pragma shader_feature_local_fragment _UBER_ALPHA_CLIP
            half4 UberFragment(UberVaryings input, FRONT_FACE_TYPE face : FRONT_FACE_SEMANTIC) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy,unity_LODFade.x);
                #endif
                float coverage = UberCoverage(input.uv,input.positionCS.xy);
                UberClip(coverage);
                UberSurface s = UberPrepare(input,IS_FRONT_VFACE(face,1.0,-1.0));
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
                float3 color = 0;
                if (IsMatchingLightLayer(mainLight.layerMask,layers)) color += UberDirect(s,mainLight);
                #if defined(_ADDITIONAL_LIGHTS)
                    uint pixelLightCount = GetAdditionalLightsCount();
                    #if USE_CLUSTERED_LIGHTING
                        for (uint lightIndex=0; lightIndex<min(_AdditionalLightsDirectionalCount,MAX_VISIBLE_LIGHTS); ++lightIndex)
                        {
                            Light light = GetAdditionalLight(lightIndex,input.positionWS,shadowMask);
                            if (IsMatchingLightLayer(light.layerMask,layers)) color += UberDirect(s,light);
                        }
                    #endif
                    LIGHT_LOOP_BEGIN(pixelLightCount)
                        Light light = GetAdditionalLight(lightIndex,input.positionWS,shadowMask);
                        if (IsMatchingLightLayer(light.layerMask,layers)) color += UberDirect(s,light);
                    LIGHT_LOOP_END
                #endif
                #if defined(_ADDITIONAL_LIGHTS_VERTEX)
                    color += input.fogAndVertexLight.yzw*s.diffuse;
                #endif
                float ao = 1.0;
                #if defined(_SCREEN_SPACE_OCCLUSION)
                    AmbientOcclusionFactor factors = GetScreenSpaceAmbientOcclusion(inputData.normalizedScreenSpaceUV);
                    ao = lerp(1.0,factors.indirectAmbientOcclusion,saturate(_ScreenSpaceAO));
                #endif
                color += UberIndirect(s,input.positionWS,inputData.bakedGI,ao);
                return half4(MixFog(clamp(color,0.0,HALF_MAX),input.fogAndVertexLight.x),1);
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
            #pragma vertex UberShadowVertex
            #pragma fragment UberShadowFragment
            #pragma multi_compile_instancing
            #pragma multi_compile _ LOD_FADE_CROSSFADE
            #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW
            #pragma shader_feature_local_fragment _UBER_ALPHA_MAP
            #pragma shader_feature_local_fragment _UBER_ALPHA_CLIP
            float3 _LightDirection, _LightPosition;
            struct UberShadowVaryings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };
            UberShadowVaryings UberShadowVertex(UberAttributes input)
            {
                UberShadowVaryings output=(UberShadowVaryings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_TRANSFER_INSTANCE_ID(input,output);
                float3 p=TransformObjectToWorld(input.positionOS.xyz);
                float3 n=TransformObjectToWorldNormal(input.normalOS);
                #if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
                    float3 l=UberNormalize(_LightPosition-p,float3(0,1,0));
                #else
                    float3 l=_LightDirection;
                #endif
                output.positionCS=TransformWorldToHClip(ApplyShadowBias(p,n,l));
                #if UNITY_REVERSED_Z
                    output.positionCS.z=min(output.positionCS.z,output.positionCS.w*UNITY_NEAR_CLIP_VALUE);
                #else
                    output.positionCS.z=max(output.positionCS.z,output.positionCS.w*UNITY_NEAR_CLIP_VALUE);
                #endif
                output.uv=input.uv;
                return output;
            }
            half4 UberShadowFragment(UberShadowVaryings input) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy,unity_LODFade.x);
                #endif
                UberClip(UberCoverage(input.uv,input.positionCS.xy));
                return 0;
            }
            ENDHLSL
        }
        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode"="DepthOnly" }
            ZWrite On
            ColorMask 0
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex UberVertex
            #pragma fragment UberDepthFragment
            #pragma multi_compile_instancing
            #pragma multi_compile _ LOD_FADE_CROSSFADE
            #pragma shader_feature_local_fragment _UBER_ALPHA_MAP
            #pragma shader_feature_local_fragment _UBER_ALPHA_CLIP
            half4 UberDepthFragment(UberVaryings input) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy,unity_LODFade.x);
                #endif
                UberClip(UberCoverage(input.uv,input.positionCS.xy));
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
            #pragma vertex UberVertex
            #pragma fragment UberNormalsFragment
            #pragma multi_compile_instancing
            #pragma multi_compile _ LOD_FADE_CROSSFADE
            #pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
            #pragma shader_feature_local_fragment _UBER_NORMAL
            #pragma shader_feature_local_fragment _UBER_HEIGHT
            #pragma shader_feature_local_fragment _UBER_ALPHA_MAP
            #pragma shader_feature_local_fragment _UBER_ALPHA_CLIP
            half4 UberNormalsFragment(UberVaryings input, FRONT_FACE_TYPE face : FRONT_FACE_SEMANTIC) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy,unity_LODFade.x);
                #endif
                UberClip(UberCoverage(input.uv,input.positionCS.xy));
                float3 n = UberPrepare(input,IS_FRONT_VFACE(face,1.0,-1.0)).normal;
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
            #pragma vertex UberMetaVertex
            #pragma fragment UberMetaFragment
            #pragma shader_feature EDITOR_VISUALIZATION
            #pragma shader_feature_local_fragment _UBER_METALLIC_MAP
            #pragma shader_feature_local_fragment _UBER_ALPHA_MAP
            #pragma shader_feature_local_fragment _UBER_ALPHA_CLIP
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/MetaInput.hlsl"
            struct UberMetaVaryings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                #if defined(EDITOR_VISUALIZATION)
                    float2 vizUV : TEXCOORD1;
                    float4 lightCoord : TEXCOORD2;
                #endif
            };
            UberMetaVaryings UberMetaVertex(UberAttributes input)
            {
                UberMetaVaryings output = (UberMetaVaryings)0;
                output.positionCS = UnityMetaVertexPosition(input.positionOS.xyz,input.lightmapUV,input.dynamicLightmapUV);
                output.uv = input.uv;
                #if defined(EDITOR_VISUALIZATION)
                    UnityEditorVizData(input.positionOS.xyz,input.uv,input.lightmapUV,input.dynamicLightmapUV,output.vizUV,output.lightCoord);
                #endif
                return output;
            }
            half4 UberMetaFragment(UberMetaVaryings input) : SV_Target
            {
                // Coverage in baking is UV based; never bake the camera's Bayer pattern or scene color.
                float coverage = saturate(_Alpha);
                #if defined(_UBER_ALPHA_MAP)
                    coverage = saturate(SAMPLE_TEXTURE2D(_AlphaMap,sampler_AlphaMap,input.uv*_AlphaMap_ST.xy+_AlphaMap_ST.zw).r*_Alpha);
                #endif
                UberClip(coverage);
                float metallic = _Metallic;
                #if defined(_UBER_METALLIC_MAP)
                    metallic *= SAMPLE_TEXTURE2D(_MetallicMap,sampler_MetallicMap,input.uv*_MetallicMap_ST.xy+_MetallicMap_ST.zw).r;
                #endif

                MetaInput meta = (MetaInput)0;
                meta.Albedo = SAMPLE_TEXTURE2D(_DiffuseMap,sampler_DiffuseMap,input.uv*_DiffuseMap_ST.xy+_DiffuseMap_ST.zw).rgb*_Diffuse.rgb*(1.0-saturate(metallic))*coverage;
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
