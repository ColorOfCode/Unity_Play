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
			_Q2_156("漫射 BSDF.004 / Roughness", Float) = 0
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

			[HideInInspector]_HairOriginalStrength ("Original Highlight Strength", Range(0,10)) = 1
			[HideInInspector]_HairOriginalWidth ("Original Highlight Width", Range(0,1)) = 0.5
			[HideInInspector]_HairSourceSpecularGain ("Blender Original Specular Calibration", Range(0,8)) = 1
			[HideInInspector]_BangsOpacity ("Transparent Area Opacity", Range(0,1)) = 0.35
			[HideInInspector]_BangsOpacityStrength ("Blender Transparency Strength", Range(0,1)) = 1
			[HideInInspector]_HairDiffuseNormalInfluence ("Diffuse Normal Detail", Range(0,1)) = 0.2
			[HideInInspector]_HairShadeStrength ("Diffuse Shade Contrast", Range(0,1)) = 0.4
			[HideInInspector]_HairShadowSoftness ("Hair Shade Transition Softness", Range(0,0.25)) = 0.16
			[HideInInspector]_HairHighlightStrength ("Highlight Strength (0 = Original)", Range(0,10)) = 0.8
			[HideInInspector]_HairHighlightWidth ("Highlight Width", Range(0,1)) = 0.4
			[HideInInspector]_HairHighlightDarkInfluence ("Dark Region Influence (0 Ignore - 1 Full)", Range(0,1)) = 1
			[HideInInspector]_HairUndercoatStrength ("Undercoat Strength", Range(0,10)) = 0.35
			[HideInInspector]_HairUndercoatColor ("Undercoat Color", Color) = (0.20,0.24,0.32,1)
			[HideInInspector]_HairUndercoatWidth ("Undercoat Width", Range(0,1)) = 0.6
			[HideInInspector]_HairUndercoatOffset ("Undercoat Band Offset", Range(-0.5,0.5)) = 0
			[HideInInspector]_HairHighlightShift ("Highlight Band Position", Range(-1,1)) = 0.12
			[HideInInspector]_HairSecondaryStrength ("Secondary Strength", Range(0,10)) = 0.12
			[HideInInspector]_HairSecondaryWidth ("Secondary Width", Range(0,1)) = 0.58
			[HideInInspector]_HairSecondaryOffset ("Secondary Band Offset", Range(-0.5,0.5)) = 0.18
			[HideInInspector]_HairBandViewFalloff ("Band View Falloff (0 Ring - 1 Focused)", Range(0,1)) = 0.5
			[HideInInspector]_HairRadialNormalBlend ("Mesh Normal Blend", Range(0,1)) = 0.23
			[HideInInspector]_HairDetailNormalStrength ("Existing Strand Normal Detail", Range(0,1)) = 0.3
			[HideInInspector]_HairUVFlowStrength ("UV Direction Influence", Range(0,1)) = 1
			[HideInInspector]_HairStrandNoise ("Strand Noise Strength (0 = Off)", Range(0,0.3)) = 0.08
			[HideInInspector]_HairStrandTiling ("Noise Tiling XY", Vector) = (90,2,0,0)
			[HideInInspector]_HairChromaticTint ("Green Pink Fringe", Range(0,1)) = 0.12
			[HideInInspector]_HairCenterOffset ("Sphere Center In Head Space", Vector) = (0,0.04,0,0)
			[HideInInspector]_LightGain ("Light Response", Range(0,2)) = 1
			[HideInInspector]_SrcBlend ("Source Blend", Float) = 1
			[HideInInspector]_DstBlend ("Destination Blend", Float) = 0
			[HideInInspector]_ZWrite ("Write Depth", Float) = 1
			[HideInInspector]_Cull ("Cull Mode", Float) = 0
			[HideInInspector]_AlphaClip ("Alpha Clip", Float) = 0
			[HideInInspector]_Cutoff ("Alpha Cutoff", Range(0,1)) = 0.1
			[HideInInspector]_P24("Original Color Factor",Vector)=(1,0,0,0)
			[HideInInspector]_P27("Original Red Mask Channel Weights",Vector)=(1,0,0,0)
			[HideInInspector]_P28("Original Red Mask Ramp Start",Vector)=(0.00999999978,0,0,0)
			[HideInInspector]_P29("Original Red Mask Ramp End",Vector)=(0.99000001,0,0,0)
			[HideInInspector]_P30("Original Red Mask Start Color",Color)=(0,0,0,1)
			[HideInInspector]_P31("Original Red Mask End Color",Color)=(1,1,1,1)
			[HideInInspector]_P41("Original Specular Ramp Start",Vector)=(0.0500000007,0,0,0)
			[HideInInspector]_P42("Original Specular Ramp End",Vector)=(0.550000012,0,0,0)
			[HideInInspector]_P43("Original Specular Ramp Start Color",Color)=(0,0,0,1)
			[HideInInspector]_P44("Original Specular Ramp End Color",Color)=(1,1,1,1)
			[HideInInspector]_P45("Original Red Mask Blend",Vector)=(1,0,0,0)
			[HideInInspector]_P46("Original Blue Mask Channel Weights",Vector)=(0,0,1,0)
			[HideInInspector]_P47("Original Blue Mask Ramp Start",Vector)=(0.00999999978,0,0,0)
			[HideInInspector]_P48("Original Blue Mask Ramp End",Vector)=(0.99000001,0,0,0)
			[HideInInspector]_P49("Original Blue Mask Start Color",Color)=(0,0,0,1)
			[HideInInspector]_P50("Original Blue Mask End Color",Color)=(1,1,1,1)
			[HideInInspector]_P51("Original Blue Mask Blend",Vector)=(1,0,0,0)
			_Tex0("Diffuse",2D)="white"{}
			_Tex1("Normal",2D)="white"{}
			_Tex2("Highlight Mask",2D)="white"{}
			_Tex3("Transparency Mask",2D)="white"{}
			}
			SubShader
			{
		LOD 0

			Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="Transparent" "Queue"="Transparent" }
			
			
			Pass
			{
			Name "Forward"
			Tags { "LightMode"="UniversalForwardOnly" }
			Cull Off
			ZWrite Off
			Blend SrcAlpha OneMinusSrcAlpha
			
			HLSLPROGRAM
			#define ASE_VERSION 19801
			#define ASE_SRP_VERSION 120115

			#define ASE_SRP_VERSION 120115
			
			#pragma target 4.5
			#pragma vertex HSVert
			#pragma fragment frag
			#pragma multi_compile_instancing
			#pragma multi_compile_fog
			#pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
			#pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
			#pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
			#pragma multi_compile_fragment _ _SHADOWS_SOFT
			
			
			
			#define HSIN_BANGS_HIGHLIGHT_V3
			#define HSIN_HAIR_LOCAL_SHADOWS
			#ifndef HSIN_NODE_RUNTIME
			#define HSIN_NODE_RUNTIME
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
			#include "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/HsinHairLocalShadowReceiver.hlsl"
			struct HSAttributes
			{
			
			float4 positionOS : POSITION;
			float3 normalOS : NORMAL;
			float4 tangentOS : TANGENT;
			
			float2 uv0 : TEXCOORD0;
			float2 uv1 : TEXCOORD1;
			float2 uv2 : TEXCOORD2;
			float2 uv3 : TEXCOORD3;
			float2 uv4 : TEXCOORD4;
			
			
			float4 color : COLOR;
			
			
			UNITY_VERTEX_INPUT_INSTANCE_ID
			};
			
			struct HSVaryings
			{
			
			float4 positionCS : SV_POSITION;
			float4 uv01 : TEXCOORD0;
			float4 uv23 : TEXCOORD1;
			float2 uv4 : TEXCOORD2;
			
			float3 posWS : TEXCOORD3;
			half3 N : TEXCOORD4;
			half4 T : TEXCOORD5;
			float3 posOS : TEXCOORD6;
			half4 color : COLOR;
			float fog : TEXCOORD7;
			
			
			
			
			UNITY_VERTEX_INPUT_INSTANCE_ID UNITY_VERTEX_OUTPUT_STEREO
			};
			
			struct HSContext
			{
			
			float2 uv0,uv1,uv2,uv3,uv4;
			float3 posWS,posOS,N,geoN,T,B,V,L,generated,viewRay;
			
			float4 color;
			float backface,ao;
			float2 screenUV;
			
			float localShadow;
			
			
			};
			
			SAMPLER(sampler_Hsin_linear_repeat);
			
			SAMPLER(sampler_Hsin_linear_clamp);
			
			SAMPLER(sampler_Hsin_point_repeat);
			
			float HSSafeDiv(float a,float b){return abs(b)>1e-8?a/b:0;
			}
			float3 HSNonZero3(float3 v){return float3(abs(v.x)>1e-8?v.x:1e-8,abs(v.y)>1e-8?v.y:1e-8,abs(v.z)>1e-8?v.z:1e-8);
			}
			float3 HSSafeNormalize(float3 v){return v*rsqrt(max(dot(v,v),1e-12));
			}
			float HSPow5(float x){float a=x*x;
			return a*a*x;
			}
			float HSPingPong(float x,float s){return s>0?s-abs(frac(x/(2*s))*2*s-s):0;
			}
			float HSSmoothMin(float a,float b,float k){float h=max(k-abs(a-b),0)/max(k,1e-8);
			return min(a,b)-h*h*h*k/6;
			}
			float3 HSWrap(float3 a,float3 b,float3 c){float3 d=b-c;
			return a-d*floor((a-c)/HSNonZero3(d));
			}
			float HSInside01(float2 uv){return float(all(uv>=0)&&all(uv<=1));
			}
			float3 HSUV(HSContext c,float channel){int ch=(int)round(channel);
			return float3(ch==1?c.uv1:ch==2?c.uv2:ch==3?c.uv3:ch==4?c.uv4:c.uv0,0);
			}
			float3 HSRotate(float3 v,float3 a){float3 s=sin(a),c=cos(a);
			v=float3(v.x,c.x*v.y-s.x*v.z,s.x*v.y+c.x*v.z);
			v=float3(c.y*v.x+s.y*v.z,v.y,-s.y*v.x+c.y*v.z);
			return float3(c.z*v.x-s.z*v.y,s.z*v.x+c.z*v.y,v.z);
			}
			float3 HSMap(float3 v,float3 loc,float3 rot,float3 scale,int type){if(type==1)return HSRotate(v-loc,-rot)/HSNonZero3(scale);
			if(type==3)return normalize(HSRotate(v/HSNonZero3(scale),rot));
			return HSRotate(v*scale,rot)+(type==0?loc:0);
			}
			float3 HSViewVector(float3 pos){return mul(UNITY_MATRIX_V,float4(pos,1)).xyz;
			}
			float3 HSVectorTransform(float3 v,int from,int to,int kind){
			float w=kind==0?1:0;
			float3 world=v;
			
			if(from==1)world=kind==2?TransformObjectToWorldNormal(v):mul(unity_ObjectToWorld,float4(v,w)).xyz;
			
			if(from==2)world=mul(UNITY_MATRIX_I_V,float4(v,w)).xyz;
			
			float3 result=world;
			
			if(to==1)result=kind==2?TransformWorldToObjectNormal(world):mul(unity_WorldToObject,float4(world,w)).xyz;
			
			if(to==2)result=mul(UNITY_MATRIX_V,float4(world,w)).xyz;
			
			return kind==2?normalize(result):result;
			
			}
			float3 HSRGBToHSV(float3 c){float4 K=float4(0,-1.0/3,2.0/3,-1);
			float4 p=lerp(float4(c.bg,K.wz),float4(c.gb,K.xy),step(c.b,c.g));
			float4 q=lerp(float4(p.xyw,c.r),float4(c.r,p.yzx),step(p.x,c.r));
			float d=q.x-min(q.w,q.y);
			return float3(abs(q.z+(q.w-q.y)/(6*d+1e-10)),d/(q.x+1e-10),q.x);
			}
			float3 HSHSVToRGB(float3 hsv){float3 rgb=saturate(abs(frac(hsv.xxx+float3(0,2.0/3,1.0/3))*6-3)-1);
			return hsv.z*lerp(1.0.xxx,rgb,hsv.y);
			}
			// Replacing HSV Value is equivalent to normalizing RGB by its largest channel.
			// Near black, hue/saturation are undefined: never promote tiny SH colour residue
			// into a full-bright saturated tint. Keep genuinely illuminated colours intact.
			float3 HSLightingTint(float3 irradiance,float targetValue){
			float3 rgb=max(irradiance,0);
			float peak=max(rgb.r,max(rgb.g,rgb.b));
			
			float chromaConfidence=smoothstep(0.001,0.01,peak);
			
			return targetValue*lerp(1.0.xxx,rgb/max(peak,1e-6),chromaConfidence);
			
			}
			float4 HSHueSaturation(float4 c,float h,float s,float v,float f){float3 hsv=HSRGBToHSV(c.rgb);
			hsv.x=frac(hsv.x+h-0.5);
			hsv.y=saturate(hsv.y*s);
			hsv.z*=v;
			return float4(lerp(c.rgb,HSHSVToRGB(hsv),f),c.a);
			}
			float4 HSBrightContrast(float4 c,float bright,float contrast){float a=1+contrast;
			float b=bright-contrast*0.5;
			return float4(max(0,c.rgb*a+b),c.a);
			}
			float HSFresnel(float nv,float eta){nv=abs(nv);
			eta=max(1e-4,eta);
			float g=eta*eta-1+nv*nv;
			if(g<=0)return 1;
			g=sqrt(g);
			float A=(g-nv)/(g+nv);
			float B=(nv*(g+nv)-1)/(nv*(g-nv)+1);
			return saturate(0.5*A*A*(1+B*B));
			}
			float HSFacing(float nv,float blend){float p=blend<0.5?2*blend:0.5/max(1-blend,1e-5);
			return 1-pow(abs(nv),p);
			}
			float3 HSNormalMap(HSContext c,float4 rgb,float strength){float3 tn=rgb.xyz*2-1;
			tn.xy*=strength;
			tn.z=lerp(1,tn.z,saturate(strength));
			return normalize(c.T*tn.x+c.B*tn.y+c.geoN*tn.z);
			}
			float3 HSBump(HSContext c,float height,float strength,float distance,float3 normal,float invert){float3 sx=ddx(c.posWS),sy=ddy(c.posWS),r1=cross(sy,normal),r2=cross(normal,sx);
			float det=dot(sx,r1);
			float3 g=sign(det)*(ddx(height)*r1+ddy(height)*r2);
			return normalize(abs(det)*normal-invert*strength*distance*g);
			}
			float HSMapRange(float v,float a,float b,float x,float y,int clampResult){float t=HSSafeDiv(v-a,b-a);
			return lerp(x,y,clampResult?saturate(t):t);
			}
			float HSHash(float3 p){return frac(sin(dot(p,float3(127.1,311.7,74.7)))*43758.5453123);
			}
			float HSNoise(float3 p){float3 i=floor(p),f=frac(p);
			f=f*f*(3-2*f);
			return lerp(lerp(lerp(HSHash(i),HSHash(i+float3(1,0,0)),f.x),lerp(HSHash(i+float3(0,1,0)),HSHash(i+float3(1,1,0)),f.x),f.y),lerp(lerp(HSHash(i+float3(0,0,1)),HSHash(i+float3(1,0,1)),f.x),lerp(HSHash(i+float3(0,1,1)),HSHash(i+float3(1,1,1)),f.x),f.y),f.z);
			}
			float HSVoronoi(float3 p){float3 b=floor(p),f=frac(p);
			float d=2;
			for(int x=-1;
			x<=1;
			x++)for(int y=-1;
			y<=1;
			y++)for(int z=-1;
			z<=1;
			z++){float3 g=float3(x,y,z);
			float3 q=float3(HSHash(b+g),HSHash(b+g+13.2),HSHash(b+g+29.8));
			d=min(d,length(g+q-f));
			}return d;
			}
			float HSWave(float3 p,float scale,float distortion,int type,int direction){float a=type==1?length(p):direction==0?p.x:direction==1?p.y:direction==2?p.z:dot(p,1.0.xxx);
			return 0.5-0.5*cos(a*scale*20+distortion*HSNoise(p));
			}
			float4 HSBlend_MULTIPLY(float4 a,float4 b,float f){return float4(a.rgb*lerp(1.0.xxx,b.rgb,f),a.a);
			}
			float4 HSBlend_ADD(float4 a,float4 b,float f){return float4(a.rgb+b.rgb*f,a.a);
			}
			float4 HSBlend_SUBTRACT(float4 a,float4 b,float f){return float4(a.rgb-b.rgb*f,a.a);
			}
			float4 HSBlend_DARKEN(float4 a,float4 b,float f){return float4(lerp(a.rgb,min(a.rgb,b.rgb),f),a.a);
			}
			float4 HSBlend_LIGHTEN(float4 a,float4 b,float f){return float4(lerp(a.rgb,max(a.rgb,b.rgb),f),a.a);
			}
			float4 HSBlend_SCREEN(float4 a,float4 b,float f){return float4(lerp(a.rgb,1-(1-a.rgb)*(1-b.rgb),f),a.a);
			}
			float4 HSBlend_OVERLAY(float4 a,float4 b,float f){float3 x=lerp(2*a.rgb*b.rgb,1-2*(1-a.rgb)*(1-b.rgb),step(0.5,a.rgb));
			return float4(lerp(a.rgb,x,f),a.a);
			}
			float4 HSBlend_DIVIDE(float4 a,float4 b,float f){return float4(lerp(a.rgb,a.rgb/HSNonZero3(b.rgb),f),a.a);
			}
			float4 HSBlend_DIFFERENCE(float4 a,float4 b,float f){return float4(lerp(a.rgb,abs(a.rgb-b.rgb),f),a.a);
			}
			float4 HSBlend_SOFT_LIGHT(float4 a,float4 b,float f){float3 x=(1-2*b.rgb)*a.rgb*a.rgb+2*b.rgb*a.rgb;
			return float4(lerp(a.rgb,x,f),a.a);
			}
			float4 HSBlend_COLOR(float4 a,float4 b,float f){float3 ah=HSRGBToHSV(a.rgb),bh=HSRGBToHSV(b.rgb);
			return float4(lerp(a.rgb,HSHSVToRGB(float3(bh.xy,ah.z)),f),a.a);
			}
			float4 HSAddSurface(float4 a,float4 b){return float4(a.rgb+b.rgb,saturate(a.a+b.a));
			}
			float4 HSShadowCoord(float3 pos){
			#if defined(_MAIN_LIGHT_SHADOWS_SCREEN)
			return ComputeScreenPos(TransformWorldToHClip(pos));
			
			#else
			return TransformWorldToShadowCoord(pos);
			
			#endif
			}
			float3 HSDirectSpec(HSContext c,Light l,float3 n,float rough,float3 f0){float3 h=HSSafeNormalize(c.V+l.direction);
			float nv=max(0.001,abs(dot(n,c.V))),nl=saturate(dot(n,l.direction)),nh=saturate(dot(n,h)),vh=saturate(dot(c.V,h));
			float a=max(0.003,rough*rough),a2=a*a;
			float d=nh*nh*(a2-1)+1;
			float D=a2/(PI*d*d+1e-7);
			float G=0.5/max(nl*sqrt(nv*nv*(1-a2)+a2)+nv*sqrt(nl*nl*(1-a2)+a2),1e-5);
			float3 F=f0+(1-f0)*HSPow5(1-vh);
			return min(D*G*nl,20)*F*l.color*l.distanceAttenuation*l.shadowAttenuation;
			}
			void HSLighting(HSContext c,float3 normal,float rough,float3 specColor,out float3 diffuse,out float3 spec){
			Light l=GetMainLight(HSShadowCoord(c.posWS),c.posWS,half4(1,1,1,1));
			
			l.shadowAttenuation=HsinCharacterShadowAttenuation(l.shadowAttenuation,c.localShadow);
			
			diffuse=max(0,SampleSH(normal))*c.ao+l.color*saturate(dot(normal,l.direction))*l.distanceAttenuation*l.shadowAttenuation;
			
			spec=HSDirectSpec(c,l,normal,rough,specColor);
			
			#if defined(_ADDITIONAL_LIGHTS) || defined(_ADDITIONAL_LIGHTS_VERTEX)
			for(uint li=0;
			li<(uint)GetAdditionalLightsCount();
			li++){Light a=GetAdditionalLight(li,c.posWS,half4(1,1,1,1));
			diffuse+=a.color*saturate(dot(normal,a.direction))*a.distanceAttenuation*a.shadowAttenuation;
			spec+=HSDirectSpec(c,a,normal,rough,specColor);
			}
			#endif
			spec+=GlossyEnvironmentReflection(reflect(-c.V,normal),c.posWS,rough,c.ao)*(specColor+(1-specColor)*HSPow5(1-saturate(dot(normal,c.V))));
			
			}
			// Separate the Blender world from Unity scene IBL, without changing other materials.
void Q2SourceLighting(HSContext c,float3 n,float rough,float3 f0,float sceneEnvironment,float3 sourceWorld,float gain,out float3 d,out float3 spec){
 HSLighting(c,n,rough,f0,d,spec);
 float3 unityDiffuse=max(0,SampleSH(n))*c.ao;
 float3 fresnel=f0+(1-f0)*HSPow5(1-saturate(dot(n,c.V)));
 float3 unitySpec=GlossyEnvironmentReflection(reflect(-c.V,n),c.posWS,rough,c.ao)*fresnel;
 d+=lerp(sourceWorld*c.ao,unityDiffuse,saturate(sceneEnvironment))-unityDiffuse;
 spec=(spec-unitySpec)*max(0,gain)+lerp(sourceWorld*fresnel*c.ao,unitySpec,saturate(sceneEnvironment));
}
float4 Q2SourceSpecular(HSContext c,float4 base,float4 f0,float rough,float4 emission,float transparency,float3 n,float gain,float sceneEnvironment,float3 sourceWorld){
 float3 d,s;Q2SourceLighting(c,n,rough,f0.rgb,sceneEnvironment,sourceWorld,gain,d,s);
 float alpha=saturate(1-transparency);return float4((base.rgb*d+s+emission.rgb)*alpha,alpha);
}
float4 Q2SourceDiffuse(HSContext c,float4 color,float rough,float3 n,float sceneEnvironment,float3 sourceWorld){
 float3 d,s;Q2SourceLighting(c,n,1,0,sceneEnvironment,sourceWorld,1,d,s);return float4(color.rgb*d,1);
}
float4 HSDiffuse(HSContext c,float4 color,float rough,float3 n){float3 d,s;
			HSLighting(c,n,1,0,d,s);
			return float4(color.rgb*d,1);
			}
			float4 HSSpecularSurface(HSContext c,float4 base,float4 specColor,float rough,float4 emission,float transparency,float3 normal){float3 d,s;
			HSLighting(c,normal,rough,specColor.rgb,d,s);
			float a=saturate(1-transparency);
			return float4((base.rgb*d+s+emission.rgb)*a,a);
			}
			float4 HSPrincipled(HSContext c,float4 base,float metal,float rough,float ior,float alpha,float specLevel,float4 emission,float emissionStrength,float coat,float sheen,float3 normal){float f=pow((ior-1)/max(ior+1,1e-5),2)*specLevel*2;
			float3 f0=lerp(f.xxx,base.rgb,metal);
			float3 d,s;
			HSLighting(c,normal,rough,f0,d,s);
			float3 rgb=base.rgb*(1-metal)*(1-f)*d+s+emission.rgb*emissionStrength;
			rgb+=sheen*base.rgb*pow(1-saturate(dot(normal,c.V)),5)*0.2;
			return float4(rgb*alpha,alpha);
			}
			float4 HSGlass(HSContext c,float4 color,float rough,float ior,float3 normal){float3 d,s;
			float f=pow((ior-1)/max(ior+1,1e-5),2);
			HSLighting(c,normal,rough,f.xxx,d,s);
			return float4(s*color.rgb,0);
			}
			#endif
			
			
			#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"
			float4 _BoundsMin,_BoundsSize,_Tint,_HairHeadOriginWS;
			float _DefaultUV;
			
			TEXTURE2D(_Tex0);
			TEXTURE2D(_Tex1);
			TEXTURE2D(_Tex2);
			TEXTURE2D(_Tex3);
			
			float4 _Tex0_TexelSize,_Tex1_TexelSize,_Tex2_TexelSize,_Tex3_TexelSize;
			
			TEXTURE2D_X_FLOAT(_Q2_BangsNearestDepthTexture);
            SAMPLER(sampler_Q2_point_clamp);
			float _Q2_BangsDepthAvailable;
			static HSContext Q2Ctx;
			
			float4 Q2Cubic(TEXTURE2D_PARAM(tex,smp),float2 uv,float4 ts){float2 p=uv*ts.zw-.5;
			float2 f=frac(p);
			float2 base=floor(p);
			float2 f2=f*f,f3=f2*f;
			float2 w0=(1-3*f+3*f2-f3)/6;
			float2 w1=(4-6*f2+3*f3)/6;
			float2 w2=(1+3*f+3*f2-3*f3)/6;
			float2 w3=f3/6;
			float2 g0=w0+w1,g1=w2+w3;
			float2 p0=(base-1+w1/g0+.5)*ts.xy,p1=(base+1+w3/g1+.5)*ts.xy;
			return SAMPLE_TEXTURE2D(tex,smp,p0)*g0.x*g0.y+SAMPLE_TEXTURE2D(tex,smp,float2(p1.x,p0.y))*g1.x*g0.y+SAMPLE_TEXTURE2D(tex,smp,float2(p0.x,p1.y))*g0.x*g1.y+SAMPLE_TEXTURE2D(tex,smp,p1)*g1.x*g1.y;
			}
			
			CBUFFER_START( UnityPerMaterial )
			float4 _Q2_141;
			float4 _Q2_149;
			float4 _Q2_143;
			float4 _Q2_161;
			float4 _Q2_SourceWorld;
			float4 _Q2_163;
			float4 _Q2_138;
			float4 _Q2_165;
			float4 _Q2_134;
			float4 _Q2_151;
			float4 _Q2_123;
			float4 _Q2_133;
			float4 _Q2_132;
			float4 _Q2_125;
			float4 _Q2_155;
			float4 _Q2_117;
			float4 _Q2_106;
			float4 _Q2_108;
			float4 _Q2_110;
			float4 _Q2_119;
			float _Q2_156;
			float _Q2_185;
			float _Q2_LightingScale;
			float _Q2_160;
			float _Q2_183;
			float _Q2_162;
			float _Q2_164;
			float _Q2_182;
			float _Q2_169;
			float _Q2_170;
			float _Q2_171;
			float _Q2_172;
			float _Q2_180;
			float _Q2_177;
			float _Q2_167;
			float _Q2_176;
			float _Q2_174;
			float _Q2_181;
			float _Q2_175;
			float _Q2_101;
			float _Q2_148;
			float _Q2_105;
			float _Q2_107;
			float _Q2_193;
			float _Q2_153;
			float _Q2_145;
			float _Q2_112;
			float _Q2_116;
			float _Q2_118;
			float _Q2_122;
			float _Q2_150;
			float _Q2_124;
			float _Q2_127;
			float _Q2_130;
			float _Q2_136;
			float _Q2_137;
			float _Q2_SpecularScale;
			float _Q2_SceneEnvironment;
			float _Q2_140;
			float _Q2_186;
			float _Q2_142;
			float _Q2_135;
			float _Q2_191;
			CBUFFER_END

			
			
			float4 FTM_Cubic102( float4 I0 )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex3,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex3_TexelSize);
			}
			
			float4 FTM_Separate_RGB103( float4 I0 )
			{
				return I0;
			}
			
			float4 FTM_Red104( float4 I0 )
			{
				return I0.r.xxxx;
			}
			
			float4 FTM_Opacity_Ramp109( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4 )
			{
				float x=dot(I0.rgb,float3(0.2126,0.7152,0.0722)); float4 c=I2;c=lerp(c,I4,saturate((x-I1.x)/max(I3.x-I1.x,1e-7)));return c;
			}
			
			float4 Transparent_BSDF111( float4 I0 )
			{
				return float4(I0.rgb,0);
			}
			
			float4 HM_Cubic113( float4 I0 )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex2,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex2_TexelSize);
			}
			
			float4 HM_Separate_RGB114( float4 I0 )
			{
				return I0;
			}
			
			float4 HM_Red115( float4 I0 )
			{
				return I0.r.xxxx;
			}
			
			float4 Highlight_Red_Ramp120( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4 )
			{
				float x=dot(I0.rgb,float3(0.2126,0.7152,0.0722)); float4 c=I2;c=lerp(c,I4,saturate((x-I1.x)/max(I3.x-I1.x,1e-7)));return c;
			}
			
			float4 HM_Green121( float4 I0 )
			{
				return I0.g.xxxx;
			}
			
			float4 Roughness_Green_Ramp126( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4 )
			{
				float x=dot(I0.rgb,float3(0.2126,0.7152,0.0722)); float4 c=I2;c=lerp(c,I4,saturate((x-I1.x)/max(I3.x-I1.x,1e-7)));return c;
			}
			
			float4 HN_Cubic128( float4 I0 )
			{
				return Q2Cubic(TEXTURE2D_ARGS(_Tex1,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex1_TexelSize);
			}
			
			float4 HN_Alpha129( float4 I0 )
			{
				return I0.aaaa;
			}
			
			float4 HN_Normal_Group131( float4 I0, float4 I1, float4 I2 )
			{
				float3 t=float3(I0.r*2-1,1-I0.g*2,1);t.xy*=I2.x;return float4(normalize(Q2Ctx.T*t.x+Q2Ctx.B*t.y+Q2Ctx.geoN*t.z),1);
			}
			
			float4 Eevee_Specular_BSDF139( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4, float4 I5, float4 I6, float4 I7, float4 I8, float4 I9, float4 I10, float4 I11 )
			{
				float3 n=dot(I5.xyz,I5.xyz)>1e-8?normalize(I5.xyz):Q2Ctx.geoN;float4 s=Q2SourceSpecular(Q2Ctx,I0,I1,I2.x,I3,I4.x,n,I9.x,I10.x,I11.rgb);Light l=GetMainLight();s.rgb+=I6.x*HSDirectSpec(Q2Ctx,l,dot(I8.xyz,I8.xyz)>1e-8?normalize(I8.xyz):n,I7.x,0.04.xxx);return s;
			}
			
			float4 Specular_Light_Ramp144( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4 )
			{
				float x=dot(I0.rgb,float3(0.2126,0.7152,0.0722)); float4 c=I2;c=lerp(c,I4,saturate((x-I1.x)/max(I3.x-I1.x,1e-7)));return c;
			}
			
			float4 Multiply_Red_Specular146( float4 I0, float4 I1, float4 I2 )
			{
				return HSBlend_MULTIPLY(I1,I2,saturate(dot(I0.rgb,float3(0.2126,0.7152,0.0722))));
			}
			
			float4 HM_Blue147( float4 I0 )
			{
				return I0.b.xxxx;
			}
			
			float4 Highlight_Blue_Ramp152( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4 )
			{
				float x=dot(I0.rgb,float3(0.2126,0.7152,0.0722)); float4 c=I2;c=lerp(c,I4,saturate((x-I1.x)/max(I3.x-I1.x,1e-7)));return c;
			}
			
			float4 Multiply_Highlight_Masks154( float4 I0, float4 I1, float4 I2 )
			{
				return HSBlend_MULTIPLY(I1,I2,saturate(dot(I0.rgb,float3(0.2126,0.7152,0.0722))));
			}
			
			float4 Q2_Diffuse_BSDF157( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4, float4 I5 )
			{
				float3 n=dot(I2.xyz,I2.xyz)>1e-8?normalize(I2.xyz):Q2Ctx.geoN;return float4(Q2SourceDiffuse(Q2Ctx,I0,I1.x,n,I4.x,I5.rgb).rgb*INV_PI*I3.x,1);
			}
			
			float4 Lighting_Separate_HSV158( float4 I0 )
			{
				return float4(HSRGBToHSV(I0.rgb),I0.a);
			}
			
			float4 Lighting_Value159( float4 I0 )
			{
				return I0.b.xxxx;
			}
			
			float4 Shadow_ThreePoint_Ramp166( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4, float4 I5, float4 I6 )
			{
				float x=dot(I0.rgb,float3(0.2126,0.7152,0.0722)); float4 c=I2;c=lerp(c,I4,saturate((x-I1.x)/max(I3.x-I1.x,1e-7)));c=lerp(c,I6,saturate((x-I3.x)/max(I5.x-I3.x,1e-7)));return c;
			}
			
			float4 Diffuse_Texture_Linear168( float4 I0 )
			{
				return SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,HSUV(Q2Ctx,I0.x).xy);
			}
			
			float4 Lit_Color_HSV173( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4 )
			{
				return HSHueSaturation(I4,I0.x,I1.x,I2.x,I3.x);
			}
			
			float4 Shadow_Color_HSV178( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4 )
			{
				return HSHueSaturation(I4,I0.x,I1.x,I2.x,I3.x);
			}
			
			float4 Mix_Lit_Shadow179( float4 I0, float4 I1, float4 I2 )
			{
				return lerp(I1,I2,saturate(dot(I0.rgb,float3(0.2126,0.7152,0.0722))));
			}
			
			float4 Highlight_Color_HSV184( float4 I0, float4 I1, float4 I2, float4 I3, float4 I4 )
			{
				return HSHueSaturation(I4,I0.x,I1.x,I2.x,I3.x);
			}
			
			float4 Highlight_Bright_Contrast187( float4 I0, float4 I1, float4 I2 )
			{
				return HSBrightContrast(I0,I1.x,I2.x);
			}
			
			float4 Lighten_Highlight188( float4 I0, float4 I1, float4 I2 )
			{
				return HSBlend_LIGHTEN(I1,I2,saturate(dot(I0.rgb,float3(0.2126,0.7152,0.0722))));
			}
			
			float4 Lighting_Hue189( float4 I0 )
			{
				return I0.r.xxxx;
			}
			
			float4 Lighting_Saturation190( float4 I0 )
			{
				return I0.g.xxxx;
			}
			
			float4 Lighting_Combine_HSV192( float4 I0, float4 I1, float4 I2 )
			{
				return float4(HSHSVToRGB(float3(I0.x,I1.x,I2.x)),1);
			}
			
			float4 Multiply_Lighting_Tint194( float4 I0, float4 I1, float4 I2 )
			{
				return HSBlend_MULTIPLY(I1,I2,saturate(dot(I0.rgb,float3(0.2126,0.7152,0.0722))));
			}
			
			float4 Mix_Transparent_Surface195( float4 I0, float4 I1, float4 I2 )
			{
				float f=saturate(dot(I0.rgb,float3(0.2126,0.7152,0.0722)));float transmission=saturate(dot(I1.rgb,float3(0.2126,0.7152,0.0722)));return float4(lerp(I1.rgb*I1.a,I2.rgb,f),1-(1-f)*(1-I1.a)*transmission);
			}
			
			
			HSVaryings HSVert(HSAttributes v )
			{
			HSVaryings o=(HSVaryings)0;
			
			
			UNITY_SETUP_INSTANCE_ID(v);
			UNITY_TRANSFER_INSTANCE_ID(v,o);
			UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
			VertexPositionInputs p=GetVertexPositionInputs(v.positionOS.xyz);
			o.positionCS=p.positionCS;
			o.posWS=p.positionWS;
			o.posOS=v.positionOS.xyz;
			o.N=TransformObjectToWorldNormal(v.normalOS);
			o.T=half4(TransformObjectToWorldDir(v.tangentOS.xyz),v.tangentOS.w*GetOddNegativeScale());
			o.uv01=float4(v.uv0,v.uv1);
			o.uv23=float4(v.uv2,v.uv3);
			o.uv4=v.uv4;
			
			
			
			o.color=v.color;
			o.fog=ComputeFogFactor(p.positionCS.z);
			return o;
			}
			HSContext HSCtx(HSVaryings i,bool front){HSContext c=(HSContext)0;
			c.uv0=i.uv01.xy;
			c.uv1=i.uv01.zw;
			c.uv2=i.uv23.xy;
			c.uv3=i.uv23.zw;
			c.uv4=i.uv4;
			
			
			
			c.posWS=i.posWS;
			c.posOS=i.posOS;
			c.N=normalize(i.N)*(front?1:-1);
			c.geoN=c.N;
			c.T=normalize(i.T.xyz)*(front?1:-1);
			c.B=cross(c.N,c.T)*i.T.w*(front?1:-1);
			c.V=GetWorldSpaceNormalizeViewDir(c.posWS);
			c.L=normalize(_MainLightPosition.xyz);
			c.viewRay=mul((float3x3)UNITY_MATRIX_V,-c.V);
			c.generated=(i.posOS-_BoundsMin.xyz)/HSNonZero3(_BoundsSize.xyz);
			c.color=i.color;
			c.backface=front?0:1;
			c.screenUV=GetNormalizedScreenSpaceUV(i.positionCS);
			c.ao=1;
			c.localShadow=HsinHairLocalShadow(c.posWS,c.geoN);
			
			#if defined(_SCREEN_SPACE_OCCLUSION)
			// SSAO belongs to the opaque surface stored in the prepass, not to
			// this alpha-blended card. Reject samples from a different depth layer.
			float rawDepth=SampleSceneDepth(c.screenUV);
			
			float opaqueDepth=LinearEyeDepth(rawDepth,_ZBufferParams);
			
			if(unity_OrthoParams.w>.5){
			#if UNITY_REVERSED_Z
			rawDepth=1.0-rawDepth;
			
			#endif
			opaqueDepth=lerp(_ProjectionParams.y,_ProjectionParams.z,rawDepth);
			
			}
			float hairDepth=-TransformWorldToView(c.posWS).z;
			
			float depthTolerance=max(0.0002,abs(_HairHeadOriginWS.w)*0.001);
			
			float layerDistance=abs(opaqueDepth-hairDepth)/depthTolerance;
			
			float aoConfidence=exp2(-4.0*layerDistance*layerDistance);
			
			c.ao=lerp(1.0,GetScreenSpaceAmbientOcclusion(c.screenUV).indirectAmbientOcclusion,aoConfidence);
			
			#endif
			return c;
			}
			
			
			float4 frag(HSVaryings i ,bool front : SV_IsFrontFace) : SV_Target
			{
			UNITY_SETUP_INSTANCE_ID(i);
			Q2Ctx=HSCtx(i,front);
			if(_Q2_BangsDepthAvailable>0.5){
			float raw=SAMPLE_TEXTURE2D_X(_Q2_BangsNearestDepthTexture,sampler_Q2_point_clamp,Q2Ctx.screenUV).r;
			float nearest=LinearEyeDepth(raw,_ZBufferParams);
			if(unity_OrthoParams.w>0.5){
			#if UNITY_REVERSED_Z
			raw=1-raw;
			#endif
			nearest=lerp(_ProjectionParams.y,_ProjectionParams.z,raw);
			}
			float current=-TransformWorldToView(Q2Ctx.posWS).z;
			clip(nearest+max(0.00005,nearest*0.00002)-current);
			}
			float4 temp_cast_0 = (_Q2_101).xxxx;
			float4 I0102 = temp_cast_0;
			float4 localFTM_Cubic102 = FTM_Cubic102( I0102 );
			float4 I0103 = localFTM_Cubic102;
			float4 localFTM_Separate_RGB103 = FTM_Separate_RGB103( I0103 );
			float4 I0104 = localFTM_Separate_RGB103;
			float4 localFTM_Red104 = FTM_Red104( I0104 );
			float4 I0109 = localFTM_Red104;
			float4 temp_cast_1 = (_Q2_105).xxxx;
			float4 I1109 = temp_cast_1;
			float4 I2109 = _Q2_106;
			float4 temp_cast_3 = (_Q2_107).xxxx;
			float4 I3109 = temp_cast_3;
			float4 I4109 = _Q2_108;
			float4 localFTM_Opacity_Ramp109 = FTM_Opacity_Ramp109( I0109 , I1109 , I2109 , I3109 , I4109 );
			float4 I0195 = localFTM_Opacity_Ramp109;
			float4 I0111 = _Q2_110;
			float4 localTransparent_BSDF111 = Transparent_BSDF111( I0111 );
			float4 I1195 = localTransparent_BSDF111;
			float4 temp_cast_6 = (_Q2_193).xxxx;
			float4 I0194 = temp_cast_6;
			float4 temp_cast_7 = (_Q2_153).xxxx;
			float4 I0154 = temp_cast_7;
			float4 temp_cast_8 = (_Q2_145).xxxx;
			float4 I0146 = temp_cast_8;
			float4 temp_cast_9 = (_Q2_112).xxxx;
			float4 I0113 = temp_cast_9;
			float4 localHM_Cubic113 = HM_Cubic113( I0113 );
			float4 I0114 = localHM_Cubic113;
			float4 localHM_Separate_RGB114 = HM_Separate_RGB114( I0114 );
			float4 I0115 = localHM_Separate_RGB114;
			float4 localHM_Red115 = HM_Red115( I0115 );
			float4 I0120 = localHM_Red115;
			float4 temp_cast_10 = (_Q2_116).xxxx;
			float4 I1120 = temp_cast_10;
			float4 I2120 = _Q2_117;
			float4 temp_cast_12 = (_Q2_118).xxxx;
			float4 I3120 = temp_cast_12;
			float4 I4120 = _Q2_119;
			float4 localHighlight_Red_Ramp120 = Highlight_Red_Ramp120( I0120 , I1120 , I2120 , I3120 , I4120 );
			float4 I1146 = localHighlight_Red_Ramp120;
			float4 I0139 = _Q2_132;
			float4 I1139 = _Q2_133;
			float4 I0121 = localHM_Separate_RGB114;
			float4 localHM_Green121 = HM_Green121( I0121 );
			float4 I0126 = localHM_Green121;
			float4 temp_cast_16 = (_Q2_122).xxxx;
			float4 I1126 = temp_cast_16;
			float4 I2126 = _Q2_123;
			float4 temp_cast_18 = (_Q2_124).xxxx;
			float4 I3126 = temp_cast_18;
			float4 I4126 = _Q2_125;
			float4 localRoughness_Green_Ramp126 = Roughness_Green_Ramp126( I0126 , I1126 , I2126 , I3126 , I4126 );
			float4 I2139 = localRoughness_Green_Ramp126;
			float4 I3139 = _Q2_134;
			float4 temp_cast_21 = (_Q2_135).xxxx;
			float4 I4139 = temp_cast_21;
			float4 temp_cast_22 = (_Q2_127).xxxx;
			float4 I0128 = temp_cast_22;
			float4 localHN_Cubic128 = HN_Cubic128( I0128 );
			float4 I0131 = localHN_Cubic128;
			float4 I0129 = localHN_Cubic128;
			float4 localHN_Alpha129 = HN_Alpha129( I0129 );
			float4 I1131 = localHN_Alpha129;
			float4 temp_cast_23 = (_Q2_130).xxxx;
			float4 I2131 = temp_cast_23;
			float4 localHN_Normal_Group131 = HN_Normal_Group131( I0131 , I1131 , I2131 );
			float4 I5139 = localHN_Normal_Group131;
			float4 temp_cast_24 = (_Q2_136).xxxx;
			float4 I6139 = temp_cast_24;
			float4 temp_cast_25 = (_Q2_137).xxxx;
			float4 I7139 = temp_cast_25;
			float4 I8139 = _Q2_138;
			float4 temp_cast_27 = (_Q2_SpecularScale).xxxx;
			float4 I9139 = temp_cast_27;
			float4 temp_cast_28 = (_Q2_SceneEnvironment).xxxx;
			float4 I10139 = temp_cast_28;
			float4 I11139 = _Q2_SourceWorld;
			float4 localEevee_Specular_BSDF139 = Eevee_Specular_BSDF139( I0139 , I1139 , I2139 , I3139 , I4139 , I5139 , I6139 , I7139 , I8139 , I9139 , I10139 , I11139 );
			float4 I0144 = localEevee_Specular_BSDF139;
			float4 temp_cast_30 = (_Q2_140).xxxx;
			float4 I1144 = temp_cast_30;
			float4 I2144 = _Q2_141;
			float4 temp_cast_32 = (_Q2_142).xxxx;
			float4 I3144 = temp_cast_32;
			float4 I4144 = _Q2_143;
			float4 localSpecular_Light_Ramp144 = Specular_Light_Ramp144( I0144 , I1144 , I2144 , I3144 , I4144 );
			float4 I2146 = localSpecular_Light_Ramp144;
			float4 localMultiply_Red_Specular146 = Multiply_Red_Specular146( I0146 , I1146 , I2146 );
			float4 I1154 = localMultiply_Red_Specular146;
			float4 I0147 = localHM_Separate_RGB114;
			float4 localHM_Blue147 = HM_Blue147( I0147 );
			float4 I0152 = localHM_Blue147;
			float4 temp_cast_34 = (_Q2_148).xxxx;
			float4 I1152 = temp_cast_34;
			float4 I2152 = _Q2_149;
			float4 temp_cast_36 = (_Q2_150).xxxx;
			float4 I3152 = temp_cast_36;
			float4 I4152 = _Q2_151;
			float4 localHighlight_Blue_Ramp152 = Highlight_Blue_Ramp152( I0152 , I1152 , I2152 , I3152 , I4152 );
			float4 I2154 = localHighlight_Blue_Ramp152;
			float4 localMultiply_Highlight_Masks154 = Multiply_Highlight_Masks154( I0154 , I1154 , I2154 );
			float4 I0188 = localMultiply_Highlight_Masks154;
			float4 I0157 = _Q2_155;
			float4 temp_cast_39 = (_Q2_156).xxxx;
			float4 I1157 = temp_cast_39;
			float4 I2157 = localHN_Normal_Group131;
			float4 temp_cast_40 = (_Q2_LightingScale).xxxx;
			float4 I3157 = temp_cast_40;
			float4 temp_cast_41 = (_Q2_SceneEnvironment).xxxx;
			float4 I4157 = temp_cast_41;
			float4 I5157 = _Q2_SourceWorld;
			float4 localQ2_Diffuse_BSDF157 = Q2_Diffuse_BSDF157( I0157 , I1157 , I2157 , I3157 , I4157 , I5157 );
			float4 I0158 = localQ2_Diffuse_BSDF157;
			float4 localLighting_Separate_HSV158 = Lighting_Separate_HSV158( I0158 );
			float4 I0159 = localLighting_Separate_HSV158;
			float4 localLighting_Value159 = Lighting_Value159( I0159 );
			float4 I0166 = localLighting_Value159;
			float4 temp_cast_43 = (_Q2_160).xxxx;
			float4 I1166 = temp_cast_43;
			float4 I2166 = _Q2_161;
			float4 temp_cast_45 = (_Q2_162).xxxx;
			float4 I3166 = temp_cast_45;
			float4 I4166 = _Q2_163;
			float4 temp_cast_47 = (_Q2_164).xxxx;
			float4 I5166 = temp_cast_47;
			float4 I6166 = _Q2_165;
			float4 localShadow_ThreePoint_Ramp166 = Shadow_ThreePoint_Ramp166( I0166 , I1166 , I2166 , I3166 , I4166 , I5166 , I6166 );
			float4 I0179 = localShadow_ThreePoint_Ramp166;
			float4 temp_cast_49 = (_Q2_169).xxxx;
			float4 I0173 = temp_cast_49;
			float4 temp_cast_50 = (_Q2_170).xxxx;
			float4 I1173 = temp_cast_50;
			float4 temp_cast_51 = (_Q2_171).xxxx;
			float4 I2173 = temp_cast_51;
			float4 temp_cast_52 = (_Q2_172).xxxx;
			float4 I3173 = temp_cast_52;
			float4 temp_cast_53 = (_Q2_167).xxxx;
			float4 I0168 = temp_cast_53;
			float4 localDiffuse_Texture_Linear168 = Diffuse_Texture_Linear168( I0168 );
			float4 I4173 = localDiffuse_Texture_Linear168;
			float4 localLit_Color_HSV173 = Lit_Color_HSV173( I0173 , I1173 , I2173 , I3173 , I4173 );
			float4 I1179 = localLit_Color_HSV173;
			float4 temp_cast_54 = (_Q2_174).xxxx;
			float4 I0178 = temp_cast_54;
			float4 temp_cast_55 = (_Q2_175).xxxx;
			float4 I1178 = temp_cast_55;
			float4 temp_cast_56 = (_Q2_176).xxxx;
			float4 I2178 = temp_cast_56;
			float4 temp_cast_57 = (_Q2_177).xxxx;
			float4 I3178 = temp_cast_57;
			float4 I4178 = localDiffuse_Texture_Linear168;
			float4 localShadow_Color_HSV178 = Shadow_Color_HSV178( I0178 , I1178 , I2178 , I3178 , I4178 );
			float4 I2179 = localShadow_Color_HSV178;
			float4 localMix_Lit_Shadow179 = Mix_Lit_Shadow179( I0179 , I1179 , I2179 );
			float4 I1188 = localMix_Lit_Shadow179;
			float4 temp_cast_58 = (_Q2_180).xxxx;
			float4 I0184 = temp_cast_58;
			float4 temp_cast_59 = (_Q2_181).xxxx;
			float4 I1184 = temp_cast_59;
			float4 temp_cast_60 = (_Q2_182).xxxx;
			float4 I2184 = temp_cast_60;
			float4 temp_cast_61 = (_Q2_183).xxxx;
			float4 I3184 = temp_cast_61;
			float4 I4184 = localDiffuse_Texture_Linear168;
			float4 localHighlight_Color_HSV184 = Highlight_Color_HSV184( I0184 , I1184 , I2184 , I3184 , I4184 );
			float4 I0187 = localHighlight_Color_HSV184;
			float4 temp_cast_62 = (_Q2_185).xxxx;
			float4 I1187 = temp_cast_62;
			float4 temp_cast_63 = (_Q2_186).xxxx;
			float4 I2187 = temp_cast_63;
			float4 localHighlight_Bright_Contrast187 = Highlight_Bright_Contrast187( I0187 , I1187 , I2187 );
			float4 I2188 = localHighlight_Bright_Contrast187;
			float4 localLighten_Highlight188 = Lighten_Highlight188( I0188 , I1188 , I2188 );
			float4 I1194 = localLighten_Highlight188;
			float4 I0189 = localLighting_Separate_HSV158;
			float4 localLighting_Hue189 = Lighting_Hue189( I0189 );
			float4 I0192 = localLighting_Hue189;
			float4 I0190 = localLighting_Separate_HSV158;
			float4 localLighting_Saturation190 = Lighting_Saturation190( I0190 );
			float4 I1192 = localLighting_Saturation190;
			float4 temp_cast_64 = (_Q2_191).xxxx;
			float4 I2192 = temp_cast_64;
			float4 localLighting_Combine_HSV192 = Lighting_Combine_HSV192( I0192 , I1192 , I2192 );
			float4 I2194 = localLighting_Combine_HSV192;
			float4 localMultiply_Lighting_Tint194 = Multiply_Lighting_Tint194( I0194 , I1194 , I2194 );
			float4 I2195 = localMultiply_Lighting_Tint194;
			float4 localMix_Transparent_Surface195 = Mix_Transparent_Surface195( I0195 , I1195 , I2195 );
			
			float4 s=localMix_Transparent_Surface195;
			return float4(MixFog(s.rgb/max(s.a,1e-5),i.fog),saturate(s.a));
			}
			ENDHLSL
			}
			}
			FallBack Off
				
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
	Fallback Off
}
			
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.RangedFloatNode;112;9550,0;Float;False;Property;_Q2_112;图像纹理.009 / UV Channel;6;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;127;9550,2500;Float;False;Property;_Q2_127;图像纹理.005 / UV Channel;15;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;113;10000,0;Float;False;return Q2Cubic(TEXTURE2D_ARGS(_Tex2,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex2_TexelSize)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;HM_Cubic;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;128;10000,2500;Float;False;return Q2Cubic(TEXTURE2D_ARGS(_Tex1,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex1_TexelSize)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;HN_Cubic;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;114;1000,2500;Float;False;return I0@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;HM_Separate_RGB;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;129;1000,5000;Float;False;return I0.aaaa@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;HN_Alpha;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;130;2350,5440;Float;False;Property;_Q2_130;Group / Strength;16;0;Create;True;0;0;0;False;0;False;0.75;0.75;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;121;6400,2500;Float;False;return I0.g.xxxx@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;HM_Green;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;122;7750,2720;Float;False;Property;_Q2_122;Color Ramp.002 / Position 0;11;0;Create;True;0;0;0;False;0;False;0.01;0.01;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;123;7750,2940;Float;False;Property;_Q2_123;Color Ramp.002 / Color 0;12;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;124;7750,3160;Float;False;Property;_Q2_124;Color Ramp.002 / Position 1;13;0;Create;True;0;0;0;False;0;False;0.99;0.99;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;125;7750,3380;Float;False;Property;_Q2_125;Color Ramp.002 / Color 1;14;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.CustomExpressionNode;131;2800,5000;Float;False;float3 t=float3(I0.r*2-1,1-I0.g*2,1)@t.xy*=I2.x@return float4(normalize(Q2Ctx.T*t.x+Q2Ctx.B*t.y+Q2Ctx.geoN*t.z),1)@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;HN_Normal_Group;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.ColorNode;155;4150,7500;Float;False;Property;_Q2_155;漫射 BSDF.004 / Color;34;0;Create;True;0;0;0;False;0;False;0.8,0.8,0.8,1;0.8,0.8,0.8,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;156;4150,7720;Float;False;Property;_Q2_156;漫射 BSDF.004 / Roughness;35;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1000;4150,8160;Float;False;Property;_Q2_LightingScale;Eevee Diffuse Light Calibration;59;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1002;4150,7000;Float;False;Property;_Q2_SceneEnvironment;Unity Environment Contribution;61;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;1003;4150,7300;Float;False;Property;_Q2_SourceWorld;Blender World Background;62;0;Create;True;0;0;0;False;0;False;0.05,0.05,0.05,1;0.05,0.05,0.05,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.CustomExpressionNode;126;8200,2500;Float;False;float x=dot(I0.rgb,float3(0.2126,0.7152,0.0722))@ float4 c=I2@c=lerp(c,I4,saturate((x-I1.x)/max(I3.x-I1.x,1e-7)))@return c@;4;Create;5;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;True;I3;FLOAT4;0,0,0,0;In;;Float;False;True;I4;FLOAT4;0,0,0,0;In;;Float;False;Roughness_Green_Ramp;True;False;0;;False;5;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;3;FLOAT4;0,0,0,0;False;4;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.ColorNode;132;4150,5000;Float;False;Property;_Q2_132;Specular BSDF / Base Color;17;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ColorNode;133;4150,5220;Float;False;Property;_Q2_133;Specular BSDF / Specular;18;0;Create;True;0;0;0;False;0;False;0.25,0.25,0.25,1;0.25,0.25,0.25,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ColorNode;134;4150,5660;Float;False;Property;_Q2_134;Specular BSDF / Emissive Color;19;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;135;4150,5880;Float;False;Property;_Q2_135;Specular BSDF / Transparency;20;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;136;4150,6320;Float;False;Property;_Q2_136;Specular BSDF / Clear Coat;21;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;137;4150,6540;Float;False;Property;_Q2_137;Specular BSDF / Clear Coat Roughness;22;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;138;4150,6760;Float;False;Property;_Q2_138;Specular BSDF / Clear Coat Normal;23;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.CustomExpressionNode;157;4600,7500;Float;False;float3 n=dot(I2.xyz,I2.xyz)>1e-8?normalize(I2.xyz):Q2Ctx.geoN@return float4(Q2SourceDiffuse(Q2Ctx,I0,I1.x,n,I4.x,I5.rgb).rgb*INV_PI*I3.x,1)@;4;Create;6;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;True;I3;FLOAT4;0,0,0,0;In;;Float;False;True;I4;FLOAT4;0,0,0,0;In;;Float;False;True;I5;FLOAT4;0,0,0,0;In;;Float;False;Q2_Diffuse_BSDF;True;False;0;;False;6;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;3;FLOAT4;0,0,0,0;False;4;FLOAT4;0,0,0,0;False;5;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;1001;4174,6700;Float;False;Property;_Q2_SpecularScale;Eevee Direct Specular Calibration;60;0;Create;True;0;0;0;False;0;False;8;8;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;115;2800,2500;Float;False;return I0.r.xxxx@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;HM_Red;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;116;4150,2720;Float;False;Property;_Q2_116;Color Ramp / Position 0;7;0;Create;True;0;0;0;False;0;False;0.01;0.01;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;117;4150,2940;Float;False;Property;_Q2_117;Color Ramp / Color 0;8;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;118;4150,3160;Float;False;Property;_Q2_118;Color Ramp / Position 1;9;0;Create;True;0;0;0;False;0;False;0.99;0.99;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;119;4150,3380;Float;False;Property;_Q2_119;Color Ramp / Color 1;10;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.CustomExpressionNode;139;4600,5000;Float;False;float3 n=dot(I5.xyz,I5.xyz)>1e-8?normalize(I5.xyz):Q2Ctx.geoN@float4 s=Q2SourceSpecular(Q2Ctx,I0,I1,I2.x,I3,I4.x,n,I9.x,I10.x,I11.rgb)@Light l=GetMainLight()@s.rgb+=I6.x*HSDirectSpec(Q2Ctx,l,dot(I8.xyz,I8.xyz)>1e-8?normalize(I8.xyz):n,I7.x,0.04.xxx)@return s@;4;Create;12;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;True;I3;FLOAT4;0,0,0,0;In;;Float;False;True;I4;FLOAT4;0,0,0,0;In;;Float;False;True;I5;FLOAT4;0,0,0,0;In;;Float;False;True;I6;FLOAT4;0,0,0,0;In;;Float;False;True;I7;FLOAT4;0,0,0,0;In;;Float;False;True;I8;FLOAT4;0,0,0,0;In;;Float;False;True;I9;FLOAT4;0,0,0,0;In;;Float;False;True;I10;FLOAT4;0,0,0,0;In;;Float;False;True;I11;FLOAT4;0,0,0,0;In;;Float;False;Eevee_Specular_BSDF;True;False;0;;False;12;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;3;FLOAT4;0,0,0,0;False;4;FLOAT4;0,0,0,0;False;5;FLOAT4;0,0,0,0;False;6;FLOAT4;0,0,0,0;False;7;FLOAT4;0,0,0,0;False;8;FLOAT4;0,0,0,0;False;9;FLOAT4;0,0,0,0;False;10;FLOAT4;0,0,0,0;False;11;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;140;5950,5220;Float;False;Property;_Q2_140;Color Ramp.003 / Position 0;24;0;Create;True;0;0;0;False;0;False;0.05;0.05;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;141;5950,5440;Float;False;Property;_Q2_141;Color Ramp.003 / Color 0;25;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;142;5950,5660;Float;False;Property;_Q2_142;Color Ramp.003 / Position 1;26;0;Create;True;0;0;0;False;0;False;0.55;0.55;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;143;5950,5880;Float;False;Property;_Q2_143;Color Ramp.003 / Color 1;27;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.CustomExpressionNode;158;6400,7500;Float;False;return float4(HSRGBToHSV(I0.rgb),I0.a)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;Lighting_Separate_HSV;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;167;550,10000;Float;False;Property;_Q2_167;图像纹理.008 / UV Channel;42;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;101;550,0;Float;False;Property;_Q2_101;图像纹理.006 / UV Channel;0;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;120;4600,2500;Float;False;float x=dot(I0.rgb,float3(0.2126,0.7152,0.0722))@ float4 c=I2@c=lerp(c,I4,saturate((x-I1.x)/max(I3.x-I1.x,1e-7)))@return c@;4;Create;5;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;True;I3;FLOAT4;0,0,0,0;In;;Float;False;True;I4;FLOAT4;0,0,0,0;In;;Float;False;Highlight_Red_Ramp;True;False;0;;False;5;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;3;FLOAT4;0,0,0,0;False;4;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;144;6400,5000;Float;False;float x=dot(I0.rgb,float3(0.2126,0.7152,0.0722))@ float4 c=I2@c=lerp(c,I4,saturate((x-I1.x)/max(I3.x-I1.x,1e-7)))@return c@;4;Create;5;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;True;I3;FLOAT4;0,0,0,0;In;;Float;False;True;I4;FLOAT4;0,0,0,0;In;;Float;False;Specular_Light_Ramp;True;False;0;;False;5;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;3;FLOAT4;0,0,0,0;False;4;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;145;7750,5000;Float;False;Property;_Q2_145;Mix / Factor;28;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;147;10000,5000;Float;False;return I0.b.xxxx@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;HM_Blue;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;148;550,7720;Float;False;Property;_Q2_148;Color Ramp.001 / Position 0;29;0;Create;True;0;0;0;False;0;False;0.01;0.01;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;149;550,7940;Float;False;Property;_Q2_149;Color Ramp.001 / Color 0;30;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;150;550,8160;Float;False;Property;_Q2_150;Color Ramp.001 / Position 1;31;0;Create;True;0;0;0;False;0;False;0.99;0.99;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;151;550,8380;Float;False;Property;_Q2_151;Color Ramp.001 / Color 1;32;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.CustomExpressionNode;159;8200,7500;Float;False;return I0.b.xxxx@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;Lighting_Value;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;160;9550,7720;Float;False;Property;_Q2_160;颜色渐变.009 / Position 0;36;0;Create;True;0;0;0;False;0;False;0.2181818;0.2181818;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;161;9550,7940;Float;False;Property;_Q2_161;颜色渐变.009 / Color 0;37;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;162;9550,8160;Float;False;Property;_Q2_162;颜色渐变.009 / Position 1;38;0;Create;True;0;0;0;False;0;False;0.3340908;0.3340908;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;163;9550,8380;Float;False;Property;_Q2_163;颜色渐变.009 / Color 1;39;0;Create;True;0;0;0;False;0;False;0.4999998,0.4999998,0.4999998,1;0.4999998,0.4999998,0.4999998,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;164;9550,8600;Float;False;Property;_Q2_164;颜色渐变.009 / Position 2;40;0;Create;True;0;0;0;False;0;False;0.3454544;0.3454544;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;165;9550,8820;Float;False;Property;_Q2_165;颜色渐变.009 / Color 2;41;0;Create;True;0;0;0;False;0;False;0,0,0,1;0,0,0,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.CustomExpressionNode;168;1000,10000;Float;False;return SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,HSUV(Q2Ctx,I0.x).xy)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;Diffuse_Texture_Linear;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;169;2350,10000;Float;False;Property;_Q2_169;色相/饱和度/明度.006 / Hue;43;0;Create;True;0;0;0;False;0;False;0.5;0.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;170;2350,10220;Float;False;Property;_Q2_170;色相/饱和度/明度.006 / Saturation;44;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;171;2350,10440;Float;False;Property;_Q2_171;色相/饱和度/明度.006 / Value;45;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;172;2350,10660;Float;False;Property;_Q2_172;色相/饱和度/明度.006 / Factor;46;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;174;4150,10000;Float;False;Property;_Q2_174;色相/饱和度/明度.007 / Hue;47;0;Create;True;0;0;0;False;0;False;0.5;0.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;175;4150,10220;Float;False;Property;_Q2_175;色相/饱和度/明度.007 / Saturation;48;0;Create;True;0;0;0;False;0;False;1.25;1.25;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;176;4150,10440;Float;False;Property;_Q2_176;色相/饱和度/明度.007 / Value;49;0;Create;True;0;0;0;False;0;False;0.5;0.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;177;4150,10660;Float;False;Property;_Q2_177;色相/饱和度/明度.007 / Factor;50;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;180;7750,10000;Float;False;Property;_Q2_180;Hue/Saturation/Value / Hue;51;0;Create;True;0;0;0;False;0;False;0.5;0.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;181;7750,10220;Float;False;Property;_Q2_181;Hue/Saturation/Value / Saturation;52;0;Create;True;0;0;0;False;0;False;1.5;1.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;182;7750,10440;Float;False;Property;_Q2_182;Hue/Saturation/Value / Value;53;0;Create;True;0;0;0;False;0;False;1.5;1.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;183;7750,10660;Float;False;Property;_Q2_183;Hue/Saturation/Value / Factor;54;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;102;1000,0;Float;False;return Q2Cubic(TEXTURE2D_ARGS(_Tex3,sampler_Hsin_linear_repeat),HSUV(Q2Ctx,I0.x).xy,_Tex3_TexelSize)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;FTM_Cubic;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;146;8200,5000;Float;False;return HSBlend_MULTIPLY(I1,I2,saturate(dot(I0.rgb,float3(0.2126,0.7152,0.0722))))@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;Multiply_Red_Specular;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;152;1000,7500;Float;False;float x=dot(I0.rgb,float3(0.2126,0.7152,0.0722))@ float4 c=I2@c=lerp(c,I4,saturate((x-I1.x)/max(I3.x-I1.x,1e-7)))@return c@;4;Create;5;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;True;I3;FLOAT4;0,0,0,0;In;;Float;False;True;I4;FLOAT4;0,0,0,0;In;;Float;False;Highlight_Blue_Ramp;True;False;0;;False;5;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;3;FLOAT4;0,0,0,0;False;4;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;153;2350,7500;Float;False;Property;_Q2_153;Mix.001 / Factor;33;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;166;10000,7500;Float;False;float x=dot(I0.rgb,float3(0.2126,0.7152,0.0722))@ float4 c=I2@c=lerp(c,I4,saturate((x-I1.x)/max(I3.x-I1.x,1e-7)))@c=lerp(c,I6,saturate((x-I3.x)/max(I5.x-I3.x,1e-7)))@return c@;4;Create;7;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;True;I3;FLOAT4;0,0,0,0;In;;Float;False;True;I4;FLOAT4;0,0,0,0;In;;Float;False;True;I5;FLOAT4;0,0,0,0;In;;Float;False;True;I6;FLOAT4;0,0,0,0;In;;Float;False;Shadow_ThreePoint_Ramp;True;False;0;;False;7;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;3;FLOAT4;0,0,0,0;False;4;FLOAT4;0,0,0,0;False;5;FLOAT4;0,0,0,0;False;6;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;173;2800,10000;Float;False;return HSHueSaturation(I4,I0.x,I1.x,I2.x,I3.x)@;4;Create;5;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;True;I3;FLOAT4;0,0,0,0;In;;Float;False;True;I4;FLOAT4;0,0,0,0;In;;Float;False;Lit_Color_HSV;True;False;0;;False;5;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;3;FLOAT4;0,0,0,0;False;4;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;178;4600,10000;Float;False;return HSHueSaturation(I4,I0.x,I1.x,I2.x,I3.x)@;4;Create;5;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;True;I3;FLOAT4;0,0,0,0;In;;Float;False;True;I4;FLOAT4;0,0,0,0;In;;Float;False;Shadow_Color_HSV;True;False;0;;False;5;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;3;FLOAT4;0,0,0,0;False;4;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;184;8200,10000;Float;False;return HSHueSaturation(I4,I0.x,I1.x,I2.x,I3.x)@;4;Create;5;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;True;I3;FLOAT4;0,0,0,0;In;;Float;False;True;I4;FLOAT4;0,0,0,0;In;;Float;False;Highlight_Color_HSV;True;False;0;;False;5;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;3;FLOAT4;0,0,0,0;False;4;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;185;9550,10220;Float;False;Property;_Q2_185;Brightness/Contrast / Brightness;55;0;Create;True;0;0;0;False;0;False;3;3;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;186;9550,10440;Float;False;Property;_Q2_186;Brightness/Contrast / Contrast;56;0;Create;True;0;0;0;False;0;False;1.5;1.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;103;2800,0;Float;False;return I0@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;FTM_Separate_RGB;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;154;2800,7500;Float;False;return HSBlend_MULTIPLY(I1,I2,saturate(dot(I0.rgb,float3(0.2126,0.7152,0.0722))))@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;Multiply_Highlight_Masks;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;179;6424,10000;Float;False;return lerp(I1,I2,saturate(dot(I0.rgb,float3(0.2126,0.7152,0.0722))))@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;Mix_Lit_Shadow;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;187;10000,10000;Float;False;return HSBrightContrast(I0,I1.x,I2.x)@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;Highlight_Bright_Contrast;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;189;2800,12500;Float;False;return I0.r.xxxx@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;Lighting_Hue;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;190;4600,12500;Float;False;return I0.g.xxxx@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;Lighting_Saturation;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;191;5950,12940;Float;False;Property;_Q2_191;Combine Color / Blue;57;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;104;4600,0;Float;False;return I0.r.xxxx@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;FTM_Red;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;105;5950,220;Float;False;Property;_Q2_105;颜色渐变.006 / Position 0;1;0;Create;True;0;0;0;False;0;False;0.01;0.01;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;106;5950,440;Float;False;Property;_Q2_106;颜色渐变.006 / Color 0;2;0;Create;True;0;0;0;False;0;False;0.35,0.35,0.35,1;0.35,0.35,0.35,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;107;5950,660;Float;False;Property;_Q2_107;颜色渐变.006 / Position 1;3;0;Create;True;0;0;0;False;0;False;0.99;0.99;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;108;5950,880;Float;False;Property;_Q2_108;颜色渐变.006 / Color 1;4;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ColorNode;110;7750,0;Float;False;Property;_Q2_110;透明 BSDF.002 / Color;5;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.CustomExpressionNode;188;1000,12500;Float;False;return HSBlend_LIGHTEN(I1,I2,saturate(dot(I0.rgb,float3(0.2126,0.7152,0.0722))))@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;Lighten_Highlight;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;192;6400,12500;Float;False;return float4(HSHSVToRGB(float3(I0.x,I1.x,I2.x)),1)@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;Lighting_Combine_HSV;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;193;7750,12500;Float;False;Property;_Q2_193;Mix.003 / Factor;58;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CustomExpressionNode;109;6400,0;Float;False;float x=dot(I0.rgb,float3(0.2126,0.7152,0.0722))@ float4 c=I2@c=lerp(c,I4,saturate((x-I1.x)/max(I3.x-I1.x,1e-7)))@return c@;4;Create;5;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;True;I3;FLOAT4;0,0,0,0;In;;Float;False;True;I4;FLOAT4;0,0,0,0;In;;Float;False;FTM_Opacity_Ramp;True;False;0;;False;5;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;3;FLOAT4;0,0,0,0;False;4;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;111;8200,0;Float;False;return float4(I0.rgb,0)@;4;Create;1;True;I0;FLOAT4;0,0,0,0;In;;Float;False;Transparent_BSDF;True;False;0;;False;1;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;194;8200,12500;Float;False;return HSBlend_MULTIPLY(I1,I2,saturate(dot(I0.rgb,float3(0.2126,0.7152,0.0722))))@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;Multiply_Lighting_Tint;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.CustomExpressionNode;195;10000,12500;Float;False;float f=saturate(dot(I0.rgb,float3(0.2126,0.7152,0.0722)))@float transmission=saturate(dot(I1.rgb,float3(0.2126,0.7152,0.0722)))@return float4(lerp(I1.rgb*I1.a,I2.rgb,f),1-(1-f)*(1-I1.a)*transmission)@;4;Create;3;True;I0;FLOAT4;0,0,0,0;In;;Float;False;True;I1;FLOAT4;0,0,0,0;In;;Float;False;True;I2;FLOAT4;0,0,0,0;In;;Float;False;Mix_Transparent_Surface;True;False;0;;False;3;0;FLOAT4;0,0,0,0;False;1;FLOAT4;0,0,0,0;False;2;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;0;4000,500;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;15;Quadratic2/Bangs/Q2_Bangs_ASE;88b4454bb2f147528d7e757e392e7e7f;True;Forward;0;0;Forward;1;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;False;False;False;True;3;RenderPipeline=UniversalPipeline;RenderType=Transparent=RenderType;Queue=Transparent=Queue=0;False;False;0;False;True;2;5;False;;10;False;;0;1;False;;0;False;;False;False;False;False;False;False;False;False;False;False;False;False;True;2;False;;False;False;False;False;False;False;False;False;False;False;False;True;2;False;;False;False;True;1;LightMode=UniversalForwardOnly;True;5;False;0;;0;0;Standard;0;0;1;True;False;;False;0
WireConnection;113;0;112;0
WireConnection;128;0;127;0
WireConnection;114;0;113;0
WireConnection;129;0;128;0
WireConnection;121;0;114;0
WireConnection;131;0;128;0
WireConnection;131;1;129;0
WireConnection;131;2;130;0
WireConnection;126;0;121;0
WireConnection;126;1;122;0
WireConnection;126;2;123;0
WireConnection;126;3;124;0
WireConnection;126;4;125;0
WireConnection;157;0;155;0
WireConnection;157;1;156;0
WireConnection;157;2;131;0
WireConnection;157;3;1000;0
WireConnection;157;4;1002;0
WireConnection;157;5;1003;0
WireConnection;115;0;114;0
WireConnection;139;0;132;0
WireConnection;139;1;133;0
WireConnection;139;2;126;0
WireConnection;139;3;134;0
WireConnection;139;4;135;0
WireConnection;139;5;131;0
WireConnection;139;6;136;0
WireConnection;139;7;137;0
WireConnection;139;8;138;0
WireConnection;139;9;1001;0
WireConnection;139;10;1002;0
WireConnection;139;11;1003;0
WireConnection;158;0;157;0
WireConnection;120;0;115;0
WireConnection;120;1;116;0
WireConnection;120;2;117;0
WireConnection;120;3;118;0
WireConnection;120;4;119;0
WireConnection;144;0;139;0
WireConnection;144;1;140;0
WireConnection;144;2;141;0
WireConnection;144;3;142;0
WireConnection;144;4;143;0
WireConnection;147;0;114;0
WireConnection;159;0;158;0
WireConnection;168;0;167;0
WireConnection;102;0;101;0
WireConnection;146;0;145;0
WireConnection;146;1;120;0
WireConnection;146;2;144;0
WireConnection;152;0;147;0
WireConnection;152;1;148;0
WireConnection;152;2;149;0
WireConnection;152;3;150;0
WireConnection;152;4;151;0
WireConnection;166;0;159;0
WireConnection;166;1;160;0
WireConnection;166;2;161;0
WireConnection;166;3;162;0
WireConnection;166;4;163;0
WireConnection;166;5;164;0
WireConnection;166;6;165;0
WireConnection;173;0;169;0
WireConnection;173;1;170;0
WireConnection;173;2;171;0
WireConnection;173;3;172;0
WireConnection;173;4;168;0
WireConnection;178;0;174;0
WireConnection;178;1;175;0
WireConnection;178;2;176;0
WireConnection;178;3;177;0
WireConnection;178;4;168;0
WireConnection;184;0;180;0
WireConnection;184;1;181;0
WireConnection;184;2;182;0
WireConnection;184;3;183;0
WireConnection;184;4;168;0
WireConnection;103;0;102;0
WireConnection;154;0;153;0
WireConnection;154;1;146;0
WireConnection;154;2;152;0
WireConnection;179;0;166;0
WireConnection;179;1;173;0
WireConnection;179;2;178;0
WireConnection;187;0;184;0
WireConnection;187;1;185;0
WireConnection;187;2;186;0
WireConnection;189;0;158;0
WireConnection;190;0;158;0
WireConnection;104;0;103;0
WireConnection;188;0;154;0
WireConnection;188;1;179;0
WireConnection;188;2;187;0
WireConnection;192;0;189;0
WireConnection;192;1;190;0
WireConnection;192;2;191;0
WireConnection;109;0;104;0
WireConnection;109;1;105;0
WireConnection;109;2;106;0
WireConnection;109;3;107;0
WireConnection;109;4;108;0
WireConnection;111;0;110;0
WireConnection;194;0;193;0
WireConnection;194;1;188;0
WireConnection;194;2;192;0
WireConnection;195;0;109;0
WireConnection;195;1;111;0
WireConnection;195;2;194;0
WireConnection;0;0;195;0
ASEEND*/
//CHKSM=C6B903541816A308F8A9F345720F3025D92F54C0