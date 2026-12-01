Shader "Hidden/FurDistance/Diagnostic"
{
    Properties
    {
        _Color ("Main Color", Color) = (1, 1, 1, 1)
        _OcclusionColor ("OcclusionColor", Color) = (0, 0, 0, 1)
        _LightFilter ("平行光毛发穿透", Range(-0.5, 0.5)) = 0.0
        _DitherClip ("Ditherclip", Range(0.01, 2.0)) = 0.0
        _Specular ("Specular", Range(0, 5)) = 1.0
        _SpecExp ("SpecularEXP: XY=宽度;ZW=偏移", Vector) = (1, 1, 1, 1)
        _SPColor1 ("[主高光颜色]Hair Spec Color Primary", Color) = (0.5, 0.5, 0.5, 1)
        _SPColor2 ("[次高光颜色]Hair Spec Color Seconary", Color) = (0.5, 0.5, 0.5, 1)
        _MainTex ("Main Tex", 2D) = "white" { }
        _FurMaskTex ("FurMask", 2D) = "white" { }
        _FurMadkpow("_FurMadkpow",float) = 1
        _Furnoise ("Noise Map", 2D) = "white" { }
        _FlowMap ("FlowMap", 2D) = "gray" { }
        _UVoffset ("UV偏移：XY=UV偏移;ZW=UV扰动", Vector) = (0, 0, 0.2, 0.2)
        _FurLength ("Fur Length", Range(0, 1)) = 0.3
        _FurAlphaReduce ("Fur Alpha Reduce", Range(0, 3)) = 1.0
        _FurnoiseScale ("Fur Noise Scale", Range(0.0, 1.0)) = 1.0
        _ForceGlobal ("Fur Gravity", vector) = (1, 1, 1, 1)
        _GravityStrength("Gravity Strength", Range(0,1)) = 0.25
        _FurFlowLength ("FurFlow Strength", Range(0, 2)) = 1
        _SidePower ("Rim Strength", Range(0, 5)) = 1.0
        _WobbleX("WobbleX", Float) = 0
        _WobbleZ("WobbleZ", Float) = 0
        //_Offset("Offset", Float) = 6
        [HideInInspector] _DistanceFixedLod ("Fixed noise LOD", Float) = 0
        [HideInInspector] _DistanceAlphaOnly ("Alpha diagnostic", Float) = 0
        //FURSTEP ("FURSTEP", Range(0,1)) =0.1
        
		
    }
    SubShader
    {
        Tags
        {
            "RenderType"="Transparent" "Queue" ="Transparent" "RenderPipeline" = "UniversalPipeline" "IgnoreProjector" = "True" "ShaderModel"="3.0"
        }
        ZWrite On
        Blend SrcAlpha OneMinusSrcAlpha
        Pass
        {
            HLSLPROGRAM
            #pragma target 3.0
            #pragma multi_compile_instancing
            #pragma vertex vert_step_instance
            #pragma fragment frag_step_instance

            // Universal Pipeline keywords
            // -------------------------------------
            //#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Assets/Art/Fur/KPCore.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            UNITY_INSTANCING_BUFFER_START(Props)
            UNITY_DEFINE_INSTANCED_PROP(half, _Offset)
            UNITY_INSTANCING_BUFFER_END(Props)

            CBUFFER_START(UnityPerMaterial)
            half4 _Color;
            half4 _OcclusionColor;
            half _Specular;
            float4 _MainTex_ST;
            float4 _Furnoise_ST;
            //////FurSettings
            half _FurLength;
            half _FurAlphaReduce;
            half _FurnoiseScale;
            half _LightFilter;
            //////Fur Direction
            float4 _ForceGlobal;
            half _SidePower;
            half _FurFlowLength;
            half    _DitherClip;
            float4 _UVoffset;
            float4 _SpecExp;
            half4 _SPColor1;
            half4 _SPColor2;
            half _WobbleX, _WobbleZ;
            half _GravityStrength;
            half _FurMadkpow;
            half _DistanceFixedLod, _DistanceAlphaOnly;
            CBUFFER_END

            //////Texture
            TEXTURE2D(_MainTex);
            SAMPLER(sampler_MainTex);
            TEXTURE2D(_FurMaskTex);
            SAMPLER(sampler_FurMaskTex);
            TEXTURE2D(_FlowMap);
            SAMPLER(sampler_FlowMap);
            TEXTURE2D(_Furnoise);
            SAMPLER(sampler_Furnoise);


            float StrandSpecular(half3 T, half3 V, half3 L, half exponent)
            {
                float3 H = normalize(L + V);
                float dotTH = dot(T, H);
                float sinTH = sqrt(1 - dotTH * dotTH);
                float dirAtten = smoothstep(-1, 0, dotTH);
                return clamp(dirAtten * pow(sinTH, exponent),0.0,1.0);
            }

            half3 DriectLight(Light light, half3 normalWS, half3 albedo, half3 inputSpecular, half3 noise,
                              float FURSTEP)
            {
                half3 NdL = saturate(dot(normalWS,light.direction));
                half3 diffuse = albedo;
                diffuse *= (saturate(NdL + _LightFilter + FURSTEP) * light.distanceAttenuation * light.shadowAttenuation) ;
                half3 specular = inputSpecular * noise * noise * _Specular;
                return (diffuse + specular) * light.color;
            }
            half3 CalcRimBackColorFur(float3 lightDir,float3 viewDir,float3 worldNormal ,float FresnelFactor,float FURSTEP)
            {
	            float ndv = dot(worldNormal.xyz, viewDir.xyz);
	            ndv = (-ndv) + 1.0;
	            ndv = clamp(ndv + _LightFilter + FURSTEP, 0.0, 1.0);
	            float3 backDir = normalize(_BackPos );
	            float3 backColor = _BackColor.rgb*_BackIntensity;
	            half NdHb = clamp(dot(worldNormal, backDir),0,1);

	            float rim = pow(ndv,max(1,FresnelFactor));

	            return saturate( NdHb*rim*backColor);
            }

            struct Attributes
            {
                float4 vertex: POSITION;
                float3 normal: NORMAL;
                float4 tangent: TANGENT;
                float2 texcoord: TEXCOORD0;
  
                UNITY_VERTEX_INPUT_INSTANCE_ID
                UNITY_VERTEX_OUTPUT_STEREO
            };

            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float3 positionWS : TEXCOORD0;
                float3 normalWS : TEXCOORD1;
                float3 tangentWS : TEXCOORD2;
                float4 uv : TEXCOORD3;
                half4 diff : TEXCOORD4;
                half4 specular : TEXCOORD5;
                float fogCoord : TEXCOORD6;
	            float4 shadowCoord  : TEXCOORD7;
                UNITY_VERTEX_INPUT_INSTANCE_ID
                UNITY_VERTEX_OUTPUT_STEREO
            };

            Varyings vert_step_instance(Attributes input)
            {
                Varyings output = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_TRANSFER_INSTANCE_ID(input, output);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

                float FURSTEP = UNITY_ACCESS_INSTANCED_PROP(Props, _Offset);

                float3 p = input.vertex.xyz + input.normal * FURSTEP * _FurLength;
                half3 forceWorld = _ForceGlobal.xyz + half3(_WobbleX, 0, _WobbleZ) * FURSTEP * FURSTEP;
                half3 forceObj = TransformWorldToObject(forceWorld);

                p += clamp(forceObj, -1, 1) * FURSTEP * FURSTEP * _FurLength;


                half3 direction = _ForceGlobal * _GravityStrength + input.normal * (1 - _GravityStrength); 
                      direction = lerp(input.normal, direction, FURSTEP);
                float3 p2 = input.vertex.xyz + direction * _FurLength * FURSTEP;

                output.positionCS = TransformObjectToHClip(p2);
                output.normalWS = TransformObjectToWorldNormal(input.normal);
                output.positionWS = TransformObjectToWorld(input.vertex.xyz);

                float2 uvoffset = _UVoffset.xy * FURSTEP * 0.1;
                output.uv.xy = TRANSFORM_TEX(input.texcoord, _MainTex);
                output.uv.zw = TRANSFORM_TEX(input.texcoord, _Furnoise) + uvoffset;

                //SH
                half Occlusion = FURSTEP * FURSTEP; //伽马转线性最精简版
                Occlusion += 0.04;
                half3 SH = SampleSH(output.normalWS);
                half3 SHL = lerp(_OcclusionColor.xyz * SH, SH, Occlusion);
                //rim
                float3 ViewDirWS = SafeNormalize(GetWorldSpaceViewDir(output.positionWS));//normalize(_WorldSpaceCameraPos.xyz - output.positionWS);
                half rim = 1.0 - saturate(dot(ViewDirWS, output.normalWS));
                half rimColor = _SidePower * rim * Occlusion;
                rimColor *= rimColor; // fresnel-pow
                //specular
                half3 tangentWS = TransformObjectToWorldDir(input.tangent.xyz);
                half3 biWorldNormal = cross(output.normalWS, tangentWS) * input.tangent.w * GetOddNegativeScale();
                float2 flow = SAMPLE_TEXTURE2D_LOD(_FlowMap, sampler_FlowMap, output.uv.xy, 0).rg;
                flow = (flow - 0.5) * 2;
                biWorldNormal += (flow.x * tangentWS + flow.y * biWorldNormal) * 3;
                biWorldNormal = normalize(biWorldNormal);

                float3 L = normalize(_MainLightPosition.xyz);
                float3 V = normalize(_WorldSpaceCameraPos.xyz - output.positionWS);
                half3 T1 = normalize(_SpecExp.z * output.normalWS + biWorldNormal);
                half3 T2 = normalize(_SpecExp.w * output.normalWS + biWorldNormal);
                half Spec1 = StrandSpecular(T1, V, L, _SpecExp.x) * FURSTEP;
                half SPec2 = StrandSpecular(T2, V, L, _SpecExp.y) * FURSTEP;

                output.specular = Spec1 * _SPColor1 + SPec2 * _SPColor2;
                output.specular.a = 1;
                SHL += rimColor * SH;
                output.diff.rgb = SHL;
                output.diff.a = 1;
                output.shadowCoord = TransformWorldToShadowCoord(output.positionWS);

                return output;
            }

            half4 frag_step_instance(Varyings input): SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                float FURSTEP = UNITY_ACCESS_INSTANCED_PROP(Props, _Offset);

                Light MainLight = GetMainLight();
                float3 ViewDirWS = normalize(_WorldSpaceCameraPos.xyz - input.positionWS);
                float3 normalWS = normalize(input.normalWS);

                half3 albedoMap = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, input.uv.xy).rgb * _Color.rgb;

                float2 flowmap = SAMPLE_TEXTURE2D(_FlowMap, sampler_FlowMap, input.uv.xy).rg;
                flowmap = (flowmap - 0.5) * 2 * _FurFlowLength * 100;
                float2 uvoffset = input.uv.zw + flowmap * FURSTEP * 0.1;
                
                half3 noise;
                if (_DistanceFixedLod > 0.5)
                    noise = SAMPLE_TEXTURE2D_LOD(_Furnoise, sampler_Furnoise, uvoffset * _FurnoiseScale, 0).rgb;
                else noise = SAMPLE_TEXTURE2D(_Furnoise, sampler_Furnoise, uvoffset * _FurnoiseScale).rgb;
                half mask = pow(_FurMadkpow, SAMPLE_TEXTURE2D(_FurMaskTex, sampler_FurMaskTex, input.uv.xy).r);
                half3 color = input.diff.xyz * albedoMap;
                //half3 color = ambient;

                half3 color2 = albedoMap;

                color += DriectLight(MainLight, normalWS, albedoMap, input.specular.rgb, noise, FURSTEP);
                color += CalcRimBackColorFur(MainLight.direction,ViewDirWS,normalWS,_SidePower*PI*2,FURSTEP);

                half alpha = saturate(clamp(mask * noise.r - (FURSTEP * FURSTEP) * _FurAlphaReduce, 0, 1));
                //half alpha = saturate(noise - (FURSTEP * FURSTEP));
                
                if (_DistanceAlphaOnly > 0.5) return half4(0.5, 0.5, 0.5, alpha);
                return half4(color, alpha);
            }
            ENDHLSL

        }
    }
}