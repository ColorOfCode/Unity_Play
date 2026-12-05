			Shader /*ase_name*/ "Hidden/Q2/BangsASETemplate" /*end*/
			{
			Properties
			{
			
			/*ase_props*/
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
			Tags{"RenderPipeline"="UniversalPipeline" "RenderType"="Transparent" "Queue"="Transparent"}
			/*ase_stencil*/
			/*ase_pass*/
			Pass
			{
			Name "Forward"
			Tags {"LightMode"="UniversalForwardOnly"}
			Cull Off
			ZWrite Off
			Blend SrcAlpha OneMinusSrcAlpha
			
			HLSLPROGRAM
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
			
			/*ase_pragma*/
			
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
			
			/*ase_vdata:p=p;n=n;t=t;uv0=tc0;uv1=tc1;uv2=tc2;uv3=tc3;uv4=tc4;c=c*/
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
			
			/*ase_interp(8,):sp=sp;wp=tc3*/
			
			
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
			
			/*ase_globals*/
			
			
			/*ase_funcs*/
			
			HSVaryings HSVert(HSAttributes v /*ase_vert_input*/)
			{
			HSVaryings o=(HSVaryings)0;
			/*ase_vert_code:v=HSAttributes;o=HSVaryings*/
			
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
			
			
			float4 frag(HSVaryings i /*ase_frag_input*/,bool front : SV_IsFrontFace) : SV_Target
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
			/*ase_frag_code:i=HSVaryings*/
			float4 s=/*ase_frag_out:Surface RGBA;Float4;0;-1;_Surface*/float4(1,1,1,1)/*end*/;
			return float4(MixFog(s.rgb/max(s.a,1e-5),i.fog),saturate(s.a));
			}
			ENDHLSL
			}
			}
			FallBack Off
			}
			
