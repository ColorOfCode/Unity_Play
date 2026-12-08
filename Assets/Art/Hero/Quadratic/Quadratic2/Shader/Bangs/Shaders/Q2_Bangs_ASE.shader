// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Quadratic2/Bangs/Q2_Bangs_ASE"
{
	Properties
	{
		[HideInInspector] _EmissionColor("Emission Color", Color) = (1,1,1,1)
		[HideInInspector] _AlphaCutoff("Alpha Cutoff ", Range(0, 1)) = 0.5
		_Q2_101("图像纹理.006 / UV Channel", Float) = 0
		_Q2_105("颜色渐变.006 / Position 0", Float) = 0.01
		_Q2_106("颜色渐变.006 / Color 0", Color) = (0.35,0.35,0.35,1)
		_Q2_107("颜色渐变.006 / Position 1", Float) = 0.99
		_Q2_108("颜色渐变.006 / Color 1", Color) = (1,1,1,1)
		_Q2_110("透明 BSDF.002 / Color", Color) = (1,1,1,1)
		_Q2_127("图像纹理.005 / UV Channel", Float) = 0
		_Q2_130("Group / Strength", Float) = 0.75
		_Q2_155("漫射 BSDF.004 / Color", Color) = (0.8,0.8,0.8,1)
		_Q2_160("颜色渐变.009 / Position 0", Float) = 0.2181818
		_Q2_161("颜色渐变.009 / Color 0", Color) = (1,1,1,1)
		_Q2_162("颜色渐变.009 / Position 1", Float) = 0.3340908
		_Q2_163("颜色渐变.009 / Color 1", Color) = (0.4999998,0.4999998,0.4999998,1)
		_Q2_164("颜色渐变.009 / Position 2", Float) = 0.3454544
		_Q2_165("颜色渐变.009 / Color 2", Color) = (0,0,0,1)
		_Q2_167("图像纹理.008 / UV Channel", Float) = 0
		_Q2_169("色相/饱和度/明度.006 / Hue", Float) = 0.5
		_Q2_170("色相/饱和度/明度.006 / Saturation", Float) = 1
		_Q2_171("色相/饱和度/明度.006 / Value", Float) = 1
		_Q2_172("色相/饱和度/明度.006 / Factor", Float) = 1
		_Q2_174("色相/饱和度/明度.007 / Hue", Float) = 0.5
		_Q2_175("色相/饱和度/明度.007 / Saturation", Float) = 1.25
		_Q2_176("色相/饱和度/明度.007 / Value", Float) = 0.5
		_Q2_177("色相/饱和度/明度.007 / Factor", Float) = 1
		_Q2_191("Combine Color / Blue", Float) = 1
		_Q2_193("Mix.003 / Factor", Float) = 1
		_Q2_LightingScale("Eevee Diffuse Light Calibration", Float) = 1
		_Q2_SceneEnvironment("Unity Environment Contribution", Float) = 0
		_Q2_SourceWorld("Blender World Background", Color) = (0.05,0.05,0.05,1)
		_Tex0("Diffuse", 2D) = "white" {}
		_Tex1("Normal", 2D) = "white" {}
		_Tex2("Highlight Mask", 2D) = "white" {}
		_Tex3("Opacity Mask", 2D) = "white" {}
		_HairChromaticTint("Green Pink Fringe", Range( 0 , 1)) = 0
		_HairDiffuseNormalInfluence("Diffuse Normal Detail", Range( 0 , 1)) = 0
		_HairHighlightShift("Highlight Band Position", Range( -1 , 1)) = 0.375
		_HairSecondaryOffset("Secondary Band Offset", Range( -0.5 , 0.5)) = -0.017
		_HairSecondaryWidth("Secondary Width", Range( 0 , 1)) = 0.2707317
		[HDR]_HairUndercoatColor("Undercoat Color", Color) = (0.245184,0.3223107,0.4842767,1)
		_HairUndercoatOffset("Undercoat Band Offset", Range( -0.5 , 0.5)) = -0.026
		_HairUndercoatWidth("Undercoat Width", Range( 0 , 1)) = 0.3374085
		_HairBandViewFalloff("Anisotropic Concentration (0 Broad - 1 Focused)", Range( 0 , 1)) = 1
		_HairUndercoatStrength("Undercoat Strength", Range( 0 , 10)) = 0.98
		_HairSecondaryStrength("Secondary Strength", Range( 0 , 10)) = 0
		_HairStrandNoise("Strand Noise Strength (0 = Off)", Range( 0 , 0.3)) = 0.072
		_HairStrandUV("Strand UV Channel", Float) = 3
		_HairNoiseUV("Noise UV Channel", Float) = 3
		_HairUVFlowStrength("UV Direction Influence", Range( 0 , 1)) = 1
		_HairUVFlowAxis("Strand Direction Axis", Float) = 1
		_HairDetailNormalStrength("Existing Strand Normal Detail", Range( 0 , 1)) = 0
		_HairRadialNormalBlend("Mesh Normal Blend", Range( 0 , 1)) = 0.573
		_HairCenterOffset("Sphere Center In Head Space", Vector) = (0.13,0.2,-1.3,0)
		_HairHighlightDarkInfluence("Dark Region Influence (0 Ignore - 1 Full)", Range( 0 , 1)) = 0.764
		_HairHighlightWidth("Highlight Width", Range( 0 , 1)) = 0.1892955
		[HDR]_HairHighlightColor("Highlight Color", Color) = (1,1,1,1)
		_HairHighlightStrength("Highlight Strength (0 = Off)", Range( 0 , 10)) = 1.83
		[ToggleUI]_HairHighlightEnabled("Enable Extra Anisotropic Highlight", Float) = 1
		_HairStrandTiling("Noise Tiling XY", Vector) = (100,2,0,0)
		_HairHighlightDebug("Hair Debug View", Float) = 0
		[HDR]_HairFringeColorA("Fringe Side A Color", Color) = (1,0.8,1,1)
		_HairFringeStrengthA("Fringe Side A Strength", Range( 0 , 1)) = 1
		[HDR]_HairFringeColorB("Fringe Side B Color", Color) = (0.79,1,0.94,1)
		_HairFringeStrengthB("Fringe Side B Strength", Range( 0 , 1)) = 1
		_HairViewOffsetUp("View Offset Up Max", Range( 0 , 1)) = 0.1
		_HairViewOffsetDown("View Offset Down Max", Range( 0 , 1)) = 0.1
		_HairLightTiltLeftMax("Light Tilt Left Max (Degrees)", Range( 0 , 90)) = 30
		_HairLightTiltRightMax("Light Tilt Right Max (Degrees)", Range( 0 , 90)) = 30


		//_TransmissionShadow( "Transmission Shadow", Range( 0, 1 ) ) = 0.5
		//_TransStrength( "Trans Strength", Range( 0, 50 ) ) = 1
		//_TransNormal( "Trans Normal Distortion", Range( 0, 1 ) ) = 0.5
		//_TransScattering( "Trans Scattering", Range( 1, 50 ) ) = 2
		//_TransDirect( "Trans Direct", Range( 0, 1 ) ) = 0.9
		//_TransAmbient( "Trans Ambient", Range( 0, 1 ) ) = 0.1
		//_TransShadow( "Trans Shadow", Range( 0, 1 ) ) = 0.5
		//_TessPhongStrength( "Tess Phong Strength", Range( 0, 1 ) ) = 0.5
		//_TessValue( "Tess Max Tessellation", Range( 1, 32 ) ) = 16
		//_TessMin( "Tess Min Distance", Float ) = 10
		//_TessMax( "Tess Max Distance", Float ) = 25
		//_TessEdgeLength ( "Tess Edge length", Range( 2, 50 ) ) = 16
		//_TessMaxDisp( "Tess Max Displacement", Float ) = 25

		[HideInInspector][ToggleOff] _SpecularHighlights("Specular Highlights", Float) = 1
		[HideInInspector][ToggleOff] _EnvironmentReflections("Environment Reflections", Float) = 1
		[HideInInspector][ToggleOff] _ReceiveShadows("Receive Shadows", Float) = 1.0

		[HideInInspector] _QueueOffset("_QueueOffset", Float) = 0
        [HideInInspector] _QueueControl("_QueueControl", Float) = -1

        [HideInInspector][NoScaleOffset] unity_Lightmaps("unity_Lightmaps", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_LightmapsInd("unity_LightmapsInd", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset] unity_ShadowMasks("unity_ShadowMasks", 2DArray) = "" {}
	}

	SubShader
	{
		LOD 0

		

		Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="Transparent" "Queue"="Transparent" "UniversalMaterialType"="Lit" }

		Cull Off
		ZWrite Off
		ZTest LEqual
		Offset 0 , 0
		AlphaToMask Off

		

		HLSLINCLUDE
		#pragma target 4.0
		#pragma prefer_hlslcc gles
		// ensure rendering platforms toggle list is visible

		#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Common.hlsl"
		#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Filtering.hlsl"

		#ifndef ASE_TESS_FUNCS
		#define ASE_TESS_FUNCS
		float4 FixedTess( float tessValue )
		{
			return tessValue;
		}

		float CalcDistanceTessFactor (float4 vertex, float minDist, float maxDist, float tess, float4x4 o2w, float3 cameraPos )
		{
			float3 wpos = mul(o2w,vertex).xyz;
			float dist = distance (wpos, cameraPos);
			float f = clamp(1.0 - (dist - minDist) / (maxDist - minDist), 0.01, 1.0) * tess;
			return f;
		}

		float4 CalcTriEdgeTessFactors (float3 triVertexFactors)
		{
			float4 tess;
			tess.x = 0.5 * (triVertexFactors.y + triVertexFactors.z);
			tess.y = 0.5 * (triVertexFactors.x + triVertexFactors.z);
			tess.z = 0.5 * (triVertexFactors.x + triVertexFactors.y);
			tess.w = (triVertexFactors.x + triVertexFactors.y + triVertexFactors.z) / 3.0f;
			return tess;
		}

		float CalcEdgeTessFactor (float3 wpos0, float3 wpos1, float edgeLen, float3 cameraPos, float4 scParams )
		{
			float dist = distance (0.5 * (wpos0+wpos1), cameraPos);
			float len = distance(wpos0, wpos1);
			float f = max(len * scParams.y / (edgeLen * dist), 1.0);
			return f;
		}

		float DistanceFromPlane (float3 pos, float4 plane)
		{
			float d = dot (float4(pos,1.0f), plane);
			return d;
		}

		bool WorldViewFrustumCull (float3 wpos0, float3 wpos1, float3 wpos2, float cullEps, float4 planes[6] )
		{
			float4 planeTest;
			planeTest.x = (( DistanceFromPlane(wpos0, planes[0]) > -cullEps) ? 1.0f : 0.0f ) +
							(( DistanceFromPlane(wpos1, planes[0]) > -cullEps) ? 1.0f : 0.0f ) +
							(( DistanceFromPlane(wpos2, planes[0]) > -cullEps) ? 1.0f : 0.0f );
			planeTest.y = (( DistanceFromPlane(wpos0, planes[1]) > -cullEps) ? 1.0f : 0.0f ) +
							(( DistanceFromPlane(wpos1, planes[1]) > -cullEps) ? 1.0f : 0.0f ) +
							(( DistanceFromPlane(wpos2, planes[1]) > -cullEps) ? 1.0f : 0.0f );
			planeTest.z = (( DistanceFromPlane(wpos0, planes[2]) > -cullEps) ? 1.0f : 0.0f ) +
							(( DistanceFromPlane(wpos1, planes[2]) > -cullEps) ? 1.0f : 0.0f ) +
							(( DistanceFromPlane(wpos2, planes[2]) > -cullEps) ? 1.0f : 0.0f );
			planeTest.w = (( DistanceFromPlane(wpos0, planes[3]) > -cullEps) ? 1.0f : 0.0f ) +
							(( DistanceFromPlane(wpos1, planes[3]) > -cullEps) ? 1.0f : 0.0f ) +
							(( DistanceFromPlane(wpos2, planes[3]) > -cullEps) ? 1.0f : 0.0f );
			return !all (planeTest);
		}

		float4 DistanceBasedTess( float4 v0, float4 v1, float4 v2, float tess, float minDist, float maxDist, float4x4 o2w, float3 cameraPos )
		{
			float3 f;
			f.x = CalcDistanceTessFactor (v0,minDist,maxDist,tess,o2w,cameraPos);
			f.y = CalcDistanceTessFactor (v1,minDist,maxDist,tess,o2w,cameraPos);
			f.z = CalcDistanceTessFactor (v2,minDist,maxDist,tess,o2w,cameraPos);

			return CalcTriEdgeTessFactors (f);
		}

		float4 EdgeLengthBasedTess( float4 v0, float4 v1, float4 v2, float edgeLength, float4x4 o2w, float3 cameraPos, float4 scParams )
		{
			float3 pos0 = mul(o2w,v0).xyz;
			float3 pos1 = mul(o2w,v1).xyz;
			float3 pos2 = mul(o2w,v2).xyz;
			float4 tess;
			tess.x = CalcEdgeTessFactor (pos1, pos2, edgeLength, cameraPos, scParams);
			tess.y = CalcEdgeTessFactor (pos2, pos0, edgeLength, cameraPos, scParams);
			tess.z = CalcEdgeTessFactor (pos0, pos1, edgeLength, cameraPos, scParams);
			tess.w = (tess.x + tess.y + tess.z) / 3.0f;
			return tess;
		}

		float4 EdgeLengthBasedTessCull( float4 v0, float4 v1, float4 v2, float edgeLength, float maxDisplacement, float4x4 o2w, float3 cameraPos, float4 scParams, float4 planes[6] )
		{
			float3 pos0 = mul(o2w,v0).xyz;
			float3 pos1 = mul(o2w,v1).xyz;
			float3 pos2 = mul(o2w,v2).xyz;
			float4 tess;

			if (WorldViewFrustumCull(pos0, pos1, pos2, maxDisplacement, planes))
			{
				tess = 0.0f;
			}
			else
			{
				tess.x = CalcEdgeTessFactor (pos1, pos2, edgeLength, cameraPos, scParams);
				tess.y = CalcEdgeTessFactor (pos2, pos0, edgeLength, cameraPos, scParams);
				tess.z = CalcEdgeTessFactor (pos0, pos1, edgeLength, cameraPos, scParams);
				tess.w = (tess.x + tess.y + tess.z) / 3.0f;
			}
			return tess;
		}
		#endif //ASE_TESS_FUNCS
		ENDHLSL

		
		Pass
		{
			
			Name "Forward"
			Tags { "LightMode"="UniversalForwardOnly" }

			Blend SrcAlpha OneMinusSrcAlpha, One OneMinusSrcAlpha
			ZWrite Off
			ZTest LEqual
			Offset 0 , 0
			ColorMask RGBA

			

			HLSLPROGRAM
            #define _SPECULAR_SETUP 1
            #pragma shader_feature_local_fragment _SPECULARHIGHLIGHTS_OFF
            #pragma shader_feature_local_fragment _ENVIRONMENTREFLECTIONS_OFF
            #define _SURFACE_TYPE_TRANSPARENT 1
            #define _NORMAL_DROPOFF_TS 1
            #pragma shader_feature_local _RECEIVE_SHADOWS_OFF
            #pragma multi_compile_instancing
            #pragma instancing_options renderinglayer
            #pragma multi_compile_fog
            #define ASE_FOG 1
            #define _EMISSION
            #define ASE_VERSION 19801
            #define ASE_SRP_VERSION 120115
            #define ASE_USING_SAMPLING_MACROS 1

            #pragma multi_compile _ DOTS_INSTANCING_ON

			#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
			#pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
			#pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
			#pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING
			#pragma multi_compile_fragment _ _REFLECTION_PROBE_BOX_PROJECTION
			#pragma multi_compile_fragment _ _SHADOWS_SOFT
			#pragma multi_compile_fragment _ _DBUFFER_MRT1 _DBUFFER_MRT2 _DBUFFER_MRT3
			#pragma multi_compile_fragment _ _LIGHT_LAYERS
			#pragma multi_compile_fragment _ _LIGHT_COOKIES
			#pragma multi_compile _ _CLUSTERED_RENDERING

			#pragma multi_compile _ LIGHTMAP_SHADOW_MIXING
			#pragma multi_compile _ SHADOWS_SHADOWMASK
			#pragma multi_compile _ DIRLIGHTMAP_COMBINED
			#pragma multi_compile _ LIGHTMAP_ON
			#pragma multi_compile _ DYNAMICLIGHTMAP_ON

			#pragma vertex vert
			#pragma fragment frag

			#if defined(_SPECULAR_SETUP) && defined(_ASE_LIGHTING_SIMPLE)
				#define _SPECULAR_COLOR 1
			#endif

			#define SHADERPASS SHADERPASS_FORWARD

			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Shadows.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DBuffer.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if defined(UNITY_INSTANCING_ENABLED) && defined(_TERRAIN_INSTANCED_PERPIXEL_NORMAL)
				#define ENABLE_TERRAIN_PERPIXEL_NORMAL
			#endif

			#define ASE_NEEDS_FRAG_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_TANGENT
			#define ASE_NEEDS_FRAG_WORLD_BITANGENT
			#include "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl"
			#include "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl"


			#if defined(ASE_EARLY_Z_DEPTH_OPTIMIZE) && (SHADER_TARGET >= 45)
				#define ASE_SV_DEPTH SV_DepthLessEqual
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				float3 normalOS : NORMAL;
				float4 tangentOS : TANGENT;
				float4 texcoord : TEXCOORD0;
				float4 texcoord1 : TEXCOORD1;
				float4 texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_color : COLOR;
				float4 ase_texcoord5 : TEXCOORD5;
				float4 ase_texcoord6 : TEXCOORD6;
				float4 ase_texcoord7 : TEXCOORD7;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float4 clipPosV : TEXCOORD0;
				float4 lightmapUVOrVertexSH : TEXCOORD1;
				#if defined(ASE_FOG) || defined(_ADDITIONAL_LIGHTS_VERTEX)
					half4 fogFactorAndVertexLight : TEXCOORD2;
				#endif
				float4 tSpace0 : TEXCOORD3;
				float4 tSpace1 : TEXCOORD4;
				float4 tSpace2 : TEXCOORD5;
				#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
					float4 shadowCoord : TEXCOORD6;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON)
					float2 dynamicLightmapUV : TEXCOORD7;
				#endif
				float4 ase_texcoord8 : TEXCOORD8;
				float4 ase_texcoord9 : TEXCOORD9;
				float4 ase_texcoord10 : TEXCOORD10;
				float4 ase_color : COLOR;
				float4 ase_texcoord11 : TEXCOORD11;
				float4 ase_texcoord12 : TEXCOORD12;
				float4 ase_texcoord13 : TEXCOORD13;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _Q2_110;
			float4 _HairFringeColorB;
			float4 _HairFringeColorA;
			float4 _HairHighlightColor;
			float4 _HairStrandTiling;
			float4 _HairUndercoatColor;
			float4 _Q2_108;
			float4 _Q2_106;
			float4 _Q2_165;
			float4 _Q2_SourceWorld;
			float4 _Q2_155;
			float4 _HairCenterOffset;
			float4 _Q2_161;
			float4 _Q2_163;
			float _HairSecondaryStrength;
			float _HairViewOffsetDown;
			float _HairViewOffsetUp;
			float _HairHighlightShift;
			float _HairUndercoatOffset;
			float _HairNoiseUV;
			float _Q2_171;
			float _HairStrandNoise;
			float _HairBandViewFalloff;
			float _HairDiffuseNormalInfluence;
			float _HairHighlightStrength;
			float _HairHighlightDarkInfluence;
			float _Q2_170;
			float _Q2_169;
			float _HairFringeStrengthA;
			float _Q2_167;
			float _HairFringeStrengthB;
			float _HairChromaticTint;
			float _HairHighlightWidth;
			float _HairSecondaryWidth;
			float _HairSecondaryOffset;
			float _HairLightTiltRightMax;
			float _HairUndercoatStrength;
			float _HairLightTiltLeftMax;
			float _HairUVFlowAxis;
			float _Q2_127;
			float _Q2_130;
			float _Q2_177;
			float _Q2_SceneEnvironment;
			float _Q2_LightingScale;
			float _Q2_160;
			float _Q2_162;
			float _Q2_176;
			float _Q2_164;
			float _Q2_191;
			float _HairUVFlowStrength;
			float _Q2_193;
			float _Q2_174;
			float _Q2_101;
			float _Q2_105;
			float _Q2_107;
			float _Q2_172;
			float _HairUndercoatWidth;
			float _HairHighlightDebug;
			float _HairRadialNormalBlend;
			float _HairDetailNormalStrength;
			float _HairStrandUV;
			float _Q2_175;
			float _HairHighlightEnabled;
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
			#endif
			#ifdef ASE_TESSELLATION
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			TEXTURE2D(_Tex2);
			SAMPLER(sampler_Tex2);
			TEXTURE2D(_Tex0);
			TEXTURE2D(_Tex1);
			TEXTURE2D(_Tex3);


			float4 Surface_Inputs2000( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4, float4 I5, float4 I6, float4 I7, float4 I8, float4 I9, float4 I10 )
			{
				return Q2InitSurface(I0,I1,I2,I3,I4,I5,I6,I7,I8,I9,I10);
			}
			
			float4 Diffuse_Texture_Linear168( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,HSUV(Q2Ctx,I0.x).xy);
			}
			
			float3 HSVToRGB( float3 c )
			{
				float4 K = float4( 1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0 );
				float3 p = abs( frac( c.xxx + K.xyz ) * 6.0 - K.www );
				return c.z * lerp( K.xxx, saturate( p - K.xxx ), c.y );
			}
			
			float3 RGBToHSV(float3 c)
			{
				float4 K = float4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
				float4 p = lerp( float4( c.bg, K.wz ), float4( c.gb, K.xy ), step( c.b, c.g ) );
				float4 q = lerp( float4( p.xyw, c.r ), float4( c.r, p.yzx ), step( p.x, c.r ) );
				float d = q.x - min( q.w, q.y );
				float e = 1.0e-10;
				return float3( abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
			}
			float4 HN_Cubic128( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex1,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex1_TexelSize);
			}
			
			float4 URP_Surface_T3076( float In0 )
			{
				return float4(Q2Ctx.T,0);
			}
			
			float4 URP_Surface_B3077( float In0 )
			{
				return float4(Q2Ctx.B,0);
			}
			
			float4 URP_Surface_geoN3078( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_Surface_geoN3089( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3105( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_MainLight_Direction3103( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_Additional_Diffuse3107( float4 I0 )
			{
				return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0);
			}
			
			float4 URP_SphericalHarmonics3109( float4 I0 )
			{
				return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0);
			}
			
			float4 FTM_Cubic102( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex3,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex3_TexelSize);
			}
			
			float4 Preserve_Current_RGBA2020( float4 I0, float4 I1 )
			{
				return Q2ToLitSurface(I0,I1.xy);
			}
			
			float4 HeadForwardbinding10012( float4 I0 )
			{
				return _HeadForward;
			}
			
			float4 HeadRightbinding10014( float4 I0 )
			{
				return _HeadRight;
			}
			
			float4 URPposWS10006( float4 I0 )
			{
				return float4(Q2Ctx.posWS,0);
			}
			
			float4 Meshboundscenter10026( float4 I0 )
			{
				return float4(TransformObjectToWorld(_BoundsMin.xyz+_BoundsSize.xyz*.5),0);
			}
			
			float4 HeadOriginbinding10016( float4 I0 )
			{
				return _HairHeadOriginWS;
			}
			
			float4 URPN10008( float4 I0 )
			{
				return float4(Q2Ctx.N,0);
			}
			
			float4 URPT10104( float4 I0 )
			{
				return float4(Q2Ctx.T,0);
			}
			
			float4 URPB10108( float4 I0 )
			{
				return float4(Q2Ctx.B,0);
			}
			
			float4 URPmainlight10408( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS));return float4(l.direction,l.distanceAttenuation);
			}
			
			float4 URPV10010( float4 I0 )
			{
				return float4(Q2Ctx.V,0);
			}
			
			float4 SelectnoiseUV10161( float4 I0, float4 I1 )
			{
				return float4(HSUV(Q2Ctx,I0.x),0);
			}
			
			float4 URPgeoN10416( float4 I0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URPshadowvisibility10411( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS));return HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);
			}
			
			float4 URPmainlightcolour10409( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS));return float4(l.color,0);
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				output.ase_texcoord8.xy = input.texcoord.xy;
				output.ase_texcoord8.zw = input.texcoord1.xy;
				output.ase_texcoord9.xy = input.texcoord2.xy;
				output.ase_texcoord9.zw = input.ase_texcoord3.xy;
				output.ase_texcoord10.xy = input.ase_texcoord4.xy;
				output.ase_color = input.ase_color;
				output.ase_texcoord11 = input.ase_texcoord5;
				output.ase_texcoord12 = input.ase_texcoord6;
				output.ase_texcoord13 = input.ase_texcoord7;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				output.ase_texcoord10.zw = 0;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif
				input.normalOS = input.normalOS;
				input.tangentOS = input.tangentOS;

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );
				VertexNormalInputs normalInput = GetVertexNormalInputs( input.normalOS, input.tangentOS );

				output.tSpace0 = float4( normalInput.normalWS, vertexInput.positionWS.x );
				output.tSpace1 = float4( normalInput.tangentWS, vertexInput.positionWS.y );
				output.tSpace2 = float4( normalInput.bitangentWS, vertexInput.positionWS.z );

				#if defined(LIGHTMAP_ON)
					OUTPUT_LIGHTMAP_UV(input.texcoord1, unity_LightmapST, output.lightmapUVOrVertexSH.xy);
				#else
					OUTPUT_SH(normalInput.normalWS.xyz, output.lightmapUVOrVertexSH.xyz);
				#endif
				#if defined(DYNAMICLIGHTMAP_ON)
					output.dynamicLightmapUV.xy = input.texcoord2.xy * unity_DynamicLightmapST.xy + unity_DynamicLightmapST.zw;
				#endif

				#if defined(ENABLE_TERRAIN_PERPIXEL_NORMAL)
					output.lightmapUVOrVertexSH.zw = input.texcoord.xy;
					output.lightmapUVOrVertexSH.xy = input.texcoord.xy * unity_LightmapST.xy + unity_LightmapST.zw;
				#endif

				#if defined(ASE_FOG) || defined(_ADDITIONAL_LIGHTS_VERTEX)
					output.fogFactorAndVertexLight = 0;
					#if defined(ASE_FOG) && !defined(_FOG_FRAGMENT)
						output.fogFactorAndVertexLight.x = ComputeFogFactor(vertexInput.positionCS.z);
					#endif
					#ifdef _ADDITIONAL_LIGHTS_VERTEX
						half3 vertexLight = VertexLighting( vertexInput.positionWS, normalInput.normalWS );
						output.fogFactorAndVertexLight.yzw = vertexLight;
					#endif
				#endif

				#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
					output.shadowCoord = GetShadowCoord( vertexInput );
				#endif

				output.positionCS = vertexInput.positionCS;
				output.clipPosV = vertexInput.positionCS;
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				float3 normalOS : NORMAL;
				float4 tangentOS : TANGENT;
				float4 texcoord : TEXCOORD0;
				float4 texcoord1 : TEXCOORD1;
				float4 texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_color : COLOR;
				float4 ase_texcoord5 : TEXCOORD5;
				float4 ase_texcoord6 : TEXCOORD6;
				float4 ase_texcoord7 : TEXCOORD7;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.tangentOS = input.tangentOS;
				output.texcoord = input.texcoord;
				output.texcoord1 = input.texcoord1;
				output.texcoord2 = input.texcoord2;
				output.texcoord = input.texcoord;
				output.ase_texcoord3 = input.ase_texcoord3;
				output.ase_texcoord4 = input.ase_texcoord4;
				output.ase_color = input.ase_color;
				output.ase_texcoord5 = input.ase_texcoord5;
				output.ase_texcoord6 = input.ase_texcoord6;
				output.ase_texcoord7 = input.ase_texcoord7;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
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
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.tangentOS = patch[0].tangentOS * bary.x + patch[1].tangentOS * bary.y + patch[2].tangentOS * bary.z;
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				output.texcoord1 = patch[0].texcoord1 * bary.x + patch[1].texcoord1 * bary.y + patch[2].texcoord1 * bary.z;
				output.texcoord2 = patch[0].texcoord2 * bary.x + patch[1].texcoord2 * bary.y + patch[2].texcoord2 * bary.z;
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
				output.ase_texcoord4 = patch[0].ase_texcoord4 * bary.x + patch[1].ase_texcoord4 * bary.y + patch[2].ase_texcoord4 * bary.z;
				output.ase_color = patch[0].ase_color * bary.x + patch[1].ase_color * bary.y + patch[2].ase_color * bary.z;
				output.ase_texcoord5 = patch[0].ase_texcoord5 * bary.x + patch[1].ase_texcoord5 * bary.y + patch[2].ase_texcoord5 * bary.z;
				output.ase_texcoord6 = patch[0].ase_texcoord6 * bary.x + patch[1].ase_texcoord6 * bary.y + patch[2].ase_texcoord6 * bary.z;
				output.ase_texcoord7 = patch[0].ase_texcoord7 * bary.x + patch[1].ase_texcoord7 * bary.y + patch[2].ase_texcoord7 * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag ( PackedVaryings input
						#ifdef ASE_DEPTH_WRITE_ON
						,out float outputDepth : ASE_SV_DEPTH
						#endif
						, bool ase_vface : SV_IsFrontFace ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);

				#if defined(LOD_FADE_CROSSFADE)
					LODDitheringTransition( input.positionCS.xyz, unity_LODFade.x );
				#endif

				#if defined(ENABLE_TERRAIN_PERPIXEL_NORMAL)
					float2 sampleCoords = (input.lightmapUVOrVertexSH.zw / _TerrainHeightmapRecipSize.zw + 0.5f) * _TerrainHeightmapRecipSize.xy;
					float3 WorldNormal = TransformObjectToWorldNormal(normalize(SAMPLE_TEXTURE2D(_TerrainNormalmapTexture, sampler_TerrainNormalmapTexture, sampleCoords).rgb * 2 - 1));
					float3 WorldTangent = -cross(GetObjectToWorldMatrix()._13_23_33, WorldNormal);
					float3 WorldBiTangent = cross(WorldNormal, -WorldTangent);
				#else
					float3 WorldNormal = normalize( input.tSpace0.xyz );
					float3 WorldTangent = input.tSpace1.xyz;
					float3 WorldBiTangent = input.tSpace2.xyz;
				#endif

				float3 WorldPosition = float3(input.tSpace0.w,input.tSpace1.w,input.tSpace2.w);
				float3 WorldViewDirection = GetWorldSpaceNormalizeViewDir( WorldPosition );
				float4 ShadowCoords = float4( 0, 0, 0, 0 );
				float4 ClipPos = input.clipPosV;
				float4 ScreenPos = ComputeScreenPos( input.clipPosV );

				float2 NormalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(input.positionCS);

				#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
					ShadowCoords = input.shadowCoord;
				#elif defined(MAIN_LIGHT_CALCULATE_SHADOWS)
					ShadowCoords = TransformWorldToShadowCoord( WorldPosition );
				#endif

				float3 temp_cast_0 = (0.0).xxx;
				
				float4 appendResult3020 = (float4((_Q2_110).rgb , 0.0));
				float4 temp_cast_1 = (_Q2_167).xxxx;
				float4 I0168 = temp_cast_1;
				float4 I02000 = float4( WorldPosition , 0.0 );
				float4 I12000 = float4( WorldNormal , 0.0 );
				float4 I22000 = float4( WorldTangent , 0.0 );
				float4 I32000 = float4( WorldBiTangent , 0.0 );
				float2 texCoord2005 = input.ase_texcoord8.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I42000 = float4( texCoord2005, 0.0 , 0.0 );
				float2 texCoord2006 = input.ase_texcoord8.zw * float2( 1,1 ) + float2( 0,0 );
				float4 I52000 = float4( texCoord2006, 0.0 , 0.0 );
				float2 texCoord2007 = input.ase_texcoord9.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I62000 = float4( texCoord2007, 0.0 , 0.0 );
				float2 texCoord2008 = input.ase_texcoord9.zw * float2( 1,1 ) + float2( 0,0 );
				float4 I72000 = float4( texCoord2008, 0.0 , 0.0 );
				float2 texCoord2009 = input.ase_texcoord10.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I82000 = float4( texCoord2009, 0.0 , 0.0 );
				float4 temp_cast_11 = (ase_vface).xxxx;
				float4 I92000 = temp_cast_11;
				float4 I102000 = input.ase_color;
				float4 localSurface_Inputs2000 = Surface_Inputs2000( I02000 , I12000 , I22000 , I32000 , I42000 , I52000 , I62000 , I72000 , I82000 , I92000 , I102000 );
				float4 Surface15099 = localSurface_Inputs2000;
				float4 I1168 = Surface15099;
				TEXTURE2D(I2168) = _Tex0;
				float4 localDiffuse_Texture_Linear168 = Diffuse_Texture_Linear168( I0168 , I1168 , I2168 );
				float4 Diffuse15123 = localDiffuse_Texture_Linear168;
				float3 hsvTorgb3022 = RGBToHSV( (Diffuse15123).xyz );
				float3 hsvTorgb3036 = HSVToRGB( float3(frac( ( ( (hsvTorgb3022).x + (_Q2_169).x ) - 0.5 ) ),saturate( ( (hsvTorgb3022).y * (_Q2_170).x ) ),( (hsvTorgb3022).z * (_Q2_171).x )) );
				float3 lerpResult3039 = lerp( (Diffuse15123).xyz , hsvTorgb3036 , (_Q2_172).x);
				float4 appendResult3041 = (float4(lerpResult3039 , (Diffuse15123).w));
				float4 bright_HSV15133 = appendResult3041;
				float3 hsvTorgb3043 = RGBToHSV( (Diffuse15123).xyz );
				float3 hsvTorgb3057 = HSVToRGB( float3(frac( ( ( (hsvTorgb3043).x + (_Q2_174).x ) - 0.5 ) ),saturate( ( (hsvTorgb3043).y * (_Q2_175).x ) ),( (hsvTorgb3043).z * (_Q2_176).x )) );
				float3 lerpResult3060 = lerp( (Diffuse15123).xyz , hsvTorgb3057 , (_Q2_177).x);
				float4 appendResult3062 = (float4(lerpResult3060 , (Diffuse15123).w));
				float4 Dark_HSV15131 = appendResult3062;
				float4 temp_cast_13 = (_Q2_127).xxxx;
				float4 I0128 = temp_cast_13;
				float4 I1128 = Surface15099;
				TEXTURE2D(I2128) = _Tex1;
				float4 localHN_Cubic128 = HN_Cubic128( I0128 , I1128 , I2128 );
				float In03076 = localHN_Cubic128.x;
				float4 localURP_Surface_T3076 = URP_Surface_T3076( In03076 );
				float temp_output_3063_0 = (_Q2_130).x;
				float In03077 = localHN_Cubic128.x;
				float4 localURP_Surface_B3077 = URP_Surface_B3077( In03077 );
				float In03078 = localHN_Cubic128.x;
				float4 localURP_Surface_geoN3078 = URP_Surface_geoN3078( In03078 );
				float3 normalizeResult3086 = normalize( ( ( ( (localURP_Surface_T3076).xyz * ( ( ( (localHN_Cubic128).x * 2.0 ) - 1.0 ) * temp_output_3063_0 ) ) + ( (localURP_Surface_B3077).xyz * ( ( 1.0 - ( (localHN_Cubic128).y * 2.0 ) ) * temp_output_3063_0 ) ) ) + (localURP_Surface_geoN3078).xyz ) );
				float4 appendResult3088 = (float4(normalizeResult3086 , 1.0));
				float4 TBN15101 = appendResult3088;
				float In03089 = TBN15101.x;
				float4 localURP_Surface_geoN3089 = URP_Surface_geoN3089( In03089 );
				float3 temp_output_3091_0 = (TBN15101).xyz;
				float dotResult3095 = dot( temp_output_3091_0 , temp_output_3091_0 );
				float dotResult3093 = dot( temp_output_3091_0 , temp_output_3091_0 );
				float3 lerpResult3100 = lerp( (localURP_Surface_geoN3089).xyz , ( temp_output_3091_0 / sqrt( max( dotResult3095 , 1E-12 ) ) ) , step( 1E-08 , dotResult3093 ));
				float4 I03105 = float4( lerpResult3100 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3105 = URP_MainLight_Shadowed_Radiance3105( I03105 );
				float4 I03103 = float4( lerpResult3100 , 0.0 );
				float4 localURP_MainLight_Direction3103 = URP_MainLight_Direction3103( I03103 );
				float dotResult3111 = dot( lerpResult3100 , (localURP_MainLight_Direction3103).xyz );
				float4 I03107 = float4( lerpResult3100 , 0.0 );
				float4 localURP_Additional_Diffuse3107 = URP_Additional_Diffuse3107( I03107 );
				float4 I03109 = float4( lerpResult3100 , 0.0 );
				float4 localURP_SphericalHarmonics3109 = URP_SphericalHarmonics3109( I03109 );
				float3 lerpResult3116 = lerp( (_Q2_SourceWorld).rgb , (localURP_SphericalHarmonics3109).xyz , saturate( (_Q2_SceneEnvironment).x ));
				float4 appendResult3125 = (float4(( ( ( (_Q2_155).rgb * ( ( ( (localURP_MainLight_Shadowed_Radiance3105).xyz * saturate( dotResult3111 ) ) + (localURP_Additional_Diffuse3107).xyz ) + lerpResult3116 ) ) * 0.3183099 ) * (_Q2_LightingScale).x ) , 1.0));
				float4 MainColor15110 = appendResult3125;
				float3 hsvTorgb3127 = RGBToHSV( (MainColor15110).xyz );
				float4 appendResult3129 = (float4(hsvTorgb3127 , (MainColor15110).w));
				float4 MainHSV15118 = appendResult3129;
				float4 Node15915121 = (MainHSV15118).zzzz;
				float dotResult3133 = dot( (Node15915121).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3143 = lerp( _Q2_161 , _Q2_163 , saturate( ( ( dotResult3133 - (_Q2_160).x ) / max( ( (_Q2_162).x - (_Q2_160).x ) , 1E-07 ) ) ));
				float4 lerpResult3153 = lerp( lerpResult3143 , _Q2_165 , saturate( ( ( dotResult3133 - (_Q2_162).x ) / max( ( (_Q2_164).x - (_Q2_162).x ) , 1E-07 ) ) ));
				float4 three_valeur15135 = lerpResult3153;
				float dotResult3156 = dot( (three_valeur15135).rgb , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3158 = lerp( bright_HSV15133 , Dark_HSV15131 , saturate( dotResult3156 ));
				float4 appendResult3500 = (float4(lerpResult3158.xyz , (lerpResult3158).w));
				float4 DarkAndBlight15138 = appendResult3500;
				float4 Node18915116 = (MainHSV15118).xxxx;
				float4 Node_19015114 = (MainHSV15118).yyyy;
				float3 hsvTorgb3506 = HSVToRGB( float3((Node18915116).x,(Node_19015114).x,(_Q2_191).x) );
				float4 appendResult3508 = (float4(hsvTorgb3506 , 1.0));
				float4 HSV15112 = appendResult3508;
				float dotResult3511 = dot( (_Q2_193).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3516 = lerp( float3(1,1,1) , (HSV15112).xyz , saturate( dotResult3511 ));
				float4 appendResult3519 = (float4(( (DarkAndBlight15138).xyz * lerpResult3516 ) , (DarkAndBlight15138).w));
				float4 temp_cast_23 = (_Q2_101).xxxx;
				float4 I0102 = temp_cast_23;
				float4 I1102 = Surface15099;
				TEXTURE2D(I2102) = _Tex3;
				float4 localFTM_Cubic102 = FTM_Cubic102( I0102 , I1102 , I2102 );
				float dotResult3003 = dot( ((localFTM_Cubic102).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3013 = lerp( _Q2_106 , _Q2_108 , saturate( ( ( dotResult3003 - (_Q2_105).x ) / max( ( (_Q2_107).x - (_Q2_105).x ) , 1E-07 ) ) ));
				float4 AlphaHSV15129 = lerpResult3013;
				float dotResult3016 = dot( (AlphaHSV15129).rgb , float3(0.2126,0.7152,0.0722) );
				float temp_output_3017_0 = saturate( dotResult3016 );
				float3 lerpResult3528 = lerp( ( (appendResult3020).xyz * (appendResult3020).w ) , (appendResult3519).xyz , temp_output_3017_0);
				float dotResult3522 = dot( (appendResult3020).xyz , float3(0.2126,0.7152,0.0722) );
				float4 appendResult3535 = (float4(lerpResult3528 , ( 1.0 - ( ( ( 1.0 - temp_output_3017_0 ) * ( 1.0 - (appendResult3020).w ) ) * saturate( dotResult3522 ) ) )));
				float4 Alphasurface15094 = appendResult3535;
				float4 I02020 = Alphasurface15094;
				float4 localURP_Exact_Screen_UV2030 = ( float4(GetNormalizedScreenSpaceUV(input.positionCS),0,0) );
				float4 I12020 = localURP_Exact_Screen_UV2030;
				float4 localPreserve_Current_RGBA2020 = Preserve_Current_RGBA2020( I02020 , I12020 );
				float4 RGBA15096 = localPreserve_Current_RGBA2020;
				float3 temp_output_10552_0 = (RGBA15096).xyz;
				float lerpResult10533 = lerp( 0.001 , 0.6 , ( saturate( _HairUndercoatWidth ) * saturate( _HairUndercoatWidth ) ));
				float4 I010012 = Surface15099;
				float4 localHeadForwardbinding10012 = HeadForwardbinding10012( I010012 );
				float3 temp_output_10013_0 = (localHeadForwardbinding10012).xyz;
				float4 I010014 = Surface15099;
				float4 localHeadRightbinding10014 = HeadRightbinding10014( I010014 );
				float3 temp_output_10015_0 = (localHeadRightbinding10014).xyz;
				float3 temp_output_10017_0 = cross( temp_output_10013_0 , temp_output_10015_0 );
				float dotResult10018 = dot( temp_output_10017_0 , temp_output_10017_0 );
				float3 temp_output_10022_0 = ( temp_output_10017_0 / sqrt( max( dotResult10018 , 1E-12 ) ) );
				float4 I010006 = Surface15099;
				float4 localURPposWS10006 = URPposWS10006( I010006 );
				float3 temp_output_10007_0 = (localURPposWS10006).xyz;
				float4 I010026 = Surface15099;
				float4 localMeshboundscenter10026 = Meshboundscenter10026( I010026 );
				float3 temp_output_10027_0 = (localMeshboundscenter10026).xyz;
				float4 I010016 = Surface15099;
				float4 localHeadOriginbinding10016 = HeadOriginbinding10016( I010016 );
				float temp_output_10023_0 = (localHeadOriginbinding10016).w;
				float temp_output_10025_0 = step( 1E-12 , temp_output_10023_0 );
				float3 lerpResult10040 = lerp( temp_output_10027_0 , ( (localHeadOriginbinding10016).xyz + ( temp_output_10023_0 * ( ( ( temp_output_10015_0 * (_HairCenterOffset).x ) + ( temp_output_10022_0 * (_HairCenterOffset).y ) ) + ( temp_output_10013_0 * (_HairCenterOffset).z ) ) ) ) , temp_output_10025_0);
				float3 temp_output_10042_0 = ( temp_output_10007_0 - lerpResult10040 );
				float dotResult10043 = dot( temp_output_10042_0 , temp_output_10042_0 );
				float4 I010008 = Surface15099;
				float4 localURPN10008 = URPN10008( I010008 );
				float3 temp_output_10009_0 = (localURPN10008).xyz;
				float3 lerpResult10049 = lerp( ( temp_output_10042_0 / sqrt( max( dotResult10043 , 1E-12 ) ) ) , temp_output_10009_0 , _HairRadialNormalBlend);
				float3 temp_output_10041_0 = (TBN15101).xyz;
				float3 temp_output_10053_0 = ( lerpResult10049 + ( ( temp_output_10041_0 - temp_output_10009_0 ) * _HairDetailNormalStrength ) );
				float dotResult10054 = dot( temp_output_10053_0 , temp_output_10053_0 );
				float3 temp_output_10058_0 = ( temp_output_10053_0 / sqrt( max( dotResult10054 , 1E-12 ) ) );
				float dotResult10059 = dot( temp_output_10022_0 , temp_output_10058_0 );
				float3 temp_output_10061_0 = ( temp_output_10022_0 - ( temp_output_10058_0 * dotResult10059 ) );
				float dotResult10062 = dot( temp_output_10061_0 , temp_output_10061_0 );
				float3 temp_output_10066_0 = ( temp_output_10061_0 / sqrt( max( dotResult10062 , 1E-12 ) ) );
				float4 I010104 = Surface15099;
				float4 localURPT10104 = URPT10104( I010104 );
				float4 texCoord10068 = input.ase_texcoord11;
				texCoord10068.xy = input.ase_texcoord11.xy * float2( 1,1 ) + float2( 0,0 );
				float clampResult10074 = clamp( round( _HairStrandUV ) , 0.0 , 4.0 );
				float2 lerpResult10079 = lerp( (texCoord10068).xy , (texCoord10068).zw , step( 0.5 , clampResult10074 ));
				float4 texCoord10069 = input.ase_texcoord12;
				texCoord10069.xy = input.ase_texcoord12.xy * float2( 1,1 ) + float2( 0,0 );
				float2 lerpResult10083 = lerp( lerpResult10079 , (texCoord10069).xy , step( 1.5 , clampResult10074 ));
				float2 lerpResult10087 = lerp( lerpResult10083 , (texCoord10069).zw , step( 2.5 , clampResult10074 ));
				float4 texCoord10070 = input.ase_texcoord13;
				texCoord10070.xy = input.ase_texcoord13.xy * float2( 1,1 ) + float2( 0,0 );
				float2 lerpResult10091 = lerp( lerpResult10087 , (texCoord10070).xy , step( 3.5 , clampResult10074 ));
				float2 lerpResult10103 = lerp( (( ( float3(-1,0,0) * (lerpResult10091).y ) + ( float3(0,1,0) * (lerpResult10091).x ) )).xy , lerpResult10091 , step( 0.5 , _HairUVFlowAxis ));
				float4 I010108 = Surface15099;
				float4 localURPB10108 = URPB10108( I010108 );
				float3 temp_output_10112_0 = ( ( (localURPT10104).xyz * (lerpResult10103).x ) + ( (localURPB10108).xyz * (lerpResult10103).y ) );
				float dotResult10113 = dot( temp_output_10058_0 , temp_output_10112_0 );
				float3 temp_output_10115_0 = ( temp_output_10112_0 - ( temp_output_10058_0 * dotResult10113 ) );
				float dotResult10145 = dot( temp_output_10115_0 , temp_output_10115_0 );
				float dotResult10119 = dot( temp_output_10115_0 , temp_output_10066_0 );
				float lerpResult10121 = lerp( -1.0 , 1.0 , step( 0.0 , dotResult10119 ));
				float dotResult10135 = dot( lerpResult10103 , lerpResult10103 );
				float dotResult10138 = dot( temp_output_10115_0 , temp_output_10115_0 );
				float temp_output_10144_0 = ( ( ( step( 0.5 , (texCoord10070).w ) * step( 0.5 , ( floor( ( (texCoord10070).z / exp2( clampResult10074 ) ) ) % 2.0 ) ) ) * ( step( 1E-08 , dotResult10135 ) * step( 1E-12 , dotResult10138 ) ) ) * saturate( _HairUVFlowStrength ) );
				float3 lerpResult10151 = lerp( temp_output_10066_0 , ( ( temp_output_10115_0 / sqrt( max( dotResult10145 , 1E-12 ) ) ) * lerpResult10121 ) , temp_output_10144_0);
				float dotResult10152 = dot( lerpResult10151 , lerpResult10151 );
				float3 lerpResult10159 = lerp( temp_output_10066_0 , ( lerpResult10151 / sqrt( max( dotResult10152 , 1E-12 ) ) ) , step( 1E-12 , temp_output_10144_0 ));
				float dotResult14026 = dot( lerpResult10159 , lerpResult10159 );
				float3 temp_output_14030_0 = ( lerpResult10159 / sqrt( max( dotResult14026 , 1E-12 ) ) );
				float dotResult14000 = dot( temp_output_10013_0 , temp_output_10013_0 );
				float3 temp_output_14004_0 = ( temp_output_10013_0 / sqrt( max( dotResult14000 , 1E-12 ) ) );
				float4 I010408 = Surface15099;
				float4 localURPmainlight10408 = URPmainlight10408( I010408 );
				float3 temp_output_14010_0 = (localURPmainlight10408).xyz;
				float dotResult14011 = dot( temp_output_14010_0 , temp_output_14010_0 );
				float3 temp_output_14015_0 = ( temp_output_14010_0 / sqrt( max( dotResult14011 , 1E-12 ) ) );
				float3 temp_output_14016_0 = ( temp_output_14015_0 + temp_output_14004_0 );
				float dotResult14017 = dot( temp_output_14016_0 , temp_output_14016_0 );
				float dotResult14023 = dot( temp_output_14016_0 , temp_output_14016_0 );
				float3 lerpResult14025 = lerp( temp_output_14004_0 , ( temp_output_14016_0 / sqrt( max( dotResult14017 , 1E-12 ) ) ) , step( 1E-08 , dotResult14023 ));
				float dotResult15000 = dot( temp_output_10015_0 , temp_output_10015_0 );
				float3 temp_output_15004_0 = ( temp_output_10015_0 / sqrt( max( dotResult15000 , 1E-12 ) ) );
				float dotResult15007 = dot( lerpResult14025 , temp_output_15004_0 );
				float dotResult15008 = dot( lerpResult14025 , temp_output_14004_0 );
				float clampResult15015 = clamp( _HairLightTiltLeftMax , 0.0 , 90.0 );
				float clampResult15020 = clamp( _HairLightTiltRightMax , 0.0 , 90.0 );
				float clampResult15022 = clamp( atan2( dotResult15007 , max( dotResult15008 , 1E-06 ) ) , ( -0.01745329 * clampResult15015 ) , ( 0.01745329 * clampResult15020 ) );
				float dotResult14005 = dot( temp_output_10022_0 , temp_output_10022_0 );
				float3 temp_output_14009_0 = ( temp_output_10022_0 / sqrt( max( dotResult14005 , 1E-12 ) ) );
				float dotResult15023 = dot( lerpResult14025 , temp_output_14009_0 );
				float clampResult15026 = clamp( dotResult15023 , -1.0 , 1.0 );
				float3 temp_output_15040_0 = ( ( ( ( temp_output_14004_0 * cos( clampResult15022 ) ) + ( temp_output_15004_0 * sin( clampResult15022 ) ) ) * sqrt( max( ( 1.0 - ( clampResult15026 * clampResult15026 ) ) , 0.0 ) ) ) + ( temp_output_14009_0 * clampResult15026 ) );
				float dotResult15041 = dot( temp_output_15040_0 , temp_output_15040_0 );
				float dotResult14031 = dot( temp_output_14030_0 , ( temp_output_15040_0 / sqrt( max( dotResult15041 , 1E-12 ) ) ) );
				float4 I010010 = Surface15099;
				float4 localURPV10010 = URPV10010( I010010 );
				float3 temp_output_10011_0 = (localURPV10010).xyz;
				float dotResult14032 = dot( temp_output_10011_0 , temp_output_10011_0 );
				float3 temp_output_14036_0 = ( temp_output_10011_0 / sqrt( max( dotResult14032 , 1E-12 ) ) );
				float dotResult14037 = dot( temp_output_14036_0 , temp_output_14009_0 );
				float clampResult14040 = clamp( dotResult14037 , -1.0 , 1.0 );
				float clampResult14053 = clamp( sin( ( 0.5 * asin( clampResult14040 ) ) ) , ( -1.0 * max( _HairViewOffsetDown , 0.0 ) ) , max( _HairViewOffsetUp , 0.0 ) );
				float temp_output_14054_0 = ( dotResult14031 + clampResult14053 );
				float4 temp_cast_24 = (_HairNoiseUV).xxxx;
				float4 I010161 = temp_cast_24;
				float4 I110161 = Surface15099;
				float4 localSelectnoiseUV10161 = SelectnoiseUV10161( I010161 , I110161 );
				float2 temp_output_10165_0 = ( (localSelectnoiseUV10161).xy * (_HairStrandTiling).xy );
				float3 temp_output_10172_0 = ( ( float3(1,0,0) * (temp_output_10165_0).x ) + ( float3(0,1,0) * (temp_output_10165_0).y ) );
				float3 temp_output_10173_0 = floor( temp_output_10172_0 );
				float dotResult10184 = dot( ( temp_output_10173_0 + float3(0,0,0) ) , float3(127.1,311.7,74.7) );
				float dotResult10192 = dot( ( temp_output_10173_0 + float3(1,0,0) ) , float3(127.1,311.7,74.7) );
				float3 temp_output_10174_0 = frac( temp_output_10172_0 );
				float3 temp_cast_25 = (3.0).xxx;
				float3 temp_output_10180_0 = ( ( temp_output_10174_0 * temp_output_10174_0 ) * ( temp_cast_25 - ( 2.0 * temp_output_10174_0 ) ) );
				float lerpResult10246 = lerp( frac( ( sin( dotResult10184 ) * 43758.55 ) ) , frac( ( sin( dotResult10192 ) * 43758.55 ) ) , (temp_output_10180_0).x);
				float dotResult10200 = dot( ( temp_output_10173_0 + float3(0,1,0) ) , float3(127.1,311.7,74.7) );
				float dotResult10208 = dot( ( temp_output_10173_0 + float3(1,1,0) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_26 = (3.0).xxx;
				float lerpResult10248 = lerp( frac( ( sin( dotResult10200 ) * 43758.55 ) ) , frac( ( sin( dotResult10208 ) * 43758.55 ) ) , (temp_output_10180_0).x);
				float3 temp_cast_27 = (3.0).xxx;
				float lerpResult10250 = lerp( lerpResult10246 , lerpResult10248 , (temp_output_10180_0).y);
				float dotResult10216 = dot( ( temp_output_10173_0 + float3(0,0,1) ) , float3(127.1,311.7,74.7) );
				float dotResult10224 = dot( ( temp_output_10173_0 + float3(1,0,1) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_28 = (3.0).xxx;
				float lerpResult10252 = lerp( frac( ( sin( dotResult10216 ) * 43758.55 ) ) , frac( ( sin( dotResult10224 ) * 43758.55 ) ) , (temp_output_10180_0).x);
				float dotResult10232 = dot( ( temp_output_10173_0 + float3(0,1,1) ) , float3(127.1,311.7,74.7) );
				float dotResult10240 = dot( ( temp_output_10173_0 + float3(1,1,1) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_29 = (3.0).xxx;
				float lerpResult10254 = lerp( frac( ( sin( dotResult10232 ) * 43758.55 ) ) , frac( ( sin( dotResult10240 ) * 43758.55 ) ) , (temp_output_10180_0).x);
				float3 temp_cast_30 = (3.0).xxx;
				float lerpResult10256 = lerp( lerpResult10252 , lerpResult10254 , (temp_output_10180_0).y);
				float3 temp_cast_31 = (3.0).xxx;
				float lerpResult10258 = lerp( lerpResult10250 , lerpResult10256 , (temp_output_10180_0).z);
				float3 temp_output_10263_0 = ( ( temp_output_10172_0 * 2.03 ) + 17.1 );
				float3 temp_output_10264_0 = floor( temp_output_10263_0 );
				float dotResult10275 = dot( ( temp_output_10264_0 + float3(0,0,0) ) , float3(127.1,311.7,74.7) );
				float dotResult10283 = dot( ( temp_output_10264_0 + float3(1,0,0) ) , float3(127.1,311.7,74.7) );
				float3 temp_output_10265_0 = frac( temp_output_10263_0 );
				float3 temp_cast_32 = (3.0).xxx;
				float3 temp_output_10271_0 = ( ( temp_output_10265_0 * temp_output_10265_0 ) * ( temp_cast_32 - ( 2.0 * temp_output_10265_0 ) ) );
				float lerpResult10337 = lerp( frac( ( sin( dotResult10275 ) * 43758.55 ) ) , frac( ( sin( dotResult10283 ) * 43758.55 ) ) , (temp_output_10271_0).x);
				float dotResult10291 = dot( ( temp_output_10264_0 + float3(0,1,0) ) , float3(127.1,311.7,74.7) );
				float dotResult10299 = dot( ( temp_output_10264_0 + float3(1,1,0) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_33 = (3.0).xxx;
				float lerpResult10339 = lerp( frac( ( sin( dotResult10291 ) * 43758.55 ) ) , frac( ( sin( dotResult10299 ) * 43758.55 ) ) , (temp_output_10271_0).x);
				float3 temp_cast_34 = (3.0).xxx;
				float lerpResult10341 = lerp( lerpResult10337 , lerpResult10339 , (temp_output_10271_0).y);
				float dotResult10307 = dot( ( temp_output_10264_0 + float3(0,0,1) ) , float3(127.1,311.7,74.7) );
				float dotResult10315 = dot( ( temp_output_10264_0 + float3(1,0,1) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_35 = (3.0).xxx;
				float lerpResult10343 = lerp( frac( ( sin( dotResult10307 ) * 43758.55 ) ) , frac( ( sin( dotResult10315 ) * 43758.55 ) ) , (temp_output_10271_0).x);
				float dotResult10323 = dot( ( temp_output_10264_0 + float3(0,1,1) ) , float3(127.1,311.7,74.7) );
				float dotResult10331 = dot( ( temp_output_10264_0 + float3(1,1,1) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_36 = (3.0).xxx;
				float lerpResult10345 = lerp( frac( ( sin( dotResult10323 ) * 43758.55 ) ) , frac( ( sin( dotResult10331 ) * 43758.55 ) ) , (temp_output_10271_0).x);
				float3 temp_cast_37 = (3.0).xxx;
				float lerpResult10347 = lerp( lerpResult10343 , lerpResult10345 , (temp_output_10271_0).y);
				float3 temp_cast_38 = (3.0).xxx;
				float lerpResult10349 = lerp( lerpResult10341 , lerpResult10347 , (temp_output_10271_0).z);
				float temp_output_10353_0 = ( ( lerpResult10258 + ( 0.5 * lerpResult10349 ) ) / 1.5 );
				float temp_output_10359_0 = ( ( ( temp_output_10353_0 - 0.5 ) * 2.0 ) * _HairStrandNoise );
				float temp_output_10526_0 = ( ( ( temp_output_14054_0 + _HairHighlightShift ) + _HairUndercoatOffset ) + ( temp_output_10359_0 * 0.35 ) );
				float temp_output_10534_0 = ddx( temp_output_10526_0 );
				float temp_output_10535_0 = ddy( temp_output_10526_0 );
				float temp_output_10542_0 = ( ( lerpResult10533 * lerpResult10533 ) + ( ( ( temp_output_10534_0 * temp_output_10534_0 ) + ( temp_output_10535_0 * temp_output_10535_0 ) ) / 12.0 ) );
				float dotResult15064 = dot( temp_output_10058_0 , temp_output_10058_0 );
				float3 temp_output_15068_0 = ( temp_output_10058_0 / sqrt( max( dotResult15064 , 1E-12 ) ) );
				float dotResult15069 = dot( temp_output_14030_0 , temp_output_15068_0 );
				float3 temp_output_15071_0 = ( temp_output_15068_0 - ( temp_output_14030_0 * dotResult15069 ) );
				float dotResult15072 = dot( temp_output_15071_0 , temp_output_15071_0 );
				float3 temp_output_15046_0 = ( temp_output_14015_0 + temp_output_14036_0 );
				float dotResult15047 = dot( temp_output_15046_0 , temp_output_15046_0 );
				float dotResult15053 = dot( temp_output_15046_0 , temp_output_15046_0 );
				float3 lerpResult15055 = lerp( temp_output_14036_0 , ( temp_output_15046_0 / sqrt( max( dotResult15047 , 1E-12 ) ) ) , step( 1E-08 , dotResult15053 ));
				float dotResult15056 = dot( temp_output_14030_0 , lerpResult15055 );
				float3 temp_output_15058_0 = ( lerpResult15055 - ( temp_output_14030_0 * dotResult15056 ) );
				float dotResult15059 = dot( temp_output_15058_0 , temp_output_15058_0 );
				float dotResult15077 = dot( ( temp_output_15071_0 / sqrt( max( dotResult15072 , 1E-12 ) ) ) , ( temp_output_15058_0 / sqrt( max( dotResult15059 , 1E-12 ) ) ) );
				float dotResult10436 = dot( (three_valeur15135).rgb , float3(0.2126,0.7152,0.0722) );
				float dotResult10432 = dot( (Diffuse15123).xyz , float3(0.2126,0.7152,0.0722) );
				float smoothstepResult10433 = smoothstep( 0.015 , 0.18 , dotResult10432);
				float4 I010416 = Surface15099;
				float4 localURPgeoN10416 = URPgeoN10416( I010416 );
				float3 lerpResult10419 = lerp( (localURPgeoN10416).xyz , temp_output_10041_0 , _HairDiffuseNormalInfluence);
				float dotResult10420 = dot( lerpResult10419 , lerpResult10419 );
				float dotResult10426 = dot( ( lerpResult10419 / sqrt( max( dotResult10420 , 1E-12 ) ) ) , (localURPmainlight10408).xyz );
				float smoothstepResult10427 = smoothstep( -0.05 , 0.2 , dotResult10426);
				float4 I010411 = Surface15099;
				float4 localURPshadowvisibility10411 = URPshadowvisibility10411( I010411 );
				float temp_output_10413_0 = saturate( (localURPshadowvisibility10411).x );
				float temp_output_10443_0 = min( min( saturate( ( 1.0 - saturate( dotResult10436 ) ) ) , saturate( smoothstepResult10433 ) ) , min( smoothstepResult10427 , temp_output_10413_0 ) );
				float lerpResult10451 = lerp( 1.0 , temp_output_10443_0 , saturate( _HairHighlightDarkInfluence ));
				float4 I010409 = Surface15099;
				float4 localURPmainlightcolour10409 = URPmainlightcolour10409( I010409 );
				float3 temp_output_10410_0 = (localURPmainlightcolour10409).xyz;
				float temp_output_10457_0 = ( ( ( pow( max( ( saturate( dotResult15077 ) * sqrt( saturate( ( 1.0 - ( dotResult15056 * dotResult15056 ) ) ) ) ) , 1E-06 ) , ( exp2( ( 5.0 * saturate( _HairBandViewFalloff ) ) ) - 1.0 ) ) * lerpResult10451 ) * (localURPmainlight10408).w ) * step( 0.0001 , max( (temp_output_10410_0).x , max( (temp_output_10410_0).y , (temp_output_10410_0).z ) ) ) );
				float temp_output_10551_0 = ( ( ( lerpResult10533 / sqrt( temp_output_10542_0 ) ) * exp( ( ( -0.5 * ( temp_output_10526_0 * temp_output_10526_0 ) ) / temp_output_10542_0 ) ) ) * temp_output_10457_0 );
				float3 lerpResult10558 = lerp( temp_output_10552_0 , (_HairUndercoatColor).rgb , saturate( ( temp_output_10551_0 * _HairUndercoatStrength ) ));
				float3 lerpResult13008 = lerp( float3( 1,1,1 ) , (_HairFringeColorA).rgb , saturate( _HairFringeStrengthA ));
				float3 lerpResult13009 = lerp( float3( 1,1,1 ) , (_HairFringeColorB).rgb , saturate( _HairFringeStrengthB ));
				float temp_output_10466_0 = ( ( temp_output_14054_0 + _HairHighlightShift ) + temp_output_10359_0 );
				float smoothstepResult10574 = smoothstep( -0.12 , 0.12 , temp_output_10466_0);
				float3 lerpResult10575 = lerp( lerpResult13008 , lerpResult13009 , smoothstepResult10574);
				float3 lerpResult10578 = lerp( float3( 1,1,1 ) , lerpResult10575 , _HairChromaticTint);
				float3 temp_output_10579_0 = ( (_HairHighlightColor).rgb * lerpResult10578 );
				float3 temp_cast_39 = (0.0).xxx;
				float lerpResult10472 = lerp( 0.001 , 0.6 , ( saturate( _HairHighlightWidth ) * saturate( _HairHighlightWidth ) ));
				float temp_output_10473_0 = ddx( temp_output_10466_0 );
				float temp_output_10474_0 = ddy( temp_output_10466_0 );
				float temp_output_10481_0 = ( ( lerpResult10472 * lerpResult10472 ) + ( ( ( temp_output_10473_0 * temp_output_10473_0 ) + ( temp_output_10474_0 * temp_output_10474_0 ) ) / 12.0 ) );
				float lerpResult10498 = lerp( 0.001 , 0.6 , ( saturate( _HairSecondaryWidth ) * saturate( _HairSecondaryWidth ) ));
				float temp_output_10491_0 = ( temp_output_10466_0 + _HairSecondaryOffset );
				float temp_output_10499_0 = ddx( temp_output_10491_0 );
				float temp_output_10500_0 = ddy( temp_output_10491_0 );
				float temp_output_10507_0 = ( ( lerpResult10498 * lerpResult10498 ) + ( ( ( temp_output_10499_0 * temp_output_10499_0 ) + ( temp_output_10500_0 * temp_output_10500_0 ) ) / 12.0 ) );
				float temp_output_10520_0 = ( saturate( ( ( ( lerpResult10472 / sqrt( temp_output_10481_0 ) ) * exp( ( ( -0.5 * ( temp_output_10466_0 * temp_output_10466_0 ) ) / temp_output_10481_0 ) ) ) + ( ( ( lerpResult10498 / sqrt( temp_output_10507_0 ) ) * exp( ( ( -0.5 * ( temp_output_10491_0 * temp_output_10491_0 ) ) / temp_output_10507_0 ) ) ) * _HairSecondaryStrength ) ) ) * temp_output_10457_0 );
				float3 temp_cast_40 = (0.0).xxx;
				float3 temp_cast_41 = (0.0).xxx;
				float dotResult10565 = dot( max( temp_output_10410_0 , temp_cast_41 ) , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult10592 = lerp( ( lerpResult10558 + ( max( ( temp_output_10579_0 - lerpResult10558 ) , temp_cast_39 ) * saturate( ( ( temp_output_10520_0 * _HairHighlightStrength ) * ( max( temp_output_10410_0 , temp_cast_40 ) / ( 1.0 + ( dotResult10565 * 0.5 ) ) ) ) ) ) ) , ( temp_output_10579_0 * temp_output_10520_0 ) , step( 0.5 , _HairHighlightDebug ));
				float3 temp_cast_42 = (temp_output_10457_0).xxx;
				float3 lerpResult10595 = lerp( lerpResult10592 , temp_cast_42 , step( 1.5 , _HairHighlightDebug ));
				float3 temp_cast_43 = (temp_output_10413_0).xxx;
				float3 lerpResult10598 = lerp( lerpResult10595 , temp_cast_43 , step( 2.5 , _HairHighlightDebug ));
				float3 temp_cast_44 = (temp_output_10551_0).xxx;
				float3 lerpResult10601 = lerp( lerpResult10598 , temp_cast_44 , step( 3.5 , _HairHighlightDebug ));
				float3 temp_cast_45 = (( temp_output_10353_0 * temp_output_10457_0 )).xxx;
				float3 lerpResult10605 = lerp( lerpResult10601 , temp_cast_45 , step( 4.5 , _HairHighlightDebug ));
				float3 lerpResult10612 = lerp( lerpResult10605 , ( ( lerpResult10159 * 0.5 ) + 0.5 ) , step( 5.5 , _HairHighlightDebug ));
				float3 temp_cast_46 = (( 0.5 + temp_output_10359_0 )).xxx;
				float3 lerpResult10617 = lerp( lerpResult10612 , temp_cast_46 , step( 7.5 , _HairHighlightDebug ));
				float3 temp_cast_47 = (temp_output_10443_0).xxx;
				float3 lerpResult10620 = lerp( lerpResult10617 , temp_cast_47 , step( 8.5 , _HairHighlightDebug ));
				float3 temp_cast_48 = (1.0).xxx;
				float3 lerpResult10624 = lerp( lerpResult10620 , temp_cast_48 , step( 9.5 , _HairHighlightDebug ));
				float3 lerpResult10633 = lerp( temp_output_10552_0 , lerpResult10624 , ( step( 0.5 , _HairHighlightEnabled ) * max( step( 1E-12 , _HairHighlightStrength ) , step( 0.5 , _HairHighlightDebug ) ) ));
				float3 Emission15090 = lerpResult10633;
				
				float3 temp_cast_49 = (0.0).xxx;
				
				float Alpha15088 = (localPreserve_Current_RGBA2020).w;
				

				float3 BaseColor = temp_cast_0;
				float3 Normal = float3(0, 0, 1);
				float3 Emission = Emission15090;
				float3 Specular = temp_cast_49;
				float Metallic = 0;
				float Smoothness = 0.0;
				float Occlusion = 0.0;
				float Alpha = Alpha15088;
				float AlphaClipThreshold = 0.5;
				float AlphaClipThresholdShadow = 0.5;
				float3 BakedGI = 0;
				float3 RefractionColor = 1;
				float RefractionIndex = 1;
				float3 Transmission = 1;
				float3 Translucency = 1;

				#ifdef ASE_DEPTH_WRITE_ON
					float DepthValue = input.positionCS.z;
				#endif

				#ifdef _CLEARCOAT
					float CoatMask = 0;
					float CoatSmoothness = 0;
				#endif

				#ifdef _ALPHATEST_ON
					clip(Alpha - AlphaClipThreshold);
				#endif

				InputData inputData = (InputData)0;
				inputData.positionWS = WorldPosition;
				inputData.positionCS = input.positionCS;
				inputData.viewDirectionWS = WorldViewDirection;

				#ifdef _NORMALMAP
						#if _NORMAL_DROPOFF_TS
							inputData.normalWS = TransformTangentToWorld(Normal, half3x3(WorldTangent, WorldBiTangent, WorldNormal));
						#elif _NORMAL_DROPOFF_OS
							inputData.normalWS = TransformObjectToWorldNormal(Normal);
						#elif _NORMAL_DROPOFF_WS
							inputData.normalWS = Normal;
						#endif
					inputData.normalWS = NormalizeNormalPerPixel(inputData.normalWS);
				#else
					inputData.normalWS = WorldNormal;
				#endif

				#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
					inputData.shadowCoord = ShadowCoords;
				#elif defined(MAIN_LIGHT_CALCULATE_SHADOWS)
					inputData.shadowCoord = TransformWorldToShadowCoord(inputData.positionWS);
				#else
					inputData.shadowCoord = float4(0, 0, 0, 0);
				#endif

				#ifdef ASE_FOG
					inputData.fogCoord = InitializeInputDataFog(float4(inputData.positionWS, 1.0), input.fogFactorAndVertexLight.x);
				#endif
				#ifdef _ADDITIONAL_LIGHTS_VERTEX
					inputData.vertexLighting = input.fogFactorAndVertexLight.yzw;
				#endif

				#if defined(ENABLE_TERRAIN_PERPIXEL_NORMAL)
					float3 SH = SampleSH(inputData.normalWS.xyz);
				#else
					float3 SH = input.lightmapUVOrVertexSH.xyz;
				#endif

				#if defined(DYNAMICLIGHTMAP_ON)
					inputData.bakedGI = SAMPLE_GI(input.lightmapUVOrVertexSH.xy, input.dynamicLightmapUV.xy, SH, inputData.normalWS);
				#else
					inputData.bakedGI = SAMPLE_GI(input.lightmapUVOrVertexSH.xy, SH, inputData.normalWS);
				#endif

				#ifdef ASE_BAKEDGI
					inputData.bakedGI = BakedGI;
				#endif

				inputData.normalizedScreenSpaceUV = NormalizedScreenSpaceUV;
				inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUVOrVertexSH.xy);

				#if defined(DEBUG_DISPLAY)
					#if defined(DYNAMICLIGHTMAP_ON)
						inputData.dynamicLightmapUV = input.dynamicLightmapUV.xy;
					#endif
					#if defined(LIGHTMAP_ON)
						inputData.staticLightmapUV = input.lightmapUVOrVertexSH.xy;
					#else
						inputData.vertexSH = SH;
					#endif
				#endif

				SurfaceData surfaceData;
				surfaceData.albedo              = BaseColor;
				surfaceData.metallic            = saturate(Metallic);
				surfaceData.specular            = Specular;
				surfaceData.smoothness          = saturate(Smoothness),
				surfaceData.occlusion           = Occlusion,
				surfaceData.emission            = Emission,
				surfaceData.alpha               = saturate(Alpha);
				surfaceData.normalTS            = Normal;
				surfaceData.clearCoatMask       = 0;
				surfaceData.clearCoatSmoothness = 1;

				#ifdef _CLEARCOAT
					surfaceData.clearCoatMask       = saturate(CoatMask);
					surfaceData.clearCoatSmoothness = saturate(CoatSmoothness);
				#endif

				#ifdef _DBUFFER
					ApplyDecalToSurfaceData(input.positionCS, surfaceData, inputData);
				#endif

				#ifdef _ASE_LIGHTING_SIMPLE
					half4 color = UniversalFragmentBlinnPhong( inputData, surfaceData);
				#else
					half4 color = UniversalFragmentPBR( inputData, surfaceData);
				#endif

				#ifdef ASE_TRANSMISSION
				{
					float shadow = _TransmissionShadow;

					Light mainLight = GetMainLight( inputData.shadowCoord );
					float3 mainAtten = mainLight.color * mainLight.distanceAttenuation;
					mainAtten = lerp( mainAtten, mainAtten * mainLight.shadowAttenuation, shadow );
					half3 mainTransmission = max(0 , -dot(inputData.normalWS, mainLight.direction)) * mainAtten * Transmission;
					color.rgb += BaseColor * mainTransmission;

					#ifdef _ADDITIONAL_LIGHTS
						int transPixelLightCount = GetAdditionalLightsCount();
						for (int i = 0; i < transPixelLightCount; ++i)
						{
							Light light = GetAdditionalLight(i, inputData.positionWS, inputData.shadowMask);
							float3 atten = light.color * light.distanceAttenuation;
							atten = lerp( atten, atten * light.shadowAttenuation, shadow );

							half3 transmission = max(0 , -dot(inputData.normalWS, light.direction)) * atten * Transmission;
							color.rgb += BaseColor * transmission;
						}
					#endif
				}
				#endif

				#ifdef ASE_TRANSLUCENCY
				{
					float shadow = _TransShadow;
					float normal = _TransNormal;
					float scattering = _TransScattering;
					float direct = _TransDirect;
					float ambient = _TransAmbient;
					float strength = _TransStrength;

					Light mainLight = GetMainLight( inputData.shadowCoord );
					float3 mainAtten = mainLight.color * mainLight.distanceAttenuation;
					mainAtten = lerp( mainAtten, mainAtten * mainLight.shadowAttenuation, shadow );

					half3 mainLightDir = mainLight.direction + inputData.normalWS * normal;
					half mainVdotL = pow( saturate( dot( inputData.viewDirectionWS, -mainLightDir ) ), scattering );
					half3 mainTranslucency = mainAtten * ( mainVdotL * direct + inputData.bakedGI * ambient ) * Translucency;
					color.rgb += BaseColor * mainTranslucency * strength;

					#ifdef _ADDITIONAL_LIGHTS
						int transPixelLightCount = GetAdditionalLightsCount();
						for (int i = 0; i < transPixelLightCount; ++i)
						{
							Light light = GetAdditionalLight(i, inputData.positionWS, inputData.shadowMask);
							float3 atten = light.color * light.distanceAttenuation;
							atten = lerp( atten, atten * light.shadowAttenuation, shadow );

							half3 lightDir = light.direction + inputData.normalWS * normal;
							half VdotL = pow( saturate( dot( inputData.viewDirectionWS, -lightDir ) ), scattering );
							half3 translucency = atten * ( VdotL * direct + inputData.bakedGI * ambient ) * Translucency;
							color.rgb += BaseColor * translucency * strength;
						}
					#endif
				}
				#endif

				#ifdef ASE_REFRACTION
					float4 projScreenPos = ScreenPos / ScreenPos.w;
					float3 refractionOffset = ( RefractionIndex - 1.0 ) * mul( UNITY_MATRIX_V, float4( WorldNormal,0 ) ).xyz * ( 1.0 - dot( WorldNormal, WorldViewDirection ) );
					projScreenPos.xy += refractionOffset.xy;
					float3 refraction = SHADERGRAPH_SAMPLE_SCENE_COLOR( projScreenPos.xy ) * RefractionColor;
					color.rgb = lerp( refraction, color.rgb, color.a );
					color.a = 1;
				#endif

				#ifdef ASE_FINAL_COLOR_ALPHA_MULTIPLY
					color.rgb *= color.a;
				#endif

				#ifdef ASE_FOG
					#ifdef TERRAIN_SPLAT_ADDPASS
						color.rgb = MixFogColor(color.rgb, half3(0,0,0), inputData.fogCoord);
					#else
						color.rgb = MixFog(color.rgb, inputData.fogCoord);
					#endif
				#endif

				#ifdef ASE_DEPTH_WRITE_ON
					outputDepth = DepthValue;
				#endif

				return color;
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "DepthOnly"
			Tags { "LightMode"="DepthOnly" }

			ZWrite On
			ColorMask 0
			AlphaToMask Off

			HLSLPROGRAM
            #define _SPECULAR_SETUP 1
            #define _SURFACE_TYPE_TRANSPARENT 1
            #define _NORMAL_DROPOFF_TS 1
            #pragma multi_compile_instancing
            #define ASE_FOG 1
            #define _EMISSION
            #define ASE_VERSION 19801
            #define ASE_SRP_VERSION 120115
            #define ASE_USING_SAMPLING_MACROS 1

            #pragma multi_compile _ DOTS_INSTANCING_ON

			#pragma vertex vert
			#pragma fragment frag

			#if defined(_SPECULAR_SETUP) && defined(_ASE_LIGHTING_SIMPLE)
				#define _SPECULAR_COLOR 1
			#endif

			#define SHADERPASS SHADERPASS_DEPTHONLY

			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#define ASE_NEEDS_FRAG_WORLD_POSITION
			#define ASE_NEEDS_VERT_NORMAL
			#include "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl"
			#include "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl"


			#if defined(ASE_EARLY_Z_DEPTH_OPTIMIZE) && (SHADER_TARGET >= 45)
				#define ASE_SV_DEPTH SV_DepthLessEqual
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				float3 normalOS : NORMAL;
				float4 ase_tangent : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_color : COLOR;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float4 clipPosV : TEXCOORD0;
				float3 positionWS : TEXCOORD1;
				#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					float4 shadowCoord : TEXCOORD2;
				#endif
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_texcoord5 : TEXCOORD5;
				float4 ase_texcoord6 : TEXCOORD6;
				float4 ase_texcoord7 : TEXCOORD7;
				float4 ase_texcoord8 : TEXCOORD8;
				float4 ase_color : COLOR;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _Q2_110;
			float4 _HairFringeColorB;
			float4 _HairFringeColorA;
			float4 _HairHighlightColor;
			float4 _HairStrandTiling;
			float4 _HairUndercoatColor;
			float4 _Q2_108;
			float4 _Q2_106;
			float4 _Q2_165;
			float4 _Q2_SourceWorld;
			float4 _Q2_155;
			float4 _HairCenterOffset;
			float4 _Q2_161;
			float4 _Q2_163;
			float _HairSecondaryStrength;
			float _HairViewOffsetDown;
			float _HairViewOffsetUp;
			float _HairHighlightShift;
			float _HairUndercoatOffset;
			float _HairNoiseUV;
			float _Q2_171;
			float _HairStrandNoise;
			float _HairBandViewFalloff;
			float _HairDiffuseNormalInfluence;
			float _HairHighlightStrength;
			float _HairHighlightDarkInfluence;
			float _Q2_170;
			float _Q2_169;
			float _HairFringeStrengthA;
			float _Q2_167;
			float _HairFringeStrengthB;
			float _HairChromaticTint;
			float _HairHighlightWidth;
			float _HairSecondaryWidth;
			float _HairSecondaryOffset;
			float _HairLightTiltRightMax;
			float _HairUndercoatStrength;
			float _HairLightTiltLeftMax;
			float _HairUVFlowAxis;
			float _Q2_127;
			float _Q2_130;
			float _Q2_177;
			float _Q2_SceneEnvironment;
			float _Q2_LightingScale;
			float _Q2_160;
			float _Q2_162;
			float _Q2_176;
			float _Q2_164;
			float _Q2_191;
			float _HairUVFlowStrength;
			float _Q2_193;
			float _Q2_174;
			float _Q2_101;
			float _Q2_105;
			float _Q2_107;
			float _Q2_172;
			float _HairUndercoatWidth;
			float _HairHighlightDebug;
			float _HairRadialNormalBlend;
			float _HairDetailNormalStrength;
			float _HairStrandUV;
			float _Q2_175;
			float _HairHighlightEnabled;
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
			#endif
			#ifdef ASE_TESSELLATION
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			TEXTURE2D(_Tex2);
			SAMPLER(sampler_Tex2);
			TEXTURE2D(_Tex0);
			TEXTURE2D(_Tex1);
			TEXTURE2D(_Tex3);


			float4 Surface_Inputs2000( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4, float4 I5, float4 I6, float4 I7, float4 I8, float4 I9, float4 I10 )
			{
				return Q2InitSurface(I0,I1,I2,I3,I4,I5,I6,I7,I8,I9,I10);
			}
			
			float4 Diffuse_Texture_Linear168( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,HSUV(Q2Ctx,I0.x).xy);
			}
			
			float3 HSVToRGB( float3 c )
			{
				float4 K = float4( 1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0 );
				float3 p = abs( frac( c.xxx + K.xyz ) * 6.0 - K.www );
				return c.z * lerp( K.xxx, saturate( p - K.xxx ), c.y );
			}
			
			float3 RGBToHSV(float3 c)
			{
				float4 K = float4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
				float4 p = lerp( float4( c.bg, K.wz ), float4( c.gb, K.xy ), step( c.b, c.g ) );
				float4 q = lerp( float4( p.xyw, c.r ), float4( c.r, p.yzx ), step( p.x, c.r ) );
				float d = q.x - min( q.w, q.y );
				float e = 1.0e-10;
				return float3( abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
			}
			float4 HN_Cubic128( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex1,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex1_TexelSize);
			}
			
			float4 URP_Surface_T3076( float In0 )
			{
				return float4(Q2Ctx.T,0);
			}
			
			float4 URP_Surface_B3077( float In0 )
			{
				return float4(Q2Ctx.B,0);
			}
			
			float4 URP_Surface_geoN3078( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_Surface_geoN3089( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3105( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_MainLight_Direction3103( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_Additional_Diffuse3107( float4 I0 )
			{
				return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0);
			}
			
			float4 URP_SphericalHarmonics3109( float4 I0 )
			{
				return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0);
			}
			
			float4 FTM_Cubic102( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex3,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex3_TexelSize);
			}
			
			float4 Preserve_Current_RGBA2020( float4 I0, float4 I1 )
			{
				return Q2ToLitSurface(I0,I1.xy);
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				output.ase_texcoord3.xyz = ase_normalWS;
				float3 ase_tangentWS = TransformObjectToWorldDir( input.ase_tangent.xyz );
				output.ase_texcoord4.xyz = ase_tangentWS;
				float ase_tangentSign = input.ase_tangent.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				output.ase_texcoord5.xyz = ase_bitangentWS;
				
				output.ase_texcoord6.xy = input.ase_texcoord.xy;
				output.ase_texcoord6.zw = input.ase_texcoord1.xy;
				output.ase_texcoord7.xy = input.ase_texcoord2.xy;
				output.ase_texcoord7.zw = input.ase_texcoord3.xy;
				output.ase_texcoord8.xy = input.ase_texcoord4.xy;
				output.ase_color = input.ase_color;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				output.ase_texcoord3.w = 0;
				output.ase_texcoord4.w = 0;
				output.ase_texcoord5.w = 0;
				output.ase_texcoord8.zw = 0;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );

				#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					output.shadowCoord = GetShadowCoord( vertexInput );
				#endif

				output.positionCS = vertexInput.positionCS;
				output.clipPosV = vertexInput.positionCS;
				output.positionWS = vertexInput.positionWS;
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				float3 normalOS : NORMAL;
				float4 ase_tangent : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_color : COLOR;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.ase_tangent = input.ase_tangent;
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
				output.ase_texcoord4 = input.ase_texcoord4;
				output.ase_color = input.ase_color;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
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
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.ase_tangent = patch[0].ase_tangent * bary.x + patch[1].ase_tangent * bary.y + patch[2].ase_tangent * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				output.ase_texcoord1 = patch[0].ase_texcoord1 * bary.x + patch[1].ase_texcoord1 * bary.y + patch[2].ase_texcoord1 * bary.z;
				output.ase_texcoord2 = patch[0].ase_texcoord2 * bary.x + patch[1].ase_texcoord2 * bary.y + patch[2].ase_texcoord2 * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
				output.ase_texcoord4 = patch[0].ase_texcoord4 * bary.x + patch[1].ase_texcoord4 * bary.y + patch[2].ase_texcoord4 * bary.z;
				output.ase_color = patch[0].ase_color * bary.x + patch[1].ase_color * bary.y + patch[2].ase_color * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag(	PackedVaryings input
						#ifdef ASE_DEPTH_WRITE_ON
						,out float outputDepth : ASE_SV_DEPTH
						#endif
						, bool ase_vface : SV_IsFrontFace ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				float3 WorldPosition = input.positionWS;
				float4 ShadowCoords = float4( 0, 0, 0, 0 );
				float4 ClipPos = input.clipPosV;
				float4 ScreenPos = ComputeScreenPos( input.clipPosV );

				#if defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
						ShadowCoords = input.shadowCoord;
					#elif defined(MAIN_LIGHT_CALCULATE_SHADOWS)
						ShadowCoords = TransformWorldToShadowCoord( WorldPosition );
					#endif
				#endif

				float4 appendResult3020 = (float4((_Q2_110).rgb , 0.0));
				float4 temp_cast_0 = (_Q2_167).xxxx;
				float4 I0168 = temp_cast_0;
				float4 I02000 = float4( WorldPosition , 0.0 );
				float3 ase_normalWS = input.ase_texcoord3.xyz;
				float4 I12000 = float4( ase_normalWS , 0.0 );
				float3 ase_tangentWS = input.ase_texcoord4.xyz;
				float4 I22000 = float4( ase_tangentWS , 0.0 );
				float3 ase_bitangentWS = input.ase_texcoord5.xyz;
				float4 I32000 = float4( ase_bitangentWS , 0.0 );
				float2 texCoord2005 = input.ase_texcoord6.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I42000 = float4( texCoord2005, 0.0 , 0.0 );
				float2 texCoord2006 = input.ase_texcoord6.zw * float2( 1,1 ) + float2( 0,0 );
				float4 I52000 = float4( texCoord2006, 0.0 , 0.0 );
				float2 texCoord2007 = input.ase_texcoord7.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I62000 = float4( texCoord2007, 0.0 , 0.0 );
				float2 texCoord2008 = input.ase_texcoord7.zw * float2( 1,1 ) + float2( 0,0 );
				float4 I72000 = float4( texCoord2008, 0.0 , 0.0 );
				float2 texCoord2009 = input.ase_texcoord8.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I82000 = float4( texCoord2009, 0.0 , 0.0 );
				float4 temp_cast_10 = (ase_vface).xxxx;
				float4 I92000 = temp_cast_10;
				float4 I102000 = input.ase_color;
				float4 localSurface_Inputs2000 = Surface_Inputs2000( I02000 , I12000 , I22000 , I32000 , I42000 , I52000 , I62000 , I72000 , I82000 , I92000 , I102000 );
				float4 Surface15099 = localSurface_Inputs2000;
				float4 I1168 = Surface15099;
				TEXTURE2D(I2168) = _Tex0;
				float4 localDiffuse_Texture_Linear168 = Diffuse_Texture_Linear168( I0168 , I1168 , I2168 );
				float4 Diffuse15123 = localDiffuse_Texture_Linear168;
				float3 hsvTorgb3022 = RGBToHSV( (Diffuse15123).xyz );
				float3 hsvTorgb3036 = HSVToRGB( float3(frac( ( ( (hsvTorgb3022).x + (_Q2_169).x ) - 0.5 ) ),saturate( ( (hsvTorgb3022).y * (_Q2_170).x ) ),( (hsvTorgb3022).z * (_Q2_171).x )) );
				float3 lerpResult3039 = lerp( (Diffuse15123).xyz , hsvTorgb3036 , (_Q2_172).x);
				float4 appendResult3041 = (float4(lerpResult3039 , (Diffuse15123).w));
				float4 bright_HSV15133 = appendResult3041;
				float3 hsvTorgb3043 = RGBToHSV( (Diffuse15123).xyz );
				float3 hsvTorgb3057 = HSVToRGB( float3(frac( ( ( (hsvTorgb3043).x + (_Q2_174).x ) - 0.5 ) ),saturate( ( (hsvTorgb3043).y * (_Q2_175).x ) ),( (hsvTorgb3043).z * (_Q2_176).x )) );
				float3 lerpResult3060 = lerp( (Diffuse15123).xyz , hsvTorgb3057 , (_Q2_177).x);
				float4 appendResult3062 = (float4(lerpResult3060 , (Diffuse15123).w));
				float4 Dark_HSV15131 = appendResult3062;
				float4 temp_cast_12 = (_Q2_127).xxxx;
				float4 I0128 = temp_cast_12;
				float4 I1128 = Surface15099;
				TEXTURE2D(I2128) = _Tex1;
				float4 localHN_Cubic128 = HN_Cubic128( I0128 , I1128 , I2128 );
				float In03076 = localHN_Cubic128.x;
				float4 localURP_Surface_T3076 = URP_Surface_T3076( In03076 );
				float temp_output_3063_0 = (_Q2_130).x;
				float In03077 = localHN_Cubic128.x;
				float4 localURP_Surface_B3077 = URP_Surface_B3077( In03077 );
				float In03078 = localHN_Cubic128.x;
				float4 localURP_Surface_geoN3078 = URP_Surface_geoN3078( In03078 );
				float3 normalizeResult3086 = normalize( ( ( ( (localURP_Surface_T3076).xyz * ( ( ( (localHN_Cubic128).x * 2.0 ) - 1.0 ) * temp_output_3063_0 ) ) + ( (localURP_Surface_B3077).xyz * ( ( 1.0 - ( (localHN_Cubic128).y * 2.0 ) ) * temp_output_3063_0 ) ) ) + (localURP_Surface_geoN3078).xyz ) );
				float4 appendResult3088 = (float4(normalizeResult3086 , 1.0));
				float4 TBN15101 = appendResult3088;
				float In03089 = TBN15101.x;
				float4 localURP_Surface_geoN3089 = URP_Surface_geoN3089( In03089 );
				float3 temp_output_3091_0 = (TBN15101).xyz;
				float dotResult3095 = dot( temp_output_3091_0 , temp_output_3091_0 );
				float dotResult3093 = dot( temp_output_3091_0 , temp_output_3091_0 );
				float3 lerpResult3100 = lerp( (localURP_Surface_geoN3089).xyz , ( temp_output_3091_0 / sqrt( max( dotResult3095 , 1E-12 ) ) ) , step( 1E-08 , dotResult3093 ));
				float4 I03105 = float4( lerpResult3100 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3105 = URP_MainLight_Shadowed_Radiance3105( I03105 );
				float4 I03103 = float4( lerpResult3100 , 0.0 );
				float4 localURP_MainLight_Direction3103 = URP_MainLight_Direction3103( I03103 );
				float dotResult3111 = dot( lerpResult3100 , (localURP_MainLight_Direction3103).xyz );
				float4 I03107 = float4( lerpResult3100 , 0.0 );
				float4 localURP_Additional_Diffuse3107 = URP_Additional_Diffuse3107( I03107 );
				float4 I03109 = float4( lerpResult3100 , 0.0 );
				float4 localURP_SphericalHarmonics3109 = URP_SphericalHarmonics3109( I03109 );
				float3 lerpResult3116 = lerp( (_Q2_SourceWorld).rgb , (localURP_SphericalHarmonics3109).xyz , saturate( (_Q2_SceneEnvironment).x ));
				float4 appendResult3125 = (float4(( ( ( (_Q2_155).rgb * ( ( ( (localURP_MainLight_Shadowed_Radiance3105).xyz * saturate( dotResult3111 ) ) + (localURP_Additional_Diffuse3107).xyz ) + lerpResult3116 ) ) * 0.3183099 ) * (_Q2_LightingScale).x ) , 1.0));
				float4 MainColor15110 = appendResult3125;
				float3 hsvTorgb3127 = RGBToHSV( (MainColor15110).xyz );
				float4 appendResult3129 = (float4(hsvTorgb3127 , (MainColor15110).w));
				float4 MainHSV15118 = appendResult3129;
				float4 Node15915121 = (MainHSV15118).zzzz;
				float dotResult3133 = dot( (Node15915121).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3143 = lerp( _Q2_161 , _Q2_163 , saturate( ( ( dotResult3133 - (_Q2_160).x ) / max( ( (_Q2_162).x - (_Q2_160).x ) , 1E-07 ) ) ));
				float4 lerpResult3153 = lerp( lerpResult3143 , _Q2_165 , saturate( ( ( dotResult3133 - (_Q2_162).x ) / max( ( (_Q2_164).x - (_Q2_162).x ) , 1E-07 ) ) ));
				float4 three_valeur15135 = lerpResult3153;
				float dotResult3156 = dot( (three_valeur15135).rgb , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3158 = lerp( bright_HSV15133 , Dark_HSV15131 , saturate( dotResult3156 ));
				float4 appendResult3500 = (float4(lerpResult3158.xyz , (lerpResult3158).w));
				float4 DarkAndBlight15138 = appendResult3500;
				float4 Node18915116 = (MainHSV15118).xxxx;
				float4 Node_19015114 = (MainHSV15118).yyyy;
				float3 hsvTorgb3506 = HSVToRGB( float3((Node18915116).x,(Node_19015114).x,(_Q2_191).x) );
				float4 appendResult3508 = (float4(hsvTorgb3506 , 1.0));
				float4 HSV15112 = appendResult3508;
				float dotResult3511 = dot( (_Q2_193).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3516 = lerp( float3(1,1,1) , (HSV15112).xyz , saturate( dotResult3511 ));
				float4 appendResult3519 = (float4(( (DarkAndBlight15138).xyz * lerpResult3516 ) , (DarkAndBlight15138).w));
				float4 temp_cast_22 = (_Q2_101).xxxx;
				float4 I0102 = temp_cast_22;
				float4 I1102 = Surface15099;
				TEXTURE2D(I2102) = _Tex3;
				float4 localFTM_Cubic102 = FTM_Cubic102( I0102 , I1102 , I2102 );
				float dotResult3003 = dot( ((localFTM_Cubic102).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3013 = lerp( _Q2_106 , _Q2_108 , saturate( ( ( dotResult3003 - (_Q2_105).x ) / max( ( (_Q2_107).x - (_Q2_105).x ) , 1E-07 ) ) ));
				float4 AlphaHSV15129 = lerpResult3013;
				float dotResult3016 = dot( (AlphaHSV15129).rgb , float3(0.2126,0.7152,0.0722) );
				float temp_output_3017_0 = saturate( dotResult3016 );
				float3 lerpResult3528 = lerp( ( (appendResult3020).xyz * (appendResult3020).w ) , (appendResult3519).xyz , temp_output_3017_0);
				float dotResult3522 = dot( (appendResult3020).xyz , float3(0.2126,0.7152,0.0722) );
				float4 appendResult3535 = (float4(lerpResult3528 , ( 1.0 - ( ( ( 1.0 - temp_output_3017_0 ) * ( 1.0 - (appendResult3020).w ) ) * saturate( dotResult3522 ) ) )));
				float4 Alphasurface15094 = appendResult3535;
				float4 I02020 = Alphasurface15094;
				float4 localURP_Exact_Screen_UV2030 = ( float4(GetNormalizedScreenSpaceUV(input.positionCS),0,0) );
				float4 I12020 = localURP_Exact_Screen_UV2030;
				float4 localPreserve_Current_RGBA2020 = Preserve_Current_RGBA2020( I02020 , I12020 );
				float Alpha15088 = (localPreserve_Current_RGBA2020).w;
				

				float Alpha = Alpha15088;
				float AlphaClipThreshold = 0.5;

				#ifdef ASE_DEPTH_WRITE_ON
					float DepthValue = input.positionCS.z;
				#endif

				#ifdef _ALPHATEST_ON
					clip(Alpha - AlphaClipThreshold);
				#endif

				#if defined(LOD_FADE_CROSSFADE)
					LODDitheringTransition( input.positionCS.xyz, unity_LODFade.x );
				#endif

				#ifdef ASE_DEPTH_WRITE_ON
					outputDepth = DepthValue;
				#endif

				return 0;
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "Universal2D"
			Tags { "LightMode"="Universal2D" }

			Blend SrcAlpha OneMinusSrcAlpha, One OneMinusSrcAlpha
			ZWrite Off
			ZTest LEqual
			Offset 0 , 0
			ColorMask RGBA

			HLSLPROGRAM

			#define _SPECULAR_SETUP 1
			#define _SURFACE_TYPE_TRANSPARENT 1
			#define _NORMAL_DROPOFF_TS 1
			#define ASE_FOG 1
			#define _EMISSION
			#define ASE_VERSION 19801
			#define ASE_SRP_VERSION 120115
			#define ASE_USING_SAMPLING_MACROS 1


			#pragma vertex vert
			#pragma fragment frag

			#if defined(_SPECULAR_SETUP) && defined(_ASE_LIGHTING_SIMPLE)
				#define _SPECULAR_COLOR 1
			#endif

			#define SHADERPASS SHADERPASS_2D

			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#define ASE_NEEDS_FRAG_WORLD_POSITION
			#define ASE_NEEDS_VERT_NORMAL
			#include "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl"
			#include "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl"


			struct Attributes
			{
				float4 positionOS : POSITION;
				float3 normalOS : NORMAL;
				float4 ase_tangent : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_color : COLOR;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				#if defined(ASE_NEEDS_FRAG_WORLD_POSITION)
					float3 positionWS : TEXCOORD0;
				#endif
				#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					float4 shadowCoord : TEXCOORD1;
				#endif
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_texcoord5 : TEXCOORD5;
				float4 ase_texcoord6 : TEXCOORD6;
				float4 ase_texcoord7 : TEXCOORD7;
				float4 ase_color : COLOR;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _Q2_110;
			float4 _HairFringeColorB;
			float4 _HairFringeColorA;
			float4 _HairHighlightColor;
			float4 _HairStrandTiling;
			float4 _HairUndercoatColor;
			float4 _Q2_108;
			float4 _Q2_106;
			float4 _Q2_165;
			float4 _Q2_SourceWorld;
			float4 _Q2_155;
			float4 _HairCenterOffset;
			float4 _Q2_161;
			float4 _Q2_163;
			float _HairSecondaryStrength;
			float _HairViewOffsetDown;
			float _HairViewOffsetUp;
			float _HairHighlightShift;
			float _HairUndercoatOffset;
			float _HairNoiseUV;
			float _Q2_171;
			float _HairStrandNoise;
			float _HairBandViewFalloff;
			float _HairDiffuseNormalInfluence;
			float _HairHighlightStrength;
			float _HairHighlightDarkInfluence;
			float _Q2_170;
			float _Q2_169;
			float _HairFringeStrengthA;
			float _Q2_167;
			float _HairFringeStrengthB;
			float _HairChromaticTint;
			float _HairHighlightWidth;
			float _HairSecondaryWidth;
			float _HairSecondaryOffset;
			float _HairLightTiltRightMax;
			float _HairUndercoatStrength;
			float _HairLightTiltLeftMax;
			float _HairUVFlowAxis;
			float _Q2_127;
			float _Q2_130;
			float _Q2_177;
			float _Q2_SceneEnvironment;
			float _Q2_LightingScale;
			float _Q2_160;
			float _Q2_162;
			float _Q2_176;
			float _Q2_164;
			float _Q2_191;
			float _HairUVFlowStrength;
			float _Q2_193;
			float _Q2_174;
			float _Q2_101;
			float _Q2_105;
			float _Q2_107;
			float _Q2_172;
			float _HairUndercoatWidth;
			float _HairHighlightDebug;
			float _HairRadialNormalBlend;
			float _HairDetailNormalStrength;
			float _HairStrandUV;
			float _Q2_175;
			float _HairHighlightEnabled;
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
			#endif
			#ifdef ASE_TESSELLATION
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			TEXTURE2D(_Tex2);
			SAMPLER(sampler_Tex2);
			TEXTURE2D(_Tex0);
			TEXTURE2D(_Tex1);
			TEXTURE2D(_Tex3);


			float4 Surface_Inputs2000( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4, float4 I5, float4 I6, float4 I7, float4 I8, float4 I9, float4 I10 )
			{
				return Q2InitSurface(I0,I1,I2,I3,I4,I5,I6,I7,I8,I9,I10);
			}
			
			float4 Diffuse_Texture_Linear168( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,HSUV(Q2Ctx,I0.x).xy);
			}
			
			float3 HSVToRGB( float3 c )
			{
				float4 K = float4( 1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0 );
				float3 p = abs( frac( c.xxx + K.xyz ) * 6.0 - K.www );
				return c.z * lerp( K.xxx, saturate( p - K.xxx ), c.y );
			}
			
			float3 RGBToHSV(float3 c)
			{
				float4 K = float4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
				float4 p = lerp( float4( c.bg, K.wz ), float4( c.gb, K.xy ), step( c.b, c.g ) );
				float4 q = lerp( float4( p.xyw, c.r ), float4( c.r, p.yzx ), step( p.x, c.r ) );
				float d = q.x - min( q.w, q.y );
				float e = 1.0e-10;
				return float3( abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
			}
			float4 HN_Cubic128( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex1,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex1_TexelSize);
			}
			
			float4 URP_Surface_T3076( float In0 )
			{
				return float4(Q2Ctx.T,0);
			}
			
			float4 URP_Surface_B3077( float In0 )
			{
				return float4(Q2Ctx.B,0);
			}
			
			float4 URP_Surface_geoN3078( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_Surface_geoN3089( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3105( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_MainLight_Direction3103( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_Additional_Diffuse3107( float4 I0 )
			{
				return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0);
			}
			
			float4 URP_SphericalHarmonics3109( float4 I0 )
			{
				return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0);
			}
			
			float4 FTM_Cubic102( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex3,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex3_TexelSize);
			}
			
			float4 Preserve_Current_RGBA2020( float4 I0, float4 I1 )
			{
				return Q2ToLitSurface(I0,I1.xy);
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID( input );
				UNITY_TRANSFER_INSTANCE_ID( input, output );
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO( output );

				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				output.ase_texcoord2.xyz = ase_normalWS;
				float3 ase_tangentWS = TransformObjectToWorldDir( input.ase_tangent.xyz );
				output.ase_texcoord3.xyz = ase_tangentWS;
				float ase_tangentSign = input.ase_tangent.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				output.ase_texcoord4.xyz = ase_bitangentWS;
				
				output.ase_texcoord5.xy = input.ase_texcoord.xy;
				output.ase_texcoord5.zw = input.ase_texcoord1.xy;
				output.ase_texcoord6.xy = input.ase_texcoord2.xy;
				output.ase_texcoord6.zw = input.ase_texcoord3.xy;
				output.ase_texcoord7.xy = input.ase_texcoord4.xy;
				output.ase_color = input.ase_color;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				output.ase_texcoord2.w = 0;
				output.ase_texcoord3.w = 0;
				output.ase_texcoord4.w = 0;
				output.ase_texcoord7.zw = 0;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );

				#if defined(ASE_NEEDS_FRAG_WORLD_POSITION)
					output.positionWS = vertexInput.positionWS;
				#endif

				#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					output.shadowCoord = GetShadowCoord( vertexInput );
				#endif

				output.positionCS = vertexInput.positionCS;
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				float3 normalOS : NORMAL;
				float4 ase_tangent : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_color : COLOR;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.ase_tangent = input.ase_tangent;
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
				output.ase_texcoord4 = input.ase_texcoord4;
				output.ase_color = input.ase_color;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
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
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.ase_tangent = patch[0].ase_tangent * bary.x + patch[1].ase_tangent * bary.y + patch[2].ase_tangent * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				output.ase_texcoord1 = patch[0].ase_texcoord1 * bary.x + patch[1].ase_texcoord1 * bary.y + patch[2].ase_texcoord1 * bary.z;
				output.ase_texcoord2 = patch[0].ase_texcoord2 * bary.x + patch[1].ase_texcoord2 * bary.y + patch[2].ase_texcoord2 * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
				output.ase_texcoord4 = patch[0].ase_texcoord4 * bary.x + patch[1].ase_texcoord4 * bary.y + patch[2].ase_texcoord4 * bary.z;
				output.ase_color = patch[0].ase_color * bary.x + patch[1].ase_color * bary.y + patch[2].ase_color * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag(PackedVaryings input , bool ase_vface : SV_IsFrontFace ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID( input );
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				#if defined(ASE_NEEDS_FRAG_WORLD_POSITION)
					float3 WorldPosition = input.positionWS;
				#endif

				float4 ShadowCoords = float4( 0, 0, 0, 0 );

				#if defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
						ShadowCoords = input.shadowCoord;
					#elif defined(MAIN_LIGHT_CALCULATE_SHADOWS)
						ShadowCoords = TransformWorldToShadowCoord( WorldPosition );
					#endif
				#endif

				float3 temp_cast_0 = (0.0).xxx;
				
				float4 appendResult3020 = (float4((_Q2_110).rgb , 0.0));
				float4 temp_cast_1 = (_Q2_167).xxxx;
				float4 I0168 = temp_cast_1;
				float4 I02000 = float4( WorldPosition , 0.0 );
				float3 ase_normalWS = input.ase_texcoord2.xyz;
				float4 I12000 = float4( ase_normalWS , 0.0 );
				float3 ase_tangentWS = input.ase_texcoord3.xyz;
				float4 I22000 = float4( ase_tangentWS , 0.0 );
				float3 ase_bitangentWS = input.ase_texcoord4.xyz;
				float4 I32000 = float4( ase_bitangentWS , 0.0 );
				float2 texCoord2005 = input.ase_texcoord5.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I42000 = float4( texCoord2005, 0.0 , 0.0 );
				float2 texCoord2006 = input.ase_texcoord5.zw * float2( 1,1 ) + float2( 0,0 );
				float4 I52000 = float4( texCoord2006, 0.0 , 0.0 );
				float2 texCoord2007 = input.ase_texcoord6.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I62000 = float4( texCoord2007, 0.0 , 0.0 );
				float2 texCoord2008 = input.ase_texcoord6.zw * float2( 1,1 ) + float2( 0,0 );
				float4 I72000 = float4( texCoord2008, 0.0 , 0.0 );
				float2 texCoord2009 = input.ase_texcoord7.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I82000 = float4( texCoord2009, 0.0 , 0.0 );
				float4 temp_cast_11 = (ase_vface).xxxx;
				float4 I92000 = temp_cast_11;
				float4 I102000 = input.ase_color;
				float4 localSurface_Inputs2000 = Surface_Inputs2000( I02000 , I12000 , I22000 , I32000 , I42000 , I52000 , I62000 , I72000 , I82000 , I92000 , I102000 );
				float4 Surface15099 = localSurface_Inputs2000;
				float4 I1168 = Surface15099;
				TEXTURE2D(I2168) = _Tex0;
				float4 localDiffuse_Texture_Linear168 = Diffuse_Texture_Linear168( I0168 , I1168 , I2168 );
				float4 Diffuse15123 = localDiffuse_Texture_Linear168;
				float3 hsvTorgb3022 = RGBToHSV( (Diffuse15123).xyz );
				float3 hsvTorgb3036 = HSVToRGB( float3(frac( ( ( (hsvTorgb3022).x + (_Q2_169).x ) - 0.5 ) ),saturate( ( (hsvTorgb3022).y * (_Q2_170).x ) ),( (hsvTorgb3022).z * (_Q2_171).x )) );
				float3 lerpResult3039 = lerp( (Diffuse15123).xyz , hsvTorgb3036 , (_Q2_172).x);
				float4 appendResult3041 = (float4(lerpResult3039 , (Diffuse15123).w));
				float4 bright_HSV15133 = appendResult3041;
				float3 hsvTorgb3043 = RGBToHSV( (Diffuse15123).xyz );
				float3 hsvTorgb3057 = HSVToRGB( float3(frac( ( ( (hsvTorgb3043).x + (_Q2_174).x ) - 0.5 ) ),saturate( ( (hsvTorgb3043).y * (_Q2_175).x ) ),( (hsvTorgb3043).z * (_Q2_176).x )) );
				float3 lerpResult3060 = lerp( (Diffuse15123).xyz , hsvTorgb3057 , (_Q2_177).x);
				float4 appendResult3062 = (float4(lerpResult3060 , (Diffuse15123).w));
				float4 Dark_HSV15131 = appendResult3062;
				float4 temp_cast_13 = (_Q2_127).xxxx;
				float4 I0128 = temp_cast_13;
				float4 I1128 = Surface15099;
				TEXTURE2D(I2128) = _Tex1;
				float4 localHN_Cubic128 = HN_Cubic128( I0128 , I1128 , I2128 );
				float In03076 = localHN_Cubic128.x;
				float4 localURP_Surface_T3076 = URP_Surface_T3076( In03076 );
				float temp_output_3063_0 = (_Q2_130).x;
				float In03077 = localHN_Cubic128.x;
				float4 localURP_Surface_B3077 = URP_Surface_B3077( In03077 );
				float In03078 = localHN_Cubic128.x;
				float4 localURP_Surface_geoN3078 = URP_Surface_geoN3078( In03078 );
				float3 normalizeResult3086 = normalize( ( ( ( (localURP_Surface_T3076).xyz * ( ( ( (localHN_Cubic128).x * 2.0 ) - 1.0 ) * temp_output_3063_0 ) ) + ( (localURP_Surface_B3077).xyz * ( ( 1.0 - ( (localHN_Cubic128).y * 2.0 ) ) * temp_output_3063_0 ) ) ) + (localURP_Surface_geoN3078).xyz ) );
				float4 appendResult3088 = (float4(normalizeResult3086 , 1.0));
				float4 TBN15101 = appendResult3088;
				float In03089 = TBN15101.x;
				float4 localURP_Surface_geoN3089 = URP_Surface_geoN3089( In03089 );
				float3 temp_output_3091_0 = (TBN15101).xyz;
				float dotResult3095 = dot( temp_output_3091_0 , temp_output_3091_0 );
				float dotResult3093 = dot( temp_output_3091_0 , temp_output_3091_0 );
				float3 lerpResult3100 = lerp( (localURP_Surface_geoN3089).xyz , ( temp_output_3091_0 / sqrt( max( dotResult3095 , 1E-12 ) ) ) , step( 1E-08 , dotResult3093 ));
				float4 I03105 = float4( lerpResult3100 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3105 = URP_MainLight_Shadowed_Radiance3105( I03105 );
				float4 I03103 = float4( lerpResult3100 , 0.0 );
				float4 localURP_MainLight_Direction3103 = URP_MainLight_Direction3103( I03103 );
				float dotResult3111 = dot( lerpResult3100 , (localURP_MainLight_Direction3103).xyz );
				float4 I03107 = float4( lerpResult3100 , 0.0 );
				float4 localURP_Additional_Diffuse3107 = URP_Additional_Diffuse3107( I03107 );
				float4 I03109 = float4( lerpResult3100 , 0.0 );
				float4 localURP_SphericalHarmonics3109 = URP_SphericalHarmonics3109( I03109 );
				float3 lerpResult3116 = lerp( (_Q2_SourceWorld).rgb , (localURP_SphericalHarmonics3109).xyz , saturate( (_Q2_SceneEnvironment).x ));
				float4 appendResult3125 = (float4(( ( ( (_Q2_155).rgb * ( ( ( (localURP_MainLight_Shadowed_Radiance3105).xyz * saturate( dotResult3111 ) ) + (localURP_Additional_Diffuse3107).xyz ) + lerpResult3116 ) ) * 0.3183099 ) * (_Q2_LightingScale).x ) , 1.0));
				float4 MainColor15110 = appendResult3125;
				float3 hsvTorgb3127 = RGBToHSV( (MainColor15110).xyz );
				float4 appendResult3129 = (float4(hsvTorgb3127 , (MainColor15110).w));
				float4 MainHSV15118 = appendResult3129;
				float4 Node15915121 = (MainHSV15118).zzzz;
				float dotResult3133 = dot( (Node15915121).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3143 = lerp( _Q2_161 , _Q2_163 , saturate( ( ( dotResult3133 - (_Q2_160).x ) / max( ( (_Q2_162).x - (_Q2_160).x ) , 1E-07 ) ) ));
				float4 lerpResult3153 = lerp( lerpResult3143 , _Q2_165 , saturate( ( ( dotResult3133 - (_Q2_162).x ) / max( ( (_Q2_164).x - (_Q2_162).x ) , 1E-07 ) ) ));
				float4 three_valeur15135 = lerpResult3153;
				float dotResult3156 = dot( (three_valeur15135).rgb , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3158 = lerp( bright_HSV15133 , Dark_HSV15131 , saturate( dotResult3156 ));
				float4 appendResult3500 = (float4(lerpResult3158.xyz , (lerpResult3158).w));
				float4 DarkAndBlight15138 = appendResult3500;
				float4 Node18915116 = (MainHSV15118).xxxx;
				float4 Node_19015114 = (MainHSV15118).yyyy;
				float3 hsvTorgb3506 = HSVToRGB( float3((Node18915116).x,(Node_19015114).x,(_Q2_191).x) );
				float4 appendResult3508 = (float4(hsvTorgb3506 , 1.0));
				float4 HSV15112 = appendResult3508;
				float dotResult3511 = dot( (_Q2_193).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3516 = lerp( float3(1,1,1) , (HSV15112).xyz , saturate( dotResult3511 ));
				float4 appendResult3519 = (float4(( (DarkAndBlight15138).xyz * lerpResult3516 ) , (DarkAndBlight15138).w));
				float4 temp_cast_23 = (_Q2_101).xxxx;
				float4 I0102 = temp_cast_23;
				float4 I1102 = Surface15099;
				TEXTURE2D(I2102) = _Tex3;
				float4 localFTM_Cubic102 = FTM_Cubic102( I0102 , I1102 , I2102 );
				float dotResult3003 = dot( ((localFTM_Cubic102).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3013 = lerp( _Q2_106 , _Q2_108 , saturate( ( ( dotResult3003 - (_Q2_105).x ) / max( ( (_Q2_107).x - (_Q2_105).x ) , 1E-07 ) ) ));
				float4 AlphaHSV15129 = lerpResult3013;
				float dotResult3016 = dot( (AlphaHSV15129).rgb , float3(0.2126,0.7152,0.0722) );
				float temp_output_3017_0 = saturate( dotResult3016 );
				float3 lerpResult3528 = lerp( ( (appendResult3020).xyz * (appendResult3020).w ) , (appendResult3519).xyz , temp_output_3017_0);
				float dotResult3522 = dot( (appendResult3020).xyz , float3(0.2126,0.7152,0.0722) );
				float4 appendResult3535 = (float4(lerpResult3528 , ( 1.0 - ( ( ( 1.0 - temp_output_3017_0 ) * ( 1.0 - (appendResult3020).w ) ) * saturate( dotResult3522 ) ) )));
				float4 Alphasurface15094 = appendResult3535;
				float4 I02020 = Alphasurface15094;
				float4 localURP_Exact_Screen_UV2030 = ( float4(GetNormalizedScreenSpaceUV(input.positionCS),0,0) );
				float4 I12020 = localURP_Exact_Screen_UV2030;
				float4 localPreserve_Current_RGBA2020 = Preserve_Current_RGBA2020( I02020 , I12020 );
				float Alpha15088 = (localPreserve_Current_RGBA2020).w;
				

				float3 BaseColor = temp_cast_0;
				float Alpha = Alpha15088;
				float AlphaClipThreshold = 0.5;

				half4 color = half4(BaseColor, Alpha );

				#ifdef _ALPHATEST_ON
					clip(Alpha - AlphaClipThreshold);
				#endif

				return color;
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "DepthNormals"
			Tags { "LightMode"="DepthNormalsOnly" }

			ZWrite On
			Blend One Zero
			ZTest LEqual
			ZWrite On

			HLSLPROGRAM
            #define _SPECULAR_SETUP 1
            #define _SURFACE_TYPE_TRANSPARENT 1
            #define _NORMAL_DROPOFF_TS 1
            #pragma multi_compile_instancing
            #define ASE_FOG 1
            #define _EMISSION
            #define ASE_VERSION 19801
            #define ASE_SRP_VERSION 120115
            #define ASE_USING_SAMPLING_MACROS 1

            #pragma multi_compile _ DOTS_INSTANCING_ON

			#pragma vertex vert
			#pragma fragment frag

			#if defined(_SPECULAR_SETUP) && defined(_ASE_LIGHTING_SIMPLE)
				#define _SPECULAR_COLOR 1
			#endif

			#define SHADERPASS SHADERPASS_DEPTHNORMALSONLY

			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#define ASE_NEEDS_FRAG_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_TANGENT
			#define ASE_NEEDS_VERT_NORMAL
			#define ASE_NEEDS_VERT_TANGENT
			#include "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl"
			#include "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl"


			#if defined(ASE_EARLY_Z_DEPTH_OPTIMIZE) && (SHADER_TARGET >= 45)
				#define ASE_SV_DEPTH SV_DepthLessEqual
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				float3 normalOS : NORMAL;
				float4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_color : COLOR;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float4 clipPosV : TEXCOORD0;
				float3 positionWS : TEXCOORD1;
				float3 normalWS : TEXCOORD2;
				float4 tangentWS : TEXCOORD3;
				#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					float4 shadowCoord : TEXCOORD4;
				#endif
				float4 ase_texcoord5 : TEXCOORD5;
				float4 ase_texcoord6 : TEXCOORD6;
				float4 ase_texcoord7 : TEXCOORD7;
				float4 ase_texcoord8 : TEXCOORD8;
				float4 ase_color : COLOR;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _Q2_110;
			float4 _HairFringeColorB;
			float4 _HairFringeColorA;
			float4 _HairHighlightColor;
			float4 _HairStrandTiling;
			float4 _HairUndercoatColor;
			float4 _Q2_108;
			float4 _Q2_106;
			float4 _Q2_165;
			float4 _Q2_SourceWorld;
			float4 _Q2_155;
			float4 _HairCenterOffset;
			float4 _Q2_161;
			float4 _Q2_163;
			float _HairSecondaryStrength;
			float _HairViewOffsetDown;
			float _HairViewOffsetUp;
			float _HairHighlightShift;
			float _HairUndercoatOffset;
			float _HairNoiseUV;
			float _Q2_171;
			float _HairStrandNoise;
			float _HairBandViewFalloff;
			float _HairDiffuseNormalInfluence;
			float _HairHighlightStrength;
			float _HairHighlightDarkInfluence;
			float _Q2_170;
			float _Q2_169;
			float _HairFringeStrengthA;
			float _Q2_167;
			float _HairFringeStrengthB;
			float _HairChromaticTint;
			float _HairHighlightWidth;
			float _HairSecondaryWidth;
			float _HairSecondaryOffset;
			float _HairLightTiltRightMax;
			float _HairUndercoatStrength;
			float _HairLightTiltLeftMax;
			float _HairUVFlowAxis;
			float _Q2_127;
			float _Q2_130;
			float _Q2_177;
			float _Q2_SceneEnvironment;
			float _Q2_LightingScale;
			float _Q2_160;
			float _Q2_162;
			float _Q2_176;
			float _Q2_164;
			float _Q2_191;
			float _HairUVFlowStrength;
			float _Q2_193;
			float _Q2_174;
			float _Q2_101;
			float _Q2_105;
			float _Q2_107;
			float _Q2_172;
			float _HairUndercoatWidth;
			float _HairHighlightDebug;
			float _HairRadialNormalBlend;
			float _HairDetailNormalStrength;
			float _HairStrandUV;
			float _Q2_175;
			float _HairHighlightEnabled;
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
			#endif
			#ifdef ASE_TESSELLATION
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			TEXTURE2D(_Tex2);
			SAMPLER(sampler_Tex2);
			TEXTURE2D(_Tex0);
			TEXTURE2D(_Tex1);
			TEXTURE2D(_Tex3);


			float4 Surface_Inputs2000( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4, float4 I5, float4 I6, float4 I7, float4 I8, float4 I9, float4 I10 )
			{
				return Q2InitSurface(I0,I1,I2,I3,I4,I5,I6,I7,I8,I9,I10);
			}
			
			float4 Diffuse_Texture_Linear168( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,HSUV(Q2Ctx,I0.x).xy);
			}
			
			float3 HSVToRGB( float3 c )
			{
				float4 K = float4( 1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0 );
				float3 p = abs( frac( c.xxx + K.xyz ) * 6.0 - K.www );
				return c.z * lerp( K.xxx, saturate( p - K.xxx ), c.y );
			}
			
			float3 RGBToHSV(float3 c)
			{
				float4 K = float4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
				float4 p = lerp( float4( c.bg, K.wz ), float4( c.gb, K.xy ), step( c.b, c.g ) );
				float4 q = lerp( float4( p.xyw, c.r ), float4( c.r, p.yzx ), step( p.x, c.r ) );
				float d = q.x - min( q.w, q.y );
				float e = 1.0e-10;
				return float3( abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
			}
			float4 HN_Cubic128( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex1,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex1_TexelSize);
			}
			
			float4 URP_Surface_T3076( float In0 )
			{
				return float4(Q2Ctx.T,0);
			}
			
			float4 URP_Surface_B3077( float In0 )
			{
				return float4(Q2Ctx.B,0);
			}
			
			float4 URP_Surface_geoN3078( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_Surface_geoN3089( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3105( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_MainLight_Direction3103( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_Additional_Diffuse3107( float4 I0 )
			{
				return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0);
			}
			
			float4 URP_SphericalHarmonics3109( float4 I0 )
			{
				return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0);
			}
			
			float4 FTM_Cubic102( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex3,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex3_TexelSize);
			}
			
			float4 Preserve_Current_RGBA2020( float4 I0, float4 I1 )
			{
				return Q2ToLitSurface(I0,I1.xy);
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				float3 ase_tangentWS = TransformObjectToWorldDir( input.tangentOS.xyz );
				float ase_tangentSign = input.tangentOS.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				output.ase_texcoord5.xyz = ase_bitangentWS;
				
				output.ase_texcoord6.xy = input.ase_texcoord.xy;
				output.ase_texcoord6.zw = input.ase_texcoord1.xy;
				output.ase_texcoord7.xy = input.ase_texcoord2.xy;
				output.ase_texcoord7.zw = input.ase_texcoord3.xy;
				output.ase_texcoord8.xy = input.ase_texcoord4.xy;
				output.ase_color = input.ase_color;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				output.ase_texcoord5.w = 0;
				output.ase_texcoord8.zw = 0;
				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;
				input.tangentOS = input.tangentOS;

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );

				float3 normalWS = TransformObjectToWorldNormal( input.normalOS );
				float4 tangentWS = float4( TransformObjectToWorldDir( input.tangentOS.xyz ), input.tangentOS.w );

				#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR) && defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					output.shadowCoord = GetShadowCoord( vertexInput );
				#endif

				output.positionCS = vertexInput.positionCS;
				output.clipPosV = vertexInput.positionCS;
				output.positionWS = vertexInput.positionWS;
				output.normalWS = normalWS;
				output.tangentWS = tangentWS;
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				float3 normalOS : NORMAL;
				float4 tangentOS : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_color : COLOR;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.tangentOS = input.tangentOS;
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
				output.ase_texcoord4 = input.ase_texcoord4;
				output.ase_color = input.ase_color;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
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
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.tangentOS = patch[0].tangentOS * bary.x + patch[1].tangentOS * bary.y + patch[2].tangentOS * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				output.ase_texcoord1 = patch[0].ase_texcoord1 * bary.x + patch[1].ase_texcoord1 * bary.y + patch[2].ase_texcoord1 * bary.z;
				output.ase_texcoord2 = patch[0].ase_texcoord2 * bary.x + patch[1].ase_texcoord2 * bary.y + patch[2].ase_texcoord2 * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
				output.ase_texcoord4 = patch[0].ase_texcoord4 * bary.x + patch[1].ase_texcoord4 * bary.y + patch[2].ase_texcoord4 * bary.z;
				output.ase_color = patch[0].ase_color * bary.x + patch[1].ase_color * bary.y + patch[2].ase_color * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag(	PackedVaryings input
						#ifdef ASE_DEPTH_WRITE_ON
						,out float outputDepth : ASE_SV_DEPTH
						#endif
						, bool ase_vface : SV_IsFrontFace ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX( input );

				float4 ShadowCoords = float4( 0, 0, 0, 0 );
				float3 WorldNormal = input.normalWS;
				float4 WorldTangent = input.tangentWS;
				float3 WorldPosition = input.positionWS;
				float4 ClipPos = input.clipPosV;
				float4 ScreenPos = ComputeScreenPos( input.clipPosV );

				#if defined(ASE_NEEDS_FRAG_SHADOWCOORDS)
					#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
						ShadowCoords = input.shadowCoord;
					#elif defined(MAIN_LIGHT_CALCULATE_SHADOWS)
						ShadowCoords = TransformWorldToShadowCoord( WorldPosition );
					#endif
				#endif

				float4 appendResult3020 = (float4((_Q2_110).rgb , 0.0));
				float4 temp_cast_0 = (_Q2_167).xxxx;
				float4 I0168 = temp_cast_0;
				float4 I02000 = float4( WorldPosition , 0.0 );
				float4 I12000 = float4( WorldNormal , 0.0 );
				float4 I22000 = float4( WorldTangent.xyz , 0.0 );
				float3 ase_bitangentWS = input.ase_texcoord5.xyz;
				float4 I32000 = float4( ase_bitangentWS , 0.0 );
				float2 texCoord2005 = input.ase_texcoord6.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I42000 = float4( texCoord2005, 0.0 , 0.0 );
				float2 texCoord2006 = input.ase_texcoord6.zw * float2( 1,1 ) + float2( 0,0 );
				float4 I52000 = float4( texCoord2006, 0.0 , 0.0 );
				float2 texCoord2007 = input.ase_texcoord7.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I62000 = float4( texCoord2007, 0.0 , 0.0 );
				float2 texCoord2008 = input.ase_texcoord7.zw * float2( 1,1 ) + float2( 0,0 );
				float4 I72000 = float4( texCoord2008, 0.0 , 0.0 );
				float2 texCoord2009 = input.ase_texcoord8.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I82000 = float4( texCoord2009, 0.0 , 0.0 );
				float4 temp_cast_10 = (ase_vface).xxxx;
				float4 I92000 = temp_cast_10;
				float4 I102000 = input.ase_color;
				float4 localSurface_Inputs2000 = Surface_Inputs2000( I02000 , I12000 , I22000 , I32000 , I42000 , I52000 , I62000 , I72000 , I82000 , I92000 , I102000 );
				float4 Surface15099 = localSurface_Inputs2000;
				float4 I1168 = Surface15099;
				TEXTURE2D(I2168) = _Tex0;
				float4 localDiffuse_Texture_Linear168 = Diffuse_Texture_Linear168( I0168 , I1168 , I2168 );
				float4 Diffuse15123 = localDiffuse_Texture_Linear168;
				float3 hsvTorgb3022 = RGBToHSV( (Diffuse15123).xyz );
				float3 hsvTorgb3036 = HSVToRGB( float3(frac( ( ( (hsvTorgb3022).x + (_Q2_169).x ) - 0.5 ) ),saturate( ( (hsvTorgb3022).y * (_Q2_170).x ) ),( (hsvTorgb3022).z * (_Q2_171).x )) );
				float3 lerpResult3039 = lerp( (Diffuse15123).xyz , hsvTorgb3036 , (_Q2_172).x);
				float4 appendResult3041 = (float4(lerpResult3039 , (Diffuse15123).w));
				float4 bright_HSV15133 = appendResult3041;
				float3 hsvTorgb3043 = RGBToHSV( (Diffuse15123).xyz );
				float3 hsvTorgb3057 = HSVToRGB( float3(frac( ( ( (hsvTorgb3043).x + (_Q2_174).x ) - 0.5 ) ),saturate( ( (hsvTorgb3043).y * (_Q2_175).x ) ),( (hsvTorgb3043).z * (_Q2_176).x )) );
				float3 lerpResult3060 = lerp( (Diffuse15123).xyz , hsvTorgb3057 , (_Q2_177).x);
				float4 appendResult3062 = (float4(lerpResult3060 , (Diffuse15123).w));
				float4 Dark_HSV15131 = appendResult3062;
				float4 temp_cast_12 = (_Q2_127).xxxx;
				float4 I0128 = temp_cast_12;
				float4 I1128 = Surface15099;
				TEXTURE2D(I2128) = _Tex1;
				float4 localHN_Cubic128 = HN_Cubic128( I0128 , I1128 , I2128 );
				float In03076 = localHN_Cubic128.x;
				float4 localURP_Surface_T3076 = URP_Surface_T3076( In03076 );
				float temp_output_3063_0 = (_Q2_130).x;
				float In03077 = localHN_Cubic128.x;
				float4 localURP_Surface_B3077 = URP_Surface_B3077( In03077 );
				float In03078 = localHN_Cubic128.x;
				float4 localURP_Surface_geoN3078 = URP_Surface_geoN3078( In03078 );
				float3 normalizeResult3086 = normalize( ( ( ( (localURP_Surface_T3076).xyz * ( ( ( (localHN_Cubic128).x * 2.0 ) - 1.0 ) * temp_output_3063_0 ) ) + ( (localURP_Surface_B3077).xyz * ( ( 1.0 - ( (localHN_Cubic128).y * 2.0 ) ) * temp_output_3063_0 ) ) ) + (localURP_Surface_geoN3078).xyz ) );
				float4 appendResult3088 = (float4(normalizeResult3086 , 1.0));
				float4 TBN15101 = appendResult3088;
				float In03089 = TBN15101.x;
				float4 localURP_Surface_geoN3089 = URP_Surface_geoN3089( In03089 );
				float3 temp_output_3091_0 = (TBN15101).xyz;
				float dotResult3095 = dot( temp_output_3091_0 , temp_output_3091_0 );
				float dotResult3093 = dot( temp_output_3091_0 , temp_output_3091_0 );
				float3 lerpResult3100 = lerp( (localURP_Surface_geoN3089).xyz , ( temp_output_3091_0 / sqrt( max( dotResult3095 , 1E-12 ) ) ) , step( 1E-08 , dotResult3093 ));
				float4 I03105 = float4( lerpResult3100 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3105 = URP_MainLight_Shadowed_Radiance3105( I03105 );
				float4 I03103 = float4( lerpResult3100 , 0.0 );
				float4 localURP_MainLight_Direction3103 = URP_MainLight_Direction3103( I03103 );
				float dotResult3111 = dot( lerpResult3100 , (localURP_MainLight_Direction3103).xyz );
				float4 I03107 = float4( lerpResult3100 , 0.0 );
				float4 localURP_Additional_Diffuse3107 = URP_Additional_Diffuse3107( I03107 );
				float4 I03109 = float4( lerpResult3100 , 0.0 );
				float4 localURP_SphericalHarmonics3109 = URP_SphericalHarmonics3109( I03109 );
				float3 lerpResult3116 = lerp( (_Q2_SourceWorld).rgb , (localURP_SphericalHarmonics3109).xyz , saturate( (_Q2_SceneEnvironment).x ));
				float4 appendResult3125 = (float4(( ( ( (_Q2_155).rgb * ( ( ( (localURP_MainLight_Shadowed_Radiance3105).xyz * saturate( dotResult3111 ) ) + (localURP_Additional_Diffuse3107).xyz ) + lerpResult3116 ) ) * 0.3183099 ) * (_Q2_LightingScale).x ) , 1.0));
				float4 MainColor15110 = appendResult3125;
				float3 hsvTorgb3127 = RGBToHSV( (MainColor15110).xyz );
				float4 appendResult3129 = (float4(hsvTorgb3127 , (MainColor15110).w));
				float4 MainHSV15118 = appendResult3129;
				float4 Node15915121 = (MainHSV15118).zzzz;
				float dotResult3133 = dot( (Node15915121).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3143 = lerp( _Q2_161 , _Q2_163 , saturate( ( ( dotResult3133 - (_Q2_160).x ) / max( ( (_Q2_162).x - (_Q2_160).x ) , 1E-07 ) ) ));
				float4 lerpResult3153 = lerp( lerpResult3143 , _Q2_165 , saturate( ( ( dotResult3133 - (_Q2_162).x ) / max( ( (_Q2_164).x - (_Q2_162).x ) , 1E-07 ) ) ));
				float4 three_valeur15135 = lerpResult3153;
				float dotResult3156 = dot( (three_valeur15135).rgb , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3158 = lerp( bright_HSV15133 , Dark_HSV15131 , saturate( dotResult3156 ));
				float4 appendResult3500 = (float4(lerpResult3158.xyz , (lerpResult3158).w));
				float4 DarkAndBlight15138 = appendResult3500;
				float4 Node18915116 = (MainHSV15118).xxxx;
				float4 Node_19015114 = (MainHSV15118).yyyy;
				float3 hsvTorgb3506 = HSVToRGB( float3((Node18915116).x,(Node_19015114).x,(_Q2_191).x) );
				float4 appendResult3508 = (float4(hsvTorgb3506 , 1.0));
				float4 HSV15112 = appendResult3508;
				float dotResult3511 = dot( (_Q2_193).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3516 = lerp( float3(1,1,1) , (HSV15112).xyz , saturate( dotResult3511 ));
				float4 appendResult3519 = (float4(( (DarkAndBlight15138).xyz * lerpResult3516 ) , (DarkAndBlight15138).w));
				float4 temp_cast_22 = (_Q2_101).xxxx;
				float4 I0102 = temp_cast_22;
				float4 I1102 = Surface15099;
				TEXTURE2D(I2102) = _Tex3;
				float4 localFTM_Cubic102 = FTM_Cubic102( I0102 , I1102 , I2102 );
				float dotResult3003 = dot( ((localFTM_Cubic102).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3013 = lerp( _Q2_106 , _Q2_108 , saturate( ( ( dotResult3003 - (_Q2_105).x ) / max( ( (_Q2_107).x - (_Q2_105).x ) , 1E-07 ) ) ));
				float4 AlphaHSV15129 = lerpResult3013;
				float dotResult3016 = dot( (AlphaHSV15129).rgb , float3(0.2126,0.7152,0.0722) );
				float temp_output_3017_0 = saturate( dotResult3016 );
				float3 lerpResult3528 = lerp( ( (appendResult3020).xyz * (appendResult3020).w ) , (appendResult3519).xyz , temp_output_3017_0);
				float dotResult3522 = dot( (appendResult3020).xyz , float3(0.2126,0.7152,0.0722) );
				float4 appendResult3535 = (float4(lerpResult3528 , ( 1.0 - ( ( ( 1.0 - temp_output_3017_0 ) * ( 1.0 - (appendResult3020).w ) ) * saturate( dotResult3522 ) ) )));
				float4 Alphasurface15094 = appendResult3535;
				float4 I02020 = Alphasurface15094;
				float4 localURP_Exact_Screen_UV2030 = ( float4(GetNormalizedScreenSpaceUV(input.positionCS),0,0) );
				float4 I12020 = localURP_Exact_Screen_UV2030;
				float4 localPreserve_Current_RGBA2020 = Preserve_Current_RGBA2020( I02020 , I12020 );
				float Alpha15088 = (localPreserve_Current_RGBA2020).w;
				

				float3 Normal = float3(0, 0, 1);
				float Alpha = Alpha15088;
				float AlphaClipThreshold = 0.5;

				#ifdef ASE_DEPTH_WRITE_ON
					float DepthValue = input.positionCS.z;
				#endif

				#ifdef _ALPHATEST_ON
					clip(Alpha - AlphaClipThreshold);
				#endif

				#if defined(LOD_FADE_CROSSFADE)
					LODDitheringTransition( input.positionCS.xyz, unity_LODFade.x );
				#endif

				#ifdef ASE_DEPTH_WRITE_ON
					outputDepth = DepthValue;
				#endif

				#if defined(_GBUFFER_NORMALS_OCT)
					float2 octNormalWS = PackNormalOctQuadEncode(WorldNormal);
					float2 remappedOctNormalWS = saturate(octNormalWS * 0.5 + 0.5);
					half3 packedNormalWS = PackFloat2To888(remappedOctNormalWS);
					return half4(packedNormalWS, 0.0);
				#else
					#if defined(_NORMALMAP)
						#if _NORMAL_DROPOFF_TS
							float crossSign = (WorldTangent.w > 0.0 ? 1.0 : -1.0) * GetOddNegativeScale();
							float3 bitangent = crossSign * cross(WorldNormal.xyz, WorldTangent.xyz);
							float3 normalWS = TransformTangentToWorld(Normal, half3x3(WorldTangent.xyz, bitangent, WorldNormal.xyz));
						#elif _NORMAL_DROPOFF_OS
							float3 normalWS = TransformObjectToWorldNormal(Normal);
						#elif _NORMAL_DROPOFF_WS
							float3 normalWS = Normal;
						#endif
					#else
						float3 normalWS = WorldNormal;
					#endif
					return half4(NormalizeNormalPerPixel(normalWS), 0.0);
				#endif
			}
			ENDHLSL
		}

		
		Pass
		{
			
			Name "GBuffer"
			Tags { "LightMode"="UniversalGBuffer" }

			Blend SrcAlpha OneMinusSrcAlpha, One OneMinusSrcAlpha
			ZWrite Off
			ZTest LEqual
			Offset 0 , 0
			ColorMask RGBA
			

			HLSLPROGRAM
            #define _SPECULAR_SETUP 1
            #pragma shader_feature_local_fragment _SPECULARHIGHLIGHTS_OFF
            #pragma shader_feature_local_fragment _ENVIRONMENTREFLECTIONS_OFF
            #define _SURFACE_TYPE_TRANSPARENT 1
            #define _NORMAL_DROPOFF_TS 1
            #pragma shader_feature_local _RECEIVE_SHADOWS_OFF
            #pragma multi_compile_instancing
            #pragma instancing_options renderinglayer
            #pragma multi_compile_fog
            #define ASE_FOG 1
            #define _EMISSION
            #define ASE_VERSION 19801
            #define ASE_SRP_VERSION 120115
            #define ASE_USING_SAMPLING_MACROS 1

            #pragma multi_compile _ DOTS_INSTANCING_ON

			#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
			#pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING
			#pragma multi_compile_fragment _ _REFLECTION_PROBE_BOX_PROJECTION
			#pragma multi_compile_fragment _ _SHADOWS_SOFT
			#pragma multi_compile_fragment _ _DBUFFER_MRT1 _DBUFFER_MRT2 _DBUFFER_MRT3
			#pragma multi_compile_fragment _ _LIGHT_LAYERS
			#pragma multi_compile_fragment _ _RENDER_PASS_ENABLED

			#pragma multi_compile _ LIGHTMAP_SHADOW_MIXING
			#pragma multi_compile _ SHADOWS_SHADOWMASK
			#pragma multi_compile _ DIRLIGHTMAP_COMBINED
			#pragma multi_compile _ LIGHTMAP_ON
			#pragma multi_compile _ DYNAMICLIGHTMAP_ON
			#pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT

			#pragma vertex vert
			#pragma fragment frag

			#define SHADERPASS SHADERPASS_GBUFFER

			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Shadows.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DBuffer.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#if defined(UNITY_INSTANCING_ENABLED) && defined(_TERRAIN_INSTANCED_PERPIXEL_NORMAL)
				#define ENABLE_TERRAIN_PERPIXEL_NORMAL
			#endif

			#define ASE_NEEDS_FRAG_WORLD_POSITION
			#define ASE_NEEDS_FRAG_WORLD_NORMAL
			#define ASE_NEEDS_FRAG_WORLD_TANGENT
			#define ASE_NEEDS_FRAG_WORLD_BITANGENT
			#include "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl"
			#include "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl"


			#if defined(ASE_EARLY_Z_DEPTH_OPTIMIZE) && (SHADER_TARGET >= 45)
				#define ASE_SV_DEPTH SV_DepthLessEqual
				#define ASE_SV_POSITION_QUALIFIERS linear noperspective centroid
			#else
				#define ASE_SV_DEPTH SV_Depth
				#define ASE_SV_POSITION_QUALIFIERS
			#endif

			struct Attributes
			{
				float4 positionOS : POSITION;
				float3 normalOS : NORMAL;
				float4 tangentOS : TANGENT;
				float4 texcoord : TEXCOORD0;
				float4 texcoord1 : TEXCOORD1;
				float4 texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_color : COLOR;
				float4 ase_texcoord5 : TEXCOORD5;
				float4 ase_texcoord6 : TEXCOORD6;
				float4 ase_texcoord7 : TEXCOORD7;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				ASE_SV_POSITION_QUALIFIERS float4 positionCS : SV_POSITION;
				float4 clipPosV : TEXCOORD0;
				float4 lightmapUVOrVertexSH : TEXCOORD1;
				#if defined(ASE_FOG) || defined(_ADDITIONAL_LIGHTS_VERTEX)
					half4 fogFactorAndVertexLight : TEXCOORD2;
				#endif
				float4 tSpace0 : TEXCOORD3;
				float4 tSpace1 : TEXCOORD4;
				float4 tSpace2 : TEXCOORD5;
				#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
				float4 shadowCoord : TEXCOORD6;
				#endif
				#if defined(DYNAMICLIGHTMAP_ON)
				float2 dynamicLightmapUV : TEXCOORD7;
				#endif
				float4 ase_texcoord8 : TEXCOORD8;
				float4 ase_texcoord9 : TEXCOORD9;
				float4 ase_texcoord10 : TEXCOORD10;
				float4 ase_color : COLOR;
				float4 ase_texcoord11 : TEXCOORD11;
				float4 ase_texcoord12 : TEXCOORD12;
				float4 ase_texcoord13 : TEXCOORD13;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _Q2_110;
			float4 _HairFringeColorB;
			float4 _HairFringeColorA;
			float4 _HairHighlightColor;
			float4 _HairStrandTiling;
			float4 _HairUndercoatColor;
			float4 _Q2_108;
			float4 _Q2_106;
			float4 _Q2_165;
			float4 _Q2_SourceWorld;
			float4 _Q2_155;
			float4 _HairCenterOffset;
			float4 _Q2_161;
			float4 _Q2_163;
			float _HairSecondaryStrength;
			float _HairViewOffsetDown;
			float _HairViewOffsetUp;
			float _HairHighlightShift;
			float _HairUndercoatOffset;
			float _HairNoiseUV;
			float _Q2_171;
			float _HairStrandNoise;
			float _HairBandViewFalloff;
			float _HairDiffuseNormalInfluence;
			float _HairHighlightStrength;
			float _HairHighlightDarkInfluence;
			float _Q2_170;
			float _Q2_169;
			float _HairFringeStrengthA;
			float _Q2_167;
			float _HairFringeStrengthB;
			float _HairChromaticTint;
			float _HairHighlightWidth;
			float _HairSecondaryWidth;
			float _HairSecondaryOffset;
			float _HairLightTiltRightMax;
			float _HairUndercoatStrength;
			float _HairLightTiltLeftMax;
			float _HairUVFlowAxis;
			float _Q2_127;
			float _Q2_130;
			float _Q2_177;
			float _Q2_SceneEnvironment;
			float _Q2_LightingScale;
			float _Q2_160;
			float _Q2_162;
			float _Q2_176;
			float _Q2_164;
			float _Q2_191;
			float _HairUVFlowStrength;
			float _Q2_193;
			float _Q2_174;
			float _Q2_101;
			float _Q2_105;
			float _Q2_107;
			float _Q2_172;
			float _HairUndercoatWidth;
			float _HairHighlightDebug;
			float _HairRadialNormalBlend;
			float _HairDetailNormalStrength;
			float _HairStrandUV;
			float _Q2_175;
			float _HairHighlightEnabled;
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
			#endif
			#ifdef ASE_TESSELLATION
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			TEXTURE2D(_Tex2);
			SAMPLER(sampler_Tex2);
			TEXTURE2D(_Tex0);
			TEXTURE2D(_Tex1);
			TEXTURE2D(_Tex3);


			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/UnityGBuffer.hlsl"

			float4 Surface_Inputs2000( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4, float4 I5, float4 I6, float4 I7, float4 I8, float4 I9, float4 I10 )
			{
				return Q2InitSurface(I0,I1,I2,I3,I4,I5,I6,I7,I8,I9,I10);
			}
			
			float4 Diffuse_Texture_Linear168( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,HSUV(Q2Ctx,I0.x).xy);
			}
			
			float3 HSVToRGB( float3 c )
			{
				float4 K = float4( 1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0 );
				float3 p = abs( frac( c.xxx + K.xyz ) * 6.0 - K.www );
				return c.z * lerp( K.xxx, saturate( p - K.xxx ), c.y );
			}
			
			float3 RGBToHSV(float3 c)
			{
				float4 K = float4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
				float4 p = lerp( float4( c.bg, K.wz ), float4( c.gb, K.xy ), step( c.b, c.g ) );
				float4 q = lerp( float4( p.xyw, c.r ), float4( c.r, p.yzx ), step( p.x, c.r ) );
				float d = q.x - min( q.w, q.y );
				float e = 1.0e-10;
				return float3( abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
			}
			float4 HN_Cubic128( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex1,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex1_TexelSize);
			}
			
			float4 URP_Surface_T3076( float In0 )
			{
				return float4(Q2Ctx.T,0);
			}
			
			float4 URP_Surface_B3077( float In0 )
			{
				return float4(Q2Ctx.B,0);
			}
			
			float4 URP_Surface_geoN3078( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_Surface_geoN3089( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3105( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_MainLight_Direction3103( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_Additional_Diffuse3107( float4 I0 )
			{
				return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0);
			}
			
			float4 URP_SphericalHarmonics3109( float4 I0 )
			{
				return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0);
			}
			
			float4 FTM_Cubic102( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex3,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex3_TexelSize);
			}
			
			float4 Preserve_Current_RGBA2020( float4 I0, float4 I1 )
			{
				return Q2ToLitSurface(I0,I1.xy);
			}
			
			float4 HeadForwardbinding10012( float4 I0 )
			{
				return _HeadForward;
			}
			
			float4 HeadRightbinding10014( float4 I0 )
			{
				return _HeadRight;
			}
			
			float4 URPposWS10006( float4 I0 )
			{
				return float4(Q2Ctx.posWS,0);
			}
			
			float4 Meshboundscenter10026( float4 I0 )
			{
				return float4(TransformObjectToWorld(_BoundsMin.xyz+_BoundsSize.xyz*.5),0);
			}
			
			float4 HeadOriginbinding10016( float4 I0 )
			{
				return _HairHeadOriginWS;
			}
			
			float4 URPN10008( float4 I0 )
			{
				return float4(Q2Ctx.N,0);
			}
			
			float4 URPT10104( float4 I0 )
			{
				return float4(Q2Ctx.T,0);
			}
			
			float4 URPB10108( float4 I0 )
			{
				return float4(Q2Ctx.B,0);
			}
			
			float4 URPmainlight10408( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS));return float4(l.direction,l.distanceAttenuation);
			}
			
			float4 URPV10010( float4 I0 )
			{
				return float4(Q2Ctx.V,0);
			}
			
			float4 SelectnoiseUV10161( float4 I0, float4 I1 )
			{
				return float4(HSUV(Q2Ctx,I0.x),0);
			}
			
			float4 URPgeoN10416( float4 I0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URPshadowvisibility10411( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS));return HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);
			}
			
			float4 URPmainlightcolour10409( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS));return float4(l.color,0);
			}
			

			PackedVaryings VertexFunction( Attributes input  )
			{
				PackedVaryings output = (PackedVaryings)0;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				output.ase_texcoord8.xy = input.texcoord.xy;
				output.ase_texcoord8.zw = input.texcoord1.xy;
				output.ase_texcoord9.xy = input.texcoord2.xy;
				output.ase_texcoord9.zw = input.ase_texcoord3.xy;
				output.ase_texcoord10.xy = input.ase_texcoord4.xy;
				output.ase_color = input.ase_color;
				output.ase_texcoord11 = input.ase_texcoord5;
				output.ase_texcoord12 = input.ase_texcoord6;
				output.ase_texcoord13 = input.ase_texcoord7;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				output.ase_texcoord10.zw = 0;
				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;
				input.tangentOS = input.tangentOS;

				VertexPositionInputs vertexInput = GetVertexPositionInputs( input.positionOS.xyz );
				VertexNormalInputs normalInput = GetVertexNormalInputs( input.normalOS, input.tangentOS );

				output.tSpace0 = float4( normalInput.normalWS, vertexInput.positionWS.x);
				output.tSpace1 = float4( normalInput.tangentWS, vertexInput.positionWS.y);
				output.tSpace2 = float4( normalInput.bitangentWS, vertexInput.positionWS.z);

				#if defined(LIGHTMAP_ON)
					OUTPUT_LIGHTMAP_UV(input.texcoord1, unity_LightmapST, output.lightmapUVOrVertexSH.xy);
				#endif

				#if defined(DYNAMICLIGHTMAP_ON)
					output.dynamicLightmapUV.xy = input.texcoord2.xy * unity_DynamicLightmapST.xy + unity_DynamicLightmapST.zw;
				#endif

				#if !defined(LIGHTMAP_ON)
					OUTPUT_SH(normalInput.normalWS.xyz, output.lightmapUVOrVertexSH.xyz);
				#endif

				#if defined(ENABLE_TERRAIN_PERPIXEL_NORMAL)
					output.lightmapUVOrVertexSH.zw = input.texcoord.xy;
					output.lightmapUVOrVertexSH.xy = input.texcoord.xy * unity_LightmapST.xy + unity_LightmapST.zw;
				#endif

				#if defined(ASE_FOG) || defined(_ADDITIONAL_LIGHTS_VERTEX)
					output.fogFactorAndVertexLight = 0;
					#if defined(ASE_FOG) && !defined(_FOG_FRAGMENT)
						// @diogo: no fog applied in GBuffer
					#endif
					#ifdef _ADDITIONAL_LIGHTS_VERTEX
						half3 vertexLight = VertexLighting( vertexInput.positionWS, normalInput.normalWS );
						output.fogFactorAndVertexLight.yzw = vertexLight;
					#endif
				#endif

				#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
					output.shadowCoord = GetShadowCoord( vertexInput );
				#endif

				output.positionCS = vertexInput.positionCS;
				output.clipPosV = vertexInput.positionCS;
				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				float3 normalOS : NORMAL;
				float4 tangentOS : TANGENT;
				float4 texcoord : TEXCOORD0;
				float4 texcoord1 : TEXCOORD1;
				float4 texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_color : COLOR;
				float4 ase_texcoord5 : TEXCOORD5;
				float4 ase_texcoord6 : TEXCOORD6;
				float4 ase_texcoord7 : TEXCOORD7;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.tangentOS = input.tangentOS;
				output.texcoord = input.texcoord;
				output.texcoord1 = input.texcoord1;
				output.texcoord2 = input.texcoord2;
				output.texcoord = input.texcoord;
				output.ase_texcoord3 = input.ase_texcoord3;
				output.ase_texcoord4 = input.ase_texcoord4;
				output.ase_color = input.ase_color;
				output.ase_texcoord5 = input.ase_texcoord5;
				output.ase_texcoord6 = input.ase_texcoord6;
				output.ase_texcoord7 = input.ase_texcoord7;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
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
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.tangentOS = patch[0].tangentOS * bary.x + patch[1].tangentOS * bary.y + patch[2].tangentOS * bary.z;
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				output.texcoord1 = patch[0].texcoord1 * bary.x + patch[1].texcoord1 * bary.y + patch[2].texcoord1 * bary.z;
				output.texcoord2 = patch[0].texcoord2 * bary.x + patch[1].texcoord2 * bary.y + patch[2].texcoord2 * bary.z;
				output.texcoord = patch[0].texcoord * bary.x + patch[1].texcoord * bary.y + patch[2].texcoord * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
				output.ase_texcoord4 = patch[0].ase_texcoord4 * bary.x + patch[1].ase_texcoord4 * bary.y + patch[2].ase_texcoord4 * bary.z;
				output.ase_color = patch[0].ase_color * bary.x + patch[1].ase_color * bary.y + patch[2].ase_color * bary.z;
				output.ase_texcoord5 = patch[0].ase_texcoord5 * bary.x + patch[1].ase_texcoord5 * bary.y + patch[2].ase_texcoord5 * bary.z;
				output.ase_texcoord6 = patch[0].ase_texcoord6 * bary.x + patch[1].ase_texcoord6 * bary.y + patch[2].ase_texcoord6 * bary.z;
				output.ase_texcoord7 = patch[0].ase_texcoord7 * bary.x + patch[1].ase_texcoord7 * bary.y + patch[2].ase_texcoord7 * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			FragmentOutput frag ( PackedVaryings input
								#ifdef ASE_DEPTH_WRITE_ON
								,out float outputDepth : ASE_SV_DEPTH
								#endif
								, bool ase_vface : SV_IsFrontFace )
			{
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);

				#if defined(LOD_FADE_CROSSFADE)
					LODDitheringTransition( input.positionCS.xyz, unity_LODFade.x );
				#endif

				#if defined(ENABLE_TERRAIN_PERPIXEL_NORMAL)
					float2 sampleCoords = (input.lightmapUVOrVertexSH.zw / _TerrainHeightmapRecipSize.zw + 0.5f) * _TerrainHeightmapRecipSize.xy;
					float3 WorldNormal = TransformObjectToWorldNormal(normalize(SAMPLE_TEXTURE2D(_TerrainNormalmapTexture, sampler_TerrainNormalmapTexture, sampleCoords).rgb * 2 - 1));
					float3 WorldTangent = -cross(GetObjectToWorldMatrix()._13_23_33, WorldNormal);
					float3 WorldBiTangent = cross(WorldNormal, -WorldTangent);
				#else
					float3 WorldNormal = normalize( input.tSpace0.xyz );
					float3 WorldTangent = input.tSpace1.xyz;
					float3 WorldBiTangent = input.tSpace2.xyz;
				#endif

				float3 WorldPosition = float3(input.tSpace0.w,input.tSpace1.w,input.tSpace2.w);
				float3 WorldViewDirection = GetWorldSpaceNormalizeViewDir( WorldPosition );
				float4 ShadowCoords = float4( 0, 0, 0, 0 );
				float4 ClipPos = input.clipPosV;
				float4 ScreenPos = ComputeScreenPos( input.clipPosV );

				float2 NormalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(input.positionCS);

				#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
					ShadowCoords = input.shadowCoord;
				#elif defined(MAIN_LIGHT_CALCULATE_SHADOWS)
					ShadowCoords = TransformWorldToShadowCoord( WorldPosition );
				#else
					ShadowCoords = float4(0, 0, 0, 0);
				#endif

				float3 temp_cast_0 = (0.0).xxx;
				
				float4 appendResult3020 = (float4((_Q2_110).rgb , 0.0));
				float4 temp_cast_1 = (_Q2_167).xxxx;
				float4 I0168 = temp_cast_1;
				float4 I02000 = float4( WorldPosition , 0.0 );
				float4 I12000 = float4( WorldNormal , 0.0 );
				float4 I22000 = float4( WorldTangent , 0.0 );
				float4 I32000 = float4( WorldBiTangent , 0.0 );
				float2 texCoord2005 = input.ase_texcoord8.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I42000 = float4( texCoord2005, 0.0 , 0.0 );
				float2 texCoord2006 = input.ase_texcoord8.zw * float2( 1,1 ) + float2( 0,0 );
				float4 I52000 = float4( texCoord2006, 0.0 , 0.0 );
				float2 texCoord2007 = input.ase_texcoord9.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I62000 = float4( texCoord2007, 0.0 , 0.0 );
				float2 texCoord2008 = input.ase_texcoord9.zw * float2( 1,1 ) + float2( 0,0 );
				float4 I72000 = float4( texCoord2008, 0.0 , 0.0 );
				float2 texCoord2009 = input.ase_texcoord10.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I82000 = float4( texCoord2009, 0.0 , 0.0 );
				float4 temp_cast_11 = (ase_vface).xxxx;
				float4 I92000 = temp_cast_11;
				float4 I102000 = input.ase_color;
				float4 localSurface_Inputs2000 = Surface_Inputs2000( I02000 , I12000 , I22000 , I32000 , I42000 , I52000 , I62000 , I72000 , I82000 , I92000 , I102000 );
				float4 Surface15099 = localSurface_Inputs2000;
				float4 I1168 = Surface15099;
				TEXTURE2D(I2168) = _Tex0;
				float4 localDiffuse_Texture_Linear168 = Diffuse_Texture_Linear168( I0168 , I1168 , I2168 );
				float4 Diffuse15123 = localDiffuse_Texture_Linear168;
				float3 hsvTorgb3022 = RGBToHSV( (Diffuse15123).xyz );
				float3 hsvTorgb3036 = HSVToRGB( float3(frac( ( ( (hsvTorgb3022).x + (_Q2_169).x ) - 0.5 ) ),saturate( ( (hsvTorgb3022).y * (_Q2_170).x ) ),( (hsvTorgb3022).z * (_Q2_171).x )) );
				float3 lerpResult3039 = lerp( (Diffuse15123).xyz , hsvTorgb3036 , (_Q2_172).x);
				float4 appendResult3041 = (float4(lerpResult3039 , (Diffuse15123).w));
				float4 bright_HSV15133 = appendResult3041;
				float3 hsvTorgb3043 = RGBToHSV( (Diffuse15123).xyz );
				float3 hsvTorgb3057 = HSVToRGB( float3(frac( ( ( (hsvTorgb3043).x + (_Q2_174).x ) - 0.5 ) ),saturate( ( (hsvTorgb3043).y * (_Q2_175).x ) ),( (hsvTorgb3043).z * (_Q2_176).x )) );
				float3 lerpResult3060 = lerp( (Diffuse15123).xyz , hsvTorgb3057 , (_Q2_177).x);
				float4 appendResult3062 = (float4(lerpResult3060 , (Diffuse15123).w));
				float4 Dark_HSV15131 = appendResult3062;
				float4 temp_cast_13 = (_Q2_127).xxxx;
				float4 I0128 = temp_cast_13;
				float4 I1128 = Surface15099;
				TEXTURE2D(I2128) = _Tex1;
				float4 localHN_Cubic128 = HN_Cubic128( I0128 , I1128 , I2128 );
				float In03076 = localHN_Cubic128.x;
				float4 localURP_Surface_T3076 = URP_Surface_T3076( In03076 );
				float temp_output_3063_0 = (_Q2_130).x;
				float In03077 = localHN_Cubic128.x;
				float4 localURP_Surface_B3077 = URP_Surface_B3077( In03077 );
				float In03078 = localHN_Cubic128.x;
				float4 localURP_Surface_geoN3078 = URP_Surface_geoN3078( In03078 );
				float3 normalizeResult3086 = normalize( ( ( ( (localURP_Surface_T3076).xyz * ( ( ( (localHN_Cubic128).x * 2.0 ) - 1.0 ) * temp_output_3063_0 ) ) + ( (localURP_Surface_B3077).xyz * ( ( 1.0 - ( (localHN_Cubic128).y * 2.0 ) ) * temp_output_3063_0 ) ) ) + (localURP_Surface_geoN3078).xyz ) );
				float4 appendResult3088 = (float4(normalizeResult3086 , 1.0));
				float4 TBN15101 = appendResult3088;
				float In03089 = TBN15101.x;
				float4 localURP_Surface_geoN3089 = URP_Surface_geoN3089( In03089 );
				float3 temp_output_3091_0 = (TBN15101).xyz;
				float dotResult3095 = dot( temp_output_3091_0 , temp_output_3091_0 );
				float dotResult3093 = dot( temp_output_3091_0 , temp_output_3091_0 );
				float3 lerpResult3100 = lerp( (localURP_Surface_geoN3089).xyz , ( temp_output_3091_0 / sqrt( max( dotResult3095 , 1E-12 ) ) ) , step( 1E-08 , dotResult3093 ));
				float4 I03105 = float4( lerpResult3100 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3105 = URP_MainLight_Shadowed_Radiance3105( I03105 );
				float4 I03103 = float4( lerpResult3100 , 0.0 );
				float4 localURP_MainLight_Direction3103 = URP_MainLight_Direction3103( I03103 );
				float dotResult3111 = dot( lerpResult3100 , (localURP_MainLight_Direction3103).xyz );
				float4 I03107 = float4( lerpResult3100 , 0.0 );
				float4 localURP_Additional_Diffuse3107 = URP_Additional_Diffuse3107( I03107 );
				float4 I03109 = float4( lerpResult3100 , 0.0 );
				float4 localURP_SphericalHarmonics3109 = URP_SphericalHarmonics3109( I03109 );
				float3 lerpResult3116 = lerp( (_Q2_SourceWorld).rgb , (localURP_SphericalHarmonics3109).xyz , saturate( (_Q2_SceneEnvironment).x ));
				float4 appendResult3125 = (float4(( ( ( (_Q2_155).rgb * ( ( ( (localURP_MainLight_Shadowed_Radiance3105).xyz * saturate( dotResult3111 ) ) + (localURP_Additional_Diffuse3107).xyz ) + lerpResult3116 ) ) * 0.3183099 ) * (_Q2_LightingScale).x ) , 1.0));
				float4 MainColor15110 = appendResult3125;
				float3 hsvTorgb3127 = RGBToHSV( (MainColor15110).xyz );
				float4 appendResult3129 = (float4(hsvTorgb3127 , (MainColor15110).w));
				float4 MainHSV15118 = appendResult3129;
				float4 Node15915121 = (MainHSV15118).zzzz;
				float dotResult3133 = dot( (Node15915121).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3143 = lerp( _Q2_161 , _Q2_163 , saturate( ( ( dotResult3133 - (_Q2_160).x ) / max( ( (_Q2_162).x - (_Q2_160).x ) , 1E-07 ) ) ));
				float4 lerpResult3153 = lerp( lerpResult3143 , _Q2_165 , saturate( ( ( dotResult3133 - (_Q2_162).x ) / max( ( (_Q2_164).x - (_Q2_162).x ) , 1E-07 ) ) ));
				float4 three_valeur15135 = lerpResult3153;
				float dotResult3156 = dot( (three_valeur15135).rgb , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3158 = lerp( bright_HSV15133 , Dark_HSV15131 , saturate( dotResult3156 ));
				float4 appendResult3500 = (float4(lerpResult3158.xyz , (lerpResult3158).w));
				float4 DarkAndBlight15138 = appendResult3500;
				float4 Node18915116 = (MainHSV15118).xxxx;
				float4 Node_19015114 = (MainHSV15118).yyyy;
				float3 hsvTorgb3506 = HSVToRGB( float3((Node18915116).x,(Node_19015114).x,(_Q2_191).x) );
				float4 appendResult3508 = (float4(hsvTorgb3506 , 1.0));
				float4 HSV15112 = appendResult3508;
				float dotResult3511 = dot( (_Q2_193).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3516 = lerp( float3(1,1,1) , (HSV15112).xyz , saturate( dotResult3511 ));
				float4 appendResult3519 = (float4(( (DarkAndBlight15138).xyz * lerpResult3516 ) , (DarkAndBlight15138).w));
				float4 temp_cast_23 = (_Q2_101).xxxx;
				float4 I0102 = temp_cast_23;
				float4 I1102 = Surface15099;
				TEXTURE2D(I2102) = _Tex3;
				float4 localFTM_Cubic102 = FTM_Cubic102( I0102 , I1102 , I2102 );
				float dotResult3003 = dot( ((localFTM_Cubic102).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3013 = lerp( _Q2_106 , _Q2_108 , saturate( ( ( dotResult3003 - (_Q2_105).x ) / max( ( (_Q2_107).x - (_Q2_105).x ) , 1E-07 ) ) ));
				float4 AlphaHSV15129 = lerpResult3013;
				float dotResult3016 = dot( (AlphaHSV15129).rgb , float3(0.2126,0.7152,0.0722) );
				float temp_output_3017_0 = saturate( dotResult3016 );
				float3 lerpResult3528 = lerp( ( (appendResult3020).xyz * (appendResult3020).w ) , (appendResult3519).xyz , temp_output_3017_0);
				float dotResult3522 = dot( (appendResult3020).xyz , float3(0.2126,0.7152,0.0722) );
				float4 appendResult3535 = (float4(lerpResult3528 , ( 1.0 - ( ( ( 1.0 - temp_output_3017_0 ) * ( 1.0 - (appendResult3020).w ) ) * saturate( dotResult3522 ) ) )));
				float4 Alphasurface15094 = appendResult3535;
				float4 I02020 = Alphasurface15094;
				float4 localURP_Exact_Screen_UV2030 = ( float4(GetNormalizedScreenSpaceUV(input.positionCS),0,0) );
				float4 I12020 = localURP_Exact_Screen_UV2030;
				float4 localPreserve_Current_RGBA2020 = Preserve_Current_RGBA2020( I02020 , I12020 );
				float4 RGBA15096 = localPreserve_Current_RGBA2020;
				float3 temp_output_10552_0 = (RGBA15096).xyz;
				float lerpResult10533 = lerp( 0.001 , 0.6 , ( saturate( _HairUndercoatWidth ) * saturate( _HairUndercoatWidth ) ));
				float4 I010012 = Surface15099;
				float4 localHeadForwardbinding10012 = HeadForwardbinding10012( I010012 );
				float3 temp_output_10013_0 = (localHeadForwardbinding10012).xyz;
				float4 I010014 = Surface15099;
				float4 localHeadRightbinding10014 = HeadRightbinding10014( I010014 );
				float3 temp_output_10015_0 = (localHeadRightbinding10014).xyz;
				float3 temp_output_10017_0 = cross( temp_output_10013_0 , temp_output_10015_0 );
				float dotResult10018 = dot( temp_output_10017_0 , temp_output_10017_0 );
				float3 temp_output_10022_0 = ( temp_output_10017_0 / sqrt( max( dotResult10018 , 1E-12 ) ) );
				float4 I010006 = Surface15099;
				float4 localURPposWS10006 = URPposWS10006( I010006 );
				float3 temp_output_10007_0 = (localURPposWS10006).xyz;
				float4 I010026 = Surface15099;
				float4 localMeshboundscenter10026 = Meshboundscenter10026( I010026 );
				float3 temp_output_10027_0 = (localMeshboundscenter10026).xyz;
				float4 I010016 = Surface15099;
				float4 localHeadOriginbinding10016 = HeadOriginbinding10016( I010016 );
				float temp_output_10023_0 = (localHeadOriginbinding10016).w;
				float temp_output_10025_0 = step( 1E-12 , temp_output_10023_0 );
				float3 lerpResult10040 = lerp( temp_output_10027_0 , ( (localHeadOriginbinding10016).xyz + ( temp_output_10023_0 * ( ( ( temp_output_10015_0 * (_HairCenterOffset).x ) + ( temp_output_10022_0 * (_HairCenterOffset).y ) ) + ( temp_output_10013_0 * (_HairCenterOffset).z ) ) ) ) , temp_output_10025_0);
				float3 temp_output_10042_0 = ( temp_output_10007_0 - lerpResult10040 );
				float dotResult10043 = dot( temp_output_10042_0 , temp_output_10042_0 );
				float4 I010008 = Surface15099;
				float4 localURPN10008 = URPN10008( I010008 );
				float3 temp_output_10009_0 = (localURPN10008).xyz;
				float3 lerpResult10049 = lerp( ( temp_output_10042_0 / sqrt( max( dotResult10043 , 1E-12 ) ) ) , temp_output_10009_0 , _HairRadialNormalBlend);
				float3 temp_output_10041_0 = (TBN15101).xyz;
				float3 temp_output_10053_0 = ( lerpResult10049 + ( ( temp_output_10041_0 - temp_output_10009_0 ) * _HairDetailNormalStrength ) );
				float dotResult10054 = dot( temp_output_10053_0 , temp_output_10053_0 );
				float3 temp_output_10058_0 = ( temp_output_10053_0 / sqrt( max( dotResult10054 , 1E-12 ) ) );
				float dotResult10059 = dot( temp_output_10022_0 , temp_output_10058_0 );
				float3 temp_output_10061_0 = ( temp_output_10022_0 - ( temp_output_10058_0 * dotResult10059 ) );
				float dotResult10062 = dot( temp_output_10061_0 , temp_output_10061_0 );
				float3 temp_output_10066_0 = ( temp_output_10061_0 / sqrt( max( dotResult10062 , 1E-12 ) ) );
				float4 I010104 = Surface15099;
				float4 localURPT10104 = URPT10104( I010104 );
				float4 texCoord10068 = input.ase_texcoord11;
				texCoord10068.xy = input.ase_texcoord11.xy * float2( 1,1 ) + float2( 0,0 );
				float clampResult10074 = clamp( round( _HairStrandUV ) , 0.0 , 4.0 );
				float2 lerpResult10079 = lerp( (texCoord10068).xy , (texCoord10068).zw , step( 0.5 , clampResult10074 ));
				float4 texCoord10069 = input.ase_texcoord12;
				texCoord10069.xy = input.ase_texcoord12.xy * float2( 1,1 ) + float2( 0,0 );
				float2 lerpResult10083 = lerp( lerpResult10079 , (texCoord10069).xy , step( 1.5 , clampResult10074 ));
				float2 lerpResult10087 = lerp( lerpResult10083 , (texCoord10069).zw , step( 2.5 , clampResult10074 ));
				float4 texCoord10070 = input.ase_texcoord13;
				texCoord10070.xy = input.ase_texcoord13.xy * float2( 1,1 ) + float2( 0,0 );
				float2 lerpResult10091 = lerp( lerpResult10087 , (texCoord10070).xy , step( 3.5 , clampResult10074 ));
				float2 lerpResult10103 = lerp( (( ( float3(-1,0,0) * (lerpResult10091).y ) + ( float3(0,1,0) * (lerpResult10091).x ) )).xy , lerpResult10091 , step( 0.5 , _HairUVFlowAxis ));
				float4 I010108 = Surface15099;
				float4 localURPB10108 = URPB10108( I010108 );
				float3 temp_output_10112_0 = ( ( (localURPT10104).xyz * (lerpResult10103).x ) + ( (localURPB10108).xyz * (lerpResult10103).y ) );
				float dotResult10113 = dot( temp_output_10058_0 , temp_output_10112_0 );
				float3 temp_output_10115_0 = ( temp_output_10112_0 - ( temp_output_10058_0 * dotResult10113 ) );
				float dotResult10145 = dot( temp_output_10115_0 , temp_output_10115_0 );
				float dotResult10119 = dot( temp_output_10115_0 , temp_output_10066_0 );
				float lerpResult10121 = lerp( -1.0 , 1.0 , step( 0.0 , dotResult10119 ));
				float dotResult10135 = dot( lerpResult10103 , lerpResult10103 );
				float dotResult10138 = dot( temp_output_10115_0 , temp_output_10115_0 );
				float temp_output_10144_0 = ( ( ( step( 0.5 , (texCoord10070).w ) * step( 0.5 , ( floor( ( (texCoord10070).z / exp2( clampResult10074 ) ) ) % 2.0 ) ) ) * ( step( 1E-08 , dotResult10135 ) * step( 1E-12 , dotResult10138 ) ) ) * saturate( _HairUVFlowStrength ) );
				float3 lerpResult10151 = lerp( temp_output_10066_0 , ( ( temp_output_10115_0 / sqrt( max( dotResult10145 , 1E-12 ) ) ) * lerpResult10121 ) , temp_output_10144_0);
				float dotResult10152 = dot( lerpResult10151 , lerpResult10151 );
				float3 lerpResult10159 = lerp( temp_output_10066_0 , ( lerpResult10151 / sqrt( max( dotResult10152 , 1E-12 ) ) ) , step( 1E-12 , temp_output_10144_0 ));
				float dotResult14026 = dot( lerpResult10159 , lerpResult10159 );
				float3 temp_output_14030_0 = ( lerpResult10159 / sqrt( max( dotResult14026 , 1E-12 ) ) );
				float dotResult14000 = dot( temp_output_10013_0 , temp_output_10013_0 );
				float3 temp_output_14004_0 = ( temp_output_10013_0 / sqrt( max( dotResult14000 , 1E-12 ) ) );
				float4 I010408 = Surface15099;
				float4 localURPmainlight10408 = URPmainlight10408( I010408 );
				float3 temp_output_14010_0 = (localURPmainlight10408).xyz;
				float dotResult14011 = dot( temp_output_14010_0 , temp_output_14010_0 );
				float3 temp_output_14015_0 = ( temp_output_14010_0 / sqrt( max( dotResult14011 , 1E-12 ) ) );
				float3 temp_output_14016_0 = ( temp_output_14015_0 + temp_output_14004_0 );
				float dotResult14017 = dot( temp_output_14016_0 , temp_output_14016_0 );
				float dotResult14023 = dot( temp_output_14016_0 , temp_output_14016_0 );
				float3 lerpResult14025 = lerp( temp_output_14004_0 , ( temp_output_14016_0 / sqrt( max( dotResult14017 , 1E-12 ) ) ) , step( 1E-08 , dotResult14023 ));
				float dotResult15000 = dot( temp_output_10015_0 , temp_output_10015_0 );
				float3 temp_output_15004_0 = ( temp_output_10015_0 / sqrt( max( dotResult15000 , 1E-12 ) ) );
				float dotResult15007 = dot( lerpResult14025 , temp_output_15004_0 );
				float dotResult15008 = dot( lerpResult14025 , temp_output_14004_0 );
				float clampResult15015 = clamp( _HairLightTiltLeftMax , 0.0 , 90.0 );
				float clampResult15020 = clamp( _HairLightTiltRightMax , 0.0 , 90.0 );
				float clampResult15022 = clamp( atan2( dotResult15007 , max( dotResult15008 , 1E-06 ) ) , ( -0.01745329 * clampResult15015 ) , ( 0.01745329 * clampResult15020 ) );
				float dotResult14005 = dot( temp_output_10022_0 , temp_output_10022_0 );
				float3 temp_output_14009_0 = ( temp_output_10022_0 / sqrt( max( dotResult14005 , 1E-12 ) ) );
				float dotResult15023 = dot( lerpResult14025 , temp_output_14009_0 );
				float clampResult15026 = clamp( dotResult15023 , -1.0 , 1.0 );
				float3 temp_output_15040_0 = ( ( ( ( temp_output_14004_0 * cos( clampResult15022 ) ) + ( temp_output_15004_0 * sin( clampResult15022 ) ) ) * sqrt( max( ( 1.0 - ( clampResult15026 * clampResult15026 ) ) , 0.0 ) ) ) + ( temp_output_14009_0 * clampResult15026 ) );
				float dotResult15041 = dot( temp_output_15040_0 , temp_output_15040_0 );
				float dotResult14031 = dot( temp_output_14030_0 , ( temp_output_15040_0 / sqrt( max( dotResult15041 , 1E-12 ) ) ) );
				float4 I010010 = Surface15099;
				float4 localURPV10010 = URPV10010( I010010 );
				float3 temp_output_10011_0 = (localURPV10010).xyz;
				float dotResult14032 = dot( temp_output_10011_0 , temp_output_10011_0 );
				float3 temp_output_14036_0 = ( temp_output_10011_0 / sqrt( max( dotResult14032 , 1E-12 ) ) );
				float dotResult14037 = dot( temp_output_14036_0 , temp_output_14009_0 );
				float clampResult14040 = clamp( dotResult14037 , -1.0 , 1.0 );
				float clampResult14053 = clamp( sin( ( 0.5 * asin( clampResult14040 ) ) ) , ( -1.0 * max( _HairViewOffsetDown , 0.0 ) ) , max( _HairViewOffsetUp , 0.0 ) );
				float temp_output_14054_0 = ( dotResult14031 + clampResult14053 );
				float4 temp_cast_24 = (_HairNoiseUV).xxxx;
				float4 I010161 = temp_cast_24;
				float4 I110161 = Surface15099;
				float4 localSelectnoiseUV10161 = SelectnoiseUV10161( I010161 , I110161 );
				float2 temp_output_10165_0 = ( (localSelectnoiseUV10161).xy * (_HairStrandTiling).xy );
				float3 temp_output_10172_0 = ( ( float3(1,0,0) * (temp_output_10165_0).x ) + ( float3(0,1,0) * (temp_output_10165_0).y ) );
				float3 temp_output_10173_0 = floor( temp_output_10172_0 );
				float dotResult10184 = dot( ( temp_output_10173_0 + float3(0,0,0) ) , float3(127.1,311.7,74.7) );
				float dotResult10192 = dot( ( temp_output_10173_0 + float3(1,0,0) ) , float3(127.1,311.7,74.7) );
				float3 temp_output_10174_0 = frac( temp_output_10172_0 );
				float3 temp_cast_25 = (3.0).xxx;
				float3 temp_output_10180_0 = ( ( temp_output_10174_0 * temp_output_10174_0 ) * ( temp_cast_25 - ( 2.0 * temp_output_10174_0 ) ) );
				float lerpResult10246 = lerp( frac( ( sin( dotResult10184 ) * 43758.55 ) ) , frac( ( sin( dotResult10192 ) * 43758.55 ) ) , (temp_output_10180_0).x);
				float dotResult10200 = dot( ( temp_output_10173_0 + float3(0,1,0) ) , float3(127.1,311.7,74.7) );
				float dotResult10208 = dot( ( temp_output_10173_0 + float3(1,1,0) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_26 = (3.0).xxx;
				float lerpResult10248 = lerp( frac( ( sin( dotResult10200 ) * 43758.55 ) ) , frac( ( sin( dotResult10208 ) * 43758.55 ) ) , (temp_output_10180_0).x);
				float3 temp_cast_27 = (3.0).xxx;
				float lerpResult10250 = lerp( lerpResult10246 , lerpResult10248 , (temp_output_10180_0).y);
				float dotResult10216 = dot( ( temp_output_10173_0 + float3(0,0,1) ) , float3(127.1,311.7,74.7) );
				float dotResult10224 = dot( ( temp_output_10173_0 + float3(1,0,1) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_28 = (3.0).xxx;
				float lerpResult10252 = lerp( frac( ( sin( dotResult10216 ) * 43758.55 ) ) , frac( ( sin( dotResult10224 ) * 43758.55 ) ) , (temp_output_10180_0).x);
				float dotResult10232 = dot( ( temp_output_10173_0 + float3(0,1,1) ) , float3(127.1,311.7,74.7) );
				float dotResult10240 = dot( ( temp_output_10173_0 + float3(1,1,1) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_29 = (3.0).xxx;
				float lerpResult10254 = lerp( frac( ( sin( dotResult10232 ) * 43758.55 ) ) , frac( ( sin( dotResult10240 ) * 43758.55 ) ) , (temp_output_10180_0).x);
				float3 temp_cast_30 = (3.0).xxx;
				float lerpResult10256 = lerp( lerpResult10252 , lerpResult10254 , (temp_output_10180_0).y);
				float3 temp_cast_31 = (3.0).xxx;
				float lerpResult10258 = lerp( lerpResult10250 , lerpResult10256 , (temp_output_10180_0).z);
				float3 temp_output_10263_0 = ( ( temp_output_10172_0 * 2.03 ) + 17.1 );
				float3 temp_output_10264_0 = floor( temp_output_10263_0 );
				float dotResult10275 = dot( ( temp_output_10264_0 + float3(0,0,0) ) , float3(127.1,311.7,74.7) );
				float dotResult10283 = dot( ( temp_output_10264_0 + float3(1,0,0) ) , float3(127.1,311.7,74.7) );
				float3 temp_output_10265_0 = frac( temp_output_10263_0 );
				float3 temp_cast_32 = (3.0).xxx;
				float3 temp_output_10271_0 = ( ( temp_output_10265_0 * temp_output_10265_0 ) * ( temp_cast_32 - ( 2.0 * temp_output_10265_0 ) ) );
				float lerpResult10337 = lerp( frac( ( sin( dotResult10275 ) * 43758.55 ) ) , frac( ( sin( dotResult10283 ) * 43758.55 ) ) , (temp_output_10271_0).x);
				float dotResult10291 = dot( ( temp_output_10264_0 + float3(0,1,0) ) , float3(127.1,311.7,74.7) );
				float dotResult10299 = dot( ( temp_output_10264_0 + float3(1,1,0) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_33 = (3.0).xxx;
				float lerpResult10339 = lerp( frac( ( sin( dotResult10291 ) * 43758.55 ) ) , frac( ( sin( dotResult10299 ) * 43758.55 ) ) , (temp_output_10271_0).x);
				float3 temp_cast_34 = (3.0).xxx;
				float lerpResult10341 = lerp( lerpResult10337 , lerpResult10339 , (temp_output_10271_0).y);
				float dotResult10307 = dot( ( temp_output_10264_0 + float3(0,0,1) ) , float3(127.1,311.7,74.7) );
				float dotResult10315 = dot( ( temp_output_10264_0 + float3(1,0,1) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_35 = (3.0).xxx;
				float lerpResult10343 = lerp( frac( ( sin( dotResult10307 ) * 43758.55 ) ) , frac( ( sin( dotResult10315 ) * 43758.55 ) ) , (temp_output_10271_0).x);
				float dotResult10323 = dot( ( temp_output_10264_0 + float3(0,1,1) ) , float3(127.1,311.7,74.7) );
				float dotResult10331 = dot( ( temp_output_10264_0 + float3(1,1,1) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_36 = (3.0).xxx;
				float lerpResult10345 = lerp( frac( ( sin( dotResult10323 ) * 43758.55 ) ) , frac( ( sin( dotResult10331 ) * 43758.55 ) ) , (temp_output_10271_0).x);
				float3 temp_cast_37 = (3.0).xxx;
				float lerpResult10347 = lerp( lerpResult10343 , lerpResult10345 , (temp_output_10271_0).y);
				float3 temp_cast_38 = (3.0).xxx;
				float lerpResult10349 = lerp( lerpResult10341 , lerpResult10347 , (temp_output_10271_0).z);
				float temp_output_10353_0 = ( ( lerpResult10258 + ( 0.5 * lerpResult10349 ) ) / 1.5 );
				float temp_output_10359_0 = ( ( ( temp_output_10353_0 - 0.5 ) * 2.0 ) * _HairStrandNoise );
				float temp_output_10526_0 = ( ( ( temp_output_14054_0 + _HairHighlightShift ) + _HairUndercoatOffset ) + ( temp_output_10359_0 * 0.35 ) );
				float temp_output_10534_0 = ddx( temp_output_10526_0 );
				float temp_output_10535_0 = ddy( temp_output_10526_0 );
				float temp_output_10542_0 = ( ( lerpResult10533 * lerpResult10533 ) + ( ( ( temp_output_10534_0 * temp_output_10534_0 ) + ( temp_output_10535_0 * temp_output_10535_0 ) ) / 12.0 ) );
				float dotResult15064 = dot( temp_output_10058_0 , temp_output_10058_0 );
				float3 temp_output_15068_0 = ( temp_output_10058_0 / sqrt( max( dotResult15064 , 1E-12 ) ) );
				float dotResult15069 = dot( temp_output_14030_0 , temp_output_15068_0 );
				float3 temp_output_15071_0 = ( temp_output_15068_0 - ( temp_output_14030_0 * dotResult15069 ) );
				float dotResult15072 = dot( temp_output_15071_0 , temp_output_15071_0 );
				float3 temp_output_15046_0 = ( temp_output_14015_0 + temp_output_14036_0 );
				float dotResult15047 = dot( temp_output_15046_0 , temp_output_15046_0 );
				float dotResult15053 = dot( temp_output_15046_0 , temp_output_15046_0 );
				float3 lerpResult15055 = lerp( temp_output_14036_0 , ( temp_output_15046_0 / sqrt( max( dotResult15047 , 1E-12 ) ) ) , step( 1E-08 , dotResult15053 ));
				float dotResult15056 = dot( temp_output_14030_0 , lerpResult15055 );
				float3 temp_output_15058_0 = ( lerpResult15055 - ( temp_output_14030_0 * dotResult15056 ) );
				float dotResult15059 = dot( temp_output_15058_0 , temp_output_15058_0 );
				float dotResult15077 = dot( ( temp_output_15071_0 / sqrt( max( dotResult15072 , 1E-12 ) ) ) , ( temp_output_15058_0 / sqrt( max( dotResult15059 , 1E-12 ) ) ) );
				float dotResult10436 = dot( (three_valeur15135).rgb , float3(0.2126,0.7152,0.0722) );
				float dotResult10432 = dot( (Diffuse15123).xyz , float3(0.2126,0.7152,0.0722) );
				float smoothstepResult10433 = smoothstep( 0.015 , 0.18 , dotResult10432);
				float4 I010416 = Surface15099;
				float4 localURPgeoN10416 = URPgeoN10416( I010416 );
				float3 lerpResult10419 = lerp( (localURPgeoN10416).xyz , temp_output_10041_0 , _HairDiffuseNormalInfluence);
				float dotResult10420 = dot( lerpResult10419 , lerpResult10419 );
				float dotResult10426 = dot( ( lerpResult10419 / sqrt( max( dotResult10420 , 1E-12 ) ) ) , (localURPmainlight10408).xyz );
				float smoothstepResult10427 = smoothstep( -0.05 , 0.2 , dotResult10426);
				float4 I010411 = Surface15099;
				float4 localURPshadowvisibility10411 = URPshadowvisibility10411( I010411 );
				float temp_output_10413_0 = saturate( (localURPshadowvisibility10411).x );
				float temp_output_10443_0 = min( min( saturate( ( 1.0 - saturate( dotResult10436 ) ) ) , saturate( smoothstepResult10433 ) ) , min( smoothstepResult10427 , temp_output_10413_0 ) );
				float lerpResult10451 = lerp( 1.0 , temp_output_10443_0 , saturate( _HairHighlightDarkInfluence ));
				float4 I010409 = Surface15099;
				float4 localURPmainlightcolour10409 = URPmainlightcolour10409( I010409 );
				float3 temp_output_10410_0 = (localURPmainlightcolour10409).xyz;
				float temp_output_10457_0 = ( ( ( pow( max( ( saturate( dotResult15077 ) * sqrt( saturate( ( 1.0 - ( dotResult15056 * dotResult15056 ) ) ) ) ) , 1E-06 ) , ( exp2( ( 5.0 * saturate( _HairBandViewFalloff ) ) ) - 1.0 ) ) * lerpResult10451 ) * (localURPmainlight10408).w ) * step( 0.0001 , max( (temp_output_10410_0).x , max( (temp_output_10410_0).y , (temp_output_10410_0).z ) ) ) );
				float temp_output_10551_0 = ( ( ( lerpResult10533 / sqrt( temp_output_10542_0 ) ) * exp( ( ( -0.5 * ( temp_output_10526_0 * temp_output_10526_0 ) ) / temp_output_10542_0 ) ) ) * temp_output_10457_0 );
				float3 lerpResult10558 = lerp( temp_output_10552_0 , (_HairUndercoatColor).rgb , saturate( ( temp_output_10551_0 * _HairUndercoatStrength ) ));
				float3 lerpResult13008 = lerp( float3( 1,1,1 ) , (_HairFringeColorA).rgb , saturate( _HairFringeStrengthA ));
				float3 lerpResult13009 = lerp( float3( 1,1,1 ) , (_HairFringeColorB).rgb , saturate( _HairFringeStrengthB ));
				float temp_output_10466_0 = ( ( temp_output_14054_0 + _HairHighlightShift ) + temp_output_10359_0 );
				float smoothstepResult10574 = smoothstep( -0.12 , 0.12 , temp_output_10466_0);
				float3 lerpResult10575 = lerp( lerpResult13008 , lerpResult13009 , smoothstepResult10574);
				float3 lerpResult10578 = lerp( float3( 1,1,1 ) , lerpResult10575 , _HairChromaticTint);
				float3 temp_output_10579_0 = ( (_HairHighlightColor).rgb * lerpResult10578 );
				float3 temp_cast_39 = (0.0).xxx;
				float lerpResult10472 = lerp( 0.001 , 0.6 , ( saturate( _HairHighlightWidth ) * saturate( _HairHighlightWidth ) ));
				float temp_output_10473_0 = ddx( temp_output_10466_0 );
				float temp_output_10474_0 = ddy( temp_output_10466_0 );
				float temp_output_10481_0 = ( ( lerpResult10472 * lerpResult10472 ) + ( ( ( temp_output_10473_0 * temp_output_10473_0 ) + ( temp_output_10474_0 * temp_output_10474_0 ) ) / 12.0 ) );
				float lerpResult10498 = lerp( 0.001 , 0.6 , ( saturate( _HairSecondaryWidth ) * saturate( _HairSecondaryWidth ) ));
				float temp_output_10491_0 = ( temp_output_10466_0 + _HairSecondaryOffset );
				float temp_output_10499_0 = ddx( temp_output_10491_0 );
				float temp_output_10500_0 = ddy( temp_output_10491_0 );
				float temp_output_10507_0 = ( ( lerpResult10498 * lerpResult10498 ) + ( ( ( temp_output_10499_0 * temp_output_10499_0 ) + ( temp_output_10500_0 * temp_output_10500_0 ) ) / 12.0 ) );
				float temp_output_10520_0 = ( saturate( ( ( ( lerpResult10472 / sqrt( temp_output_10481_0 ) ) * exp( ( ( -0.5 * ( temp_output_10466_0 * temp_output_10466_0 ) ) / temp_output_10481_0 ) ) ) + ( ( ( lerpResult10498 / sqrt( temp_output_10507_0 ) ) * exp( ( ( -0.5 * ( temp_output_10491_0 * temp_output_10491_0 ) ) / temp_output_10507_0 ) ) ) * _HairSecondaryStrength ) ) ) * temp_output_10457_0 );
				float3 temp_cast_40 = (0.0).xxx;
				float3 temp_cast_41 = (0.0).xxx;
				float dotResult10565 = dot( max( temp_output_10410_0 , temp_cast_41 ) , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult10592 = lerp( ( lerpResult10558 + ( max( ( temp_output_10579_0 - lerpResult10558 ) , temp_cast_39 ) * saturate( ( ( temp_output_10520_0 * _HairHighlightStrength ) * ( max( temp_output_10410_0 , temp_cast_40 ) / ( 1.0 + ( dotResult10565 * 0.5 ) ) ) ) ) ) ) , ( temp_output_10579_0 * temp_output_10520_0 ) , step( 0.5 , _HairHighlightDebug ));
				float3 temp_cast_42 = (temp_output_10457_0).xxx;
				float3 lerpResult10595 = lerp( lerpResult10592 , temp_cast_42 , step( 1.5 , _HairHighlightDebug ));
				float3 temp_cast_43 = (temp_output_10413_0).xxx;
				float3 lerpResult10598 = lerp( lerpResult10595 , temp_cast_43 , step( 2.5 , _HairHighlightDebug ));
				float3 temp_cast_44 = (temp_output_10551_0).xxx;
				float3 lerpResult10601 = lerp( lerpResult10598 , temp_cast_44 , step( 3.5 , _HairHighlightDebug ));
				float3 temp_cast_45 = (( temp_output_10353_0 * temp_output_10457_0 )).xxx;
				float3 lerpResult10605 = lerp( lerpResult10601 , temp_cast_45 , step( 4.5 , _HairHighlightDebug ));
				float3 lerpResult10612 = lerp( lerpResult10605 , ( ( lerpResult10159 * 0.5 ) + 0.5 ) , step( 5.5 , _HairHighlightDebug ));
				float3 temp_cast_46 = (( 0.5 + temp_output_10359_0 )).xxx;
				float3 lerpResult10617 = lerp( lerpResult10612 , temp_cast_46 , step( 7.5 , _HairHighlightDebug ));
				float3 temp_cast_47 = (temp_output_10443_0).xxx;
				float3 lerpResult10620 = lerp( lerpResult10617 , temp_cast_47 , step( 8.5 , _HairHighlightDebug ));
				float3 temp_cast_48 = (1.0).xxx;
				float3 lerpResult10624 = lerp( lerpResult10620 , temp_cast_48 , step( 9.5 , _HairHighlightDebug ));
				float3 lerpResult10633 = lerp( temp_output_10552_0 , lerpResult10624 , ( step( 0.5 , _HairHighlightEnabled ) * max( step( 1E-12 , _HairHighlightStrength ) , step( 0.5 , _HairHighlightDebug ) ) ));
				float3 Emission15090 = lerpResult10633;
				
				float3 temp_cast_49 = (0.0).xxx;
				
				float Alpha15088 = (localPreserve_Current_RGBA2020).w;
				

				float3 BaseColor = temp_cast_0;
				float3 Normal = float3(0, 0, 1);
				float3 Emission = Emission15090;
				float3 Specular = temp_cast_49;
				float Metallic = 0;
				float Smoothness = 0.0;
				float Occlusion = 0.0;
				float Alpha = Alpha15088;
				float AlphaClipThreshold = 0.5;
				float AlphaClipThresholdShadow = 0.5;
				float3 BakedGI = 0;
				float3 RefractionColor = 1;
				float RefractionIndex = 1;
				float3 Transmission = 1;
				float3 Translucency = 1;

				#ifdef ASE_DEPTH_WRITE_ON
					float DepthValue = input.positionCS.z;
				#endif

				#ifdef _ALPHATEST_ON
					clip(Alpha - AlphaClipThreshold);
				#endif

				InputData inputData = (InputData)0;
				inputData.positionWS = WorldPosition;
				inputData.positionCS = input.positionCS;
				inputData.shadowCoord = ShadowCoords;

				#ifdef _NORMALMAP
					#if _NORMAL_DROPOFF_TS
						inputData.normalWS = TransformTangentToWorld(Normal, half3x3( WorldTangent, WorldBiTangent, WorldNormal ));
					#elif _NORMAL_DROPOFF_OS
						inputData.normalWS = TransformObjectToWorldNormal(Normal);
					#elif _NORMAL_DROPOFF_WS
						inputData.normalWS = Normal;
					#endif
				#else
					inputData.normalWS = WorldNormal;
				#endif

				inputData.normalWS = NormalizeNormalPerPixel(inputData.normalWS);
				inputData.viewDirectionWS = SafeNormalize( WorldViewDirection );

				#ifdef ASE_FOG
					// @diogo: no fog applied in GBuffer
				#endif
				#ifdef _ADDITIONAL_LIGHTS_VERTEX
					inputData.vertexLighting = input.fogFactorAndVertexLight.yzw;
				#endif

				#if defined(ENABLE_TERRAIN_PERPIXEL_NORMAL)
					float3 SH = SampleSH(inputData.normalWS.xyz);
				#else
					float3 SH = input.lightmapUVOrVertexSH.xyz;
				#endif

				#ifdef ASE_BAKEDGI
					inputData.bakedGI = BakedGI;
				#else
					#if defined(DYNAMICLIGHTMAP_ON)
						inputData.bakedGI = SAMPLE_GI( input.lightmapUVOrVertexSH.xy, input.dynamicLightmapUV.xy, SH, inputData.normalWS);
					#else
						inputData.bakedGI = SAMPLE_GI( input.lightmapUVOrVertexSH.xy, SH, inputData.normalWS );
					#endif
				#endif

				inputData.normalizedScreenSpaceUV = NormalizedScreenSpaceUV;
				inputData.shadowMask = SAMPLE_SHADOWMASK(input.lightmapUVOrVertexSH.xy);

				#if defined(DEBUG_DISPLAY)
					#if defined(DYNAMICLIGHTMAP_ON)
						inputData.dynamicLightmapUV = input.dynamicLightmapUV.xy;
						#endif
					#if defined(LIGHTMAP_ON)
						inputData.staticLightmapUV = input.lightmapUVOrVertexSH.xy;
					#else
						inputData.vertexSH = SH;
					#endif
				#endif

				#ifdef _DBUFFER
					ApplyDecal(input.positionCS,
						BaseColor,
						Specular,
						inputData.normalWS,
						Metallic,
						Occlusion,
						Smoothness);
				#endif

				BRDFData brdfData;
				InitializeBRDFData
				(BaseColor, Metallic, Specular, Smoothness, Alpha, brdfData);

				Light mainLight = GetMainLight(inputData.shadowCoord, inputData.positionWS, inputData.shadowMask);
				half4 color;
				MixRealtimeAndBakedGI(mainLight, inputData.normalWS, inputData.bakedGI, inputData.shadowMask);
				color.rgb = GlobalIllumination(brdfData, inputData.bakedGI, Occlusion, inputData.positionWS, inputData.normalWS, inputData.viewDirectionWS);
				color.a = Alpha;

				#ifdef ASE_FINAL_COLOR_ALPHA_MULTIPLY
					color.rgb *= color.a;
				#endif

				#ifdef ASE_DEPTH_WRITE_ON
					outputDepth = DepthValue;
				#endif

				return BRDFDataToGbuffer(brdfData, inputData, Smoothness, Emission + color.rgb, Occlusion);
			}

			ENDHLSL
		}

		
		Pass
		{
			
			Name "SceneSelectionPass"
			Tags { "LightMode"="SceneSelectionPass" }

			Cull Off
			AlphaToMask Off

			HLSLPROGRAM
            #define _SPECULAR_SETUP 1
            #define _SURFACE_TYPE_TRANSPARENT 1
            #define _NORMAL_DROPOFF_TS 1
            #define ASE_FOG 1
            #define _EMISSION
            #define ASE_VERSION 19801
            #define ASE_SRP_VERSION 120115
            #define ASE_USING_SAMPLING_MACROS 1

            #pragma multi_compile _ DOTS_INSTANCING_ON

			#pragma vertex vert
			#pragma fragment frag

			#if defined(_SPECULAR_SETUP) && defined(_ASE_LIGHTING_SIMPLE)
				#define _SPECULAR_COLOR 1
			#endif

			#define SCENESELECTIONPASS 1

			#define ATTRIBUTES_NEED_NORMAL
			#define ATTRIBUTES_NEED_TANGENT
			#define SHADERPASS SHADERPASS_DEPTHONLY

			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#define ASE_NEEDS_VERT_NORMAL
			#include "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl"
			#include "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl"


			struct Attributes
			{
				float4 positionOS : POSITION;
				float3 normalOS : NORMAL;
				float4 ase_tangent : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_color : COLOR;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_texcoord5 : TEXCOORD5;
				float4 ase_texcoord6 : TEXCOORD6;
				float4 ase_color : COLOR;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _Q2_110;
			float4 _HairFringeColorB;
			float4 _HairFringeColorA;
			float4 _HairHighlightColor;
			float4 _HairStrandTiling;
			float4 _HairUndercoatColor;
			float4 _Q2_108;
			float4 _Q2_106;
			float4 _Q2_165;
			float4 _Q2_SourceWorld;
			float4 _Q2_155;
			float4 _HairCenterOffset;
			float4 _Q2_161;
			float4 _Q2_163;
			float _HairSecondaryStrength;
			float _HairViewOffsetDown;
			float _HairViewOffsetUp;
			float _HairHighlightShift;
			float _HairUndercoatOffset;
			float _HairNoiseUV;
			float _Q2_171;
			float _HairStrandNoise;
			float _HairBandViewFalloff;
			float _HairDiffuseNormalInfluence;
			float _HairHighlightStrength;
			float _HairHighlightDarkInfluence;
			float _Q2_170;
			float _Q2_169;
			float _HairFringeStrengthA;
			float _Q2_167;
			float _HairFringeStrengthB;
			float _HairChromaticTint;
			float _HairHighlightWidth;
			float _HairSecondaryWidth;
			float _HairSecondaryOffset;
			float _HairLightTiltRightMax;
			float _HairUndercoatStrength;
			float _HairLightTiltLeftMax;
			float _HairUVFlowAxis;
			float _Q2_127;
			float _Q2_130;
			float _Q2_177;
			float _Q2_SceneEnvironment;
			float _Q2_LightingScale;
			float _Q2_160;
			float _Q2_162;
			float _Q2_176;
			float _Q2_164;
			float _Q2_191;
			float _HairUVFlowStrength;
			float _Q2_193;
			float _Q2_174;
			float _Q2_101;
			float _Q2_105;
			float _Q2_107;
			float _Q2_172;
			float _HairUndercoatWidth;
			float _HairHighlightDebug;
			float _HairRadialNormalBlend;
			float _HairDetailNormalStrength;
			float _HairStrandUV;
			float _Q2_175;
			float _HairHighlightEnabled;
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
			#endif
			#ifdef ASE_TESSELLATION
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			TEXTURE2D(_Tex2);
			SAMPLER(sampler_Tex2);
			TEXTURE2D(_Tex0);
			TEXTURE2D(_Tex1);
			TEXTURE2D(_Tex3);


			float4 Surface_Inputs2000( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4, float4 I5, float4 I6, float4 I7, float4 I8, float4 I9, float4 I10 )
			{
				return Q2InitSurface(I0,I1,I2,I3,I4,I5,I6,I7,I8,I9,I10);
			}
			
			float4 Diffuse_Texture_Linear168( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,HSUV(Q2Ctx,I0.x).xy);
			}
			
			float3 HSVToRGB( float3 c )
			{
				float4 K = float4( 1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0 );
				float3 p = abs( frac( c.xxx + K.xyz ) * 6.0 - K.www );
				return c.z * lerp( K.xxx, saturate( p - K.xxx ), c.y );
			}
			
			float3 RGBToHSV(float3 c)
			{
				float4 K = float4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
				float4 p = lerp( float4( c.bg, K.wz ), float4( c.gb, K.xy ), step( c.b, c.g ) );
				float4 q = lerp( float4( p.xyw, c.r ), float4( c.r, p.yzx ), step( p.x, c.r ) );
				float d = q.x - min( q.w, q.y );
				float e = 1.0e-10;
				return float3( abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
			}
			float4 HN_Cubic128( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex1,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex1_TexelSize);
			}
			
			float4 URP_Surface_T3076( float In0 )
			{
				return float4(Q2Ctx.T,0);
			}
			
			float4 URP_Surface_B3077( float In0 )
			{
				return float4(Q2Ctx.B,0);
			}
			
			float4 URP_Surface_geoN3078( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_Surface_geoN3089( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3105( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_MainLight_Direction3103( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_Additional_Diffuse3107( float4 I0 )
			{
				return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0);
			}
			
			float4 URP_SphericalHarmonics3109( float4 I0 )
			{
				return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0);
			}
			
			float4 FTM_Cubic102( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex3,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex3_TexelSize);
			}
			
			float4 Preserve_Current_RGBA2020( float4 I0, float4 I1 )
			{
				return Q2ToLitSurface(I0,I1.xy);
			}
			

			struct SurfaceDescription
			{
				float Alpha;
				float AlphaClipThreshold;
			};

			PackedVaryings VertexFunction(Attributes input  )
			{
				PackedVaryings output;
				ZERO_INITIALIZE(PackedVaryings, output);

				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				float3 ase_positionWS = TransformObjectToWorld( ( input.positionOS ).xyz );
				output.ase_texcoord.xyz = ase_positionWS;
				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				output.ase_texcoord1.xyz = ase_normalWS;
				float3 ase_tangentWS = TransformObjectToWorldDir( input.ase_tangent.xyz );
				output.ase_texcoord2.xyz = ase_tangentWS;
				float ase_tangentSign = input.ase_tangent.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				output.ase_texcoord3.xyz = ase_bitangentWS;
				
				output.ase_texcoord4.xy = input.ase_texcoord.xy;
				output.ase_texcoord4.zw = input.ase_texcoord1.xy;
				output.ase_texcoord5.xy = input.ase_texcoord2.xy;
				output.ase_texcoord5.zw = input.ase_texcoord3.xy;
				output.ase_texcoord6.xy = input.ase_texcoord4.xy;
				output.ase_color = input.ase_color;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				output.ase_texcoord.w = 0;
				output.ase_texcoord1.w = 0;
				output.ase_texcoord2.w = 0;
				output.ase_texcoord3.w = 0;
				output.ase_texcoord6.zw = 0;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;

				float3 positionWS = TransformObjectToWorld( input.positionOS.xyz );

				output.positionCS = TransformWorldToHClip(positionWS);

				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				float3 normalOS : NORMAL;
				float4 ase_tangent : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_color : COLOR;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.ase_tangent = input.ase_tangent;
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
				output.ase_texcoord4 = input.ase_texcoord4;
				output.ase_color = input.ase_color;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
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
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.ase_tangent = patch[0].ase_tangent * bary.x + patch[1].ase_tangent * bary.y + patch[2].ase_tangent * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				output.ase_texcoord1 = patch[0].ase_texcoord1 * bary.x + patch[1].ase_texcoord1 * bary.y + patch[2].ase_texcoord1 * bary.z;
				output.ase_texcoord2 = patch[0].ase_texcoord2 * bary.x + patch[1].ase_texcoord2 * bary.y + patch[2].ase_texcoord2 * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
				output.ase_texcoord4 = patch[0].ase_texcoord4 * bary.x + patch[1].ase_texcoord4 * bary.y + patch[2].ase_texcoord4 * bary.z;
				output.ase_color = patch[0].ase_color * bary.x + patch[1].ase_color * bary.y + patch[2].ase_color * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag(PackedVaryings input , bool ase_vface : SV_IsFrontFace) : SV_Target
			{
				SurfaceDescription surfaceDescription = (SurfaceDescription)0;

				float4 appendResult3020 = (float4((_Q2_110).rgb , 0.0));
				float4 temp_cast_0 = (_Q2_167).xxxx;
				float4 I0168 = temp_cast_0;
				float3 ase_positionWS = input.ase_texcoord.xyz;
				float4 I02000 = float4( ase_positionWS , 0.0 );
				float3 ase_normalWS = input.ase_texcoord1.xyz;
				float4 I12000 = float4( ase_normalWS , 0.0 );
				float3 ase_tangentWS = input.ase_texcoord2.xyz;
				float4 I22000 = float4( ase_tangentWS , 0.0 );
				float3 ase_bitangentWS = input.ase_texcoord3.xyz;
				float4 I32000 = float4( ase_bitangentWS , 0.0 );
				float2 texCoord2005 = input.ase_texcoord4.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I42000 = float4( texCoord2005, 0.0 , 0.0 );
				float2 texCoord2006 = input.ase_texcoord4.zw * float2( 1,1 ) + float2( 0,0 );
				float4 I52000 = float4( texCoord2006, 0.0 , 0.0 );
				float2 texCoord2007 = input.ase_texcoord5.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I62000 = float4( texCoord2007, 0.0 , 0.0 );
				float2 texCoord2008 = input.ase_texcoord5.zw * float2( 1,1 ) + float2( 0,0 );
				float4 I72000 = float4( texCoord2008, 0.0 , 0.0 );
				float2 texCoord2009 = input.ase_texcoord6.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I82000 = float4( texCoord2009, 0.0 , 0.0 );
				float4 temp_cast_10 = (ase_vface).xxxx;
				float4 I92000 = temp_cast_10;
				float4 I102000 = input.ase_color;
				float4 localSurface_Inputs2000 = Surface_Inputs2000( I02000 , I12000 , I22000 , I32000 , I42000 , I52000 , I62000 , I72000 , I82000 , I92000 , I102000 );
				float4 Surface15099 = localSurface_Inputs2000;
				float4 I1168 = Surface15099;
				TEXTURE2D(I2168) = _Tex0;
				float4 localDiffuse_Texture_Linear168 = Diffuse_Texture_Linear168( I0168 , I1168 , I2168 );
				float4 Diffuse15123 = localDiffuse_Texture_Linear168;
				float3 hsvTorgb3022 = RGBToHSV( (Diffuse15123).xyz );
				float3 hsvTorgb3036 = HSVToRGB( float3(frac( ( ( (hsvTorgb3022).x + (_Q2_169).x ) - 0.5 ) ),saturate( ( (hsvTorgb3022).y * (_Q2_170).x ) ),( (hsvTorgb3022).z * (_Q2_171).x )) );
				float3 lerpResult3039 = lerp( (Diffuse15123).xyz , hsvTorgb3036 , (_Q2_172).x);
				float4 appendResult3041 = (float4(lerpResult3039 , (Diffuse15123).w));
				float4 bright_HSV15133 = appendResult3041;
				float3 hsvTorgb3043 = RGBToHSV( (Diffuse15123).xyz );
				float3 hsvTorgb3057 = HSVToRGB( float3(frac( ( ( (hsvTorgb3043).x + (_Q2_174).x ) - 0.5 ) ),saturate( ( (hsvTorgb3043).y * (_Q2_175).x ) ),( (hsvTorgb3043).z * (_Q2_176).x )) );
				float3 lerpResult3060 = lerp( (Diffuse15123).xyz , hsvTorgb3057 , (_Q2_177).x);
				float4 appendResult3062 = (float4(lerpResult3060 , (Diffuse15123).w));
				float4 Dark_HSV15131 = appendResult3062;
				float4 temp_cast_12 = (_Q2_127).xxxx;
				float4 I0128 = temp_cast_12;
				float4 I1128 = Surface15099;
				TEXTURE2D(I2128) = _Tex1;
				float4 localHN_Cubic128 = HN_Cubic128( I0128 , I1128 , I2128 );
				float In03076 = localHN_Cubic128.x;
				float4 localURP_Surface_T3076 = URP_Surface_T3076( In03076 );
				float temp_output_3063_0 = (_Q2_130).x;
				float In03077 = localHN_Cubic128.x;
				float4 localURP_Surface_B3077 = URP_Surface_B3077( In03077 );
				float In03078 = localHN_Cubic128.x;
				float4 localURP_Surface_geoN3078 = URP_Surface_geoN3078( In03078 );
				float3 normalizeResult3086 = normalize( ( ( ( (localURP_Surface_T3076).xyz * ( ( ( (localHN_Cubic128).x * 2.0 ) - 1.0 ) * temp_output_3063_0 ) ) + ( (localURP_Surface_B3077).xyz * ( ( 1.0 - ( (localHN_Cubic128).y * 2.0 ) ) * temp_output_3063_0 ) ) ) + (localURP_Surface_geoN3078).xyz ) );
				float4 appendResult3088 = (float4(normalizeResult3086 , 1.0));
				float4 TBN15101 = appendResult3088;
				float In03089 = TBN15101.x;
				float4 localURP_Surface_geoN3089 = URP_Surface_geoN3089( In03089 );
				float3 temp_output_3091_0 = (TBN15101).xyz;
				float dotResult3095 = dot( temp_output_3091_0 , temp_output_3091_0 );
				float dotResult3093 = dot( temp_output_3091_0 , temp_output_3091_0 );
				float3 lerpResult3100 = lerp( (localURP_Surface_geoN3089).xyz , ( temp_output_3091_0 / sqrt( max( dotResult3095 , 1E-12 ) ) ) , step( 1E-08 , dotResult3093 ));
				float4 I03105 = float4( lerpResult3100 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3105 = URP_MainLight_Shadowed_Radiance3105( I03105 );
				float4 I03103 = float4( lerpResult3100 , 0.0 );
				float4 localURP_MainLight_Direction3103 = URP_MainLight_Direction3103( I03103 );
				float dotResult3111 = dot( lerpResult3100 , (localURP_MainLight_Direction3103).xyz );
				float4 I03107 = float4( lerpResult3100 , 0.0 );
				float4 localURP_Additional_Diffuse3107 = URP_Additional_Diffuse3107( I03107 );
				float4 I03109 = float4( lerpResult3100 , 0.0 );
				float4 localURP_SphericalHarmonics3109 = URP_SphericalHarmonics3109( I03109 );
				float3 lerpResult3116 = lerp( (_Q2_SourceWorld).rgb , (localURP_SphericalHarmonics3109).xyz , saturate( (_Q2_SceneEnvironment).x ));
				float4 appendResult3125 = (float4(( ( ( (_Q2_155).rgb * ( ( ( (localURP_MainLight_Shadowed_Radiance3105).xyz * saturate( dotResult3111 ) ) + (localURP_Additional_Diffuse3107).xyz ) + lerpResult3116 ) ) * 0.3183099 ) * (_Q2_LightingScale).x ) , 1.0));
				float4 MainColor15110 = appendResult3125;
				float3 hsvTorgb3127 = RGBToHSV( (MainColor15110).xyz );
				float4 appendResult3129 = (float4(hsvTorgb3127 , (MainColor15110).w));
				float4 MainHSV15118 = appendResult3129;
				float4 Node15915121 = (MainHSV15118).zzzz;
				float dotResult3133 = dot( (Node15915121).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3143 = lerp( _Q2_161 , _Q2_163 , saturate( ( ( dotResult3133 - (_Q2_160).x ) / max( ( (_Q2_162).x - (_Q2_160).x ) , 1E-07 ) ) ));
				float4 lerpResult3153 = lerp( lerpResult3143 , _Q2_165 , saturate( ( ( dotResult3133 - (_Q2_162).x ) / max( ( (_Q2_164).x - (_Q2_162).x ) , 1E-07 ) ) ));
				float4 three_valeur15135 = lerpResult3153;
				float dotResult3156 = dot( (three_valeur15135).rgb , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3158 = lerp( bright_HSV15133 , Dark_HSV15131 , saturate( dotResult3156 ));
				float4 appendResult3500 = (float4(lerpResult3158.xyz , (lerpResult3158).w));
				float4 DarkAndBlight15138 = appendResult3500;
				float4 Node18915116 = (MainHSV15118).xxxx;
				float4 Node_19015114 = (MainHSV15118).yyyy;
				float3 hsvTorgb3506 = HSVToRGB( float3((Node18915116).x,(Node_19015114).x,(_Q2_191).x) );
				float4 appendResult3508 = (float4(hsvTorgb3506 , 1.0));
				float4 HSV15112 = appendResult3508;
				float dotResult3511 = dot( (_Q2_193).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3516 = lerp( float3(1,1,1) , (HSV15112).xyz , saturate( dotResult3511 ));
				float4 appendResult3519 = (float4(( (DarkAndBlight15138).xyz * lerpResult3516 ) , (DarkAndBlight15138).w));
				float4 temp_cast_22 = (_Q2_101).xxxx;
				float4 I0102 = temp_cast_22;
				float4 I1102 = Surface15099;
				TEXTURE2D(I2102) = _Tex3;
				float4 localFTM_Cubic102 = FTM_Cubic102( I0102 , I1102 , I2102 );
				float dotResult3003 = dot( ((localFTM_Cubic102).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3013 = lerp( _Q2_106 , _Q2_108 , saturate( ( ( dotResult3003 - (_Q2_105).x ) / max( ( (_Q2_107).x - (_Q2_105).x ) , 1E-07 ) ) ));
				float4 AlphaHSV15129 = lerpResult3013;
				float dotResult3016 = dot( (AlphaHSV15129).rgb , float3(0.2126,0.7152,0.0722) );
				float temp_output_3017_0 = saturate( dotResult3016 );
				float3 lerpResult3528 = lerp( ( (appendResult3020).xyz * (appendResult3020).w ) , (appendResult3519).xyz , temp_output_3017_0);
				float dotResult3522 = dot( (appendResult3020).xyz , float3(0.2126,0.7152,0.0722) );
				float4 appendResult3535 = (float4(lerpResult3528 , ( 1.0 - ( ( ( 1.0 - temp_output_3017_0 ) * ( 1.0 - (appendResult3020).w ) ) * saturate( dotResult3522 ) ) )));
				float4 Alphasurface15094 = appendResult3535;
				float4 I02020 = Alphasurface15094;
				float4 localURP_Exact_Screen_UV2030 = ( float4(GetNormalizedScreenSpaceUV(input.positionCS),0,0) );
				float4 I12020 = localURP_Exact_Screen_UV2030;
				float4 localPreserve_Current_RGBA2020 = Preserve_Current_RGBA2020( I02020 , I12020 );
				float Alpha15088 = (localPreserve_Current_RGBA2020).w;
				

				surfaceDescription.Alpha = Alpha15088;
				surfaceDescription.AlphaClipThreshold = 0.5;

				#if _ALPHATEST_ON
					float alphaClipThreshold = 0.01f;
					#if ALPHA_CLIP_THRESHOLD
						alphaClipThreshold = surfaceDescription.AlphaClipThreshold;
					#endif
					clip(surfaceDescription.Alpha - alphaClipThreshold);
				#endif

				half4 outColor = 0;

				#ifdef SCENESELECTIONPASS
					outColor = half4(_ObjectId, _PassValue, 1.0, 1.0);
				#elif defined(SCENEPICKINGPASS)
					outColor = _SelectionID;
				#endif

				return outColor;
			}

			ENDHLSL
		}

		
		Pass
		{
			
			Name "ScenePickingPass"
			Tags { "LightMode"="Picking" }

			AlphaToMask Off

			HLSLPROGRAM
            #define _SPECULAR_SETUP 1
            #define _SURFACE_TYPE_TRANSPARENT 1
            #define _NORMAL_DROPOFF_TS 1
            #define ASE_FOG 1
            #define _EMISSION
            #define ASE_VERSION 19801
            #define ASE_SRP_VERSION 120115
            #define ASE_USING_SAMPLING_MACROS 1

            #pragma multi_compile _ DOTS_INSTANCING_ON

			#pragma vertex vert
			#pragma fragment frag

			#if defined(_SPECULAR_SETUP) && defined(_ASE_LIGHTING_SIMPLE)
				#define _SPECULAR_COLOR 1
			#endif

		    #define SCENEPICKINGPASS 1

			#define ATTRIBUTES_NEED_NORMAL
			#define ATTRIBUTES_NEED_TANGENT
			#define SHADERPASS SHADERPASS_DEPTHONLY

			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
			#include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"

			#define ASE_NEEDS_VERT_NORMAL
			#include "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl"
			#include "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl"


			struct Attributes
			{
				float4 positionOS : POSITION;
				float3 normalOS : NORMAL;
				float4 ase_tangent : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_color : COLOR;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct PackedVaryings
			{
				float4 positionCS : SV_POSITION;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_texcoord5 : TEXCOORD5;
				float4 ase_texcoord6 : TEXCOORD6;
				float4 ase_color : COLOR;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			CBUFFER_START(UnityPerMaterial)
			float4 _Q2_110;
			float4 _HairFringeColorB;
			float4 _HairFringeColorA;
			float4 _HairHighlightColor;
			float4 _HairStrandTiling;
			float4 _HairUndercoatColor;
			float4 _Q2_108;
			float4 _Q2_106;
			float4 _Q2_165;
			float4 _Q2_SourceWorld;
			float4 _Q2_155;
			float4 _HairCenterOffset;
			float4 _Q2_161;
			float4 _Q2_163;
			float _HairSecondaryStrength;
			float _HairViewOffsetDown;
			float _HairViewOffsetUp;
			float _HairHighlightShift;
			float _HairUndercoatOffset;
			float _HairNoiseUV;
			float _Q2_171;
			float _HairStrandNoise;
			float _HairBandViewFalloff;
			float _HairDiffuseNormalInfluence;
			float _HairHighlightStrength;
			float _HairHighlightDarkInfluence;
			float _Q2_170;
			float _Q2_169;
			float _HairFringeStrengthA;
			float _Q2_167;
			float _HairFringeStrengthB;
			float _HairChromaticTint;
			float _HairHighlightWidth;
			float _HairSecondaryWidth;
			float _HairSecondaryOffset;
			float _HairLightTiltRightMax;
			float _HairUndercoatStrength;
			float _HairLightTiltLeftMax;
			float _HairUVFlowAxis;
			float _Q2_127;
			float _Q2_130;
			float _Q2_177;
			float _Q2_SceneEnvironment;
			float _Q2_LightingScale;
			float _Q2_160;
			float _Q2_162;
			float _Q2_176;
			float _Q2_164;
			float _Q2_191;
			float _HairUVFlowStrength;
			float _Q2_193;
			float _Q2_174;
			float _Q2_101;
			float _Q2_105;
			float _Q2_107;
			float _Q2_172;
			float _HairUndercoatWidth;
			float _HairHighlightDebug;
			float _HairRadialNormalBlend;
			float _HairDetailNormalStrength;
			float _HairStrandUV;
			float _Q2_175;
			float _HairHighlightEnabled;
			#ifdef ASE_TRANSMISSION
				float _TransmissionShadow;
			#endif
			#ifdef ASE_TRANSLUCENCY
				float _TransStrength;
				float _TransNormal;
				float _TransScattering;
				float _TransDirect;
				float _TransAmbient;
				float _TransShadow;
			#endif
			#ifdef ASE_TESSELLATION
				float _TessPhongStrength;
				float _TessValue;
				float _TessMin;
				float _TessMax;
				float _TessEdgeLength;
				float _TessMaxDisp;
			#endif
			CBUFFER_END

			#ifdef SCENEPICKINGPASS
				float4 _SelectionID;
			#endif

			#ifdef SCENESELECTIONPASS
				int _ObjectId;
				int _PassValue;
			#endif

			TEXTURE2D(_Tex2);
			SAMPLER(sampler_Tex2);
			TEXTURE2D(_Tex0);
			TEXTURE2D(_Tex1);
			TEXTURE2D(_Tex3);


			float4 Surface_Inputs2000( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4, float4 I5, float4 I6, float4 I7, float4 I8, float4 I9, float4 I10 )
			{
				return Q2InitSurface(I0,I1,I2,I3,I4,I5,I6,I7,I8,I9,I10);
			}
			
			float4 Diffuse_Texture_Linear168( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,HSUV(Q2Ctx,I0.x).xy);
			}
			
			float3 HSVToRGB( float3 c )
			{
				float4 K = float4( 1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0 );
				float3 p = abs( frac( c.xxx + K.xyz ) * 6.0 - K.www );
				return c.z * lerp( K.xxx, saturate( p - K.xxx ), c.y );
			}
			
			float3 RGBToHSV(float3 c)
			{
				float4 K = float4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
				float4 p = lerp( float4( c.bg, K.wz ), float4( c.gb, K.xy ), step( c.b, c.g ) );
				float4 q = lerp( float4( p.xyw, c.r ), float4( c.r, p.yzx ), step( p.x, c.r ) );
				float d = q.x - min( q.w, q.y );
				float e = 1.0e-10;
				return float3( abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
			}
			float4 HN_Cubic128( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex1,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex1_TexelSize);
			}
			
			float4 URP_Surface_T3076( float In0 )
			{
				return float4(Q2Ctx.T,0);
			}
			
			float4 URP_Surface_B3077( float In0 )
			{
				return float4(Q2Ctx.B,0);
			}
			
			float4 URP_Surface_geoN3078( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_Surface_geoN3089( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3105( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_MainLight_Direction3103( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_Additional_Diffuse3107( float4 I0 )
			{
				return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0);
			}
			
			float4 URP_SphericalHarmonics3109( float4 I0 )
			{
				return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0);
			}
			
			float4 FTM_Cubic102( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex3,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex3_TexelSize);
			}
			
			float4 Preserve_Current_RGBA2020( float4 I0, float4 I1 )
			{
				return Q2ToLitSurface(I0,I1.xy);
			}
			

			struct SurfaceDescription
			{
				float Alpha;
				float AlphaClipThreshold;
			};

			PackedVaryings VertexFunction(Attributes input  )
			{
				PackedVaryings output;
				ZERO_INITIALIZE(PackedVaryings, output);

				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

				float3 ase_positionWS = TransformObjectToWorld( ( input.positionOS ).xyz );
				output.ase_texcoord.xyz = ase_positionWS;
				float3 ase_normalWS = TransformObjectToWorldNormal( input.normalOS );
				output.ase_texcoord1.xyz = ase_normalWS;
				float3 ase_tangentWS = TransformObjectToWorldDir( input.ase_tangent.xyz );
				output.ase_texcoord2.xyz = ase_tangentWS;
				float ase_tangentSign = input.ase_tangent.w * ( unity_WorldTransformParams.w >= 0.0 ? 1.0 : -1.0 );
				float3 ase_bitangentWS = cross( ase_normalWS, ase_tangentWS ) * ase_tangentSign;
				output.ase_texcoord3.xyz = ase_bitangentWS;
				
				output.ase_texcoord4.xy = input.ase_texcoord.xy;
				output.ase_texcoord4.zw = input.ase_texcoord1.xy;
				output.ase_texcoord5.xy = input.ase_texcoord2.xy;
				output.ase_texcoord5.zw = input.ase_texcoord3.xy;
				output.ase_texcoord6.xy = input.ase_texcoord4.xy;
				output.ase_color = input.ase_color;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				output.ase_texcoord.w = 0;
				output.ase_texcoord1.w = 0;
				output.ase_texcoord2.w = 0;
				output.ase_texcoord3.w = 0;
				output.ase_texcoord6.zw = 0;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					float3 defaultVertexValue = input.positionOS.xyz;
				#else
					float3 defaultVertexValue = float3(0, 0, 0);
				#endif

				float3 vertexValue = defaultVertexValue;

				#ifdef ASE_ABSOLUTE_VERTEX_POS
					input.positionOS.xyz = vertexValue;
				#else
					input.positionOS.xyz += vertexValue;
				#endif

				input.normalOS = input.normalOS;

				float3 positionWS = TransformObjectToWorld( input.positionOS.xyz );
				output.positionCS = TransformWorldToHClip(positionWS);

				return output;
			}

			#if defined(ASE_TESSELLATION)
			struct VertexControl
			{
				float4 positionOS : INTERNALTESSPOS;
				float3 normalOS : NORMAL;
				float4 ase_tangent : TANGENT;
				float4 ase_texcoord : TEXCOORD0;
				float4 ase_texcoord1 : TEXCOORD1;
				float4 ase_texcoord2 : TEXCOORD2;
				float4 ase_texcoord3 : TEXCOORD3;
				float4 ase_texcoord4 : TEXCOORD4;
				float4 ase_color : COLOR;

				UNITY_VERTEX_INPUT_INSTANCE_ID
			};

			struct TessellationFactors
			{
				float edge[3] : SV_TessFactor;
				float inside : SV_InsideTessFactor;
			};

			VertexControl vert ( Attributes input )
			{
				VertexControl output;
				UNITY_SETUP_INSTANCE_ID(input);
				UNITY_TRANSFER_INSTANCE_ID(input, output);
				output.positionOS = input.positionOS;
				output.normalOS = input.normalOS;
				output.ase_tangent = input.ase_tangent;
				output.ase_texcoord = input.ase_texcoord;
				output.ase_texcoord1 = input.ase_texcoord1;
				output.ase_texcoord2 = input.ase_texcoord2;
				output.ase_texcoord3 = input.ase_texcoord3;
				output.ase_texcoord4 = input.ase_texcoord4;
				output.ase_color = input.ase_color;
				return output;
			}

			TessellationFactors TessellationFunction (InputPatch<VertexControl,3> input)
			{
				TessellationFactors output;
				float4 tf = 1;
				float tessValue = _TessValue; float tessMin = _TessMin; float tessMax = _TessMax;
				float edgeLength = _TessEdgeLength; float tessMaxDisp = _TessMaxDisp;
				#if defined(ASE_FIXED_TESSELLATION)
				tf = FixedTess( tessValue );
				#elif defined(ASE_DISTANCE_TESSELLATION)
				tf = DistanceBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, tessValue, tessMin, tessMax, GetObjectToWorldMatrix(), _WorldSpaceCameraPos );
				#elif defined(ASE_LENGTH_TESSELLATION)
				tf = EdgeLengthBasedTess(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams );
				#elif defined(ASE_LENGTH_CULL_TESSELLATION)
				tf = EdgeLengthBasedTessCull(input[0].positionOS, input[1].positionOS, input[2].positionOS, edgeLength, tessMaxDisp, GetObjectToWorldMatrix(), _WorldSpaceCameraPos, _ScreenParams, unity_CameraWorldClipPlanes );
				#endif
				output.edge[0] = tf.x; output.edge[1] = tf.y; output.edge[2] = tf.z; output.inside = tf.w;
				return output;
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
			PackedVaryings DomainFunction(TessellationFactors factors, OutputPatch<VertexControl, 3> patch, float3 bary : SV_DomainLocation)
			{
				Attributes output = (Attributes) 0;
				output.positionOS = patch[0].positionOS * bary.x + patch[1].positionOS * bary.y + patch[2].positionOS * bary.z;
				output.normalOS = patch[0].normalOS * bary.x + patch[1].normalOS * bary.y + patch[2].normalOS * bary.z;
				output.ase_tangent = patch[0].ase_tangent * bary.x + patch[1].ase_tangent * bary.y + patch[2].ase_tangent * bary.z;
				output.ase_texcoord = patch[0].ase_texcoord * bary.x + patch[1].ase_texcoord * bary.y + patch[2].ase_texcoord * bary.z;
				output.ase_texcoord1 = patch[0].ase_texcoord1 * bary.x + patch[1].ase_texcoord1 * bary.y + patch[2].ase_texcoord1 * bary.z;
				output.ase_texcoord2 = patch[0].ase_texcoord2 * bary.x + patch[1].ase_texcoord2 * bary.y + patch[2].ase_texcoord2 * bary.z;
				output.ase_texcoord3 = patch[0].ase_texcoord3 * bary.x + patch[1].ase_texcoord3 * bary.y + patch[2].ase_texcoord3 * bary.z;
				output.ase_texcoord4 = patch[0].ase_texcoord4 * bary.x + patch[1].ase_texcoord4 * bary.y + patch[2].ase_texcoord4 * bary.z;
				output.ase_color = patch[0].ase_color * bary.x + patch[1].ase_color * bary.y + patch[2].ase_color * bary.z;
				#if defined(ASE_PHONG_TESSELLATION)
				float3 pp[3];
				for (int i = 0; i < 3; ++i)
					pp[i] = output.positionOS.xyz - patch[i].normalOS * (dot(output.positionOS.xyz, patch[i].normalOS) - dot(patch[i].positionOS.xyz, patch[i].normalOS));
				float phongStrength = _TessPhongStrength;
				output.positionOS.xyz = phongStrength * (pp[0]*bary.x + pp[1]*bary.y + pp[2]*bary.z) + (1.0f-phongStrength) * output.positionOS.xyz;
				#endif
				UNITY_TRANSFER_INSTANCE_ID(patch[0], output);
				return VertexFunction(output);
			}
			#else
			PackedVaryings vert ( Attributes input )
			{
				return VertexFunction( input );
			}
			#endif

			half4 frag(PackedVaryings input , bool ase_vface : SV_IsFrontFace) : SV_Target
			{
				SurfaceDescription surfaceDescription = (SurfaceDescription)0;

				float4 appendResult3020 = (float4((_Q2_110).rgb , 0.0));
				float4 temp_cast_0 = (_Q2_167).xxxx;
				float4 I0168 = temp_cast_0;
				float3 ase_positionWS = input.ase_texcoord.xyz;
				float4 I02000 = float4( ase_positionWS , 0.0 );
				float3 ase_normalWS = input.ase_texcoord1.xyz;
				float4 I12000 = float4( ase_normalWS , 0.0 );
				float3 ase_tangentWS = input.ase_texcoord2.xyz;
				float4 I22000 = float4( ase_tangentWS , 0.0 );
				float3 ase_bitangentWS = input.ase_texcoord3.xyz;
				float4 I32000 = float4( ase_bitangentWS , 0.0 );
				float2 texCoord2005 = input.ase_texcoord4.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I42000 = float4( texCoord2005, 0.0 , 0.0 );
				float2 texCoord2006 = input.ase_texcoord4.zw * float2( 1,1 ) + float2( 0,0 );
				float4 I52000 = float4( texCoord2006, 0.0 , 0.0 );
				float2 texCoord2007 = input.ase_texcoord5.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I62000 = float4( texCoord2007, 0.0 , 0.0 );
				float2 texCoord2008 = input.ase_texcoord5.zw * float2( 1,1 ) + float2( 0,0 );
				float4 I72000 = float4( texCoord2008, 0.0 , 0.0 );
				float2 texCoord2009 = input.ase_texcoord6.xy * float2( 1,1 ) + float2( 0,0 );
				float4 I82000 = float4( texCoord2009, 0.0 , 0.0 );
				float4 temp_cast_10 = (ase_vface).xxxx;
				float4 I92000 = temp_cast_10;
				float4 I102000 = input.ase_color;
				float4 localSurface_Inputs2000 = Surface_Inputs2000( I02000 , I12000 , I22000 , I32000 , I42000 , I52000 , I62000 , I72000 , I82000 , I92000 , I102000 );
				float4 Surface15099 = localSurface_Inputs2000;
				float4 I1168 = Surface15099;
				TEXTURE2D(I2168) = _Tex0;
				float4 localDiffuse_Texture_Linear168 = Diffuse_Texture_Linear168( I0168 , I1168 , I2168 );
				float4 Diffuse15123 = localDiffuse_Texture_Linear168;
				float3 hsvTorgb3022 = RGBToHSV( (Diffuse15123).xyz );
				float3 hsvTorgb3036 = HSVToRGB( float3(frac( ( ( (hsvTorgb3022).x + (_Q2_169).x ) - 0.5 ) ),saturate( ( (hsvTorgb3022).y * (_Q2_170).x ) ),( (hsvTorgb3022).z * (_Q2_171).x )) );
				float3 lerpResult3039 = lerp( (Diffuse15123).xyz , hsvTorgb3036 , (_Q2_172).x);
				float4 appendResult3041 = (float4(lerpResult3039 , (Diffuse15123).w));
				float4 bright_HSV15133 = appendResult3041;
				float3 hsvTorgb3043 = RGBToHSV( (Diffuse15123).xyz );
				float3 hsvTorgb3057 = HSVToRGB( float3(frac( ( ( (hsvTorgb3043).x + (_Q2_174).x ) - 0.5 ) ),saturate( ( (hsvTorgb3043).y * (_Q2_175).x ) ),( (hsvTorgb3043).z * (_Q2_176).x )) );
				float3 lerpResult3060 = lerp( (Diffuse15123).xyz , hsvTorgb3057 , (_Q2_177).x);
				float4 appendResult3062 = (float4(lerpResult3060 , (Diffuse15123).w));
				float4 Dark_HSV15131 = appendResult3062;
				float4 temp_cast_12 = (_Q2_127).xxxx;
				float4 I0128 = temp_cast_12;
				float4 I1128 = Surface15099;
				TEXTURE2D(I2128) = _Tex1;
				float4 localHN_Cubic128 = HN_Cubic128( I0128 , I1128 , I2128 );
				float In03076 = localHN_Cubic128.x;
				float4 localURP_Surface_T3076 = URP_Surface_T3076( In03076 );
				float temp_output_3063_0 = (_Q2_130).x;
				float In03077 = localHN_Cubic128.x;
				float4 localURP_Surface_B3077 = URP_Surface_B3077( In03077 );
				float In03078 = localHN_Cubic128.x;
				float4 localURP_Surface_geoN3078 = URP_Surface_geoN3078( In03078 );
				float3 normalizeResult3086 = normalize( ( ( ( (localURP_Surface_T3076).xyz * ( ( ( (localHN_Cubic128).x * 2.0 ) - 1.0 ) * temp_output_3063_0 ) ) + ( (localURP_Surface_B3077).xyz * ( ( 1.0 - ( (localHN_Cubic128).y * 2.0 ) ) * temp_output_3063_0 ) ) ) + (localURP_Surface_geoN3078).xyz ) );
				float4 appendResult3088 = (float4(normalizeResult3086 , 1.0));
				float4 TBN15101 = appendResult3088;
				float In03089 = TBN15101.x;
				float4 localURP_Surface_geoN3089 = URP_Surface_geoN3089( In03089 );
				float3 temp_output_3091_0 = (TBN15101).xyz;
				float dotResult3095 = dot( temp_output_3091_0 , temp_output_3091_0 );
				float dotResult3093 = dot( temp_output_3091_0 , temp_output_3091_0 );
				float3 lerpResult3100 = lerp( (localURP_Surface_geoN3089).xyz , ( temp_output_3091_0 / sqrt( max( dotResult3095 , 1E-12 ) ) ) , step( 1E-08 , dotResult3093 ));
				float4 I03105 = float4( lerpResult3100 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3105 = URP_MainLight_Shadowed_Radiance3105( I03105 );
				float4 I03103 = float4( lerpResult3100 , 0.0 );
				float4 localURP_MainLight_Direction3103 = URP_MainLight_Direction3103( I03103 );
				float dotResult3111 = dot( lerpResult3100 , (localURP_MainLight_Direction3103).xyz );
				float4 I03107 = float4( lerpResult3100 , 0.0 );
				float4 localURP_Additional_Diffuse3107 = URP_Additional_Diffuse3107( I03107 );
				float4 I03109 = float4( lerpResult3100 , 0.0 );
				float4 localURP_SphericalHarmonics3109 = URP_SphericalHarmonics3109( I03109 );
				float3 lerpResult3116 = lerp( (_Q2_SourceWorld).rgb , (localURP_SphericalHarmonics3109).xyz , saturate( (_Q2_SceneEnvironment).x ));
				float4 appendResult3125 = (float4(( ( ( (_Q2_155).rgb * ( ( ( (localURP_MainLight_Shadowed_Radiance3105).xyz * saturate( dotResult3111 ) ) + (localURP_Additional_Diffuse3107).xyz ) + lerpResult3116 ) ) * 0.3183099 ) * (_Q2_LightingScale).x ) , 1.0));
				float4 MainColor15110 = appendResult3125;
				float3 hsvTorgb3127 = RGBToHSV( (MainColor15110).xyz );
				float4 appendResult3129 = (float4(hsvTorgb3127 , (MainColor15110).w));
				float4 MainHSV15118 = appendResult3129;
				float4 Node15915121 = (MainHSV15118).zzzz;
				float dotResult3133 = dot( (Node15915121).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3143 = lerp( _Q2_161 , _Q2_163 , saturate( ( ( dotResult3133 - (_Q2_160).x ) / max( ( (_Q2_162).x - (_Q2_160).x ) , 1E-07 ) ) ));
				float4 lerpResult3153 = lerp( lerpResult3143 , _Q2_165 , saturate( ( ( dotResult3133 - (_Q2_162).x ) / max( ( (_Q2_164).x - (_Q2_162).x ) , 1E-07 ) ) ));
				float4 three_valeur15135 = lerpResult3153;
				float dotResult3156 = dot( (three_valeur15135).rgb , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3158 = lerp( bright_HSV15133 , Dark_HSV15131 , saturate( dotResult3156 ));
				float4 appendResult3500 = (float4(lerpResult3158.xyz , (lerpResult3158).w));
				float4 DarkAndBlight15138 = appendResult3500;
				float4 Node18915116 = (MainHSV15118).xxxx;
				float4 Node_19015114 = (MainHSV15118).yyyy;
				float3 hsvTorgb3506 = HSVToRGB( float3((Node18915116).x,(Node_19015114).x,(_Q2_191).x) );
				float4 appendResult3508 = (float4(hsvTorgb3506 , 1.0));
				float4 HSV15112 = appendResult3508;
				float dotResult3511 = dot( (_Q2_193).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3516 = lerp( float3(1,1,1) , (HSV15112).xyz , saturate( dotResult3511 ));
				float4 appendResult3519 = (float4(( (DarkAndBlight15138).xyz * lerpResult3516 ) , (DarkAndBlight15138).w));
				float4 temp_cast_22 = (_Q2_101).xxxx;
				float4 I0102 = temp_cast_22;
				float4 I1102 = Surface15099;
				TEXTURE2D(I2102) = _Tex3;
				float4 localFTM_Cubic102 = FTM_Cubic102( I0102 , I1102 , I2102 );
				float dotResult3003 = dot( ((localFTM_Cubic102).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3013 = lerp( _Q2_106 , _Q2_108 , saturate( ( ( dotResult3003 - (_Q2_105).x ) / max( ( (_Q2_107).x - (_Q2_105).x ) , 1E-07 ) ) ));
				float4 AlphaHSV15129 = lerpResult3013;
				float dotResult3016 = dot( (AlphaHSV15129).rgb , float3(0.2126,0.7152,0.0722) );
				float temp_output_3017_0 = saturate( dotResult3016 );
				float3 lerpResult3528 = lerp( ( (appendResult3020).xyz * (appendResult3020).w ) , (appendResult3519).xyz , temp_output_3017_0);
				float dotResult3522 = dot( (appendResult3020).xyz , float3(0.2126,0.7152,0.0722) );
				float4 appendResult3535 = (float4(lerpResult3528 , ( 1.0 - ( ( ( 1.0 - temp_output_3017_0 ) * ( 1.0 - (appendResult3020).w ) ) * saturate( dotResult3522 ) ) )));
				float4 Alphasurface15094 = appendResult3535;
				float4 I02020 = Alphasurface15094;
				float4 localURP_Exact_Screen_UV2030 = ( float4(GetNormalizedScreenSpaceUV(input.positionCS),0,0) );
				float4 I12020 = localURP_Exact_Screen_UV2030;
				float4 localPreserve_Current_RGBA2020 = Preserve_Current_RGBA2020( I02020 , I12020 );
				float Alpha15088 = (localPreserve_Current_RGBA2020).w;
				

				surfaceDescription.Alpha = Alpha15088;
				surfaceDescription.AlphaClipThreshold = 0.5;

				#if _ALPHATEST_ON
					float alphaClipThreshold = 0.01f;
					#if ALPHA_CLIP_THRESHOLD
						alphaClipThreshold = surfaceDescription.AlphaClipThreshold;
					#endif
						clip(surfaceDescription.Alpha - alphaClipThreshold);
				#endif

				half4 outColor = 0;

				#ifdef SCENESELECTIONPASS
					outColor = half4(_ObjectId, _PassValue, 1.0, 1.0);
				#elif defined(SCENEPICKINGPASS)
					outColor = _SelectionID;
				#endif

				return outColor;
			}

			ENDHLSL
		}
		
	}
	
	CustomEditor "Q2BangsASEShaderGUI"
	FallBack "Hidden/Shader Graph/FallbackError"
	
	Fallback Off
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.VertexBinormalNode;2004;-3904,2992;Inherit;False;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.TextureCoordinatesNode;2005;-3904,3168;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;2006;-3904,3328;Inherit;False;1;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;2007;-3904,3504;Inherit;False;2;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;2008;-3888,3664;Inherit;False;3;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;2009;-3904,3808;Inherit;False;4;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.FaceVariableNode;2010;-3808,3936;Inherit;False;0;1;FLOAT;0
Node;AmplifyShaderEditor.VertexColorNode;2011;-3872,4064;Inherit;False;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.VertexTangentNode;2003;-3936,2784;Inherit;False;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.WorldNormalVector;2002;-4016,2576;Inherit;False;False;1;0;FLOAT3;0,0,1;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.WorldPosInputsNode;2001;-4000,2400;Inherit;False;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.CustomExpressionNode;2000;-3488,2816;Float;False;return Q2InitSurface(I0,I1,I2,I3,I4,I5,I6,I7,I8,I9,I10)@;4;Create;11;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;True;I3;FLOAT4;0,0,0,0;In;;Float;False;True;I4;FLOAT4;0,0,0,0;In;;Float;False;True;I5;FLOAT4;0,0,0,0;In;;Float;False;True;I6;FLOAT4;0,0,0,0;In;;Float;False;True;I7;FLOAT4;0,0,0,0;In;;Float;False;True;I8;FLOAT4;0,0,0,0;In;;Float;False;True;I9;FLOAT4;0,0,0,0;In;;Float;False;True;I10;FLOAT4;0,0,0,0;In;;Float;False;Surface_Inputs;True;False;0;;False;11;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;3;FLOAT4;0,0,0,0;False;4;FLOAT4;0,0,0,0;False;5;FLOAT4;0,0,0,0;False;6;FLOAT4;0,0,0,0;False;7;FLOAT4;0,0,0,0;False;8;FLOAT4;0,0,0,0;False;9;FLOAT4;0,0,0,0;False;10;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15099;-3200,2816;Inherit;False;Surface;-1;True;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CommentaryNode;3540;-320,2656;Inherit;False;2620;1200;03 法线贴图 / TBN 组合;25;128;3087;3085;3084;3083;3082;3080;3081;3079;3075;3069;3077;3076;3074;3068;3063;3073;3070;3067;3066;130;3072;3071;3065;3064;03 法线贴图 / TBN 组合;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;127;-736,3088;Float;False;Property;_Q2_127;图像纹理.005 / UV Channel;7;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TexturePropertyNode;2101;-720,3456;Inherit;True;Property;_Tex1;Normal;31;0;Create;True;0;0;0;True;0;False;904b4dc942354f12b7de3fb49669845e;904b4dc942354f12b7de3fb49669845e;False;white;Auto;Texture2D;-1;0;2;SAMPLER2D;0;SAMPLERSTATE;1
Node;AmplifyShaderEditor.GetLocalVarNode;15100;-688,3232;Inherit;False;15099;Surface;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;128;-288,3088;Float;False;return Q2Cubic(TEXTURE2D_ARGS(_Tex1,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex1_TexelSize)@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;SAMPLER2D;0,0,0,0;In;;Float;False;HN_Cubic;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;SAMPLER2D;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3064;576,2928;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3065;336,2720;Inherit;False;Constant;_Float4;Float 4;67;0;Create;True;0;0;0;False;0;False;2;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3071;576,3152;Inherit;False;FLOAT;1;1;1;1;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3072;336,3376;Inherit;False;Constant;_Float7;Float 7;67;0;Create;True;0;0;0;False;0;False;2;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;130;-256,2720;Float;False;Property;_Q2_130;Group / Strength;8;0;Create;True;0;0;0;False;0;False;0.75;0.75;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3066;816,2720;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3067;336,2928;Inherit;False;Constant;_Float5;Float 5;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3070;336,3152;Inherit;False;Constant;_Float6;Float 6;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3073;816,2928;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3063;576,2720;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3068;1056,2720;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3074;1056,2928;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;3076;576,3376;Inherit;False;return float4(Q2Ctx.T,0)@;4;Create;1;True;In0;FLOAT;0;In;;Inherit;False;URP_Surface_T;True;False;0;;False;1;0;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;3077;576,3600;Inherit;False;return float4(Q2Ctx.B,0)@;4;Create;1;True;In0;FLOAT;0;In;;Inherit;False;URP_Surface_B;True;False;0;;False;1;0;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3069;1296,2720;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3075;1296,2928;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3079;816,3152;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3081;816,3376;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CustomExpressionNode;3078;576,3808;Inherit;False;return float4(Q2Ctx.geoN,0)@;4;Create;1;True;In0;FLOAT;0;In;;Inherit;False;URP_Surface_geoN;True;False;0;;False;1;0;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3080;1536,2720;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3082;1536,2928;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3083;1776,2720;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3084;816,3600;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3085;2016,2720;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.NormalizeNode;3086;2256,2720;Inherit;False;False;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;3087;336,3600;Inherit;False;Constant;_Float8;Float 8;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3088;2480,2720;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CommentaryNode;3539;-672,4288;Inherit;False;4752.573;1276.362;02 漫反射 / 主光 · 附加光 · 环境;43;15110;3125;3124;3123;3121;3122;3120;1000;3119;3118;3117;155;3116;3114;3108;3110;3115;3102;3113;3107;3106;3109;3101;1003;3112;3105;1002;3111;3104;3103;3100;3094;3099;3090;3092;3093;3098;3089;3097;3095;3096;3091;15103;02 漫反射 / 主光 · 附加光 · 环境;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15101;2784,2672;Inherit;False;TBN;-1;True;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.GetLocalVarNode;15103;-560,4672;Inherit;False;15101;TBN;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3091;-256,4688;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;3096;192,4928;Inherit;False;Constant;_Float10;Float 10;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3095;208,4800;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3097;384,4800;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;3089;-272,4592;Inherit;False;return float4(Q2Ctx.geoN,0)@;4;Create;1;True;In0;FLOAT;0;In;;Inherit;False;URP_Surface_geoN;True;False;0;;False;1;0;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SqrtOpNode;3098;512,4800;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3093;320,5120;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3092;304,5040;Inherit;False;Constant;_Float9;Float 9;67;0;Create;True;0;0;0;False;0;False;1E-08;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3090;-32,4592;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3099;640,4720;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.StepOpNode;3094;496,5040;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3100;928,4592;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CustomExpressionNode;3103;1168,4752;Float;False;Light l=GetMainLight()@return float4(l.direction,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP_MainLight_Direction;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3104;1408,4752;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;3111;1648,4688;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1002;1344,5360;Float;False;Property;_Q2_SceneEnvironment;Unity Environment Contribution;28;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;3105;1552,4560;Float;False;Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1))@l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow)@return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP_MainLight_Shadowed_Radiance;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SaturateNode;3112;1888,4688;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;1003;1312,5008;Float;False;Property;_Q2_SourceWorld;Blender World Background;29;0;Create;True;0;0;0;False;0;False;0.05,0.05,0.05,1;0.04999992,0.04999992,0.04999992,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SwizzleNode;3101;1648,5376;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;3109;1488,5248;Float;False;return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP_SphericalHarmonics;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3106;1888,4560;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CustomExpressionNode;3107;1872,4848;Float;False;return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP_Additional_Diffuse;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3113;2128,4688;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3102;1744,5056;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SaturateNode;3115;1840,5376;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3110;1728,5248;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3108;2112,4848;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3114;2368,4688;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;3116;2032,5056;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.ColorNode;155;2240,4432;Float;False;Property;_Q2_155;漫射 BSDF.004 / Color;9;0;Create;True;0;0;0;False;0;False;0.8,0.8,0.8,1;0.8,0.8,0.8,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SimpleAddOpNode;3117;2560,5024;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3118;2624,4592;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3119;2848,4688;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;1000;2704,5232;Float;False;Property;_Q2_LightingScale;Eevee Diffuse Light Calibration;27;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3120;2848,4896;Inherit;False;Constant;_Float11;Float 11;67;0;Create;True;0;0;0;False;0;False;0.3183099;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3122;3008,5232;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3121;3056,4688;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3123;3264,4912;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;3124;3280,5024;Inherit;False;Constant;_Float12;Float 12;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3125;3472,4944;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CommentaryNode;3553;-688,7360;Inherit;False;1273.47;680.7637;光照 RGB → HSV;6;3129;3128;3127;3126;15111;15118;光照 RGB → HSV;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15110;3632,4944;Inherit;False;MainColor;-1;True;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.GetLocalVarNode;15111;-640,7408;Inherit;False;15110;MainColor;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3126;-448,7408;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RGBToHSVNode;3127;-224,7408;Inherit;False;1;0;FLOAT3;0,0,0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3128;-416,7600;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3129;32,7568;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15118;320,7680;Inherit;False;MainHSV;-1;True;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CommentaryNode;15127;-3600,4640;Inherit;False;1060;469;Comment;5;15109;2100;167;15123;168;Diffuse_Tex;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3554;672,7488;Inherit;False;756;289.334;节点计算 159;2;15121;3130;ASE Native 159;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.GetLocalVarNode;15119;416,8080;Inherit;False;15118;MainHSV;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3130;800,7552;Inherit;False;FLOAT4;2;2;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.GetLocalVarNode;15109;-3456,4784;Inherit;False;15099;Surface;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.TexturePropertyNode;2100;-3536,4880;Inherit;True;Property;_Tex0;Diffuse;30;0;Create;True;0;0;0;True;0;False;a22faa9fd1ed4f2db4623b1d4b3201b2;a22faa9fd1ed4f2db4623b1d4b3201b2;False;white;Auto;Texture2D;-1;0;2;SAMPLER2D;0;SAMPLERSTATE;1
Node;AmplifyShaderEditor.RangedFloatNode;167;-3536,4688;Float;False;Property;_Q2_167;图像纹理.008 / UV Channel;16;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;3555;1776,8944;Inherit;False;3130.682;1273.32;明暗三段色阶;28;165;15135;3153;3152;3143;3151;3142;163;161;3150;3145;3141;3149;3148;3144;3140;3135;3147;3146;3139;3138;3134;3132;3137;3136;164;160;162;明暗三段色阶;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15121;1104,7648;Inherit;False;Node159;-1;True;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;168;-3088,4688;Float;False;return SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,HSUV(Q2Ctx,I0.x).xy)@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;SAMPLER2D;0,0,0,0;In;;Float;False;Diffuse_Texture_Linear;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;SAMPLER2D;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CommentaryNode;3557;-1440,8816;Inherit;False;2620;1420;暗部颜色 HSV;24;3057;3061;3042;3058;3059;15124;3056;3053;3049;177;3055;3054;3052;3048;3051;3050;3047;3046;176;3045;3044;175;3043;174;暗部颜色 HSV;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3556;-1488,10464;Inherit;False;3125.68;1478.246;亮部颜色 HSV;27;3041;3024;15125;3040;3037;3021;3039;3038;3036;3035;3032;3028;172;3034;3033;3031;3027;3030;3029;3026;3025;171;3023;170;3022;169;15133;亮部颜色 HSV;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;162;1824,9216;Float;False;Property;_Q2_162;颜色渐变.009 / Position 1;12;0;Create;True;0;0;0;False;0;False;0.3340908;0.3340908;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;160;1840,9120;Float;False;Property;_Q2_160;颜色渐变.009 / Position 0;10;0;Create;True;0;0;0;False;0;False;0.2181818;0.2181818;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;15122;2592,8800;Inherit;False;15121;Node159;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15123;-2768,4688;Inherit;False;Diffuse;-1;True;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.GetLocalVarNode;15125;-912,11008;Inherit;False;15123;Diffuse;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.GetLocalVarNode;15124;-896,9136;Inherit;False;15123;Diffuse;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;164;1824,9904;Float;False;Property;_Q2_164;颜色渐变.009 / Position 2;14;0;Create;True;0;0;0;False;0;False;0.3454544;0.3454544;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3136;2672,9200;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3137;2672,9424;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;3132;2384,9056;Inherit;False;Constant;_Vector2;Vector 2;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3131;2896,8800;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3021;-608,10528;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3042;-544,8864;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3134;2672,8992;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3138;2912,9200;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3139;2432,9200;Inherit;False;Constant;_Float13;Float 13;67;0;Create;True;0;0;0;False;0;False;1E-07;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3146;2672,9872;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3147;2672,10080;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3133;3152,8800;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;169;-1440,10512;Float;False;Property;_Q2_169;色相/饱和度/明度.006 / Hue;17;0;Create;True;0;0;0;False;0;False;0.5;0.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RGBToHSVNode;3022;-368,10512;Inherit;False;1;0;FLOAT3;0,0,0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.RangedFloatNode;174;-1392,8864;Float;False;Property;_Q2_174;色相/饱和度/明度.007 / Hue;21;0;Create;True;0;0;0;False;0;False;0.5;0.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RGBToHSVNode;3043;-304,8864;Inherit;False;1;0;FLOAT3;0,0,0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3135;3392,8992;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3140;3152,9200;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3144;2672,9648;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3148;2912,9424;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3149;2432,9424;Inherit;False;Constant;_Float14;Float 14;67;0;Create;True;0;0;0;False;0;False;1E-07;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;3541;-656,5744;Inherit;False;1365.059;485.3242;节点计算 104;6;3001;3000;15107;101;102;2103;ASE Native 104;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;170;-1440,10752;Float;False;Property;_Q2_170;色相/饱和度/明度.006 / Saturation;18;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3023;-128,10512;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3024;-592,10672;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;175;-1392,9104;Float;False;Property;_Q2_175;色相/饱和度/明度.007 / Saturation;22;0;Create;True;0;0;0;False;0;False;1.25;1.25;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3044;-64,8864;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3045;-544,9088;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3141;3632,8992;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3145;3392,9200;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3150;3152,9424;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;15107;-464,5888;Inherit;False;15099;Surface;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.TexturePropertyNode;2103;-592,5984;Inherit;True;Property;_Tex3;Opacity Mask;33;0;Create;True;0;0;0;True;0;False;111cc734ea0e4771bbddfae2fd9a04ef;111cc734ea0e4771bbddfae2fd9a04ef;False;white;Auto;Texture2D;-1;0;2;SAMPLER2D;0;SAMPLERSTATE;1
Node;AmplifyShaderEditor.RangedFloatNode;171;-1440,10976;Float;False;Property;_Q2_171;色相/饱和度/明度.006 / Value;19;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3025;112,10512;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3026;-848,10512;Inherit;False;Constant;_Float2;Float 2;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3029;-128,10736;Inherit;False;FLOAT;1;1;1;1;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3030;-608,10960;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;176;-1392,9328;Float;False;Property;_Q2_176;色相/饱和度/明度.007 / Value;23;0;Create;True;0;0;0;False;0;False;0.5;0.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3046;176,8864;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3047;-784,8864;Inherit;False;Constant;_Float3;Float 3;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3050;-64,9088;Inherit;False;FLOAT;1;1;1;1;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3051;-544,9312;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;161;1824,9440;Float;False;Property;_Q2_161;颜色渐变.009 / Color 0;11;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ColorNode;163;1824,9680;Float;False;Property;_Q2_163;颜色渐变.009 / Color 1;13;0;Create;True;0;0;0;False;0;False;0.4999998,0.4999998,0.4999998,1;0.4999998,0.4999998,0.4999998,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SaturateNode;3142;3872,8992;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3151;3632,9200;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;101;-560,5792;Float;False;Property;_Q2_101;图像纹理.006 / UV Channel;0;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;3542;-672,6288;Inherit;False;2795.637;788.1025;FTM 透明度色阶;17;3013;108;106;3006;3008;3009;3010;3007;3012;3011;3005;3004;3003;3002;107;105;15129;FTM 透明度色阶;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CustomExpressionNode;102;-240,5856;Float;False;return Q2Cubic(TEXTURE2D_ARGS(_Tex3,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex3_TexelSize)@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;SAMPLER2D;0,0,0,0;In;;Float;False;FTM_Cubic;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;SAMPLER2D;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3027;352,10512;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3031;112,10736;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3033;-128,10960;Inherit;False;FLOAT;2;2;2;2;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3034;-608,11168;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3048;416,8864;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3052;176,9088;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3054;-64,9312;Inherit;False;FLOAT;2;2;2;2;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3055;-544,9536;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3143;4112,8992;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.SaturateNode;3152;3872,9200;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;165;4064,9312;Float;False;Property;_Q2_165;颜色渐变.009 / Color 2;15;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SwizzleNode;3000;-32,5856;Inherit;False;FLOAT4;0;0;0;0;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;105;272,6448;Float;False;Property;_Q2_105;颜色渐变.006 / Position 0;1;0;Create;True;0;0;0;False;0;False;0.01;0.01;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;107;256,6656;Float;False;Property;_Q2_107;颜色渐变.006 / Position 1;3;0;Create;True;0;0;0;False;0;False;0.99;0.99;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;172;-1440,11200;Float;False;Property;_Q2_172;色相/饱和度/明度.006 / Factor;20;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;3028;592,10512;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3032;352,10736;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3035;112,10960;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;177;-1392,9552;Float;False;Property;_Q2_177;色相/饱和度/明度.007 / Factor;24;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;3049;656,8864;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3053;416,9088;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3056;176,9312;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3153;4368,9104;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.CommentaryNode;3562;656,8464;Inherit;False;530.4858;250.3203;节点计算 189;2;15116;3501;ASE Native 189;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3563;672,7968;Inherit;False;721.29;373.4199;节点计算 190;2;3503;15114;ASE Native 190;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.Vector3Node;3002;-16,6336;Inherit;False;Constant;_Vector0;Vector 0;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3006;656,6656;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3007;656,6752;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3001;208,5856;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.HSVToRGBNode;3036;832,10512;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3038;-608,11616;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3037;-608,11360;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.HSVToRGBNode;3057;832,8880;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3058;-544,9744;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3059;-544,9968;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15135;4576,9152;Inherit;False;three valeur;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;15120;448,8560;Inherit;False;15118;MainHSV;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CommentaryNode;3558;1744,10608;Inherit;False;1383.896;444.9551;亮部与暗部颜色混合;7;3155;3158;3157;3156;3154;15132;15134;亮部与暗部颜色混合;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.DotProductOpNode;3003;704,6336;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3004;672,6432;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3009;832,6784;Inherit;False;Constant;_Float0;Float 0;67;0;Create;True;0;0;0;False;0;False;1E-07;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3008;832,6656;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3039;1072,10512;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3040;-592,11808;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;15136;1680,10800;Inherit;False;15135;three valeur;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;3060;1136,8864;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3061;-528,10096;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3501;704,8560;Inherit;False;FLOAT4;0;0;0;0;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3503;720,8048;Inherit;False;FLOAT4;1;1;1;1;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CommentaryNode;3564;-1456,12160;Inherit;False;1645.334;604;光照色调 HSV;10;3507;3506;3505;3504;3502;191;3508;15112;15115;15117;光照色调 HSV;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3005;944,6336;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3010;1072,6752;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;3155;1840,10960;Inherit;False;Constant;_Vector3;Vector 3;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DynamicAppendNode;3041;1248,10512;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3154;1888,10800;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DynamicAppendNode;3062;1360,8864;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15116;912,8560;Inherit;False;Node189;-1;True;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15114;928,8048;Inherit;False;Node 190;-1;True;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3011;1264,6752;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3156;2112,10832;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15131;1536,8864;Inherit;False;Dark HSV;-1;True;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15133;1408,10624;Inherit;False;bright HSV;-1;True;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;191;-1424,12576;Float;False;Property;_Q2_191;Combine Color / Blue;25;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;15115;-1344,12448;Inherit;False;15114;Node 190;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.GetLocalVarNode;15117;-1376,12240;Inherit;False;15116;Node189;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.ColorNode;106;1392,6336;Float;False;Property;_Q2_106;颜色渐变.006 / Color 0;2;0;Create;True;0;0;0;False;0;False;0.35,0.35,0.35,1;0.3499998,0.3499998,0.3499998,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ColorNode;108;1408,6544;Float;False;Property;_Q2_108;颜色渐变.006 / Color 1;4;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SaturateNode;3012;1504,6752;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3157;2352,10832;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;15132;2320,10736;Inherit;False;15131;Dark HSV;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.GetLocalVarNode;15134;2336,10656;Inherit;False;15133;bright HSV;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3504;-1120,12400;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3505;-1120,12544;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3502;-1120,12240;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;3565;-1424,12912;Inherit;False;1604.92;825.5605;光照颜色叠加;14;3517;15139;3519;3518;3516;3513;3512;3514;3515;15113;3511;3510;3509;193;光照颜色叠加;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3561;2800,10848;Inherit;False;834.0353;305.5;高光与底色叠加;3;3500;3499;15138;高光与底色叠加;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.LerpOp;3013;1744,6352;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;3158;2688,10672;Inherit;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;3507;-848,12480;Inherit;False;Constant;_Float48;Float 48;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.HSVToRGBNode;3506;-864,12240;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.CommentaryNode;3543;208,12512;Inherit;False;1050.625;454.8252;透明表面颜色;4;3020;3019;3018;110;透明表面颜色;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3566;1296,12304;Inherit;False;3083.499;985.2285;半透明表面混合;22;15094;3535;3534;3528;3531;3520;3522;3523;15130;3014;3015;3533;3532;3017;3529;3016;3526;3524;3521;3527;3525;3530;半透明表面混合;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15129;1920,6368;Inherit;False;AlphaHSV;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SwizzleNode;3499;2992,10944;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3508;-592,12240;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;193;-1392,13392;Float;False;Property;_Q2_193;Mix.003 / Factor;26;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3500;3200,10912;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15112;-384,12240;Inherit;False;HSV;-1;True;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3509;-1152,13392;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;3510;-1392,13488;Inherit;False;Constant;_Vector15;Vector 15;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.GetLocalVarNode;15130;1952,12480;Inherit;False;15129;AlphaHSV;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.ColorNode;110;272,12560;Float;False;Property;_Q2_110;透明 BSDF.002 / Color;5;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RegisterLocalVarNode;15138;3408,10944;Inherit;False;DarkAndBlight;-1;True;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.DotProductOpNode;3511;-928,13408;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;15113;-992,13312;Inherit;False;15112;HSV;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3018;576,12576;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;3015;2144,12560;Inherit;False;Constant;_Vector1;Vector 1;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3014;2208,12480;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;3019;576,12704;Inherit;False;Constant;_Float1;Float 1;67;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3515;-752,13328;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;3514;-752,13168;Inherit;False;Constant;_Vector16;Vector 16;67;0;Create;True;0;0;0;False;0;False;1,1,1;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SaturateNode;3512;-720,13424;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;15139;-800,13024;Inherit;False;15138;DarkAndBlight;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.DotProductOpNode;3016;2544,12368;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3020;800,12576;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3513;-544,13024;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;3516;-528,13168;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3530;1600,13152;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;3521;1552,12464;Inherit;False;Constant;_Vector17;Vector 17;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SaturateNode;3017;2736,12464;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3520;1584,12368;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3518;-272,13168;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3517;-272,13024;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.OneMinusNode;3529;3008,12352;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3522;2016,12368;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;3531;2976,13120;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3519;-64,13040;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3525;1584,12800;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3524;1568,12640;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3532;3248,12352;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3523;2208,12368;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3527;1584,13024;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3526;1808,12688;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3533;3472,12352;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3528;3632,12720;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.OneMinusNode;3534;3648,12352;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3535;3856,12352;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CommentaryNode;3567;-2176,2944;Inherit;False;1130;484;最终透明度;6;15096;15088;3536;2020;2030;15095;最终透明度;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15094;4048,12352;Inherit;False;Alphasurface;-1;True;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.GetLocalVarNode;15095;-2064,3104;Inherit;False;15094;Alphasurface;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;2030;-2064,3216;Float;False;float4(GetNormalizedScreenSpaceUV(input.positionCS),0,0);4;Create;0;URP_Exact_Screen_UV;True;False;0;;False;0;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;2020;-1776,3184;Float;False;return Q2ToLitSurface(I0,I1.xy)@;4;Create;2;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;Preserve_Current_RGBA;True;False;0;;False;2;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3536;-1472,3056;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;9003;5312,3152;Inherit;False;518;234.667;原高光与底色 → Emission，透明度 → Alpha。额外 PBR 照明为零。;3;9002;9001;15097;最终输出 → Universal/Lit;0.35,0.7,0.4,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3568;5632,2976;Inherit;False;291.334;134;禁用额外 PBR 照明;1;3537;禁用额外 PBR 照明;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;13010;23024,23088;Inherit;False;854.5449;905.957;A、B 沿发丝方向分侧，可互换颜色。两侧强度与原双色总强度相乘；默认保持原色。全部原生 ASE 连线。;11;13003;13007;13009;13000;13006;13004;13008;13005;13001;13002;15092;高光边缘双色 · 两色 / 两侧强度;0.65,0.4,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;10638;23950,15150;Inherit;False;14100;4090;源材质附加高光；原生 ASE 连线，可直接修改。;5;10557;10556;10555;10552;15098;主高光 / 副高光 / 底色层 · 高斯抗锯齿;0.75,0.5,0.16,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;10639;23952,18976;Inherit;False;17850;6400;源材质附加高光；原生 ASE 连线，可直接修改。;81;10578;10608;10606;10632;10631;10630;10629;10628;10627;10626;10625;10624;10623;10622;10621;10620;10619;10618;10617;10616;10615;10614;10613;10612;10611;10609;10607;10605;10604;10603;10602;10601;10600;10599;10598;10597;10596;10595;10594;10593;10592;10591;10590;10589;10588;10586;10585;10584;10583;10582;10581;10580;10579;10577;10575;10574;10573;10572;10571;10569;10568;10567;10566;10565;10564;10563;10562;10561;10560;10559;10554;10545;10540;10358;10356;10352;10333;10330;10328;10325;10322;高光颜色叠加 / 调试 / 独立开关;0.75,0.5,0.16,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;10636;23950,7550;Inherit;False;5600;13330;源材质附加高光；原生 ASE 连线，可直接修改。;1;10610;发丝噪声 · 原始双层 Value Noise;0.75,0.5,0.16,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;14055;24000,26848;Inherit;False;3740;3180;灯光方向 + 头部参考方向形成半角，与发丝方向计算光带。观察上下角转为独立偏移，Clamp(-向下上限,+向上上限)后叠加高光带位置。左右观察不驱动光带横移。主、副、底色及冷暖双色共用此坐标。全部数学为原生 ASE 节点。;54;14053;14052;14050;14049;14048;14047;14046;14045;14044;14043;14042;14041;14040;14039;14038;14037;14036;14035;14034;14033;14032;14031;14030;14029;14028;14027;14026;14025;14024;14023;14022;14021;14020;14019;14018;14017;14016;14015;14014;14013;14012;14011;14010;14009;14008;14007;14006;14005;14004;14003;14002;14001;14000;15045;新增高光 · 主光半角 + 视角上下偏移限幅;0.25,0.65,0.8,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;10634;23950,-50;Inherit;False;7600;4090;源材质附加高光；原生 ASE 连线，可直接修改。;8;10002;10026;10006;10008;10010;10012;10014;10016;ExtraAnisotropicHairHighlight · 参数与球形法线;0.75,0.5,0.16,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;10635;23950,3750;Inherit;False;10100;5770;源材质附加高光；原生 ASE 连线，可直接修改。;1;10108;发丝方向 · UV5/6/7 预计算流向;0.75,0.5,0.16,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15088;-1296,3056;Inherit;False;Alpha;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10000;24000,0;Inherit;False;Property;_HairHighlightEnabled;Enable Extra Anisotropic Highlight;57;1;[ToggleUI];Create;True;0;0;0;True;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10001;24000,210;Inherit;False;Property;_HairHighlightStrength;Highlight Strength (0 = Off);56;0;Create;True;0;0;0;True;0;False;1.83;0;0;10;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10003;24250,0;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10004;24000,630;Inherit;False;Property;_HairHighlightWidth;Highlight Width;54;0;Create;True;0;0;0;True;0;False;0.1892955;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10005;24000,840;Inherit;False;Property;_HairHighlightDarkInfluence;Dark Region Influence (0 Ignore - 1 Full);53;0;Create;True;0;0;0;True;0;False;0.764;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10007;24250,210;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10009;24250,420;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10011;24250,630;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10013;24250,840;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10015;24250,1050;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CrossProductOpNode;10017;24500,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;10018;24750,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10019;24000,2310;Inherit;False;Constant;_Float55;Float 55;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10020;25000,0;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;10021;25250,0;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10022;25500,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10023;24250,1260;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10024;24000,2520;Inherit;False;Constant;_Float56;Float 56;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10025;24500,210;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10027;24250,1470;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector4Node;10028;24000,2940;Inherit;False;Property;_HairCenterOffset;Sphere Center In Head Space;52;0;Create;True;0;0;0;True;0;False;0.13,0.2,-1.3,0;0,0,0,0;0;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SwizzleNode;10029;24250,1680;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10030;24250,1890;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10031;24500,420;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10032;24250,2100;Inherit;False;FLOAT;1;1;1;1;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10033;25750,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10034;26000,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10035;24250,2310;Inherit;False;FLOAT;2;2;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10036;24500,630;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10037;26250,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10038;26500,0;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10039;26750,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;10040;27000,0;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10042;27250,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;10043;27500,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10044;24000,3150;Inherit;False;Constant;_Float57;Float 57;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10045;27750,0;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;10046;28000,0;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10047;28250,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10048;24000,3360;Inherit;False;Property;_HairRadialNormalBlend;Mesh Normal Blend;51;0;Create;True;0;0;0;True;0;False;0.573;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10049;28500,0;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10050;24500,840;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10051;24000,3570;Inherit;False;Property;_HairDetailNormalStrength;Existing Strand Normal Detail;50;0;Create;True;0;0;0;True;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10052;24750,210;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10053;28750,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;10054;29000,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10055;24000,3780;Inherit;False;Constant;_Float60;Float 60;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10056;29250,0;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;10057;29500,0;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10058;29750,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;10059;30000,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10060;30250,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10061;30500,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;10062;30750,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10063;24000,3990;Inherit;False;Constant;_Float61;Float 61;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10064;31000,0;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;10065;31250,0;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10066;31500,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10067;24000,3800;Inherit;False;Property;_HairStrandUV;Strand UV Channel;46;0;Create;True;0;0;0;True;0;False;3;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;10068;24000,4010;Inherit;False;5;-1;4;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;10069;24000,4220;Inherit;False;6;-1;4;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;10070;24000,4430;Inherit;False;7;-1;4;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RoundOpNode;10071;24250,3800;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10072;24000,4640;Inherit;False;Constant;_Float63;Float 63;67;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10073;24000,4850;Inherit;False;Constant;_Float64;Float 64;67;0;Create;True;0;0;0;False;0;False;4;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ClampOpNode;10074;24500,3800;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10075;24250,4010;Inherit;False;FLOAT2;0;1;1;1;1;0;FLOAT4;0,0,0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SwizzleNode;10076;24250,4220;Inherit;False;FLOAT2;2;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;10077;24000,5060;Inherit;False;Constant;_Float65;Float 65;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10078;24750,3800;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10079;25000,3800;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SwizzleNode;10080;24250,4430;Inherit;False;FLOAT2;0;1;1;1;1;0;FLOAT4;0,0,0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;10081;24000,5270;Inherit;False;Constant;_Float66;Float 66;67;0;Create;True;0;0;0;False;0;False;1.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10082;24750,4010;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10083;25250,3800;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SwizzleNode;10084;24250,4640;Inherit;False;FLOAT2;2;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;10085;24000,5480;Inherit;False;Constant;_Float67;Float 67;67;0;Create;True;0;0;0;False;0;False;2.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10086;24750,4220;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10087;25500,3800;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SwizzleNode;10088;24250,4850;Inherit;False;FLOAT2;0;1;1;1;1;0;FLOAT4;0,0,0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;10089;24000,5690;Inherit;False;Constant;_Float68;Float 68;67;0;Create;True;0;0;0;False;0;False;3.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10090;24750,4430;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10091;25750,3800;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.Vector3Node;10092;24000,5900;Inherit;False;Constant;_Vector19;Vector 19;67;0;Create;True;0;0;0;False;0;False;-1,0,0;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;10093;26000,3800;Inherit;False;FLOAT;1;1;1;1;1;0;FLOAT2;0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10094;26250,3800;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10095;24000,6110;Inherit;False;Constant;_Vector20;Vector 20;67;0;Create;True;0;0;0;False;0;False;0,1,0;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;10096;26000,4010;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT2;0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10097;26250,4010;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10098;26500,3800;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10099;26750,3800;Inherit;False;FLOAT2;0;1;1;1;1;0;FLOAT3;0,0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;10100;24000,6320;Inherit;False;Constant;_Float69;Float 69;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10101;24000,6530;Inherit;False;Property;_HairUVFlowAxis;Strand Direction Axis;49;0;Create;True;0;0;0;True;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10102;24250,5060;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10103;27000,3800;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SwizzleNode;10105;24250,5270;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10106;27250,3800;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT2;0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10107;27500,3800;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10109;24250,5480;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10110;27250,4010;Inherit;False;FLOAT;1;1;1;1;1;0;FLOAT2;0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10111;27500,4010;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10112;27750,3800;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;10113;30000,3800;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10114;30250,3800;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10115;30500,3800;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10116;24000,7160;Inherit;False;Constant;_Float71;Float 71;67;0;Create;True;0;0;0;False;0;False;-1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10117;24000,7370;Inherit;False;Constant;_Float72;Float 72;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10118;24000,7580;Inherit;False;Constant;_Float73;Float 73;67;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;10119;31750,3800;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10120;32000,3800;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10121;32250,3800;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10122;24250,5690;Inherit;False;FLOAT;2;2;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Exp2OpNode;10123;24750,4640;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10124;25000,4010;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FloorOpNode;10125;25250,4010;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10126;24000,7790;Inherit;False;Constant;_Float74;Float 74;67;0;Create;True;0;0;0;False;0;False;2;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleRemainderNode;10127;25500,4010;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10128;24000,8000;Inherit;False;Constant;_Float75;Float 75;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10129;24250,5900;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10130;24500,4010;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10131;24000,8210;Inherit;False;Constant;_Float76;Float 76;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10132;25750,4010;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10133;26000,4220;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10134;24000,8420;Inherit;False;Constant;_Float77;Float 77;67;0;Create;True;0;0;0;False;0;False;1E-08;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;10135;27250,4220;Inherit;False;2;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10136;27500,4220;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10137;24000,8630;Inherit;False;Constant;_Float78;Float 78;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;10138;30750,3800;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10139;31000,3800;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10140;31250,3800;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10141;31500,3800;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10142;24000,8840;Inherit;False;Property;_HairUVFlowStrength;UV Direction Influence;48;0;Create;True;0;0;0;True;0;False;1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10143;24250,6110;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10144;31750,4010;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;10145;30750,4010;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10146;24000,9050;Inherit;False;Constant;_Float80;Float 80;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10147;31000,4010;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;10148;31250,4010;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10149;31500,4010;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10150;32500,3800;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;10151;32750,3800;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;10152;33000,3800;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10153;24000,9260;Inherit;False;Constant;_Float81;Float 81;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10154;33250,3800;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;10155;33500,3800;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10156;33750,3800;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10157;24000,9470;Inherit;False;Constant;_Float82;Float 82;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10158;32000,4010;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10159;34000,3800;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10162;24250,7600;Inherit;False;FLOAT2;0;1;1;1;1;0;FLOAT4;0,0,0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.Vector4Node;10163;24000,8020;Inherit;False;Property;_HairStrandTiling;Noise Tiling XY;58;0;Create;True;0;0;0;True;0;False;100,2,0,0;0,0,0,0;0;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SwizzleNode;10164;24250,7810;Inherit;False;FLOAT2;0;1;1;1;1;0;FLOAT4;0,0,0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10165;24500,7600;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.Vector3Node;10166;24000,8230;Inherit;False;Constant;_Vector22;Vector 22;67;0;Create;True;0;0;0;False;0;False;1,0,0;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;10167;24750,7600;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT2;0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10168;25000,7600;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10169;24000,8440;Inherit;False;Constant;_Vector23;Vector 23;67;0;Create;True;0;0;0;False;0;False;0,1,0;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;10170;24750,7810;Inherit;False;FLOAT;1;1;1;1;1;0;FLOAT2;0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10171;25000,7810;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10172;25250,7600;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.FloorOpNode;10173;25500,7600;Inherit;False;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.FractNode;10174;25500,7810;Inherit;False;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10175;25750,7600;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10176;24000,8650;Inherit;False;Constant;_Float84;Float 84;67;0;Create;True;0;0;0;False;0;False;3;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10177;24000,8860;Inherit;False;Constant;_Float85;Float 85;67;0;Create;True;0;0;0;False;0;False;2;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10178;25750,7810;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10179;26000,7600;Inherit;False;2;0;FLOAT;0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10180;26250,7600;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10181;24000,9070;Inherit;False;Constant;_Vector24;Vector 24;67;0;Create;True;0;0;0;False;0;False;0,0,0;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;10182;25750,8020;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10183;24000,9280;Inherit;False;Constant;_Vector25;Vector 25;67;0;Create;True;0;0;0;False;0;False;127.1,311.7,74.7;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10184;26000,7810;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;10185;26250,7810;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10186;24000,9490;Inherit;False;Constant;_Float86;Float 86;67;0;Create;True;0;0;0;False;0;False;43758.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10187;26500,7600;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;10188;26750,7600;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;10189;24000,9700;Inherit;False;Constant;_Vector26;Vector 26;67;0;Create;True;0;0;0;False;0;False;1,0,0;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;10190;25750,8230;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10191;24000,9910;Inherit;False;Constant;_Vector27;Vector 27;67;0;Create;True;0;0;0;False;0;False;127.1,311.7,74.7;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10192;26000,8020;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;10193;26250,8020;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10194;24000,10120;Inherit;False;Constant;_Float87;Float 87;67;0;Create;True;0;0;0;False;0;False;43758.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10195;26500,7810;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;10196;26750,7810;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;10197;24000,10330;Inherit;False;Constant;_Vector28;Vector 28;67;0;Create;True;0;0;0;False;0;False;0,1,0;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;10198;25750,8440;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10199;24000,10540;Inherit;False;Constant;_Vector29;Vector 29;67;0;Create;True;0;0;0;False;0;False;127.1,311.7,74.7;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10200;26000,8230;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;10201;26250,8230;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10202;24000,10750;Inherit;False;Constant;_Float88;Float 88;67;0;Create;True;0;0;0;False;0;False;43758.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10203;26500,8020;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;10204;26750,8020;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;10205;24000,10960;Inherit;False;Constant;_Vector30;Vector 30;67;0;Create;True;0;0;0;False;0;False;1,1,0;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;10206;25750,8650;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10207;24000,11170;Inherit;False;Constant;_Vector31;Vector 31;67;0;Create;True;0;0;0;False;0;False;127.1,311.7,74.7;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10208;26000,8440;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;10209;26250,8440;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10210;24000,11380;Inherit;False;Constant;_Float89;Float 89;67;0;Create;True;0;0;0;False;0;False;43758.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10211;26500,8230;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;10212;26750,8230;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;10213;24000,11590;Inherit;False;Constant;_Vector32;Vector 32;67;0;Create;True;0;0;0;False;0;False;0,0,1;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;10214;25750,8860;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10215;24000,11800;Inherit;False;Constant;_Vector33;Vector 33;67;0;Create;True;0;0;0;False;0;False;127.1,311.7,74.7;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10216;26000,8650;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;10217;26250,8650;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10218;24000,12010;Inherit;False;Constant;_Float90;Float 90;67;0;Create;True;0;0;0;False;0;False;43758.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10219;26500,8440;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;10220;26750,8440;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;10221;24000,12220;Inherit;False;Constant;_Vector34;Vector 34;67;0;Create;True;0;0;0;False;0;False;1,0,1;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;10222;25750,9070;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10223;24000,12430;Inherit;False;Constant;_Vector35;Vector 35;67;0;Create;True;0;0;0;False;0;False;127.1,311.7,74.7;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10224;26000,8860;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;10225;26250,8860;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10226;24000,12640;Inherit;False;Constant;_Float91;Float 91;67;0;Create;True;0;0;0;False;0;False;43758.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10227;26500,8650;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;10228;26750,8650;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;10229;24000,12850;Inherit;False;Constant;_Vector36;Vector 36;67;0;Create;True;0;0;0;False;0;False;0,1,1;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;10230;25750,9280;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10231;24000,13060;Inherit;False;Constant;_Vector37;Vector 37;67;0;Create;True;0;0;0;False;0;False;127.1,311.7,74.7;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10232;26000,9070;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;10233;26250,9070;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10234;24000,13270;Inherit;False;Constant;_Float92;Float 92;67;0;Create;True;0;0;0;False;0;False;43758.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10235;26500,8860;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;10236;26750,8860;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;10237;24000,13480;Inherit;False;Constant;_Vector38;Vector 38;67;0;Create;True;0;0;0;False;0;False;1,1,1;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;10238;25750,9490;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10239;24000,13690;Inherit;False;Constant;_Vector39;Vector 39;67;0;Create;True;0;0;0;False;0;False;127.1,311.7,74.7;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10240;26000,9280;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;10241;26250,9280;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10242;24000,13900;Inherit;False;Constant;_Float93;Float 93;67;0;Create;True;0;0;0;False;0;False;43758.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10243;26500,9070;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;10244;26750,9070;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10245;26500,9280;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10246;27000,7600;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10247;26500,9490;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10248;27000,7810;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10249;26500,9700;Inherit;False;FLOAT;1;1;1;1;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10250;27250,7600;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10251;26500,9910;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10252;27000,8020;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10253;26500,10120;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10254;27000,8230;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10255;26500,10330;Inherit;False;FLOAT;1;1;1;1;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10256;27250,7810;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10257;26500,10540;Inherit;False;FLOAT;2;2;2;2;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10258;27500,7600;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10259;24000,14110;Inherit;False;Constant;_Float94;Float 94;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10260;24000,14320;Inherit;False;Constant;_Float95;Float 95;67;0;Create;True;0;0;0;False;0;False;2.03;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10261;25500,8020;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10262;24000,14530;Inherit;False;Constant;_Float96;Float 96;67;0;Create;True;0;0;0;False;0;False;17.1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10263;25750,9700;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.FloorOpNode;10264;26000,9490;Inherit;False;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.FractNode;10265;26000,9700;Inherit;False;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10266;26250,9490;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10267;24000,14740;Inherit;False;Constant;_Float97;Float 97;67;0;Create;True;0;0;0;False;0;False;3;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10268;24000,14950;Inherit;False;Constant;_Float98;Float 98;67;0;Create;True;0;0;0;False;0;False;2;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10269;26250,9700;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10270;26500,10750;Inherit;False;2;0;FLOAT;0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10271;26750,9280;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10272;24000,15160;Inherit;False;Constant;_Vector40;Vector 40;67;0;Create;True;0;0;0;False;0;False;0,0,0;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;10273;26250,9910;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10274;24000,15370;Inherit;False;Constant;_Vector41;Vector 41;67;0;Create;True;0;0;0;False;0;False;127.1,311.7,74.7;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10275;26500,10960;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;10276;26750,9490;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10277;24000,15580;Inherit;False;Constant;_Float99;Float 99;67;0;Create;True;0;0;0;False;0;False;43758.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10278;27000,8440;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;10279;27250,8020;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;10280;24000,15790;Inherit;False;Constant;_Vector42;Vector 42;67;0;Create;True;0;0;0;False;0;False;1,0,0;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;10281;26250,10120;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10282;24000,16000;Inherit;False;Constant;_Vector43;Vector 43;67;0;Create;True;0;0;0;False;0;False;127.1,311.7,74.7;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10283;26500,11170;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;10284;26750,9700;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10285;24000,16210;Inherit;False;Constant;_Float100;Float 100;67;0;Create;True;0;0;0;False;0;False;43758.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10286;27000,8650;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;10287;27250,8230;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;10288;24000,16420;Inherit;False;Constant;_Vector44;Vector 44;67;0;Create;True;0;0;0;False;0;False;0,1,0;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;10289;26250,10330;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10290;24000,16630;Inherit;False;Constant;_Vector45;Vector 45;67;0;Create;True;0;0;0;False;0;False;127.1,311.7,74.7;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10291;26500,11380;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;10292;26750,9910;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10293;24000,16840;Inherit;False;Constant;_Float101;Float 101;67;0;Create;True;0;0;0;False;0;False;43758.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10294;27000,8860;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;10295;27250,8440;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;10296;24000,17050;Inherit;False;Constant;_Vector46;Vector 46;67;0;Create;True;0;0;0;False;0;False;1,1,0;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;10297;26250,10540;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10298;24000,17260;Inherit;False;Constant;_Vector47;Vector 47;67;0;Create;True;0;0;0;False;0;False;127.1,311.7,74.7;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10299;26500,11590;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;10300;26750,10120;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10301;24000,17470;Inherit;False;Constant;_Float102;Float 102;67;0;Create;True;0;0;0;False;0;False;43758.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10302;27000,9070;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;10303;27250,8650;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;10304;24000,17680;Inherit;False;Constant;_Vector48;Vector 48;67;0;Create;True;0;0;0;False;0;False;0,0,1;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;10305;26250,10750;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10306;24000,17890;Inherit;False;Constant;_Vector49;Vector 49;67;0;Create;True;0;0;0;False;0;False;127.1,311.7,74.7;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10307;26500,11800;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;10308;26750,10330;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10309;24000,18100;Inherit;False;Constant;_Float103;Float 103;67;0;Create;True;0;0;0;False;0;False;43758.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10310;27000,9280;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;10311;27250,8860;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;10312;24000,18310;Inherit;False;Constant;_Vector50;Vector 50;67;0;Create;True;0;0;0;False;0;False;1,0,1;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;10313;26250,10960;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10314;24000,18520;Inherit;False;Constant;_Vector51;Vector 51;67;0;Create;True;0;0;0;False;0;False;127.1,311.7,74.7;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10315;26500,12010;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;10316;26750,10540;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10317;24000,18730;Inherit;False;Constant;_Float104;Float 104;67;0;Create;True;0;0;0;False;0;False;43758.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10318;27000,9490;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;10319;27250,9070;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;10320;24000,18940;Inherit;False;Constant;_Vector52;Vector 52;67;0;Create;True;0;0;0;False;0;False;0,1,1;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;10321;26250,11170;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10322;24000,19150;Inherit;False;Constant;_Vector53;Vector 53;67;0;Create;True;0;0;0;False;0;False;127.1,311.7,74.7;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10323;26500,12220;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;10324;26750,10750;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10325;24000,19360;Inherit;False;Constant;_Float105;Float 105;67;0;Create;True;0;0;0;False;0;False;43758.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10326;27000,9700;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;10327;27250,9280;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;10328;24000,19570;Inherit;False;Constant;_Vector54;Vector 54;67;0;Create;True;0;0;0;False;0;False;1,1,1;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;10329;26250,11380;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10330;24000,19780;Inherit;False;Constant;_Vector55;Vector 55;67;0;Create;True;0;0;0;False;0;False;127.1,311.7,74.7;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10331;26500,12430;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;10332;26750,10960;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10333;24000,19990;Inherit;False;Constant;_Float106;Float 106;67;0;Create;True;0;0;0;False;0;False;43758.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10334;27000,9910;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;10335;27250,9490;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10336;27000,10120;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10337;27500,7810;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10338;27000,10330;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10339;27500,8020;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10340;27000,10540;Inherit;False;FLOAT;1;1;1;1;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10341;27750,7600;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10342;27000,10750;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10343;27500,8230;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10344;27000,10960;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10345;27500,8440;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10346;27000,11170;Inherit;False;FLOAT;1;1;1;1;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10347;27750,7810;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10348;27000,11380;Inherit;False;FLOAT;2;2;2;2;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10349;28000,7600;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10350;28250,7600;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10351;28500,7600;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10352;24000,20200;Inherit;False;Constant;_Float107;Float 107;67;0;Create;True;0;0;0;False;0;False;1.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10353;28750,7600;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10355;29000,7600;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10356;24000,20620;Inherit;False;Constant;_Float109;Float 109;67;0;Create;True;0;0;0;False;0;False;2;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10357;29250,7600;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10358;24000,20830;Inherit;False;Property;_HairStrandNoise;Strand Noise Strength (0 = Off);45;0;Create;True;0;0;0;True;0;False;0.072;0;0;0.3;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10359;29500,7600;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;10360;25750,11400;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10361;26000,11400;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10362;26250,11400;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10363;24250,11400;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;10364;24750,11400;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10365;25000,11400;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;10366;25750,11610;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10367;26000,11610;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10368;26250,11610;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;10369;24500,11400;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10370;24000,11400;Inherit;False;Constant;_Float111;Float 111;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10371;24750,11610;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;10372;25000,11610;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10373;25250,11400;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;10374;26500,11400;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10375;24000,11610;Inherit;False;Constant;_Float112;Float 112;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10376;26750,11400;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;10377;27000,11400;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10378;27250,11400;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10379;24000,11820;Inherit;False;Constant;_Float113;Float 113;67;0;Create;True;0;0;0;False;0;False;1E-08;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;10380;26500,11610;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10381;26750,11610;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10382;27500,11400;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;10383;26500,11820;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10384;24000,12030;Inherit;False;Constant;_Float114;Float 114;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10385;26750,11820;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;10386;27000,11610;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10387;27250,11610;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10388;24000,12240;Inherit;False;Constant;_Float115;Float 115;67;0;Create;True;0;0;0;False;0;False;1E-08;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;10389;26500,12030;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10390;26750,12030;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10391;27750,11400;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10392;24000,12450;Inherit;False;Constant;_Float116;Float 116;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10393;24000,12660;Inherit;False;Constant;_Float117;Float 117;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;10394;28000,11400;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10395;28250,11400;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10396;28500,11400;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10397;28750,11400;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10398;24000,12870;Inherit;False;Constant;_Float118;Float 118;67;0;Create;True;0;0;0;False;0;False;1E-06;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10399;29000,11400;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10400;24000,13080;Inherit;False;Constant;_Float119;Float 119;67;0;Create;True;0;0;0;False;0;False;5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10401;24000,13290;Inherit;False;Property;_HairBandViewFalloff;Anisotropic Concentration (0 Broad - 1 Focused);42;0;Create;True;0;0;0;True;0;False;1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10402;24250,11610;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10403;24500,11610;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Exp2OpNode;10404;24750,11820;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10405;24000,13500;Inherit;False;Constant;_Float121;Float 121;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10406;25000,11820;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.PowerNode;10407;29250,11400;Inherit;False;False;2;0;FLOAT;0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10410;24250,11820;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10412;24250,12030;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10413;24500,11820;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10414;24000,14340;Inherit;False;Constant;_Float122;Float 122;67;0;Create;True;0;0;0;False;0;False;-0.05;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10415;24000,14550;Inherit;False;Constant;_Float123;Float 123;67;0;Create;True;0;0;0;False;0;False;0.2;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10417;24250,12240;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10418;24000,14970;Inherit;False;Property;_HairDiffuseNormalInfluence;Diffuse Normal Detail;35;0;Create;True;0;0;0;True;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10419;24500,12030;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;10420;24750,12030;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10421;24000,15180;Inherit;False;Constant;_Float125;Float 125;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10422;25000,12030;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;10423;25250,11610;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10424;25500,11400;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10425;24250,12450;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;10426;25750,11820;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SmoothstepOpNode;10427;26000,11820;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10428;24000,15390;Inherit;False;Constant;_Float126;Float 126;67;0;Create;True;0;0;0;False;0;False;0.015;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10429;24000,15600;Inherit;False;Constant;_Float127;Float 127;67;0;Create;True;0;0;0;False;0;False;0.18;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;10431;24000,15810;Inherit;False;Constant;_Vector56;Vector 56;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10432;24500,12240;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SmoothstepOpNode;10433;24750,12240;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;10435;24000,16020;Inherit;False;Constant;_Vector57;Vector 57;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10436;24500,12450;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10437;24750,12450;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;10438;25000,12240;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10439;25250,11820;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10440;25000,12450;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMinOpNode;10441;25500,11610;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMinOpNode;10442;26250,11820;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMinOpNode;10443;26500,12240;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10444;24500,12660;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10445;24500,12870;Inherit;False;FLOAT;1;1;1;1;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10446;24500,13080;Inherit;False;FLOAT;2;2;2;2;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10447;24750,12660;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10448;25000,12660;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10449;24000,16230;Inherit;False;Constant;_Float128;Float 128;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10450;24250,13080;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10451;26750,12240;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10452;29500,11400;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10453;24250,13290;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10454;29750,11400;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10455;24000,16440;Inherit;False;Constant;_Float129;Float 129;67;0;Create;True;0;0;0;False;0;False;0.0001;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10456;25250,12030;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10457;30000,11400;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;10458;24500,15200;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10459;24000,15200;Inherit;False;Constant;_Float130;Float 130;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10460;24750,15200;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;10461;25000,15200;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10462;25250,15200;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10464;24000,15410;Inherit;False;Property;_HairHighlightShift;Highlight Band Position;36;0;Create;True;0;0;0;True;0;False;0.375;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10465;34500,15200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10466;34750,15200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10467;24000,15620;Inherit;False;Constant;_Float132;Float 132;67;0;Create;True;0;0;0;False;0;False;0.001;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10468;24000,15830;Inherit;False;Constant;_Float133;Float 133;67;0;Create;True;0;0;0;False;0;False;0.6;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10469;24250,15200;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10470;24250,15410;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10471;24500,15410;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10472;24750,15410;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DdxOpNode;10473;35000,15200;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DdyOpNode;10474;35000,15410;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10475;25000,15410;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10476;35250,15200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10477;35250,15410;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10478;35500,15200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10479;24000,16040;Inherit;False;Constant;_Float134;Float 134;67;0;Create;True;0;0;0;False;0;False;12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10480;35750,15200;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10481;36000,15200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;10482;36250,15200;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10483;36500,15200;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10484;24000,16250;Inherit;False;Constant;_Float135;Float 135;67;0;Create;True;0;0;0;False;0;False;-0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10485;35000,15620;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10486;35250,15620;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10487;36250,15410;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ExpOpNode;10488;36500,15410;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10489;36750,15200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10490;24000,16460;Inherit;False;Property;_HairSecondaryOffset;Secondary Band Offset;37;0;Create;True;0;0;0;True;0;False;-0.017;0;-0.5;0.5;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10491;35000,15830;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10492;24000,16670;Inherit;False;Property;_HairSecondaryWidth;Secondary Width;38;0;Create;True;0;0;0;True;0;False;0.2707317;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10493;24000,16880;Inherit;False;Constant;_Float138;Float 138;67;0;Create;True;0;0;0;False;0;False;0.001;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10494;24000,17090;Inherit;False;Constant;_Float139;Float 139;67;0;Create;True;0;0;0;False;0;False;0.6;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10495;24250,15620;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10496;24250,15830;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10497;24500,15620;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10498;24750,15620;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DdxOpNode;10499;35250,15830;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DdyOpNode;10500;35250,16040;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10501;25000,15620;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10502;35500,15410;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10503;35500,15620;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10504;35750,15410;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10505;24000,17300;Inherit;False;Constant;_Float140;Float 140;67;0;Create;True;0;0;0;False;0;False;12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10506;36000,15410;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10507;36250,15620;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;10508;36500,15620;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10509;36750,15410;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10510;24000,17510;Inherit;False;Constant;_Float141;Float 141;67;0;Create;True;0;0;0;False;0;False;-0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10511;35250,16250;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10512;35500,15830;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10513;36500,15830;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ExpOpNode;10514;36750,15620;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10515;37000,15200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10516;24000,17720;Inherit;False;Property;_HairSecondaryStrength;Secondary Strength;44;0;Create;True;0;0;0;True;0;False;0;0;0;10;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10517;37250,15200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10518;37500,15200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10519;37750,15200;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10520;38000,15200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10521;34500,15410;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10522;24000,17930;Inherit;False;Property;_HairUndercoatOffset;Undercoat Band Offset;40;0;Create;True;0;0;0;True;0;False;-0.026;0;-0.5;0.5;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10523;34750,15410;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10524;24000,18140;Inherit;False;Constant;_Float144;Float 144;67;0;Create;True;0;0;0;False;0;False;0.35;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10525;29750,15200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10526;35000,16040;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10527;24000,18350;Inherit;False;Property;_HairUndercoatWidth;Undercoat Width;41;0;Create;True;0;0;0;True;0;False;0.3374085;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10528;24000,18560;Inherit;False;Constant;_Float146;Float 146;67;0;Create;True;0;0;0;False;0;False;0.001;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10529;24000,18770;Inherit;False;Constant;_Float147;Float 147;67;0;Create;True;0;0;0;False;0;False;0.6;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10530;24250,16040;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10531;24250,16250;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10532;24500,15830;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10533;24750,15830;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DdxOpNode;10534;35250,16460;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DdyOpNode;10535;35250,16670;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10536;25000,15830;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10537;35500,16040;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10538;35500,16250;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10539;35750,15620;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10540;24000,18980;Inherit;False;Constant;_Float148;Float 148;67;0;Create;True;0;0;0;False;0;False;12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10541;36000,15620;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10542;36250,15830;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;10543;36500,16040;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10544;36750,15830;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10545;24000,19190;Inherit;False;Constant;_Float149;Float 149;67;0;Create;True;0;0;0;False;0;False;-0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10546;35250,16880;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10547;35500,16460;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10548;36500,16250;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ExpOpNode;10549;36750,16040;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10550;37000,15410;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10551;37250,15410;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10554;24250,19210;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10559;24000,19420;Inherit;False;Constant;_Float151;Float 151;67;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10560;24500,19000;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10561;24000,19630;Inherit;False;Constant;_Float152;Float 152;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10562;24000,19840;Inherit;False;Constant;_Float153;Float 153;67;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10563;24500,19210;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10564;24000,20050;Inherit;False;Constant;_Vector58;Vector 58;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10565;24750,19000;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10566;24000,20260;Inherit;False;Constant;_Float154;Float 154;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10567;25000,19000;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10568;25250,19000;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10569;25500,19000;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10571;24000,20680;Inherit;False;Constant;_Vector60;Vector 60;67;0;Create;True;0;0;0;False;0;False;0.79,1,0.94;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.RangedFloatNode;10572;24000,20890;Inherit;False;Constant;_Float155;Float 155;67;0;Create;True;0;0;0;False;0;False;-0.12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10573;24000,21100;Inherit;False;Constant;_Float156;Float 156;67;0;Create;True;0;0;0;False;0;False;0.12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SmoothstepOpNode;10574;35000,19000;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10575;35250,19000;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10577;24000,21520;Inherit;False;Property;_HairChromaticTint;Green Pink Fringe;34;0;Create;True;0;0;0;True;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10579;35750,19000;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10580;38250,19000;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10581;24000,21730;Inherit;False;Constant;_Float158;Float 158;67;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10582;38500,19000;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10583;38250,19210;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10584;38500,19210;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SaturateNode;10585;38750,19000;Inherit;False;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10588;24000,21940;Inherit;False;Property;_HairHighlightDebug;Hair Debug View;59;0;Create;True;0;0;0;True;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10590;24000,22150;Inherit;False;Constant;_Float160;Float 160;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10591;24250,19420;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10593;24000,22360;Inherit;False;Constant;_Float161;Float 161;67;0;Create;True;0;0;0;False;0;False;1.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10594;24250,19630;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10595;39750,19000;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10596;24000,22570;Inherit;False;Constant;_Float162;Float 162;67;0;Create;True;0;0;0;False;0;False;2.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10597;24250,19840;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10598;40000,19000;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10599;24000,22780;Inherit;False;Constant;_Float163;Float 163;67;0;Create;True;0;0;0;False;0;False;3.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10600;24250,20050;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10601;40250,19000;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10602;30250,19000;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10603;24000,22990;Inherit;False;Constant;_Float164;Float 164;67;0;Create;True;0;0;0;False;0;False;4.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10604;24250,20260;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10605;40500,19000;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10607;34250,19000;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10609;34500,19000;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.StepOpNode;10611;24250,20470;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10612;40750,19000;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10613;24000,23830;Inherit;False;Constant;_Float168;Float 168;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10614;29750,19000;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10615;24000,24040;Inherit;False;Constant;_Float169;Float 169;67;0;Create;True;0;0;0;False;0;False;7.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10616;24250,20680;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10617;41000,19000;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10618;24000,24250;Inherit;False;Constant;_Float170;Float 170;67;0;Create;True;0;0;0;False;0;False;8.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10619;24250,20890;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10620;41250,19000;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10621;24000,24460;Inherit;False;Constant;_Float171;Float 171;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10622;24000,24670;Inherit;False;Constant;_Float172;Float 172;67;0;Create;True;0;0;0;False;0;False;9.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10623;24250,21100;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10624;41500,19000;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10625;24000,24880;Inherit;False;Constant;_Float173;Float 173;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10626;24250,21310;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10627;24000,25090;Inherit;False;Constant;_Float174;Float 174;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10628;24250,21520;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10629;24000,25300;Inherit;False;Constant;_Float175;Float 175;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10630;24250,21730;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10631;24500,19420;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10632;24750,19210;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;13002;23056,23344;Inherit;False;Property;_HairFringeStrengthA;Fringe Side A Strength;61;0;Create;True;0;0;0;True;0;False;1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;13005;23456,23632;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;15000;24280,30500;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15001;24000,30500;Inherit;False;Constant;_Float110;Float 110;100;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;15002;24560,30500;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;15003;24840,30500;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;15004;25120,30500;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;15005;24000,30720;Inherit;False;Property;_HairLightTiltLeftMax;Light Tilt Left Max (Degrees);66;0;Create;True;0;0;0;True;0;False;30;0;0;90;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15006;24000,30940;Inherit;False;Property;_HairLightTiltRightMax;Light Tilt Right Max (Degrees);67;0;Create;True;0;0;0;True;0;False;30;0;0;90;0;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;15007;25400,30500;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;15008;24280,30720;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15009;24000,31160;Inherit;False;Constant;_Float142;Float 142;100;0;Create;True;0;0;0;False;0;False;1E-06;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;15010;24560,30720;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ATan2OpNode;15011;25680,30500;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15012;24000,31380;Inherit;False;Constant;_Float143;Float 143;100;0;Create;True;0;0;0;False;0;False;-0.01745329;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15013;24000,31600;Inherit;False;Constant;_Float145;Float 145;100;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15014;24000,31820;Inherit;False;Constant;_Float150;Float 150;100;0;Create;True;0;0;0;False;0;False;90;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ClampOpNode;15015;24280,30940;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;15016;24560,30940;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15017;24000,32040;Inherit;False;Constant;_Float157;Float 157;100;0;Create;True;0;0;0;False;0;False;0.01745329;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15018;24000,32260;Inherit;False;Constant;_Float159;Float 159;100;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15019;24000,32480;Inherit;False;Constant;_Float176;Float 176;100;0;Create;True;0;0;0;False;0;False;90;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ClampOpNode;15020;24280,31160;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;15021;24560,31160;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ClampOpNode;15022;25960,30500;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;15023;24280,31380;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15024;24000,32700;Inherit;False;Constant;_Float177;Float 177;100;0;Create;True;0;0;0;False;0;False;-1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15025;24000,32920;Inherit;False;Constant;_Float178;Float 178;100;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ClampOpNode;15026;24560,31380;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15027;24000,33140;Inherit;False;Constant;_Float179;Float 179;100;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;15028;24840,30720;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;15029;25120,30720;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15030;24000,33360;Inherit;False;Constant;_Float180;Float 180;100;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;15031;25400,30720;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;15032;25680,30720;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CosOpNode;15033;26240,30500;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;15034;26520,30500;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SinOpNode;15035;26240,30720;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;15036;26520,30720;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;15037;26800,30500;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;15038;27080,30500;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;15039;24840,30940;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;15040;27360,30500;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;15041;27640,30500;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15042;24000,33580;Inherit;False;Constant;_Float181;Float 181;100;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;15043;27920,30500;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;15044;28200,30500;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;15046;24280,31600;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;15047;24560,31600;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15048;24000,33800;Inherit;False;Constant;_Float182;Float 182;100;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;15049;24840,31160;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;15050;25120,30940;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;15051;25400,30940;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;15052;24000,34020;Inherit;False;Constant;_Float183;Float 183;100;0;Create;True;0;0;0;False;0;False;1E-08;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;15053;24560,31820;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;15054;24840,31380;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;15055;25680,30940;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;15056;25960,30720;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;15057;26240,30940;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;15058;26520,30940;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;15059;26800,30720;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15060;24000,34240;Inherit;False;Constant;_Float184;Float 184;100;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;15061;27080,30720;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;15062;27360,30720;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;15063;27640,30720;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;15064;24280,31820;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15065;24000,34460;Inherit;False;Constant;_Float185;Float 185;100;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;15066;24560,32040;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;15067;24840,31600;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;15068;25120,31160;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;15069;25400,31160;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;15070;25680,31160;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;15071;25960,30940;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;15072;26240,31160;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15073;24000,34680;Inherit;False;Constant;_Float186;Float 186;100;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;15074;26520,31160;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;15075;26800,30940;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;15076;27080,30940;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;15077;27920,30720;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;15078;28200,30720;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15079;24000,34900;Inherit;False;Constant;_Float187;Float 187;100;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;15080;26240,31380;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;15081;26520,31380;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;15082;26800,31160;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;15083;27080,31160;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;15084;28480,30720;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15085;24000,35120;Inherit;False;Constant;_Float188;Float 188;100;0;Create;True;0;0;0;False;0;False;1E-06;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;15086;28760,30500;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;13004;23392,23136;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SaturateNode;13006;23376,23344;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10606;34032,19072;Inherit;False;Constant;_Float165;Float 165;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;13000;23072,23136;Inherit;False;Property;_HairFringeColorA;Fringe Side A Color;60;1;[HDR];Create;True;0;0;0;True;0;False;1,0.8,1,1;0,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;10608;34256,19104;Inherit;False;Constant;_Float166;Float 166;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;13007;23456,23760;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;13003;23056,23840;Inherit;False;Property;_HairFringeStrengthB;Fringe Side B Strength;63;0;Create;True;0;0;0;True;0;False;1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15092;23472,23552;Inherit;False;Constant;_Float120;Float 120;102;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;13009;23680,23616;Inherit;False;3;0;FLOAT3;1,1,1;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;13008;23568,23120;Inherit;False;3;0;FLOAT3;1,1,1;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.ColorNode;13001;23072,23616;Inherit;False;Property;_HairFringeColorB;Fringe Side B Color;62;1;[HDR];Create;True;0;0;0;True;0;False;0.79,1,0.94,1;0,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.Vector3Node;10570;23792,20480;Inherit;False;Constant;_Vector59;Vector 59;67;0;Create;True;0;0;0;False;0;False;1,0.8,1;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.RangedFloatNode;10610;24000,20464;Inherit;False;Constant;_Float167;Float 167;67;0;Create;True;0;0;0;False;0;False;5.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10354;28752,7744;Inherit;False;Constant;_Float108;Float 108;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;10553;23680,19200;Inherit;False;Property;_HairUndercoatColor;Undercoat Color;39;1;[HDR];Create;True;0;0;0;True;0;False;0.245184,0.3223107,0.4842767,1;0,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;10578;35520,18992;Inherit;False;3;0;FLOAT3;1,1,1;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.ColorNode;10002;24000,420;Inherit;False;Property;_HairHighlightColor;Highlight Color;55;1;[HDR];Create;True;0;0;0;True;0;False;1,1,1,1;0,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;10633;41728,18784;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15090;41920,18784;Inherit;False;Emission;-1;True;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SaturateNode;10557;37728,18864;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10556;37520,18832;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10555;37152,18880;Inherit;False;Property;_HairUndercoatStrength;Undercoat Strength;43;0;Create;True;0;0;0;True;0;False;0.98;0;0;10;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10558;38016,18816;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10586;39008,19024;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10587;39280,18832;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;10592;39536,19104;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10589;39264,19200;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10552;37808,18688;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;14000;24320,26896;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14001;24048,26896;Inherit;False;Constant;_Float51;Float 51;98;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;14002;24608,26896;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;14003;24880,26896;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;14004;25168,26896;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;14005;24320,27120;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14006;24048,27120;Inherit;False;Constant;_Float52;Float 52;98;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;14007;24608,27120;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;14008;24880,27120;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;14009;25168,27120;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;14010;24320,27344;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;14011;24608,27344;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14012;24048,27344;Inherit;False;Constant;_Float53;Float 53;98;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;14013;24880,27344;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;14014;25168,27344;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;14015;25440,26896;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;14016;25728,26896;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;14017;26000,26896;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14018;24048,27568;Inherit;False;Constant;_Float54;Float 54;98;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;14019;26288,26896;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;14020;26560,26896;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;14021;26848,26896;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;14022;24048,27776;Inherit;False;Constant;_Float58;Float 58;98;0;Create;True;0;0;0;False;0;False;1E-08;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;14023;26000,27120;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;14024;26288,27120;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;14025;27120,26896;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;14026;24320,27568;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14027;24048,28000;Inherit;False;Constant;_Float59;Float 59;98;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;14028;24608,27568;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;14029;24880,27568;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;14032;24320,27776;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14033;24048,28224;Inherit;False;Constant;_Float62;Float 62;98;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;14034;24608,27776;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;14035;24880,27776;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;14036;25168,27776;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;14037;25440,27120;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14038;24048,28448;Inherit;False;Constant;_Float70;Float 70;98;0;Create;True;0;0;0;False;0;False;-1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14039;24048,28656;Inherit;False;Constant;_Float79;Float 79;98;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ClampOpNode;14040;25728,27120;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14041;24048,28880;Inherit;False;Constant;_Float83;Float 83;98;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ASinOpNode;14042;26000,27344;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;14043;26288,27344;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;14044;26560,27120;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14045;24048,29104;Inherit;False;Property;_HairViewOffsetUp;View Offset Up Max;64;0;Create;True;0;0;0;True;0;False;0.1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14046;24048,29328;Inherit;False;Property;_HairViewOffsetDown;View Offset Down Max;65;0;Create;True;0;0;0;True;0;False;0.1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14047;24048,29536;Inherit;False;Constant;_Float124;Float 124;98;0;Create;True;0;0;0;False;0;False;-1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14048;24048,29760;Inherit;False;Constant;_Float131;Float 131;98;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;14049;24320,28000;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;14050;24608,28000;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14051;24048,29984;Inherit;False;Constant;_Float136;Float 136;98;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;14052;24320,28224;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ClampOpNode;14053;26848,27120;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;14054;27680,26896;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;15045;27280,27120;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;14031;27424,26912;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;14030;26976,27616;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;10463;34352,14960;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;15098;37552,18688;Inherit;False;15096;RGBA;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;10006;24000,1050;Float;False;return float4(Q2Ctx.posWS,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP posWS;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;10008;24000,1260;Float;False;return float4(Q2Ctx.N,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP N;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;10010;24000,1470;Float;False;return float4(Q2Ctx.V,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP V;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;10014;24000,1890;Float;False;return _HeadRight@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;Head Right binding;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;10016;24000,2100;Float;False;return _HairHeadOriginWS@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;Head Origin binding;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;10026;23968,1600;Float;False;return float4(TransformObjectToWorld(_BoundsMin.xyz+_BoundsSize.xyz*.5),0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;Mesh bounds center;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;10041;23776,2448;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.GetLocalVarNode;15102;23568,2448;Inherit;False;15101;TBN;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;10012;23968,1728;Float;False;return _HeadForward@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;Head Forward binding;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.GetLocalVarNode;15104;23584,1568;Inherit;False;15099;Surface;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;10161;23920,7696;Float;False;return float4(HSUV(Q2Ctx,I0.x),0)@;4;Create;2;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;Select noise UV;True;False;0;;False;2;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;10108;23952,6960;Float;False;return float4(Q2Ctx.B,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP B;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;10104;23936,6736;Float;False;return float4(Q2Ctx.T,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP T;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.GetLocalVarNode;15105;23570.72,7203.661;Inherit;False;15099;Surface;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;10160;23664,7696;Inherit;False;Property;_HairNoiseUV;Noise UV Channel;47;0;Create;True;0;0;0;True;0;False;3;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;10409;23744,13968;Float;False;Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS))@return float4(l.color,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP main light colour;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;10408;23744,13728;Float;False;Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS))@return float4(l.direction,l.distanceAttenuation)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP main light;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;10411;23712,14176;Float;False;Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS))@return HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP shadow visibility;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;10416;23728,14480;Float;False;return float4(Q2Ctx.geoN,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP geoN;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.GetLocalVarNode;15106;23232.73,13942.77;Inherit;False;15099;Surface;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;10430;23728,12608;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.GetLocalVarNode;15126;23439.97,12624.29;Inherit;False;15123;Diffuse;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;10434;23728,12896;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.GetLocalVarNode;15137;23491.99,12903.3;Inherit;False;15135;three valeur;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.TexturePropertyNode;2102;-3504,4176;Inherit;True;Property;_Tex2;Highlight Mask;32;0;Create;True;0;0;0;True;0;False;3f0f6a6210c448a784d572909096c9e2;3f0f6a6210c448a784d572909096c9e2;False;white;Auto;Texture2D;-1;0;2;SAMPLER2D;0;SAMPLERSTATE;1
Node;AmplifyShaderEditor.CustomExpressionNode;113;-3104,4080;Float;False;return Q2Cubic(TEXTURE2D_ARGS(_Tex2,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex2_TexelSize)@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;SAMPLER2D;0,0,0,0;In;;Float;False;HM_Cubic;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;SAMPLER2D;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;112;-3456,3936;Float;False;Property;_Q2_112;图像纹理.009 / UV Channel;6;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1004;-2912,4080;Inherit;False;UV_Chanel009;-1;True;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.GetLocalVarNode;15108;-3376,4048;Inherit;False;15099;Surface;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;15096;-1504,3168;Inherit;False;RGBA;-1;True;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;3537;5680,3008;Inherit;False;Constant;_Float49;Float 49;67;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;15089;5760,3488;Inherit;False;15088;Alpha;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;15091;5760,3408;Inherit;False;15090;Emission;1;0;OBJECT;;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;9001;5344,3264;Inherit;False;Constant;_Float50;Float 50;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;9002;5520,3200;Inherit;False;2;2;0;FLOAT4;0,0,0,0;False;1;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.GetLocalVarNode;15097;5328,3184;Inherit;False;15096;RGBA;1;0;OBJECT;;False;1;FLOAT4;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;0;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;ExtraPrePass;0;0;ExtraPrePass;5;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;True;1;1;False;;0;False;;0;1;False;;0;False;;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;True;True;True;True;0;False;;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;0;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;2;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;ShadowCaster;0;2;ShadowCaster;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;False;False;True;False;False;False;False;0;False;;False;False;False;False;False;False;False;False;False;True;1;False;;True;3;False;;False;True;1;LightMode=ShadowCaster;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;3;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;DepthOnly;0;3;DepthOnly;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;False;False;True;False;False;False;False;0;False;;False;False;False;False;False;False;False;False;False;True;1;False;;False;False;True;1;LightMode=DepthOnly;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;4;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;Meta;0;4;Meta;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;2;False;;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;1;LightMode=Meta;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;5;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;Universal2D;0;5;Universal2D;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;True;1;5;False;;10;False;;1;1;False;;10;False;;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;True;True;True;True;0;False;;False;False;False;False;False;False;False;False;False;True;2;False;;True;3;False;;True;True;0;False;;0;False;;True;1;LightMode=Universal2D;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;6;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;DepthNormals;0;6;DepthNormals;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;True;1;1;False;;0;False;;0;1;False;;0;False;;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;1;False;;True;3;False;;False;True;1;LightMode=DepthNormalsOnly;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;7;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;GBuffer;0;7;GBuffer;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;True;1;5;False;;10;False;;1;1;False;;10;False;;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;True;True;True;True;0;False;;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;2;False;;True;3;False;;True;True;0;False;;0;False;;True;1;LightMode=UniversalGBuffer;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;8;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;SceneSelectionPass;0;8;SceneSelectionPass;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;2;False;;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;1;LightMode=SceneSelectionPass;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;9;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;ScenePickingPass;0;9;ScenePickingPass;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;1;LightMode=Picking;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;1;6096,3168;Float;False;True;-1;3;Q2BangsASEShaderGUI;0;12;Quadratic2/Bangs/Q2_Bangs_ASE;94348b07e5e8bab40bd6c8a1e3df54cd;True;Forward;0;1;Forward;21;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;2;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;2;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Transparent=RenderType;Queue=Transparent=Queue=0;UniversalMaterialType=Lit;True;4;True;12;all;0;False;True;1;5;False;;10;False;;1;1;False;;10;False;;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;True;True;True;True;0;False;;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;2;False;;True;3;False;;True;True;0;False;;0;False;;True;1;LightMode=UniversalForwardOnly;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;43;Lighting Model;0;0;Workflow;0;0;Surface;1;0;  Refraction Model;0;0;  Blend;0;0;Two Sided;0;0;Alpha Clipping;0;0;  Use Shadow Threshold;0;0;Fragment Normal Space,InvertActionOnDeselection;0;0;Forward Only;1;0;Transmission;0;0;  Transmission Shadow;0.5,False,;0;Translucency;0;0;  Translucency Strength;1,False,;0;  Normal Distortion;0.5,False,;0;  Scattering;2,False,;0;  Direct;0.9,False,;0;  Ambient;0.1,False,;0;  Shadow;0.5,False,;0;Cast Shadows;0;0;Receive Shadows;1;0;Receive SSAO;0;0;GPU Instancing;1;0;LOD CrossFade;0;0;Built-in Fog;1;0;_FinalColorxAlpha;0;0;Meta Pass;0;0;Override Baked GI;0;0;Extra Pre Pass;0;0;Tessellation;0;0;  Phong;0;0;  Strength;0.5,False,;0;  Type;0;0;  Tess;16,False,;0;  Min;10,False,;0;  Max;25,False,;0;  Edge Length;16,False,;0;  Max Displacement;25,False,;0;Write Depth;0;0;  Early Z;0;0;Vertex Position,InvertActionOnDeselection;1;0;Debug Display;0;0;Clear Coat;0;0;0;10;False;True;False;True;False;True;True;True;True;True;False;;True;0
Node;AmplifyShaderEditor.CommentaryNode;15087;23950,30450;Inherit;False;4860;4720;上限约束头部空间光源半角方向的侧向转角（度），不是屏幕斜线测量角度。亮区集中度用真实 normalize(L+V)、发丝切向 T 与横截面法线计算；0 为宽分布，1 更集中。主副光带共用倾转限制；既有上下观察限幅继续保留。全部原生节点。;0;新增高光 · 左右倾转限幅 / 光源-视线-发丝集中度;0.4,0.65,0.25,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;10637;23950,11350;Inherit;False;6100;5140;源材质附加高光；原生 ASE 连线，可直接修改。;0;暗部遮罩与视角包络;0.75,0.5,0.16,1;0;0
WireConnection;2000;0;2001;0
WireConnection;2000;1;2002;0
WireConnection;2000;2;2003;0
WireConnection;2000;3;2004;0
WireConnection;2000;4;2005;0
WireConnection;2000;5;2006;0
WireConnection;2000;6;2007;0
WireConnection;2000;7;2008;0
WireConnection;2000;8;2009;0
WireConnection;2000;9;2010;0
WireConnection;2000;10;2011;0
WireConnection;15099;0;2000;0
WireConnection;128;0;127;0
WireConnection;128;1;15100;0
WireConnection;128;2;2101;0
WireConnection;3064;0;128;0
WireConnection;3071;0;128;0
WireConnection;3066;0;3064;0
WireConnection;3066;1;3065;0
WireConnection;3073;0;3071;0
WireConnection;3073;1;3072;0
WireConnection;3063;0;130;0
WireConnection;3068;0;3066;0
WireConnection;3068;1;3067;0
WireConnection;3074;0;3070;0
WireConnection;3074;1;3073;0
WireConnection;3076;0;128;0
WireConnection;3077;0;128;0
WireConnection;3069;0;3068;0
WireConnection;3069;1;3063;0
WireConnection;3075;0;3074;0
WireConnection;3075;1;3063;0
WireConnection;3079;0;3076;0
WireConnection;3081;0;3077;0
WireConnection;3078;0;128;0
WireConnection;3080;0;3079;0
WireConnection;3080;1;3069;0
WireConnection;3082;0;3081;0
WireConnection;3082;1;3075;0
WireConnection;3083;0;3080;0
WireConnection;3083;1;3082;0
WireConnection;3084;0;3078;0
WireConnection;3085;0;3083;0
WireConnection;3085;1;3084;0
WireConnection;3086;0;3085;0
WireConnection;3088;0;3086;0
WireConnection;3088;3;3087;0
WireConnection;15101;0;3088;0
WireConnection;3091;0;15103;0
WireConnection;3095;0;3091;0
WireConnection;3095;1;3091;0
WireConnection;3097;0;3095;0
WireConnection;3097;1;3096;0
WireConnection;3089;0;15103;0
WireConnection;3098;0;3097;0
WireConnection;3093;0;3091;0
WireConnection;3093;1;3091;0
WireConnection;3090;0;3089;0
WireConnection;3099;0;3091;0
WireConnection;3099;1;3098;0
WireConnection;3094;0;3092;0
WireConnection;3094;1;3093;0
WireConnection;3100;0;3090;0
WireConnection;3100;1;3099;0
WireConnection;3100;2;3094;0
WireConnection;3103;0;3100;0
WireConnection;3104;0;3103;0
WireConnection;3111;0;3100;0
WireConnection;3111;1;3104;0
WireConnection;3105;0;3100;0
WireConnection;3112;0;3111;0
WireConnection;3101;0;1002;0
WireConnection;3109;0;3100;0
WireConnection;3106;0;3105;0
WireConnection;3107;0;3100;0
WireConnection;3113;0;3106;0
WireConnection;3113;1;3112;0
WireConnection;3102;0;1003;0
WireConnection;3115;0;3101;0
WireConnection;3110;0;3109;0
WireConnection;3108;0;3107;0
WireConnection;3114;0;3113;0
WireConnection;3114;1;3108;0
WireConnection;3116;0;3102;0
WireConnection;3116;1;3110;0
WireConnection;3116;2;3115;0
WireConnection;3117;0;3114;0
WireConnection;3117;1;3116;0
WireConnection;3118;0;155;0
WireConnection;3119;0;3118;0
WireConnection;3119;1;3117;0
WireConnection;3122;0;1000;0
WireConnection;3121;0;3119;0
WireConnection;3121;1;3120;0
WireConnection;3123;0;3121;0
WireConnection;3123;1;3122;0
WireConnection;3125;0;3123;0
WireConnection;3125;3;3124;0
WireConnection;15110;0;3125;0
WireConnection;3126;0;15111;0
WireConnection;3127;0;3126;0
WireConnection;3128;0;15111;0
WireConnection;3129;0;3127;0
WireConnection;3129;3;3128;0
WireConnection;15118;0;3129;0
WireConnection;3130;0;15119;0
WireConnection;15121;0;3130;0
WireConnection;168;0;167;0
WireConnection;168;1;15109;0
WireConnection;168;2;2100;0
WireConnection;15123;0;168;0
WireConnection;3136;0;162;0
WireConnection;3137;0;160;0
WireConnection;3131;0;15122;0
WireConnection;3021;0;15125;0
WireConnection;3042;0;15124;0
WireConnection;3134;0;160;0
WireConnection;3138;0;3136;0
WireConnection;3138;1;3137;0
WireConnection;3146;0;164;0
WireConnection;3147;0;162;0
WireConnection;3133;0;3131;0
WireConnection;3133;1;3132;0
WireConnection;3022;0;3021;0
WireConnection;3043;0;3042;0
WireConnection;3135;0;3133;0
WireConnection;3135;1;3134;0
WireConnection;3140;0;3138;0
WireConnection;3140;1;3139;0
WireConnection;3144;0;162;0
WireConnection;3148;0;3146;0
WireConnection;3148;1;3147;0
WireConnection;3023;0;3022;0
WireConnection;3024;0;169;0
WireConnection;3044;0;3043;0
WireConnection;3045;0;174;0
WireConnection;3141;0;3135;0
WireConnection;3141;1;3140;0
WireConnection;3145;0;3133;0
WireConnection;3145;1;3144;0
WireConnection;3150;0;3148;0
WireConnection;3150;1;3149;0
WireConnection;3025;0;3023;0
WireConnection;3025;1;3024;0
WireConnection;3029;0;3022;0
WireConnection;3030;0;170;0
WireConnection;3046;0;3044;0
WireConnection;3046;1;3045;0
WireConnection;3050;0;3043;0
WireConnection;3051;0;175;0
WireConnection;3142;0;3141;0
WireConnection;3151;0;3145;0
WireConnection;3151;1;3150;0
WireConnection;102;0;101;0
WireConnection;102;1;15107;0
WireConnection;102;2;2103;0
WireConnection;3027;0;3025;0
WireConnection;3027;1;3026;0
WireConnection;3031;0;3029;0
WireConnection;3031;1;3030;0
WireConnection;3033;0;3022;0
WireConnection;3034;0;171;0
WireConnection;3048;0;3046;0
WireConnection;3048;1;3047;0
WireConnection;3052;0;3050;0
WireConnection;3052;1;3051;0
WireConnection;3054;0;3043;0
WireConnection;3055;0;176;0
WireConnection;3143;0;161;0
WireConnection;3143;1;163;0
WireConnection;3143;2;3142;0
WireConnection;3152;0;3151;0
WireConnection;3000;0;102;0
WireConnection;3028;0;3027;0
WireConnection;3032;0;3031;0
WireConnection;3035;0;3033;0
WireConnection;3035;1;3034;0
WireConnection;3049;0;3048;0
WireConnection;3053;0;3052;0
WireConnection;3056;0;3054;0
WireConnection;3056;1;3055;0
WireConnection;3153;0;3143;0
WireConnection;3153;1;165;0
WireConnection;3153;2;3152;0
WireConnection;3006;0;107;0
WireConnection;3007;0;105;0
WireConnection;3001;0;3000;0
WireConnection;3036;0;3028;0
WireConnection;3036;1;3032;0
WireConnection;3036;2;3035;0
WireConnection;3038;0;172;0
WireConnection;3037;0;15125;0
WireConnection;3057;0;3049;0
WireConnection;3057;1;3053;0
WireConnection;3057;2;3056;0
WireConnection;3058;0;15124;0
WireConnection;3059;0;177;0
WireConnection;15135;0;3153;0
WireConnection;3003;0;3001;0
WireConnection;3003;1;3002;0
WireConnection;3004;0;105;0
WireConnection;3008;0;3006;0
WireConnection;3008;1;3007;0
WireConnection;3039;0;3037;0
WireConnection;3039;1;3036;0
WireConnection;3039;2;3038;0
WireConnection;3040;0;15125;0
WireConnection;3060;0;3058;0
WireConnection;3060;1;3057;0
WireConnection;3060;2;3059;0
WireConnection;3061;0;15124;0
WireConnection;3501;0;15120;0
WireConnection;3503;0;15119;0
WireConnection;3005;0;3003;0
WireConnection;3005;1;3004;0
WireConnection;3010;0;3008;0
WireConnection;3010;1;3009;0
WireConnection;3041;0;3039;0
WireConnection;3041;3;3040;0
WireConnection;3154;0;15136;0
WireConnection;3062;0;3060;0
WireConnection;3062;3;3061;0
WireConnection;15116;0;3501;0
WireConnection;15114;0;3503;0
WireConnection;3011;0;3005;0
WireConnection;3011;1;3010;0
WireConnection;3156;0;3154;0
WireConnection;3156;1;3155;0
WireConnection;15131;0;3062;0
WireConnection;15133;0;3041;0
WireConnection;3012;0;3011;0
WireConnection;3157;0;3156;0
WireConnection;3504;0;15115;0
WireConnection;3505;0;191;0
WireConnection;3502;0;15117;0
WireConnection;3013;0;106;0
WireConnection;3013;1;108;0
WireConnection;3013;2;3012;0
WireConnection;3158;0;15134;0
WireConnection;3158;1;15132;0
WireConnection;3158;2;3157;0
WireConnection;3506;0;3502;0
WireConnection;3506;1;3504;0
WireConnection;3506;2;3505;0
WireConnection;15129;0;3013;0
WireConnection;3499;0;3158;0
WireConnection;3508;0;3506;0
WireConnection;3508;3;3507;0
WireConnection;3500;0;3158;0
WireConnection;3500;3;3499;0
WireConnection;15112;0;3508;0
WireConnection;3509;0;193;0
WireConnection;15138;0;3500;0
WireConnection;3511;0;3509;0
WireConnection;3511;1;3510;0
WireConnection;3018;0;110;0
WireConnection;3014;0;15130;0
WireConnection;3515;0;15113;0
WireConnection;3512;0;3511;0
WireConnection;3016;0;3014;0
WireConnection;3016;1;3015;0
WireConnection;3020;0;3018;0
WireConnection;3020;3;3019;0
WireConnection;3513;0;15139;0
WireConnection;3516;0;3514;0
WireConnection;3516;1;3515;0
WireConnection;3516;2;3512;0
WireConnection;3530;0;3020;0
WireConnection;3017;0;3016;0
WireConnection;3520;0;3020;0
WireConnection;3518;0;15139;0
WireConnection;3517;0;3513;0
WireConnection;3517;1;3516;0
WireConnection;3529;0;3017;0
WireConnection;3522;0;3520;0
WireConnection;3522;1;3521;0
WireConnection;3531;0;3530;0
WireConnection;3519;0;3517;0
WireConnection;3519;3;3518;0
WireConnection;3525;0;3020;0
WireConnection;3524;0;3020;0
WireConnection;3532;0;3529;0
WireConnection;3532;1;3531;0
WireConnection;3523;0;3522;0
WireConnection;3527;0;3519;0
WireConnection;3526;0;3524;0
WireConnection;3526;1;3525;0
WireConnection;3533;0;3532;0
WireConnection;3533;1;3523;0
WireConnection;3528;0;3526;0
WireConnection;3528;1;3527;0
WireConnection;3528;2;3017;0
WireConnection;3534;0;3533;0
WireConnection;3535;0;3528;0
WireConnection;3535;3;3534;0
WireConnection;15094;0;3535;0
WireConnection;2020;0;15095;0
WireConnection;2020;1;2030;0
WireConnection;3536;0;2020;0
WireConnection;15088;0;3536;0
WireConnection;10003;0;10002;0
WireConnection;10007;0;10006;0
WireConnection;10009;0;10008;0
WireConnection;10011;0;10010;0
WireConnection;10013;0;10012;0
WireConnection;10015;0;10014;0
WireConnection;10017;0;10013;0
WireConnection;10017;1;10015;0
WireConnection;10018;0;10017;0
WireConnection;10018;1;10017;0
WireConnection;10020;0;10018;0
WireConnection;10020;1;10019;0
WireConnection;10021;0;10020;0
WireConnection;10022;0;10017;0
WireConnection;10022;1;10021;0
WireConnection;10023;0;10016;0
WireConnection;10025;0;10024;0
WireConnection;10025;1;10023;0
WireConnection;10027;0;10026;0
WireConnection;10029;0;10016;0
WireConnection;10030;0;10028;0
WireConnection;10031;0;10015;0
WireConnection;10031;1;10030;0
WireConnection;10032;0;10028;0
WireConnection;10033;0;10022;0
WireConnection;10033;1;10032;0
WireConnection;10034;0;10031;0
WireConnection;10034;1;10033;0
WireConnection;10035;0;10028;0
WireConnection;10036;0;10013;0
WireConnection;10036;1;10035;0
WireConnection;10037;0;10034;0
WireConnection;10037;1;10036;0
WireConnection;10038;0;10023;0
WireConnection;10038;1;10037;0
WireConnection;10039;0;10029;0
WireConnection;10039;1;10038;0
WireConnection;10040;0;10027;0
WireConnection;10040;1;10039;0
WireConnection;10040;2;10025;0
WireConnection;10042;0;10007;0
WireConnection;10042;1;10040;0
WireConnection;10043;0;10042;0
WireConnection;10043;1;10042;0
WireConnection;10045;0;10043;0
WireConnection;10045;1;10044;0
WireConnection;10046;0;10045;0
WireConnection;10047;0;10042;0
WireConnection;10047;1;10046;0
WireConnection;10049;0;10047;0
WireConnection;10049;1;10009;0
WireConnection;10049;2;10048;0
WireConnection;10050;0;10041;0
WireConnection;10050;1;10009;0
WireConnection;10052;0;10050;0
WireConnection;10052;1;10051;0
WireConnection;10053;0;10049;0
WireConnection;10053;1;10052;0
WireConnection;10054;0;10053;0
WireConnection;10054;1;10053;0
WireConnection;10056;0;10054;0
WireConnection;10056;1;10055;0
WireConnection;10057;0;10056;0
WireConnection;10058;0;10053;0
WireConnection;10058;1;10057;0
WireConnection;10059;0;10022;0
WireConnection;10059;1;10058;0
WireConnection;10060;0;10058;0
WireConnection;10060;1;10059;0
WireConnection;10061;0;10022;0
WireConnection;10061;1;10060;0
WireConnection;10062;0;10061;0
WireConnection;10062;1;10061;0
WireConnection;10064;0;10062;0
WireConnection;10064;1;10063;0
WireConnection;10065;0;10064;0
WireConnection;10066;0;10061;0
WireConnection;10066;1;10065;0
WireConnection;10071;0;10067;0
WireConnection;10074;0;10071;0
WireConnection;10074;1;10072;0
WireConnection;10074;2;10073;0
WireConnection;10075;0;10068;0
WireConnection;10076;0;10068;0
WireConnection;10078;0;10077;0
WireConnection;10078;1;10074;0
WireConnection;10079;0;10075;0
WireConnection;10079;1;10076;0
WireConnection;10079;2;10078;0
WireConnection;10080;0;10069;0
WireConnection;10082;0;10081;0
WireConnection;10082;1;10074;0
WireConnection;10083;0;10079;0
WireConnection;10083;1;10080;0
WireConnection;10083;2;10082;0
WireConnection;10084;0;10069;0
WireConnection;10086;0;10085;0
WireConnection;10086;1;10074;0
WireConnection;10087;0;10083;0
WireConnection;10087;1;10084;0
WireConnection;10087;2;10086;0
WireConnection;10088;0;10070;0
WireConnection;10090;0;10089;0
WireConnection;10090;1;10074;0
WireConnection;10091;0;10087;0
WireConnection;10091;1;10088;0
WireConnection;10091;2;10090;0
WireConnection;10093;0;10091;0
WireConnection;10094;0;10092;0
WireConnection;10094;1;10093;0
WireConnection;10096;0;10091;0
WireConnection;10097;0;10095;0
WireConnection;10097;1;10096;0
WireConnection;10098;0;10094;0
WireConnection;10098;1;10097;0
WireConnection;10099;0;10098;0
WireConnection;10102;0;10100;0
WireConnection;10102;1;10101;0
WireConnection;10103;0;10099;0
WireConnection;10103;1;10091;0
WireConnection;10103;2;10102;0
WireConnection;10105;0;10104;0
WireConnection;10106;0;10103;0
WireConnection;10107;0;10105;0
WireConnection;10107;1;10106;0
WireConnection;10109;0;10108;0
WireConnection;10110;0;10103;0
WireConnection;10111;0;10109;0
WireConnection;10111;1;10110;0
WireConnection;10112;0;10107;0
WireConnection;10112;1;10111;0
WireConnection;10113;0;10058;0
WireConnection;10113;1;10112;0
WireConnection;10114;0;10058;0
WireConnection;10114;1;10113;0
WireConnection;10115;0;10112;0
WireConnection;10115;1;10114;0
WireConnection;10119;0;10115;0
WireConnection;10119;1;10066;0
WireConnection;10120;0;10118;0
WireConnection;10120;1;10119;0
WireConnection;10121;0;10116;0
WireConnection;10121;1;10117;0
WireConnection;10121;2;10120;0
WireConnection;10122;0;10070;0
WireConnection;10123;0;10074;0
WireConnection;10124;0;10122;0
WireConnection;10124;1;10123;0
WireConnection;10125;0;10124;0
WireConnection;10127;0;10125;0
WireConnection;10127;1;10126;0
WireConnection;10129;0;10070;0
WireConnection;10130;0;10128;0
WireConnection;10130;1;10129;0
WireConnection;10132;0;10131;0
WireConnection;10132;1;10127;0
WireConnection;10133;0;10130;0
WireConnection;10133;1;10132;0
WireConnection;10135;0;10103;0
WireConnection;10135;1;10103;0
WireConnection;10136;0;10134;0
WireConnection;10136;1;10135;0
WireConnection;10138;0;10115;0
WireConnection;10138;1;10115;0
WireConnection;10139;0;10137;0
WireConnection;10139;1;10138;0
WireConnection;10140;0;10136;0
WireConnection;10140;1;10139;0
WireConnection;10141;0;10133;0
WireConnection;10141;1;10140;0
WireConnection;10143;0;10142;0
WireConnection;10144;0;10141;0
WireConnection;10144;1;10143;0
WireConnection;10145;0;10115;0
WireConnection;10145;1;10115;0
WireConnection;10147;0;10145;0
WireConnection;10147;1;10146;0
WireConnection;10148;0;10147;0
WireConnection;10149;0;10115;0
WireConnection;10149;1;10148;0
WireConnection;10150;0;10149;0
WireConnection;10150;1;10121;0
WireConnection;10151;0;10066;0
WireConnection;10151;1;10150;0
WireConnection;10151;2;10144;0
WireConnection;10152;0;10151;0
WireConnection;10152;1;10151;0
WireConnection;10154;0;10152;0
WireConnection;10154;1;10153;0
WireConnection;10155;0;10154;0
WireConnection;10156;0;10151;0
WireConnection;10156;1;10155;0
WireConnection;10158;0;10157;0
WireConnection;10158;1;10144;0
WireConnection;10159;0;10066;0
WireConnection;10159;1;10156;0
WireConnection;10159;2;10158;0
WireConnection;10162;0;10161;0
WireConnection;10164;0;10163;0
WireConnection;10165;0;10162;0
WireConnection;10165;1;10164;0
WireConnection;10167;0;10165;0
WireConnection;10168;0;10166;0
WireConnection;10168;1;10167;0
WireConnection;10170;0;10165;0
WireConnection;10171;0;10169;0
WireConnection;10171;1;10170;0
WireConnection;10172;0;10168;0
WireConnection;10172;1;10171;0
WireConnection;10173;0;10172;0
WireConnection;10174;0;10172;0
WireConnection;10175;0;10174;0
WireConnection;10175;1;10174;0
WireConnection;10178;0;10177;0
WireConnection;10178;1;10174;0
WireConnection;10179;0;10176;0
WireConnection;10179;1;10178;0
WireConnection;10180;0;10175;0
WireConnection;10180;1;10179;0
WireConnection;10182;0;10173;0
WireConnection;10182;1;10181;0
WireConnection;10184;0;10182;0
WireConnection;10184;1;10183;0
WireConnection;10185;0;10184;0
WireConnection;10187;0;10185;0
WireConnection;10187;1;10186;0
WireConnection;10188;0;10187;0
WireConnection;10190;0;10173;0
WireConnection;10190;1;10189;0
WireConnection;10192;0;10190;0
WireConnection;10192;1;10191;0
WireConnection;10193;0;10192;0
WireConnection;10195;0;10193;0
WireConnection;10195;1;10194;0
WireConnection;10196;0;10195;0
WireConnection;10198;0;10173;0
WireConnection;10198;1;10197;0
WireConnection;10200;0;10198;0
WireConnection;10200;1;10199;0
WireConnection;10201;0;10200;0
WireConnection;10203;0;10201;0
WireConnection;10203;1;10202;0
WireConnection;10204;0;10203;0
WireConnection;10206;0;10173;0
WireConnection;10206;1;10205;0
WireConnection;10208;0;10206;0
WireConnection;10208;1;10207;0
WireConnection;10209;0;10208;0
WireConnection;10211;0;10209;0
WireConnection;10211;1;10210;0
WireConnection;10212;0;10211;0
WireConnection;10214;0;10173;0
WireConnection;10214;1;10213;0
WireConnection;10216;0;10214;0
WireConnection;10216;1;10215;0
WireConnection;10217;0;10216;0
WireConnection;10219;0;10217;0
WireConnection;10219;1;10218;0
WireConnection;10220;0;10219;0
WireConnection;10222;0;10173;0
WireConnection;10222;1;10221;0
WireConnection;10224;0;10222;0
WireConnection;10224;1;10223;0
WireConnection;10225;0;10224;0
WireConnection;10227;0;10225;0
WireConnection;10227;1;10226;0
WireConnection;10228;0;10227;0
WireConnection;10230;0;10173;0
WireConnection;10230;1;10229;0
WireConnection;10232;0;10230;0
WireConnection;10232;1;10231;0
WireConnection;10233;0;10232;0
WireConnection;10235;0;10233;0
WireConnection;10235;1;10234;0
WireConnection;10236;0;10235;0
WireConnection;10238;0;10173;0
WireConnection;10238;1;10237;0
WireConnection;10240;0;10238;0
WireConnection;10240;1;10239;0
WireConnection;10241;0;10240;0
WireConnection;10243;0;10241;0
WireConnection;10243;1;10242;0
WireConnection;10244;0;10243;0
WireConnection;10245;0;10180;0
WireConnection;10246;0;10188;0
WireConnection;10246;1;10196;0
WireConnection;10246;2;10245;0
WireConnection;10247;0;10180;0
WireConnection;10248;0;10204;0
WireConnection;10248;1;10212;0
WireConnection;10248;2;10247;0
WireConnection;10249;0;10180;0
WireConnection;10250;0;10246;0
WireConnection;10250;1;10248;0
WireConnection;10250;2;10249;0
WireConnection;10251;0;10180;0
WireConnection;10252;0;10220;0
WireConnection;10252;1;10228;0
WireConnection;10252;2;10251;0
WireConnection;10253;0;10180;0
WireConnection;10254;0;10236;0
WireConnection;10254;1;10244;0
WireConnection;10254;2;10253;0
WireConnection;10255;0;10180;0
WireConnection;10256;0;10252;0
WireConnection;10256;1;10254;0
WireConnection;10256;2;10255;0
WireConnection;10257;0;10180;0
WireConnection;10258;0;10250;0
WireConnection;10258;1;10256;0
WireConnection;10258;2;10257;0
WireConnection;10261;0;10172;0
WireConnection;10261;1;10260;0
WireConnection;10263;0;10261;0
WireConnection;10263;1;10262;0
WireConnection;10264;0;10263;0
WireConnection;10265;0;10263;0
WireConnection;10266;0;10265;0
WireConnection;10266;1;10265;0
WireConnection;10269;0;10268;0
WireConnection;10269;1;10265;0
WireConnection;10270;0;10267;0
WireConnection;10270;1;10269;0
WireConnection;10271;0;10266;0
WireConnection;10271;1;10270;0
WireConnection;10273;0;10264;0
WireConnection;10273;1;10272;0
WireConnection;10275;0;10273;0
WireConnection;10275;1;10274;0
WireConnection;10276;0;10275;0
WireConnection;10278;0;10276;0
WireConnection;10278;1;10277;0
WireConnection;10279;0;10278;0
WireConnection;10281;0;10264;0
WireConnection;10281;1;10280;0
WireConnection;10283;0;10281;0
WireConnection;10283;1;10282;0
WireConnection;10284;0;10283;0
WireConnection;10286;0;10284;0
WireConnection;10286;1;10285;0
WireConnection;10287;0;10286;0
WireConnection;10289;0;10264;0
WireConnection;10289;1;10288;0
WireConnection;10291;0;10289;0
WireConnection;10291;1;10290;0
WireConnection;10292;0;10291;0
WireConnection;10294;0;10292;0
WireConnection;10294;1;10293;0
WireConnection;10295;0;10294;0
WireConnection;10297;0;10264;0
WireConnection;10297;1;10296;0
WireConnection;10299;0;10297;0
WireConnection;10299;1;10298;0
WireConnection;10300;0;10299;0
WireConnection;10302;0;10300;0
WireConnection;10302;1;10301;0
WireConnection;10303;0;10302;0
WireConnection;10305;0;10264;0
WireConnection;10305;1;10304;0
WireConnection;10307;0;10305;0
WireConnection;10307;1;10306;0
WireConnection;10308;0;10307;0
WireConnection;10310;0;10308;0
WireConnection;10310;1;10309;0
WireConnection;10311;0;10310;0
WireConnection;10313;0;10264;0
WireConnection;10313;1;10312;0
WireConnection;10315;0;10313;0
WireConnection;10315;1;10314;0
WireConnection;10316;0;10315;0
WireConnection;10318;0;10316;0
WireConnection;10318;1;10317;0
WireConnection;10319;0;10318;0
WireConnection;10321;0;10264;0
WireConnection;10321;1;10320;0
WireConnection;10323;0;10321;0
WireConnection;10323;1;10322;0
WireConnection;10324;0;10323;0
WireConnection;10326;0;10324;0
WireConnection;10326;1;10325;0
WireConnection;10327;0;10326;0
WireConnection;10329;0;10264;0
WireConnection;10329;1;10328;0
WireConnection;10331;0;10329;0
WireConnection;10331;1;10330;0
WireConnection;10332;0;10331;0
WireConnection;10334;0;10332;0
WireConnection;10334;1;10333;0
WireConnection;10335;0;10334;0
WireConnection;10336;0;10271;0
WireConnection;10337;0;10279;0
WireConnection;10337;1;10287;0
WireConnection;10337;2;10336;0
WireConnection;10338;0;10271;0
WireConnection;10339;0;10295;0
WireConnection;10339;1;10303;0
WireConnection;10339;2;10338;0
WireConnection;10340;0;10271;0
WireConnection;10341;0;10337;0
WireConnection;10341;1;10339;0
WireConnection;10341;2;10340;0
WireConnection;10342;0;10271;0
WireConnection;10343;0;10311;0
WireConnection;10343;1;10319;0
WireConnection;10343;2;10342;0
WireConnection;10344;0;10271;0
WireConnection;10345;0;10327;0
WireConnection;10345;1;10335;0
WireConnection;10345;2;10344;0
WireConnection;10346;0;10271;0
WireConnection;10347;0;10343;0
WireConnection;10347;1;10345;0
WireConnection;10347;2;10346;0
WireConnection;10348;0;10271;0
WireConnection;10349;0;10341;0
WireConnection;10349;1;10347;0
WireConnection;10349;2;10348;0
WireConnection;10350;0;10259;0
WireConnection;10350;1;10349;0
WireConnection;10351;0;10258;0
WireConnection;10351;1;10350;0
WireConnection;10353;0;10351;0
WireConnection;10353;1;10352;0
WireConnection;10355;0;10353;0
WireConnection;10355;1;10354;0
WireConnection;10357;0;10355;0
WireConnection;10357;1;10356;0
WireConnection;10359;0;10357;0
WireConnection;10359;1;10358;0
WireConnection;10360;0;10011;0
WireConnection;10360;1;10022;0
WireConnection;10361;0;10022;0
WireConnection;10361;1;10360;0
WireConnection;10362;0;10011;0
WireConnection;10362;1;10361;0
WireConnection;10363;0;10016;0
WireConnection;10364;0;10027;0
WireConnection;10364;1;10363;0
WireConnection;10364;2;10025;0
WireConnection;10365;0;10007;0
WireConnection;10365;1;10364;0
WireConnection;10366;0;10365;0
WireConnection;10366;1;10022;0
WireConnection;10367;0;10022;0
WireConnection;10367;1;10366;0
WireConnection;10368;0;10365;0
WireConnection;10368;1;10367;0
WireConnection;10369;0;10013;0
WireConnection;10369;1;10013;0
WireConnection;10371;0;10369;0
WireConnection;10371;1;10370;0
WireConnection;10372;0;10371;0
WireConnection;10373;0;10013;0
WireConnection;10373;1;10372;0
WireConnection;10374;0;10362;0
WireConnection;10374;1;10362;0
WireConnection;10376;0;10374;0
WireConnection;10376;1;10375;0
WireConnection;10377;0;10376;0
WireConnection;10378;0;10362;0
WireConnection;10378;1;10377;0
WireConnection;10380;0;10362;0
WireConnection;10380;1;10362;0
WireConnection;10381;0;10379;0
WireConnection;10381;1;10380;0
WireConnection;10382;0;10373;0
WireConnection;10382;1;10378;0
WireConnection;10382;2;10381;0
WireConnection;10383;0;10368;0
WireConnection;10383;1;10368;0
WireConnection;10385;0;10383;0
WireConnection;10385;1;10384;0
WireConnection;10386;0;10385;0
WireConnection;10387;0;10368;0
WireConnection;10387;1;10386;0
WireConnection;10389;0;10368;0
WireConnection;10389;1;10368;0
WireConnection;10390;0;10388;0
WireConnection;10390;1;10389;0
WireConnection;10391;0;10382;0
WireConnection;10391;1;10387;0
WireConnection;10391;2;10390;0
WireConnection;10394;0;10391;0
WireConnection;10394;1;10382;0
WireConnection;10395;0;10393;0
WireConnection;10395;1;10394;0
WireConnection;10396;0;10392;0
WireConnection;10396;1;10395;0
WireConnection;10397;0;10396;0
WireConnection;10399;0;10397;0
WireConnection;10399;1;10398;0
WireConnection;10402;0;10401;0
WireConnection;10403;0;10400;0
WireConnection;10403;1;10402;0
WireConnection;10404;0;10403;0
WireConnection;10406;0;10404;0
WireConnection;10406;1;10405;0
WireConnection;10407;0;15086;0
WireConnection;10407;1;10406;0
WireConnection;10410;0;10409;0
WireConnection;10412;0;10411;0
WireConnection;10413;0;10412;0
WireConnection;10417;0;10416;0
WireConnection;10419;0;10417;0
WireConnection;10419;1;10041;0
WireConnection;10419;2;10418;0
WireConnection;10420;0;10419;0
WireConnection;10420;1;10419;0
WireConnection;10422;0;10420;0
WireConnection;10422;1;10421;0
WireConnection;10423;0;10422;0
WireConnection;10424;0;10419;0
WireConnection;10424;1;10423;0
WireConnection;10425;0;10408;0
WireConnection;10426;0;10424;0
WireConnection;10426;1;10425;0
WireConnection;10427;0;10426;0
WireConnection;10427;1;10414;0
WireConnection;10427;2;10415;0
WireConnection;10432;0;10430;0
WireConnection;10432;1;10431;0
WireConnection;10433;0;10432;0
WireConnection;10433;1;10428;0
WireConnection;10433;2;10429;0
WireConnection;10436;0;10434;0
WireConnection;10436;1;10435;0
WireConnection;10437;0;10436;0
WireConnection;10438;0;10437;0
WireConnection;10439;0;10438;0
WireConnection;10440;0;10433;0
WireConnection;10441;0;10439;0
WireConnection;10441;1;10440;0
WireConnection;10442;0;10427;0
WireConnection;10442;1;10413;0
WireConnection;10443;0;10441;0
WireConnection;10443;1;10442;0
WireConnection;10444;0;10410;0
WireConnection;10445;0;10410;0
WireConnection;10446;0;10410;0
WireConnection;10447;0;10445;0
WireConnection;10447;1;10446;0
WireConnection;10448;0;10444;0
WireConnection;10448;1;10447;0
WireConnection;10450;0;10005;0
WireConnection;10451;0;10449;0
WireConnection;10451;1;10443;0
WireConnection;10451;2;10450;0
WireConnection;10452;0;10407;0
WireConnection;10452;1;10451;0
WireConnection;10453;0;10408;0
WireConnection;10454;0;10452;0
WireConnection;10454;1;10453;0
WireConnection;10456;0;10455;0
WireConnection;10456;1;10448;0
WireConnection;10457;0;10454;0
WireConnection;10457;1;10456;0
WireConnection;10458;0;10011;0
WireConnection;10458;1;10011;0
WireConnection;10460;0;10458;0
WireConnection;10460;1;10459;0
WireConnection;10461;0;10460;0
WireConnection;10462;0;10011;0
WireConnection;10462;1;10461;0
WireConnection;10465;0;14054;0
WireConnection;10465;1;10464;0
WireConnection;10466;0;10465;0
WireConnection;10466;1;10359;0
WireConnection;10469;0;10004;0
WireConnection;10470;0;10004;0
WireConnection;10471;0;10469;0
WireConnection;10471;1;10470;0
WireConnection;10472;0;10467;0
WireConnection;10472;1;10468;0
WireConnection;10472;2;10471;0
WireConnection;10473;0;10466;0
WireConnection;10474;0;10466;0
WireConnection;10475;0;10472;0
WireConnection;10475;1;10472;0
WireConnection;10476;0;10473;0
WireConnection;10476;1;10473;0
WireConnection;10477;0;10474;0
WireConnection;10477;1;10474;0
WireConnection;10478;0;10476;0
WireConnection;10478;1;10477;0
WireConnection;10480;0;10478;0
WireConnection;10480;1;10479;0
WireConnection;10481;0;10475;0
WireConnection;10481;1;10480;0
WireConnection;10482;0;10481;0
WireConnection;10483;0;10472;0
WireConnection;10483;1;10482;0
WireConnection;10485;0;10466;0
WireConnection;10485;1;10466;0
WireConnection;10486;0;10484;0
WireConnection;10486;1;10485;0
WireConnection;10487;0;10486;0
WireConnection;10487;1;10481;0
WireConnection;10488;0;10487;0
WireConnection;10489;0;10483;0
WireConnection;10489;1;10488;0
WireConnection;10491;0;10466;0
WireConnection;10491;1;10490;0
WireConnection;10495;0;10492;0
WireConnection;10496;0;10492;0
WireConnection;10497;0;10495;0
WireConnection;10497;1;10496;0
WireConnection;10498;0;10493;0
WireConnection;10498;1;10494;0
WireConnection;10498;2;10497;0
WireConnection;10499;0;10491;0
WireConnection;10500;0;10491;0
WireConnection;10501;0;10498;0
WireConnection;10501;1;10498;0
WireConnection;10502;0;10499;0
WireConnection;10502;1;10499;0
WireConnection;10503;0;10500;0
WireConnection;10503;1;10500;0
WireConnection;10504;0;10502;0
WireConnection;10504;1;10503;0
WireConnection;10506;0;10504;0
WireConnection;10506;1;10505;0
WireConnection;10507;0;10501;0
WireConnection;10507;1;10506;0
WireConnection;10508;0;10507;0
WireConnection;10509;0;10498;0
WireConnection;10509;1;10508;0
WireConnection;10511;0;10491;0
WireConnection;10511;1;10491;0
WireConnection;10512;0;10510;0
WireConnection;10512;1;10511;0
WireConnection;10513;0;10512;0
WireConnection;10513;1;10507;0
WireConnection;10514;0;10513;0
WireConnection;10515;0;10509;0
WireConnection;10515;1;10514;0
WireConnection;10517;0;10515;0
WireConnection;10517;1;10516;0
WireConnection;10518;0;10489;0
WireConnection;10518;1;10517;0
WireConnection;10519;0;10518;0
WireConnection;10520;0;10519;0
WireConnection;10520;1;10457;0
WireConnection;10521;0;14054;0
WireConnection;10521;1;10464;0
WireConnection;10523;0;10521;0
WireConnection;10523;1;10522;0
WireConnection;10525;0;10359;0
WireConnection;10525;1;10524;0
WireConnection;10526;0;10523;0
WireConnection;10526;1;10525;0
WireConnection;10530;0;10527;0
WireConnection;10531;0;10527;0
WireConnection;10532;0;10530;0
WireConnection;10532;1;10531;0
WireConnection;10533;0;10528;0
WireConnection;10533;1;10529;0
WireConnection;10533;2;10532;0
WireConnection;10534;0;10526;0
WireConnection;10535;0;10526;0
WireConnection;10536;0;10533;0
WireConnection;10536;1;10533;0
WireConnection;10537;0;10534;0
WireConnection;10537;1;10534;0
WireConnection;10538;0;10535;0
WireConnection;10538;1;10535;0
WireConnection;10539;0;10537;0
WireConnection;10539;1;10538;0
WireConnection;10541;0;10539;0
WireConnection;10541;1;10540;0
WireConnection;10542;0;10536;0
WireConnection;10542;1;10541;0
WireConnection;10543;0;10542;0
WireConnection;10544;0;10533;0
WireConnection;10544;1;10543;0
WireConnection;10546;0;10526;0
WireConnection;10546;1;10526;0
WireConnection;10547;0;10545;0
WireConnection;10547;1;10546;0
WireConnection;10548;0;10547;0
WireConnection;10548;1;10542;0
WireConnection;10549;0;10548;0
WireConnection;10550;0;10544;0
WireConnection;10550;1;10549;0
WireConnection;10551;0;10550;0
WireConnection;10551;1;10457;0
WireConnection;10554;0;10553;0
WireConnection;10560;0;10410;0
WireConnection;10560;1;10559;0
WireConnection;10563;0;10410;0
WireConnection;10563;1;10562;0
WireConnection;10565;0;10563;0
WireConnection;10565;1;10564;0
WireConnection;10567;0;10565;0
WireConnection;10567;1;10566;0
WireConnection;10568;0;10561;0
WireConnection;10568;1;10567;0
WireConnection;10569;0;10560;0
WireConnection;10569;1;10568;0
WireConnection;10574;0;10466;0
WireConnection;10574;1;10572;0
WireConnection;10574;2;10573;0
WireConnection;10575;0;13008;0
WireConnection;10575;1;13009;0
WireConnection;10575;2;10574;0
WireConnection;10579;0;10003;0
WireConnection;10579;1;10578;0
WireConnection;10580;0;10579;0
WireConnection;10580;1;10558;0
WireConnection;10582;0;10580;0
WireConnection;10582;1;10581;0
WireConnection;10583;0;10520;0
WireConnection;10583;1;10001;0
WireConnection;10584;0;10583;0
WireConnection;10584;1;10569;0
WireConnection;10585;0;10584;0
WireConnection;10591;0;10590;0
WireConnection;10591;1;10588;0
WireConnection;10594;0;10593;0
WireConnection;10594;1;10588;0
WireConnection;10595;0;10592;0
WireConnection;10595;1;10457;0
WireConnection;10595;2;10594;0
WireConnection;10597;0;10596;0
WireConnection;10597;1;10588;0
WireConnection;10598;0;10595;0
WireConnection;10598;1;10413;0
WireConnection;10598;2;10597;0
WireConnection;10600;0;10599;0
WireConnection;10600;1;10588;0
WireConnection;10601;0;10598;0
WireConnection;10601;1;10551;0
WireConnection;10601;2;10600;0
WireConnection;10602;0;10353;0
WireConnection;10602;1;10457;0
WireConnection;10604;0;10603;0
WireConnection;10604;1;10588;0
WireConnection;10605;0;10601;0
WireConnection;10605;1;10602;0
WireConnection;10605;2;10604;0
WireConnection;10607;0;10159;0
WireConnection;10607;1;10606;0
WireConnection;10609;0;10607;0
WireConnection;10609;1;10608;0
WireConnection;10611;0;10610;0
WireConnection;10611;1;10588;0
WireConnection;10612;0;10605;0
WireConnection;10612;1;10609;0
WireConnection;10612;2;10611;0
WireConnection;10614;0;10613;0
WireConnection;10614;1;10359;0
WireConnection;10616;0;10615;0
WireConnection;10616;1;10588;0
WireConnection;10617;0;10612;0
WireConnection;10617;1;10614;0
WireConnection;10617;2;10616;0
WireConnection;10619;0;10618;0
WireConnection;10619;1;10588;0
WireConnection;10620;0;10617;0
WireConnection;10620;1;10443;0
WireConnection;10620;2;10619;0
WireConnection;10623;0;10622;0
WireConnection;10623;1;10588;0
WireConnection;10624;0;10620;0
WireConnection;10624;1;10621;0
WireConnection;10624;2;10623;0
WireConnection;10626;0;10625;0
WireConnection;10626;1;10000;0
WireConnection;10628;0;10627;0
WireConnection;10628;1;10001;0
WireConnection;10630;0;10629;0
WireConnection;10630;1;10588;0
WireConnection;10631;0;10628;0
WireConnection;10631;1;10630;0
WireConnection;10632;0;10626;0
WireConnection;10632;1;10631;0
WireConnection;13005;0;13001;0
WireConnection;15000;0;10015;0
WireConnection;15000;1;10015;0
WireConnection;15002;0;15000;0
WireConnection;15002;1;15001;0
WireConnection;15003;0;15002;0
WireConnection;15004;0;10015;0
WireConnection;15004;1;15003;0
WireConnection;15007;0;14025;0
WireConnection;15007;1;15004;0
WireConnection;15008;0;14025;0
WireConnection;15008;1;14004;0
WireConnection;15010;0;15008;0
WireConnection;15010;1;15009;0
WireConnection;15011;0;15007;0
WireConnection;15011;1;15010;0
WireConnection;15015;0;15005;0
WireConnection;15015;1;15013;0
WireConnection;15015;2;15014;0
WireConnection;15016;0;15012;0
WireConnection;15016;1;15015;0
WireConnection;15020;0;15006;0
WireConnection;15020;1;15018;0
WireConnection;15020;2;15019;0
WireConnection;15021;0;15017;0
WireConnection;15021;1;15020;0
WireConnection;15022;0;15011;0
WireConnection;15022;1;15016;0
WireConnection;15022;2;15021;0
WireConnection;15023;0;14025;0
WireConnection;15023;1;14009;0
WireConnection;15026;0;15023;0
WireConnection;15026;1;15024;0
WireConnection;15026;2;15025;0
WireConnection;15028;0;15026;0
WireConnection;15028;1;15026;0
WireConnection;15029;0;15027;0
WireConnection;15029;1;15028;0
WireConnection;15031;0;15029;0
WireConnection;15031;1;15030;0
WireConnection;15032;0;15031;0
WireConnection;15033;0;15022;0
WireConnection;15034;0;14004;0
WireConnection;15034;1;15033;0
WireConnection;15035;0;15022;0
WireConnection;15036;0;15004;0
WireConnection;15036;1;15035;0
WireConnection;15037;0;15034;0
WireConnection;15037;1;15036;0
WireConnection;15038;0;15037;0
WireConnection;15038;1;15032;0
WireConnection;15039;0;14009;0
WireConnection;15039;1;15026;0
WireConnection;15040;0;15038;0
WireConnection;15040;1;15039;0
WireConnection;15041;0;15040;0
WireConnection;15041;1;15040;0
WireConnection;15043;0;15041;0
WireConnection;15043;1;15042;0
WireConnection;15044;0;15043;0
WireConnection;15046;0;14015;0
WireConnection;15046;1;14036;0
WireConnection;15047;0;15046;0
WireConnection;15047;1;15046;0
WireConnection;15049;0;15047;0
WireConnection;15049;1;15048;0
WireConnection;15050;0;15049;0
WireConnection;15051;0;15046;0
WireConnection;15051;1;15050;0
WireConnection;15053;0;15046;0
WireConnection;15053;1;15046;0
WireConnection;15054;0;15052;0
WireConnection;15054;1;15053;0
WireConnection;15055;0;14036;0
WireConnection;15055;1;15051;0
WireConnection;15055;2;15054;0
WireConnection;15056;0;14030;0
WireConnection;15056;1;15055;0
WireConnection;15057;0;14030;0
WireConnection;15057;1;15056;0
WireConnection;15058;0;15055;0
WireConnection;15058;1;15057;0
WireConnection;15059;0;15058;0
WireConnection;15059;1;15058;0
WireConnection;15061;0;15059;0
WireConnection;15061;1;15060;0
WireConnection;15062;0;15061;0
WireConnection;15063;0;15058;0
WireConnection;15063;1;15062;0
WireConnection;15064;0;10058;0
WireConnection;15064;1;10058;0
WireConnection;15066;0;15064;0
WireConnection;15066;1;15065;0
WireConnection;15067;0;15066;0
WireConnection;15068;0;10058;0
WireConnection;15068;1;15067;0
WireConnection;15069;0;14030;0
WireConnection;15069;1;15068;0
WireConnection;15070;0;14030;0
WireConnection;15070;1;15069;0
WireConnection;15071;0;15068;0
WireConnection;15071;1;15070;0
WireConnection;15072;0;15071;0
WireConnection;15072;1;15071;0
WireConnection;15074;0;15072;0
WireConnection;15074;1;15073;0
WireConnection;15075;0;15074;0
WireConnection;15076;0;15071;0
WireConnection;15076;1;15075;0
WireConnection;15077;0;15076;0
WireConnection;15077;1;15063;0
WireConnection;15078;0;15077;0
WireConnection;15080;0;15056;0
WireConnection;15080;1;15056;0
WireConnection;15081;0;15079;0
WireConnection;15081;1;15080;0
WireConnection;15082;0;15081;0
WireConnection;15083;0;15082;0
WireConnection;15084;0;15078;0
WireConnection;15084;1;15083;0
WireConnection;15086;0;15084;0
WireConnection;15086;1;15085;0
WireConnection;13004;0;13000;0
WireConnection;13006;0;13002;0
WireConnection;13007;0;13003;0
WireConnection;13009;1;13005;0
WireConnection;13009;2;13007;0
WireConnection;13008;1;13004;0
WireConnection;13008;2;13006;0
WireConnection;10578;1;10575;0
WireConnection;10578;2;10577;0
WireConnection;10633;0;10552;0
WireConnection;10633;1;10624;0
WireConnection;10633;2;10632;0
WireConnection;15090;0;10633;0
WireConnection;10557;0;10556;0
WireConnection;10556;0;10551;0
WireConnection;10556;1;10555;0
WireConnection;10558;0;10552;0
WireConnection;10558;1;10554;0
WireConnection;10558;2;10557;0
WireConnection;10586;0;10582;0
WireConnection;10586;1;10585;0
WireConnection;10587;0;10558;0
WireConnection;10587;1;10586;0
WireConnection;10592;0;10587;0
WireConnection;10592;1;10589;0
WireConnection;10592;2;10591;0
WireConnection;10589;0;10579;0
WireConnection;10589;1;10520;0
WireConnection;10552;0;15098;0
WireConnection;14000;0;10013;0
WireConnection;14000;1;10013;0
WireConnection;14002;0;14000;0
WireConnection;14002;1;14001;0
WireConnection;14003;0;14002;0
WireConnection;14004;0;10013;0
WireConnection;14004;1;14003;0
WireConnection;14005;0;10022;0
WireConnection;14005;1;10022;0
WireConnection;14007;0;14005;0
WireConnection;14007;1;14006;0
WireConnection;14008;0;14007;0
WireConnection;14009;0;10022;0
WireConnection;14009;1;14008;0
WireConnection;14010;0;10408;0
WireConnection;14011;0;14010;0
WireConnection;14011;1;14010;0
WireConnection;14013;0;14011;0
WireConnection;14013;1;14012;0
WireConnection;14014;0;14013;0
WireConnection;14015;0;14010;0
WireConnection;14015;1;14014;0
WireConnection;14016;0;14015;0
WireConnection;14016;1;14004;0
WireConnection;14017;0;14016;0
WireConnection;14017;1;14016;0
WireConnection;14019;0;14017;0
WireConnection;14019;1;14018;0
WireConnection;14020;0;14019;0
WireConnection;14021;0;14016;0
WireConnection;14021;1;14020;0
WireConnection;14023;0;14016;0
WireConnection;14023;1;14016;0
WireConnection;14024;0;14022;0
WireConnection;14024;1;14023;0
WireConnection;14025;0;14004;0
WireConnection;14025;1;14021;0
WireConnection;14025;2;14024;0
WireConnection;14026;0;10159;0
WireConnection;14026;1;10159;0
WireConnection;14028;0;14026;0
WireConnection;14028;1;14027;0
WireConnection;14029;0;14028;0
WireConnection;14032;0;10011;0
WireConnection;14032;1;10011;0
WireConnection;14034;0;14032;0
WireConnection;14034;1;14033;0
WireConnection;14035;0;14034;0
WireConnection;14036;0;10011;0
WireConnection;14036;1;14035;0
WireConnection;14037;0;14036;0
WireConnection;14037;1;14009;0
WireConnection;14040;0;14037;0
WireConnection;14040;1;14038;0
WireConnection;14040;2;14039;0
WireConnection;14042;0;14040;0
WireConnection;14043;0;14041;0
WireConnection;14043;1;14042;0
WireConnection;14044;0;14043;0
WireConnection;14049;0;14046;0
WireConnection;14049;1;14048;0
WireConnection;14050;0;14047;0
WireConnection;14050;1;14049;0
WireConnection;14052;0;14045;0
WireConnection;14052;1;14051;0
WireConnection;14053;0;14044;0
WireConnection;14053;1;14050;0
WireConnection;14053;2;14052;0
WireConnection;14054;0;14031;0
WireConnection;14054;1;14053;0
WireConnection;15045;0;15040;0
WireConnection;15045;1;15044;0
WireConnection;14031;0;14030;0
WireConnection;14031;1;15045;0
WireConnection;14030;0;10159;0
WireConnection;14030;1;14029;0
WireConnection;10463;0;10159;0
WireConnection;10463;1;10462;0
WireConnection;10006;0;15104;0
WireConnection;10008;0;15104;0
WireConnection;10010;0;15104;0
WireConnection;10014;0;15104;0
WireConnection;10016;0;15104;0
WireConnection;10026;0;15104;0
WireConnection;10041;0;15102;0
WireConnection;10012;0;15104;0
WireConnection;10161;0;10160;0
WireConnection;10161;1;15105;0
WireConnection;10108;0;15105;0
WireConnection;10104;0;15105;0
WireConnection;10409;0;15106;0
WireConnection;10408;0;15106;0
WireConnection;10411;0;15106;0
WireConnection;10416;0;15106;0
WireConnection;10430;0;15126;0
WireConnection;10434;0;15137;0
WireConnection;113;0;112;0
WireConnection;113;1;15108;0
WireConnection;113;2;2102;0
WireConnection;1004;0;113;0
WireConnection;15096;0;2020;0
WireConnection;9002;0;15097;0
WireConnection;9002;1;9001;0
WireConnection;1;0;3537;0
WireConnection;1;2;15091;0
WireConnection;1;9;3537;0
WireConnection;1;4;3537;0
WireConnection;1;5;3537;0
WireConnection;1;6;15089;0
ASEEND*/
//CHKSM=CD4E05778AF8F8BDA87AE444022909049F942977