
Shader "Unlit_SH_Cloth"
{
	Properties
	{
		_BaseTex("Base Tex", 2D) = "white"{}
		_baseColorIntensity("_baseColorIntensity",Float) = 1
		_ToonTex("_ToonTex", 2D) = "white"{}
		_EmissionTex("_EmissionTex", 2D) = "white"{}
		_Emissionintensity("_Emissionintensity",Float) = 1
		_RampTex("_RampTex", 2D) = "white"{}
		_ilm("_ilm", 2D) = "white"{}
		_MetalTex("_MetalTex", 2D) = "white"{}
		_OnLineTex("_OnLineTex", 2D) = "white"{}
		_AdditionalTex("_AdditionalTex", 2D) = "white"{}
		_AmbientColor("_AmbientColor", Color) = (1,1,1,1)
		_DiffuseColor("_DiffuseColor", Color) = (1,1,1,1)
		_ShadowColor("_ShadowColor", Color) =(1,1,1,1)
		_BaseTexFac("_BaseTexFac",Float) = 1
		_ToonTexFac("_ToonTexFac",Float) = 1
		_SphereTexFac("_SphereTexFac",Float) = 1
		_SphereMulAdd("_SphereMulAdd",Float) = 1
		_SpecExpon("_SpecExpon",Float) = 50
		_KsMetallic("_KsMetallic",Range(0,1)) = 1
		_rimOffset("_rimOffset",Float) = 1
		_RimX("_RimX",Float) = 1
		_Threshold("Threshold", Range(0, 1)) = 0
		_Rimintensity("_Rimintensity",Float) = 1
		_RimColor("_RimColor", Color) = (1,1,1,1)
		_SphereTex("_SphereTex", 2D) = "white"{}
		
		
		
		_RampMapRow0("RampMapRow0", Range(1,5)) = 1
        _RampMapRow1("RampMapRow1", Range(1,5)) = 4
        _RampMapRow2("RampMapRow2", Range(1,5)) = 3
        _RampMapRow3("RampMapRow3", Range(1,5)) = 5
        _RampMapRow4("RampMapRow4", Range(1,5)) = 2
		
		_OutlineWidth("_OutlineWidth",range(0.0,0.01))= 0.01
		_Outlineintensity("Outline intensity", Range(0, 1)) = 0
		
		

	}

	SubShader
	{
		LOD 0
		
		Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" "Queue"="Geometry" }
		
		Pass
		{
			
			Name "Forward"
			Tags { "LightMode"="UniversalForward" }
			
			Blend One Zero, One Zero
			Cull OFF
			ZWrite On
			ZTest LEqual
			Offset 0 , 0
			ColorMask RGBA
			
			HLSLPROGRAM
			
			#pragma multi_compile_instancing
			
			#pragma vertex vert
			#pragma fragment frag

			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/UnityInstancing.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"

			#define REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR

			#pragma multi_compile _ _MAIN_LIGHT_SHADOWS
			#pragma multi_compile _ _MAIN_LIGHT_SHADOWS_CASCADE
			#pragma multi_compile _ _SHADOWS_SOFT
			#pragma multi_compile _ DIRLIGHTMAP_COMBINED
			#pragma multi_compile _ LIGHTMAP_ON
			#pragma multi_compile _ _MIXED_LIGHTING_SUBTRACTIVE


			struct VertexInput
        {
            float4 vertex     : POSITION;
            float2 texcoord   : TEXCOORD0;
            float3 normal     : NORMAL;
            float4 tangent     : TANGENT;
            float4 vertexColor  : COLOR;
        	
        };
        //几何阶段结构体声明
        struct VertexOutput
        {
            float4 positionCS     : SV_POSITION;
            float2 uv          : TEXCOORD0;
            float3 positionWS     : TEXCOORD1;
        	float4 shadowCoord : TEXCOORD2;
            float3 tangentWS : TEXCOORD3;
			float3 normalWS : TEXCOORD4;
			float3 bitangentWS : TEXCOORD5;
        	float3 positionVS : TEXCOORD6;
            float4 positionNDC : TEXCOORD7;
        	float4 texcoord4 : TEXCOORD8;
        	float4 vertex : TEXCOORD9;
        };

			 //URP中变量需在改框架下声明以持久化内存
	        CBUFFER_START(UnityPerMaterial)
	        float _OutlineWidth, _Metallic, _KsMetallic, _Threshold, _Rimintensity, _Outlineintensity, _RimX, _BaseTexFac,
			_ToonTexFac, _SphereTexFac, _SphereMulAdd, _SpecExpon, _Alpha, _rimOffset, _baseColorIntensity, _Emissionintensity;
	        half4 _OutlineColor, _GrayColor_skin, _DarkColor_skin, _GrayColor_cloth,_DarkColor_cloth, _RimColor, _AmbientColor, _DiffuseColor, _ShadowColor;
			float _RampMapRow0;
	        float _RampMapRow1;
	        float _RampMapRow2;
	        float _RampMapRow3;
	        float _RampMapRow4;
			
	        CBUFFER_END
	        //纹理与采样器类型使用URP宏另外声明
	        TEXTURE2D (_BaseTex);
	        SAMPLER(sampler_BaseTex);
	        TEXTURE2D (_AdditionalTex);
	        SAMPLER(sampler_AdditionalTex);
			TEXTURE2D (_ilm);
	        SAMPLER(sampler_ilm);
			TEXTURE2D (_ToonTex);
	        SAMPLER(sampler_ToonTex);
			TEXTURE2D (_NormalTex);
	        SAMPLER(sampler_NormalTex);
			TEXTURE2D (_RampTex);
	        SAMPLER(sampler_RampTex);
			TEXTURE2D (_SphereTex);
	        SAMPLER(sampler_SphereTex);
			TEXTURE2D (_MetalTex);
	        SAMPLER(sampler_MetalTex);
			TEXTURE2D (_EmissionTex);
	        SAMPLER(sampler_EmissionTex);
			
			uniform float4 _CameraDepthTexture_TexelSize;

			float4 TransformHClipToViewPortPos(float4 positionCS)
			 {
			     float4 o = positionCS * 0.5f;
			     o.xy = float2(o.x, o.y * _ProjectionParams.x) + o.w;
			     o.zw = positionCS.zw;
			     return o / o.w;
			 }

			VertexOutput vert ( VertexInput v  )
			{
				VertexOutput o = (VertexOutput)0;
				UNITY_SETUP_INSTANCE_ID(v);
				UNITY_TRANSFER_INSTANCE_ID(v, o);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);

				VertexPositionInputs vertexInput = GetVertexPositionInputs(v.vertex.xyz);
        	    VertexNormalInputs vertexNomalInput = GetVertexNormalInputs(v.normal, v.tangent);
        	    o.uv = v.texcoord;
				o.tangentWS = vertexNomalInput.tangentWS;
				o.normalWS = vertexNomalInput.normalWS;
				o.bitangentWS = vertexNomalInput.bitangentWS;
        	    o.positionWS = vertexInput.positionWS;
        	    o.positionVS = vertexInput.positionVS;
                o.positionCS = vertexInput.positionCS;
                o.positionNDC = vertexInput.positionNDC;
        	    o.vertex = v.vertex;

        	    float3 objectToViewPos = TransformWorldToView(TransformObjectToWorld(v.vertex.xyz));
				float eyeDepth = -objectToViewPos.z;
				o.texcoord4.x = eyeDepth;
				o.texcoord4.yzw = 0;

        	    #if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
				//o.shadowCoord = GetShadowCoord( vertexInput );
        	    o.shadowCoord = TransformWorldToShadowCoord(vertexInput.positionWS);
				#endif
				return o;
			}

			

			half4 frag ( VertexOutput IN  ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID( IN );
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( IN );
                float4 ShadowCoords = float4( 0, 0, 0, 0 );
					#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
						ShadowCoords = IN.shadowCoord;
					#elif defined(MAIN_LIGHT_CALCULATE_SHADOWS)
						ShadowCoords = TransformWorldToShadowCoord( WorldPosition );
					#endif
				Light light = GetMainLight(IN.shadowCoord);
			
				float4 normalMap = SAMPLE_TEXTURE2D(_NormalTex, sampler_NormalTex, IN.uv);
                float3 normalTS = float3(normalMap.ag *2-1,0);
                normalTS.z = sqrt(1-dot(normalTS.xy, normalTS.xy));
                float3 N = normalize(mul(normalTS, float3x3(IN.tangentWS, IN.bitangentWS, IN.normalWS)));
                float3 V = normalize(mul((float3x3)UNITY_MATRIX_I_V, IN.positionVS * (-1)));
                float3 L = normalize(light.direction);
                float3 H = normalize(L + V);

				float NoL = dot(IN.normalWS, L);
                float NoH = dot(IN.normalWS, H);
                float NoV = dot(IN.normalWS, V);
				float3 bakedGI34_g1 = SampleSH(IN.normalWS);
				MixRealtimeAndBakedGI(light, IN.normalWS, bakedGI34_g1, half4(0,0,0,0));

				//matcap
                float3 normalVS = normalize(mul((float3x3)UNITY_MATRIX_V, IN.normalWS));
                float2 matcapUV= normalVS.xy * 0.5 + 0.5;

				float4 baseTex = SAMPLE_TEXTURE2D(_BaseTex, sampler_BaseTex, IN.uv);
				float4 toonTex = SAMPLE_TEXTURE2D(_ToonTex, sampler_ToonTex, matcapUV);
				float4 sphereTex = SAMPLE_TEXTURE2D(_SphereTex, sampler_SphereTex, matcapUV);
				float4 EmissionTex = SAMPLE_TEXTURE2D(_EmissionTex, sampler_EmissionTex, IN.uv);
				

				float3 baseColor = _AmbientColor ;
                baseColor = saturate(lerp(baseColor, baseColor + _DiffuseColor.rgb, 0.6));
                baseColor = lerp(baseColor, baseColor * baseTex.rgb, _BaseTexFac);
                baseColor = lerp(baseColor, baseColor * toonTex.rgb, _ToonTexFac);
                baseColor = lerp(lerp(baseColor,baseColor * sphereTex.rgb, _SphereTexFac), lerp(baseColor, baseColor + sphereTex.rgb, _SphereTexFac), _SphereMulAdd) * _baseColorIntensity;

				float4 ilm = SAMPLE_TEXTURE2D(_ilm, sampler_ilm, IN.uv);

				float matEnnm0 = 0.0;
                float matEnnm1 = 0.3;
                float matEnnm2 = 0.5;
                float matEnnm3 = 0.7;
                float matEnnm4 = 1.0;

                float ramp0 = _RampMapRow0/10.0 - 0.05;
                float ramp1 = _RampMapRow1/10.0 - 0.05;
                float ramp2 = _RampMapRow2/10.0 - 0.05;
                float ramp3 = _RampMapRow3/10.0 - 0.05;
                float ramp4 = _RampMapRow4/10.0 - 0.05;

				float dayRampV = lerp(ramp4, ramp3, step(ilm.a, (matEnnm3 + matEnnm4)/2));
                dayRampV = lerp(dayRampV, ramp2, step(ilm.a, (matEnnm2 + matEnnm3)/2));
                dayRampV = lerp(dayRampV, ramp1, step(ilm.a, (matEnnm1 + matEnnm2)/2));
                dayRampV = lerp(dayRampV, ramp0, step(ilm.a, (matEnnm0 + matEnnm1)/2));
                float ninghtRampV = dayRampV + 0.5;
                float lambert = max(0, NoL);
                float halflambert = pow(lambert * 0.5 + 0.5, 2);
                float lambertStep = smoothstep(0.423, 0.45, halflambert);
                float rampClampMin = 0.003;
                float rampClampMax = 0.997;

                float rampGrayU = clamp(smoothstep(0.2, 0.4, halflambert), rampClampMin, rampClampMax);
                float2 rampGrayDayUV = float2(rampGrayU, 1 - dayRampV);
                float2 rampGrayNightUV = float2(rampGrayU, 1 - ninghtRampV);


                float rampDarkU = rampClampMin;
                float2 rampDarkDayUV = float2(rampDarkU,1 - dayRampV);
                float2 rampDarkNightUV = float2(rampDarkU,1 - dayRampV);

                float isDay = (L.y + 1)/2;
                float3 rampGrayColor = lerp(SAMPLE_TEXTURE2D(_RampTex, sampler_RampTex, rampGrayNightUV).rgb, SAMPLE_TEXTURE2D(_RampTex, sampler_RampTex, rampGrayDayUV).rgb, isDay);
                float3 rampDarkColor = lerp(SAMPLE_TEXTURE2D(_RampTex, sampler_RampTex,rampDarkNightUV).rgb, SAMPLE_TEXTURE2D(_RampTex, sampler_RampTex, rampDarkDayUV).rgb, isDay);

				float3 grayShadowColor = baseColor * rampGrayColor * _ShadowColor.rgb;
                float3 darkShadowColor = baseColor * rampDarkColor * _ShadowColor.rgb;

                float3 diffuse = 0;
                diffuse = lerp(grayShadowColor, baseColor, lambertStep);
                diffuse = lerp(darkShadowColor, diffuse, saturate(ilm.g * 2));
                diffuse = lerp(diffuse, baseColor, saturate(ilm.g - 0.5) * 2);

				float blinnPhong = step(0, NoL) * pow(max(0, NoH), _SpecExpon);
                float3 nonMetallicSpec = step(1.04 - blinnPhong, ilm.b) * ilm.r * _KsMetallic;
                float3 metallicSpec = blinnPhong * ilm.b * ( lambertStep * 0.8 + 0.2) * baseColor * _KsMetallic;

                float isMetal = step(0.95,ilm.r);
                float3 specular = lerp(nonMetallicSpec, metallicSpec, isMetal);
                float3 metallic = lerp(0, SAMPLE_TEXTURE2D(_MetalTex,sampler_MetalTex,matcapUV).r * baseColor, isMetal);

                float3 albedo = diffuse + specular + metallic;

				float alpha = _Alpha * baseTex.a * toonTex.a * sphereTex.a;

				// RIM1------------------------------------------------
				//float rimOffset = 20;
				 float rimThreshold = 0.03;
				 float rimStength = 0.6;
				 float rimMax = 0.3;
				 float2 screenUV = IN.positionNDC.xy/IN.positionNDC.w;
				
				 float rawDepth = SampleSceneDepth(screenUV);
				 float linearDepth = LinearEyeDepth(rawDepth, _ZBufferParams);
				 float2 screenOffset = float2(lerp(-1, 1, step(0, normalVS.x)) * _rimOffset / _ScreenParams.x / max(1, pow(linearDepth, 2)), 0);
				 float offsetDepth = SampleSceneDepth(screenUV + screenOffset);
				 float offsetLinearDepth = LinearEyeDepth(offsetDepth, _ZBufferParams);
				
				 float rim = saturate(offsetLinearDepth - linearDepth);
				 rim = step(rimThreshold, rim) * clamp(rim * rimStength, 0, rimMax) ;
				 float3 rimcolor = rim * _Rimintensity * _RimColor;
				
				 float fresnelPower = 2;
				 float fresnelClamp = 0.8;
				 float fresnel = 1 - saturate(NoV);
				 fresnel = pow(fresnel, fresnelPower);
				 fresnel = fresnel * fresnelClamp + (1 - fresnelClamp);

				float3 EmissionColor = light.color * EmissionTex.r * baseTex.rgb * _Emissionintensity;

				// RIM2------------------------------------------------
				// float3 samplePositionVS = mul( UNITY_MATRIX_IT_MV, IN.normalWS ).xyz;
				// float2 samplePositionVS_RimX = (float2(( (samplePositionVS.x).x + _RimX ) , samplePositionVS.y));
				// float3 samplePositionCS = mul( UNITY_MATRIX_MV, float4( IN.vertex.xyz, 1 ) ).xyz;
				// float3 RimOffset = (float3(( ( _rimOffset * samplePositionVS_RimX ) + samplePositionCS.xy ) , samplePositionCS.z));
				// float4 ScreenPos = ComputeScreenPos( mul( UNITY_MATRIX_P, float4(RimOffset , 1.0) ) );
				// ScreenPos = ScreenPos / ScreenPos.w;
				// ScreenPos.z = ScreenPos.z ;
				// float eyeDepthoffset = LinearEyeDepth(SHADERGRAPH_SAMPLE_SCENE_DEPTH( ScreenPos.xy ),_ZBufferParams);
				// float3 linearEyeOffsetDepth = FastSRGBToLinear( eyeDepthoffset );
				//
				// float eyeDepth = IN.texcoord4.x;
				// float3 linearEyeDepth = FastSRGBToLinear( eyeDepth );
				// float3 depthDiff = ( linearEyeOffsetDepth - linearEyeDepth );
				// float rimIntensity_Depth = step(_Threshold, depthDiff);
				// float3 rim = rimIntensity_Depth * light.color * _Rimintensity * _RimColor;
				//
				// float fresnelPower = 1;
				// float fresnelClamp = 0.8;
				// float fresnel = 1 - saturate(NoV);
				// fresnel = pow(fresnel, fresnelPower);
				// fresnel = fresnel * fresnelClamp + (1 - fresnelClamp);
				
				//albedo = 1 - (1 - rim) * (1 - albedo);
				// RIM2------------------------------------------------
				albedo = 1 - (1 - rimcolor * fresnel) * (1 - albedo);

				float3 Color = (  light.color * light.distanceAttenuation * float4( (albedo).rgb , 0.0 ) ).rgb + EmissionColor;

				//float3 Color = ( ( ( ( _MainLightColor * light.distanceAttenuation ) * max( NoL , 0.0 ) ) + float4( bakedGI34_g1 , 0.0 ) ) * float4( (baseTex).rgb , 0.0 ) ).rgb;
				//float Alpha = 1;


				return half4( Color, alpha );
			}

			ENDHLSL
		}
		
		//描边PASS1
		Pass
        {
        	Cull Front

            Name "Outline"
            Tags{ "LightMode" = "SRPDefaultUnlit" }
            HLSLPROGRAM
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            #pragma multi_compile_instancing
            #pragma vertex vert
			#pragma fragment frag

            CBUFFER_START(UnityPerMaterial)
	        float _OutlineWidth, _Metallic, _KsMetallic, _RimOffset, _Threshold, _Rimintensity, _Outlineintensity, _RimX;
	        half4 _OutlineColor, _GrayColor_skin, _DarkColor_skin, _GrayColor_cloth,_DarkColor_cloth, _RimColor;
	        CBUFFER_END
	        TEXTURE2D (_AdditionalTex);
	        SAMPLER(sampler_AdditionalTex);
	        TEXTURE2D (_OnLineTex);
	        SAMPLER(sampler_OnLineTex);

            //应用阶段结构体声明
            struct VertexInput
        {
            float4 vertex     : POSITION;
            float2 texcoord   : TEXCOORD0;
            float3 normal     : NORMAL;
            float4 tangent     : TANGENT;
            float4 vertexColor  : COLOR;
        	
        };
        //几何阶段结构体声明
        struct VertexOutput
        {
            float4 positionCS  : SV_POSITION;
            float2 uv          : TEXCOORD0;
           
        };

            VertexOutput vert (VertexInput v)
            {
                VertexOutput o = (VertexOutput)0;
				UNITY_SETUP_INSTANCE_ID(v);
				UNITY_TRANSFER_INSTANCE_ID(v, o);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);

                float outlineWidthMap= _AdditionalTex.SampleLevel(sampler_AdditionalTex,v.texcoord,0).r;
        	
                v.vertex.xyz += v.tangent.xyz *_OutlineWidth * outlineWidthMap.r * _Outlineintensity;
            	//v.vertex.xyz += v.tangent.xyz *_OutlineWidth  * _Outlineintensity;
                o.uv = v.texcoord;
                o.positionCS= TransformObjectToHClip(v.vertex.xyz);

                return o;
            }

	            float remap(float x,float t1,float t2,float s1,float s2)
	        {
	            return (x-t1) / (t2-t1) * (s2-s1) + s1;
	        }
            half4 frag(VertexOutput IN) : SV_Target
            {
            	
            	float4 OnLineTex = SAMPLE_TEXTURE2D(_OnLineTex, sampler_OnLineTex, IN.uv);
                half4 OutColor = OnLineTex ;

                return OutColor;
            }
            ENDHLSL
        }

		//描边PASS2
//		Pass
//        {
//            Name "Outline"
//            Tags{ "LightMode" = "SRPDefaultUnlit" }
//        	
//        	Cull Front
//            
//        	HLSLPROGRAM
//            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
//
//            #pragma multi_compile_instancing
//            #pragma vertex vert
//			#pragma fragment frag
//
//            
//
//	            //应用阶段结构体声明
//	            struct appdata
//	        {
//	            float4 vertex     : POSITION;
//	            float2 uv   : TEXCOORD0;
//	            float3 normal     : NORMAL;
//	            float4 tangent     : TANGENT;
//	            float4 Color  : COLOR0;
//        		
//	        };
//	        //几何阶段结构体声明
//	        struct v2f
//	        {
//	        	float2 uv          : TEXCOORD0;
//	            float4 positionCS  : SV_POSITION;
//	        	float fogCoord :TEXCOORD1;
//	            
//	           
//	        };
//        	CBUFFER_START(UnityPerMaterial)
//        	
//	        float4 _OutlineMapColor0;
//        	float4 _OutlineMapColor1;
//        	float4 _OutlineMapColor2;
//        	float4 _OutlineMapColor3;
//        	float4 _OutlineMapColor4;
//	        half4 _BaseTex_ST;
//        	float _OutlineWidth;
//	        CBUFFER_END
//	        TEXTURE2D (_BaseTex);
//	        SAMPLER(sampler_BaseTex);
//	        TEXTURE2D (_ILM);
//	        SAMPLER(sampler_ILM);
//
//        	
//
//            v2f vert (appdata v)
//            {
//                v2f o;
//				UNITY_SETUP_INSTANCE_ID(v);
//				UNITY_TRANSFER_INSTANCE_ID(v, o);
//				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
//
//                //VertexPositionInputs vertexInput = GetVertexPositionInputs(v.vertex.xyz + v.normal.xyz * _OutlineWidth);
//            	VertexPositionInputs vertexInput = GetVertexPositionInputs(v.vertex.xyz + v.tangent.xyz * _OutlineWidth);
//
//            	o.uv = TRANSFORM_TEX(v.uv, _BaseTex);
//            	o.positionCS = vertexInput.positionCS;
//            	o.fogCoord = ComputeFogFactor(vertexInput.positionCS.z);
//
//                return o;
//            }
//
//	  
//            half4 frag(v2f i, bool IsFacing :SV_IsFrontFace) : SV_Target
//            {
//            	
//            	float4 ilm = SAMPLE_TEXTURE2D(_ILM, sampler_ILM, i.uv);
//
//            	float matEnum0 = 0.0;
//            	float matEnum1 = 0.3;
//            	float matEnum2 = 0.5;
//            	float matEnum3 = 0.7;
//            	float matEnum4 = 1.0;
//
//            	float4 color = lerp(_OutlineMapColor4, _OutlineMapColor3, step(ilm.a, (matEnum3 + matEnum4)/2));
//            	color = lerp(color,_OutlineMapColor2, step(ilm.a, (matEnum2 + matEnum3)/2));
//            	color = lerp(color,_OutlineMapColor1, step(ilm.a, (matEnum1 + matEnum2)/2));
//            	color = lerp(color,_OutlineMapColor0, step(ilm.a, (matEnum0 + matEnum1)/2));
//
//            	float3 albedo = color.rgb;
//            	float4 col = float4(albedo, 1);
//
//                return col;
//            }
//            ENDHLSL
//        }
		

		
        Pass
        {
			
            Name "DepthNormals"
            Tags { "LightMode"="DepthNormalsOnly" }

			ZTest LEqual
			ZWrite On

        
			HLSLPROGRAM
			
			#pragma multi_compile_instancing
			
			#pragma vertex vert
			#pragma fragment frag
        
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

			struct VertexInput
			{
				float4 vertex : POSITION;
				float3 normal : NORMAL;
				
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct VertexOutput
			{
				float4 positionCS : SV_POSITION;
				float3 normalWS : TEXCOORD0;
				
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};
			
			VertexOutput vert(VertexInput v  )
			{
				VertexOutput o;

				float3 positionWS = TransformObjectToWorld( v.vertex.xyz );
				float3 normalWS = TransformObjectToWorldNormal(v.normal);

				o.positionCS = TransformWorldToHClip(positionWS);
				o.normalWS.xyz =  normalWS;

				return o;
			}

			half4 frag(VertexOutput IN ) : SV_TARGET
			{
				float3 normalWS = IN.normalWS;
				return half4(NormalizeNormalPerPixel(normalWS), 0.0);
			}
			ENDHLSL
        }
		
		
		Pass
		{
			
			Name "ShadowCaster"
			Tags { "LightMode"="ShadowCaster" }

			ZWrite On
			ZTest LEqual
			AlphaToMask Off
			ColorMask 0

			HLSLPROGRAM
			
			#pragma multi_compile_instancing
			#define ASE_SRP_VERSION 100801

			
			#pragma vertex vert
			#pragma fragment frag
#if ASE_SRP_VERSION >= 110000
			#pragma multi_compile _ _CASTING_PUNCTUAL_LIGHT_SHADOW
#endif
			#define SHADERPASS SHADERPASS_SHADOWCASTER

			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"

			

			struct VertexInput
			{
				float4 vertex : POSITION;
				float3 ase_normal : NORMAL;
				
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct VertexOutput
			{
				float4 clipPos : SV_POSITION;
				#if defined(ASE_NEEDS_FRAG_WORLD_POSITION)
				float3 worldPos : TEXCOORD0;
				#endif
				#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
				float4 shadowCoord : TEXCOORD1;
				#endif
				
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _Color0;
			#ifdef TESSELLATION_ON
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END
			

			
			float3 _LightDirection;
#if ASE_SRP_VERSION >= 110000 
			float3 _LightPosition;
#endif
			VertexOutput VertexFunction( VertexInput v )
			{
				VertexOutput o;
				UNITY_SETUP_INSTANCE_ID(v);
				UNITY_TRANSFER_INSTANCE_ID(v, o);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO( o );

				
				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = v.vertex.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif
				float3 vertexValue = defaultVertexValue;
				#ifdef ASE_ABSOLUTE_VERTEX_POS
					v.vertex.xyz = vertexValue;
				#else
					v.vertex.xyz += vertexValue;
				#endif

				v.ase_normal = v.ase_normal;

				float3 positionWS = TransformObjectToWorld( v.vertex.xyz );

				#if defined(ASE_NEEDS_FRAG_WORLD_POSITION)
				o.worldPos = positionWS;
				#endif

				float3 normalWS = TransformObjectToWorldDir( v.ase_normal );
#if ASE_SRP_VERSION >= 110000 
			#if _CASTING_PUNCTUAL_LIGHT_SHADOW
				float3 lightDirectionWS = normalize(_LightPosition - positionWS);
			#else
				float3 lightDirectionWS = _LightDirection;
			#endif
				float4 clipPos = TransformWorldToHClip(ApplyShadowBias(positionWS, normalWS, lightDirectionWS));
			#if UNITY_REVERSED_Z
				clipPos.z = min(clipPos.z, UNITY_NEAR_CLIP_VALUE);
			#else
				clipPos.z = max(clipPos.z, UNITY_NEAR_CLIP_VALUE);
			#endif
#else
				float4 clipPos = TransformWorldToHClip( ApplyShadowBias( positionWS, normalWS, _LightDirection ) );
				#if UNITY_REVERSED_Z
					clipPos.z = min(clipPos.z, clipPos.w * UNITY_NEAR_CLIP_VALUE);
				#else
					clipPos.z = max(clipPos.z, clipPos.w * UNITY_NEAR_CLIP_VALUE);
				#endif
#endif
				#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					VertexPositionInputs vertexInput = (VertexPositionInputs)0;
					vertexInput.positionWS = positionWS;
					vertexInput.positionCS = clipPos;
					o.shadowCoord = GetShadowCoord( vertexInput );
				#endif
				o.clipPos = clipPos;

				return o;
			}
			
			#if defined(TESSELLATION_ON)
			struct VertexControl
			{
				float4 vertex : INTERNALTESSPOS;
				float3 ase_normal : NORMAL;
				
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( VertexInput v )
			{
				VertexControl o;
				UNITY_SETUP_INSTANCE_ID(v);
				UNITY_TRANSFER_INSTANCE_ID(v, o);
				o.vertex = v.vertex;
				o.ase_normal = v.ase_normal;
				
				return o;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> v)
			{
				TessellationFactors o;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(v[0].vertex, v[1].vertex, v[2].vertex, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(v[0].vertex, v[1].vertex, v[2].vertex, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(v[0].vertex, v[1].vertex, v[2].vertex, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				o.edge[0] = tf.x; o.edge[1] = tf.y; o.edge[2] = tf.z; o.inside = tf.w;
				return o;
			}

			[domain("tri")]
			[partitioning("fractional_odd")]
			[outputtopology("triangle_cw")]
			[patchconstantfunc("TessellationFunction")]
			[outputcontrolpoints(3)]
			VertexControl HullFunction(InputPatch<VertexControl, 3> patch, uint id : SV_OutputControlPointID)
			{
			   return patch[id];
			}

			[domain("tri")]
			VertexOutput DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				VertexInput o = (VertexInput) 0;
				o.vertex = patch[0].vertex * bary.x + patch[1].vertex * bary.y + patch[2].vertex * bary.z;
				o.ase_normal = patch[0].ase_normal * bary.x + patch[1].ase_normal * bary.y + patch[2].ase_normal * bary.z;
				
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = o.vertex.xyz - patch[i].ase_normal * (dot(o.vertex.xyz, patch[i].ase_normal) - dot(patch[i].vertex.xyz, patch[i].ase_normal));
				float phongStrength = _TessPhongStrength;
				o.vertex.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * o.vertex.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], o);
				return VertexFunction(o);
			}
			#else
			VertexOutput vert ( VertexInput v )
			{
				return VertexFunction( v );
			}
			#endif

			half4 frag(VertexOutput IN  ) : SV_TARGET
			{
				UNITY_SETUP_INSTANCE_ID( IN );
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( IN );

				#if defined(ASE_NEEDS_FRAG_WORLD_POSITION)
				float3 WorldPosition = IN.worldPos;
				#endif
				float4 ShadowCoords = float4( 0, 0, 0, 0 );

				#if defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
						ShadowCoords = IN.shadowCoord;
					#elif defined(MAIN_LIGHT_CALCULATE_SHADOWS)
						ShadowCoords = TransformWorldToShadowCoord( WorldPosition );
					#endif
				#endif

				
				float Alpha = 1;
				float AlphaClipThreshold = 0.5;
				float AlphaClipThresholdShadow = 0.5;

				#ifdef _ALPHATEST_ON
					#ifdef _ALPHATEST_SHADOW_ON
						clip(Alpha - AlphaClipThresholdShadow);
					#else
						clip(Alpha - AlphaClipThreshold);
					#endif
				#endif

				#ifdef LOD_FADE_CROSSFADE
					LODDitheringTransition( IN.clipPos.xyz, unity_LODFade.x );
				#endif
				return 0;
			}

			ENDHLSL
		}



	}
	
}
