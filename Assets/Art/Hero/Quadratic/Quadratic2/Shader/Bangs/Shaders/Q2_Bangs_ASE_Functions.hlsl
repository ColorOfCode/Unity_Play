// Supporting URP interfaces. Editable main-light GGX, masks, HSV and colour math live in the ASE graph.
// Additional-light iteration and four-tap bicubic texture filtering retain the original implementation.
#ifndef Q2_BANGS_ASE_FUNCTIONS_INCLUDED
#define Q2_BANGS_ASE_FUNCTIONS_INCLUDED
#define HSIN_BANGS_HIGHLIGHT_V3
#define HSIN_HAIR_LOCAL_SHADOWS
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"
#include "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs/Shaders/HsinHairLocalShadowReceiver.hlsl"
struct HSContext {float2 uv0,uv1,uv2,uv3,uv4;float3 posWS,posOS,N,geoN,T,B,V,L,generated,viewRay;float4 color;float backface,ao;float2 screenUV;float localShadow;};
SAMPLER(sampler_Hsin_linear_repeat);
float4 _BoundsMin,_BoundsSize,_Tint,_HairHeadOriginWS;
float _DefaultUV;
float4 _Tex0_TexelSize,_Tex1_TexelSize,_Tex2_TexelSize,_Tex3_TexelSize;
TEXTURE2D_X_FLOAT(_Q2_BangsNearestDepthTexture);
SAMPLER(sampler_Q2_point_clamp);
float _Q2_BangsDepthAvailable;
static HSContext Q2Ctx;
float3 HSNonZero3(float3 v){return float3(abs(v.x)>1e-8?v.x:1e-8,abs(v.y)>1e-8?v.y:1e-8,abs(v.z)>1e-8?v.z:1e-8);
}

float3 HSSafeNormalize(float3 v){return v*rsqrt(max(dot(v,v),1e-12));
}

float HSPow5(float x){float a=x*x;
return a*a*x;
}

float3 HSUV(HSContext c,float channel){int ch=(int)round(channel);
return float3(ch==1?c.uv1:ch==2?c.uv2:ch==3?c.uv3:ch==4?c.uv4:c.uv0,0);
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

float4 Q2InitSurface(float4 P,float4 N,float4 T,float4 B,float4 U0,float4 U1,float4 U2,float4 U3,float4 U4,float4 Front,float4 Color){
 HSContext c=(HSContext)0;float f=Front.x>0.5?1:-1;
 c.posWS=P.xyz;c.posOS=TransformWorldToObject(P.xyz);c.N=normalize(N.xyz)*f;c.geoN=c.N;
 c.T=normalize(T.xyz)*f;float handedness=dot(cross(normalize(N.xyz),normalize(T.xyz)),B.xyz)<0?-1:1;c.B=cross(c.N,c.T)*handedness*f;c.V=GetWorldSpaceNormalizeViewDir(c.posWS);
 c.L=normalize(_MainLightPosition.xyz);c.viewRay=mul((float3x3)UNITY_MATRIX_V,-c.V);
 c.uv0=U0.xy;c.uv1=U1.xy;c.uv2=U2.xy;c.uv3=U3.xy;c.uv4=U4.xy;
 c.generated=(c.posOS-_BoundsMin.xyz)/HSNonZero3(_BoundsSize.xyz);c.color=Color;c.backface=1-saturate(Front.x);
 float4 sp=ComputeScreenPos(TransformWorldToHClip(c.posWS));c.screenUV=sp.xy/sp.w;
 c.ao=1;c.localShadow=HsinHairLocalShadow(c.posWS,c.geoN);Q2Ctx=c;return 1;
}

float4 Q2ToLitSurface(float4 s,float2 exactScreenUV){
 if(_Q2_BangsDepthAvailable>0.5){float raw=SAMPLE_TEXTURE2D_X(_Q2_BangsNearestDepthTexture,sampler_Q2_point_clamp,exactScreenUV).r;float nearest=LinearEyeDepth(raw,_ZBufferParams);
 if(unity_OrthoParams.w>0.5){
 #if UNITY_REVERSED_Z
 raw=1-raw;
 #endif
 nearest=lerp(_ProjectionParams.y,_ProjectionParams.z,raw);}
 float current=-TransformWorldToView(Q2Ctx.posWS).z;clip(nearest+max(0.00005,nearest*0.00002)-current);}
 return float4(s.rgb/max(s.a,1e-5),saturate(s.a));
}

float3 Q2AdditionalDiffuse(HSContext c,float3 n){float3 d=0;
#if defined(_ADDITIONAL_LIGHTS) || defined(_ADDITIONAL_LIGHTS_VERTEX)
for(uint i=0;i<(uint)GetAdditionalLightsCount();i++){Light l=GetAdditionalLight(i,c.posWS,half4(1,1,1,1));d+=l.color*saturate(dot(n,l.direction))*l.distanceAttenuation*l.shadowAttenuation;}
#endif
return d;}

float3 Q2AdditionalSpecular(HSContext c,float3 n,float rough,float3 f0){float3 s=0;
#if defined(_ADDITIONAL_LIGHTS) || defined(_ADDITIONAL_LIGHTS_VERTEX)
for(uint i=0;i<(uint)GetAdditionalLightsCount();i++){Light l=GetAdditionalLight(i,c.posWS,half4(1,1,1,1));s+=HSDirectSpec(c,l,n,rough,f0);}
#endif
return s;}
#endif
