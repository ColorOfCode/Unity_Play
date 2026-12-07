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
		_Q2_112("图像纹理.009 / UV Channel", Float) = 0
		_Q2_116("Color Ramp / Position 0", Float) = 0.01
		_Q2_117("Color Ramp / Color 0", Color) = (0,0,0,1)
		_Q2_118("Color Ramp / Position 1", Float) = 0.99
		_Q2_119("Color Ramp / Color 1", Color) = (1,1,1,1)
		_Q2_122("Color Ramp.002 / Position 0", Float) = 0.01
		_Q2_123("Color Ramp.002 / Color 0", Color) = (1,1,1,1)
		_Q2_124("Color Ramp.002 / Position 1", Float) = 0.99
		_Q2_125("Color Ramp.002 / Color 1", Color) = (0,0,0,1)
		_Q2_127("图像纹理.005 / UV Channel", Float) = 0
		_Q2_130("Group / Strength", Float) = 0.75
		_Q2_132("Specular BSDF / Base Color", Color) = (0,0,0,1)
		_Q2_133("Specular BSDF / Specular", Color) = (0.25,0.25,0.25,1)
		_Q2_134("Specular BSDF / Emissive Color", Color) = (0,0,0,1)
		_Q2_135("Specular BSDF / Transparency", Float) = 0
		_Q2_136("Specular BSDF / Clear Coat", Float) = 0
		_Q2_137("Specular BSDF / Clear Coat Roughness", Float) = 0
		_Q2_138("Specular BSDF / Clear Coat Normal", Color) = (0,0,0,1)
		_Q2_140("Color Ramp.003 / Position 0", Float) = 0.05
		_Q2_141("Color Ramp.003 / Color 0", Color) = (0,0,0,1)
		_Q2_142("Color Ramp.003 / Position 1", Float) = 0.55
		_Q2_143("Color Ramp.003 / Color 1", Color) = (1,1,1,1)
		_Q2_145("Mix / Factor", Float) = 1
		_Q2_148("Color Ramp.001 / Position 0", Float) = 0.01
		_Q2_149("Color Ramp.001 / Color 0", Color) = (0,0,0,1)
		_Q2_150("Color Ramp.001 / Position 1", Float) = 0.99
		_Q2_151("Color Ramp.001 / Color 1", Color) = (1,1,1,1)
		_Q2_153("Mix.001 / Factor", Float) = 1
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
		_Q2_180("Hue/Saturation/Value / Hue", Float) = 0.5
		_Q2_181("Hue/Saturation/Value / Saturation", Float) = 1.5
		_Q2_182("Hue/Saturation/Value / Value", Float) = 1.5
		_Q2_183("Hue/Saturation/Value / Factor", Float) = 1
		_Q2_185("Brightness/Contrast / Brightness", Float) = 3
		_Q2_186("Brightness/Contrast / Contrast", Float) = 1.5
		_Q2_191("Combine Color / Blue", Float) = 1
		_Q2_193("Mix.003 / Factor", Float) = 1
		_Q2_LightingScale("Eevee Diffuse Light Calibration", Float) = 1
		_Q2_SpecularScale("Eevee Direct Specular Calibration", Float) = 8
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
		_HairHighlightStrength("Highlight Strength (0 = Original)", Range( 0 , 10)) = 1.83
		[ToggleUI]_HairHighlightEnabled("Enable Extra Anisotropic Highlight", Float) = 1
		_HairStrandTiling("Noise Tiling XY", Vector) = (100,2,0,0)
		_HairHighlightDebug("Hair Debug View", Float) = 0
		[ToggleUI]_Q2_OriginalHighlightEnabled("Enable Original Blender Highlight", Float) = 1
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
			float4 _Q2_132;
			float4 _Q2_123;
			float4 _Q2_119;
			float4 _Q2_117;
			float4 _Q2_106;
			float4 _Q2_125;
			float4 _Q2_133;
			float4 _HairStrandTiling;
			float4 _Q2_165;
			float4 _Q2_134;
			float4 _HairCenterOffset;
			float4 _Q2_143;
			float4 _Q2_SourceWorld;
			float4 _Q2_138;
			float4 _HairFringeColorA;
			float4 _Q2_108;
			float4 _Q2_151;
			float4 _Q2_149;
			float4 _HairHighlightColor;
			float4 _HairUndercoatColor;
			float4 _HairFringeColorB;
			float4 _Q2_141;
			float4 _Q2_161;
			float4 _Q2_163;
			float4 _Q2_155;
			float _HairUndercoatWidth;
			float _HairUVFlowAxis;
			float _Q2_107;
			float _Q2_105;
			float _HairRadialNormalBlend;
			float _Q2_101;
			float _HairDetailNormalStrength;
			float _HairStrandUV;
			float _HairViewOffsetDown;
			float _HairLightTiltLeftMax;
			float _HairHighlightStrength;
			float _HairSecondaryStrength;
			float _HairSecondaryOffset;
			float _HairSecondaryWidth;
			float _HairHighlightWidth;
			float _HairChromaticTint;
			float _HairFringeStrengthB;
			float _HairFringeStrengthA;
			float _HairUVFlowStrength;
			float _HairUndercoatStrength;
			float _HairDiffuseNormalInfluence;
			float _HairBandViewFalloff;
			float _HairStrandNoise;
			float _HairNoiseUV;
			float _HairUndercoatOffset;
			float _HairHighlightShift;
			float _HairViewOffsetUp;
			float _HairLightTiltRightMax;
			float _HairHighlightDarkInfluence;
			float _Q2_193;
			float _Q2_142;
			float _Q2_OriginalHighlightEnabled;
			float _Q2_164;
			float _Q2_162;
			float _Q2_160;
			float _Q2_LightingScale;
			float _Q2_SceneEnvironment;
			float _Q2_130;
			float _Q2_127;
			float _Q2_180;
			float _Q2_177;
			float _Q2_175;
			float _Q2_174;
			float _Q2_172;
			float _Q2_171;
			float _Q2_170;
			float _Q2_169;
			float _Q2_167;
			float _Q2_176;
			float _Q2_181;
			float _Q2_182;
			float _Q2_183;
			float _Q2_153;
			float _Q2_150;
			float _Q2_148;
			float _Q2_145;
			float _HairHighlightDebug;
			float _Q2_140;
			float _Q2_136;
			float _Q2_137;
			float _Q2_135;
			float _Q2_SpecularScale;
			float _Q2_124;
			float _Q2_122;
			float _Q2_118;
			float _Q2_116;
			float _Q2_112;
			float _Q2_185;
			float _Q2_186;
			float _Q2_191;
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

			TEXTURE2D(_Tex0);
			TEXTURE2D(_Tex1);
			TEXTURE2D(_Tex2);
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
			
			float4 HM_Cubic113( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex2,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex2_TexelSize);
			}
			
			float4 URP_Surface_geoN3209( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3225( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_MainLight_Direction3223( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_Additional_Diffuse3227( float4 I0 )
			{
				return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0);
			}
			
			float4 URP_SphericalHarmonics3229( float4 I0 )
			{
				return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0);
			}
			
			float4 URP_Surface_V3255( float In0 )
			{
				return float4(Q2Ctx.V,0);
			}
			
			float4 URP_MainLight_Direction3257( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3259( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_Additional_Specular_Loop3323( float4 I0, float4 I1, float4 I2 )
			{
				return float4(Q2AdditionalSpecular(Q2Ctx,I0.xyz,I1.x,I2.xyz),0);
			}
			
			float4 URP_Reflection_Probe3328( float4 I0, float4 I1 )
			{
				return float4(GlossyEnvironmentReflection(I0.xyz,Q2Ctx.posWS,I1.x,Q2Ctx.ao),0);
			}
			
			float4 URP_Surface_V3367( float In0 )
			{
				return float4(Q2Ctx.V,0);
			}
			
			float4 URP_MainLight_Direction3369( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_MainLight_Radiance3371( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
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
				float4 I1168 = localSurface_Inputs2000;
				TEXTURE2D(I2168) = _Tex0;
				float4 localDiffuse_Texture_Linear168 = Diffuse_Texture_Linear168( I0168 , I1168 , I2168 );
				float3 hsvTorgb3022 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3036 = HSVToRGB( float3(frac( ( ( (hsvTorgb3022).x + (_Q2_169).x ) - 0.5 ) ),saturate( ( (hsvTorgb3022).y * (_Q2_170).x ) ),( (hsvTorgb3022).z * (_Q2_171).x )) );
				float3 lerpResult3039 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3036 , (_Q2_172).x);
				float4 appendResult3041 = (float4(lerpResult3039 , (localDiffuse_Texture_Linear168).w));
				float3 hsvTorgb3043 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3057 = HSVToRGB( float3(frac( ( ( (hsvTorgb3043).x + (_Q2_174).x ) - 0.5 ) ),saturate( ( (hsvTorgb3043).y * (_Q2_175).x ) ),( (hsvTorgb3043).z * (_Q2_176).x )) );
				float3 lerpResult3060 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3057 , (_Q2_177).x);
				float4 appendResult3062 = (float4(lerpResult3060 , (localDiffuse_Texture_Linear168).w));
				float4 temp_cast_13 = (_Q2_127).xxxx;
				float4 I0128 = temp_cast_13;
				float4 I1128 = localSurface_Inputs2000;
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
				float In03089 = appendResult3088.x;
				float4 localURP_Surface_geoN3089 = URP_Surface_geoN3089( In03089 );
				float3 temp_output_3091_0 = (appendResult3088).xyz;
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
				float3 hsvTorgb3127 = RGBToHSV( (appendResult3125).xyz );
				float4 appendResult3129 = (float4(hsvTorgb3127 , (appendResult3125).w));
				float dotResult3133 = dot( ((appendResult3129).zzzz).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3143 = lerp( _Q2_161 , _Q2_163 , saturate( ( ( dotResult3133 - (_Q2_160).x ) / max( ( (_Q2_162).x - (_Q2_160).x ) , 1E-07 ) ) ));
				float4 lerpResult3153 = lerp( lerpResult3143 , _Q2_165 , saturate( ( ( dotResult3133 - (_Q2_162).x ) / max( ( (_Q2_164).x - (_Q2_162).x ) , 1E-07 ) ) ));
				float dotResult3156 = dot( (lerpResult3153).rgb , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3158 = lerp( appendResult3041 , appendResult3062 , saturate( dotResult3156 ));
				float3 hsvTorgb3160 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3174 = HSVToRGB( float3(frac( ( ( (hsvTorgb3160).x + (_Q2_180).x ) - 0.5 ) ),saturate( ( (hsvTorgb3160).y * (_Q2_181).x ) ),( (hsvTorgb3160).z * (_Q2_182).x )) );
				float3 lerpResult3177 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3174 , (_Q2_183).x);
				float4 appendResult3179 = (float4(lerpResult3177 , (localDiffuse_Texture_Linear168).w));
				float4 appendResult3194 = (float4(max( float3(0,0,0) , ( ( (appendResult3179).xyz * ( 1.0 + (_Q2_186).x ) ) + ( (_Q2_185).x - ( (_Q2_186).x * 0.5 ) ) ) ) , (appendResult3179).w));
				float4 temp_cast_22 = (_Q2_112).xxxx;
				float4 I0113 = temp_cast_22;
				float4 I1113 = localSurface_Inputs2000;
				TEXTURE2D(I2113) = _Tex2;
				float4 localHM_Cubic113 = HM_Cubic113( I0113 , I1113 , I2113 );
				float dotResult3198 = dot( ((localHM_Cubic113).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3208 = lerp( _Q2_117 , _Q2_119 , saturate( ( ( dotResult3198 - (_Q2_116).x ) / max( ( (_Q2_118).x - (_Q2_116).x ) , 1E-07 ) ) ));
				float In03209 = appendResult3088.x;
				float4 localURP_Surface_geoN3209 = URP_Surface_geoN3209( In03209 );
				float3 temp_output_3211_0 = (appendResult3088).xyz;
				float dotResult3215 = dot( temp_output_3211_0 , temp_output_3211_0 );
				float dotResult3213 = dot( temp_output_3211_0 , temp_output_3211_0 );
				float3 lerpResult3220 = lerp( (localURP_Surface_geoN3209).xyz , ( temp_output_3211_0 / sqrt( max( dotResult3215 , 1E-12 ) ) ) , step( 1E-08 , dotResult3213 ));
				float4 I03225 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3225 = URP_MainLight_Shadowed_Radiance3225( I03225 );
				float4 I03223 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Direction3223 = URP_MainLight_Direction3223( I03223 );
				float dotResult3231 = dot( lerpResult3220 , (localURP_MainLight_Direction3223).xyz );
				float4 I03227 = float4( lerpResult3220 , 0.0 );
				float4 localURP_Additional_Diffuse3227 = URP_Additional_Diffuse3227( I03227 );
				float3 temp_output_3222_0 = (_Q2_SourceWorld).rgb;
				float4 I03229 = float4( lerpResult3220 , 0.0 );
				float4 localURP_SphericalHarmonics3229 = URP_SphericalHarmonics3229( I03229 );
				float temp_output_3221_0 = (_Q2_SceneEnvironment).x;
				float3 lerpResult3236 = lerp( temp_output_3222_0 , (localURP_SphericalHarmonics3229).xyz , saturate( temp_output_3221_0 ));
				float dotResult3241 = dot( ((localHM_Cubic113).yyyy).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3251 = lerp( _Q2_123 , _Q2_125 , saturate( ( ( dotResult3241 - (_Q2_122).x ) / max( ( (_Q2_124).x - (_Q2_122).x ) , 1E-07 ) ) ));
				float temp_output_3252_0 = (lerpResult3251).r;
				float temp_output_3279_0 = max( 0.003 , ( temp_output_3252_0 * temp_output_3252_0 ) );
				float temp_output_3280_0 = ( temp_output_3279_0 * temp_output_3279_0 );
				float In03255 = lerpResult3220.x;
				float4 localURP_Surface_V3255 = URP_Surface_V3255( In03255 );
				float3 temp_output_3256_0 = (localURP_Surface_V3255).xyz;
				float4 I03257 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Direction3257 = URP_MainLight_Direction3257( I03257 );
				float3 temp_output_3258_0 = (localURP_MainLight_Direction3257).xyz;
				float3 temp_output_3261_0 = ( temp_output_3256_0 + temp_output_3258_0 );
				float dotResult3262 = dot( temp_output_3261_0 , temp_output_3261_0 );
				float3 temp_output_3266_0 = ( temp_output_3261_0 / sqrt( max( dotResult3262 , 1E-12 ) ) );
				float dotResult3273 = dot( lerpResult3220 , temp_output_3266_0 );
				float temp_output_3274_0 = saturate( dotResult3273 );
				float temp_output_3286_0 = ( ( ( temp_output_3274_0 * temp_output_3274_0 ) * ( temp_output_3280_0 - 1.0 ) ) + 1.0 );
				float dotResult3271 = dot( lerpResult3220 , temp_output_3258_0 );
				float temp_output_3272_0 = saturate( dotResult3271 );
				float dotResult3268 = dot( lerpResult3220 , temp_output_3256_0 );
				float temp_output_3270_0 = max( 0.001 , abs( dotResult3268 ) );
				float3 temp_output_3253_0 = (_Q2_133).rgb;
				float dotResult3275 = dot( temp_output_3256_0 , temp_output_3266_0 );
				float temp_output_3311_0 = ( 1.0 - saturate( dotResult3275 ) );
				float temp_output_3312_0 = ( temp_output_3311_0 * temp_output_3311_0 );
				float4 I03259 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3259 = URP_MainLight_Shadowed_Radiance3259( I03259 );
				float4 I03323 = float4( lerpResult3220 , 0.0 );
				float4 temp_cast_32 = (temp_output_3252_0).xxxx;
				float4 I13323 = temp_cast_32;
				float4 I23323 = float4( temp_output_3253_0 , 0.0 );
				float4 localURP_Additional_Specular_Loop3323 = URP_Additional_Specular_Loop3323( I03323 , I13323 , I23323 );
				float dotResult3331 = dot( lerpResult3220 , temp_output_3256_0 );
				float temp_output_3333_0 = ( 1.0 - saturate( dotResult3331 ) );
				float temp_output_3334_0 = ( temp_output_3333_0 * temp_output_3333_0 );
				float3 temp_output_3338_0 = ( temp_output_3253_0 + ( ( 1.0 - temp_output_3253_0 ) * ( ( temp_output_3334_0 * temp_output_3334_0 ) * temp_output_3333_0 ) ) );
				float4 I03328 = float4( reflect( ( temp_output_3256_0 * -1.0 ) , lerpResult3220 ) , 0.0 );
				float4 temp_cast_35 = (temp_output_3252_0).xxxx;
				float4 I13328 = temp_cast_35;
				float4 localURP_Reflection_Probe3328 = URP_Reflection_Probe3328( I03328 , I13328 );
				float3 lerpResult3346 = lerp( ( temp_output_3222_0 * temp_output_3338_0 ) , ( (localURP_Reflection_Probe3328).xyz * temp_output_3338_0 ) , saturate( temp_output_3221_0 ));
				float temp_output_3350_0 = saturate( ( 1.0 - (_Q2_135).x ) );
				float temp_output_3373_0 = (_Q2_137).x;
				float temp_output_3393_0 = max( 0.003 , ( temp_output_3373_0 * temp_output_3373_0 ) );
				float temp_output_3394_0 = ( temp_output_3393_0 * temp_output_3393_0 );
				float3 temp_output_3357_0 = (_Q2_138).rgb;
				float dotResult3361 = dot( temp_output_3357_0 , temp_output_3357_0 );
				float dotResult3359 = dot( temp_output_3357_0 , temp_output_3357_0 );
				float3 lerpResult3366 = lerp( lerpResult3220 , ( temp_output_3357_0 / sqrt( max( dotResult3361 , 1E-12 ) ) ) , step( 1E-08 , dotResult3359 ));
				float In03367 = appendResult3088.x;
				float4 localURP_Surface_V3367 = URP_Surface_V3367( In03367 );
				float3 temp_output_3368_0 = (localURP_Surface_V3367).xyz;
				float4 I03369 = appendResult3088;
				float4 localURP_MainLight_Direction3369 = URP_MainLight_Direction3369( I03369 );
				float3 temp_output_3370_0 = (localURP_MainLight_Direction3369).xyz;
				float3 temp_output_3375_0 = ( temp_output_3368_0 + temp_output_3370_0 );
				float dotResult3376 = dot( temp_output_3375_0 , temp_output_3375_0 );
				float3 temp_output_3380_0 = ( temp_output_3375_0 / sqrt( max( dotResult3376 , 1E-12 ) ) );
				float dotResult3387 = dot( lerpResult3366 , temp_output_3380_0 );
				float temp_output_3388_0 = saturate( dotResult3387 );
				float temp_output_3400_0 = ( ( ( temp_output_3388_0 * temp_output_3388_0 ) * ( temp_output_3394_0 - 1.0 ) ) + 1.0 );
				float dotResult3385 = dot( lerpResult3366 , temp_output_3370_0 );
				float temp_output_3386_0 = saturate( dotResult3385 );
				float dotResult3382 = dot( lerpResult3366 , temp_output_3368_0 );
				float temp_output_3384_0 = max( 0.001 , abs( dotResult3382 ) );
				float3 _Vector7 = float3(0.04,0.04,0.04);
				float dotResult3389 = dot( temp_output_3368_0 , temp_output_3380_0 );
				float temp_output_3425_0 = ( 1.0 - saturate( dotResult3389 ) );
				float temp_output_3426_0 = ( temp_output_3425_0 * temp_output_3425_0 );
				float4 I03371 = appendResult3088;
				float4 localURP_MainLight_Radiance3371 = URP_MainLight_Radiance3371( I03371 );
				float4 appendResult3440 = (float4(( ( ( ( ( (_Q2_132).rgb * ( ( ( (localURP_MainLight_Shadowed_Radiance3225).xyz * saturate( dotResult3231 ) ) + (localURP_Additional_Diffuse3227).xyz ) + lerpResult3236 ) ) + ( ( ( ( ( min( ( ( ( temp_output_3280_0 / ( ( 3.141593 * ( temp_output_3286_0 * temp_output_3286_0 ) ) + 1E-07 ) ) * ( 0.5 / max( ( ( temp_output_3272_0 * sqrt( ( ( ( temp_output_3270_0 * temp_output_3270_0 ) * ( 1.0 - temp_output_3280_0 ) ) + temp_output_3280_0 ) ) ) + ( temp_output_3270_0 * sqrt( ( ( ( temp_output_3272_0 * temp_output_3272_0 ) * ( 1.0 - temp_output_3280_0 ) ) + temp_output_3280_0 ) ) ) ) , 1E-05 ) ) ) * temp_output_3272_0 ) , 20.0 ) * ( temp_output_3253_0 + ( ( 1.0 - temp_output_3253_0 ) * ( ( temp_output_3312_0 * temp_output_3312_0 ) * temp_output_3311_0 ) ) ) ) * (localURP_MainLight_Shadowed_Radiance3259).xyz ) + (localURP_Additional_Specular_Loop3323).xyz ) * max( 0.0 , (_Q2_SpecularScale).x ) ) + lerpResult3346 ) ) + (_Q2_134).rgb ) * temp_output_3350_0 ) + ( ( ( min( ( ( ( temp_output_3394_0 / ( ( 3.141593 * ( temp_output_3400_0 * temp_output_3400_0 ) ) + 1E-07 ) ) * ( 0.5 / max( ( ( temp_output_3386_0 * sqrt( ( ( ( temp_output_3384_0 * temp_output_3384_0 ) * ( 1.0 - temp_output_3394_0 ) ) + temp_output_3394_0 ) ) ) + ( temp_output_3384_0 * sqrt( ( ( ( temp_output_3386_0 * temp_output_3386_0 ) * ( 1.0 - temp_output_3394_0 ) ) + temp_output_3394_0 ) ) ) ) , 1E-05 ) ) ) * temp_output_3386_0 ) , 20.0 ) * ( _Vector7 + ( ( 1.0 - _Vector7 ) * ( ( temp_output_3426_0 * temp_output_3426_0 ) * temp_output_3425_0 ) ) ) ) * (localURP_MainLight_Radiance3371).xyz ) * (_Q2_136).x ) ) , temp_output_3350_0));
				float dotResult3443 = dot( (appendResult3440).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3453 = lerp( _Q2_141 , _Q2_143 , saturate( ( ( dotResult3443 - (_Q2_140).x ) / max( ( (_Q2_142).x - (_Q2_140).x ) , 1E-07 ) ) ));
				float dotResult3456 = dot( (_Q2_145).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3461 = lerp( float3(1,1,1) , (lerpResult3453).rgb , saturate( dotResult3456 ));
				float4 appendResult3464 = (float4(( (lerpResult3208).rgb * lerpResult3461 ) , (lerpResult3208).a));
				float dotResult3468 = dot( ((localHM_Cubic113).zzzz).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3478 = lerp( _Q2_149 , _Q2_151 , saturate( ( ( dotResult3468 - (_Q2_148).x ) / max( ( (_Q2_150).x - (_Q2_148).x ) , 1E-07 ) ) ));
				float dotResult3481 = dot( (_Q2_153).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3486 = lerp( float3(1,1,1) , (lerpResult3478).rgb , saturate( dotResult3481 ));
				float4 appendResult3489 = (float4(( (appendResult3464).xyz * lerpResult3486 ) , (appendResult3464).w));
				float dotResult3492 = dot( (appendResult3489).xyz , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3498 = lerp( (lerpResult3158).xyz , max( (lerpResult3158).xyz , (appendResult3194).xyz ) , ( saturate( dotResult3492 ) * _Q2_OriginalHighlightEnabled ));
				float4 appendResult3500 = (float4(lerpResult3498 , (lerpResult3158).w));
				float3 hsvTorgb3506 = HSVToRGB( float3(((appendResult3129).xxxx).x,((appendResult3129).yyyy).x,(_Q2_191).x) );
				float4 appendResult3508 = (float4(hsvTorgb3506 , 1.0));
				float dotResult3511 = dot( (_Q2_193).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3516 = lerp( float3(1,1,1) , (appendResult3508).xyz , saturate( dotResult3511 ));
				float4 appendResult3519 = (float4(( (appendResult3500).xyz * lerpResult3516 ) , (appendResult3500).w));
				float4 temp_cast_37 = (_Q2_101).xxxx;
				float4 I0102 = temp_cast_37;
				float4 I1102 = localSurface_Inputs2000;
				TEXTURE2D(I2102) = _Tex3;
				float4 localFTM_Cubic102 = FTM_Cubic102( I0102 , I1102 , I2102 );
				float dotResult3003 = dot( ((localFTM_Cubic102).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3013 = lerp( _Q2_106 , _Q2_108 , saturate( ( ( dotResult3003 - (_Q2_105).x ) / max( ( (_Q2_107).x - (_Q2_105).x ) , 1E-07 ) ) ));
				float dotResult3016 = dot( (lerpResult3013).rgb , float3(0.2126,0.7152,0.0722) );
				float temp_output_3017_0 = saturate( dotResult3016 );
				float3 lerpResult3528 = lerp( ( (appendResult3020).xyz * (appendResult3020).w ) , (appendResult3519).xyz , temp_output_3017_0);
				float dotResult3522 = dot( (appendResult3020).xyz , float3(0.2126,0.7152,0.0722) );
				float4 appendResult3535 = (float4(lerpResult3528 , ( 1.0 - ( ( ( 1.0 - temp_output_3017_0 ) * ( 1.0 - (appendResult3020).w ) ) * saturate( dotResult3522 ) ) )));
				float4 I02020 = appendResult3535;
				float4 localURP_Exact_Screen_UV2030 = ( float4(GetNormalizedScreenSpaceUV(input.positionCS),0,0) );
				float4 I12020 = localURP_Exact_Screen_UV2030;
				float4 localPreserve_Current_RGBA2020 = Preserve_Current_RGBA2020( I02020 , I12020 );
				float3 temp_output_10552_0 = (( localPreserve_Current_RGBA2020 * 1.0 )).xyz;
				float lerpResult10533 = lerp( 0.001 , 0.6 , ( saturate( _HairUndercoatWidth ) * saturate( _HairUndercoatWidth ) ));
				float4 I010012 = localSurface_Inputs2000;
				float4 localHeadForwardbinding10012 = HeadForwardbinding10012( I010012 );
				float3 temp_output_10013_0 = (localHeadForwardbinding10012).xyz;
				float4 I010014 = localSurface_Inputs2000;
				float4 localHeadRightbinding10014 = HeadRightbinding10014( I010014 );
				float3 temp_output_10015_0 = (localHeadRightbinding10014).xyz;
				float3 temp_output_10017_0 = cross( temp_output_10013_0 , temp_output_10015_0 );
				float dotResult10018 = dot( temp_output_10017_0 , temp_output_10017_0 );
				float3 temp_output_10022_0 = ( temp_output_10017_0 / sqrt( max( dotResult10018 , 1E-12 ) ) );
				float4 I010006 = localSurface_Inputs2000;
				float4 localURPposWS10006 = URPposWS10006( I010006 );
				float3 temp_output_10007_0 = (localURPposWS10006).xyz;
				float4 I010026 = localSurface_Inputs2000;
				float4 localMeshboundscenter10026 = Meshboundscenter10026( I010026 );
				float3 temp_output_10027_0 = (localMeshboundscenter10026).xyz;
				float4 I010016 = localSurface_Inputs2000;
				float4 localHeadOriginbinding10016 = HeadOriginbinding10016( I010016 );
				float temp_output_10023_0 = (localHeadOriginbinding10016).w;
				float temp_output_10025_0 = step( 1E-12 , temp_output_10023_0 );
				float3 lerpResult10040 = lerp( temp_output_10027_0 , ( (localHeadOriginbinding10016).xyz + ( temp_output_10023_0 * ( ( ( temp_output_10015_0 * (_HairCenterOffset).x ) + ( temp_output_10022_0 * (_HairCenterOffset).y ) ) + ( temp_output_10013_0 * (_HairCenterOffset).z ) ) ) ) , temp_output_10025_0);
				float3 temp_output_10042_0 = ( temp_output_10007_0 - lerpResult10040 );
				float dotResult10043 = dot( temp_output_10042_0 , temp_output_10042_0 );
				float4 I010008 = localSurface_Inputs2000;
				float4 localURPN10008 = URPN10008( I010008 );
				float3 temp_output_10009_0 = (localURPN10008).xyz;
				float3 lerpResult10049 = lerp( ( temp_output_10042_0 / sqrt( max( dotResult10043 , 1E-12 ) ) ) , temp_output_10009_0 , _HairRadialNormalBlend);
				float3 temp_output_10041_0 = (appendResult3088).xyz;
				float3 temp_output_10053_0 = ( lerpResult10049 + ( ( temp_output_10041_0 - temp_output_10009_0 ) * _HairDetailNormalStrength ) );
				float dotResult10054 = dot( temp_output_10053_0 , temp_output_10053_0 );
				float3 temp_output_10058_0 = ( temp_output_10053_0 / sqrt( max( dotResult10054 , 1E-12 ) ) );
				float dotResult10059 = dot( temp_output_10022_0 , temp_output_10058_0 );
				float3 temp_output_10061_0 = ( temp_output_10022_0 - ( temp_output_10058_0 * dotResult10059 ) );
				float dotResult10062 = dot( temp_output_10061_0 , temp_output_10061_0 );
				float3 temp_output_10066_0 = ( temp_output_10061_0 / sqrt( max( dotResult10062 , 1E-12 ) ) );
				float4 I010104 = localSurface_Inputs2000;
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
				float4 I010108 = localSurface_Inputs2000;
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
				float4 I010408 = localSurface_Inputs2000;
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
				float4 I010010 = localSurface_Inputs2000;
				float4 localURPV10010 = URPV10010( I010010 );
				float3 temp_output_10011_0 = (localURPV10010).xyz;
				float dotResult14032 = dot( temp_output_10011_0 , temp_output_10011_0 );
				float3 temp_output_14036_0 = ( temp_output_10011_0 / sqrt( max( dotResult14032 , 1E-12 ) ) );
				float dotResult14037 = dot( temp_output_14036_0 , temp_output_14009_0 );
				float clampResult14040 = clamp( dotResult14037 , -1.0 , 1.0 );
				float clampResult14053 = clamp( sin( ( 0.5 * asin( clampResult14040 ) ) ) , ( -1.0 * max( _HairViewOffsetDown , 0.0 ) ) , max( _HairViewOffsetUp , 0.0 ) );
				float temp_output_14054_0 = ( dotResult14031 + clampResult14053 );
				float4 temp_cast_38 = (_HairNoiseUV).xxxx;
				float4 I010161 = temp_cast_38;
				float4 I110161 = localSurface_Inputs2000;
				float4 localSelectnoiseUV10161 = SelectnoiseUV10161( I010161 , I110161 );
				float2 temp_output_10165_0 = ( (localSelectnoiseUV10161).xy * (_HairStrandTiling).xy );
				float3 temp_output_10172_0 = ( ( float3(1,0,0) * (temp_output_10165_0).x ) + ( float3(0,1,0) * (temp_output_10165_0).y ) );
				float3 temp_output_10173_0 = floor( temp_output_10172_0 );
				float dotResult10184 = dot( ( temp_output_10173_0 + float3(0,0,0) ) , float3(127.1,311.7,74.7) );
				float dotResult10192 = dot( ( temp_output_10173_0 + float3(1,0,0) ) , float3(127.1,311.7,74.7) );
				float3 temp_output_10174_0 = frac( temp_output_10172_0 );
				float3 temp_cast_39 = (3.0).xxx;
				float3 temp_output_10180_0 = ( ( temp_output_10174_0 * temp_output_10174_0 ) * ( temp_cast_39 - ( 2.0 * temp_output_10174_0 ) ) );
				float lerpResult10246 = lerp( frac( ( sin( dotResult10184 ) * 43758.55 ) ) , frac( ( sin( dotResult10192 ) * 43758.55 ) ) , (temp_output_10180_0).x);
				float dotResult10200 = dot( ( temp_output_10173_0 + float3(0,1,0) ) , float3(127.1,311.7,74.7) );
				float dotResult10208 = dot( ( temp_output_10173_0 + float3(1,1,0) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_40 = (3.0).xxx;
				float lerpResult10248 = lerp( frac( ( sin( dotResult10200 ) * 43758.55 ) ) , frac( ( sin( dotResult10208 ) * 43758.55 ) ) , (temp_output_10180_0).x);
				float3 temp_cast_41 = (3.0).xxx;
				float lerpResult10250 = lerp( lerpResult10246 , lerpResult10248 , (temp_output_10180_0).y);
				float dotResult10216 = dot( ( temp_output_10173_0 + float3(0,0,1) ) , float3(127.1,311.7,74.7) );
				float dotResult10224 = dot( ( temp_output_10173_0 + float3(1,0,1) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_42 = (3.0).xxx;
				float lerpResult10252 = lerp( frac( ( sin( dotResult10216 ) * 43758.55 ) ) , frac( ( sin( dotResult10224 ) * 43758.55 ) ) , (temp_output_10180_0).x);
				float dotResult10232 = dot( ( temp_output_10173_0 + float3(0,1,1) ) , float3(127.1,311.7,74.7) );
				float dotResult10240 = dot( ( temp_output_10173_0 + float3(1,1,1) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_43 = (3.0).xxx;
				float lerpResult10254 = lerp( frac( ( sin( dotResult10232 ) * 43758.55 ) ) , frac( ( sin( dotResult10240 ) * 43758.55 ) ) , (temp_output_10180_0).x);
				float3 temp_cast_44 = (3.0).xxx;
				float lerpResult10256 = lerp( lerpResult10252 , lerpResult10254 , (temp_output_10180_0).y);
				float3 temp_cast_45 = (3.0).xxx;
				float lerpResult10258 = lerp( lerpResult10250 , lerpResult10256 , (temp_output_10180_0).z);
				float3 temp_output_10263_0 = ( ( temp_output_10172_0 * 2.03 ) + 17.1 );
				float3 temp_output_10264_0 = floor( temp_output_10263_0 );
				float dotResult10275 = dot( ( temp_output_10264_0 + float3(0,0,0) ) , float3(127.1,311.7,74.7) );
				float dotResult10283 = dot( ( temp_output_10264_0 + float3(1,0,0) ) , float3(127.1,311.7,74.7) );
				float3 temp_output_10265_0 = frac( temp_output_10263_0 );
				float3 temp_cast_46 = (3.0).xxx;
				float3 temp_output_10271_0 = ( ( temp_output_10265_0 * temp_output_10265_0 ) * ( temp_cast_46 - ( 2.0 * temp_output_10265_0 ) ) );
				float lerpResult10337 = lerp( frac( ( sin( dotResult10275 ) * 43758.55 ) ) , frac( ( sin( dotResult10283 ) * 43758.55 ) ) , (temp_output_10271_0).x);
				float dotResult10291 = dot( ( temp_output_10264_0 + float3(0,1,0) ) , float3(127.1,311.7,74.7) );
				float dotResult10299 = dot( ( temp_output_10264_0 + float3(1,1,0) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_47 = (3.0).xxx;
				float lerpResult10339 = lerp( frac( ( sin( dotResult10291 ) * 43758.55 ) ) , frac( ( sin( dotResult10299 ) * 43758.55 ) ) , (temp_output_10271_0).x);
				float3 temp_cast_48 = (3.0).xxx;
				float lerpResult10341 = lerp( lerpResult10337 , lerpResult10339 , (temp_output_10271_0).y);
				float dotResult10307 = dot( ( temp_output_10264_0 + float3(0,0,1) ) , float3(127.1,311.7,74.7) );
				float dotResult10315 = dot( ( temp_output_10264_0 + float3(1,0,1) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_49 = (3.0).xxx;
				float lerpResult10343 = lerp( frac( ( sin( dotResult10307 ) * 43758.55 ) ) , frac( ( sin( dotResult10315 ) * 43758.55 ) ) , (temp_output_10271_0).x);
				float dotResult10323 = dot( ( temp_output_10264_0 + float3(0,1,1) ) , float3(127.1,311.7,74.7) );
				float dotResult10331 = dot( ( temp_output_10264_0 + float3(1,1,1) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_50 = (3.0).xxx;
				float lerpResult10345 = lerp( frac( ( sin( dotResult10323 ) * 43758.55 ) ) , frac( ( sin( dotResult10331 ) * 43758.55 ) ) , (temp_output_10271_0).x);
				float3 temp_cast_51 = (3.0).xxx;
				float lerpResult10347 = lerp( lerpResult10343 , lerpResult10345 , (temp_output_10271_0).y);
				float3 temp_cast_52 = (3.0).xxx;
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
				float dotResult10436 = dot( (lerpResult3153).rgb , float3(0.2126,0.7152,0.0722) );
				float dotResult10432 = dot( (localDiffuse_Texture_Linear168).xyz , float3(0.2126,0.7152,0.0722) );
				float smoothstepResult10433 = smoothstep( 0.015 , 0.18 , dotResult10432);
				float4 I010416 = localSurface_Inputs2000;
				float4 localURPgeoN10416 = URPgeoN10416( I010416 );
				float3 lerpResult10419 = lerp( (localURPgeoN10416).xyz , temp_output_10041_0 , _HairDiffuseNormalInfluence);
				float dotResult10420 = dot( lerpResult10419 , lerpResult10419 );
				float dotResult10426 = dot( ( lerpResult10419 / sqrt( max( dotResult10420 , 1E-12 ) ) ) , (localURPmainlight10408).xyz );
				float smoothstepResult10427 = smoothstep( -0.05 , 0.2 , dotResult10426);
				float4 I010411 = localSurface_Inputs2000;
				float4 localURPshadowvisibility10411 = URPshadowvisibility10411( I010411 );
				float temp_output_10413_0 = saturate( (localURPshadowvisibility10411).x );
				float temp_output_10443_0 = min( min( saturate( ( 1.0 - saturate( dotResult10436 ) ) ) , saturate( smoothstepResult10433 ) ) , min( smoothstepResult10427 , temp_output_10413_0 ) );
				float lerpResult10451 = lerp( 1.0 , temp_output_10443_0 , saturate( _HairHighlightDarkInfluence ));
				float4 I010409 = localSurface_Inputs2000;
				float4 localURPmainlightcolour10409 = URPmainlightcolour10409( I010409 );
				float3 temp_output_10410_0 = (localURPmainlightcolour10409).xyz;
				float temp_output_10457_0 = ( ( ( pow( max( ( saturate( dotResult15077 ) * sqrt( saturate( ( 1.0 - ( dotResult15056 * dotResult15056 ) ) ) ) ) , 1E-06 ) , ( exp2( ( 5.0 * saturate( _HairBandViewFalloff ) ) ) - 1.0 ) ) * lerpResult10451 ) * (localURPmainlight10408).w ) * step( 0.0001 , max( (temp_output_10410_0).x , max( (temp_output_10410_0).y , (temp_output_10410_0).z ) ) ) );
				float temp_output_10551_0 = ( ( ( lerpResult10533 / sqrt( temp_output_10542_0 ) ) * exp( ( ( -0.5 * ( temp_output_10526_0 * temp_output_10526_0 ) ) / temp_output_10542_0 ) ) ) * temp_output_10457_0 );
				float3 lerpResult10558 = lerp( temp_output_10552_0 , (_HairUndercoatColor).rgb , saturate( ( temp_output_10551_0 * _HairUndercoatStrength ) ));
				float3 _Vector61 = float3(1,1,1);
				float3 lerpResult13008 = lerp( _Vector61 , (_HairFringeColorA).rgb , saturate( _HairFringeStrengthA ));
				float3 lerpResult13009 = lerp( _Vector61 , (_HairFringeColorB).rgb , saturate( _HairFringeStrengthB ));
				float temp_output_10466_0 = ( ( temp_output_14054_0 + _HairHighlightShift ) + temp_output_10359_0 );
				float smoothstepResult10574 = smoothstep( -0.12 , 0.12 , temp_output_10466_0);
				float3 lerpResult10575 = lerp( lerpResult13008 , lerpResult13009 , smoothstepResult10574);
				float3 lerpResult10578 = lerp( _Vector61 , lerpResult10575 , _HairChromaticTint);
				float3 temp_output_10579_0 = ( (_HairHighlightColor).rgb * lerpResult10578 );
				float3 temp_cast_53 = (0.0).xxx;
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
				float3 temp_cast_54 = (0.0).xxx;
				float3 temp_cast_55 = (0.0).xxx;
				float dotResult10565 = dot( max( temp_output_10410_0 , temp_cast_55 ) , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult10592 = lerp( ( lerpResult10558 + ( max( ( temp_output_10579_0 - lerpResult10558 ) , temp_cast_53 ) * saturate( ( ( temp_output_10520_0 * _HairHighlightStrength ) * ( max( temp_output_10410_0 , temp_cast_54 ) / ( 1.0 + ( dotResult10565 * 0.5 ) ) ) ) ) ) ) , ( temp_output_10579_0 * temp_output_10520_0 ) , step( 0.5 , _HairHighlightDebug ));
				float3 temp_cast_56 = (temp_output_10457_0).xxx;
				float3 lerpResult10595 = lerp( lerpResult10592 , temp_cast_56 , step( 1.5 , _HairHighlightDebug ));
				float3 temp_cast_57 = (temp_output_10413_0).xxx;
				float3 lerpResult10598 = lerp( lerpResult10595 , temp_cast_57 , step( 2.5 , _HairHighlightDebug ));
				float3 temp_cast_58 = (temp_output_10551_0).xxx;
				float3 lerpResult10601 = lerp( lerpResult10598 , temp_cast_58 , step( 3.5 , _HairHighlightDebug ));
				float3 temp_cast_59 = (( temp_output_10353_0 * temp_output_10457_0 )).xxx;
				float3 lerpResult10605 = lerp( lerpResult10601 , temp_cast_59 , step( 4.5 , _HairHighlightDebug ));
				float3 lerpResult10612 = lerp( lerpResult10605 , ( ( lerpResult10159 * 0.5 ) + 0.5 ) , step( 5.5 , _HairHighlightDebug ));
				float3 temp_cast_60 = (( 0.5 + temp_output_10359_0 )).xxx;
				float3 lerpResult10617 = lerp( lerpResult10612 , temp_cast_60 , step( 7.5 , _HairHighlightDebug ));
				float3 temp_cast_61 = (temp_output_10443_0).xxx;
				float3 lerpResult10620 = lerp( lerpResult10617 , temp_cast_61 , step( 8.5 , _HairHighlightDebug ));
				float3 temp_cast_62 = (1.0).xxx;
				float3 lerpResult10624 = lerp( lerpResult10620 , temp_cast_62 , step( 9.5 , _HairHighlightDebug ));
				float3 lerpResult10633 = lerp( temp_output_10552_0 , lerpResult10624 , ( step( 0.5 , _HairHighlightEnabled ) * max( step( 1E-12 , _HairHighlightStrength ) , step( 0.5 , _HairHighlightDebug ) ) ));
				
				float3 temp_cast_63 = (0.0).xxx;
				

				float3 BaseColor = temp_cast_0;
				float3 Normal = float3(0, 0, 1);
				float3 Emission = lerpResult10633;
				float3 Specular = temp_cast_63;
				float Metallic = 0;
				float Smoothness = 0.0;
				float Occlusion = 0.0;
				float Alpha = (localPreserve_Current_RGBA2020).w;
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
			float4 _Q2_132;
			float4 _Q2_123;
			float4 _Q2_119;
			float4 _Q2_117;
			float4 _Q2_106;
			float4 _Q2_125;
			float4 _Q2_133;
			float4 _HairStrandTiling;
			float4 _Q2_165;
			float4 _Q2_134;
			float4 _HairCenterOffset;
			float4 _Q2_143;
			float4 _Q2_SourceWorld;
			float4 _Q2_138;
			float4 _HairFringeColorA;
			float4 _Q2_108;
			float4 _Q2_151;
			float4 _Q2_149;
			float4 _HairHighlightColor;
			float4 _HairUndercoatColor;
			float4 _HairFringeColorB;
			float4 _Q2_141;
			float4 _Q2_161;
			float4 _Q2_163;
			float4 _Q2_155;
			float _HairUndercoatWidth;
			float _HairUVFlowAxis;
			float _Q2_107;
			float _Q2_105;
			float _HairRadialNormalBlend;
			float _Q2_101;
			float _HairDetailNormalStrength;
			float _HairStrandUV;
			float _HairViewOffsetDown;
			float _HairLightTiltLeftMax;
			float _HairHighlightStrength;
			float _HairSecondaryStrength;
			float _HairSecondaryOffset;
			float _HairSecondaryWidth;
			float _HairHighlightWidth;
			float _HairChromaticTint;
			float _HairFringeStrengthB;
			float _HairFringeStrengthA;
			float _HairUVFlowStrength;
			float _HairUndercoatStrength;
			float _HairDiffuseNormalInfluence;
			float _HairBandViewFalloff;
			float _HairStrandNoise;
			float _HairNoiseUV;
			float _HairUndercoatOffset;
			float _HairHighlightShift;
			float _HairViewOffsetUp;
			float _HairLightTiltRightMax;
			float _HairHighlightDarkInfluence;
			float _Q2_193;
			float _Q2_142;
			float _Q2_OriginalHighlightEnabled;
			float _Q2_164;
			float _Q2_162;
			float _Q2_160;
			float _Q2_LightingScale;
			float _Q2_SceneEnvironment;
			float _Q2_130;
			float _Q2_127;
			float _Q2_180;
			float _Q2_177;
			float _Q2_175;
			float _Q2_174;
			float _Q2_172;
			float _Q2_171;
			float _Q2_170;
			float _Q2_169;
			float _Q2_167;
			float _Q2_176;
			float _Q2_181;
			float _Q2_182;
			float _Q2_183;
			float _Q2_153;
			float _Q2_150;
			float _Q2_148;
			float _Q2_145;
			float _HairHighlightDebug;
			float _Q2_140;
			float _Q2_136;
			float _Q2_137;
			float _Q2_135;
			float _Q2_SpecularScale;
			float _Q2_124;
			float _Q2_122;
			float _Q2_118;
			float _Q2_116;
			float _Q2_112;
			float _Q2_185;
			float _Q2_186;
			float _Q2_191;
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

			TEXTURE2D(_Tex0);
			TEXTURE2D(_Tex1);
			TEXTURE2D(_Tex2);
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
			
			float4 HM_Cubic113( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex2,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex2_TexelSize);
			}
			
			float4 URP_Surface_geoN3209( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3225( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_MainLight_Direction3223( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_Additional_Diffuse3227( float4 I0 )
			{
				return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0);
			}
			
			float4 URP_SphericalHarmonics3229( float4 I0 )
			{
				return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0);
			}
			
			float4 URP_Surface_V3255( float In0 )
			{
				return float4(Q2Ctx.V,0);
			}
			
			float4 URP_MainLight_Direction3257( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3259( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_Additional_Specular_Loop3323( float4 I0, float4 I1, float4 I2 )
			{
				return float4(Q2AdditionalSpecular(Q2Ctx,I0.xyz,I1.x,I2.xyz),0);
			}
			
			float4 URP_Reflection_Probe3328( float4 I0, float4 I1 )
			{
				return float4(GlossyEnvironmentReflection(I0.xyz,Q2Ctx.posWS,I1.x,Q2Ctx.ao),0);
			}
			
			float4 URP_Surface_V3367( float In0 )
			{
				return float4(Q2Ctx.V,0);
			}
			
			float4 URP_MainLight_Direction3369( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_MainLight_Radiance3371( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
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
				float4 I1168 = localSurface_Inputs2000;
				TEXTURE2D(I2168) = _Tex0;
				float4 localDiffuse_Texture_Linear168 = Diffuse_Texture_Linear168( I0168 , I1168 , I2168 );
				float3 hsvTorgb3022 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3036 = HSVToRGB( float3(frac( ( ( (hsvTorgb3022).x + (_Q2_169).x ) - 0.5 ) ),saturate( ( (hsvTorgb3022).y * (_Q2_170).x ) ),( (hsvTorgb3022).z * (_Q2_171).x )) );
				float3 lerpResult3039 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3036 , (_Q2_172).x);
				float4 appendResult3041 = (float4(lerpResult3039 , (localDiffuse_Texture_Linear168).w));
				float3 hsvTorgb3043 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3057 = HSVToRGB( float3(frac( ( ( (hsvTorgb3043).x + (_Q2_174).x ) - 0.5 ) ),saturate( ( (hsvTorgb3043).y * (_Q2_175).x ) ),( (hsvTorgb3043).z * (_Q2_176).x )) );
				float3 lerpResult3060 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3057 , (_Q2_177).x);
				float4 appendResult3062 = (float4(lerpResult3060 , (localDiffuse_Texture_Linear168).w));
				float4 temp_cast_12 = (_Q2_127).xxxx;
				float4 I0128 = temp_cast_12;
				float4 I1128 = localSurface_Inputs2000;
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
				float In03089 = appendResult3088.x;
				float4 localURP_Surface_geoN3089 = URP_Surface_geoN3089( In03089 );
				float3 temp_output_3091_0 = (appendResult3088).xyz;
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
				float3 hsvTorgb3127 = RGBToHSV( (appendResult3125).xyz );
				float4 appendResult3129 = (float4(hsvTorgb3127 , (appendResult3125).w));
				float dotResult3133 = dot( ((appendResult3129).zzzz).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3143 = lerp( _Q2_161 , _Q2_163 , saturate( ( ( dotResult3133 - (_Q2_160).x ) / max( ( (_Q2_162).x - (_Q2_160).x ) , 1E-07 ) ) ));
				float4 lerpResult3153 = lerp( lerpResult3143 , _Q2_165 , saturate( ( ( dotResult3133 - (_Q2_162).x ) / max( ( (_Q2_164).x - (_Q2_162).x ) , 1E-07 ) ) ));
				float dotResult3156 = dot( (lerpResult3153).rgb , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3158 = lerp( appendResult3041 , appendResult3062 , saturate( dotResult3156 ));
				float3 hsvTorgb3160 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3174 = HSVToRGB( float3(frac( ( ( (hsvTorgb3160).x + (_Q2_180).x ) - 0.5 ) ),saturate( ( (hsvTorgb3160).y * (_Q2_181).x ) ),( (hsvTorgb3160).z * (_Q2_182).x )) );
				float3 lerpResult3177 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3174 , (_Q2_183).x);
				float4 appendResult3179 = (float4(lerpResult3177 , (localDiffuse_Texture_Linear168).w));
				float4 appendResult3194 = (float4(max( float3(0,0,0) , ( ( (appendResult3179).xyz * ( 1.0 + (_Q2_186).x ) ) + ( (_Q2_185).x - ( (_Q2_186).x * 0.5 ) ) ) ) , (appendResult3179).w));
				float4 temp_cast_21 = (_Q2_112).xxxx;
				float4 I0113 = temp_cast_21;
				float4 I1113 = localSurface_Inputs2000;
				TEXTURE2D(I2113) = _Tex2;
				float4 localHM_Cubic113 = HM_Cubic113( I0113 , I1113 , I2113 );
				float dotResult3198 = dot( ((localHM_Cubic113).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3208 = lerp( _Q2_117 , _Q2_119 , saturate( ( ( dotResult3198 - (_Q2_116).x ) / max( ( (_Q2_118).x - (_Q2_116).x ) , 1E-07 ) ) ));
				float In03209 = appendResult3088.x;
				float4 localURP_Surface_geoN3209 = URP_Surface_geoN3209( In03209 );
				float3 temp_output_3211_0 = (appendResult3088).xyz;
				float dotResult3215 = dot( temp_output_3211_0 , temp_output_3211_0 );
				float dotResult3213 = dot( temp_output_3211_0 , temp_output_3211_0 );
				float3 lerpResult3220 = lerp( (localURP_Surface_geoN3209).xyz , ( temp_output_3211_0 / sqrt( max( dotResult3215 , 1E-12 ) ) ) , step( 1E-08 , dotResult3213 ));
				float4 I03225 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3225 = URP_MainLight_Shadowed_Radiance3225( I03225 );
				float4 I03223 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Direction3223 = URP_MainLight_Direction3223( I03223 );
				float dotResult3231 = dot( lerpResult3220 , (localURP_MainLight_Direction3223).xyz );
				float4 I03227 = float4( lerpResult3220 , 0.0 );
				float4 localURP_Additional_Diffuse3227 = URP_Additional_Diffuse3227( I03227 );
				float3 temp_output_3222_0 = (_Q2_SourceWorld).rgb;
				float4 I03229 = float4( lerpResult3220 , 0.0 );
				float4 localURP_SphericalHarmonics3229 = URP_SphericalHarmonics3229( I03229 );
				float temp_output_3221_0 = (_Q2_SceneEnvironment).x;
				float3 lerpResult3236 = lerp( temp_output_3222_0 , (localURP_SphericalHarmonics3229).xyz , saturate( temp_output_3221_0 ));
				float dotResult3241 = dot( ((localHM_Cubic113).yyyy).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3251 = lerp( _Q2_123 , _Q2_125 , saturate( ( ( dotResult3241 - (_Q2_122).x ) / max( ( (_Q2_124).x - (_Q2_122).x ) , 1E-07 ) ) ));
				float temp_output_3252_0 = (lerpResult3251).r;
				float temp_output_3279_0 = max( 0.003 , ( temp_output_3252_0 * temp_output_3252_0 ) );
				float temp_output_3280_0 = ( temp_output_3279_0 * temp_output_3279_0 );
				float In03255 = lerpResult3220.x;
				float4 localURP_Surface_V3255 = URP_Surface_V3255( In03255 );
				float3 temp_output_3256_0 = (localURP_Surface_V3255).xyz;
				float4 I03257 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Direction3257 = URP_MainLight_Direction3257( I03257 );
				float3 temp_output_3258_0 = (localURP_MainLight_Direction3257).xyz;
				float3 temp_output_3261_0 = ( temp_output_3256_0 + temp_output_3258_0 );
				float dotResult3262 = dot( temp_output_3261_0 , temp_output_3261_0 );
				float3 temp_output_3266_0 = ( temp_output_3261_0 / sqrt( max( dotResult3262 , 1E-12 ) ) );
				float dotResult3273 = dot( lerpResult3220 , temp_output_3266_0 );
				float temp_output_3274_0 = saturate( dotResult3273 );
				float temp_output_3286_0 = ( ( ( temp_output_3274_0 * temp_output_3274_0 ) * ( temp_output_3280_0 - 1.0 ) ) + 1.0 );
				float dotResult3271 = dot( lerpResult3220 , temp_output_3258_0 );
				float temp_output_3272_0 = saturate( dotResult3271 );
				float dotResult3268 = dot( lerpResult3220 , temp_output_3256_0 );
				float temp_output_3270_0 = max( 0.001 , abs( dotResult3268 ) );
				float3 temp_output_3253_0 = (_Q2_133).rgb;
				float dotResult3275 = dot( temp_output_3256_0 , temp_output_3266_0 );
				float temp_output_3311_0 = ( 1.0 - saturate( dotResult3275 ) );
				float temp_output_3312_0 = ( temp_output_3311_0 * temp_output_3311_0 );
				float4 I03259 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3259 = URP_MainLight_Shadowed_Radiance3259( I03259 );
				float4 I03323 = float4( lerpResult3220 , 0.0 );
				float4 temp_cast_31 = (temp_output_3252_0).xxxx;
				float4 I13323 = temp_cast_31;
				float4 I23323 = float4( temp_output_3253_0 , 0.0 );
				float4 localURP_Additional_Specular_Loop3323 = URP_Additional_Specular_Loop3323( I03323 , I13323 , I23323 );
				float dotResult3331 = dot( lerpResult3220 , temp_output_3256_0 );
				float temp_output_3333_0 = ( 1.0 - saturate( dotResult3331 ) );
				float temp_output_3334_0 = ( temp_output_3333_0 * temp_output_3333_0 );
				float3 temp_output_3338_0 = ( temp_output_3253_0 + ( ( 1.0 - temp_output_3253_0 ) * ( ( temp_output_3334_0 * temp_output_3334_0 ) * temp_output_3333_0 ) ) );
				float4 I03328 = float4( reflect( ( temp_output_3256_0 * -1.0 ) , lerpResult3220 ) , 0.0 );
				float4 temp_cast_34 = (temp_output_3252_0).xxxx;
				float4 I13328 = temp_cast_34;
				float4 localURP_Reflection_Probe3328 = URP_Reflection_Probe3328( I03328 , I13328 );
				float3 lerpResult3346 = lerp( ( temp_output_3222_0 * temp_output_3338_0 ) , ( (localURP_Reflection_Probe3328).xyz * temp_output_3338_0 ) , saturate( temp_output_3221_0 ));
				float temp_output_3350_0 = saturate( ( 1.0 - (_Q2_135).x ) );
				float temp_output_3373_0 = (_Q2_137).x;
				float temp_output_3393_0 = max( 0.003 , ( temp_output_3373_0 * temp_output_3373_0 ) );
				float temp_output_3394_0 = ( temp_output_3393_0 * temp_output_3393_0 );
				float3 temp_output_3357_0 = (_Q2_138).rgb;
				float dotResult3361 = dot( temp_output_3357_0 , temp_output_3357_0 );
				float dotResult3359 = dot( temp_output_3357_0 , temp_output_3357_0 );
				float3 lerpResult3366 = lerp( lerpResult3220 , ( temp_output_3357_0 / sqrt( max( dotResult3361 , 1E-12 ) ) ) , step( 1E-08 , dotResult3359 ));
				float In03367 = appendResult3088.x;
				float4 localURP_Surface_V3367 = URP_Surface_V3367( In03367 );
				float3 temp_output_3368_0 = (localURP_Surface_V3367).xyz;
				float4 I03369 = appendResult3088;
				float4 localURP_MainLight_Direction3369 = URP_MainLight_Direction3369( I03369 );
				float3 temp_output_3370_0 = (localURP_MainLight_Direction3369).xyz;
				float3 temp_output_3375_0 = ( temp_output_3368_0 + temp_output_3370_0 );
				float dotResult3376 = dot( temp_output_3375_0 , temp_output_3375_0 );
				float3 temp_output_3380_0 = ( temp_output_3375_0 / sqrt( max( dotResult3376 , 1E-12 ) ) );
				float dotResult3387 = dot( lerpResult3366 , temp_output_3380_0 );
				float temp_output_3388_0 = saturate( dotResult3387 );
				float temp_output_3400_0 = ( ( ( temp_output_3388_0 * temp_output_3388_0 ) * ( temp_output_3394_0 - 1.0 ) ) + 1.0 );
				float dotResult3385 = dot( lerpResult3366 , temp_output_3370_0 );
				float temp_output_3386_0 = saturate( dotResult3385 );
				float dotResult3382 = dot( lerpResult3366 , temp_output_3368_0 );
				float temp_output_3384_0 = max( 0.001 , abs( dotResult3382 ) );
				float3 _Vector7 = float3(0.04,0.04,0.04);
				float dotResult3389 = dot( temp_output_3368_0 , temp_output_3380_0 );
				float temp_output_3425_0 = ( 1.0 - saturate( dotResult3389 ) );
				float temp_output_3426_0 = ( temp_output_3425_0 * temp_output_3425_0 );
				float4 I03371 = appendResult3088;
				float4 localURP_MainLight_Radiance3371 = URP_MainLight_Radiance3371( I03371 );
				float4 appendResult3440 = (float4(( ( ( ( ( (_Q2_132).rgb * ( ( ( (localURP_MainLight_Shadowed_Radiance3225).xyz * saturate( dotResult3231 ) ) + (localURP_Additional_Diffuse3227).xyz ) + lerpResult3236 ) ) + ( ( ( ( ( min( ( ( ( temp_output_3280_0 / ( ( 3.141593 * ( temp_output_3286_0 * temp_output_3286_0 ) ) + 1E-07 ) ) * ( 0.5 / max( ( ( temp_output_3272_0 * sqrt( ( ( ( temp_output_3270_0 * temp_output_3270_0 ) * ( 1.0 - temp_output_3280_0 ) ) + temp_output_3280_0 ) ) ) + ( temp_output_3270_0 * sqrt( ( ( ( temp_output_3272_0 * temp_output_3272_0 ) * ( 1.0 - temp_output_3280_0 ) ) + temp_output_3280_0 ) ) ) ) , 1E-05 ) ) ) * temp_output_3272_0 ) , 20.0 ) * ( temp_output_3253_0 + ( ( 1.0 - temp_output_3253_0 ) * ( ( temp_output_3312_0 * temp_output_3312_0 ) * temp_output_3311_0 ) ) ) ) * (localURP_MainLight_Shadowed_Radiance3259).xyz ) + (localURP_Additional_Specular_Loop3323).xyz ) * max( 0.0 , (_Q2_SpecularScale).x ) ) + lerpResult3346 ) ) + (_Q2_134).rgb ) * temp_output_3350_0 ) + ( ( ( min( ( ( ( temp_output_3394_0 / ( ( 3.141593 * ( temp_output_3400_0 * temp_output_3400_0 ) ) + 1E-07 ) ) * ( 0.5 / max( ( ( temp_output_3386_0 * sqrt( ( ( ( temp_output_3384_0 * temp_output_3384_0 ) * ( 1.0 - temp_output_3394_0 ) ) + temp_output_3394_0 ) ) ) + ( temp_output_3384_0 * sqrt( ( ( ( temp_output_3386_0 * temp_output_3386_0 ) * ( 1.0 - temp_output_3394_0 ) ) + temp_output_3394_0 ) ) ) ) , 1E-05 ) ) ) * temp_output_3386_0 ) , 20.0 ) * ( _Vector7 + ( ( 1.0 - _Vector7 ) * ( ( temp_output_3426_0 * temp_output_3426_0 ) * temp_output_3425_0 ) ) ) ) * (localURP_MainLight_Radiance3371).xyz ) * (_Q2_136).x ) ) , temp_output_3350_0));
				float dotResult3443 = dot( (appendResult3440).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3453 = lerp( _Q2_141 , _Q2_143 , saturate( ( ( dotResult3443 - (_Q2_140).x ) / max( ( (_Q2_142).x - (_Q2_140).x ) , 1E-07 ) ) ));
				float dotResult3456 = dot( (_Q2_145).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3461 = lerp( float3(1,1,1) , (lerpResult3453).rgb , saturate( dotResult3456 ));
				float4 appendResult3464 = (float4(( (lerpResult3208).rgb * lerpResult3461 ) , (lerpResult3208).a));
				float dotResult3468 = dot( ((localHM_Cubic113).zzzz).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3478 = lerp( _Q2_149 , _Q2_151 , saturate( ( ( dotResult3468 - (_Q2_148).x ) / max( ( (_Q2_150).x - (_Q2_148).x ) , 1E-07 ) ) ));
				float dotResult3481 = dot( (_Q2_153).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3486 = lerp( float3(1,1,1) , (lerpResult3478).rgb , saturate( dotResult3481 ));
				float4 appendResult3489 = (float4(( (appendResult3464).xyz * lerpResult3486 ) , (appendResult3464).w));
				float dotResult3492 = dot( (appendResult3489).xyz , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3498 = lerp( (lerpResult3158).xyz , max( (lerpResult3158).xyz , (appendResult3194).xyz ) , ( saturate( dotResult3492 ) * _Q2_OriginalHighlightEnabled ));
				float4 appendResult3500 = (float4(lerpResult3498 , (lerpResult3158).w));
				float3 hsvTorgb3506 = HSVToRGB( float3(((appendResult3129).xxxx).x,((appendResult3129).yyyy).x,(_Q2_191).x) );
				float4 appendResult3508 = (float4(hsvTorgb3506 , 1.0));
				float dotResult3511 = dot( (_Q2_193).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3516 = lerp( float3(1,1,1) , (appendResult3508).xyz , saturate( dotResult3511 ));
				float4 appendResult3519 = (float4(( (appendResult3500).xyz * lerpResult3516 ) , (appendResult3500).w));
				float4 temp_cast_36 = (_Q2_101).xxxx;
				float4 I0102 = temp_cast_36;
				float4 I1102 = localSurface_Inputs2000;
				TEXTURE2D(I2102) = _Tex3;
				float4 localFTM_Cubic102 = FTM_Cubic102( I0102 , I1102 , I2102 );
				float dotResult3003 = dot( ((localFTM_Cubic102).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3013 = lerp( _Q2_106 , _Q2_108 , saturate( ( ( dotResult3003 - (_Q2_105).x ) / max( ( (_Q2_107).x - (_Q2_105).x ) , 1E-07 ) ) ));
				float dotResult3016 = dot( (lerpResult3013).rgb , float3(0.2126,0.7152,0.0722) );
				float temp_output_3017_0 = saturate( dotResult3016 );
				float3 lerpResult3528 = lerp( ( (appendResult3020).xyz * (appendResult3020).w ) , (appendResult3519).xyz , temp_output_3017_0);
				float dotResult3522 = dot( (appendResult3020).xyz , float3(0.2126,0.7152,0.0722) );
				float4 appendResult3535 = (float4(lerpResult3528 , ( 1.0 - ( ( ( 1.0 - temp_output_3017_0 ) * ( 1.0 - (appendResult3020).w ) ) * saturate( dotResult3522 ) ) )));
				float4 I02020 = appendResult3535;
				float4 localURP_Exact_Screen_UV2030 = ( float4(GetNormalizedScreenSpaceUV(input.positionCS),0,0) );
				float4 I12020 = localURP_Exact_Screen_UV2030;
				float4 localPreserve_Current_RGBA2020 = Preserve_Current_RGBA2020( I02020 , I12020 );
				

				float Alpha = (localPreserve_Current_RGBA2020).w;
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
			float4 _Q2_132;
			float4 _Q2_123;
			float4 _Q2_119;
			float4 _Q2_117;
			float4 _Q2_106;
			float4 _Q2_125;
			float4 _Q2_133;
			float4 _HairStrandTiling;
			float4 _Q2_165;
			float4 _Q2_134;
			float4 _HairCenterOffset;
			float4 _Q2_143;
			float4 _Q2_SourceWorld;
			float4 _Q2_138;
			float4 _HairFringeColorA;
			float4 _Q2_108;
			float4 _Q2_151;
			float4 _Q2_149;
			float4 _HairHighlightColor;
			float4 _HairUndercoatColor;
			float4 _HairFringeColorB;
			float4 _Q2_141;
			float4 _Q2_161;
			float4 _Q2_163;
			float4 _Q2_155;
			float _HairUndercoatWidth;
			float _HairUVFlowAxis;
			float _Q2_107;
			float _Q2_105;
			float _HairRadialNormalBlend;
			float _Q2_101;
			float _HairDetailNormalStrength;
			float _HairStrandUV;
			float _HairViewOffsetDown;
			float _HairLightTiltLeftMax;
			float _HairHighlightStrength;
			float _HairSecondaryStrength;
			float _HairSecondaryOffset;
			float _HairSecondaryWidth;
			float _HairHighlightWidth;
			float _HairChromaticTint;
			float _HairFringeStrengthB;
			float _HairFringeStrengthA;
			float _HairUVFlowStrength;
			float _HairUndercoatStrength;
			float _HairDiffuseNormalInfluence;
			float _HairBandViewFalloff;
			float _HairStrandNoise;
			float _HairNoiseUV;
			float _HairUndercoatOffset;
			float _HairHighlightShift;
			float _HairViewOffsetUp;
			float _HairLightTiltRightMax;
			float _HairHighlightDarkInfluence;
			float _Q2_193;
			float _Q2_142;
			float _Q2_OriginalHighlightEnabled;
			float _Q2_164;
			float _Q2_162;
			float _Q2_160;
			float _Q2_LightingScale;
			float _Q2_SceneEnvironment;
			float _Q2_130;
			float _Q2_127;
			float _Q2_180;
			float _Q2_177;
			float _Q2_175;
			float _Q2_174;
			float _Q2_172;
			float _Q2_171;
			float _Q2_170;
			float _Q2_169;
			float _Q2_167;
			float _Q2_176;
			float _Q2_181;
			float _Q2_182;
			float _Q2_183;
			float _Q2_153;
			float _Q2_150;
			float _Q2_148;
			float _Q2_145;
			float _HairHighlightDebug;
			float _Q2_140;
			float _Q2_136;
			float _Q2_137;
			float _Q2_135;
			float _Q2_SpecularScale;
			float _Q2_124;
			float _Q2_122;
			float _Q2_118;
			float _Q2_116;
			float _Q2_112;
			float _Q2_185;
			float _Q2_186;
			float _Q2_191;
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

			TEXTURE2D(_Tex0);
			TEXTURE2D(_Tex1);
			TEXTURE2D(_Tex2);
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
			
			float4 HM_Cubic113( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex2,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex2_TexelSize);
			}
			
			float4 URP_Surface_geoN3209( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3225( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_MainLight_Direction3223( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_Additional_Diffuse3227( float4 I0 )
			{
				return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0);
			}
			
			float4 URP_SphericalHarmonics3229( float4 I0 )
			{
				return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0);
			}
			
			float4 URP_Surface_V3255( float In0 )
			{
				return float4(Q2Ctx.V,0);
			}
			
			float4 URP_MainLight_Direction3257( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3259( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_Additional_Specular_Loop3323( float4 I0, float4 I1, float4 I2 )
			{
				return float4(Q2AdditionalSpecular(Q2Ctx,I0.xyz,I1.x,I2.xyz),0);
			}
			
			float4 URP_Reflection_Probe3328( float4 I0, float4 I1 )
			{
				return float4(GlossyEnvironmentReflection(I0.xyz,Q2Ctx.posWS,I1.x,Q2Ctx.ao),0);
			}
			
			float4 URP_Surface_V3367( float In0 )
			{
				return float4(Q2Ctx.V,0);
			}
			
			float4 URP_MainLight_Direction3369( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_MainLight_Radiance3371( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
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
				float4 I1168 = localSurface_Inputs2000;
				TEXTURE2D(I2168) = _Tex0;
				float4 localDiffuse_Texture_Linear168 = Diffuse_Texture_Linear168( I0168 , I1168 , I2168 );
				float3 hsvTorgb3022 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3036 = HSVToRGB( float3(frac( ( ( (hsvTorgb3022).x + (_Q2_169).x ) - 0.5 ) ),saturate( ( (hsvTorgb3022).y * (_Q2_170).x ) ),( (hsvTorgb3022).z * (_Q2_171).x )) );
				float3 lerpResult3039 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3036 , (_Q2_172).x);
				float4 appendResult3041 = (float4(lerpResult3039 , (localDiffuse_Texture_Linear168).w));
				float3 hsvTorgb3043 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3057 = HSVToRGB( float3(frac( ( ( (hsvTorgb3043).x + (_Q2_174).x ) - 0.5 ) ),saturate( ( (hsvTorgb3043).y * (_Q2_175).x ) ),( (hsvTorgb3043).z * (_Q2_176).x )) );
				float3 lerpResult3060 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3057 , (_Q2_177).x);
				float4 appendResult3062 = (float4(lerpResult3060 , (localDiffuse_Texture_Linear168).w));
				float4 temp_cast_13 = (_Q2_127).xxxx;
				float4 I0128 = temp_cast_13;
				float4 I1128 = localSurface_Inputs2000;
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
				float In03089 = appendResult3088.x;
				float4 localURP_Surface_geoN3089 = URP_Surface_geoN3089( In03089 );
				float3 temp_output_3091_0 = (appendResult3088).xyz;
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
				float3 hsvTorgb3127 = RGBToHSV( (appendResult3125).xyz );
				float4 appendResult3129 = (float4(hsvTorgb3127 , (appendResult3125).w));
				float dotResult3133 = dot( ((appendResult3129).zzzz).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3143 = lerp( _Q2_161 , _Q2_163 , saturate( ( ( dotResult3133 - (_Q2_160).x ) / max( ( (_Q2_162).x - (_Q2_160).x ) , 1E-07 ) ) ));
				float4 lerpResult3153 = lerp( lerpResult3143 , _Q2_165 , saturate( ( ( dotResult3133 - (_Q2_162).x ) / max( ( (_Q2_164).x - (_Q2_162).x ) , 1E-07 ) ) ));
				float dotResult3156 = dot( (lerpResult3153).rgb , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3158 = lerp( appendResult3041 , appendResult3062 , saturate( dotResult3156 ));
				float3 hsvTorgb3160 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3174 = HSVToRGB( float3(frac( ( ( (hsvTorgb3160).x + (_Q2_180).x ) - 0.5 ) ),saturate( ( (hsvTorgb3160).y * (_Q2_181).x ) ),( (hsvTorgb3160).z * (_Q2_182).x )) );
				float3 lerpResult3177 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3174 , (_Q2_183).x);
				float4 appendResult3179 = (float4(lerpResult3177 , (localDiffuse_Texture_Linear168).w));
				float4 appendResult3194 = (float4(max( float3(0,0,0) , ( ( (appendResult3179).xyz * ( 1.0 + (_Q2_186).x ) ) + ( (_Q2_185).x - ( (_Q2_186).x * 0.5 ) ) ) ) , (appendResult3179).w));
				float4 temp_cast_22 = (_Q2_112).xxxx;
				float4 I0113 = temp_cast_22;
				float4 I1113 = localSurface_Inputs2000;
				TEXTURE2D(I2113) = _Tex2;
				float4 localHM_Cubic113 = HM_Cubic113( I0113 , I1113 , I2113 );
				float dotResult3198 = dot( ((localHM_Cubic113).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3208 = lerp( _Q2_117 , _Q2_119 , saturate( ( ( dotResult3198 - (_Q2_116).x ) / max( ( (_Q2_118).x - (_Q2_116).x ) , 1E-07 ) ) ));
				float In03209 = appendResult3088.x;
				float4 localURP_Surface_geoN3209 = URP_Surface_geoN3209( In03209 );
				float3 temp_output_3211_0 = (appendResult3088).xyz;
				float dotResult3215 = dot( temp_output_3211_0 , temp_output_3211_0 );
				float dotResult3213 = dot( temp_output_3211_0 , temp_output_3211_0 );
				float3 lerpResult3220 = lerp( (localURP_Surface_geoN3209).xyz , ( temp_output_3211_0 / sqrt( max( dotResult3215 , 1E-12 ) ) ) , step( 1E-08 , dotResult3213 ));
				float4 I03225 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3225 = URP_MainLight_Shadowed_Radiance3225( I03225 );
				float4 I03223 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Direction3223 = URP_MainLight_Direction3223( I03223 );
				float dotResult3231 = dot( lerpResult3220 , (localURP_MainLight_Direction3223).xyz );
				float4 I03227 = float4( lerpResult3220 , 0.0 );
				float4 localURP_Additional_Diffuse3227 = URP_Additional_Diffuse3227( I03227 );
				float3 temp_output_3222_0 = (_Q2_SourceWorld).rgb;
				float4 I03229 = float4( lerpResult3220 , 0.0 );
				float4 localURP_SphericalHarmonics3229 = URP_SphericalHarmonics3229( I03229 );
				float temp_output_3221_0 = (_Q2_SceneEnvironment).x;
				float3 lerpResult3236 = lerp( temp_output_3222_0 , (localURP_SphericalHarmonics3229).xyz , saturate( temp_output_3221_0 ));
				float dotResult3241 = dot( ((localHM_Cubic113).yyyy).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3251 = lerp( _Q2_123 , _Q2_125 , saturate( ( ( dotResult3241 - (_Q2_122).x ) / max( ( (_Q2_124).x - (_Q2_122).x ) , 1E-07 ) ) ));
				float temp_output_3252_0 = (lerpResult3251).r;
				float temp_output_3279_0 = max( 0.003 , ( temp_output_3252_0 * temp_output_3252_0 ) );
				float temp_output_3280_0 = ( temp_output_3279_0 * temp_output_3279_0 );
				float In03255 = lerpResult3220.x;
				float4 localURP_Surface_V3255 = URP_Surface_V3255( In03255 );
				float3 temp_output_3256_0 = (localURP_Surface_V3255).xyz;
				float4 I03257 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Direction3257 = URP_MainLight_Direction3257( I03257 );
				float3 temp_output_3258_0 = (localURP_MainLight_Direction3257).xyz;
				float3 temp_output_3261_0 = ( temp_output_3256_0 + temp_output_3258_0 );
				float dotResult3262 = dot( temp_output_3261_0 , temp_output_3261_0 );
				float3 temp_output_3266_0 = ( temp_output_3261_0 / sqrt( max( dotResult3262 , 1E-12 ) ) );
				float dotResult3273 = dot( lerpResult3220 , temp_output_3266_0 );
				float temp_output_3274_0 = saturate( dotResult3273 );
				float temp_output_3286_0 = ( ( ( temp_output_3274_0 * temp_output_3274_0 ) * ( temp_output_3280_0 - 1.0 ) ) + 1.0 );
				float dotResult3271 = dot( lerpResult3220 , temp_output_3258_0 );
				float temp_output_3272_0 = saturate( dotResult3271 );
				float dotResult3268 = dot( lerpResult3220 , temp_output_3256_0 );
				float temp_output_3270_0 = max( 0.001 , abs( dotResult3268 ) );
				float3 temp_output_3253_0 = (_Q2_133).rgb;
				float dotResult3275 = dot( temp_output_3256_0 , temp_output_3266_0 );
				float temp_output_3311_0 = ( 1.0 - saturate( dotResult3275 ) );
				float temp_output_3312_0 = ( temp_output_3311_0 * temp_output_3311_0 );
				float4 I03259 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3259 = URP_MainLight_Shadowed_Radiance3259( I03259 );
				float4 I03323 = float4( lerpResult3220 , 0.0 );
				float4 temp_cast_32 = (temp_output_3252_0).xxxx;
				float4 I13323 = temp_cast_32;
				float4 I23323 = float4( temp_output_3253_0 , 0.0 );
				float4 localURP_Additional_Specular_Loop3323 = URP_Additional_Specular_Loop3323( I03323 , I13323 , I23323 );
				float dotResult3331 = dot( lerpResult3220 , temp_output_3256_0 );
				float temp_output_3333_0 = ( 1.0 - saturate( dotResult3331 ) );
				float temp_output_3334_0 = ( temp_output_3333_0 * temp_output_3333_0 );
				float3 temp_output_3338_0 = ( temp_output_3253_0 + ( ( 1.0 - temp_output_3253_0 ) * ( ( temp_output_3334_0 * temp_output_3334_0 ) * temp_output_3333_0 ) ) );
				float4 I03328 = float4( reflect( ( temp_output_3256_0 * -1.0 ) , lerpResult3220 ) , 0.0 );
				float4 temp_cast_35 = (temp_output_3252_0).xxxx;
				float4 I13328 = temp_cast_35;
				float4 localURP_Reflection_Probe3328 = URP_Reflection_Probe3328( I03328 , I13328 );
				float3 lerpResult3346 = lerp( ( temp_output_3222_0 * temp_output_3338_0 ) , ( (localURP_Reflection_Probe3328).xyz * temp_output_3338_0 ) , saturate( temp_output_3221_0 ));
				float temp_output_3350_0 = saturate( ( 1.0 - (_Q2_135).x ) );
				float temp_output_3373_0 = (_Q2_137).x;
				float temp_output_3393_0 = max( 0.003 , ( temp_output_3373_0 * temp_output_3373_0 ) );
				float temp_output_3394_0 = ( temp_output_3393_0 * temp_output_3393_0 );
				float3 temp_output_3357_0 = (_Q2_138).rgb;
				float dotResult3361 = dot( temp_output_3357_0 , temp_output_3357_0 );
				float dotResult3359 = dot( temp_output_3357_0 , temp_output_3357_0 );
				float3 lerpResult3366 = lerp( lerpResult3220 , ( temp_output_3357_0 / sqrt( max( dotResult3361 , 1E-12 ) ) ) , step( 1E-08 , dotResult3359 ));
				float In03367 = appendResult3088.x;
				float4 localURP_Surface_V3367 = URP_Surface_V3367( In03367 );
				float3 temp_output_3368_0 = (localURP_Surface_V3367).xyz;
				float4 I03369 = appendResult3088;
				float4 localURP_MainLight_Direction3369 = URP_MainLight_Direction3369( I03369 );
				float3 temp_output_3370_0 = (localURP_MainLight_Direction3369).xyz;
				float3 temp_output_3375_0 = ( temp_output_3368_0 + temp_output_3370_0 );
				float dotResult3376 = dot( temp_output_3375_0 , temp_output_3375_0 );
				float3 temp_output_3380_0 = ( temp_output_3375_0 / sqrt( max( dotResult3376 , 1E-12 ) ) );
				float dotResult3387 = dot( lerpResult3366 , temp_output_3380_0 );
				float temp_output_3388_0 = saturate( dotResult3387 );
				float temp_output_3400_0 = ( ( ( temp_output_3388_0 * temp_output_3388_0 ) * ( temp_output_3394_0 - 1.0 ) ) + 1.0 );
				float dotResult3385 = dot( lerpResult3366 , temp_output_3370_0 );
				float temp_output_3386_0 = saturate( dotResult3385 );
				float dotResult3382 = dot( lerpResult3366 , temp_output_3368_0 );
				float temp_output_3384_0 = max( 0.001 , abs( dotResult3382 ) );
				float3 _Vector7 = float3(0.04,0.04,0.04);
				float dotResult3389 = dot( temp_output_3368_0 , temp_output_3380_0 );
				float temp_output_3425_0 = ( 1.0 - saturate( dotResult3389 ) );
				float temp_output_3426_0 = ( temp_output_3425_0 * temp_output_3425_0 );
				float4 I03371 = appendResult3088;
				float4 localURP_MainLight_Radiance3371 = URP_MainLight_Radiance3371( I03371 );
				float4 appendResult3440 = (float4(( ( ( ( ( (_Q2_132).rgb * ( ( ( (localURP_MainLight_Shadowed_Radiance3225).xyz * saturate( dotResult3231 ) ) + (localURP_Additional_Diffuse3227).xyz ) + lerpResult3236 ) ) + ( ( ( ( ( min( ( ( ( temp_output_3280_0 / ( ( 3.141593 * ( temp_output_3286_0 * temp_output_3286_0 ) ) + 1E-07 ) ) * ( 0.5 / max( ( ( temp_output_3272_0 * sqrt( ( ( ( temp_output_3270_0 * temp_output_3270_0 ) * ( 1.0 - temp_output_3280_0 ) ) + temp_output_3280_0 ) ) ) + ( temp_output_3270_0 * sqrt( ( ( ( temp_output_3272_0 * temp_output_3272_0 ) * ( 1.0 - temp_output_3280_0 ) ) + temp_output_3280_0 ) ) ) ) , 1E-05 ) ) ) * temp_output_3272_0 ) , 20.0 ) * ( temp_output_3253_0 + ( ( 1.0 - temp_output_3253_0 ) * ( ( temp_output_3312_0 * temp_output_3312_0 ) * temp_output_3311_0 ) ) ) ) * (localURP_MainLight_Shadowed_Radiance3259).xyz ) + (localURP_Additional_Specular_Loop3323).xyz ) * max( 0.0 , (_Q2_SpecularScale).x ) ) + lerpResult3346 ) ) + (_Q2_134).rgb ) * temp_output_3350_0 ) + ( ( ( min( ( ( ( temp_output_3394_0 / ( ( 3.141593 * ( temp_output_3400_0 * temp_output_3400_0 ) ) + 1E-07 ) ) * ( 0.5 / max( ( ( temp_output_3386_0 * sqrt( ( ( ( temp_output_3384_0 * temp_output_3384_0 ) * ( 1.0 - temp_output_3394_0 ) ) + temp_output_3394_0 ) ) ) + ( temp_output_3384_0 * sqrt( ( ( ( temp_output_3386_0 * temp_output_3386_0 ) * ( 1.0 - temp_output_3394_0 ) ) + temp_output_3394_0 ) ) ) ) , 1E-05 ) ) ) * temp_output_3386_0 ) , 20.0 ) * ( _Vector7 + ( ( 1.0 - _Vector7 ) * ( ( temp_output_3426_0 * temp_output_3426_0 ) * temp_output_3425_0 ) ) ) ) * (localURP_MainLight_Radiance3371).xyz ) * (_Q2_136).x ) ) , temp_output_3350_0));
				float dotResult3443 = dot( (appendResult3440).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3453 = lerp( _Q2_141 , _Q2_143 , saturate( ( ( dotResult3443 - (_Q2_140).x ) / max( ( (_Q2_142).x - (_Q2_140).x ) , 1E-07 ) ) ));
				float dotResult3456 = dot( (_Q2_145).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3461 = lerp( float3(1,1,1) , (lerpResult3453).rgb , saturate( dotResult3456 ));
				float4 appendResult3464 = (float4(( (lerpResult3208).rgb * lerpResult3461 ) , (lerpResult3208).a));
				float dotResult3468 = dot( ((localHM_Cubic113).zzzz).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3478 = lerp( _Q2_149 , _Q2_151 , saturate( ( ( dotResult3468 - (_Q2_148).x ) / max( ( (_Q2_150).x - (_Q2_148).x ) , 1E-07 ) ) ));
				float dotResult3481 = dot( (_Q2_153).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3486 = lerp( float3(1,1,1) , (lerpResult3478).rgb , saturate( dotResult3481 ));
				float4 appendResult3489 = (float4(( (appendResult3464).xyz * lerpResult3486 ) , (appendResult3464).w));
				float dotResult3492 = dot( (appendResult3489).xyz , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3498 = lerp( (lerpResult3158).xyz , max( (lerpResult3158).xyz , (appendResult3194).xyz ) , ( saturate( dotResult3492 ) * _Q2_OriginalHighlightEnabled ));
				float4 appendResult3500 = (float4(lerpResult3498 , (lerpResult3158).w));
				float3 hsvTorgb3506 = HSVToRGB( float3(((appendResult3129).xxxx).x,((appendResult3129).yyyy).x,(_Q2_191).x) );
				float4 appendResult3508 = (float4(hsvTorgb3506 , 1.0));
				float dotResult3511 = dot( (_Q2_193).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3516 = lerp( float3(1,1,1) , (appendResult3508).xyz , saturate( dotResult3511 ));
				float4 appendResult3519 = (float4(( (appendResult3500).xyz * lerpResult3516 ) , (appendResult3500).w));
				float4 temp_cast_37 = (_Q2_101).xxxx;
				float4 I0102 = temp_cast_37;
				float4 I1102 = localSurface_Inputs2000;
				TEXTURE2D(I2102) = _Tex3;
				float4 localFTM_Cubic102 = FTM_Cubic102( I0102 , I1102 , I2102 );
				float dotResult3003 = dot( ((localFTM_Cubic102).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3013 = lerp( _Q2_106 , _Q2_108 , saturate( ( ( dotResult3003 - (_Q2_105).x ) / max( ( (_Q2_107).x - (_Q2_105).x ) , 1E-07 ) ) ));
				float dotResult3016 = dot( (lerpResult3013).rgb , float3(0.2126,0.7152,0.0722) );
				float temp_output_3017_0 = saturate( dotResult3016 );
				float3 lerpResult3528 = lerp( ( (appendResult3020).xyz * (appendResult3020).w ) , (appendResult3519).xyz , temp_output_3017_0);
				float dotResult3522 = dot( (appendResult3020).xyz , float3(0.2126,0.7152,0.0722) );
				float4 appendResult3535 = (float4(lerpResult3528 , ( 1.0 - ( ( ( 1.0 - temp_output_3017_0 ) * ( 1.0 - (appendResult3020).w ) ) * saturate( dotResult3522 ) ) )));
				float4 I02020 = appendResult3535;
				float4 localURP_Exact_Screen_UV2030 = ( float4(GetNormalizedScreenSpaceUV(input.positionCS),0,0) );
				float4 I12020 = localURP_Exact_Screen_UV2030;
				float4 localPreserve_Current_RGBA2020 = Preserve_Current_RGBA2020( I02020 , I12020 );
				

				float3 BaseColor = temp_cast_0;
				float Alpha = (localPreserve_Current_RGBA2020).w;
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
			float4 _Q2_132;
			float4 _Q2_123;
			float4 _Q2_119;
			float4 _Q2_117;
			float4 _Q2_106;
			float4 _Q2_125;
			float4 _Q2_133;
			float4 _HairStrandTiling;
			float4 _Q2_165;
			float4 _Q2_134;
			float4 _HairCenterOffset;
			float4 _Q2_143;
			float4 _Q2_SourceWorld;
			float4 _Q2_138;
			float4 _HairFringeColorA;
			float4 _Q2_108;
			float4 _Q2_151;
			float4 _Q2_149;
			float4 _HairHighlightColor;
			float4 _HairUndercoatColor;
			float4 _HairFringeColorB;
			float4 _Q2_141;
			float4 _Q2_161;
			float4 _Q2_163;
			float4 _Q2_155;
			float _HairUndercoatWidth;
			float _HairUVFlowAxis;
			float _Q2_107;
			float _Q2_105;
			float _HairRadialNormalBlend;
			float _Q2_101;
			float _HairDetailNormalStrength;
			float _HairStrandUV;
			float _HairViewOffsetDown;
			float _HairLightTiltLeftMax;
			float _HairHighlightStrength;
			float _HairSecondaryStrength;
			float _HairSecondaryOffset;
			float _HairSecondaryWidth;
			float _HairHighlightWidth;
			float _HairChromaticTint;
			float _HairFringeStrengthB;
			float _HairFringeStrengthA;
			float _HairUVFlowStrength;
			float _HairUndercoatStrength;
			float _HairDiffuseNormalInfluence;
			float _HairBandViewFalloff;
			float _HairStrandNoise;
			float _HairNoiseUV;
			float _HairUndercoatOffset;
			float _HairHighlightShift;
			float _HairViewOffsetUp;
			float _HairLightTiltRightMax;
			float _HairHighlightDarkInfluence;
			float _Q2_193;
			float _Q2_142;
			float _Q2_OriginalHighlightEnabled;
			float _Q2_164;
			float _Q2_162;
			float _Q2_160;
			float _Q2_LightingScale;
			float _Q2_SceneEnvironment;
			float _Q2_130;
			float _Q2_127;
			float _Q2_180;
			float _Q2_177;
			float _Q2_175;
			float _Q2_174;
			float _Q2_172;
			float _Q2_171;
			float _Q2_170;
			float _Q2_169;
			float _Q2_167;
			float _Q2_176;
			float _Q2_181;
			float _Q2_182;
			float _Q2_183;
			float _Q2_153;
			float _Q2_150;
			float _Q2_148;
			float _Q2_145;
			float _HairHighlightDebug;
			float _Q2_140;
			float _Q2_136;
			float _Q2_137;
			float _Q2_135;
			float _Q2_SpecularScale;
			float _Q2_124;
			float _Q2_122;
			float _Q2_118;
			float _Q2_116;
			float _Q2_112;
			float _Q2_185;
			float _Q2_186;
			float _Q2_191;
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

			TEXTURE2D(_Tex0);
			TEXTURE2D(_Tex1);
			TEXTURE2D(_Tex2);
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
			
			float4 HM_Cubic113( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex2,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex2_TexelSize);
			}
			
			float4 URP_Surface_geoN3209( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3225( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_MainLight_Direction3223( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_Additional_Diffuse3227( float4 I0 )
			{
				return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0);
			}
			
			float4 URP_SphericalHarmonics3229( float4 I0 )
			{
				return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0);
			}
			
			float4 URP_Surface_V3255( float In0 )
			{
				return float4(Q2Ctx.V,0);
			}
			
			float4 URP_MainLight_Direction3257( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3259( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_Additional_Specular_Loop3323( float4 I0, float4 I1, float4 I2 )
			{
				return float4(Q2AdditionalSpecular(Q2Ctx,I0.xyz,I1.x,I2.xyz),0);
			}
			
			float4 URP_Reflection_Probe3328( float4 I0, float4 I1 )
			{
				return float4(GlossyEnvironmentReflection(I0.xyz,Q2Ctx.posWS,I1.x,Q2Ctx.ao),0);
			}
			
			float4 URP_Surface_V3367( float In0 )
			{
				return float4(Q2Ctx.V,0);
			}
			
			float4 URP_MainLight_Direction3369( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_MainLight_Radiance3371( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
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
				float4 I1168 = localSurface_Inputs2000;
				TEXTURE2D(I2168) = _Tex0;
				float4 localDiffuse_Texture_Linear168 = Diffuse_Texture_Linear168( I0168 , I1168 , I2168 );
				float3 hsvTorgb3022 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3036 = HSVToRGB( float3(frac( ( ( (hsvTorgb3022).x + (_Q2_169).x ) - 0.5 ) ),saturate( ( (hsvTorgb3022).y * (_Q2_170).x ) ),( (hsvTorgb3022).z * (_Q2_171).x )) );
				float3 lerpResult3039 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3036 , (_Q2_172).x);
				float4 appendResult3041 = (float4(lerpResult3039 , (localDiffuse_Texture_Linear168).w));
				float3 hsvTorgb3043 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3057 = HSVToRGB( float3(frac( ( ( (hsvTorgb3043).x + (_Q2_174).x ) - 0.5 ) ),saturate( ( (hsvTorgb3043).y * (_Q2_175).x ) ),( (hsvTorgb3043).z * (_Q2_176).x )) );
				float3 lerpResult3060 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3057 , (_Q2_177).x);
				float4 appendResult3062 = (float4(lerpResult3060 , (localDiffuse_Texture_Linear168).w));
				float4 temp_cast_12 = (_Q2_127).xxxx;
				float4 I0128 = temp_cast_12;
				float4 I1128 = localSurface_Inputs2000;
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
				float In03089 = appendResult3088.x;
				float4 localURP_Surface_geoN3089 = URP_Surface_geoN3089( In03089 );
				float3 temp_output_3091_0 = (appendResult3088).xyz;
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
				float3 hsvTorgb3127 = RGBToHSV( (appendResult3125).xyz );
				float4 appendResult3129 = (float4(hsvTorgb3127 , (appendResult3125).w));
				float dotResult3133 = dot( ((appendResult3129).zzzz).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3143 = lerp( _Q2_161 , _Q2_163 , saturate( ( ( dotResult3133 - (_Q2_160).x ) / max( ( (_Q2_162).x - (_Q2_160).x ) , 1E-07 ) ) ));
				float4 lerpResult3153 = lerp( lerpResult3143 , _Q2_165 , saturate( ( ( dotResult3133 - (_Q2_162).x ) / max( ( (_Q2_164).x - (_Q2_162).x ) , 1E-07 ) ) ));
				float dotResult3156 = dot( (lerpResult3153).rgb , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3158 = lerp( appendResult3041 , appendResult3062 , saturate( dotResult3156 ));
				float3 hsvTorgb3160 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3174 = HSVToRGB( float3(frac( ( ( (hsvTorgb3160).x + (_Q2_180).x ) - 0.5 ) ),saturate( ( (hsvTorgb3160).y * (_Q2_181).x ) ),( (hsvTorgb3160).z * (_Q2_182).x )) );
				float3 lerpResult3177 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3174 , (_Q2_183).x);
				float4 appendResult3179 = (float4(lerpResult3177 , (localDiffuse_Texture_Linear168).w));
				float4 appendResult3194 = (float4(max( float3(0,0,0) , ( ( (appendResult3179).xyz * ( 1.0 + (_Q2_186).x ) ) + ( (_Q2_185).x - ( (_Q2_186).x * 0.5 ) ) ) ) , (appendResult3179).w));
				float4 temp_cast_21 = (_Q2_112).xxxx;
				float4 I0113 = temp_cast_21;
				float4 I1113 = localSurface_Inputs2000;
				TEXTURE2D(I2113) = _Tex2;
				float4 localHM_Cubic113 = HM_Cubic113( I0113 , I1113 , I2113 );
				float dotResult3198 = dot( ((localHM_Cubic113).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3208 = lerp( _Q2_117 , _Q2_119 , saturate( ( ( dotResult3198 - (_Q2_116).x ) / max( ( (_Q2_118).x - (_Q2_116).x ) , 1E-07 ) ) ));
				float In03209 = appendResult3088.x;
				float4 localURP_Surface_geoN3209 = URP_Surface_geoN3209( In03209 );
				float3 temp_output_3211_0 = (appendResult3088).xyz;
				float dotResult3215 = dot( temp_output_3211_0 , temp_output_3211_0 );
				float dotResult3213 = dot( temp_output_3211_0 , temp_output_3211_0 );
				float3 lerpResult3220 = lerp( (localURP_Surface_geoN3209).xyz , ( temp_output_3211_0 / sqrt( max( dotResult3215 , 1E-12 ) ) ) , step( 1E-08 , dotResult3213 ));
				float4 I03225 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3225 = URP_MainLight_Shadowed_Radiance3225( I03225 );
				float4 I03223 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Direction3223 = URP_MainLight_Direction3223( I03223 );
				float dotResult3231 = dot( lerpResult3220 , (localURP_MainLight_Direction3223).xyz );
				float4 I03227 = float4( lerpResult3220 , 0.0 );
				float4 localURP_Additional_Diffuse3227 = URP_Additional_Diffuse3227( I03227 );
				float3 temp_output_3222_0 = (_Q2_SourceWorld).rgb;
				float4 I03229 = float4( lerpResult3220 , 0.0 );
				float4 localURP_SphericalHarmonics3229 = URP_SphericalHarmonics3229( I03229 );
				float temp_output_3221_0 = (_Q2_SceneEnvironment).x;
				float3 lerpResult3236 = lerp( temp_output_3222_0 , (localURP_SphericalHarmonics3229).xyz , saturate( temp_output_3221_0 ));
				float dotResult3241 = dot( ((localHM_Cubic113).yyyy).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3251 = lerp( _Q2_123 , _Q2_125 , saturate( ( ( dotResult3241 - (_Q2_122).x ) / max( ( (_Q2_124).x - (_Q2_122).x ) , 1E-07 ) ) ));
				float temp_output_3252_0 = (lerpResult3251).r;
				float temp_output_3279_0 = max( 0.003 , ( temp_output_3252_0 * temp_output_3252_0 ) );
				float temp_output_3280_0 = ( temp_output_3279_0 * temp_output_3279_0 );
				float In03255 = lerpResult3220.x;
				float4 localURP_Surface_V3255 = URP_Surface_V3255( In03255 );
				float3 temp_output_3256_0 = (localURP_Surface_V3255).xyz;
				float4 I03257 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Direction3257 = URP_MainLight_Direction3257( I03257 );
				float3 temp_output_3258_0 = (localURP_MainLight_Direction3257).xyz;
				float3 temp_output_3261_0 = ( temp_output_3256_0 + temp_output_3258_0 );
				float dotResult3262 = dot( temp_output_3261_0 , temp_output_3261_0 );
				float3 temp_output_3266_0 = ( temp_output_3261_0 / sqrt( max( dotResult3262 , 1E-12 ) ) );
				float dotResult3273 = dot( lerpResult3220 , temp_output_3266_0 );
				float temp_output_3274_0 = saturate( dotResult3273 );
				float temp_output_3286_0 = ( ( ( temp_output_3274_0 * temp_output_3274_0 ) * ( temp_output_3280_0 - 1.0 ) ) + 1.0 );
				float dotResult3271 = dot( lerpResult3220 , temp_output_3258_0 );
				float temp_output_3272_0 = saturate( dotResult3271 );
				float dotResult3268 = dot( lerpResult3220 , temp_output_3256_0 );
				float temp_output_3270_0 = max( 0.001 , abs( dotResult3268 ) );
				float3 temp_output_3253_0 = (_Q2_133).rgb;
				float dotResult3275 = dot( temp_output_3256_0 , temp_output_3266_0 );
				float temp_output_3311_0 = ( 1.0 - saturate( dotResult3275 ) );
				float temp_output_3312_0 = ( temp_output_3311_0 * temp_output_3311_0 );
				float4 I03259 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3259 = URP_MainLight_Shadowed_Radiance3259( I03259 );
				float4 I03323 = float4( lerpResult3220 , 0.0 );
				float4 temp_cast_31 = (temp_output_3252_0).xxxx;
				float4 I13323 = temp_cast_31;
				float4 I23323 = float4( temp_output_3253_0 , 0.0 );
				float4 localURP_Additional_Specular_Loop3323 = URP_Additional_Specular_Loop3323( I03323 , I13323 , I23323 );
				float dotResult3331 = dot( lerpResult3220 , temp_output_3256_0 );
				float temp_output_3333_0 = ( 1.0 - saturate( dotResult3331 ) );
				float temp_output_3334_0 = ( temp_output_3333_0 * temp_output_3333_0 );
				float3 temp_output_3338_0 = ( temp_output_3253_0 + ( ( 1.0 - temp_output_3253_0 ) * ( ( temp_output_3334_0 * temp_output_3334_0 ) * temp_output_3333_0 ) ) );
				float4 I03328 = float4( reflect( ( temp_output_3256_0 * -1.0 ) , lerpResult3220 ) , 0.0 );
				float4 temp_cast_34 = (temp_output_3252_0).xxxx;
				float4 I13328 = temp_cast_34;
				float4 localURP_Reflection_Probe3328 = URP_Reflection_Probe3328( I03328 , I13328 );
				float3 lerpResult3346 = lerp( ( temp_output_3222_0 * temp_output_3338_0 ) , ( (localURP_Reflection_Probe3328).xyz * temp_output_3338_0 ) , saturate( temp_output_3221_0 ));
				float temp_output_3350_0 = saturate( ( 1.0 - (_Q2_135).x ) );
				float temp_output_3373_0 = (_Q2_137).x;
				float temp_output_3393_0 = max( 0.003 , ( temp_output_3373_0 * temp_output_3373_0 ) );
				float temp_output_3394_0 = ( temp_output_3393_0 * temp_output_3393_0 );
				float3 temp_output_3357_0 = (_Q2_138).rgb;
				float dotResult3361 = dot( temp_output_3357_0 , temp_output_3357_0 );
				float dotResult3359 = dot( temp_output_3357_0 , temp_output_3357_0 );
				float3 lerpResult3366 = lerp( lerpResult3220 , ( temp_output_3357_0 / sqrt( max( dotResult3361 , 1E-12 ) ) ) , step( 1E-08 , dotResult3359 ));
				float In03367 = appendResult3088.x;
				float4 localURP_Surface_V3367 = URP_Surface_V3367( In03367 );
				float3 temp_output_3368_0 = (localURP_Surface_V3367).xyz;
				float4 I03369 = appendResult3088;
				float4 localURP_MainLight_Direction3369 = URP_MainLight_Direction3369( I03369 );
				float3 temp_output_3370_0 = (localURP_MainLight_Direction3369).xyz;
				float3 temp_output_3375_0 = ( temp_output_3368_0 + temp_output_3370_0 );
				float dotResult3376 = dot( temp_output_3375_0 , temp_output_3375_0 );
				float3 temp_output_3380_0 = ( temp_output_3375_0 / sqrt( max( dotResult3376 , 1E-12 ) ) );
				float dotResult3387 = dot( lerpResult3366 , temp_output_3380_0 );
				float temp_output_3388_0 = saturate( dotResult3387 );
				float temp_output_3400_0 = ( ( ( temp_output_3388_0 * temp_output_3388_0 ) * ( temp_output_3394_0 - 1.0 ) ) + 1.0 );
				float dotResult3385 = dot( lerpResult3366 , temp_output_3370_0 );
				float temp_output_3386_0 = saturate( dotResult3385 );
				float dotResult3382 = dot( lerpResult3366 , temp_output_3368_0 );
				float temp_output_3384_0 = max( 0.001 , abs( dotResult3382 ) );
				float3 _Vector7 = float3(0.04,0.04,0.04);
				float dotResult3389 = dot( temp_output_3368_0 , temp_output_3380_0 );
				float temp_output_3425_0 = ( 1.0 - saturate( dotResult3389 ) );
				float temp_output_3426_0 = ( temp_output_3425_0 * temp_output_3425_0 );
				float4 I03371 = appendResult3088;
				float4 localURP_MainLight_Radiance3371 = URP_MainLight_Radiance3371( I03371 );
				float4 appendResult3440 = (float4(( ( ( ( ( (_Q2_132).rgb * ( ( ( (localURP_MainLight_Shadowed_Radiance3225).xyz * saturate( dotResult3231 ) ) + (localURP_Additional_Diffuse3227).xyz ) + lerpResult3236 ) ) + ( ( ( ( ( min( ( ( ( temp_output_3280_0 / ( ( 3.141593 * ( temp_output_3286_0 * temp_output_3286_0 ) ) + 1E-07 ) ) * ( 0.5 / max( ( ( temp_output_3272_0 * sqrt( ( ( ( temp_output_3270_0 * temp_output_3270_0 ) * ( 1.0 - temp_output_3280_0 ) ) + temp_output_3280_0 ) ) ) + ( temp_output_3270_0 * sqrt( ( ( ( temp_output_3272_0 * temp_output_3272_0 ) * ( 1.0 - temp_output_3280_0 ) ) + temp_output_3280_0 ) ) ) ) , 1E-05 ) ) ) * temp_output_3272_0 ) , 20.0 ) * ( temp_output_3253_0 + ( ( 1.0 - temp_output_3253_0 ) * ( ( temp_output_3312_0 * temp_output_3312_0 ) * temp_output_3311_0 ) ) ) ) * (localURP_MainLight_Shadowed_Radiance3259).xyz ) + (localURP_Additional_Specular_Loop3323).xyz ) * max( 0.0 , (_Q2_SpecularScale).x ) ) + lerpResult3346 ) ) + (_Q2_134).rgb ) * temp_output_3350_0 ) + ( ( ( min( ( ( ( temp_output_3394_0 / ( ( 3.141593 * ( temp_output_3400_0 * temp_output_3400_0 ) ) + 1E-07 ) ) * ( 0.5 / max( ( ( temp_output_3386_0 * sqrt( ( ( ( temp_output_3384_0 * temp_output_3384_0 ) * ( 1.0 - temp_output_3394_0 ) ) + temp_output_3394_0 ) ) ) + ( temp_output_3384_0 * sqrt( ( ( ( temp_output_3386_0 * temp_output_3386_0 ) * ( 1.0 - temp_output_3394_0 ) ) + temp_output_3394_0 ) ) ) ) , 1E-05 ) ) ) * temp_output_3386_0 ) , 20.0 ) * ( _Vector7 + ( ( 1.0 - _Vector7 ) * ( ( temp_output_3426_0 * temp_output_3426_0 ) * temp_output_3425_0 ) ) ) ) * (localURP_MainLight_Radiance3371).xyz ) * (_Q2_136).x ) ) , temp_output_3350_0));
				float dotResult3443 = dot( (appendResult3440).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3453 = lerp( _Q2_141 , _Q2_143 , saturate( ( ( dotResult3443 - (_Q2_140).x ) / max( ( (_Q2_142).x - (_Q2_140).x ) , 1E-07 ) ) ));
				float dotResult3456 = dot( (_Q2_145).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3461 = lerp( float3(1,1,1) , (lerpResult3453).rgb , saturate( dotResult3456 ));
				float4 appendResult3464 = (float4(( (lerpResult3208).rgb * lerpResult3461 ) , (lerpResult3208).a));
				float dotResult3468 = dot( ((localHM_Cubic113).zzzz).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3478 = lerp( _Q2_149 , _Q2_151 , saturate( ( ( dotResult3468 - (_Q2_148).x ) / max( ( (_Q2_150).x - (_Q2_148).x ) , 1E-07 ) ) ));
				float dotResult3481 = dot( (_Q2_153).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3486 = lerp( float3(1,1,1) , (lerpResult3478).rgb , saturate( dotResult3481 ));
				float4 appendResult3489 = (float4(( (appendResult3464).xyz * lerpResult3486 ) , (appendResult3464).w));
				float dotResult3492 = dot( (appendResult3489).xyz , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3498 = lerp( (lerpResult3158).xyz , max( (lerpResult3158).xyz , (appendResult3194).xyz ) , ( saturate( dotResult3492 ) * _Q2_OriginalHighlightEnabled ));
				float4 appendResult3500 = (float4(lerpResult3498 , (lerpResult3158).w));
				float3 hsvTorgb3506 = HSVToRGB( float3(((appendResult3129).xxxx).x,((appendResult3129).yyyy).x,(_Q2_191).x) );
				float4 appendResult3508 = (float4(hsvTorgb3506 , 1.0));
				float dotResult3511 = dot( (_Q2_193).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3516 = lerp( float3(1,1,1) , (appendResult3508).xyz , saturate( dotResult3511 ));
				float4 appendResult3519 = (float4(( (appendResult3500).xyz * lerpResult3516 ) , (appendResult3500).w));
				float4 temp_cast_36 = (_Q2_101).xxxx;
				float4 I0102 = temp_cast_36;
				float4 I1102 = localSurface_Inputs2000;
				TEXTURE2D(I2102) = _Tex3;
				float4 localFTM_Cubic102 = FTM_Cubic102( I0102 , I1102 , I2102 );
				float dotResult3003 = dot( ((localFTM_Cubic102).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3013 = lerp( _Q2_106 , _Q2_108 , saturate( ( ( dotResult3003 - (_Q2_105).x ) / max( ( (_Q2_107).x - (_Q2_105).x ) , 1E-07 ) ) ));
				float dotResult3016 = dot( (lerpResult3013).rgb , float3(0.2126,0.7152,0.0722) );
				float temp_output_3017_0 = saturate( dotResult3016 );
				float3 lerpResult3528 = lerp( ( (appendResult3020).xyz * (appendResult3020).w ) , (appendResult3519).xyz , temp_output_3017_0);
				float dotResult3522 = dot( (appendResult3020).xyz , float3(0.2126,0.7152,0.0722) );
				float4 appendResult3535 = (float4(lerpResult3528 , ( 1.0 - ( ( ( 1.0 - temp_output_3017_0 ) * ( 1.0 - (appendResult3020).w ) ) * saturate( dotResult3522 ) ) )));
				float4 I02020 = appendResult3535;
				float4 localURP_Exact_Screen_UV2030 = ( float4(GetNormalizedScreenSpaceUV(input.positionCS),0,0) );
				float4 I12020 = localURP_Exact_Screen_UV2030;
				float4 localPreserve_Current_RGBA2020 = Preserve_Current_RGBA2020( I02020 , I12020 );
				

				float3 Normal = float3(0, 0, 1);
				float Alpha = (localPreserve_Current_RGBA2020).w;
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
			float4 _Q2_132;
			float4 _Q2_123;
			float4 _Q2_119;
			float4 _Q2_117;
			float4 _Q2_106;
			float4 _Q2_125;
			float4 _Q2_133;
			float4 _HairStrandTiling;
			float4 _Q2_165;
			float4 _Q2_134;
			float4 _HairCenterOffset;
			float4 _Q2_143;
			float4 _Q2_SourceWorld;
			float4 _Q2_138;
			float4 _HairFringeColorA;
			float4 _Q2_108;
			float4 _Q2_151;
			float4 _Q2_149;
			float4 _HairHighlightColor;
			float4 _HairUndercoatColor;
			float4 _HairFringeColorB;
			float4 _Q2_141;
			float4 _Q2_161;
			float4 _Q2_163;
			float4 _Q2_155;
			float _HairUndercoatWidth;
			float _HairUVFlowAxis;
			float _Q2_107;
			float _Q2_105;
			float _HairRadialNormalBlend;
			float _Q2_101;
			float _HairDetailNormalStrength;
			float _HairStrandUV;
			float _HairViewOffsetDown;
			float _HairLightTiltLeftMax;
			float _HairHighlightStrength;
			float _HairSecondaryStrength;
			float _HairSecondaryOffset;
			float _HairSecondaryWidth;
			float _HairHighlightWidth;
			float _HairChromaticTint;
			float _HairFringeStrengthB;
			float _HairFringeStrengthA;
			float _HairUVFlowStrength;
			float _HairUndercoatStrength;
			float _HairDiffuseNormalInfluence;
			float _HairBandViewFalloff;
			float _HairStrandNoise;
			float _HairNoiseUV;
			float _HairUndercoatOffset;
			float _HairHighlightShift;
			float _HairViewOffsetUp;
			float _HairLightTiltRightMax;
			float _HairHighlightDarkInfluence;
			float _Q2_193;
			float _Q2_142;
			float _Q2_OriginalHighlightEnabled;
			float _Q2_164;
			float _Q2_162;
			float _Q2_160;
			float _Q2_LightingScale;
			float _Q2_SceneEnvironment;
			float _Q2_130;
			float _Q2_127;
			float _Q2_180;
			float _Q2_177;
			float _Q2_175;
			float _Q2_174;
			float _Q2_172;
			float _Q2_171;
			float _Q2_170;
			float _Q2_169;
			float _Q2_167;
			float _Q2_176;
			float _Q2_181;
			float _Q2_182;
			float _Q2_183;
			float _Q2_153;
			float _Q2_150;
			float _Q2_148;
			float _Q2_145;
			float _HairHighlightDebug;
			float _Q2_140;
			float _Q2_136;
			float _Q2_137;
			float _Q2_135;
			float _Q2_SpecularScale;
			float _Q2_124;
			float _Q2_122;
			float _Q2_118;
			float _Q2_116;
			float _Q2_112;
			float _Q2_185;
			float _Q2_186;
			float _Q2_191;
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

			TEXTURE2D(_Tex0);
			TEXTURE2D(_Tex1);
			TEXTURE2D(_Tex2);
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
			
			float4 HM_Cubic113( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex2,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex2_TexelSize);
			}
			
			float4 URP_Surface_geoN3209( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3225( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_MainLight_Direction3223( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_Additional_Diffuse3227( float4 I0 )
			{
				return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0);
			}
			
			float4 URP_SphericalHarmonics3229( float4 I0 )
			{
				return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0);
			}
			
			float4 URP_Surface_V3255( float In0 )
			{
				return float4(Q2Ctx.V,0);
			}
			
			float4 URP_MainLight_Direction3257( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3259( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_Additional_Specular_Loop3323( float4 I0, float4 I1, float4 I2 )
			{
				return float4(Q2AdditionalSpecular(Q2Ctx,I0.xyz,I1.x,I2.xyz),0);
			}
			
			float4 URP_Reflection_Probe3328( float4 I0, float4 I1 )
			{
				return float4(GlossyEnvironmentReflection(I0.xyz,Q2Ctx.posWS,I1.x,Q2Ctx.ao),0);
			}
			
			float4 URP_Surface_V3367( float In0 )
			{
				return float4(Q2Ctx.V,0);
			}
			
			float4 URP_MainLight_Direction3369( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_MainLight_Radiance3371( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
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
				float4 I1168 = localSurface_Inputs2000;
				TEXTURE2D(I2168) = _Tex0;
				float4 localDiffuse_Texture_Linear168 = Diffuse_Texture_Linear168( I0168 , I1168 , I2168 );
				float3 hsvTorgb3022 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3036 = HSVToRGB( float3(frac( ( ( (hsvTorgb3022).x + (_Q2_169).x ) - 0.5 ) ),saturate( ( (hsvTorgb3022).y * (_Q2_170).x ) ),( (hsvTorgb3022).z * (_Q2_171).x )) );
				float3 lerpResult3039 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3036 , (_Q2_172).x);
				float4 appendResult3041 = (float4(lerpResult3039 , (localDiffuse_Texture_Linear168).w));
				float3 hsvTorgb3043 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3057 = HSVToRGB( float3(frac( ( ( (hsvTorgb3043).x + (_Q2_174).x ) - 0.5 ) ),saturate( ( (hsvTorgb3043).y * (_Q2_175).x ) ),( (hsvTorgb3043).z * (_Q2_176).x )) );
				float3 lerpResult3060 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3057 , (_Q2_177).x);
				float4 appendResult3062 = (float4(lerpResult3060 , (localDiffuse_Texture_Linear168).w));
				float4 temp_cast_13 = (_Q2_127).xxxx;
				float4 I0128 = temp_cast_13;
				float4 I1128 = localSurface_Inputs2000;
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
				float In03089 = appendResult3088.x;
				float4 localURP_Surface_geoN3089 = URP_Surface_geoN3089( In03089 );
				float3 temp_output_3091_0 = (appendResult3088).xyz;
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
				float3 hsvTorgb3127 = RGBToHSV( (appendResult3125).xyz );
				float4 appendResult3129 = (float4(hsvTorgb3127 , (appendResult3125).w));
				float dotResult3133 = dot( ((appendResult3129).zzzz).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3143 = lerp( _Q2_161 , _Q2_163 , saturate( ( ( dotResult3133 - (_Q2_160).x ) / max( ( (_Q2_162).x - (_Q2_160).x ) , 1E-07 ) ) ));
				float4 lerpResult3153 = lerp( lerpResult3143 , _Q2_165 , saturate( ( ( dotResult3133 - (_Q2_162).x ) / max( ( (_Q2_164).x - (_Q2_162).x ) , 1E-07 ) ) ));
				float dotResult3156 = dot( (lerpResult3153).rgb , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3158 = lerp( appendResult3041 , appendResult3062 , saturate( dotResult3156 ));
				float3 hsvTorgb3160 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3174 = HSVToRGB( float3(frac( ( ( (hsvTorgb3160).x + (_Q2_180).x ) - 0.5 ) ),saturate( ( (hsvTorgb3160).y * (_Q2_181).x ) ),( (hsvTorgb3160).z * (_Q2_182).x )) );
				float3 lerpResult3177 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3174 , (_Q2_183).x);
				float4 appendResult3179 = (float4(lerpResult3177 , (localDiffuse_Texture_Linear168).w));
				float4 appendResult3194 = (float4(max( float3(0,0,0) , ( ( (appendResult3179).xyz * ( 1.0 + (_Q2_186).x ) ) + ( (_Q2_185).x - ( (_Q2_186).x * 0.5 ) ) ) ) , (appendResult3179).w));
				float4 temp_cast_22 = (_Q2_112).xxxx;
				float4 I0113 = temp_cast_22;
				float4 I1113 = localSurface_Inputs2000;
				TEXTURE2D(I2113) = _Tex2;
				float4 localHM_Cubic113 = HM_Cubic113( I0113 , I1113 , I2113 );
				float dotResult3198 = dot( ((localHM_Cubic113).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3208 = lerp( _Q2_117 , _Q2_119 , saturate( ( ( dotResult3198 - (_Q2_116).x ) / max( ( (_Q2_118).x - (_Q2_116).x ) , 1E-07 ) ) ));
				float In03209 = appendResult3088.x;
				float4 localURP_Surface_geoN3209 = URP_Surface_geoN3209( In03209 );
				float3 temp_output_3211_0 = (appendResult3088).xyz;
				float dotResult3215 = dot( temp_output_3211_0 , temp_output_3211_0 );
				float dotResult3213 = dot( temp_output_3211_0 , temp_output_3211_0 );
				float3 lerpResult3220 = lerp( (localURP_Surface_geoN3209).xyz , ( temp_output_3211_0 / sqrt( max( dotResult3215 , 1E-12 ) ) ) , step( 1E-08 , dotResult3213 ));
				float4 I03225 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3225 = URP_MainLight_Shadowed_Radiance3225( I03225 );
				float4 I03223 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Direction3223 = URP_MainLight_Direction3223( I03223 );
				float dotResult3231 = dot( lerpResult3220 , (localURP_MainLight_Direction3223).xyz );
				float4 I03227 = float4( lerpResult3220 , 0.0 );
				float4 localURP_Additional_Diffuse3227 = URP_Additional_Diffuse3227( I03227 );
				float3 temp_output_3222_0 = (_Q2_SourceWorld).rgb;
				float4 I03229 = float4( lerpResult3220 , 0.0 );
				float4 localURP_SphericalHarmonics3229 = URP_SphericalHarmonics3229( I03229 );
				float temp_output_3221_0 = (_Q2_SceneEnvironment).x;
				float3 lerpResult3236 = lerp( temp_output_3222_0 , (localURP_SphericalHarmonics3229).xyz , saturate( temp_output_3221_0 ));
				float dotResult3241 = dot( ((localHM_Cubic113).yyyy).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3251 = lerp( _Q2_123 , _Q2_125 , saturate( ( ( dotResult3241 - (_Q2_122).x ) / max( ( (_Q2_124).x - (_Q2_122).x ) , 1E-07 ) ) ));
				float temp_output_3252_0 = (lerpResult3251).r;
				float temp_output_3279_0 = max( 0.003 , ( temp_output_3252_0 * temp_output_3252_0 ) );
				float temp_output_3280_0 = ( temp_output_3279_0 * temp_output_3279_0 );
				float In03255 = lerpResult3220.x;
				float4 localURP_Surface_V3255 = URP_Surface_V3255( In03255 );
				float3 temp_output_3256_0 = (localURP_Surface_V3255).xyz;
				float4 I03257 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Direction3257 = URP_MainLight_Direction3257( I03257 );
				float3 temp_output_3258_0 = (localURP_MainLight_Direction3257).xyz;
				float3 temp_output_3261_0 = ( temp_output_3256_0 + temp_output_3258_0 );
				float dotResult3262 = dot( temp_output_3261_0 , temp_output_3261_0 );
				float3 temp_output_3266_0 = ( temp_output_3261_0 / sqrt( max( dotResult3262 , 1E-12 ) ) );
				float dotResult3273 = dot( lerpResult3220 , temp_output_3266_0 );
				float temp_output_3274_0 = saturate( dotResult3273 );
				float temp_output_3286_0 = ( ( ( temp_output_3274_0 * temp_output_3274_0 ) * ( temp_output_3280_0 - 1.0 ) ) + 1.0 );
				float dotResult3271 = dot( lerpResult3220 , temp_output_3258_0 );
				float temp_output_3272_0 = saturate( dotResult3271 );
				float dotResult3268 = dot( lerpResult3220 , temp_output_3256_0 );
				float temp_output_3270_0 = max( 0.001 , abs( dotResult3268 ) );
				float3 temp_output_3253_0 = (_Q2_133).rgb;
				float dotResult3275 = dot( temp_output_3256_0 , temp_output_3266_0 );
				float temp_output_3311_0 = ( 1.0 - saturate( dotResult3275 ) );
				float temp_output_3312_0 = ( temp_output_3311_0 * temp_output_3311_0 );
				float4 I03259 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3259 = URP_MainLight_Shadowed_Radiance3259( I03259 );
				float4 I03323 = float4( lerpResult3220 , 0.0 );
				float4 temp_cast_32 = (temp_output_3252_0).xxxx;
				float4 I13323 = temp_cast_32;
				float4 I23323 = float4( temp_output_3253_0 , 0.0 );
				float4 localURP_Additional_Specular_Loop3323 = URP_Additional_Specular_Loop3323( I03323 , I13323 , I23323 );
				float dotResult3331 = dot( lerpResult3220 , temp_output_3256_0 );
				float temp_output_3333_0 = ( 1.0 - saturate( dotResult3331 ) );
				float temp_output_3334_0 = ( temp_output_3333_0 * temp_output_3333_0 );
				float3 temp_output_3338_0 = ( temp_output_3253_0 + ( ( 1.0 - temp_output_3253_0 ) * ( ( temp_output_3334_0 * temp_output_3334_0 ) * temp_output_3333_0 ) ) );
				float4 I03328 = float4( reflect( ( temp_output_3256_0 * -1.0 ) , lerpResult3220 ) , 0.0 );
				float4 temp_cast_35 = (temp_output_3252_0).xxxx;
				float4 I13328 = temp_cast_35;
				float4 localURP_Reflection_Probe3328 = URP_Reflection_Probe3328( I03328 , I13328 );
				float3 lerpResult3346 = lerp( ( temp_output_3222_0 * temp_output_3338_0 ) , ( (localURP_Reflection_Probe3328).xyz * temp_output_3338_0 ) , saturate( temp_output_3221_0 ));
				float temp_output_3350_0 = saturate( ( 1.0 - (_Q2_135).x ) );
				float temp_output_3373_0 = (_Q2_137).x;
				float temp_output_3393_0 = max( 0.003 , ( temp_output_3373_0 * temp_output_3373_0 ) );
				float temp_output_3394_0 = ( temp_output_3393_0 * temp_output_3393_0 );
				float3 temp_output_3357_0 = (_Q2_138).rgb;
				float dotResult3361 = dot( temp_output_3357_0 , temp_output_3357_0 );
				float dotResult3359 = dot( temp_output_3357_0 , temp_output_3357_0 );
				float3 lerpResult3366 = lerp( lerpResult3220 , ( temp_output_3357_0 / sqrt( max( dotResult3361 , 1E-12 ) ) ) , step( 1E-08 , dotResult3359 ));
				float In03367 = appendResult3088.x;
				float4 localURP_Surface_V3367 = URP_Surface_V3367( In03367 );
				float3 temp_output_3368_0 = (localURP_Surface_V3367).xyz;
				float4 I03369 = appendResult3088;
				float4 localURP_MainLight_Direction3369 = URP_MainLight_Direction3369( I03369 );
				float3 temp_output_3370_0 = (localURP_MainLight_Direction3369).xyz;
				float3 temp_output_3375_0 = ( temp_output_3368_0 + temp_output_3370_0 );
				float dotResult3376 = dot( temp_output_3375_0 , temp_output_3375_0 );
				float3 temp_output_3380_0 = ( temp_output_3375_0 / sqrt( max( dotResult3376 , 1E-12 ) ) );
				float dotResult3387 = dot( lerpResult3366 , temp_output_3380_0 );
				float temp_output_3388_0 = saturate( dotResult3387 );
				float temp_output_3400_0 = ( ( ( temp_output_3388_0 * temp_output_3388_0 ) * ( temp_output_3394_0 - 1.0 ) ) + 1.0 );
				float dotResult3385 = dot( lerpResult3366 , temp_output_3370_0 );
				float temp_output_3386_0 = saturate( dotResult3385 );
				float dotResult3382 = dot( lerpResult3366 , temp_output_3368_0 );
				float temp_output_3384_0 = max( 0.001 , abs( dotResult3382 ) );
				float3 _Vector7 = float3(0.04,0.04,0.04);
				float dotResult3389 = dot( temp_output_3368_0 , temp_output_3380_0 );
				float temp_output_3425_0 = ( 1.0 - saturate( dotResult3389 ) );
				float temp_output_3426_0 = ( temp_output_3425_0 * temp_output_3425_0 );
				float4 I03371 = appendResult3088;
				float4 localURP_MainLight_Radiance3371 = URP_MainLight_Radiance3371( I03371 );
				float4 appendResult3440 = (float4(( ( ( ( ( (_Q2_132).rgb * ( ( ( (localURP_MainLight_Shadowed_Radiance3225).xyz * saturate( dotResult3231 ) ) + (localURP_Additional_Diffuse3227).xyz ) + lerpResult3236 ) ) + ( ( ( ( ( min( ( ( ( temp_output_3280_0 / ( ( 3.141593 * ( temp_output_3286_0 * temp_output_3286_0 ) ) + 1E-07 ) ) * ( 0.5 / max( ( ( temp_output_3272_0 * sqrt( ( ( ( temp_output_3270_0 * temp_output_3270_0 ) * ( 1.0 - temp_output_3280_0 ) ) + temp_output_3280_0 ) ) ) + ( temp_output_3270_0 * sqrt( ( ( ( temp_output_3272_0 * temp_output_3272_0 ) * ( 1.0 - temp_output_3280_0 ) ) + temp_output_3280_0 ) ) ) ) , 1E-05 ) ) ) * temp_output_3272_0 ) , 20.0 ) * ( temp_output_3253_0 + ( ( 1.0 - temp_output_3253_0 ) * ( ( temp_output_3312_0 * temp_output_3312_0 ) * temp_output_3311_0 ) ) ) ) * (localURP_MainLight_Shadowed_Radiance3259).xyz ) + (localURP_Additional_Specular_Loop3323).xyz ) * max( 0.0 , (_Q2_SpecularScale).x ) ) + lerpResult3346 ) ) + (_Q2_134).rgb ) * temp_output_3350_0 ) + ( ( ( min( ( ( ( temp_output_3394_0 / ( ( 3.141593 * ( temp_output_3400_0 * temp_output_3400_0 ) ) + 1E-07 ) ) * ( 0.5 / max( ( ( temp_output_3386_0 * sqrt( ( ( ( temp_output_3384_0 * temp_output_3384_0 ) * ( 1.0 - temp_output_3394_0 ) ) + temp_output_3394_0 ) ) ) + ( temp_output_3384_0 * sqrt( ( ( ( temp_output_3386_0 * temp_output_3386_0 ) * ( 1.0 - temp_output_3394_0 ) ) + temp_output_3394_0 ) ) ) ) , 1E-05 ) ) ) * temp_output_3386_0 ) , 20.0 ) * ( _Vector7 + ( ( 1.0 - _Vector7 ) * ( ( temp_output_3426_0 * temp_output_3426_0 ) * temp_output_3425_0 ) ) ) ) * (localURP_MainLight_Radiance3371).xyz ) * (_Q2_136).x ) ) , temp_output_3350_0));
				float dotResult3443 = dot( (appendResult3440).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3453 = lerp( _Q2_141 , _Q2_143 , saturate( ( ( dotResult3443 - (_Q2_140).x ) / max( ( (_Q2_142).x - (_Q2_140).x ) , 1E-07 ) ) ));
				float dotResult3456 = dot( (_Q2_145).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3461 = lerp( float3(1,1,1) , (lerpResult3453).rgb , saturate( dotResult3456 ));
				float4 appendResult3464 = (float4(( (lerpResult3208).rgb * lerpResult3461 ) , (lerpResult3208).a));
				float dotResult3468 = dot( ((localHM_Cubic113).zzzz).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3478 = lerp( _Q2_149 , _Q2_151 , saturate( ( ( dotResult3468 - (_Q2_148).x ) / max( ( (_Q2_150).x - (_Q2_148).x ) , 1E-07 ) ) ));
				float dotResult3481 = dot( (_Q2_153).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3486 = lerp( float3(1,1,1) , (lerpResult3478).rgb , saturate( dotResult3481 ));
				float4 appendResult3489 = (float4(( (appendResult3464).xyz * lerpResult3486 ) , (appendResult3464).w));
				float dotResult3492 = dot( (appendResult3489).xyz , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3498 = lerp( (lerpResult3158).xyz , max( (lerpResult3158).xyz , (appendResult3194).xyz ) , ( saturate( dotResult3492 ) * _Q2_OriginalHighlightEnabled ));
				float4 appendResult3500 = (float4(lerpResult3498 , (lerpResult3158).w));
				float3 hsvTorgb3506 = HSVToRGB( float3(((appendResult3129).xxxx).x,((appendResult3129).yyyy).x,(_Q2_191).x) );
				float4 appendResult3508 = (float4(hsvTorgb3506 , 1.0));
				float dotResult3511 = dot( (_Q2_193).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3516 = lerp( float3(1,1,1) , (appendResult3508).xyz , saturate( dotResult3511 ));
				float4 appendResult3519 = (float4(( (appendResult3500).xyz * lerpResult3516 ) , (appendResult3500).w));
				float4 temp_cast_37 = (_Q2_101).xxxx;
				float4 I0102 = temp_cast_37;
				float4 I1102 = localSurface_Inputs2000;
				TEXTURE2D(I2102) = _Tex3;
				float4 localFTM_Cubic102 = FTM_Cubic102( I0102 , I1102 , I2102 );
				float dotResult3003 = dot( ((localFTM_Cubic102).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3013 = lerp( _Q2_106 , _Q2_108 , saturate( ( ( dotResult3003 - (_Q2_105).x ) / max( ( (_Q2_107).x - (_Q2_105).x ) , 1E-07 ) ) ));
				float dotResult3016 = dot( (lerpResult3013).rgb , float3(0.2126,0.7152,0.0722) );
				float temp_output_3017_0 = saturate( dotResult3016 );
				float3 lerpResult3528 = lerp( ( (appendResult3020).xyz * (appendResult3020).w ) , (appendResult3519).xyz , temp_output_3017_0);
				float dotResult3522 = dot( (appendResult3020).xyz , float3(0.2126,0.7152,0.0722) );
				float4 appendResult3535 = (float4(lerpResult3528 , ( 1.0 - ( ( ( 1.0 - temp_output_3017_0 ) * ( 1.0 - (appendResult3020).w ) ) * saturate( dotResult3522 ) ) )));
				float4 I02020 = appendResult3535;
				float4 localURP_Exact_Screen_UV2030 = ( float4(GetNormalizedScreenSpaceUV(input.positionCS),0,0) );
				float4 I12020 = localURP_Exact_Screen_UV2030;
				float4 localPreserve_Current_RGBA2020 = Preserve_Current_RGBA2020( I02020 , I12020 );
				float3 temp_output_10552_0 = (( localPreserve_Current_RGBA2020 * 1.0 )).xyz;
				float lerpResult10533 = lerp( 0.001 , 0.6 , ( saturate( _HairUndercoatWidth ) * saturate( _HairUndercoatWidth ) ));
				float4 I010012 = localSurface_Inputs2000;
				float4 localHeadForwardbinding10012 = HeadForwardbinding10012( I010012 );
				float3 temp_output_10013_0 = (localHeadForwardbinding10012).xyz;
				float4 I010014 = localSurface_Inputs2000;
				float4 localHeadRightbinding10014 = HeadRightbinding10014( I010014 );
				float3 temp_output_10015_0 = (localHeadRightbinding10014).xyz;
				float3 temp_output_10017_0 = cross( temp_output_10013_0 , temp_output_10015_0 );
				float dotResult10018 = dot( temp_output_10017_0 , temp_output_10017_0 );
				float3 temp_output_10022_0 = ( temp_output_10017_0 / sqrt( max( dotResult10018 , 1E-12 ) ) );
				float4 I010006 = localSurface_Inputs2000;
				float4 localURPposWS10006 = URPposWS10006( I010006 );
				float3 temp_output_10007_0 = (localURPposWS10006).xyz;
				float4 I010026 = localSurface_Inputs2000;
				float4 localMeshboundscenter10026 = Meshboundscenter10026( I010026 );
				float3 temp_output_10027_0 = (localMeshboundscenter10026).xyz;
				float4 I010016 = localSurface_Inputs2000;
				float4 localHeadOriginbinding10016 = HeadOriginbinding10016( I010016 );
				float temp_output_10023_0 = (localHeadOriginbinding10016).w;
				float temp_output_10025_0 = step( 1E-12 , temp_output_10023_0 );
				float3 lerpResult10040 = lerp( temp_output_10027_0 , ( (localHeadOriginbinding10016).xyz + ( temp_output_10023_0 * ( ( ( temp_output_10015_0 * (_HairCenterOffset).x ) + ( temp_output_10022_0 * (_HairCenterOffset).y ) ) + ( temp_output_10013_0 * (_HairCenterOffset).z ) ) ) ) , temp_output_10025_0);
				float3 temp_output_10042_0 = ( temp_output_10007_0 - lerpResult10040 );
				float dotResult10043 = dot( temp_output_10042_0 , temp_output_10042_0 );
				float4 I010008 = localSurface_Inputs2000;
				float4 localURPN10008 = URPN10008( I010008 );
				float3 temp_output_10009_0 = (localURPN10008).xyz;
				float3 lerpResult10049 = lerp( ( temp_output_10042_0 / sqrt( max( dotResult10043 , 1E-12 ) ) ) , temp_output_10009_0 , _HairRadialNormalBlend);
				float3 temp_output_10041_0 = (appendResult3088).xyz;
				float3 temp_output_10053_0 = ( lerpResult10049 + ( ( temp_output_10041_0 - temp_output_10009_0 ) * _HairDetailNormalStrength ) );
				float dotResult10054 = dot( temp_output_10053_0 , temp_output_10053_0 );
				float3 temp_output_10058_0 = ( temp_output_10053_0 / sqrt( max( dotResult10054 , 1E-12 ) ) );
				float dotResult10059 = dot( temp_output_10022_0 , temp_output_10058_0 );
				float3 temp_output_10061_0 = ( temp_output_10022_0 - ( temp_output_10058_0 * dotResult10059 ) );
				float dotResult10062 = dot( temp_output_10061_0 , temp_output_10061_0 );
				float3 temp_output_10066_0 = ( temp_output_10061_0 / sqrt( max( dotResult10062 , 1E-12 ) ) );
				float4 I010104 = localSurface_Inputs2000;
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
				float4 I010108 = localSurface_Inputs2000;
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
				float4 I010408 = localSurface_Inputs2000;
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
				float4 I010010 = localSurface_Inputs2000;
				float4 localURPV10010 = URPV10010( I010010 );
				float3 temp_output_10011_0 = (localURPV10010).xyz;
				float dotResult14032 = dot( temp_output_10011_0 , temp_output_10011_0 );
				float3 temp_output_14036_0 = ( temp_output_10011_0 / sqrt( max( dotResult14032 , 1E-12 ) ) );
				float dotResult14037 = dot( temp_output_14036_0 , temp_output_14009_0 );
				float clampResult14040 = clamp( dotResult14037 , -1.0 , 1.0 );
				float clampResult14053 = clamp( sin( ( 0.5 * asin( clampResult14040 ) ) ) , ( -1.0 * max( _HairViewOffsetDown , 0.0 ) ) , max( _HairViewOffsetUp , 0.0 ) );
				float temp_output_14054_0 = ( dotResult14031 + clampResult14053 );
				float4 temp_cast_38 = (_HairNoiseUV).xxxx;
				float4 I010161 = temp_cast_38;
				float4 I110161 = localSurface_Inputs2000;
				float4 localSelectnoiseUV10161 = SelectnoiseUV10161( I010161 , I110161 );
				float2 temp_output_10165_0 = ( (localSelectnoiseUV10161).xy * (_HairStrandTiling).xy );
				float3 temp_output_10172_0 = ( ( float3(1,0,0) * (temp_output_10165_0).x ) + ( float3(0,1,0) * (temp_output_10165_0).y ) );
				float3 temp_output_10173_0 = floor( temp_output_10172_0 );
				float dotResult10184 = dot( ( temp_output_10173_0 + float3(0,0,0) ) , float3(127.1,311.7,74.7) );
				float dotResult10192 = dot( ( temp_output_10173_0 + float3(1,0,0) ) , float3(127.1,311.7,74.7) );
				float3 temp_output_10174_0 = frac( temp_output_10172_0 );
				float3 temp_cast_39 = (3.0).xxx;
				float3 temp_output_10180_0 = ( ( temp_output_10174_0 * temp_output_10174_0 ) * ( temp_cast_39 - ( 2.0 * temp_output_10174_0 ) ) );
				float lerpResult10246 = lerp( frac( ( sin( dotResult10184 ) * 43758.55 ) ) , frac( ( sin( dotResult10192 ) * 43758.55 ) ) , (temp_output_10180_0).x);
				float dotResult10200 = dot( ( temp_output_10173_0 + float3(0,1,0) ) , float3(127.1,311.7,74.7) );
				float dotResult10208 = dot( ( temp_output_10173_0 + float3(1,1,0) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_40 = (3.0).xxx;
				float lerpResult10248 = lerp( frac( ( sin( dotResult10200 ) * 43758.55 ) ) , frac( ( sin( dotResult10208 ) * 43758.55 ) ) , (temp_output_10180_0).x);
				float3 temp_cast_41 = (3.0).xxx;
				float lerpResult10250 = lerp( lerpResult10246 , lerpResult10248 , (temp_output_10180_0).y);
				float dotResult10216 = dot( ( temp_output_10173_0 + float3(0,0,1) ) , float3(127.1,311.7,74.7) );
				float dotResult10224 = dot( ( temp_output_10173_0 + float3(1,0,1) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_42 = (3.0).xxx;
				float lerpResult10252 = lerp( frac( ( sin( dotResult10216 ) * 43758.55 ) ) , frac( ( sin( dotResult10224 ) * 43758.55 ) ) , (temp_output_10180_0).x);
				float dotResult10232 = dot( ( temp_output_10173_0 + float3(0,1,1) ) , float3(127.1,311.7,74.7) );
				float dotResult10240 = dot( ( temp_output_10173_0 + float3(1,1,1) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_43 = (3.0).xxx;
				float lerpResult10254 = lerp( frac( ( sin( dotResult10232 ) * 43758.55 ) ) , frac( ( sin( dotResult10240 ) * 43758.55 ) ) , (temp_output_10180_0).x);
				float3 temp_cast_44 = (3.0).xxx;
				float lerpResult10256 = lerp( lerpResult10252 , lerpResult10254 , (temp_output_10180_0).y);
				float3 temp_cast_45 = (3.0).xxx;
				float lerpResult10258 = lerp( lerpResult10250 , lerpResult10256 , (temp_output_10180_0).z);
				float3 temp_output_10263_0 = ( ( temp_output_10172_0 * 2.03 ) + 17.1 );
				float3 temp_output_10264_0 = floor( temp_output_10263_0 );
				float dotResult10275 = dot( ( temp_output_10264_0 + float3(0,0,0) ) , float3(127.1,311.7,74.7) );
				float dotResult10283 = dot( ( temp_output_10264_0 + float3(1,0,0) ) , float3(127.1,311.7,74.7) );
				float3 temp_output_10265_0 = frac( temp_output_10263_0 );
				float3 temp_cast_46 = (3.0).xxx;
				float3 temp_output_10271_0 = ( ( temp_output_10265_0 * temp_output_10265_0 ) * ( temp_cast_46 - ( 2.0 * temp_output_10265_0 ) ) );
				float lerpResult10337 = lerp( frac( ( sin( dotResult10275 ) * 43758.55 ) ) , frac( ( sin( dotResult10283 ) * 43758.55 ) ) , (temp_output_10271_0).x);
				float dotResult10291 = dot( ( temp_output_10264_0 + float3(0,1,0) ) , float3(127.1,311.7,74.7) );
				float dotResult10299 = dot( ( temp_output_10264_0 + float3(1,1,0) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_47 = (3.0).xxx;
				float lerpResult10339 = lerp( frac( ( sin( dotResult10291 ) * 43758.55 ) ) , frac( ( sin( dotResult10299 ) * 43758.55 ) ) , (temp_output_10271_0).x);
				float3 temp_cast_48 = (3.0).xxx;
				float lerpResult10341 = lerp( lerpResult10337 , lerpResult10339 , (temp_output_10271_0).y);
				float dotResult10307 = dot( ( temp_output_10264_0 + float3(0,0,1) ) , float3(127.1,311.7,74.7) );
				float dotResult10315 = dot( ( temp_output_10264_0 + float3(1,0,1) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_49 = (3.0).xxx;
				float lerpResult10343 = lerp( frac( ( sin( dotResult10307 ) * 43758.55 ) ) , frac( ( sin( dotResult10315 ) * 43758.55 ) ) , (temp_output_10271_0).x);
				float dotResult10323 = dot( ( temp_output_10264_0 + float3(0,1,1) ) , float3(127.1,311.7,74.7) );
				float dotResult10331 = dot( ( temp_output_10264_0 + float3(1,1,1) ) , float3(127.1,311.7,74.7) );
				float3 temp_cast_50 = (3.0).xxx;
				float lerpResult10345 = lerp( frac( ( sin( dotResult10323 ) * 43758.55 ) ) , frac( ( sin( dotResult10331 ) * 43758.55 ) ) , (temp_output_10271_0).x);
				float3 temp_cast_51 = (3.0).xxx;
				float lerpResult10347 = lerp( lerpResult10343 , lerpResult10345 , (temp_output_10271_0).y);
				float3 temp_cast_52 = (3.0).xxx;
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
				float dotResult10436 = dot( (lerpResult3153).rgb , float3(0.2126,0.7152,0.0722) );
				float dotResult10432 = dot( (localDiffuse_Texture_Linear168).xyz , float3(0.2126,0.7152,0.0722) );
				float smoothstepResult10433 = smoothstep( 0.015 , 0.18 , dotResult10432);
				float4 I010416 = localSurface_Inputs2000;
				float4 localURPgeoN10416 = URPgeoN10416( I010416 );
				float3 lerpResult10419 = lerp( (localURPgeoN10416).xyz , temp_output_10041_0 , _HairDiffuseNormalInfluence);
				float dotResult10420 = dot( lerpResult10419 , lerpResult10419 );
				float dotResult10426 = dot( ( lerpResult10419 / sqrt( max( dotResult10420 , 1E-12 ) ) ) , (localURPmainlight10408).xyz );
				float smoothstepResult10427 = smoothstep( -0.05 , 0.2 , dotResult10426);
				float4 I010411 = localSurface_Inputs2000;
				float4 localURPshadowvisibility10411 = URPshadowvisibility10411( I010411 );
				float temp_output_10413_0 = saturate( (localURPshadowvisibility10411).x );
				float temp_output_10443_0 = min( min( saturate( ( 1.0 - saturate( dotResult10436 ) ) ) , saturate( smoothstepResult10433 ) ) , min( smoothstepResult10427 , temp_output_10413_0 ) );
				float lerpResult10451 = lerp( 1.0 , temp_output_10443_0 , saturate( _HairHighlightDarkInfluence ));
				float4 I010409 = localSurface_Inputs2000;
				float4 localURPmainlightcolour10409 = URPmainlightcolour10409( I010409 );
				float3 temp_output_10410_0 = (localURPmainlightcolour10409).xyz;
				float temp_output_10457_0 = ( ( ( pow( max( ( saturate( dotResult15077 ) * sqrt( saturate( ( 1.0 - ( dotResult15056 * dotResult15056 ) ) ) ) ) , 1E-06 ) , ( exp2( ( 5.0 * saturate( _HairBandViewFalloff ) ) ) - 1.0 ) ) * lerpResult10451 ) * (localURPmainlight10408).w ) * step( 0.0001 , max( (temp_output_10410_0).x , max( (temp_output_10410_0).y , (temp_output_10410_0).z ) ) ) );
				float temp_output_10551_0 = ( ( ( lerpResult10533 / sqrt( temp_output_10542_0 ) ) * exp( ( ( -0.5 * ( temp_output_10526_0 * temp_output_10526_0 ) ) / temp_output_10542_0 ) ) ) * temp_output_10457_0 );
				float3 lerpResult10558 = lerp( temp_output_10552_0 , (_HairUndercoatColor).rgb , saturate( ( temp_output_10551_0 * _HairUndercoatStrength ) ));
				float3 _Vector61 = float3(1,1,1);
				float3 lerpResult13008 = lerp( _Vector61 , (_HairFringeColorA).rgb , saturate( _HairFringeStrengthA ));
				float3 lerpResult13009 = lerp( _Vector61 , (_HairFringeColorB).rgb , saturate( _HairFringeStrengthB ));
				float temp_output_10466_0 = ( ( temp_output_14054_0 + _HairHighlightShift ) + temp_output_10359_0 );
				float smoothstepResult10574 = smoothstep( -0.12 , 0.12 , temp_output_10466_0);
				float3 lerpResult10575 = lerp( lerpResult13008 , lerpResult13009 , smoothstepResult10574);
				float3 lerpResult10578 = lerp( _Vector61 , lerpResult10575 , _HairChromaticTint);
				float3 temp_output_10579_0 = ( (_HairHighlightColor).rgb * lerpResult10578 );
				float3 temp_cast_53 = (0.0).xxx;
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
				float3 temp_cast_54 = (0.0).xxx;
				float3 temp_cast_55 = (0.0).xxx;
				float dotResult10565 = dot( max( temp_output_10410_0 , temp_cast_55 ) , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult10592 = lerp( ( lerpResult10558 + ( max( ( temp_output_10579_0 - lerpResult10558 ) , temp_cast_53 ) * saturate( ( ( temp_output_10520_0 * _HairHighlightStrength ) * ( max( temp_output_10410_0 , temp_cast_54 ) / ( 1.0 + ( dotResult10565 * 0.5 ) ) ) ) ) ) ) , ( temp_output_10579_0 * temp_output_10520_0 ) , step( 0.5 , _HairHighlightDebug ));
				float3 temp_cast_56 = (temp_output_10457_0).xxx;
				float3 lerpResult10595 = lerp( lerpResult10592 , temp_cast_56 , step( 1.5 , _HairHighlightDebug ));
				float3 temp_cast_57 = (temp_output_10413_0).xxx;
				float3 lerpResult10598 = lerp( lerpResult10595 , temp_cast_57 , step( 2.5 , _HairHighlightDebug ));
				float3 temp_cast_58 = (temp_output_10551_0).xxx;
				float3 lerpResult10601 = lerp( lerpResult10598 , temp_cast_58 , step( 3.5 , _HairHighlightDebug ));
				float3 temp_cast_59 = (( temp_output_10353_0 * temp_output_10457_0 )).xxx;
				float3 lerpResult10605 = lerp( lerpResult10601 , temp_cast_59 , step( 4.5 , _HairHighlightDebug ));
				float3 lerpResult10612 = lerp( lerpResult10605 , ( ( lerpResult10159 * 0.5 ) + 0.5 ) , step( 5.5 , _HairHighlightDebug ));
				float3 temp_cast_60 = (( 0.5 + temp_output_10359_0 )).xxx;
				float3 lerpResult10617 = lerp( lerpResult10612 , temp_cast_60 , step( 7.5 , _HairHighlightDebug ));
				float3 temp_cast_61 = (temp_output_10443_0).xxx;
				float3 lerpResult10620 = lerp( lerpResult10617 , temp_cast_61 , step( 8.5 , _HairHighlightDebug ));
				float3 temp_cast_62 = (1.0).xxx;
				float3 lerpResult10624 = lerp( lerpResult10620 , temp_cast_62 , step( 9.5 , _HairHighlightDebug ));
				float3 lerpResult10633 = lerp( temp_output_10552_0 , lerpResult10624 , ( step( 0.5 , _HairHighlightEnabled ) * max( step( 1E-12 , _HairHighlightStrength ) , step( 0.5 , _HairHighlightDebug ) ) ));
				
				float3 temp_cast_63 = (0.0).xxx;
				

				float3 BaseColor = temp_cast_0;
				float3 Normal = float3(0, 0, 1);
				float3 Emission = lerpResult10633;
				float3 Specular = temp_cast_63;
				float Metallic = 0;
				float Smoothness = 0.0;
				float Occlusion = 0.0;
				float Alpha = (localPreserve_Current_RGBA2020).w;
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
			float4 _Q2_132;
			float4 _Q2_123;
			float4 _Q2_119;
			float4 _Q2_117;
			float4 _Q2_106;
			float4 _Q2_125;
			float4 _Q2_133;
			float4 _HairStrandTiling;
			float4 _Q2_165;
			float4 _Q2_134;
			float4 _HairCenterOffset;
			float4 _Q2_143;
			float4 _Q2_SourceWorld;
			float4 _Q2_138;
			float4 _HairFringeColorA;
			float4 _Q2_108;
			float4 _Q2_151;
			float4 _Q2_149;
			float4 _HairHighlightColor;
			float4 _HairUndercoatColor;
			float4 _HairFringeColorB;
			float4 _Q2_141;
			float4 _Q2_161;
			float4 _Q2_163;
			float4 _Q2_155;
			float _HairUndercoatWidth;
			float _HairUVFlowAxis;
			float _Q2_107;
			float _Q2_105;
			float _HairRadialNormalBlend;
			float _Q2_101;
			float _HairDetailNormalStrength;
			float _HairStrandUV;
			float _HairViewOffsetDown;
			float _HairLightTiltLeftMax;
			float _HairHighlightStrength;
			float _HairSecondaryStrength;
			float _HairSecondaryOffset;
			float _HairSecondaryWidth;
			float _HairHighlightWidth;
			float _HairChromaticTint;
			float _HairFringeStrengthB;
			float _HairFringeStrengthA;
			float _HairUVFlowStrength;
			float _HairUndercoatStrength;
			float _HairDiffuseNormalInfluence;
			float _HairBandViewFalloff;
			float _HairStrandNoise;
			float _HairNoiseUV;
			float _HairUndercoatOffset;
			float _HairHighlightShift;
			float _HairViewOffsetUp;
			float _HairLightTiltRightMax;
			float _HairHighlightDarkInfluence;
			float _Q2_193;
			float _Q2_142;
			float _Q2_OriginalHighlightEnabled;
			float _Q2_164;
			float _Q2_162;
			float _Q2_160;
			float _Q2_LightingScale;
			float _Q2_SceneEnvironment;
			float _Q2_130;
			float _Q2_127;
			float _Q2_180;
			float _Q2_177;
			float _Q2_175;
			float _Q2_174;
			float _Q2_172;
			float _Q2_171;
			float _Q2_170;
			float _Q2_169;
			float _Q2_167;
			float _Q2_176;
			float _Q2_181;
			float _Q2_182;
			float _Q2_183;
			float _Q2_153;
			float _Q2_150;
			float _Q2_148;
			float _Q2_145;
			float _HairHighlightDebug;
			float _Q2_140;
			float _Q2_136;
			float _Q2_137;
			float _Q2_135;
			float _Q2_SpecularScale;
			float _Q2_124;
			float _Q2_122;
			float _Q2_118;
			float _Q2_116;
			float _Q2_112;
			float _Q2_185;
			float _Q2_186;
			float _Q2_191;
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

			TEXTURE2D(_Tex0);
			TEXTURE2D(_Tex1);
			TEXTURE2D(_Tex2);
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
			
			float4 HM_Cubic113( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex2,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex2_TexelSize);
			}
			
			float4 URP_Surface_geoN3209( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3225( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_MainLight_Direction3223( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_Additional_Diffuse3227( float4 I0 )
			{
				return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0);
			}
			
			float4 URP_SphericalHarmonics3229( float4 I0 )
			{
				return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0);
			}
			
			float4 URP_Surface_V3255( float In0 )
			{
				return float4(Q2Ctx.V,0);
			}
			
			float4 URP_MainLight_Direction3257( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3259( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_Additional_Specular_Loop3323( float4 I0, float4 I1, float4 I2 )
			{
				return float4(Q2AdditionalSpecular(Q2Ctx,I0.xyz,I1.x,I2.xyz),0);
			}
			
			float4 URP_Reflection_Probe3328( float4 I0, float4 I1 )
			{
				return float4(GlossyEnvironmentReflection(I0.xyz,Q2Ctx.posWS,I1.x,Q2Ctx.ao),0);
			}
			
			float4 URP_Surface_V3367( float In0 )
			{
				return float4(Q2Ctx.V,0);
			}
			
			float4 URP_MainLight_Direction3369( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_MainLight_Radiance3371( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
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
				float4 I1168 = localSurface_Inputs2000;
				TEXTURE2D(I2168) = _Tex0;
				float4 localDiffuse_Texture_Linear168 = Diffuse_Texture_Linear168( I0168 , I1168 , I2168 );
				float3 hsvTorgb3022 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3036 = HSVToRGB( float3(frac( ( ( (hsvTorgb3022).x + (_Q2_169).x ) - 0.5 ) ),saturate( ( (hsvTorgb3022).y * (_Q2_170).x ) ),( (hsvTorgb3022).z * (_Q2_171).x )) );
				float3 lerpResult3039 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3036 , (_Q2_172).x);
				float4 appendResult3041 = (float4(lerpResult3039 , (localDiffuse_Texture_Linear168).w));
				float3 hsvTorgb3043 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3057 = HSVToRGB( float3(frac( ( ( (hsvTorgb3043).x + (_Q2_174).x ) - 0.5 ) ),saturate( ( (hsvTorgb3043).y * (_Q2_175).x ) ),( (hsvTorgb3043).z * (_Q2_176).x )) );
				float3 lerpResult3060 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3057 , (_Q2_177).x);
				float4 appendResult3062 = (float4(lerpResult3060 , (localDiffuse_Texture_Linear168).w));
				float4 temp_cast_12 = (_Q2_127).xxxx;
				float4 I0128 = temp_cast_12;
				float4 I1128 = localSurface_Inputs2000;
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
				float In03089 = appendResult3088.x;
				float4 localURP_Surface_geoN3089 = URP_Surface_geoN3089( In03089 );
				float3 temp_output_3091_0 = (appendResult3088).xyz;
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
				float3 hsvTorgb3127 = RGBToHSV( (appendResult3125).xyz );
				float4 appendResult3129 = (float4(hsvTorgb3127 , (appendResult3125).w));
				float dotResult3133 = dot( ((appendResult3129).zzzz).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3143 = lerp( _Q2_161 , _Q2_163 , saturate( ( ( dotResult3133 - (_Q2_160).x ) / max( ( (_Q2_162).x - (_Q2_160).x ) , 1E-07 ) ) ));
				float4 lerpResult3153 = lerp( lerpResult3143 , _Q2_165 , saturate( ( ( dotResult3133 - (_Q2_162).x ) / max( ( (_Q2_164).x - (_Q2_162).x ) , 1E-07 ) ) ));
				float dotResult3156 = dot( (lerpResult3153).rgb , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3158 = lerp( appendResult3041 , appendResult3062 , saturate( dotResult3156 ));
				float3 hsvTorgb3160 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3174 = HSVToRGB( float3(frac( ( ( (hsvTorgb3160).x + (_Q2_180).x ) - 0.5 ) ),saturate( ( (hsvTorgb3160).y * (_Q2_181).x ) ),( (hsvTorgb3160).z * (_Q2_182).x )) );
				float3 lerpResult3177 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3174 , (_Q2_183).x);
				float4 appendResult3179 = (float4(lerpResult3177 , (localDiffuse_Texture_Linear168).w));
				float4 appendResult3194 = (float4(max( float3(0,0,0) , ( ( (appendResult3179).xyz * ( 1.0 + (_Q2_186).x ) ) + ( (_Q2_185).x - ( (_Q2_186).x * 0.5 ) ) ) ) , (appendResult3179).w));
				float4 temp_cast_21 = (_Q2_112).xxxx;
				float4 I0113 = temp_cast_21;
				float4 I1113 = localSurface_Inputs2000;
				TEXTURE2D(I2113) = _Tex2;
				float4 localHM_Cubic113 = HM_Cubic113( I0113 , I1113 , I2113 );
				float dotResult3198 = dot( ((localHM_Cubic113).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3208 = lerp( _Q2_117 , _Q2_119 , saturate( ( ( dotResult3198 - (_Q2_116).x ) / max( ( (_Q2_118).x - (_Q2_116).x ) , 1E-07 ) ) ));
				float In03209 = appendResult3088.x;
				float4 localURP_Surface_geoN3209 = URP_Surface_geoN3209( In03209 );
				float3 temp_output_3211_0 = (appendResult3088).xyz;
				float dotResult3215 = dot( temp_output_3211_0 , temp_output_3211_0 );
				float dotResult3213 = dot( temp_output_3211_0 , temp_output_3211_0 );
				float3 lerpResult3220 = lerp( (localURP_Surface_geoN3209).xyz , ( temp_output_3211_0 / sqrt( max( dotResult3215 , 1E-12 ) ) ) , step( 1E-08 , dotResult3213 ));
				float4 I03225 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3225 = URP_MainLight_Shadowed_Radiance3225( I03225 );
				float4 I03223 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Direction3223 = URP_MainLight_Direction3223( I03223 );
				float dotResult3231 = dot( lerpResult3220 , (localURP_MainLight_Direction3223).xyz );
				float4 I03227 = float4( lerpResult3220 , 0.0 );
				float4 localURP_Additional_Diffuse3227 = URP_Additional_Diffuse3227( I03227 );
				float3 temp_output_3222_0 = (_Q2_SourceWorld).rgb;
				float4 I03229 = float4( lerpResult3220 , 0.0 );
				float4 localURP_SphericalHarmonics3229 = URP_SphericalHarmonics3229( I03229 );
				float temp_output_3221_0 = (_Q2_SceneEnvironment).x;
				float3 lerpResult3236 = lerp( temp_output_3222_0 , (localURP_SphericalHarmonics3229).xyz , saturate( temp_output_3221_0 ));
				float dotResult3241 = dot( ((localHM_Cubic113).yyyy).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3251 = lerp( _Q2_123 , _Q2_125 , saturate( ( ( dotResult3241 - (_Q2_122).x ) / max( ( (_Q2_124).x - (_Q2_122).x ) , 1E-07 ) ) ));
				float temp_output_3252_0 = (lerpResult3251).r;
				float temp_output_3279_0 = max( 0.003 , ( temp_output_3252_0 * temp_output_3252_0 ) );
				float temp_output_3280_0 = ( temp_output_3279_0 * temp_output_3279_0 );
				float In03255 = lerpResult3220.x;
				float4 localURP_Surface_V3255 = URP_Surface_V3255( In03255 );
				float3 temp_output_3256_0 = (localURP_Surface_V3255).xyz;
				float4 I03257 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Direction3257 = URP_MainLight_Direction3257( I03257 );
				float3 temp_output_3258_0 = (localURP_MainLight_Direction3257).xyz;
				float3 temp_output_3261_0 = ( temp_output_3256_0 + temp_output_3258_0 );
				float dotResult3262 = dot( temp_output_3261_0 , temp_output_3261_0 );
				float3 temp_output_3266_0 = ( temp_output_3261_0 / sqrt( max( dotResult3262 , 1E-12 ) ) );
				float dotResult3273 = dot( lerpResult3220 , temp_output_3266_0 );
				float temp_output_3274_0 = saturate( dotResult3273 );
				float temp_output_3286_0 = ( ( ( temp_output_3274_0 * temp_output_3274_0 ) * ( temp_output_3280_0 - 1.0 ) ) + 1.0 );
				float dotResult3271 = dot( lerpResult3220 , temp_output_3258_0 );
				float temp_output_3272_0 = saturate( dotResult3271 );
				float dotResult3268 = dot( lerpResult3220 , temp_output_3256_0 );
				float temp_output_3270_0 = max( 0.001 , abs( dotResult3268 ) );
				float3 temp_output_3253_0 = (_Q2_133).rgb;
				float dotResult3275 = dot( temp_output_3256_0 , temp_output_3266_0 );
				float temp_output_3311_0 = ( 1.0 - saturate( dotResult3275 ) );
				float temp_output_3312_0 = ( temp_output_3311_0 * temp_output_3311_0 );
				float4 I03259 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3259 = URP_MainLight_Shadowed_Radiance3259( I03259 );
				float4 I03323 = float4( lerpResult3220 , 0.0 );
				float4 temp_cast_31 = (temp_output_3252_0).xxxx;
				float4 I13323 = temp_cast_31;
				float4 I23323 = float4( temp_output_3253_0 , 0.0 );
				float4 localURP_Additional_Specular_Loop3323 = URP_Additional_Specular_Loop3323( I03323 , I13323 , I23323 );
				float dotResult3331 = dot( lerpResult3220 , temp_output_3256_0 );
				float temp_output_3333_0 = ( 1.0 - saturate( dotResult3331 ) );
				float temp_output_3334_0 = ( temp_output_3333_0 * temp_output_3333_0 );
				float3 temp_output_3338_0 = ( temp_output_3253_0 + ( ( 1.0 - temp_output_3253_0 ) * ( ( temp_output_3334_0 * temp_output_3334_0 ) * temp_output_3333_0 ) ) );
				float4 I03328 = float4( reflect( ( temp_output_3256_0 * -1.0 ) , lerpResult3220 ) , 0.0 );
				float4 temp_cast_34 = (temp_output_3252_0).xxxx;
				float4 I13328 = temp_cast_34;
				float4 localURP_Reflection_Probe3328 = URP_Reflection_Probe3328( I03328 , I13328 );
				float3 lerpResult3346 = lerp( ( temp_output_3222_0 * temp_output_3338_0 ) , ( (localURP_Reflection_Probe3328).xyz * temp_output_3338_0 ) , saturate( temp_output_3221_0 ));
				float temp_output_3350_0 = saturate( ( 1.0 - (_Q2_135).x ) );
				float temp_output_3373_0 = (_Q2_137).x;
				float temp_output_3393_0 = max( 0.003 , ( temp_output_3373_0 * temp_output_3373_0 ) );
				float temp_output_3394_0 = ( temp_output_3393_0 * temp_output_3393_0 );
				float3 temp_output_3357_0 = (_Q2_138).rgb;
				float dotResult3361 = dot( temp_output_3357_0 , temp_output_3357_0 );
				float dotResult3359 = dot( temp_output_3357_0 , temp_output_3357_0 );
				float3 lerpResult3366 = lerp( lerpResult3220 , ( temp_output_3357_0 / sqrt( max( dotResult3361 , 1E-12 ) ) ) , step( 1E-08 , dotResult3359 ));
				float In03367 = appendResult3088.x;
				float4 localURP_Surface_V3367 = URP_Surface_V3367( In03367 );
				float3 temp_output_3368_0 = (localURP_Surface_V3367).xyz;
				float4 I03369 = appendResult3088;
				float4 localURP_MainLight_Direction3369 = URP_MainLight_Direction3369( I03369 );
				float3 temp_output_3370_0 = (localURP_MainLight_Direction3369).xyz;
				float3 temp_output_3375_0 = ( temp_output_3368_0 + temp_output_3370_0 );
				float dotResult3376 = dot( temp_output_3375_0 , temp_output_3375_0 );
				float3 temp_output_3380_0 = ( temp_output_3375_0 / sqrt( max( dotResult3376 , 1E-12 ) ) );
				float dotResult3387 = dot( lerpResult3366 , temp_output_3380_0 );
				float temp_output_3388_0 = saturate( dotResult3387 );
				float temp_output_3400_0 = ( ( ( temp_output_3388_0 * temp_output_3388_0 ) * ( temp_output_3394_0 - 1.0 ) ) + 1.0 );
				float dotResult3385 = dot( lerpResult3366 , temp_output_3370_0 );
				float temp_output_3386_0 = saturate( dotResult3385 );
				float dotResult3382 = dot( lerpResult3366 , temp_output_3368_0 );
				float temp_output_3384_0 = max( 0.001 , abs( dotResult3382 ) );
				float3 _Vector7 = float3(0.04,0.04,0.04);
				float dotResult3389 = dot( temp_output_3368_0 , temp_output_3380_0 );
				float temp_output_3425_0 = ( 1.0 - saturate( dotResult3389 ) );
				float temp_output_3426_0 = ( temp_output_3425_0 * temp_output_3425_0 );
				float4 I03371 = appendResult3088;
				float4 localURP_MainLight_Radiance3371 = URP_MainLight_Radiance3371( I03371 );
				float4 appendResult3440 = (float4(( ( ( ( ( (_Q2_132).rgb * ( ( ( (localURP_MainLight_Shadowed_Radiance3225).xyz * saturate( dotResult3231 ) ) + (localURP_Additional_Diffuse3227).xyz ) + lerpResult3236 ) ) + ( ( ( ( ( min( ( ( ( temp_output_3280_0 / ( ( 3.141593 * ( temp_output_3286_0 * temp_output_3286_0 ) ) + 1E-07 ) ) * ( 0.5 / max( ( ( temp_output_3272_0 * sqrt( ( ( ( temp_output_3270_0 * temp_output_3270_0 ) * ( 1.0 - temp_output_3280_0 ) ) + temp_output_3280_0 ) ) ) + ( temp_output_3270_0 * sqrt( ( ( ( temp_output_3272_0 * temp_output_3272_0 ) * ( 1.0 - temp_output_3280_0 ) ) + temp_output_3280_0 ) ) ) ) , 1E-05 ) ) ) * temp_output_3272_0 ) , 20.0 ) * ( temp_output_3253_0 + ( ( 1.0 - temp_output_3253_0 ) * ( ( temp_output_3312_0 * temp_output_3312_0 ) * temp_output_3311_0 ) ) ) ) * (localURP_MainLight_Shadowed_Radiance3259).xyz ) + (localURP_Additional_Specular_Loop3323).xyz ) * max( 0.0 , (_Q2_SpecularScale).x ) ) + lerpResult3346 ) ) + (_Q2_134).rgb ) * temp_output_3350_0 ) + ( ( ( min( ( ( ( temp_output_3394_0 / ( ( 3.141593 * ( temp_output_3400_0 * temp_output_3400_0 ) ) + 1E-07 ) ) * ( 0.5 / max( ( ( temp_output_3386_0 * sqrt( ( ( ( temp_output_3384_0 * temp_output_3384_0 ) * ( 1.0 - temp_output_3394_0 ) ) + temp_output_3394_0 ) ) ) + ( temp_output_3384_0 * sqrt( ( ( ( temp_output_3386_0 * temp_output_3386_0 ) * ( 1.0 - temp_output_3394_0 ) ) + temp_output_3394_0 ) ) ) ) , 1E-05 ) ) ) * temp_output_3386_0 ) , 20.0 ) * ( _Vector7 + ( ( 1.0 - _Vector7 ) * ( ( temp_output_3426_0 * temp_output_3426_0 ) * temp_output_3425_0 ) ) ) ) * (localURP_MainLight_Radiance3371).xyz ) * (_Q2_136).x ) ) , temp_output_3350_0));
				float dotResult3443 = dot( (appendResult3440).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3453 = lerp( _Q2_141 , _Q2_143 , saturate( ( ( dotResult3443 - (_Q2_140).x ) / max( ( (_Q2_142).x - (_Q2_140).x ) , 1E-07 ) ) ));
				float dotResult3456 = dot( (_Q2_145).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3461 = lerp( float3(1,1,1) , (lerpResult3453).rgb , saturate( dotResult3456 ));
				float4 appendResult3464 = (float4(( (lerpResult3208).rgb * lerpResult3461 ) , (lerpResult3208).a));
				float dotResult3468 = dot( ((localHM_Cubic113).zzzz).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3478 = lerp( _Q2_149 , _Q2_151 , saturate( ( ( dotResult3468 - (_Q2_148).x ) / max( ( (_Q2_150).x - (_Q2_148).x ) , 1E-07 ) ) ));
				float dotResult3481 = dot( (_Q2_153).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3486 = lerp( float3(1,1,1) , (lerpResult3478).rgb , saturate( dotResult3481 ));
				float4 appendResult3489 = (float4(( (appendResult3464).xyz * lerpResult3486 ) , (appendResult3464).w));
				float dotResult3492 = dot( (appendResult3489).xyz , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3498 = lerp( (lerpResult3158).xyz , max( (lerpResult3158).xyz , (appendResult3194).xyz ) , ( saturate( dotResult3492 ) * _Q2_OriginalHighlightEnabled ));
				float4 appendResult3500 = (float4(lerpResult3498 , (lerpResult3158).w));
				float3 hsvTorgb3506 = HSVToRGB( float3(((appendResult3129).xxxx).x,((appendResult3129).yyyy).x,(_Q2_191).x) );
				float4 appendResult3508 = (float4(hsvTorgb3506 , 1.0));
				float dotResult3511 = dot( (_Q2_193).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3516 = lerp( float3(1,1,1) , (appendResult3508).xyz , saturate( dotResult3511 ));
				float4 appendResult3519 = (float4(( (appendResult3500).xyz * lerpResult3516 ) , (appendResult3500).w));
				float4 temp_cast_36 = (_Q2_101).xxxx;
				float4 I0102 = temp_cast_36;
				float4 I1102 = localSurface_Inputs2000;
				TEXTURE2D(I2102) = _Tex3;
				float4 localFTM_Cubic102 = FTM_Cubic102( I0102 , I1102 , I2102 );
				float dotResult3003 = dot( ((localFTM_Cubic102).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3013 = lerp( _Q2_106 , _Q2_108 , saturate( ( ( dotResult3003 - (_Q2_105).x ) / max( ( (_Q2_107).x - (_Q2_105).x ) , 1E-07 ) ) ));
				float dotResult3016 = dot( (lerpResult3013).rgb , float3(0.2126,0.7152,0.0722) );
				float temp_output_3017_0 = saturate( dotResult3016 );
				float3 lerpResult3528 = lerp( ( (appendResult3020).xyz * (appendResult3020).w ) , (appendResult3519).xyz , temp_output_3017_0);
				float dotResult3522 = dot( (appendResult3020).xyz , float3(0.2126,0.7152,0.0722) );
				float4 appendResult3535 = (float4(lerpResult3528 , ( 1.0 - ( ( ( 1.0 - temp_output_3017_0 ) * ( 1.0 - (appendResult3020).w ) ) * saturate( dotResult3522 ) ) )));
				float4 I02020 = appendResult3535;
				float4 localURP_Exact_Screen_UV2030 = ( float4(GetNormalizedScreenSpaceUV(input.positionCS),0,0) );
				float4 I12020 = localURP_Exact_Screen_UV2030;
				float4 localPreserve_Current_RGBA2020 = Preserve_Current_RGBA2020( I02020 , I12020 );
				

				surfaceDescription.Alpha = (localPreserve_Current_RGBA2020).w;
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
			float4 _Q2_132;
			float4 _Q2_123;
			float4 _Q2_119;
			float4 _Q2_117;
			float4 _Q2_106;
			float4 _Q2_125;
			float4 _Q2_133;
			float4 _HairStrandTiling;
			float4 _Q2_165;
			float4 _Q2_134;
			float4 _HairCenterOffset;
			float4 _Q2_143;
			float4 _Q2_SourceWorld;
			float4 _Q2_138;
			float4 _HairFringeColorA;
			float4 _Q2_108;
			float4 _Q2_151;
			float4 _Q2_149;
			float4 _HairHighlightColor;
			float4 _HairUndercoatColor;
			float4 _HairFringeColorB;
			float4 _Q2_141;
			float4 _Q2_161;
			float4 _Q2_163;
			float4 _Q2_155;
			float _HairUndercoatWidth;
			float _HairUVFlowAxis;
			float _Q2_107;
			float _Q2_105;
			float _HairRadialNormalBlend;
			float _Q2_101;
			float _HairDetailNormalStrength;
			float _HairStrandUV;
			float _HairViewOffsetDown;
			float _HairLightTiltLeftMax;
			float _HairHighlightStrength;
			float _HairSecondaryStrength;
			float _HairSecondaryOffset;
			float _HairSecondaryWidth;
			float _HairHighlightWidth;
			float _HairChromaticTint;
			float _HairFringeStrengthB;
			float _HairFringeStrengthA;
			float _HairUVFlowStrength;
			float _HairUndercoatStrength;
			float _HairDiffuseNormalInfluence;
			float _HairBandViewFalloff;
			float _HairStrandNoise;
			float _HairNoiseUV;
			float _HairUndercoatOffset;
			float _HairHighlightShift;
			float _HairViewOffsetUp;
			float _HairLightTiltRightMax;
			float _HairHighlightDarkInfluence;
			float _Q2_193;
			float _Q2_142;
			float _Q2_OriginalHighlightEnabled;
			float _Q2_164;
			float _Q2_162;
			float _Q2_160;
			float _Q2_LightingScale;
			float _Q2_SceneEnvironment;
			float _Q2_130;
			float _Q2_127;
			float _Q2_180;
			float _Q2_177;
			float _Q2_175;
			float _Q2_174;
			float _Q2_172;
			float _Q2_171;
			float _Q2_170;
			float _Q2_169;
			float _Q2_167;
			float _Q2_176;
			float _Q2_181;
			float _Q2_182;
			float _Q2_183;
			float _Q2_153;
			float _Q2_150;
			float _Q2_148;
			float _Q2_145;
			float _HairHighlightDebug;
			float _Q2_140;
			float _Q2_136;
			float _Q2_137;
			float _Q2_135;
			float _Q2_SpecularScale;
			float _Q2_124;
			float _Q2_122;
			float _Q2_118;
			float _Q2_116;
			float _Q2_112;
			float _Q2_185;
			float _Q2_186;
			float _Q2_191;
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

			TEXTURE2D(_Tex0);
			TEXTURE2D(_Tex1);
			TEXTURE2D(_Tex2);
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
			
			float4 HM_Cubic113( float4 I0, float4 I1, TEXTURE2D(I2) )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex2,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex2_TexelSize);
			}
			
			float4 URP_Surface_geoN3209( float In0 )
			{
				return float4(Q2Ctx.geoN,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3225( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_MainLight_Direction3223( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_Additional_Diffuse3227( float4 I0 )
			{
				return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0);
			}
			
			float4 URP_SphericalHarmonics3229( float4 I0 )
			{
				return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0);
			}
			
			float4 URP_Surface_V3255( float In0 )
			{
				return float4(Q2Ctx.V,0);
			}
			
			float4 URP_MainLight_Direction3257( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_MainLight_Shadowed_Radiance3259( float4 I0 )
			{
				Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1));l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow);return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
			}
			
			float4 URP_Additional_Specular_Loop3323( float4 I0, float4 I1, float4 I2 )
			{
				return float4(Q2AdditionalSpecular(Q2Ctx,I0.xyz,I1.x,I2.xyz),0);
			}
			
			float4 URP_Reflection_Probe3328( float4 I0, float4 I1 )
			{
				return float4(GlossyEnvironmentReflection(I0.xyz,Q2Ctx.posWS,I1.x,Q2Ctx.ao),0);
			}
			
			float4 URP_Surface_V3367( float In0 )
			{
				return float4(Q2Ctx.V,0);
			}
			
			float4 URP_MainLight_Direction3369( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.direction,0);
			}
			
			float4 URP_MainLight_Radiance3371( float4 I0 )
			{
				Light l=GetMainLight();return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0);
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
				float4 I1168 = localSurface_Inputs2000;
				TEXTURE2D(I2168) = _Tex0;
				float4 localDiffuse_Texture_Linear168 = Diffuse_Texture_Linear168( I0168 , I1168 , I2168 );
				float3 hsvTorgb3022 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3036 = HSVToRGB( float3(frac( ( ( (hsvTorgb3022).x + (_Q2_169).x ) - 0.5 ) ),saturate( ( (hsvTorgb3022).y * (_Q2_170).x ) ),( (hsvTorgb3022).z * (_Q2_171).x )) );
				float3 lerpResult3039 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3036 , (_Q2_172).x);
				float4 appendResult3041 = (float4(lerpResult3039 , (localDiffuse_Texture_Linear168).w));
				float3 hsvTorgb3043 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3057 = HSVToRGB( float3(frac( ( ( (hsvTorgb3043).x + (_Q2_174).x ) - 0.5 ) ),saturate( ( (hsvTorgb3043).y * (_Q2_175).x ) ),( (hsvTorgb3043).z * (_Q2_176).x )) );
				float3 lerpResult3060 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3057 , (_Q2_177).x);
				float4 appendResult3062 = (float4(lerpResult3060 , (localDiffuse_Texture_Linear168).w));
				float4 temp_cast_12 = (_Q2_127).xxxx;
				float4 I0128 = temp_cast_12;
				float4 I1128 = localSurface_Inputs2000;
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
				float In03089 = appendResult3088.x;
				float4 localURP_Surface_geoN3089 = URP_Surface_geoN3089( In03089 );
				float3 temp_output_3091_0 = (appendResult3088).xyz;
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
				float3 hsvTorgb3127 = RGBToHSV( (appendResult3125).xyz );
				float4 appendResult3129 = (float4(hsvTorgb3127 , (appendResult3125).w));
				float dotResult3133 = dot( ((appendResult3129).zzzz).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3143 = lerp( _Q2_161 , _Q2_163 , saturate( ( ( dotResult3133 - (_Q2_160).x ) / max( ( (_Q2_162).x - (_Q2_160).x ) , 1E-07 ) ) ));
				float4 lerpResult3153 = lerp( lerpResult3143 , _Q2_165 , saturate( ( ( dotResult3133 - (_Q2_162).x ) / max( ( (_Q2_164).x - (_Q2_162).x ) , 1E-07 ) ) ));
				float dotResult3156 = dot( (lerpResult3153).rgb , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3158 = lerp( appendResult3041 , appendResult3062 , saturate( dotResult3156 ));
				float3 hsvTorgb3160 = RGBToHSV( (localDiffuse_Texture_Linear168).xyz );
				float3 hsvTorgb3174 = HSVToRGB( float3(frac( ( ( (hsvTorgb3160).x + (_Q2_180).x ) - 0.5 ) ),saturate( ( (hsvTorgb3160).y * (_Q2_181).x ) ),( (hsvTorgb3160).z * (_Q2_182).x )) );
				float3 lerpResult3177 = lerp( (localDiffuse_Texture_Linear168).xyz , hsvTorgb3174 , (_Q2_183).x);
				float4 appendResult3179 = (float4(lerpResult3177 , (localDiffuse_Texture_Linear168).w));
				float4 appendResult3194 = (float4(max( float3(0,0,0) , ( ( (appendResult3179).xyz * ( 1.0 + (_Q2_186).x ) ) + ( (_Q2_185).x - ( (_Q2_186).x * 0.5 ) ) ) ) , (appendResult3179).w));
				float4 temp_cast_21 = (_Q2_112).xxxx;
				float4 I0113 = temp_cast_21;
				float4 I1113 = localSurface_Inputs2000;
				TEXTURE2D(I2113) = _Tex2;
				float4 localHM_Cubic113 = HM_Cubic113( I0113 , I1113 , I2113 );
				float dotResult3198 = dot( ((localHM_Cubic113).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3208 = lerp( _Q2_117 , _Q2_119 , saturate( ( ( dotResult3198 - (_Q2_116).x ) / max( ( (_Q2_118).x - (_Q2_116).x ) , 1E-07 ) ) ));
				float In03209 = appendResult3088.x;
				float4 localURP_Surface_geoN3209 = URP_Surface_geoN3209( In03209 );
				float3 temp_output_3211_0 = (appendResult3088).xyz;
				float dotResult3215 = dot( temp_output_3211_0 , temp_output_3211_0 );
				float dotResult3213 = dot( temp_output_3211_0 , temp_output_3211_0 );
				float3 lerpResult3220 = lerp( (localURP_Surface_geoN3209).xyz , ( temp_output_3211_0 / sqrt( max( dotResult3215 , 1E-12 ) ) ) , step( 1E-08 , dotResult3213 ));
				float4 I03225 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3225 = URP_MainLight_Shadowed_Radiance3225( I03225 );
				float4 I03223 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Direction3223 = URP_MainLight_Direction3223( I03223 );
				float dotResult3231 = dot( lerpResult3220 , (localURP_MainLight_Direction3223).xyz );
				float4 I03227 = float4( lerpResult3220 , 0.0 );
				float4 localURP_Additional_Diffuse3227 = URP_Additional_Diffuse3227( I03227 );
				float3 temp_output_3222_0 = (_Q2_SourceWorld).rgb;
				float4 I03229 = float4( lerpResult3220 , 0.0 );
				float4 localURP_SphericalHarmonics3229 = URP_SphericalHarmonics3229( I03229 );
				float temp_output_3221_0 = (_Q2_SceneEnvironment).x;
				float3 lerpResult3236 = lerp( temp_output_3222_0 , (localURP_SphericalHarmonics3229).xyz , saturate( temp_output_3221_0 ));
				float dotResult3241 = dot( ((localHM_Cubic113).yyyy).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3251 = lerp( _Q2_123 , _Q2_125 , saturate( ( ( dotResult3241 - (_Q2_122).x ) / max( ( (_Q2_124).x - (_Q2_122).x ) , 1E-07 ) ) ));
				float temp_output_3252_0 = (lerpResult3251).r;
				float temp_output_3279_0 = max( 0.003 , ( temp_output_3252_0 * temp_output_3252_0 ) );
				float temp_output_3280_0 = ( temp_output_3279_0 * temp_output_3279_0 );
				float In03255 = lerpResult3220.x;
				float4 localURP_Surface_V3255 = URP_Surface_V3255( In03255 );
				float3 temp_output_3256_0 = (localURP_Surface_V3255).xyz;
				float4 I03257 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Direction3257 = URP_MainLight_Direction3257( I03257 );
				float3 temp_output_3258_0 = (localURP_MainLight_Direction3257).xyz;
				float3 temp_output_3261_0 = ( temp_output_3256_0 + temp_output_3258_0 );
				float dotResult3262 = dot( temp_output_3261_0 , temp_output_3261_0 );
				float3 temp_output_3266_0 = ( temp_output_3261_0 / sqrt( max( dotResult3262 , 1E-12 ) ) );
				float dotResult3273 = dot( lerpResult3220 , temp_output_3266_0 );
				float temp_output_3274_0 = saturate( dotResult3273 );
				float temp_output_3286_0 = ( ( ( temp_output_3274_0 * temp_output_3274_0 ) * ( temp_output_3280_0 - 1.0 ) ) + 1.0 );
				float dotResult3271 = dot( lerpResult3220 , temp_output_3258_0 );
				float temp_output_3272_0 = saturate( dotResult3271 );
				float dotResult3268 = dot( lerpResult3220 , temp_output_3256_0 );
				float temp_output_3270_0 = max( 0.001 , abs( dotResult3268 ) );
				float3 temp_output_3253_0 = (_Q2_133).rgb;
				float dotResult3275 = dot( temp_output_3256_0 , temp_output_3266_0 );
				float temp_output_3311_0 = ( 1.0 - saturate( dotResult3275 ) );
				float temp_output_3312_0 = ( temp_output_3311_0 * temp_output_3311_0 );
				float4 I03259 = float4( lerpResult3220 , 0.0 );
				float4 localURP_MainLight_Shadowed_Radiance3259 = URP_MainLight_Shadowed_Radiance3259( I03259 );
				float4 I03323 = float4( lerpResult3220 , 0.0 );
				float4 temp_cast_31 = (temp_output_3252_0).xxxx;
				float4 I13323 = temp_cast_31;
				float4 I23323 = float4( temp_output_3253_0 , 0.0 );
				float4 localURP_Additional_Specular_Loop3323 = URP_Additional_Specular_Loop3323( I03323 , I13323 , I23323 );
				float dotResult3331 = dot( lerpResult3220 , temp_output_3256_0 );
				float temp_output_3333_0 = ( 1.0 - saturate( dotResult3331 ) );
				float temp_output_3334_0 = ( temp_output_3333_0 * temp_output_3333_0 );
				float3 temp_output_3338_0 = ( temp_output_3253_0 + ( ( 1.0 - temp_output_3253_0 ) * ( ( temp_output_3334_0 * temp_output_3334_0 ) * temp_output_3333_0 ) ) );
				float4 I03328 = float4( reflect( ( temp_output_3256_0 * -1.0 ) , lerpResult3220 ) , 0.0 );
				float4 temp_cast_34 = (temp_output_3252_0).xxxx;
				float4 I13328 = temp_cast_34;
				float4 localURP_Reflection_Probe3328 = URP_Reflection_Probe3328( I03328 , I13328 );
				float3 lerpResult3346 = lerp( ( temp_output_3222_0 * temp_output_3338_0 ) , ( (localURP_Reflection_Probe3328).xyz * temp_output_3338_0 ) , saturate( temp_output_3221_0 ));
				float temp_output_3350_0 = saturate( ( 1.0 - (_Q2_135).x ) );
				float temp_output_3373_0 = (_Q2_137).x;
				float temp_output_3393_0 = max( 0.003 , ( temp_output_3373_0 * temp_output_3373_0 ) );
				float temp_output_3394_0 = ( temp_output_3393_0 * temp_output_3393_0 );
				float3 temp_output_3357_0 = (_Q2_138).rgb;
				float dotResult3361 = dot( temp_output_3357_0 , temp_output_3357_0 );
				float dotResult3359 = dot( temp_output_3357_0 , temp_output_3357_0 );
				float3 lerpResult3366 = lerp( lerpResult3220 , ( temp_output_3357_0 / sqrt( max( dotResult3361 , 1E-12 ) ) ) , step( 1E-08 , dotResult3359 ));
				float In03367 = appendResult3088.x;
				float4 localURP_Surface_V3367 = URP_Surface_V3367( In03367 );
				float3 temp_output_3368_0 = (localURP_Surface_V3367).xyz;
				float4 I03369 = appendResult3088;
				float4 localURP_MainLight_Direction3369 = URP_MainLight_Direction3369( I03369 );
				float3 temp_output_3370_0 = (localURP_MainLight_Direction3369).xyz;
				float3 temp_output_3375_0 = ( temp_output_3368_0 + temp_output_3370_0 );
				float dotResult3376 = dot( temp_output_3375_0 , temp_output_3375_0 );
				float3 temp_output_3380_0 = ( temp_output_3375_0 / sqrt( max( dotResult3376 , 1E-12 ) ) );
				float dotResult3387 = dot( lerpResult3366 , temp_output_3380_0 );
				float temp_output_3388_0 = saturate( dotResult3387 );
				float temp_output_3400_0 = ( ( ( temp_output_3388_0 * temp_output_3388_0 ) * ( temp_output_3394_0 - 1.0 ) ) + 1.0 );
				float dotResult3385 = dot( lerpResult3366 , temp_output_3370_0 );
				float temp_output_3386_0 = saturate( dotResult3385 );
				float dotResult3382 = dot( lerpResult3366 , temp_output_3368_0 );
				float temp_output_3384_0 = max( 0.001 , abs( dotResult3382 ) );
				float3 _Vector7 = float3(0.04,0.04,0.04);
				float dotResult3389 = dot( temp_output_3368_0 , temp_output_3380_0 );
				float temp_output_3425_0 = ( 1.0 - saturate( dotResult3389 ) );
				float temp_output_3426_0 = ( temp_output_3425_0 * temp_output_3425_0 );
				float4 I03371 = appendResult3088;
				float4 localURP_MainLight_Radiance3371 = URP_MainLight_Radiance3371( I03371 );
				float4 appendResult3440 = (float4(( ( ( ( ( (_Q2_132).rgb * ( ( ( (localURP_MainLight_Shadowed_Radiance3225).xyz * saturate( dotResult3231 ) ) + (localURP_Additional_Diffuse3227).xyz ) + lerpResult3236 ) ) + ( ( ( ( ( min( ( ( ( temp_output_3280_0 / ( ( 3.141593 * ( temp_output_3286_0 * temp_output_3286_0 ) ) + 1E-07 ) ) * ( 0.5 / max( ( ( temp_output_3272_0 * sqrt( ( ( ( temp_output_3270_0 * temp_output_3270_0 ) * ( 1.0 - temp_output_3280_0 ) ) + temp_output_3280_0 ) ) ) + ( temp_output_3270_0 * sqrt( ( ( ( temp_output_3272_0 * temp_output_3272_0 ) * ( 1.0 - temp_output_3280_0 ) ) + temp_output_3280_0 ) ) ) ) , 1E-05 ) ) ) * temp_output_3272_0 ) , 20.0 ) * ( temp_output_3253_0 + ( ( 1.0 - temp_output_3253_0 ) * ( ( temp_output_3312_0 * temp_output_3312_0 ) * temp_output_3311_0 ) ) ) ) * (localURP_MainLight_Shadowed_Radiance3259).xyz ) + (localURP_Additional_Specular_Loop3323).xyz ) * max( 0.0 , (_Q2_SpecularScale).x ) ) + lerpResult3346 ) ) + (_Q2_134).rgb ) * temp_output_3350_0 ) + ( ( ( min( ( ( ( temp_output_3394_0 / ( ( 3.141593 * ( temp_output_3400_0 * temp_output_3400_0 ) ) + 1E-07 ) ) * ( 0.5 / max( ( ( temp_output_3386_0 * sqrt( ( ( ( temp_output_3384_0 * temp_output_3384_0 ) * ( 1.0 - temp_output_3394_0 ) ) + temp_output_3394_0 ) ) ) + ( temp_output_3384_0 * sqrt( ( ( ( temp_output_3386_0 * temp_output_3386_0 ) * ( 1.0 - temp_output_3394_0 ) ) + temp_output_3394_0 ) ) ) ) , 1E-05 ) ) ) * temp_output_3386_0 ) , 20.0 ) * ( _Vector7 + ( ( 1.0 - _Vector7 ) * ( ( temp_output_3426_0 * temp_output_3426_0 ) * temp_output_3425_0 ) ) ) ) * (localURP_MainLight_Radiance3371).xyz ) * (_Q2_136).x ) ) , temp_output_3350_0));
				float dotResult3443 = dot( (appendResult3440).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3453 = lerp( _Q2_141 , _Q2_143 , saturate( ( ( dotResult3443 - (_Q2_140).x ) / max( ( (_Q2_142).x - (_Q2_140).x ) , 1E-07 ) ) ));
				float dotResult3456 = dot( (_Q2_145).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3461 = lerp( float3(1,1,1) , (lerpResult3453).rgb , saturate( dotResult3456 ));
				float4 appendResult3464 = (float4(( (lerpResult3208).rgb * lerpResult3461 ) , (lerpResult3208).a));
				float dotResult3468 = dot( ((localHM_Cubic113).zzzz).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3478 = lerp( _Q2_149 , _Q2_151 , saturate( ( ( dotResult3468 - (_Q2_148).x ) / max( ( (_Q2_150).x - (_Q2_148).x ) , 1E-07 ) ) ));
				float dotResult3481 = dot( (_Q2_153).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3486 = lerp( float3(1,1,1) , (lerpResult3478).rgb , saturate( dotResult3481 ));
				float4 appendResult3489 = (float4(( (appendResult3464).xyz * lerpResult3486 ) , (appendResult3464).w));
				float dotResult3492 = dot( (appendResult3489).xyz , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3498 = lerp( (lerpResult3158).xyz , max( (lerpResult3158).xyz , (appendResult3194).xyz ) , ( saturate( dotResult3492 ) * _Q2_OriginalHighlightEnabled ));
				float4 appendResult3500 = (float4(lerpResult3498 , (lerpResult3158).w));
				float3 hsvTorgb3506 = HSVToRGB( float3(((appendResult3129).xxxx).x,((appendResult3129).yyyy).x,(_Q2_191).x) );
				float4 appendResult3508 = (float4(hsvTorgb3506 , 1.0));
				float dotResult3511 = dot( (_Q2_193).xxx , float3(0.2126,0.7152,0.0722) );
				float3 lerpResult3516 = lerp( float3(1,1,1) , (appendResult3508).xyz , saturate( dotResult3511 ));
				float4 appendResult3519 = (float4(( (appendResult3500).xyz * lerpResult3516 ) , (appendResult3500).w));
				float4 temp_cast_36 = (_Q2_101).xxxx;
				float4 I0102 = temp_cast_36;
				float4 I1102 = localSurface_Inputs2000;
				TEXTURE2D(I2102) = _Tex3;
				float4 localFTM_Cubic102 = FTM_Cubic102( I0102 , I1102 , I2102 );
				float dotResult3003 = dot( ((localFTM_Cubic102).xxxx).xyz , float3(0.2126,0.7152,0.0722) );
				float4 lerpResult3013 = lerp( _Q2_106 , _Q2_108 , saturate( ( ( dotResult3003 - (_Q2_105).x ) / max( ( (_Q2_107).x - (_Q2_105).x ) , 1E-07 ) ) ));
				float dotResult3016 = dot( (lerpResult3013).rgb , float3(0.2126,0.7152,0.0722) );
				float temp_output_3017_0 = saturate( dotResult3016 );
				float3 lerpResult3528 = lerp( ( (appendResult3020).xyz * (appendResult3020).w ) , (appendResult3519).xyz , temp_output_3017_0);
				float dotResult3522 = dot( (appendResult3020).xyz , float3(0.2126,0.7152,0.0722) );
				float4 appendResult3535 = (float4(lerpResult3528 , ( 1.0 - ( ( ( 1.0 - temp_output_3017_0 ) * ( 1.0 - (appendResult3020).w ) ) * saturate( dotResult3522 ) ) )));
				float4 I02020 = appendResult3535;
				float4 localURP_Exact_Screen_UV2030 = ( float4(GetNormalizedScreenSpaceUV(input.positionCS),0,0) );
				float4 I12020 = localURP_Exact_Screen_UV2030;
				float4 localPreserve_Current_RGBA2020 = Preserve_Current_RGBA2020( I02020 , I12020 );
				

				surfaceDescription.Alpha = (localPreserve_Current_RGBA2020).w;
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
Node;AmplifyShaderEditor.WorldPosInputsNode;2001;-7900,2260;Inherit;False;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.WorldNormalVector;2002;-7300,2520;Inherit;False;False;1;0;FLOAT3;0,0,1;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.VertexTangentNode;2003;-6700,2780;Inherit;False;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.VertexBinormalNode;2004;-8500,3040;Inherit;False;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.TextureCoordinatesNode;2005;-7900,3300;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;2006;-7300,3560;Inherit;False;1;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;2007;-6700,3820;Inherit;False;2;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;2008;-8500,4080;Inherit;False;3;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;2009;-7900,4340;Inherit;False;4;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.FaceVariableNode;2010;-7300,2000;Inherit;False;0;1;FLOAT;0
Node;AmplifyShaderEditor.VertexColorNode;2011;-6700,2260;Inherit;False;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;127;9550,2500;Float;False;Property;_Q2_127;图像纹理.005 / UV Channel;15;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;2000;-8500,2000;Float;False;return Q2InitSurface(I0,I1,I2,I3,I4,I5,I6,I7,I8,I9,I10)@;4;Create;11;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;True;I3;FLOAT4;0,0,0,0;In;;Float;False;True;I4;FLOAT4;0,0,0,0;In;;Float;False;True;I5;FLOAT4;0,0,0,0;In;;Float;False;True;I6;FLOAT4;0,0,0,0;In;;Float;False;True;I7;FLOAT4;0,0,0,0;In;;Float;False;True;I8;FLOAT4;0,0,0,0;In;;Float;False;True;I9;FLOAT4;0,0,0,0;In;;Float;False;True;I10;FLOAT4;0,0,0,0;In;;Float;False;Surface_Inputs;True;False;0;;False;11;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;3;FLOAT4;0,0,0,0;False;4;FLOAT4;0,0,0,0;False;5;FLOAT4;0,0,0,0;False;6;FLOAT4;0,0,0,0;False;7;FLOAT4;0,0,0,0;False;8;FLOAT4;0,0,0,0;False;9;FLOAT4;0,0,0,0;False;10;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.TexturePropertyNode;2101;-7900,2260;Inherit;True;Property;_Tex1;Normal;64;0;Create;True;0;0;0;True;0;False;904b4dc942354f12b7de3fb49669845e;904b4dc942354f12b7de3fb49669845e;False;white;Auto;Texture2D;-1;0;2;SAMPLER2D;0;SAMPLERSTATE;1
Node;AmplifyShaderEditor.CustomExpressionNode;128;10000,2500;Float;False;return Q2Cubic(TEXTURE2D_ARGS(_Tex1,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex1_TexelSize)@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;SAMPLER2D;0,0,0,0;In;;Float;False;HN_Cubic;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;SAMPLER2D;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3064;-4760,220;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3065;-5000,0;Inherit;False;Constant;_Float4;Float 4;67;0;Create;True;0;0;0;False;0;False;2;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3071;-4760,440;Inherit;False;FLOAT;1;1;1;1;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3072;-5000,660;Inherit;False;Constant;_Float7;Float 7;67;0;Create;True;0;0;0;False;0;False;2;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;130;-5600,0;Float;False;Property;_Q2_130;Group / Strength;16;0;Create;True;0;0;0;False;0;False;0.75;0.75;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3066;-4520,0;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3067;-5000,220;Inherit;False;Constant;_Float5;Float 5;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3070;-5000,440;Inherit;False;Constant;_Float6;Float 6;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3073;-4520,220;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3063;-4760,0;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3068;-4280,0;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3074;-4280,220;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;3076;-4760,660;Inherit;False;return float4(Q2Ctx.T,0)@;4;Create;1;True;In0;FLOAT;0;In;;Inherit;False;URP_Surface_T;True;False;0;;False;1;0;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;3077;-4760,880;Inherit;False;return float4(Q2Ctx.B,0)@;4;Create;1;True;In0;FLOAT;0;In;;Inherit;False;URP_Surface_B;True;False;0;;False;1;0;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3069;-4040,0;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3075;-4040,220;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3079;-4520,440;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3081;-4520,660;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CustomExpressionNode;3078;-4760,1100;Inherit;False;return float4(Q2Ctx.geoN,0)@;4;Create;1;True;In0;FLOAT;0;In;;Inherit;False;URP_Surface_geoN;True;False;0;;False;1;0;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3080;-3800,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3082;-3800,220;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3083;-3560,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3084;-4520,880;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3085;-3320,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.NormalizeNode;3086;-3080,0;Inherit;False;False;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;3087;-5000,880;Inherit;False;Constant;_Float8;Float 8;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3088;-5000,1100;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3211;240,220;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;112;-656,7408;Float;False;Property;_Q2_112;图像纹理.009 / UV Channel;6;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TexturePropertyNode;2102;-7300,2520;Inherit;True;Property;_Tex2;Highlight Mask;65;0;Create;True;0;0;0;True;0;False;3f0f6a6210c448a784d572909096c9e2;3f0f6a6210c448a784d572909096c9e2;False;white;Auto;Texture2D;-1;0;2;SAMPLER2D;0;SAMPLERSTATE;1
Node;AmplifyShaderEditor.DotProductOpNode;3215;480,440;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3216;0,220;Inherit;False;Constant;_Float20;Float 20;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;113;-208,7408;Float;False;return Q2Cubic(TEXTURE2D_ARGS(_Tex2,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex2_TexelSize)@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;SAMPLER2D;0,0,0,0;In;;Float;False;HM_Cubic;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;SAMPLER2D;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3217;720,220;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;122;9400,11300;Float;False;Property;_Q2_122;Color Ramp.002 / Position 0;11;0;Create;True;0;0;0;False;0;False;0.01;0.01;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;124;9400,11530;Float;False;Property;_Q2_124;Color Ramp.002 / Position 1;13;0;Create;True;0;0;0;False;0;False;0.99;0.99;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;3209;240,0;Inherit;False;return float4(Q2Ctx.geoN,0)@;4;Create;1;True;In0;FLOAT;0;In;;Inherit;False;URP_Surface_geoN;True;False;0;;False;1;0;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;3212;0,0;Inherit;False;Constant;_Float19;Float 19;67;0;Create;True;0;0;0;False;0;False;1E-08;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3213;480,220;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;3218;960,0;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3238;5000,11300;Inherit;False;FLOAT4;1;1;1;1;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3210;480,0;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.StepOpNode;3214;720,0;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3219;1200,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3239;10480,11300;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;3240;10000,11300;Inherit;False;Constant;_Vector6;Vector 6;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3244;10240,11520;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3245;10240,11740;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3220;1440,0;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;3241;10720,11300;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3242;10240,11300;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3246;10480,11520;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3247;10000,11520;Inherit;False;Constant;_Float21;Float 21;67;0;Create;True;0;0;0;False;0;False;1E-07;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3243;10960,11300;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3248;10720,11520;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;3255;1680,880;Inherit;False;return float4(Q2Ctx.V,0)@;4;Create;1;True;In0;FLOAT;0;In;;Inherit;False;URP_Surface_V;True;False;0;;False;1;0;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;3257;1680,1100;Float;False;Light l=GetMainLight()@return float4(l.direction,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP_MainLight_Direction;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3249;11200,11300;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3256;1920,1100;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3258;1920,1320;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.ColorNode;123;9400,11760;Float;False;Property;_Q2_123;Color Ramp.002 / Color 0;12;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ColorNode;125;9400,11990;Float;False;Property;_Q2_125;Color Ramp.002 / Color 1;14;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SaturateNode;3250;11440,11300;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3261;2160,440;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.ColorNode;138;-600,1610;Float;False;Property;_Q2_138;Specular BSDF / Clear Coat Normal;23;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;3251;11680,11300;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.DotProductOpNode;3262;2400,220;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3263;0,440;Inherit;False;Constant;_Float22;Float 22;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3252;1920,880;Inherit;False;FLOAT;0;0;0;0;1;0;COLOR;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3264;2640,220;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3357;240,1980;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SqrtOpNode;3265;2880,220;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3268;2160,660;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3277;0,880;Inherit;False;Constant;_Float24;Float 24;67;0;Create;True;0;0;0;False;0;False;0.003;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3278;2160,1100;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3361;480,2200;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3362;0,3300;Inherit;False;Constant;_Float35;Float 35;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;3367;240,2200;Inherit;False;return float4(Q2Ctx.V,0)@;4;Create;1;True;In0;FLOAT;0;In;;Inherit;False;URP_Surface_V;True;False;0;;False;1;0;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;3369;240,2420;Float;False;Light l=GetMainLight()@return float4(l.direction,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP_MainLight_Direction;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3266;3120,220;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;3267;0,660;Inherit;False;Constant;_Float23;Float 23;67;0;Create;True;0;0;0;False;0;False;0.001;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.AbsOpNode;3269;2400,440;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3271;2160,880;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3279;2400,880;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3363;720,880;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3368;480,2420;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3370;480,2640;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3270;2640,440;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3272;2400,660;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3273;3360,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3280;2640,660;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3358;0,3080;Inherit;False;Constant;_Float34;Float 34;67;0;Create;True;0;0;0;False;0;False;1E-08;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3359;480,1980;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;3364;960,220;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3375;720,1100;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;137;-600,1840;Float;False;Property;_Q2_137;Specular BSDF / Clear Coat Roughness;22;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3274;3600,0;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3282;0,1100;Inherit;False;Constant;_Float25;Float 25;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3294;2880,660;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;3295;2880,880;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3300;2640,880;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;3301;2880,1100;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;3360;720,660;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3365;1200,220;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;3376;960,440;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3377;0,3740;Inherit;False;Constant;_Float36;Float 36;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3281;3840,0;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3283;2880,440;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3296;3120,440;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3302;3120,660;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3366;1680,1540;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3373;240,2860;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3378;1200,440;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3284;4080,0;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3285;0,1320;Inherit;False;Constant;_Float26;Float 26;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3297;3360,440;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3303;3360,660;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;3379;1440,220;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3382;1920,1760;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3391;0,4180;Inherit;False;Constant;_Float38;Float 38;67;0;Create;True;0;0;0;False;0;False;0.003;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3392;480,3080;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3275;3360,220;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3286;4320,0;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;3298;3600,440;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;3304;3600,660;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3380;1680,1760;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;3381;0,3960;Inherit;False;Constant;_Float37;Float 37;67;0;Create;True;0;0;0;False;0;False;0.001;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.AbsOpNode;3383;2160,1980;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3385;1920,1980;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3393;720,1320;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3091;240,5620;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SaturateNode;3276;3600,220;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3287;0,1540;Inherit;False;Constant;_Float27;Float 27;67;0;Create;True;0;0;0;False;0;False;3.141593;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3288;4560,0;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3299;3840,220;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3305;3840,440;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3384;2400,1760;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3386;2160,2200;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3387;1920,2200;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3394;960,660;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3095;480,5840;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3096;0,5620;Inherit;False;Constant;_Float10;Float 10;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3289;4800,0;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3290;0,1760;Inherit;False;Constant;_Float28;Float 28;67;0;Create;True;0;0;0;False;0;False;1E-07;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3306;4080,220;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3307;0,2200;Inherit;False;Constant;_Float30;Float 30;67;0;Create;True;0;0;0;False;0;False;1E-05;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;3311;3840,660;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3331;2160,1760;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3388;2160,2420;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3396;0,4400;Inherit;False;Constant;_Float39;Float 39;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3408;2640,1760;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;3409;1200,880;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3414;2400,2200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;3415;1200,1100;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3097;720,5620;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;133;-600,460;Float;False;Property;_Q2_133;Specular BSDF / Specular;18;0;Create;True;0;0;0;False;0;False;0.25,0.25,0.25,1;0.2499999,0.2499999,0.2499999,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SimpleAddOpNode;3291;5040,0;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3293;0,1980;Inherit;False;Constant;_Float29;Float 29;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3308;4320,220;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3312;4080,440;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3332;2400,1540;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3395;2400,1980;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3397;1200,660;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3410;2880,1980;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3416;2640,1980;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;3089;240,5400;Inherit;False;return float4(Q2Ctx.geoN,0)@;4;Create;1;True;In0;FLOAT;0;In;;Inherit;False;URP_Surface_geoN;True;False;0;;False;1;0;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;3092;0,5400;Inherit;False;Constant;_Float9;Float 9;67;0;Create;True;0;0;0;False;0;False;1E-08;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3093;480,5620;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;3098;960,5400;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3253;240,880;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3292;5280,0;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3309;4560,220;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3313;4320,440;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;3333;2640,1320;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3398;2640,1540;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3399;0,4620;Inherit;False;Constant;_Float40;Float 40;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3411;3120,1320;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3417;2880,2200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3090;480,5400;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.StepOpNode;3094;720,5400;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3099;1200,5400;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CustomExpressionNode;3223;1680,0;Float;False;Light l=GetMainLight()@return float4(l.direction,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP_MainLight_Direction;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.OneMinusNode;3310;480,880;Inherit;False;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3314;4560,440;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3317;5520,0;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3325;0,2640;Inherit;False;Constant;_Float32;Float 32;67;0;Create;True;0;0;0;False;0;False;-1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3334;2880,1540;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3389;1920,2420;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3400;2880,1760;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;3412;3360,1540;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;3418;3120,1540;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3100;1440,5400;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3224;1920,0;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3315;4800,220;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3318;5760,0;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3319;0,2420;Inherit;False;Constant;_Float31;Float 31;67;0;Create;True;0;0;0;False;0;False;20;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3326;2160,1540;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3335;3120,880;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3390;2160,2640;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3401;0,4840;Inherit;False;Constant;_Float41;Float 41;67;0;Create;True;0;0;0;False;0;False;3.141593;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3402;3120,1100;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3413;3600,1320;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3419;3360,1760;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;3103;1680,5400;Float;False;Light l=GetMainLight()@return float4(l.direction,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP_MainLight_Direction;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;1002;-600,0;Float;False;Property;_Q2_SceneEnvironment;Unity Environment Contribution;61;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;3225;1680,220;Float;False;Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1))@l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow)@return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP_MainLight_Shadowed_Radiance;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.DotProductOpNode;3231;2160,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;3259;1680,1320;Float;False;Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1))@l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow)@return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP_MainLight_Shadowed_Radiance;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3316;5040,220;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMinOpNode;3320;6000,0;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ReflectOpNode;3327;2400,1320;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.OneMinusNode;3330;480,1100;Inherit;False;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3336;3360,880;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3403;3360,1320;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3404;0,5060;Inherit;False;Constant;_Float42;Float 42;67;0;Create;True;0;0;0;False;0;False;1E-07;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3420;3840,1320;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3421;0,5500;Inherit;False;Constant;_Float44;Float 44;67;0;Create;True;0;0;0;False;0;False;1E-05;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;3425;2400,2420;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3104;1920,5400;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.ColorNode;1003;-600,230;Float;False;Property;_Q2_SourceWorld;Blender World Background;62;0;Create;True;0;0;0;False;0;False;0.05,0.05,0.05,1;0.04999992,0.04999992,0.04999992,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;1001;-600,690;Float;False;Property;_Q2_SpecularScale;Eevee Direct Specular Calibration;60;0;Create;True;0;0;0;False;0;False;8;8;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3221;240,440;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3226;1920,220;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CustomExpressionNode;3227;1680,440;Float;False;return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP_Additional_Diffuse;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;3229;1680,660;Float;False;return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP_SphericalHarmonics;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SaturateNode;3232;2400,0;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3260;1920,1540;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3321;6240,0;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CustomExpressionNode;3323;2160,1320;Float;False;return float4(Q2AdditionalSpecular(Q2Ctx,I0.xyz,I1.x,I2.xyz),0)@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;URP_Additional_Specular_Loop;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;3328;2640,1100;Float;False;return float4(GlossyEnvironmentReflection(I0.xyz,Q2Ctx.posWS,I1.x,Q2Ctx.ao),0)@;4;Create;2;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;URP_Reflection_Probe;True;False;0;;False;2;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3337;3600,880;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3405;3600,1100;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3407;0,5280;Inherit;False;Constant;_Float43;Float 43;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3422;4080,1100;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3426;2640,2200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;3105;1680,5620;Float;False;Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS),Q2Ctx.posWS,half4(1,1,1,1))@l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow)@return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP_MainLight_Shadowed_Radiance;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.DotProductOpNode;3111;2160,5400;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3222;240,660;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3228;1920,440;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3230;1920,660;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3233;2640,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SaturateNode;3235;480,660;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3254;240,1100;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3322;6480,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3324;2400,1100;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3329;2880,1320;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3338;3840,880;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;3340;0,2860;Inherit;False;Constant;_Float33;Float 33;67;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;3374;0,3520;Inherit;False;Constant;_Vector7;Vector 7;67;0;Create;True;0;0;0;False;0;False;0.04,0.04,0.04;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleDivideOpNode;3406;3840,1100;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3423;4320,880;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3427;2880,2420;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3101;240,5840;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3106;1920,5620;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CustomExpressionNode;3107;1680,5840;Float;False;return float4(Q2AdditionalDiffuse(Q2Ctx,I0.xyz),0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP_Additional_Diffuse;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;3109;1680,6060;Float;False;return float4(max(0,SampleSH(I0.xyz))*Q2Ctx.ao,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP_SphericalHarmonics;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SaturateNode;3112;2400,5400;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;132;-600,1150;Float;False;Property;_Q2_132;Specular BSDF / Base Color;17;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SimpleAddOpNode;3234;2880,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;3236;2160,220;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3339;6720,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3341;480,1320;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3343;4080,660;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3344;4080,880;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SaturateNode;3345;480,1540;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;3424;240,3080;Inherit;False;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3428;3120,1760;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3431;4560,660;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3102;240,6060;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3108;1920,5840;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3110;1920,6060;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3113;2640,5400;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SaturateNode;3115;480,6060;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;135;-600,920;Float;False;Property;_Q2_135;Specular BSDF / Transparency;20;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3237;3120,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3342;6960,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;3346;4320,660;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3351;240,1540;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3429;3360,1980;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3432;4800,440;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3433;0,5720;Inherit;False;Constant;_Float45;Float 45;67;0;Create;True;0;0;0;False;0;False;20;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;155;-600,5400;Float;False;Property;_Q2_155;漫射 BSDF.004 / Color;34;0;Create;True;0;0;0;False;0;False;0.8,0.8,0.8,1;0.8,0.8,0.8,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SimpleAddOpNode;3114;2880,5400;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;3116;2160,5620;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.ColorNode;134;-600,1380;Float;False;Property;_Q2_134;Specular BSDF / Emissive Color;19;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SimpleAddOpNode;3347;7200,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3348;240,1320;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3352;3360,1100;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CustomExpressionNode;3371;240,2640;Float;False;Light l=GetMainLight()@return float4(l.color*l.distanceAttenuation*l.shadowAttenuation,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP_MainLight_Radiance;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3430;3600,1540;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMinOpNode;3434;5040,440;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3117;3120,5400;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3118;240,6280;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;136;-600,2070;Float;False;Property;_Q2_136;Specular BSDF / Clear Coat;21;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;3349;480,1760;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3353;7440,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3354;240,1760;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3372;480,2860;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3435;5280,220;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;1000;-600,5630;Float;False;Property;_Q2_LightingScale;Eevee Diffuse Light Calibration;59;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3119;3360,5400;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;3120;0,5840;Inherit;False;Constant;_Float11;Float 11;67;0;Create;True;0;0;0;False;0;False;0.3183099;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3350;720,440;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3355;7680,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3436;5520,220;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3437;240,3300;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3121;3600,5400;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3122;240,6500;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3356;7920,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3438;5760,220;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3123;3840,5400;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;3124;0,6060;Inherit;False;Constant;_Float12;Float 12;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3439;8160,0;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;167;550,10000;Float;False;Property;_Q2_167;图像纹理.008 / UV Channel;42;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TexturePropertyNode;2100;-8500,2000;Inherit;True;Property;_Tex0;Diffuse;63;0;Create;True;0;0;0;True;0;False;a22faa9fd1ed4f2db4623b1d4b3201b2;a22faa9fd1ed4f2db4623b1d4b3201b2;False;white;Auto;Texture2D;-1;0;2;SAMPLER2D;0;SAMPLERSTATE;1
Node;AmplifyShaderEditor.DynamicAppendNode;3125;0,6280;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;140;14400,11300;Float;False;Property;_Q2_140;Color Ramp.003 / Position 0;24;0;Create;True;0;0;0;False;0;False;0.05;0.05;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;142;14400,11530;Float;False;Property;_Q2_142;Color Ramp.003 / Position 1;26;0;Create;True;0;0;0;False;0;False;0.55;0.55;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3440;0,5940;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;168;1000,10000;Float;False;return SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,HSUV(Q2Ctx,I0.x).xy)@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;SAMPLER2D;0,0,0,0;In;;Float;False;Diffuse_Texture_Linear;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;SAMPLER2D;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3126;240,15900;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;116;-600,11300;Float;False;Property;_Q2_116;Color Ramp / Position 0;7;0;Create;True;0;0;0;False;0;False;0.01;0.01;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;118;-600,11530;Float;False;Property;_Q2_118;Color Ramp / Position 1;9;0;Create;True;0;0;0;False;0;False;0.99;0.99;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3195;15000,9000;Inherit;False;FLOAT4;0;0;0;0;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3441;15240,11300;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;3442;15000,11300;Inherit;False;Constant;_Vector8;Vector 8;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3446;15240,11740;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3447;15240,11960;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RGBToHSVNode;3127;480,15900;Inherit;False;1;0;FLOAT3;0,0,0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3128;240,16120;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3159;10240,18200;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3196;480,11300;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;3197;0,11300;Inherit;False;Constant;_Vector5;Vector 5;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3201;240,11520;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3202;240,11740;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3443;15480,11300;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3444;15240,11520;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3448;15480,11520;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3449;15000,11520;Inherit;False;Constant;_Float46;Float 46;67;0;Create;True;0;0;0;False;0;False;1E-07;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;180;9400,18200;Float;False;Property;_Q2_180;Hue/Saturation/Value / Hue;51;0;Create;True;0;0;0;False;0;False;0.5;0.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3129;0,15900;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RGBToHSVNode;3160;10480,18200;Inherit;False;1;0;FLOAT3;0,0,0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.RangedFloatNode;148;9400,13600;Float;False;Property;_Q2_148;Color Ramp.001 / Position 0;29;0;Create;True;0;0;0;False;0;False;0.01;0.01;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;150;9400,13830;Float;False;Property;_Q2_150;Color Ramp.001 / Position 1;31;0;Create;True;0;0;0;False;0;False;0.99;0.99;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3198;720,11300;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3199;240,11300;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3203;480,11520;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3204;0,11520;Inherit;False;Constant;_Float18;Float 18;67;0;Create;True;0;0;0;False;0;False;1E-07;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3445;15720,11300;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3450;15720,11520;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3465;5000,13600;Inherit;False;FLOAT4;2;2;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;160;9400,15900;Float;False;Property;_Q2_160;颜色渐变.009 / Position 0;36;0;Create;True;0;0;0;False;0;False;0.2181818;0.2181818;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;162;9400,16130;Float;False;Property;_Q2_162;颜色渐变.009 / Position 1;38;0;Create;True;0;0;0;False;0;False;0.3340908;0.3340908;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;181;9400,18430;Float;False;Property;_Q2_181;Hue/Saturation/Value / Saturation;52;0;Create;True;0;0;0;False;0;False;1.5;1.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3130;5000,15900;Inherit;False;FLOAT4;2;2;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3161;10720,18200;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3162;10240,18420;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;145;-600,13600;Float;False;Property;_Q2_145;Mix / Factor;28;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3200;960,11300;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3205;720,11520;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3451;15960,11300;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3466;10480,13600;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;3467;10000,13600;Inherit;False;Constant;_Vector11;Vector 11;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3471;10240,13820;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3472;10240,14040;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;164;9400,16820;Float;False;Property;_Q2_164;颜色渐变.009 / Position 2;40;0;Create;True;0;0;0;False;0;False;0.3454544;0.3454544;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;182;9400,18660;Float;False;Property;_Q2_182;Hue/Saturation/Value / Value;53;0;Create;True;0;0;0;False;0;False;1.5;1.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3131;10480,15900;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;3132;10000,15900;Inherit;False;Constant;_Vector2;Vector 2;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3136;10240,16120;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3137;10240,16340;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3163;10960,18200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3164;10000,18200;Inherit;False;Constant;_Float15;Float 15;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3167;10720,18420;Inherit;False;FLOAT;1;1;1;1;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3168;10240,18640;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;141;14400,11760;Float;False;Property;_Q2_141;Color Ramp.003 / Color 0;25;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ColorNode;143;14400,11990;Float;False;Property;_Q2_143;Color Ramp.003 / Color 1;27;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SimpleDivideOpNode;3206;1200,11300;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3452;16200,11300;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3454;240,13600;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;3455;0,13600;Inherit;False;Constant;_Vector9;Vector 9;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;3468;10720,13600;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3469;10240,13600;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3473;10480,13820;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3474;10000,13820;Inherit;False;Constant;_Float47;Float 47;67;0;Create;True;0;0;0;False;0;False;1E-07;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3021;15240,15900;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3042;240,18200;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;3133;10720,15900;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3134;10240,15900;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3138;10480,16120;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3139;10000,16120;Inherit;False;Constant;_Float13;Float 13;67;0;Create;True;0;0;0;False;0;False;1E-07;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3146;10240,16780;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3147;10240,17000;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3165;11200,18200;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3169;10960,18420;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3171;10720,18640;Inherit;False;FLOAT;2;2;2;2;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3172;10240,18860;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;117;-600,11760;Float;False;Property;_Q2_117;Color Ramp / Color 0;8;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ColorNode;119;-600,11990;Float;False;Property;_Q2_119;Color Ramp / Color 1;10;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SaturateNode;3207;1440,11300;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3453;16440,11300;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.DotProductOpNode;3456;480,13600;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3470;10960,13600;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3475;10720,13820;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;169;14400,15900;Float;False;Property;_Q2_169;色相/饱和度/明度.006 / Hue;43;0;Create;True;0;0;0;False;0;False;0.5;0.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;174;-600,18200;Float;False;Property;_Q2_174;色相/饱和度/明度.007 / Hue;47;0;Create;True;0;0;0;False;0;False;0.5;0.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;183;9400,18890;Float;False;Property;_Q2_183;Hue/Saturation/Value / Factor;54;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RGBToHSVNode;3022;15480,15900;Inherit;False;1;0;FLOAT3;0,0,0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.RGBToHSVNode;3043;480,18200;Inherit;False;1;0;FLOAT3;0,0,0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3135;10960,15900;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3140;10720,16120;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3144;10240,16560;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3148;10480,16340;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3149;10000,16340;Inherit;False;Constant;_Float14;Float 14;67;0;Create;True;0;0;0;False;0;False;1E-07;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;3166;11440,18200;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3170;11200,18420;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3173;10960,18640;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;153;14400,13600;Float;False;Property;_Q2_153;Mix.001 / Factor;33;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3208;1680,11300;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.SaturateNode;3457;720,13600;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;3459;0,13820;Inherit;False;Constant;_Vector10;Vector 10;67;0;Create;True;0;0;0;False;0;False;1,1,1;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3460;1680,13600;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3476;11200,13600;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;170;14400,16130;Float;False;Property;_Q2_170;色相/饱和度/明度.006 / Saturation;44;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;175;-600,18430;Float;False;Property;_Q2_175;色相/饱和度/明度.007 / Saturation;48;0;Create;True;0;0;0;False;0;False;1.25;1.25;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3023;15720,15900;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3024;15240,16120;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3044;720,18200;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3045;240,18420;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3141;11200,15900;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3145;10960,16120;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3150;10720,16340;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.HSVToRGBNode;3174;11680,18200;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3175;10240,19080;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3176;10240,19300;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;149;9400,14060;Float;False;Property;_Q2_149;Color Ramp.001 / Color 0;30;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ColorNode;151;9400,14290;Float;False;Property;_Q2_151;Color Ramp.001 / Color 1;32;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SwizzleNode;3458;1920,13600;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;3461;1920,13820;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SaturateNode;3477;11440,13600;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3479;15240,13600;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;3480;15000,13600;Inherit;False;Constant;_Vector12;Vector 12;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.ColorNode;161;9400,16360;Float;False;Property;_Q2_161;颜色渐变.009 / Color 0;37;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ColorNode;163;9400,16590;Float;False;Property;_Q2_163;颜色渐变.009 / Color 1;39;0;Create;True;0;0;0;False;0;False;0.4999998,0.4999998,0.4999998,1;0.4999998,0.4999998,0.4999998,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;171;14400,16360;Float;False;Property;_Q2_171;色相/饱和度/明度.006 / Value;45;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;176;-600,18660;Float;False;Property;_Q2_176;色相/饱和度/明度.007 / Value;49;0;Create;True;0;0;0;False;0;False;0.5;0.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;101;8288,11360;Float;False;Property;_Q2_101;图像纹理.006 / UV Channel;0;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;186;14400,18200;Float;False;Property;_Q2_186;Brightness/Contrast / Contrast;56;0;Create;True;0;0;0;False;0;False;1.5;1.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TexturePropertyNode;2103;-6700,2780;Inherit;True;Property;_Tex3;Opacity Mask;66;0;Create;True;0;0;0;True;0;False;111cc734ea0e4771bbddfae2fd9a04ef;111cc734ea0e4771bbddfae2fd9a04ef;False;white;Auto;Texture2D;-1;0;2;SAMPLER2D;0;SAMPLERSTATE;1
Node;AmplifyShaderEditor.SimpleAddOpNode;3025;15960,15900;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3026;15000,15900;Inherit;False;Constant;_Float2;Float 2;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3029;15720,16120;Inherit;False;FLOAT;1;1;1;1;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3030;15240,16340;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3046;960,18200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3047;0,18200;Inherit;False;Constant;_Float3;Float 3;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3050;720,18420;Inherit;False;FLOAT;1;1;1;1;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3051;240,18640;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3142;11440,15900;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3151;11200,16120;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3177;11920,18200;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3178;10240,19520;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3462;2160,13600;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3463;1920,14040;Inherit;False;FLOAT;3;3;3;3;1;0;COLOR;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3478;11680,13600;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.DotProductOpNode;3481;15480,13600;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;165;9400,17050;Float;False;Property;_Q2_165;颜色渐变.009 / Color 2;41;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;185;14400,18430;Float;False;Property;_Q2_185;Brightness/Contrast / Brightness;55;0;Create;True;0;0;0;False;0;False;3;3;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;102;8736,11360;Float;False;return Q2Cubic(TEXTURE2D_ARGS(_Tex3,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex3_TexelSize)@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;SAMPLER2D;0,0,0,0;In;;Float;False;FTM_Cubic;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;SAMPLER2D;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3027;16200,15900;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3031;15960,16120;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3033;15720,16340;Inherit;False;FLOAT;2;2;2;2;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3034;15240,16560;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3048;1200,18200;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3052;960,18420;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3054;720,18640;Inherit;False;FLOAT;2;2;2;2;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3055;240,18860;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3143;11680,15900;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.SaturateNode;3152;11440,16120;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3179;10000,18420;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;3180;15000,18200;Inherit;False;Constant;_Float16;Float 16;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3181;15240,18200;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3184;15240,18640;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3185;15000,18420;Inherit;False;Constant;_Float17;Float 17;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3464;0,14040;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SaturateNode;3482;15720,13600;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;3484;15000,13820;Inherit;False;Constant;_Vector13;Vector 13;67;0;Create;True;0;0;0;False;0;False;1,1,1;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3485;16920,13600;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;172;14400,16590;Float;False;Property;_Q2_172;色相/饱和度/明度.006 / Factor;46;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;177;-600,18890;Float;False;Property;_Q2_177;色相/饱和度/明度.007 / Factor;50;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;105;4400,9000;Float;False;Property;_Q2_105;颜色渐变.006 / Position 0;1;0;Create;True;0;0;0;False;0;False;0.01;0.01;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;107;4400,9230;Float;False;Property;_Q2_107;颜色渐变.006 / Position 1;3;0;Create;True;0;0;0;False;0;False;0.99;0.99;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3000;0,9000;Inherit;False;FLOAT4;0;0;0;0;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.FractNode;3028;16440,15900;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3032;16200,16120;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3035;15960,16340;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;3049;1440,18200;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3053;1200,18420;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3056;960,18640;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3153;11920,15900;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleAddOpNode;3182;15480,18200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3183;15240,18420;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3186;15480,18420;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3189;15240,18860;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3483;15240,13820;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;3486;17160,13600;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3001;5480,9000;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;3002;5000,9000;Inherit;False;Constant;_Vector0;Vector 0;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3006;5240,9220;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3007;5240,9440;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.HSVToRGBNode;3036;16680,15900;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3037;15240,16780;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3038;15240,17000;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.HSVToRGBNode;3057;1680,18200;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3058;240,19080;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3059;240,19300;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3154;7160,18200;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;3155;5000,18200;Inherit;False;Constant;_Vector3;Vector 3;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3187;15720,18200;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3190;15720,18420;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3487;17400,13600;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3488;15240,14040;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3003;5720,9000;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3004;5240,9000;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3008;5480,9220;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3009;5000,9220;Inherit;False;Constant;_Float0;Float 0;67;0;Create;True;0;0;0;False;0;False;1E-07;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3039;16920,15900;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3040;15240,17220;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3060;1920,18200;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3061;240,19520;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3156;7400,18200;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;3188;15000,18640;Inherit;False;Constant;_Vector4;Vector 4;67;0;Create;True;0;0;0;False;0;False;0,0,0;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;3191;15960,18200;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DynamicAppendNode;3489;15000,14040;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;3005;5960,9000;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3010;5720,9220;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3041;15000,16120;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.DynamicAppendNode;3062;0,18420;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SaturateNode;3157;7640,18200;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3192;16200,18200;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3193;15240,19080;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3490;240,20500;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;3491;0,20500;Inherit;False;Constant;_Vector14;Vector 14;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.RangedFloatNode;191;14400,20500;Float;False;Property;_Q2_191;Combine Color / Blue;57;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;3011;6200,9000;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3158;7880,18200;Inherit;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.DynamicAppendNode;3194;15000,18860;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3501;5000,20500;Inherit;False;FLOAT4;0;0;0;0;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3503;10000,20500;Inherit;False;FLOAT4;1;1;1;1;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.DotProductOpNode;3492;480,20500;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;106;4400,9460;Float;False;Property;_Q2_106;颜色渐变.006 / Color 0;2;0;Create;True;0;0;0;False;0;False;0.35,0.35,0.35,1;0.3499998,0.3499998,0.3499998,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ColorNode;108;4400,9690;Float;False;Property;_Q2_108;颜色渐变.006 / Color 1;4;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;193;-600,22800;Float;False;Property;_Q2_193;Mix.003 / Factor;58;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3012;6440,9000;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3495;3120,20720;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3496;240,20720;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3502;15480,20500;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3504;15480,20720;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3505;15240,20500;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;3493;720,20500;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;12000;2800,20000;Inherit;False;Property;_Q2_OriginalHighlightEnabled;Enable Original Blender Highlight;93;1;[ToggleUI];Create;True;0;0;0;True;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;110;9400,9000;Float;False;Property;_Q2_110;透明 BSDF.002 / Color;5;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;3013;6680,9000;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.SwizzleNode;3494;3120,20500;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;3497;3360,20500;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.HSVToRGBNode;3506;15720,20500;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.RangedFloatNode;3507;15000,20500;Inherit;False;Constant;_Float48;Float 48;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3509;240,22800;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;3510;0,22800;Inherit;False;Constant;_Vector15;Vector 15;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;12001;3300,20000;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3014;6920,22800;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;3015;5000,22800;Inherit;False;Constant;_Vector1;Vector 1;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3018;10240,9000;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;3019;10000,9000;Inherit;False;Constant;_Float1;Float 1;67;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3498;3600,20500;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3499;3120,20940;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3508;15000,20720;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.DotProductOpNode;3511;480,22800;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3016;7160,22800;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3020;10000,9220;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.DynamicAppendNode;3500;0,20720;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SaturateNode;3512;720,22800;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector3Node;3514;0,23020;Inherit;False;Constant;_Vector16;Vector 16;67;0;Create;True;0;0;0;False;0;False;1,1,1;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3515;240,23240;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SaturateNode;3017;7400,22800;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3513;240,23020;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;3516;960,22800;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3520;5240,22800;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;3521;5000,23020;Inherit;False;Constant;_Vector17;Vector 17;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SwizzleNode;3530;5240,23680;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3517;1200,22800;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3518;240,23460;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;3522;5480,22800;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;3529;7640,23020;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;3531;5480,23240;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;3519;0,23240;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SaturateNode;3523;5720,22800;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;3524;5240,23020;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3525;5240,23240;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3532;7880,22800;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3526;5480,23020;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;3527;5240,23460;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3533;8120,22800;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;3528;7640,22800;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.OneMinusNode;3534;8360,22800;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;2030;-7300,2000;Float;False;float4(GetNormalizedScreenSpaceUV(input.positionCS),0,0);4;Create;0;URP_Exact_Screen_UV;True;False;0;;False;0;1;FLOAT4;0
Node;AmplifyShaderEditor.DynamicAppendNode;3535;5000,23240;Inherit;False;FLOAT4;4;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;2020;-8500,2000;Float;False;return Q2ToLitSurface(I0,I1.xy)@;4;Create;2;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;Preserve_Current_RGBA;True;False;0;;False;2;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;156;4150,7720;Float;False;Property;_Q2_156;漫射 BSDF.004 / Roughness;35;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1004;288,7408;Inherit;False;UV_Chanel009;-1;True;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;3536;10000,22800;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;3537;15000,22800;Inherit;False;Constant;_Float49;Float 49;67;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;9002;20120,9000;Inherit;False;2;2;0;FLOAT4;0,0,0,0;False;1;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;9001;19800,9220;Inherit;False;Constant;_Float50;Float 50;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10000;24000,0;Inherit;False;Property;_HairHighlightEnabled;Enable Extra Anisotropic Highlight;90;1;[ToggleUI];Create;True;0;0;0;True;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10001;24000,210;Inherit;False;Property;_HairHighlightStrength;Highlight Strength (0 = Original);89;0;Create;True;0;0;0;True;0;False;1.83;0;0;10;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;10002;24000,420;Inherit;False;Property;_HairHighlightColor;Highlight Color;88;1;[HDR];Create;True;0;0;0;True;0;False;1,1,1,1;0,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SwizzleNode;10003;24250,0;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10004;24000,630;Inherit;False;Property;_HairHighlightWidth;Highlight Width;87;0;Create;True;0;0;0;True;0;False;0.1892955;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10005;24000,840;Inherit;False;Property;_HairHighlightDarkInfluence;Dark Region Influence (0 Ignore - 1 Full);86;0;Create;True;0;0;0;True;0;False;0.764;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;10006;24000,1050;Float;False;return float4(Q2Ctx.posWS,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP posWS;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;10007;24250,210;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CustomExpressionNode;10008;24000,1260;Float;False;return float4(Q2Ctx.N,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP N;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;10009;24250,420;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CustomExpressionNode;10010;24000,1470;Float;False;return float4(Q2Ctx.V,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP V;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;10011;24250,630;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CustomExpressionNode;10012;24000,1680;Float;False;return _HeadForward@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;Head Forward binding;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;10013;24250,840;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CustomExpressionNode;10014;24000,1890;Float;False;return _HeadRight@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;Head Right binding;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;10015;24250,1050;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CustomExpressionNode;10016;24000,2100;Float;False;return _HairHeadOriginWS@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;Head Origin binding;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CrossProductOpNode;10017;24500,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;10018;24750,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10019;24000,2310;Inherit;False;Constant;_Float55;Float 55;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10020;25000,0;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;10021;25250,0;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10022;25500,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10023;24250,1260;Inherit;False;FLOAT;3;3;3;3;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10024;24000,2520;Inherit;False;Constant;_Float56;Float 56;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10025;24500,210;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;10026;24000,2730;Float;False;return float4(TransformObjectToWorld(_BoundsMin.xyz+_BoundsSize.xyz*.5),0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;Mesh bounds center;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;10027;24250,1470;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector4Node;10028;24000,2940;Inherit;False;Property;_HairCenterOffset;Sphere Center In Head Space;85;0;Create;True;0;0;0;True;0;False;0.13,0.2,-1.3,0;0,0,0,0;0;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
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
Node;AmplifyShaderEditor.SwizzleNode;10041;24250,2520;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10042;27250,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;10043;27500,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10044;24000,3150;Inherit;False;Constant;_Float57;Float 57;67;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10045;27750,0;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;10046;28000,0;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;10047;28250,0;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10048;24000,3360;Inherit;False;Property;_HairRadialNormalBlend;Mesh Normal Blend;84;0;Create;True;0;0;0;True;0;False;0.573;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10049;28500,0;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10050;24500,840;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10051;24000,3570;Inherit;False;Property;_HairDetailNormalStrength;Existing Strand Normal Detail;83;0;Create;True;0;0;0;True;0;False;0;0;0;1;0;1;FLOAT;0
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
Node;AmplifyShaderEditor.RangedFloatNode;10067;24000,3800;Inherit;False;Property;_HairStrandUV;Strand UV Channel;79;0;Create;True;0;0;0;True;0;False;3;0;0;0;0;1;FLOAT;0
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
Node;AmplifyShaderEditor.RangedFloatNode;10101;24000,6530;Inherit;False;Property;_HairUVFlowAxis;Strand Direction Axis;82;0;Create;True;0;0;0;True;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10102;24250,5060;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10103;27000,3800;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.CustomExpressionNode;10104;24000,6740;Float;False;return float4(Q2Ctx.T,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP T;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;10105;24250,5270;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;10106;27250,3800;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT2;0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10107;27500,3800;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CustomExpressionNode;10108;24000,6950;Float;False;return float4(Q2Ctx.B,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP B;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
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
Node;AmplifyShaderEditor.RangedFloatNode;10142;24000,8840;Inherit;False;Property;_HairUVFlowStrength;UV Direction Influence;81;0;Create;True;0;0;0;True;0;False;1;0;0;1;0;1;FLOAT;0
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
Node;AmplifyShaderEditor.RangedFloatNode;10160;24000,7600;Inherit;False;Property;_HairNoiseUV;Noise UV Channel;80;0;Create;True;0;0;0;True;0;False;3;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;10161;24000,7810;Float;False;return float4(HSUV(Q2Ctx,I0.x),0)@;4;Create;2;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;Select noise UV;True;False;0;;False;2;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;10162;24250,7600;Inherit;False;FLOAT2;0;1;1;1;1;0;FLOAT4;0,0,0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.Vector4Node;10163;24000,8020;Inherit;False;Property;_HairStrandTiling;Noise Tiling XY;91;0;Create;True;0;0;0;True;0;False;100,2,0,0;0,0,0,0;0;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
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
Node;AmplifyShaderEditor.RangedFloatNode;10354;24000,20410;Inherit;False;Constant;_Float108;Float 108;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10355;29000,7600;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10356;24000,20620;Inherit;False;Constant;_Float109;Float 109;67;0;Create;True;0;0;0;False;0;False;2;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10357;29250,7600;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10358;24000,20830;Inherit;False;Property;_HairStrandNoise;Strand Noise Strength (0 = Off);78;0;Create;True;0;0;0;True;0;False;0.072;0;0;0.3;0;1;FLOAT;0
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
Node;AmplifyShaderEditor.RangedFloatNode;10401;24000,13290;Inherit;False;Property;_HairBandViewFalloff;Anisotropic Concentration (0 Broad - 1 Focused);75;0;Create;True;0;0;0;True;0;False;1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10402;24250,11610;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10403;24500,11610;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Exp2OpNode;10404;24750,11820;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10405;24000,13500;Inherit;False;Constant;_Float121;Float 121;67;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10406;25000,11820;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.PowerNode;10407;29250,11400;Inherit;False;False;2;0;FLOAT;0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;10408;24000,13710;Float;False;Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS))@return float4(l.direction,l.distanceAttenuation)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP main light;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;10409;24000,13920;Float;False;Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS))@return float4(l.color,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP main light colour;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;10410;24250,11820;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CustomExpressionNode;10411;24000,14130;Float;False;Light l=GetMainLight(HSShadowCoord(Q2Ctx.posWS))@return HsinCharacterShadowAttenuation(l.shadowAttenuation,Q2Ctx.localShadow)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP shadow visibility;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;10412;24250,12030;Inherit;False;FLOAT;0;0;0;0;1;0;FLOAT4;0,0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10413;24500,11820;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10414;24000,14340;Inherit;False;Constant;_Float122;Float 122;67;0;Create;True;0;0;0;False;0;False;-0.05;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10415;24000,14550;Inherit;False;Constant;_Float123;Float 123;67;0;Create;True;0;0;0;False;0;False;0.2;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;10416;24000,14760;Float;False;return float4(Q2Ctx.geoN,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;URP geoN;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SwizzleNode;10417;24250,12240;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10418;24000,14970;Inherit;False;Property;_HairDiffuseNormalInfluence;Diffuse Normal Detail;68;0;Create;True;0;0;0;True;0;False;0;0;0;1;0;1;FLOAT;0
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
Node;AmplifyShaderEditor.SwizzleNode;10430;24250,12660;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10431;24000,15810;Inherit;False;Constant;_Vector56;Vector 56;67;0;Create;True;0;0;0;False;0;False;0.2126,0.7152,0.0722;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DotProductOpNode;10432;24500,12240;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SmoothstepOpNode;10433;24750,12240;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;10434;24250,12870;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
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
Node;AmplifyShaderEditor.DotProductOpNode;10463;34250,15200;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10464;24000,15410;Inherit;False;Property;_HairHighlightShift;Highlight Band Position;69;0;Create;True;0;0;0;True;0;False;0.375;0;-1;1;0;1;FLOAT;0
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
Node;AmplifyShaderEditor.RangedFloatNode;10490;24000,16460;Inherit;False;Property;_HairSecondaryOffset;Secondary Band Offset;70;0;Create;True;0;0;0;True;0;False;-0.017;0;-0.5;0.5;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10491;35000,15830;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10492;24000,16670;Inherit;False;Property;_HairSecondaryWidth;Secondary Width;71;0;Create;True;0;0;0;True;0;False;0.2707317;0;0;1;0;1;FLOAT;0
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
Node;AmplifyShaderEditor.RangedFloatNode;10516;24000,17720;Inherit;False;Property;_HairSecondaryStrength;Secondary Strength;77;0;Create;True;0;0;0;True;0;False;0;0;0;10;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10517;37250,15200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10518;37500,15200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10519;37750,15200;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10520;38000,15200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10521;34500,15410;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10522;24000,17930;Inherit;False;Property;_HairUndercoatOffset;Undercoat Band Offset;73;0;Create;True;0;0;0;True;0;False;-0.026;0;-0.5;0.5;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10523;34750,15410;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10524;24000,18140;Inherit;False;Constant;_Float144;Float 144;67;0;Create;True;0;0;0;False;0;False;0.35;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10525;29750,15200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10526;35000,16040;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10527;24000,18350;Inherit;False;Property;_HairUndercoatWidth;Undercoat Width;74;0;Create;True;0;0;0;True;0;False;0.3374085;0;0;1;0;1;FLOAT;0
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
Node;AmplifyShaderEditor.SwizzleNode;10552;24250,19000;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.ColorNode;10553;24000,19000;Inherit;False;Property;_HairUndercoatColor;Undercoat Color;72;1;[HDR];Create;True;0;0;0;True;0;False;0.245184,0.3223107,0.4842767,1;0,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SwizzleNode;10554;24250,19210;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10555;24000,19210;Inherit;False;Property;_HairUndercoatStrength;Undercoat Strength;76;0;Create;True;0;0;0;True;0;False;0.98;0;0;10;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10556;37500,19000;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;10557;37750,19000;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10558;38000,19000;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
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
Node;AmplifyShaderEditor.Vector3Node;10570;24000,20470;Inherit;False;Constant;_Vector59;Vector 59;67;0;Create;True;0;0;0;False;0;False;1,0.8,1;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.Vector3Node;10571;24000,20680;Inherit;False;Constant;_Vector60;Vector 60;67;0;Create;True;0;0;0;False;0;False;0.79,1,0.94;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.RangedFloatNode;10572;24000,20890;Inherit;False;Constant;_Float155;Float 155;67;0;Create;True;0;0;0;False;0;False;-0.12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10573;24000,21100;Inherit;False;Constant;_Float156;Float 156;67;0;Create;True;0;0;0;False;0;False;0.12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SmoothstepOpNode;10574;35000,19000;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10575;35250,19000;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.Vector3Node;10576;24000,21310;Inherit;False;Constant;_Vector61;Vector 61;67;0;Create;True;0;0;0;False;0;False;1,1,1;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.RangedFloatNode;10577;24000,21520;Inherit;False;Property;_HairChromaticTint;Green Pink Fringe;67;0;Create;True;0;0;0;True;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10578;35500,19000;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10579;35750,19000;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;10580;38250,19000;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10581;24000,21730;Inherit;False;Constant;_Float158;Float 158;67;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;10582;38500,19000;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10583;38250,19210;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10584;38500,19210;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SaturateNode;10585;38750,19000;Inherit;False;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10586;39000,19000;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10587;39250,19000;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10588;24000,21940;Inherit;False;Property;_HairHighlightDebug;Hair Debug View;92;0;Create;True;0;0;0;True;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10589;38250,19420;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10590;24000,22150;Inherit;False;Constant;_Float160;Float 160;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;10591;24250,19420;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;10592;39500,19000;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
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
Node;AmplifyShaderEditor.RangedFloatNode;10606;24000,23200;Inherit;False;Constant;_Float165;Float 165;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;10607;34250,19000;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10608;24000,23410;Inherit;False;Constant;_Float166;Float 166;67;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10609;34500,19000;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;10610;24000,23620;Inherit;False;Constant;_Float167;Float 167;67;0;Create;True;0;0;0;False;0;False;5.5;0;0;0;0;1;FLOAT;0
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
Node;AmplifyShaderEditor.LerpOp;10633;41750,19000;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.ColorNode;13000;24000,23100;Inherit;False;Property;_HairFringeColorA;Fringe Side A Color;94;1;[HDR];Create;True;0;0;0;True;0;False;1,0.8,1,1;0,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;13002;24000,23310;Inherit;False;Property;_HairFringeStrengthA;Fringe Side A Strength;95;0;Create;True;0;0;0;True;0;False;1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;13004;24400,23100;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SaturateNode;13006;24400,23310;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;13008;24700,23100;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.ColorNode;13001;24000,23600;Inherit;False;Property;_HairFringeColorB;Fringe Side B Color;96;1;[HDR];Create;True;0;0;0;True;0;False;0.79,1,0.94,1;0,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;13003;24000,23810;Inherit;False;Property;_HairFringeStrengthB;Fringe Side B Strength;97;0;Create;True;0;0;0;True;0;False;1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SwizzleNode;13005;24400,23600;Inherit;False;FLOAT3;0;1;2;2;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SaturateNode;13007;24400,23810;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;13009;24700,23600;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;14000;24280,26200;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14001;24000,26200;Inherit;False;Constant;_Float51;Float 51;98;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;14002;24560,26200;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;14003;24840,26200;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;14004;25120,26200;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;14005;24280,26420;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14006;24000,26420;Inherit;False;Constant;_Float52;Float 52;98;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;14007;24560,26420;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;14008;24840,26420;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;14009;25120,26420;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SwizzleNode;14010;24280,26640;Inherit;False;FLOAT3;0;1;2;2;1;0;FLOAT4;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;14011;24560,26640;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14012;24000,26640;Inherit;False;Constant;_Float53;Float 53;98;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;14013;24840,26640;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;14014;25120,26640;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;14015;25400,26200;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleAddOpNode;14016;25680,26200;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;14017;25960,26200;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14018;24000,26860;Inherit;False;Constant;_Float54;Float 54;98;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;14019;26240,26200;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;14020;26520,26200;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;14021;26800,26200;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;14022;24000,27080;Inherit;False;Constant;_Float58;Float 58;98;0;Create;True;0;0;0;False;0;False;1E-08;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;14023;25960,26420;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;14024;26240,26420;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;14025;27080,26200;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;14026;24280,26860;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14027;24000,27300;Inherit;False;Constant;_Float59;Float 59;98;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;14028;24560,26860;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;14029;24840,26860;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;14030;25120,26860;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;14031;27360,26200;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;14032;24280,27080;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14033;24000,27520;Inherit;False;Constant;_Float62;Float 62;98;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;14034;24560,27080;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;14035;24840,27080;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;14036;25120,27080;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.DotProductOpNode;14037;25400,26420;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14038;24000,27740;Inherit;False;Constant;_Float70;Float 70;98;0;Create;True;0;0;0;False;0;False;-1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14039;24000,27960;Inherit;False;Constant;_Float79;Float 79;98;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ClampOpNode;14040;25680,26420;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14041;24000,28180;Inherit;False;Constant;_Float83;Float 83;98;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ASinOpNode;14042;25960,26640;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;14043;26240,26640;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SinOpNode;14044;26520,26420;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14045;24000,28400;Inherit;False;Property;_HairViewOffsetUp;View Offset Up Max;98;0;Create;True;0;0;0;True;0;False;0.1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14046;24000,28620;Inherit;False;Property;_HairViewOffsetDown;View Offset Down Max;99;0;Create;True;0;0;0;True;0;False;0.1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14047;24000,28840;Inherit;False;Constant;_Float124;Float 124;98;0;Create;True;0;0;0;False;0;False;-1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14048;24000,29060;Inherit;False;Constant;_Float131;Float 131;98;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;14049;24280,27300;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;14050;24560,27300;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14051;24000,29280;Inherit;False;Constant;_Float136;Float 136;98;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;14052;24280,27520;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ClampOpNode;14053;26800,26420;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;14054;27640,26200;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;15000;24280,30500;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15001;24000,30500;Inherit;False;Constant;_Float110;Float 110;100;0;Create;True;0;0;0;False;0;False;1E-12;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMaxOpNode;15002;24560,30500;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SqrtOpNode;15003;24840,30500;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;15004;25120,30500;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;15005;24000,30720;Inherit;False;Property;_HairLightTiltLeftMax;Light Tilt Left Max (Degrees);100;0;Create;True;0;0;0;True;0;False;30;0;0;90;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15006;24000,30940;Inherit;False;Property;_HairLightTiltRightMax;Light Tilt Right Max (Degrees);101;0;Create;True;0;0;0;True;0;False;30;0;0;90;0;1;FLOAT;0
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
Node;AmplifyShaderEditor.SimpleDivideOpNode;15045;28480,30500;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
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
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;0;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;ExtraPrePass;0;0;ExtraPrePass;5;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;True;1;1;False;;0;False;;0;1;False;;0;False;;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;True;True;True;True;0;False;;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;0;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;2;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;ShadowCaster;0;2;ShadowCaster;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;False;False;True;False;False;False;False;0;False;;False;False;False;False;False;False;False;False;False;True;1;False;;True;3;False;;False;True;1;LightMode=ShadowCaster;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;3;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;DepthOnly;0;3;DepthOnly;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;False;False;True;False;False;False;False;0;False;;False;False;False;False;False;False;False;False;False;True;1;False;;False;False;True;1;LightMode=DepthOnly;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;4;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;Meta;0;4;Meta;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;2;False;;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;1;LightMode=Meta;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;5;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;Universal2D;0;5;Universal2D;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;True;1;5;False;;10;False;;1;1;False;;10;False;;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;True;True;True;True;0;False;;False;False;False;False;False;False;False;False;False;True;2;False;;True;3;False;;True;True;0;False;;0;False;;True;1;LightMode=Universal2D;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;6;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;DepthNormals;0;6;DepthNormals;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;True;1;1;False;;0;False;;0;1;False;;0;False;;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;1;False;;True;3;False;;False;True;1;LightMode=DepthNormalsOnly;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;7;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;GBuffer;0;7;GBuffer;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;True;1;5;False;;10;False;;1;1;False;;10;False;;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;True;True;True;True;0;False;;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;2;False;;True;3;False;;True;True;0;False;;0;False;;True;1;LightMode=UniversalGBuffer;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;8;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;SceneSelectionPass;0;8;SceneSelectionPass;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;2;False;;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;1;LightMode=SceneSelectionPass;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;9;0,0;Float;False;False;-1;3;UnityEditor.ShaderGraphLitGUI;0;12;New Amplify Shader;94348b07e5e8bab40bd6c8a1e3df54cd;True;ScenePickingPass;0;9;ScenePickingPass;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;0;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;1;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Opaque=RenderType;Queue=Geometry=Queue=0;UniversalMaterialType=Lit;True;3;True;12;all;0;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;1;LightMode=Picking;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;0;False;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;1;20736,8992;Float;False;True;-1;3;Q2BangsASEShaderGUI;0;12;Quadratic2/Bangs/Q2_Bangs_ASE;94348b07e5e8bab40bd6c8a1e3df54cd;True;Forward;0;1;Forward;21;False;False;False;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;2;False;;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;2;False;;True;3;False;;True;True;0;False;;0;False;;True;4;RenderPipeline=UniversalPipeline;RenderType=Transparent=RenderType;Queue=Transparent=Queue=0;UniversalMaterialType=Lit;True;4;True;12;all;0;False;True;1;5;False;;10;False;;1;1;False;;10;False;;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;True;True;True;True;0;False;;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;True;2;False;;True;3;False;;True;True;0;False;;0;False;;True;1;LightMode=UniversalForwardOnly;False;False;3;Include;;False;;Native;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2_Bangs_ASE_Functions.hlsl;False;;Custom;False;0;0;;Include;Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/Q2ExtraHairInterfaces.hlsl;False;;Custom;False;0;0;;;0;0;Standard;43;Lighting Model;0;0;Workflow;0;0;Surface;1;0;  Refraction Model;0;0;  Blend;0;0;Two Sided;0;0;Alpha Clipping;0;0;  Use Shadow Threshold;0;0;Fragment Normal Space,InvertActionOnDeselection;0;0;Forward Only;1;0;Transmission;0;0;  Transmission Shadow;0.5,False,;0;Translucency;0;0;  Translucency Strength;1,False,;0;  Normal Distortion;0.5,False,;0;  Scattering;2,False,;0;  Direct;0.9,False,;0;  Ambient;0.1,False,;0;  Shadow;0.5,False,;0;Cast Shadows;0;0;Receive Shadows;1;0;Receive SSAO;0;0;GPU Instancing;1;0;LOD CrossFade;0;0;Built-in Fog;1;0;_FinalColorxAlpha;0;0;Meta Pass;0;0;Override Baked GI;0;0;Extra Pre Pass;0;0;Tessellation;0;0;  Phong;0;0;  Strength;0.5,False,;0;  Type;0;0;  Tess;16,False,;0;  Min;10,False,;0;  Max;25,False,;0;  Edge Length;16,False,;0;  Max Displacement;25,False,;0;Write Depth;0;0;  Early Z;0;0;Vertex Position,InvertActionOnDeselection;1;0;Debug Display;0;0;Clear Coat;0;0;0;10;False;True;False;True;False;True;True;True;True;True;False;;True;0
Node;AmplifyShaderEditor.CommentaryNode;15087;23950,30450;Inherit;False;4860;4720;上限约束头部空间光源半角方向的侧向转角（度），不是屏幕斜线测量角度。亮区集中度用真实 normalize(L+V)、发丝切向 T 与横截面法线计算；0 为宽分布，1 更集中。主副光带共用倾转限制；既有上下观察限幅继续保留。全部原生节点。;0;新增高光 · 左右倾转限幅 / 光源-视线-发丝集中度;0.4,0.65,0.25,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;14055;23950,26150;Inherit;False;3740;3180;灯光方向 + 头部参考方向形成半角，与发丝方向计算光带。观察上下角转为独立偏移，Clamp(-向下上限,+向上上限)后叠加高光带位置。左右观察不驱动光带横移。主、副、底色及冷暖双色共用此坐标。全部数学为原生 ASE 节点。;0;新增高光 · 主光半角 + 视角上下偏移限幅;0.25,0.65,0.8,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;13010;23950,23050;Inherit;False;800;810;A、B 沿发丝方向分侧，可互换颜色。两侧强度与原双色总强度相乘；默认保持原色。全部原生 ASE 连线。;0;高光边缘双色 · 两色 / 两侧强度;0.65,0.4,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;10634;23950,-50;Inherit;False;7600;4090;源材质附加高光；原生 ASE 连线，可直接修改。;0;ExtraAnisotropicHairHighlight · 参数与球形法线;0.75,0.5,0.16,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;10635;23950,3750;Inherit;False;10100;5770;源材质附加高光；原生 ASE 连线，可直接修改。;0;发丝方向 · UV5/6/7 预计算流向;0.75,0.5,0.16,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;10636;23950,7550;Inherit;False;5600;13330;源材质附加高光；原生 ASE 连线，可直接修改。;0;发丝噪声 · 原始双层 Value Noise;0.75,0.5,0.16,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;10637;23950,11350;Inherit;False;6100;5140;源材质附加高光；原生 ASE 连线，可直接修改。;0;暗部遮罩与视角包络;0.75,0.5,0.16,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;10638;23950,15150;Inherit;False;14100;4090;源材质附加高光；原生 ASE 连线，可直接修改。;0;主高光 / 副高光 / 底色层 · 高斯抗锯齿;0.75,0.5,0.16,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;10639;23950,18950;Inherit;False;17850;6400;源材质附加高光；原生 ASE 连线，可直接修改。;0;高光颜色叠加 / 调试 / 独立开关;0.75,0.5,0.16,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;9003;19750,8950;Inherit;False;800;320;原高光与底色 → Emission，透明度 → Alpha。额外 PBR 照明为零。;0;最终输出 → Universal/Lit;0.35,0.7,0.4,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3540;-5650,-50;Inherit;False;2620;1200;03 法线贴图 / TBN 组合;0;03 法线贴图 / TBN 组合;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3538;-650,-50;Inherit;False;8860;6040;01 主光高光 GGX / D · G · Fresnel · Clearcoat;0;01 主光高光 GGX / D · G · Fresnel · Clearcoat;0.8,0.55,0.15,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3547;9350,11250;Inherit;False;2380;790;HM 绿通道粗糙度;0;HM 绿通道粗糙度;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3546;4950,11250;Inherit;False;100;100;节点计算 121;0;ASE Native 121;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3539;-650,5350;Inherit;False;4540;1200;02 漫反射 / 主光 · 附加光 · 环境;0;02 漫反射 / 主光 · 附加光 · 环境;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3548;14350,11250;Inherit;False;2140;790;高光明度色阶;0;高光明度色阶;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3553;-50,15850;Inherit;False;580;320;光照 RGB → HSV;0;光照 RGB → HSV;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3545;-650,11250;Inherit;False;2380;790;HM 红通道高光遮罩;0;HM 红通道高光遮罩;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3559;9350,18150;Inherit;False;2620;1420;高光颜色 HSV;0;高光颜色 HSV;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3544;14950,8950;Inherit;False;100;100;节点计算 115;0;ASE Native 115;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3551;9350,13550;Inherit;False;2380;790;HM 蓝通道高光遮罩;0;HM 蓝通道高光遮罩;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3555;9350,15850;Inherit;False;2620;1250;明暗三段色阶;0;明暗三段色阶;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3554;4950,15850;Inherit;False;100;100;节点计算 159;0;ASE Native 159;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3550;4950,13550;Inherit;False;100;100;节点计算 147;0;ASE Native 147;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3549;-650,13550;Inherit;False;2860;540;红遮罩 × 高光色阶;0;红遮罩 × 高光色阶;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3556;14350,15850;Inherit;False;2620;1420;亮部颜色 HSV;0;亮部颜色 HSV;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3557;-650,18150;Inherit;False;2620;1420;暗部颜色 HSV;0;暗部颜色 HSV;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3552;14350,13550;Inherit;False;3100;540;高光遮罩组合;0;高光遮罩组合;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3560;14350,18150;Inherit;False;1900;980;高光亮度与对比度;0;高光亮度与对比度;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3542;4350,8950;Inherit;False;2380;790;FTM 透明度色阶;0;FTM 透明度色阶;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3541;-50,8950;Inherit;False;100;100;节点计算 104;0;ASE Native 104;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3558;4950,18150;Inherit;False;2980;100;亮部与暗部颜色混合;0;亮部与暗部颜色混合;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3564;14350,20450;Inherit;False;1420;320;光照色调 HSV;0;光照色调 HSV;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3561;-50,20450;Inherit;False;3700;540;高光与底色叠加;0;高光与底色叠加;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3562;4950,20450;Inherit;False;100;100;节点计算 189;0;ASE Native 189;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3563;9950,20450;Inherit;False;100;100;节点计算 190;0;ASE Native 190;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3565;-650,22750;Inherit;False;1900;760;光照颜色叠加;0;光照颜色叠加;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3543;9350,8950;Inherit;False;940;320;透明表面颜色;0;透明表面颜色;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3566;4950,22750;Inherit;False;3460;980;半透明表面混合;0;半透明表面混合;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3567;9950,22750;Inherit;False;100;100;最终透明度;0;最终透明度;0.25,0.6,0.75,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;3568;14950,22750;Inherit;False;100;100;禁用额外 PBR 照明;0;禁用额外 PBR 照明;0.25,0.6,0.75,1;0;0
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
WireConnection;128;0;127;0
WireConnection;128;1;2000;0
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
WireConnection;3211;0;3088;0
WireConnection;3215;0;3211;0
WireConnection;3215;1;3211;0
WireConnection;113;0;112;0
WireConnection;113;1;2000;0
WireConnection;113;2;2102;0
WireConnection;3217;0;3215;0
WireConnection;3217;1;3216;0
WireConnection;3209;0;3088;0
WireConnection;3213;0;3211;0
WireConnection;3213;1;3211;0
WireConnection;3218;0;3217;0
WireConnection;3238;0;113;0
WireConnection;3210;0;3209;0
WireConnection;3214;0;3212;0
WireConnection;3214;1;3213;0
WireConnection;3219;0;3211;0
WireConnection;3219;1;3218;0
WireConnection;3239;0;3238;0
WireConnection;3244;0;124;0
WireConnection;3245;0;122;0
WireConnection;3220;0;3210;0
WireConnection;3220;1;3219;0
WireConnection;3220;2;3214;0
WireConnection;3241;0;3239;0
WireConnection;3241;1;3240;0
WireConnection;3242;0;122;0
WireConnection;3246;0;3244;0
WireConnection;3246;1;3245;0
WireConnection;3243;0;3241;0
WireConnection;3243;1;3242;0
WireConnection;3248;0;3246;0
WireConnection;3248;1;3247;0
WireConnection;3255;0;3220;0
WireConnection;3257;0;3220;0
WireConnection;3249;0;3243;0
WireConnection;3249;1;3248;0
WireConnection;3256;0;3255;0
WireConnection;3258;0;3257;0
WireConnection;3250;0;3249;0
WireConnection;3261;0;3256;0
WireConnection;3261;1;3258;0
WireConnection;3251;0;123;0
WireConnection;3251;1;125;0
WireConnection;3251;2;3250;0
WireConnection;3262;0;3261;0
WireConnection;3262;1;3261;0
WireConnection;3252;0;3251;0
WireConnection;3264;0;3262;0
WireConnection;3264;1;3263;0
WireConnection;3357;0;138;0
WireConnection;3265;0;3264;0
WireConnection;3268;0;3220;0
WireConnection;3268;1;3256;0
WireConnection;3278;0;3252;0
WireConnection;3278;1;3252;0
WireConnection;3361;0;3357;0
WireConnection;3361;1;3357;0
WireConnection;3367;0;3088;0
WireConnection;3369;0;3088;0
WireConnection;3266;0;3261;0
WireConnection;3266;1;3265;0
WireConnection;3269;0;3268;0
WireConnection;3271;0;3220;0
WireConnection;3271;1;3258;0
WireConnection;3279;0;3277;0
WireConnection;3279;1;3278;0
WireConnection;3363;0;3361;0
WireConnection;3363;1;3362;0
WireConnection;3368;0;3367;0
WireConnection;3370;0;3369;0
WireConnection;3270;0;3267;0
WireConnection;3270;1;3269;0
WireConnection;3272;0;3271;0
WireConnection;3273;0;3220;0
WireConnection;3273;1;3266;0
WireConnection;3280;0;3279;0
WireConnection;3280;1;3279;0
WireConnection;3359;0;3357;0
WireConnection;3359;1;3357;0
WireConnection;3364;0;3363;0
WireConnection;3375;0;3368;0
WireConnection;3375;1;3370;0
WireConnection;3274;0;3273;0
WireConnection;3294;0;3270;0
WireConnection;3294;1;3270;0
WireConnection;3295;0;3280;0
WireConnection;3300;0;3272;0
WireConnection;3300;1;3272;0
WireConnection;3301;0;3280;0
WireConnection;3360;0;3358;0
WireConnection;3360;1;3359;0
WireConnection;3365;0;3357;0
WireConnection;3365;1;3364;0
WireConnection;3376;0;3375;0
WireConnection;3376;1;3375;0
WireConnection;3281;0;3274;0
WireConnection;3281;1;3274;0
WireConnection;3283;0;3280;0
WireConnection;3283;1;3282;0
WireConnection;3296;0;3294;0
WireConnection;3296;1;3295;0
WireConnection;3302;0;3300;0
WireConnection;3302;1;3301;0
WireConnection;3366;0;3220;0
WireConnection;3366;1;3365;0
WireConnection;3366;2;3360;0
WireConnection;3373;0;137;0
WireConnection;3378;0;3376;0
WireConnection;3378;1;3377;0
WireConnection;3284;0;3281;0
WireConnection;3284;1;3283;0
WireConnection;3297;0;3296;0
WireConnection;3297;1;3280;0
WireConnection;3303;0;3302;0
WireConnection;3303;1;3280;0
WireConnection;3379;0;3378;0
WireConnection;3382;0;3366;0
WireConnection;3382;1;3368;0
WireConnection;3392;0;3373;0
WireConnection;3392;1;3373;0
WireConnection;3275;0;3256;0
WireConnection;3275;1;3266;0
WireConnection;3286;0;3284;0
WireConnection;3286;1;3285;0
WireConnection;3298;0;3297;0
WireConnection;3304;0;3303;0
WireConnection;3380;0;3375;0
WireConnection;3380;1;3379;0
WireConnection;3383;0;3382;0
WireConnection;3385;0;3366;0
WireConnection;3385;1;3370;0
WireConnection;3393;0;3391;0
WireConnection;3393;1;3392;0
WireConnection;3091;0;3088;0
WireConnection;3276;0;3275;0
WireConnection;3288;0;3286;0
WireConnection;3288;1;3286;0
WireConnection;3299;0;3272;0
WireConnection;3299;1;3298;0
WireConnection;3305;0;3270;0
WireConnection;3305;1;3304;0
WireConnection;3384;0;3381;0
WireConnection;3384;1;3383;0
WireConnection;3386;0;3385;0
WireConnection;3387;0;3366;0
WireConnection;3387;1;3380;0
WireConnection;3394;0;3393;0
WireConnection;3394;1;3393;0
WireConnection;3095;0;3091;0
WireConnection;3095;1;3091;0
WireConnection;3289;0;3287;0
WireConnection;3289;1;3288;0
WireConnection;3306;0;3299;0
WireConnection;3306;1;3305;0
WireConnection;3311;0;3276;0
WireConnection;3331;0;3220;0
WireConnection;3331;1;3256;0
WireConnection;3388;0;3387;0
WireConnection;3408;0;3384;0
WireConnection;3408;1;3384;0
WireConnection;3409;0;3394;0
WireConnection;3414;0;3386;0
WireConnection;3414;1;3386;0
WireConnection;3415;0;3394;0
WireConnection;3097;0;3095;0
WireConnection;3097;1;3096;0
WireConnection;3291;0;3289;0
WireConnection;3291;1;3290;0
WireConnection;3308;0;3306;0
WireConnection;3308;1;3307;0
WireConnection;3312;0;3311;0
WireConnection;3312;1;3311;0
WireConnection;3332;0;3331;0
WireConnection;3395;0;3388;0
WireConnection;3395;1;3388;0
WireConnection;3397;0;3394;0
WireConnection;3397;1;3396;0
WireConnection;3410;0;3408;0
WireConnection;3410;1;3409;0
WireConnection;3416;0;3414;0
WireConnection;3416;1;3415;0
WireConnection;3089;0;3088;0
WireConnection;3093;0;3091;0
WireConnection;3093;1;3091;0
WireConnection;3098;0;3097;0
WireConnection;3253;0;133;0
WireConnection;3292;0;3280;0
WireConnection;3292;1;3291;0
WireConnection;3309;0;3293;0
WireConnection;3309;1;3308;0
WireConnection;3313;0;3312;0
WireConnection;3313;1;3312;0
WireConnection;3333;0;3332;0
WireConnection;3398;0;3395;0
WireConnection;3398;1;3397;0
WireConnection;3411;0;3410;0
WireConnection;3411;1;3394;0
WireConnection;3417;0;3416;0
WireConnection;3417;1;3394;0
WireConnection;3090;0;3089;0
WireConnection;3094;0;3092;0
WireConnection;3094;1;3093;0
WireConnection;3099;0;3091;0
WireConnection;3099;1;3098;0
WireConnection;3223;0;3220;0
WireConnection;3310;0;3253;0
WireConnection;3314;0;3313;0
WireConnection;3314;1;3311;0
WireConnection;3317;0;3292;0
WireConnection;3317;1;3309;0
WireConnection;3334;0;3333;0
WireConnection;3334;1;3333;0
WireConnection;3389;0;3368;0
WireConnection;3389;1;3380;0
WireConnection;3400;0;3398;0
WireConnection;3400;1;3399;0
WireConnection;3412;0;3411;0
WireConnection;3418;0;3417;0
WireConnection;3100;0;3090;0
WireConnection;3100;1;3099;0
WireConnection;3100;2;3094;0
WireConnection;3224;0;3223;0
WireConnection;3315;0;3310;0
WireConnection;3315;1;3314;0
WireConnection;3318;0;3317;0
WireConnection;3318;1;3272;0
WireConnection;3326;0;3256;0
WireConnection;3326;1;3325;0
WireConnection;3335;0;3334;0
WireConnection;3335;1;3334;0
WireConnection;3390;0;3389;0
WireConnection;3402;0;3400;0
WireConnection;3402;1;3400;0
WireConnection;3413;0;3386;0
WireConnection;3413;1;3412;0
WireConnection;3419;0;3384;0
WireConnection;3419;1;3418;0
WireConnection;3103;0;3100;0
WireConnection;3225;0;3220;0
WireConnection;3231;0;3220;0
WireConnection;3231;1;3224;0
WireConnection;3259;0;3220;0
WireConnection;3316;0;3253;0
WireConnection;3316;1;3315;0
WireConnection;3320;0;3318;0
WireConnection;3320;1;3319;0
WireConnection;3327;0;3326;0
WireConnection;3327;1;3220;0
WireConnection;3330;0;3253;0
WireConnection;3336;0;3335;0
WireConnection;3336;1;3333;0
WireConnection;3403;0;3401;0
WireConnection;3403;1;3402;0
WireConnection;3420;0;3413;0
WireConnection;3420;1;3419;0
WireConnection;3425;0;3390;0
WireConnection;3104;0;3103;0
WireConnection;3221;0;1002;0
WireConnection;3226;0;3225;0
WireConnection;3227;0;3220;0
WireConnection;3229;0;3220;0
WireConnection;3232;0;3231;0
WireConnection;3260;0;3259;0
WireConnection;3321;0;3320;0
WireConnection;3321;1;3316;0
WireConnection;3323;0;3220;0
WireConnection;3323;1;3252;0
WireConnection;3323;2;3253;0
WireConnection;3328;0;3327;0
WireConnection;3328;1;3252;0
WireConnection;3337;0;3330;0
WireConnection;3337;1;3336;0
WireConnection;3405;0;3403;0
WireConnection;3405;1;3404;0
WireConnection;3422;0;3420;0
WireConnection;3422;1;3421;0
WireConnection;3426;0;3425;0
WireConnection;3426;1;3425;0
WireConnection;3105;0;3100;0
WireConnection;3111;0;3100;0
WireConnection;3111;1;3104;0
WireConnection;3222;0;1003;0
WireConnection;3228;0;3227;0
WireConnection;3230;0;3229;0
WireConnection;3233;0;3226;0
WireConnection;3233;1;3232;0
WireConnection;3235;0;3221;0
WireConnection;3254;0;1001;0
WireConnection;3322;0;3321;0
WireConnection;3322;1;3260;0
WireConnection;3324;0;3323;0
WireConnection;3329;0;3328;0
WireConnection;3338;0;3253;0
WireConnection;3338;1;3337;0
WireConnection;3406;0;3394;0
WireConnection;3406;1;3405;0
WireConnection;3423;0;3407;0
WireConnection;3423;1;3422;0
WireConnection;3427;0;3426;0
WireConnection;3427;1;3426;0
WireConnection;3101;0;1002;0
WireConnection;3106;0;3105;0
WireConnection;3107;0;3100;0
WireConnection;3109;0;3100;0
WireConnection;3112;0;3111;0
WireConnection;3234;0;3233;0
WireConnection;3234;1;3228;0
WireConnection;3236;0;3222;0
WireConnection;3236;1;3230;0
WireConnection;3236;2;3235;0
WireConnection;3339;0;3322;0
WireConnection;3339;1;3324;0
WireConnection;3341;0;3340;0
WireConnection;3341;1;3254;0
WireConnection;3343;0;3222;0
WireConnection;3343;1;3338;0
WireConnection;3344;0;3329;0
WireConnection;3344;1;3338;0
WireConnection;3345;0;3221;0
WireConnection;3424;0;3374;0
WireConnection;3428;0;3427;0
WireConnection;3428;1;3425;0
WireConnection;3431;0;3406;0
WireConnection;3431;1;3423;0
WireConnection;3102;0;1003;0
WireConnection;3108;0;3107;0
WireConnection;3110;0;3109;0
WireConnection;3113;0;3106;0
WireConnection;3113;1;3112;0
WireConnection;3115;0;3101;0
WireConnection;3237;0;3234;0
WireConnection;3237;1;3236;0
WireConnection;3342;0;3339;0
WireConnection;3342;1;3341;0
WireConnection;3346;0;3343;0
WireConnection;3346;1;3344;0
WireConnection;3346;2;3345;0
WireConnection;3351;0;132;0
WireConnection;3429;0;3424;0
WireConnection;3429;1;3428;0
WireConnection;3432;0;3431;0
WireConnection;3432;1;3386;0
WireConnection;3114;0;3113;0
WireConnection;3114;1;3108;0
WireConnection;3116;0;3102;0
WireConnection;3116;1;3110;0
WireConnection;3116;2;3115;0
WireConnection;3347;0;3342;0
WireConnection;3347;1;3346;0
WireConnection;3348;0;135;0
WireConnection;3352;0;3351;0
WireConnection;3352;1;3237;0
WireConnection;3371;0;3088;0
WireConnection;3430;0;3374;0
WireConnection;3430;1;3429;0
WireConnection;3434;0;3432;0
WireConnection;3434;1;3433;0
WireConnection;3117;0;3114;0
WireConnection;3117;1;3116;0
WireConnection;3118;0;155;0
WireConnection;3349;0;3348;0
WireConnection;3353;0;3352;0
WireConnection;3353;1;3347;0
WireConnection;3354;0;134;0
WireConnection;3372;0;3371;0
WireConnection;3435;0;3434;0
WireConnection;3435;1;3430;0
WireConnection;3119;0;3118;0
WireConnection;3119;1;3117;0
WireConnection;3350;0;3349;0
WireConnection;3355;0;3353;0
WireConnection;3355;1;3354;0
WireConnection;3436;0;3435;0
WireConnection;3436;1;3372;0
WireConnection;3437;0;136;0
WireConnection;3121;0;3119;0
WireConnection;3121;1;3120;0
WireConnection;3122;0;1000;0
WireConnection;3356;0;3355;0
WireConnection;3356;1;3350;0
WireConnection;3438;0;3436;0
WireConnection;3438;1;3437;0
WireConnection;3123;0;3121;0
WireConnection;3123;1;3122;0
WireConnection;3439;0;3356;0
WireConnection;3439;1;3438;0
WireConnection;3125;0;3123;0
WireConnection;3125;3;3124;0
WireConnection;3440;0;3439;0
WireConnection;3440;3;3350;0
WireConnection;168;0;167;0
WireConnection;168;1;2000;0
WireConnection;168;2;2100;0
WireConnection;3126;0;3125;0
WireConnection;3195;0;113;0
WireConnection;3441;0;3440;0
WireConnection;3446;0;142;0
WireConnection;3447;0;140;0
WireConnection;3127;0;3126;0
WireConnection;3128;0;3125;0
WireConnection;3159;0;168;0
WireConnection;3196;0;3195;0
WireConnection;3201;0;118;0
WireConnection;3202;0;116;0
WireConnection;3443;0;3441;0
WireConnection;3443;1;3442;0
WireConnection;3444;0;140;0
WireConnection;3448;0;3446;0
WireConnection;3448;1;3447;0
WireConnection;3129;0;3127;0
WireConnection;3129;3;3128;0
WireConnection;3160;0;3159;0
WireConnection;3198;0;3196;0
WireConnection;3198;1;3197;0
WireConnection;3199;0;116;0
WireConnection;3203;0;3201;0
WireConnection;3203;1;3202;0
WireConnection;3445;0;3443;0
WireConnection;3445;1;3444;0
WireConnection;3450;0;3448;0
WireConnection;3450;1;3449;0
WireConnection;3465;0;113;0
WireConnection;3130;0;3129;0
WireConnection;3161;0;3160;0
WireConnection;3162;0;180;0
WireConnection;3200;0;3198;0
WireConnection;3200;1;3199;0
WireConnection;3205;0;3203;0
WireConnection;3205;1;3204;0
WireConnection;3451;0;3445;0
WireConnection;3451;1;3450;0
WireConnection;3466;0;3465;0
WireConnection;3471;0;150;0
WireConnection;3472;0;148;0
WireConnection;3131;0;3130;0
WireConnection;3136;0;162;0
WireConnection;3137;0;160;0
WireConnection;3163;0;3161;0
WireConnection;3163;1;3162;0
WireConnection;3167;0;3160;0
WireConnection;3168;0;181;0
WireConnection;3206;0;3200;0
WireConnection;3206;1;3205;0
WireConnection;3452;0;3451;0
WireConnection;3454;0;145;0
WireConnection;3468;0;3466;0
WireConnection;3468;1;3467;0
WireConnection;3469;0;148;0
WireConnection;3473;0;3471;0
WireConnection;3473;1;3472;0
WireConnection;3021;0;168;0
WireConnection;3042;0;168;0
WireConnection;3133;0;3131;0
WireConnection;3133;1;3132;0
WireConnection;3134;0;160;0
WireConnection;3138;0;3136;0
WireConnection;3138;1;3137;0
WireConnection;3146;0;164;0
WireConnection;3147;0;162;0
WireConnection;3165;0;3163;0
WireConnection;3165;1;3164;0
WireConnection;3169;0;3167;0
WireConnection;3169;1;3168;0
WireConnection;3171;0;3160;0
WireConnection;3172;0;182;0
WireConnection;3207;0;3206;0
WireConnection;3453;0;141;0
WireConnection;3453;1;143;0
WireConnection;3453;2;3452;0
WireConnection;3456;0;3454;0
WireConnection;3456;1;3455;0
WireConnection;3470;0;3468;0
WireConnection;3470;1;3469;0
WireConnection;3475;0;3473;0
WireConnection;3475;1;3474;0
WireConnection;3022;0;3021;0
WireConnection;3043;0;3042;0
WireConnection;3135;0;3133;0
WireConnection;3135;1;3134;0
WireConnection;3140;0;3138;0
WireConnection;3140;1;3139;0
WireConnection;3144;0;162;0
WireConnection;3148;0;3146;0
WireConnection;3148;1;3147;0
WireConnection;3166;0;3165;0
WireConnection;3170;0;3169;0
WireConnection;3173;0;3171;0
WireConnection;3173;1;3172;0
WireConnection;3208;0;117;0
WireConnection;3208;1;119;0
WireConnection;3208;2;3207;0
WireConnection;3457;0;3456;0
WireConnection;3460;0;3453;0
WireConnection;3476;0;3470;0
WireConnection;3476;1;3475;0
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
WireConnection;3174;0;3166;0
WireConnection;3174;1;3170;0
WireConnection;3174;2;3173;0
WireConnection;3175;0;168;0
WireConnection;3176;0;183;0
WireConnection;3458;0;3208;0
WireConnection;3461;0;3459;0
WireConnection;3461;1;3460;0
WireConnection;3461;2;3457;0
WireConnection;3477;0;3476;0
WireConnection;3479;0;153;0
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
WireConnection;3177;0;3175;0
WireConnection;3177;1;3174;0
WireConnection;3177;2;3176;0
WireConnection;3178;0;168;0
WireConnection;3462;0;3458;0
WireConnection;3462;1;3461;0
WireConnection;3463;0;3208;0
WireConnection;3478;0;149;0
WireConnection;3478;1;151;0
WireConnection;3478;2;3477;0
WireConnection;3481;0;3479;0
WireConnection;3481;1;3480;0
WireConnection;102;0;101;0
WireConnection;102;1;2000;0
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
WireConnection;3179;0;3177;0
WireConnection;3179;3;3178;0
WireConnection;3181;0;186;0
WireConnection;3184;0;186;0
WireConnection;3464;0;3462;0
WireConnection;3464;3;3463;0
WireConnection;3482;0;3481;0
WireConnection;3485;0;3478;0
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
WireConnection;3182;0;3180;0
WireConnection;3182;1;3181;0
WireConnection;3183;0;185;0
WireConnection;3186;0;3184;0
WireConnection;3186;1;3185;0
WireConnection;3189;0;3179;0
WireConnection;3483;0;3464;0
WireConnection;3486;0;3484;0
WireConnection;3486;1;3485;0
WireConnection;3486;2;3482;0
WireConnection;3001;0;3000;0
WireConnection;3006;0;107;0
WireConnection;3007;0;105;0
WireConnection;3036;0;3028;0
WireConnection;3036;1;3032;0
WireConnection;3036;2;3035;0
WireConnection;3037;0;168;0
WireConnection;3038;0;172;0
WireConnection;3057;0;3049;0
WireConnection;3057;1;3053;0
WireConnection;3057;2;3056;0
WireConnection;3058;0;168;0
WireConnection;3059;0;177;0
WireConnection;3154;0;3153;0
WireConnection;3187;0;3183;0
WireConnection;3187;1;3186;0
WireConnection;3190;0;3189;0
WireConnection;3190;1;3182;0
WireConnection;3487;0;3483;0
WireConnection;3487;1;3486;0
WireConnection;3488;0;3464;0
WireConnection;3003;0;3001;0
WireConnection;3003;1;3002;0
WireConnection;3004;0;105;0
WireConnection;3008;0;3006;0
WireConnection;3008;1;3007;0
WireConnection;3039;0;3037;0
WireConnection;3039;1;3036;0
WireConnection;3039;2;3038;0
WireConnection;3040;0;168;0
WireConnection;3060;0;3058;0
WireConnection;3060;1;3057;0
WireConnection;3060;2;3059;0
WireConnection;3061;0;168;0
WireConnection;3156;0;3154;0
WireConnection;3156;1;3155;0
WireConnection;3191;0;3190;0
WireConnection;3191;1;3187;0
WireConnection;3489;0;3487;0
WireConnection;3489;3;3488;0
WireConnection;3005;0;3003;0
WireConnection;3005;1;3004;0
WireConnection;3010;0;3008;0
WireConnection;3010;1;3009;0
WireConnection;3041;0;3039;0
WireConnection;3041;3;3040;0
WireConnection;3062;0;3060;0
WireConnection;3062;3;3061;0
WireConnection;3157;0;3156;0
WireConnection;3192;0;3188;0
WireConnection;3192;1;3191;0
WireConnection;3193;0;3179;0
WireConnection;3490;0;3489;0
WireConnection;3011;0;3005;0
WireConnection;3011;1;3010;0
WireConnection;3158;0;3041;0
WireConnection;3158;1;3062;0
WireConnection;3158;2;3157;0
WireConnection;3194;0;3192;0
WireConnection;3194;3;3193;0
WireConnection;3501;0;3129;0
WireConnection;3503;0;3129;0
WireConnection;3492;0;3490;0
WireConnection;3492;1;3491;0
WireConnection;3012;0;3011;0
WireConnection;3495;0;3158;0
WireConnection;3496;0;3194;0
WireConnection;3502;0;3501;0
WireConnection;3504;0;3503;0
WireConnection;3505;0;191;0
WireConnection;3493;0;3492;0
WireConnection;3013;0;106;0
WireConnection;3013;1;108;0
WireConnection;3013;2;3012;0
WireConnection;3494;0;3158;0
WireConnection;3497;0;3495;0
WireConnection;3497;1;3496;0
WireConnection;3506;0;3502;0
WireConnection;3506;1;3504;0
WireConnection;3506;2;3505;0
WireConnection;3509;0;193;0
WireConnection;12001;0;3493;0
WireConnection;12001;1;12000;0
WireConnection;3014;0;3013;0
WireConnection;3018;0;110;0
WireConnection;3498;0;3494;0
WireConnection;3498;1;3497;0
WireConnection;3498;2;12001;0
WireConnection;3499;0;3158;0
WireConnection;3508;0;3506;0
WireConnection;3508;3;3507;0
WireConnection;3511;0;3509;0
WireConnection;3511;1;3510;0
WireConnection;3016;0;3014;0
WireConnection;3016;1;3015;0
WireConnection;3020;0;3018;0
WireConnection;3020;3;3019;0
WireConnection;3500;0;3498;0
WireConnection;3500;3;3499;0
WireConnection;3512;0;3511;0
WireConnection;3515;0;3508;0
WireConnection;3017;0;3016;0
WireConnection;3513;0;3500;0
WireConnection;3516;0;3514;0
WireConnection;3516;1;3515;0
WireConnection;3516;2;3512;0
WireConnection;3520;0;3020;0
WireConnection;3530;0;3020;0
WireConnection;3517;0;3513;0
WireConnection;3517;1;3516;0
WireConnection;3518;0;3500;0
WireConnection;3522;0;3520;0
WireConnection;3522;1;3521;0
WireConnection;3529;0;3017;0
WireConnection;3531;0;3530;0
WireConnection;3519;0;3517;0
WireConnection;3519;3;3518;0
WireConnection;3523;0;3522;0
WireConnection;3524;0;3020;0
WireConnection;3525;0;3020;0
WireConnection;3532;0;3529;0
WireConnection;3532;1;3531;0
WireConnection;3526;0;3524;0
WireConnection;3526;1;3525;0
WireConnection;3527;0;3519;0
WireConnection;3533;0;3532;0
WireConnection;3533;1;3523;0
WireConnection;3528;0;3526;0
WireConnection;3528;1;3527;0
WireConnection;3528;2;3017;0
WireConnection;3534;0;3533;0
WireConnection;3535;0;3528;0
WireConnection;3535;3;3534;0
WireConnection;2020;0;3535;0
WireConnection;2020;1;2030;0
WireConnection;1004;0;113;0
WireConnection;3536;0;2020;0
WireConnection;9002;0;2020;0
WireConnection;9002;1;9001;0
WireConnection;10003;0;10002;0
WireConnection;10006;0;2000;0
WireConnection;10007;0;10006;0
WireConnection;10008;0;2000;0
WireConnection;10009;0;10008;0
WireConnection;10010;0;2000;0
WireConnection;10011;0;10010;0
WireConnection;10012;0;2000;0
WireConnection;10013;0;10012;0
WireConnection;10014;0;2000;0
WireConnection;10015;0;10014;0
WireConnection;10016;0;2000;0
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
WireConnection;10026;0;2000;0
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
WireConnection;10041;0;3088;0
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
WireConnection;10104;0;2000;0
WireConnection;10105;0;10104;0
WireConnection;10106;0;10103;0
WireConnection;10107;0;10105;0
WireConnection;10107;1;10106;0
WireConnection;10108;0;2000;0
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
WireConnection;10161;0;10160;0
WireConnection;10161;1;2000;0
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
WireConnection;10408;0;2000;0
WireConnection;10409;0;2000;0
WireConnection;10410;0;10409;0
WireConnection;10411;0;2000;0
WireConnection;10412;0;10411;0
WireConnection;10413;0;10412;0
WireConnection;10416;0;2000;0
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
WireConnection;10430;0;168;0
WireConnection;10432;0;10430;0
WireConnection;10432;1;10431;0
WireConnection;10433;0;10432;0
WireConnection;10433;1;10428;0
WireConnection;10433;2;10429;0
WireConnection;10434;0;3153;0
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
WireConnection;10463;0;10159;0
WireConnection;10463;1;10462;0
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
WireConnection;10552;0;9002;0
WireConnection;10554;0;10553;0
WireConnection;10556;0;10551;0
WireConnection;10556;1;10555;0
WireConnection;10557;0;10556;0
WireConnection;10558;0;10552;0
WireConnection;10558;1;10554;0
WireConnection;10558;2;10557;0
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
WireConnection;10578;0;10576;0
WireConnection;10578;1;10575;0
WireConnection;10578;2;10577;0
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
WireConnection;10586;0;10582;0
WireConnection;10586;1;10585;0
WireConnection;10587;0;10558;0
WireConnection;10587;1;10586;0
WireConnection;10589;0;10579;0
WireConnection;10589;1;10520;0
WireConnection;10591;0;10590;0
WireConnection;10591;1;10588;0
WireConnection;10592;0;10587;0
WireConnection;10592;1;10589;0
WireConnection;10592;2;10591;0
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
WireConnection;10633;0;10552;0
WireConnection;10633;1;10624;0
WireConnection;10633;2;10632;0
WireConnection;13004;0;13000;0
WireConnection;13006;0;13002;0
WireConnection;13008;0;10576;0
WireConnection;13008;1;13004;0
WireConnection;13008;2;13006;0
WireConnection;13005;0;13001;0
WireConnection;13007;0;13003;0
WireConnection;13009;0;10576;0
WireConnection;13009;1;13005;0
WireConnection;13009;2;13007;0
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
WireConnection;14030;0;10159;0
WireConnection;14030;1;14029;0
WireConnection;14031;0;14030;0
WireConnection;14031;1;15045;0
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
WireConnection;15045;0;15040;0
WireConnection;15045;1;15044;0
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
WireConnection;1;0;3537;0
WireConnection;1;2;10633;0
WireConnection;1;9;3537;0
WireConnection;1;4;3537;0
WireConnection;1;5;3537;0
WireConnection;1;6;3536;0
ASEEND*/
//CHKSM=BCA94298374D5A062529FDADE5948A5FD76706C9