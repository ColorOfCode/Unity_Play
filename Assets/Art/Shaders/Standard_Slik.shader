// Standalone anisotropic silk and procedural glitter, Unity 2021.3 / URP 12.
Shader "URP/Standard_Slik"
{
    Properties
    {
        [Enum(UnityEngine.Rendering.CullMode)] _CullMode("Cull Mode", Float) = 0
        _DiffuseMap("Base Color", 2D) = "white" {}
        _Diffuse("Base Tint", Color) = (1,1,1,1)
        [Toggle(_SLIK_METALLIC_MAP)] _UseMetallicMap("Use Metallic Map", Float) = 0
        _MetallicMap("Metallic (R)", 2D) = "white" {}
        _Metallic("Metallic", Range(0,1)) = 1
        _Specular("Dielectric Specular", Range(0,1)) = 0.5
        _Anisotropy("Anisotropy", Range(-1,1)) = 0
        _NormalAniso("Normal Influence on Strand Direction", Float) = 0
        [Toggle(_SLIK_ROUGHNESS_MAP)] _UseRoughnessMap("Use Roughness Map", Float) = 0
        _RoungnessMap("Roughness (R)", 2D) = "white" {}
        _Roughness("Roughness", Range(0,1)) = 1
        [Toggle(_SLIK_NORMAL)] _UseNormalMap("Use Normal Map", Float) = 0
        [Normal] _NormalMap("Normal Map", 2D) = "bump" {}
        _Normal("Normal Strength", Float) = 1
        [Toggle(_SLIK_HEIGHT)] _UseHeightMap("Use Height Detail", Float) = 0
        _HighMap("Height (R)", 2D) = "white" {}
        _HighOffset("Height Sample Offset", Float) = 1
        _High("Height Strength", Float) = 1
        [Enum(Off,0,On,1)] _SwitchNormalFace("Flip Backface Normal", Float) = 1
        _AOintensity("Screen Space AO Strength", Range(0,1)) = 1
        _EnvRotation("Environment Rotation", Range(0,360)) = 360
        _ReflectionRoughnessFloor("Reflection Filtering Roughness", Range(0,0.3)) = 0.1
        _MinRoughness("Minimum Roughness", Range(0.01,0.1)) = 0.02
        _SpecularAA("Base Specular Anti Aliasing", Range(0,1)) = 0.5
        [Toggle(_SLIK_FLAKES)] _UseFlakes("Enable Glitter", Float) = 1
        _FlakesRandom("Glitter Random Seed", Float) = 0
        _FlakeScale("Glitter Density", Float) = 1000
        _FlakesRange("Glitter Normal Spread", Range(0,1)) = 0.22
        [NoScaleOffset] _FlakesColorMap("Glitter Color Lookup", 2D) = "white" {}
        _FlakesColor("Glitter Tint", Color) = (0,0,0,1)
        _FlakesRoungness0("Glitter Sharp Roughness", Range(0,1)) = 0
        _FlakesRoungness1("Glitter Broad Roughness", Range(0,1)) = 0
        _FlakesAA("Glitter Anti Aliasing", Range(0,1)) = 0.25
        [Toggle(_SLIK_ALPHA_MAP)] _UseAlphaMap("Use Coverage Map", Float) = 0
        _AlphaMap("Coverage (R)", 2D) = "white" {}
        _Alpha("Coverage Strength", Range(0,1)) = 1
        [Toggle(_SLIK_ALPHA_CLIP)] _AlphaClip("Enable Coverage Clipping", Float) = 1
        _AlphaClipshold("Coverage Cutoff", Range(0,1)) = 0.5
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
        #if defined(_CLUSTERED_RENDERING) && defined(_LIGHT_COOKIES)
            #define SampleAdditionalLightsCookieAtlasTexture SlikUnusedImplicitCookieSample
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/LightCookie/LightCookieInput.hlsl"
            #undef SampleAdditionalLightsCookieAtlasTexture
            real4 SampleAdditionalLightsCookieAtlasTexture(float2 uv)
            {
                return SAMPLE_TEXTURE2D_LOD(_AdditionalLightsCookieAtlasTexture,sampler_AdditionalLightsCookieAtlasTexture,uv,0);
            }
        #endif
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
        CBUFFER_START(UnityPerMaterial)
            float4 _DiffuseMap_ST, _Diffuse, _MetallicMap_ST, _RoungnessMap_ST;
            float4 _NormalMap_ST, _HighMap_ST, _AlphaMap_ST, _FlakesColor;
            float _Metallic, _Specular, _Roughness, _Anisotropy;
            float _NormalAniso, _Normal, _HighOffset, _High;
            float _SwitchNormalFace, _AOintensity, _EnvRotation, _ReflectionRoughnessFloor;
            float _MinRoughness, _SpecularAA, _FlakesAA, _FlakesRandom;
            float _FlakeScale, _FlakesRange, _FlakesRoungness0, _FlakesRoungness1;
            float _Alpha, _AlphaClipshold, _Dither, _CullMode;
            float _UseMetallicMap, _UseRoughnessMap, _UseNormalMap, _UseHeightMap;
            float _UseFlakes, _UseAlphaMap, _AlphaClip, _QueueOffset;
        CBUFFER_END
        TEXTURE2D(_DiffuseMap); SAMPLER(sampler_DiffuseMap);
        TEXTURE2D(_MetallicMap); SAMPLER(sampler_MetallicMap);
        TEXTURE2D(_RoungnessMap); SAMPLER(sampler_RoungnessMap);
        TEXTURE2D(_NormalMap); SAMPLER(sampler_NormalMap);
        TEXTURE2D(_HighMap); SAMPLER(sampler_HighMap);
        TEXTURE2D(_FlakesColorMap); SAMPLER(sampler_FlakesColorMap);
        TEXTURE2D(_AlphaMap); SAMPLER(sampler_AlphaMap);

        struct SlikAttributes
        {
            float4 positionOS : POSITION;
            float3 normalOS : NORMAL;
            float4 tangentOS : TANGENT;
            float2 uv : TEXCOORD0;
            float2 lightmapUV : TEXCOORD1;
            float2 dynamicLightmapUV : TEXCOORD2;
            UNITY_VERTEX_INPUT_INSTANCE_ID
        };
        struct SlikVaryings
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
        float3 SlikNormalize(float3 value, float3 fallback)
        {
            float l2 = dot(value,value);
            return l2 > 1e-12 ? value * rsqrt(max(l2,1e-12)) : fallback;
        }
        float3 SlikPerpendicular(float3 n)
        {
            return SlikNormalize(cross(abs(n.y)<0.99 ? float3(0,1,0) : float3(1,0,0),n),float3(1,0,0));
        }
        void SlikBasis(float3 n, float3 direction, out float3 t, out float3 b)
        {
            t = SlikNormalize(direction - n * dot(direction,n), SlikPerpendicular(n));
            b = SlikNormalize(cross(n,t), SlikPerpendicular(n));
        }
        float SlikCoverage(float2 uv, float2 pixel)
        {
            float coverage = saturate(_Alpha);
            #if defined(_SLIK_ALPHA_MAP)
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
        void SlikClip(float coverage)
        {
            #if defined(_SLIK_ALPHA_CLIP)
                clip(coverage - max(saturate(_AlphaClipshold),1e-5));
            #endif
        }
        float3 SlikNormalTS(float2 uv, float faceSign)
        {
            float3 n = float3(0,0,1);
            #if defined(_SLIK_NORMAL)
                n = UnpackNormalScale(SAMPLE_TEXTURE2D(_NormalMap,sampler_NormalMap,uv*_NormalMap_ST.xy+_NormalMap_ST.zw),_Normal);
                n.z = lerp(1.0,n.z,saturate(_Normal));
            #endif
            #if defined(_SLIK_HEIGHT)
                float2 hUV = uv*_HighMap_ST.xy+_HighMap_ST.zw;
                // Preserve the existing art-directed height response and UV spacing.
                float delta = _HighOffset*_HighOffset*_HighOffset*0.1;
                float h = SAMPLE_TEXTURE2D(_HighMap,sampler_HighMap,hUV).r;
                float dx = SAMPLE_TEXTURE2D(_HighMap,sampler_HighMap,hUV+float2(delta,0)).r-h;
                float dy = SAMPLE_TEXTURE2D(_HighMap,sampler_HighMap,hUV+float2(0,delta)).r-h;
                float3 heightNormal = SlikNormalize(float3(-dx*_High,-dy*_High,1),float3(0,0,1));
                n = SlikNormalize(float3(n.xy*heightNormal.z+heightNormal.xy*n.z,n.z*heightNormal.z),float3(0,0,1));
            #endif
            return SlikNormalize(n,float3(0,0,1)) * lerp(1.0,faceSign,saturate(_SwitchNormalFace));
        }
        struct SlikSurface
        {
            float3 albedo,diffuse,f0,normal,view,tangent,bitangent,viewDx,viewDy;
            float3 flakeNormal,flakeColor;
            float roughness,flakeRoughness0,flakeRoughness1;
        };
        float SlikFilterRoughness(float r, float variance, float strength, float cap)
        {
            float r2=r*r;
            return clamp(sqrt(sqrt(r2*r2+min(variance*max(strength,0.0),cap))),max(_MinRoughness,0.01),1.0);
        }
        float2 SlikFlakeID(float2 uv, float scale, float seed)
        {
            // Same nearest-site hash, candidate order and random phase as ASE_Slik.
            float2 v=uv*scale,n=floor(v),f=frac(v),id=0;
            float nearest=8.0;
            [unroll] for(int j=-1;j<=1;j++) [unroll] for(int i=-1;i<=1;i++)
            {
                float2 g=float2(i,j),p=n+g;
                p=float2(dot(p,float2(127.1,311.7)),dot(p,float2(269.5,183.3)));
                float2 hash=frac(sin(p)*43758.5453);
                float2 site=sin(seed+hash*6.2831)*0.5+0.5;
                float2 delta=f-g-site;
                float distance=0.5*dot(delta,delta);
                if(distance<nearest){nearest=distance;id=site;}
            }
            return id;
        }
        SlikSurface SlikPrepare(SlikVaryings input, float faceSign)
        {
            SlikSurface s=(SlikSurface)0;
            float3 n=SlikNormalize(input.normalWS,float3(0,0,1)),t,b;
            SlikBasis(n,input.tangentWS.xyz,t,b);
            b*=input.tangentWS.w<0?-1.0:1.0;
            float3 nTS=SlikNormalTS(input.uv,faceSign);
            s.normal=SlikNormalize(t*nTS.x+b*nTS.y+n*nTS.z,n);
            s.view=SlikNormalize(GetWorldSpaceViewDir(input.positionWS),s.normal);
            s.viewDx=ddx(s.view);s.viewDy=ddy(s.view);
            float3 strand=SlikNormalize(float3(1,0,nTS.x*_NormalAniso),float3(1,0,0));
            SlikBasis(s.normal,t*strand.x+n*strand.z,s.tangent,s.bitangent);
            s.albedo=max(SAMPLE_TEXTURE2D(_DiffuseMap,sampler_DiffuseMap,input.uv*_DiffuseMap_ST.xy+_DiffuseMap_ST.zw).rgb*_Diffuse.rgb,0.0);
            float metallic=_Metallic;
            #if defined(_SLIK_METALLIC_MAP)
                metallic*=SAMPLE_TEXTURE2D(_MetallicMap,sampler_MetallicMap,input.uv*_MetallicMap_ST.xy+_MetallicMap_ST.zw).r;
            #endif
            metallic=saturate(metallic);
            s.diffuse=s.albedo*(1.0-metallic);
            s.f0=lerp((saturate(_Specular)*0.08).xxx,saturate(s.albedo),metallic);
            float roughness=_Roughness;
            #if defined(_SLIK_ROUGHNESS_MAP)
                roughness*=SAMPLE_TEXTURE2D(_RoungnessMap,sampler_RoungnessMap,input.uv*_RoungnessMap_ST.xy+_RoungnessMap_ST.zw).r;
            #endif
            float variance=dot(ddx(s.normal),ddx(s.normal))+dot(ddy(s.normal),ddy(s.normal));
            s.roughness=SlikFilterRoughness(saturate(roughness),variance,_SpecularAA,0.18);
            #if defined(_SLIK_FLAKES)
                float2 id=SlikFlakeID(input.uv,_FlakeScale,_FlakesRandom);
                // Preserve lookup UVs and implicit-gradient color filtering; avoid derivatives in light loops.
                s.flakeColor=max(_FlakesColor.rgb*SAMPLE_TEXTURE2D_GRAD(_FlakesColorMap,sampler_FlakesColorMap,id,ddx(id),ddy(id)).rgb,0.0);
                s.flakeNormal=SlikNormalize(t*(id.x*_FlakesRange)+b*(id.y*_FlakesRange)+n,n);
                float fv=dot(ddx(s.flakeNormal),ddx(s.flakeNormal))+dot(ddy(s.flakeNormal),ddy(s.flakeNormal));
                // Bound filtering to retain distinct flakes, not replace glitter with a flat sheen.
                s.flakeRoughness0=SlikFilterRoughness(saturate(_FlakesRoungness0),fv,_FlakesAA,0.0000064*max(_FlakesAA,0.0));
                s.flakeRoughness1=SlikFilterRoughness(saturate(_FlakesRoungness1),fv,_FlakesAA,0.0000064*max(_FlakesAA,0.0));
            #endif
            return s;
        }
        float3 SlikFresnel(float3 f0,float voH)
        {
            float x=1.0-saturate(voH),x2=x*x,fc=x2*x2*x;
            return saturate(50.0*f0.g)*fc+(1.0-fc)*f0;
        }
        float SlikD(float roughness,float noH)
        {
            float a=roughness*roughness,a2=a*a;
            float d=max(1.0-noH*noH,0.0)+noH*noH*a2;
            return a2/max(PI*d*d,1e-20);
        }
        float SlikVisibility(float r,float noV,float noL)
        {
            float a=r*r;
            return 0.5/max(noL*(noV*(1.0-a)+a)+noV*(noL*(1.0-a)+a),1e-7);
        }
        float SlikViewVariance(SlikSurface s,float3 h,float halfLength)
        {
            float3 hx=(s.viewDx-h*dot(h,s.viewDx))/max(halfLength,1e-4);
            float3 hy=(s.viewDy-h*dot(h,s.viewDy))/max(halfLength,1e-4);
            return dot(hx,hx)+dot(hy,hy);
        }
        float3 SlikDirect(SlikSurface s,Light light)
        {
            float attenuation=light.distanceAttenuation*light.shadowAttenuation;
            if(attenuation<=0)return 0;
            float3 halfVector=s.view+light.direction,h=SlikNormalize(halfVector,s.normal);
            float variance=SlikViewVariance(s,h,length(halfVector));
            float noL=saturate(dot(s.normal,light.direction));
            float noV=saturate(abs(dot(s.normal,s.view))+1e-5),noH=saturate(dot(s.normal,h));
            float roughness=SlikFilterRoughness(s.roughness,variance,_SpecularAA,0.18);
            float alpha=roughness*roughness,aniso=clamp(_Anisotropy,-0.99,0.99);
            float ax=max(alpha*(1.0+aniso),0.001),ay=max(alpha*(1.0-aniso),0.001),a2=ax*ay;
            float3 hv=float3(ay*dot(s.tangent,h),ax*dot(s.bitangent,h),a2*noH);
            float ratio=a2/max(dot(hv,hv),1e-20);
            float d=INV_PI*a2*ratio*ratio;
            float visV=noL*length(float3(ax*dot(s.tangent,s.view),ay*dot(s.bitangent,s.view),noV));
            float visL=noV*length(float3(ax*dot(s.tangent,light.direction),ay*dot(s.bitangent,light.direction),noL));
            float3 color=(s.diffuse+PI*d*(0.5/max(visV+visL,1e-7))*SlikFresnel(s.f0,dot(s.view,h)))*noL;
            #if defined(_SLIK_FLAKES)
                float fnL=saturate(dot(s.flakeNormal,light.direction)),fnV=saturate(abs(dot(s.flakeNormal,s.view))+1e-5),fnH=saturate(dot(s.flakeNormal,h));
                float r0=SlikFilterRoughness(s.flakeRoughness0,variance,_FlakesAA,0.0000064*max(_FlakesAA,0.0));
                float r1=SlikFilterRoughness(s.flakeRoughness1,variance,_FlakesAA,0.0000064*max(_FlakesAA,0.0));
                float fd=lerp(SlikD(r0,fnH),SlikD(r1,fnH),0.15);
                float fv=SlikVisibility((r0+r1)*0.5,fnV,fnL);
                color+=PI*fnL*fd*fv*s.flakeColor;
            #endif
            // Base and flakes share exactly one light, cookie and shadow lookup.
            return color*light.color*attenuation;
        }
        float3 SlikMultiBounce(float3 color,float ao)
        {
            float3 a=2.0404*color-0.3324,b=-4.7951*color+0.6417,c=2.7552*color+0.6903;
            return max(ao,((ao*a+b)*ao+c)*ao);
        }
        float3 SlikIndirect(SlikSurface s,float3 positionWS,float3 bakedGI,float ao)
        {
            float noV=saturate(abs(dot(s.normal,s.view))+1e-5);
            float3 direction=_Anisotropy>=0?s.bitangent:s.tangent;
            float3 bent=s.view-direction*dot(s.view,direction);
            bent=SlikNormalize(lerp(s.normal,bent,saturate(abs(_Anisotropy))),s.normal);
            float3 reflection=reflect(-s.view,bent);
            float sn,cs;sincos(radians(_EnvRotation),sn,cs);
            reflection=float3(reflection.x*cs-reflection.z*sn,reflection.y,reflection.x*sn+reflection.z*cs);
            float roughness=max(s.roughness,saturate(_ReflectionRoughnessFloor));
            const float4 c0=float4(-1,-0.0275,-0.572,0.022),c1=float4(1,0.0425,1.04,-0.04);
            float4 r=roughness*c0+c1;
            float a004=min(r.x*r.x,exp2(-9.28*noV))*r.x+r.y;
            float2 ab=float2(-1.04,1.04)*a004+r.zw;ab.y*=saturate(50.0*s.f0.g);
            float specAO=saturate(pow(max(noV+ao,1e-5),s.roughness*s.roughness)-1.0+ao);
            return bakedGI*s.diffuse*SlikMultiBounce(s.diffuse,ao)
                +GlossyEnvironmentReflection(reflection,positionWS,roughness,1.0)*(s.f0*ab.x+ab.y)*SlikMultiBounce(s.f0,specAO);
        }

        SlikVaryings SlikVertex(SlikAttributes input)
        {
            SlikVaryings output = (SlikVaryings)0;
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
            Name "ForwardSlik"
            Tags { "LightMode"="UniversalForwardOnly" }
            HLSLPROGRAM
            #pragma target 4.5
            #pragma vertex SlikVertex
            #pragma fragment SlikFragment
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
            #pragma shader_feature_local_fragment _SLIK_NORMAL
            #pragma shader_feature_local_fragment _SLIK_HEIGHT
            #pragma shader_feature_local_fragment _SLIK_ROUGHNESS_MAP
            #pragma shader_feature_local_fragment _SLIK_METALLIC_MAP
            #pragma shader_feature_local_fragment _SLIK_FLAKES
            #pragma shader_feature_local_fragment _SLIK_ALPHA_MAP
            #pragma shader_feature_local_fragment _SLIK_ALPHA_CLIP
            half4 SlikFragment(SlikVaryings input, FRONT_FACE_TYPE face : FRONT_FACE_SEMANTIC) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy,unity_LODFade.x);
                #endif
                float coverage = SlikCoverage(input.uv,input.positionCS.xy);
                SlikClip(coverage);
                SlikSurface s = SlikPrepare(input,IS_FRONT_VFACE(face,1.0,-1.0));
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
                if (IsMatchingLightLayer(mainLight.layerMask,layers)) color += SlikDirect(s,mainLight);
                #if defined(_ADDITIONAL_LIGHTS)
                    uint pixelLightCount = GetAdditionalLightsCount();
                    #if USE_CLUSTERED_LIGHTING
                        for (uint lightIndex=0; lightIndex<min(_AdditionalLightsDirectionalCount,MAX_VISIBLE_LIGHTS); ++lightIndex)
                        {
                            Light light = GetAdditionalLight(lightIndex,input.positionWS,shadowMask);
                            if (IsMatchingLightLayer(light.layerMask,layers)) color += SlikDirect(s,light);
                        }
                    #endif
                    LIGHT_LOOP_BEGIN(pixelLightCount)
                        Light light = GetAdditionalLight(lightIndex,input.positionWS,shadowMask);
                        if (IsMatchingLightLayer(light.layerMask,layers)) color += SlikDirect(s,light);
                    LIGHT_LOOP_END
                #endif
                #if defined(_ADDITIONAL_LIGHTS_VERTEX)
                    color += input.fogAndVertexLight.yzw*s.diffuse;
                #endif
                float ao = 1.0;
                #if defined(_SCREEN_SPACE_OCCLUSION)
                    AmbientOcclusionFactor factors = GetScreenSpaceAmbientOcclusion(inputData.normalizedScreenSpaceUV);
                    ao = lerp(1.0,factors.indirectAmbientOcclusion,saturate(_AOintensity));
                #endif
                color += SlikIndirect(s,input.positionWS,inputData.bakedGI,ao);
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
            #pragma vertex SlikShadowVertex
            #pragma fragment SlikShadowFragment
            #pragma multi_compile_instancing
            #pragma multi_compile _ LOD_FADE_CROSSFADE
            #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW
            #pragma shader_feature_local_fragment _SLIK_ALPHA_MAP
            #pragma shader_feature_local_fragment _SLIK_ALPHA_CLIP
            float3 _LightDirection, _LightPosition;
            struct SlikShadowVaryings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };
            SlikShadowVaryings SlikShadowVertex(SlikAttributes input)
            {
                SlikShadowVaryings output=(SlikShadowVaryings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_TRANSFER_INSTANCE_ID(input,output);
                float3 p=TransformObjectToWorld(input.positionOS.xyz);
                float3 n=TransformObjectToWorldNormal(input.normalOS);
                #if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
                    float3 l=SlikNormalize(_LightPosition-p,float3(0,1,0));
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
            half4 SlikShadowFragment(SlikShadowVaryings input) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy,unity_LODFade.x);
                #endif
                SlikClip(SlikCoverage(input.uv,input.positionCS.xy));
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
            #pragma vertex SlikVertex
            #pragma fragment SlikDepthFragment
            #pragma multi_compile_instancing
            #pragma multi_compile _ LOD_FADE_CROSSFADE
            #pragma shader_feature_local_fragment _SLIK_ALPHA_MAP
            #pragma shader_feature_local_fragment _SLIK_ALPHA_CLIP
            half4 SlikDepthFragment(SlikVaryings input) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy,unity_LODFade.x);
                #endif
                SlikClip(SlikCoverage(input.uv,input.positionCS.xy));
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
            #pragma vertex SlikVertex
            #pragma fragment SlikNormalsFragment
            #pragma multi_compile_instancing
            #pragma multi_compile _ LOD_FADE_CROSSFADE
            #pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
            #pragma shader_feature_local_fragment _SLIK_NORMAL
            #pragma shader_feature_local_fragment _SLIK_HEIGHT
            #pragma shader_feature_local_fragment _SLIK_ALPHA_MAP
            #pragma shader_feature_local_fragment _SLIK_ALPHA_CLIP
            half4 SlikNormalsFragment(SlikVaryings input, FRONT_FACE_TYPE face : FRONT_FACE_SEMANTIC) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                #if defined(LOD_FADE_CROSSFADE)
                    LODDitheringTransition((uint2)input.positionCS.xy,unity_LODFade.x);
                #endif
                SlikClip(SlikCoverage(input.uv,input.positionCS.xy));
                float3 n = SlikPrepare(input,IS_FRONT_VFACE(face,1.0,-1.0)).normal;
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
            #pragma vertex SlikMetaVertex
            #pragma fragment SlikMetaFragment
            #pragma shader_feature EDITOR_VISUALIZATION
            #pragma shader_feature_local_fragment _SLIK_METALLIC_MAP
            #pragma shader_feature_local_fragment _SLIK_ALPHA_MAP
            #pragma shader_feature_local_fragment _SLIK_ALPHA_CLIP
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/MetaInput.hlsl"
            struct SlikMetaVaryings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                #if defined(EDITOR_VISUALIZATION)
                    float2 vizUV : TEXCOORD1;
                    float4 lightCoord : TEXCOORD2;
                #endif
            };
            SlikMetaVaryings SlikMetaVertex(SlikAttributes input)
            {
                SlikMetaVaryings output = (SlikMetaVaryings)0;
                output.positionCS = UnityMetaVertexPosition(input.positionOS.xyz,input.lightmapUV,input.dynamicLightmapUV);
                output.uv = input.uv;
                #if defined(EDITOR_VISUALIZATION)
                    UnityEditorVizData(input.positionOS.xyz,input.uv,input.lightmapUV,input.dynamicLightmapUV,output.vizUV,output.lightCoord);
                #endif
                return output;
            }
            half4 SlikMetaFragment(SlikMetaVaryings input) : SV_Target
            {
                // Coverage in baking is UV based; never bake the camera's Bayer pattern or scene color.
                float coverage = saturate(_Alpha);
                #if defined(_SLIK_ALPHA_MAP)
                    coverage = saturate(SAMPLE_TEXTURE2D(_AlphaMap,sampler_AlphaMap,input.uv*_AlphaMap_ST.xy+_AlphaMap_ST.zw).r*_Alpha);
                #endif
                SlikClip(coverage);
                float metallic = _Metallic;
                #if defined(_SLIK_METALLIC_MAP)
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
