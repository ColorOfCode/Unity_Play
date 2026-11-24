
Shader "Unlit_SH_Face"
{
	Properties
	{
		_BaseTex("Base Tex", 2D) = "white"{}
		_baseColor("baseColor", Color) = (1,1,1,1)
		_LightMap("LightMap", 2D) = "white"{}
		_ShadowMap("ShadowMap", 2D) = "white"{}
		_OnLineTex("_OnLineTex", 2D) = "white"{}
		_AdditionalTex("_AdditionalTex", 2D) = "white"{}
		_RampTex("_RampTex", 2D) = "white"{}
		_RampRow("_RampRow", Float) = 1
		_ForwardVector("Forward Vector",Vector) = (0,0,1,0)
		_RightVector("Right Vector",Vector) = (1,0,0,0)
		
		_ShadowColor("_ShadowColor", Color) = ( 1, 1, 1, 1)
		_FaceShadowOffset("_FaceShadowOffset", Float) = 1
		_FaceShadowMapPow("_FaceShadowMapPow", Float) = 1
		
		_OutlineOffset("_OutlineOffset", Float) = 0.001
		_OutlineColor("_OutlineColor", Color) = (0,0,0.0)
		_OutlineWidth("Outline Width",range(0.0,0.01))= 0.01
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
            float _FaceShadowOffset, _FaceShadowMapPow , _RampRow;
			float4 _ShadowColor,_ForwardVector, _RightVector, _baseColor;
			
	        // float _OutlineWidth, _Metallic, _KsMetallic, _RimOffset, _Threshold, _Rimintensity, _Outlineintensity, _RimX;
	        // half4 _OutlineColor, _GrayColor_skin, _DarkColor_skin, _GrayColor_cloth,_DarkColor_cloth, _RimColor;
	        CBUFFER_END
	        //纹理与采样器类型使用URP宏另外声明
	        TEXTURE2D (_BaseTex);
	        SAMPLER(sampler_BaseTex);
			TEXTURE2D (_LightMap);
	        SAMPLER(sampler_LightMap);
			TEXTURE2D (_ShadowMap);
	        SAMPLER(sampler_ShadowMap);
			TEXTURE2D (_NormalTex);
	        SAMPLER(sampler_NormalTex);
			TEXTURE2D (_ToonTex);
	        SAMPLER(sampler_ToonTex);
			TEXTURE2D (_SphereTex);
	        SAMPLER(sampler_SphereTex);
			TEXTURE2D (_RampTex);
	        SAMPLER(sampler_RampTex);

			// TEXTURE2D (_AdditionalTex);
	  //       SAMPLER(sampler_AdditionalTex);
			// TEXTURE2D (_MRATex);
	  //       SAMPLER(sampler_MRATex);
			// TEXTURE2D (_ToonTex);
	  //       SAMPLER(sampler_ToonTex);
			// TEXTURE2D (_RampTex);
	  //       SAMPLER(sampler_RampTex);
			// uniform float4 _CameraDepthTexture_TexelSize;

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

				float NoL = dot(N, L);
                float NoH = dot(N, H);
                float NoV = dot(N, V);
				float3 bakedGI34_g1 = SampleSH(N);
				MixRealtimeAndBakedGI(light, N, bakedGI34_g1, half4(0,0,0,0));

				//matcap
                float3 normalVS = normalize(mul((float3x3)UNITY_MATRIX_V, N));
                float2 matcapUV= normalVS.xy * 0.5 + 0.5;

				//TexTure
				float4 BaseTex = SAMPLE_TEXTURE2D(_BaseTex, sampler_BaseTex, float2(IN.uv.x, IN.uv.y));
				float4 ShadowMap = SAMPLE_TEXTURE2D(_ShadowMap, sampler_ShadowMap, IN.uv);
				float rampV = _RampRow/10 - 0.05; //ramp第几行
				float rampClampMin = 0.003;
				float2 rampDayUV = float2(rampClampMin, 1 - rampV);
				float2 rampNinghtUV = float2(rampClampMin, 1- (rampV + 0.5));
				float isDay = (L.g +1)/2;
				float3 rampColor = lerp(SAMPLE_TEXTURE2D(_RampTex, sampler_RampTex, rampNinghtUV).rgb, SAMPLE_TEXTURE2D(_RampTex, sampler_RampTex, rampDayUV).rgb, isDay);

				//face------------------------------------------------------------
				// float3 faceLightMap = SAMPLE_TEXTURE2D(_LightMap, sampler_LightMap, float2(IN.uv.x, IN.uv.y));
				//
				// float3 Up    = mul(unity_ObjectToWorld, float4(0,1,0,0));                     
				// float4 Front = mul(unity_ObjectToWorld, float4(0,0,1,0));
				//
				// float3 Left = cross(Up,Front);
				// float3 Right = -Left;
				//
				// // 旋转偏移光照
				// // 直接在采样得到的FaceLightMap数据上±Offset等操作，会导致光照进入边缘时产生阴影跳变。因此采用旋转偏移光照的方式
				// // FaceLightMap
				//
				// // 计算光照旋转偏移
				// float sinx = sin(_FaceShadowOffset);
				// float cosx = cos(_FaceShadowOffset);
				// float2x2 rotationOffset = float2x2(cosx, -sinx, sinx, cosx);
				// float2 lightDir = mul(rotationOffset, L.xz);
				//
				// //计算xz平面下的光照角度
				// float FrontL = dot(normalize(Front.xz), normalize(lightDir));
				// float RightL = dot(normalize(Right.xz), normalize(lightDir));
				// RightL = pow(- (acos(RightL) / 3.141592654 - 0.5) * 2, 3);
				//
				//
				// //左右各采样一次FaceLightMap的阴影数据存于lightData
				// float2 lightData = float2(SAMPLE_TEXTURE2D(_LightMap,sampler_LightMap, float2(IN.uv.x, IN.uv.y)).r, SAMPLE_TEXTURE2D(_LightMap, sampler_LightMap, float2(-IN.uv.x, IN.uv.y)).r);
				// //return lightData.gggg;
				//
				// //修改lightData的变化曲线，使中间大部分变化速度趋于平缓。
				// lightData = pow(abs(lightData), _FaceShadowMapPow);
				//
				// //根据光照角度判断是否处于背光，使用正向还是反向的lightData。
				// float lightAttenuation = ShadowMap * step(0, FrontL) * min(step(RightL, lightData.x), step(-RightL, lightData.y));
				// //return lightAttenuation.rrrr;
				//
				// half3 FaceColor = lerp(_ShadowColor * BaseTex.rgb, BaseTex.rgb, lightAttenuation);
				// //FinalColor.rgb = FaceColor;

				//face2----------------------------------------------------------
				
				float sdfRembrandtRight = SAMPLE_TEXTURE2D(_LightMap,sampler_LightMap, IN.uv).r;
				float sdfRembrandtLeft = SAMPLE_TEXTURE2D(_LightMap,sampler_LightMap, float2(1 - IN.uv.x, IN.uv.y)).r;

				float3 forwardVec = _ForwardVector;
				float3 rightVec = _RightVector;
				float3 upVector = cross(forwardVec, rightVec);
				//float3 LpU = length(L) * (dot(L,upVector)/(length(L) * length(upVector))) * (upVector/length(upVector));
				float3 LpU = dot(L,upVector)/pow(length(upVector), 2) * upVector;
				float3 LpHeadHorizon = L- LpU;
				
				float value = acos(dot(normalize(LpHeadHorizon), normalize(rightVec)))/3.141592654;
				// 0~0.5, expose right,    0.5~1.0, expose left
				float exposeRight = step(value, 0.5);
				//Right:  1~  0
				float valueR = pow(1 - value *2, 3);
				//left ; 0~ 1
				float valuel = pow(value *2 -1, 3);

				float mixValue = lerp(valuel,valueR,exposeRight);

				float mixSdf = lerp(sdfRembrandtRight, sdfRembrandtLeft, exposeRight);
				float sdf = step(mixValue,mixSdf);
				sdf = lerp(0, sdf, step(0, dot(normalize(LpHeadHorizon), normalize(forwardVec))));


				//face3------------------------------------------
// 				half4 ilmTex = SAMPLE_TEXTURE2D(_LightMap, sampler_LightMap, IN.uv);	//采样阈值图
// 				half4 r_ilmTex = SAMPLE_TEXTURE2D(_LightMap, sampler_LightMap, float2(1 - IN.uv.x, IN.uv.y));	//使用反向uv的手段来反向采样阈值图
//
// 				float3 Front = normalize(TransformObjectToWorld(float3(0, 1, 0)));
//              //获得世界空间下的角色面朝方向的向量，(0,1,0)是角色模型空间的面朝方向的方向向量。"-Front"就是背身向量
// 				float3 Left = normalize(TransformObjectToWorld(float3(0, 0, -1)));	//世界空间角色正左侧方向向量
// 				float3 Right = -Left;	//世界空间角色正右侧方向向量。
//
// 				float ctrl = step(0, dot(Front.xz, L.xz));
// 				//当光源从角色背后照射时，面部应该为全阴影。所以要有一个控制量。
// 				float faceShadow= ctrl * min(step(dot(Left.xz, L.xz), r_ilmTex.r), step(dot(Right.xz, L.xz), ilmTex.r));
// 				//右侧光源方向就用右侧的阈值图，左侧光源方向就用反向采样的左侧阈值图，使用min函数取两个阈值计算结果的最小值进行融合。
// 				//最后乘以ctrl，使得背光时面部表现为全阴影
// 				//half4 diffuse = lerp(_AmbientColor, _LightColor0, faceShadow);	//lerp函数为最后的面部颜色赋值
// 				//_AmbientColor是暴露在外的参数，可以随时调整面部阴影颜色。

				//face4--------------------------------------------------
				// float4 Up    = mul(unity_ObjectToWorld, float4(0,1,0,0));                     
				// float4 Front = mul(unity_ObjectToWorld, float4(0,0,1,0));
				// float3 Left  = cross(Up,Front);
				// float3 Right = -Left;
			 //
				// // 旋转偏移光照
				// // 直接在采样得到的FaceLightMap数据上±Offset等操作，会导致光照进入边缘时产生阴影跳变。因此采用旋转偏移光照的方式
				// // FaceLightMap
			 //
				// // 计算光照旋转偏移
				// float sinx = sin(_FaceShadowOffset);
				// float cosx = cos(_FaceShadowOffset);
				// float2x2 rotationOffset = float2x2(cosx, -sinx, sinx, cosx);
				// float2 lightDir = mul(rotationOffset, L.xz);
			 //
				// //计算xz平面下的光照角度
				// float FrontL = dot(normalize(Front.xz), normalize(lightDir));
				// float RightL = dot(normalize(Right.xz), normalize(lightDir));
				// RightL = - (acos(RightL) / 3.141592654 - 0.5) * 2;
			 //
				// //左右各采样一次FaceLightMap的阴影数据存于lightData
				// float2 lightData = float2(SAMPLE_TEXTURE2D(_LightMap,sampler_LightMap, float2(IN.uv.x, IN.uv.y)).r,SAMPLE_TEXTURE2D(_LightMap,sampler_LightMap, float2(-IN.uv.x, IN.uv.y)).r);
			 //
				// //修改lightData的变化曲线，使中间大部分变化速度趋于平缓。
				// lightData = pow(abs(lightData), _FaceShadowMapPow);
			 //
				// //根据光照角度判断是否处于背光，使用正向还是反向的lightData。
				// float sdf = step(0, FrontL) * min(step(-RightL, lightData.x), step(RightL, lightData.y));\
			 //     //sdf= 1 -sdf;

				//face4--------------------------------------------------

				sdf *= ShadowMap.g;
				sdf = lerp(sdf, 1, ShadowMap.a);
				float3 shadowColor =  BaseTex * rampColor * _ShadowColor ;
				float3 diffuse = lerp(shadowColor, BaseTex, sdf);
	
				//float3 Color =  ( ( float4( bakedGI34_g1 , 0.0 ) ) * float4( diffuse , 0.0 ) ).rgb;
			    float3 Color = (  light.color * light.distanceAttenuation * float4( (diffuse).rgb , 0.0 ) ).rgb;
				float Alpha = 1;


				return half4( Color, Alpha );
				//return half4( Color, Alpha );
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
            	float2  outlineWidthMap2 = _AdditionalTex.SampleLevel(sampler_AdditionalTex,v.texcoord,0).r;
        	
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
//        	float4 _OutlineColor;
//        	float _OutlineOffset;
//	        CBUFFER_END
//	        TEXTURE2D (_BaseTex);
//	        SAMPLER(sampler_BaseTex);
//	        TEXTURE2D (_ILM);
//	        SAMPLER(sampler_ILM);
//        	TEXTURE2D (_AdditionalTex);
//            SAMPLER(sampler_AdditionalTex);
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
//            	float outlineWidthMap= _AdditionalTex.SampleLevel(sampler_AdditionalTex,v.uv,0).r;
//                //VertexPositionInputs vertexInput = GetVertexPositionInputs(v.vertex.xyz + v.normal.xyz * _OutlineOffset);
//            	VertexPositionInputs vertexInput = GetVertexPositionInputs(v.vertex.xyz + v.tangent.xyz * _OutlineOffset * outlineWidthMap.r);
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
//            	
//	            //
//            	// float matEnum0 = 0.0;
//            	// float matEnum1 = 0.3;
//            	// float matEnum2 = 0.5;
//            	// float matEnum3 = 0.7;
//            	// float matEnum4 = 1.0;
//	            //
//            	// float4 color = lerp(_OutlineMapColor4, _OutlineMapColor3, step(ilm.a, (matEnum3 + matEnum4)/2));
//            	// color = lerp(color,_OutlineMapColor2, step(ilm.a, (matEnum2 + matEnum3)/2));
//            	// color = lerp(color,_OutlineMapColor1, step(ilm.a, (matEnum1 + matEnum2)/2));
//            	// color = lerp(color,_OutlineMapColor0, step(ilm.a, (matEnum0 + matEnum1)/2));
//
//            	//float3 col = color.rgb;
//            	float4 col = _OutlineColor ;
//            	//雾效
//            	//col,rgb = MixFog(col.rgb, i.fogCoord);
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
