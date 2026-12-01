#ifndef KP_CORE_INCLUDED
#define KP_CORE_INCLUDED
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"


#define DECLARE_TEXTURE2D(textureName) TEXTURE2D(textureName);  SAMPLER(sampler##textureName);
#define DECLARE_TEXTURECUBE(textureName) TEXTURECUBE(textureName);  SAMPLER(sampler##textureName);



DECLARE_TEXTURE2D(_AlbedoTex);
DECLARE_TEXTURE2D(_NormalTex);
DECLARE_TEXTURE2D(_MRAMaskTex);
DECLARE_TEXTURE2D(_SCEMaskTex);
DECLARE_TEXTURE2D(_SSSTex);
DECLARE_TEXTURE2D(_CommonMaskTex);
DECLARE_TEXTURECUBE(_EnvTex);

DECLARE_TEXTURE2D(_MaskTex);
DECLARE_TEXTURE2D(_AnisoTex);







float3 _BackPos;
half4 _BackColor;
half _BackIntensity;
float _Anisotropic;
float _Glossiness;
float4 _PointLitPos;
half3 _LitDir;
float _EnvRotator;
//float _Fresnel;
float _FresnelIns;
//float _BumpBias;
float _EmissionLerp;
float3 _FresnelColor;
float4 c0;
float4 c1;
float4 c2;
float4 c3;
float4 c4;
float4 c5;
float4 c6;
float4 c7;
float4 c8;

//half3 f0 = half3(0.04,0.04,0.04);
// float _Gloss;
//
// uniform half3 _LitDir;
// uniform half _EnvIntensity;
// uniform half _RefIntensity;
// uniform half4 _EnvColor;
// uniform half4 _LitColor;
// uniform half _LitIntensity;
// float3 _EmissionColor;
// float3 _FresnelColor;
// float3 _BackPos;
// uniform half4 _BackColor;
// uniform half _BackIntensity;
// float _Fresnel;
// float _FresnelIns;
// float _BumpBias;
// float _EmissionLerp;
// float _Lum;
// half3 f0 = half3(0.04,0.04,0.04);
// float _Anisotropic;
// float _Glossiness;
// float _CurveFactor;
// float4 _PointLitPos;
// float _Roughness;
// float _EnvRotator;
// float _CubemapIns;
// //half _PrimaryShift;
//
//
// uniform float4 c0;
// uniform float4 c1;
// uniform float4 c2;
// uniform float4 c3;
// uniform float4 c4;
// uniform float4 c5;
// uniform float4 c6;
// uniform float4 c7;
// uniform float4 c8;



// struct appdata
// {
// 	float4 vertex : POSITION;
// 	float3 normal : NORMAL;
// 	float4 tangent : TANGENT;
// 	float2 uv : TEXCOORD0;
//
// };
//
// struct v2f
// {
// 	float4 pos : SV_POSITION;
// 	float4 vertex : TEXCOORD0;
// 	float2 uv : TEXCOORD1;
// 	float4 TtoW0 :TEXCOORD2;
// 	float4 TtoW1 :TEXCOORD3;
// 	float4 TtoW2 :TEXCOORD4;
// 	#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
// 	float4 shadowCoord              : TEXCOORD5;
// 	#endif
// 	#if defined(VERTEXLIGHT_ON)
// 	float3 vertexLightColor : TEXCOORD6;
// 	#endif
// };

#define self_unity_ColorSpaceDielectricSpec half4(0.04, 0.04, 0.04, 1.0 - 0.04)
//common vertex shader
// v2f DefaultVS(appdata v)
// {
// 	v2f o;
// 	VertexPositionInputs vertexInput = GetVertexPositionInputs(v.vertex.xyz);
// 	o.pos = vertexInput.positionCS;
// 	o.vertex = float4(vertexInput.positionWS,1);
// 	o.uv = v.uv;
// 	VertexNormalInputs normalInput = GetVertexNormalInputs(v.normal, v.tangent);
// 	float3 worldPos = vertexInput.positionWS;
// 	half3 worldNormal = normalInput.normalWS;
// 	half3 worldTangent = normalInput.tangentWS.xyz;
// 	half3 worldBinormal = cross(worldNormal, worldTangent) * v.tangent.w;
// 	o.TtoW0 = float4(worldTangent.x, worldBinormal.x, worldNormal.x, worldPos.x);
// 	o.TtoW1 = float4(worldTangent.y, worldBinormal.y, worldNormal.y, worldPos.y);
// 	o.TtoW2 = float4(worldTangent.z, worldBinormal.z, worldNormal.z, worldPos.z);
// 	#if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
// 	o.shadowCoord = GetShadowCoord(v);
// 	#endif
// 	return o;
// }


//cloth
float distributionCloth(float roughness, float NoH) {
    float invAlpha  = 1.0 / roughness;
    float cos2h = NoH * NoH;
    float sin2h = max(1.0 - cos2h, 0.0078125); // 2^(-14/2), so sin2h^2 > 0 in fp16
    return (2.0 + invAlpha) * pow(sin2h, invAlpha * 0.5) / (2.0 * 3.1415926535);
}
float visibilityCloth(float NoV, float NoL) {
	 return min((1.0 / (3.5 * (NoL + NoV - NoL * NoV))),65504.0);
}
float Fd_Lambert() {
    return 1.0 / 3.1415926535;
}
//half3 F_Schlick(half3 f0, float f90, float VoH) {
//    // Schlick 1994, "An Inexpensive BRDF Model for Physically-Based Rendering"
//    return f0 + (f90 - f0) * pow5(1.0 - VoH);
//}

//half3 F_Schlick(half3 f0, float VoH) {
//    float f = pow(1.0 - VoH, 5.0);
//    return f + f0 * (1.0 - f);
//}
float F_Schlick(half3 f0, float f90, float VoH) {
    // Schlick 1994, "An Inexpensive BRDF Model for Physically-Based Rendering"
    //return f0 + (f90 - f0) * pow5(1.0 - VoH);
	return f0.r + (f90 - f0.r) * pow(1.0 - VoH, 5.0);
}
float Fd_Burley(float roughness, float NoV, float NoL, float LoH) {
    // Burley 2012, "Physically-Based Shading at Disney"
    float f90 = 0.5 + 2.0 * roughness * LoH * LoH;
	//float f90 = saturate(dot(f0, half3(50.0 * 0.33,50.0 * 0.33,50.0 * 0.33)));
    float lightScatter = F_Schlick(1.0, f90, NoL);
    float viewScatter  = F_Schlick(1.0, f90, NoV);
	//return (1-lightScatter * viewScatter) / 3.1415926535;
    return lightScatter * viewScatter * (1.0 / 3.1415926535);
}
float sq(float x) {
    return x * x;
}
float SchlickFresnela(float i){
		float x = clamp(1.0-i, 0.0, 1.0);
		float x2 = x*x;
		return x2*x2*x;
}
float3 FresnelLerp (float3 x, float3 y, float d)
{
	float t = SchlickFresnela(d);
	return lerp (x, y, t);
}
//float ClothDif(half3 v, half3 h, half3 l, half3 f, half3 n, float w,float dif,float VoH){
//    float f90 = saturate(dot(f0, half3(50.0 * 0.33,50.0 * 0.33,50.0 * 0.33)));
//	return dif/3.1415*(1-F_Schlick(1.0, f90, VoH))*(n*l+w/(1+w))*(n*l);
//}
float ClothDif(float dif,float VoH){
	half3 f0 = half3(0.04,0.04,0.04);
    float f90 = saturate(dot(f0, half3(50.0 * 0.33,50.0 * 0.33,50.0 * 0.33)));
	
	return (dif)*(1-F_Schlick(1.0, f90, VoH));
}
// Energy conserving wrap diffuse term, does *not* include the divide by pi
float Fd_Wrap(float NoL, float w) {
    return saturate((NoL + w) / sq(1.0 + w));
}
//shadowfun
float SchlickGeometricShadowingFunction (float NdotL, float NdotV, float roughness)
{
    float roughnessSqr = roughness*roughness;
 
 
	float SmithL = (NdotL)/(NdotL * (1-roughnessSqr) + roughnessSqr);
	float SmithV = (NdotV)/(NdotV * (1-roughnessSqr) + roughnessSqr);
 
 
	return (SmithL * SmithV); 
}
//commen direct specular color
float BeckmannNormalDistribution(float roughness, float NdotH)
{
  float roughnessSqr = roughness*roughness;
  float NdotHSqr = NdotH*NdotH;
  return max(0.000001,(1.0 / (3.1415926535*roughnessSqr*NdotHSqr*NdotHSqr)) * 
         exp((NdotHSqr-1)/(roughnessSqr*NdotHSqr)));
}
float GGXNormalDistribution(float roughness, float NdotH)
{
  float roughnessSqr = roughness*roughness;
  float NdotHSqr = NdotH*NdotH;
  float TanNdotHSqr = (1-NdotHSqr)/NdotHSqr;
  return (1.0/3.1415926535) * sqrt(roughness/(NdotHSqr * (roughnessSqr + TanNdotHSqr)));
}
half GetSpecularTerm(half r, half nh, half lh)
{
	half r2 = r * r;
	half d = nh * nh * (r2 - 1.h) + 1.00001h;
	half specularTerm = r2 / (max(0.1h, lh * lh) * (r + 0.5h) * (d * d) * 4);
	specularTerm = specularTerm - 1e-4h;
	return clamp(specularTerm, 0.0, 100.0);
}
half GetSpecularTerm_Mid(half r, half nh)
{
	half r2 = r * r;
	half d = nh * nh * (r2 - 1.h) + 1.00001h;
	half specularTerm = r2 / (3.1415926535*d*d);
	return clamp(specularTerm, 0.0, 100.0);
}

half GetSpecularTerm_Low(half r, half nh)
{
	half r2 = r * r;
	half d = nh * nh * (r2 - 1.h) + 1.00001h;
	half specularTerm = r2 / (3.1415926535*d*d);
	return clamp(specularTerm, 0.0, 100.0);
}

//OrenNayar direct specular color
half GetONSpecularTerm(half r, half nh, half lh, half nv)
{

	half d = nh * nh * (r - 1.h) + 1.00001h;
	half specularTerm = (nv*nv*0.34 + r) / (max(0.1h, lh * lh) * (r + 0.5h) * (d * d) * 4);
	specularTerm = specularTerm - 1e-4h;
	return clamp(specularTerm, 0.0, 100.0);
}

//indirect diffuse color
half3 SH(half4 n)
{
	float4 approx = c0 * 0.2821 + c1 * 0.4886*n.z + c2 * 0.4886*n.y + c3 * 0.4886*n.x + c4 * 1.0925*n.x*n.z + c5 * 1.0925*n.z*n.y + c6 * 0.3979*(2 * n.y*n.y - n.x*n.x - n.z*n.z) + c7 * 1.0925*n.y*n.x + c8 * 0.54625*(n.x*n.x - n.z*n.z);
	return approx.xyz;
}

//common fresnel
float SchlickFresnel(float i){
  float x = clamp(1.0-i, 0.0, 1.0);
  float x2 = x*x;
 return x2*x2*x;
}
float SchlickIORFresnelFunction(float ior ,float LdotH){
  float f0 = pow(ior-1,2)/pow(ior+1, 2);
  return f0 + (1-f0) * SchlickFresnel(LdotH);
}

float SphericalGaussianFresnelFunction(float LdotH,float SpecularColor ,float FresnelFactor)
{
  float power = ((-5.55473 * LdotH) - 6.98316) * LdotH;
  return SpecularColor + (1 - SpecularColor) * pow(2,power * FresnelFactor);
}
half3 GetFresnel(half3 fc0, half3 fc90, half cosA , float FresnelFactor)
{
	half t = (1 - cosA);
	t *= t;
	t *= t;
	return lerp(fc0, fc90, t*FresnelFactor*_FresnelColor);
}

//OrenNayar fresnel
half3 GetOrenNayarFresnel(half3 fc0, half3 fc90, half cosA, half roughness)
{
	half t = (1 - cosA);
	t *= t;
	t *= 4 * roughness;
	//t = clamp(t*2, 0, 1.0);
	return lerp(fc0, fc90, t);
}

//Indirect reflection color
half4 GetIndirectSpec(half perceptualRoughness, half3 reflUVW)
{
	half mip = (perceptualRoughness * (1.7 - 0.7 * perceptualRoughness)) * 8;
	half4 R = half4(reflUVW, mip);
	half4 rgbm = SAMPLE_TEXTURECUBE_LOD(_EnvTex,sampler_EnvTex, R.xyz,mip);
	
	return rgbm;
}

half4 GetIndirectSpec_Mid(half perceptualRoughness, half3 reflUVW)
{
	half4 rgbm = SAMPLE_TEXTURECUBE(_EnvTex,sampler_EnvTex, reflUVW);
	half3 reflow = SH(half4(reflUVW, 1));
	//float r=(1-perceptualRoughness*0.66)
	rgbm = lerp(rgbm, half4(reflow,rgbm.a),clamp(perceptualRoughness,0,1));// *rgbm.a;

	return rgbm;
}

//power(x,5)
float P5(float a)
{
	float a2 = a * a;
	float a4 = a2 * a2;
	return a4 * a;
}
//disney diffuse
half KPDisneyDiffuse(half NdotV, half NdotL, half LdotH, half perceptualRoughness)
{
	half fd90 = 0.5 + 2 * LdotH * LdotH * perceptualRoughness;
	half lightScatter = (1 + (fd90 - 1) * P5(1 - NdotL));
	half viewScatter = (1 + (fd90 - 1) * P5(1 - NdotV));

	return lightScatter * viewScatter;
}
half KPDiffuse_Mid(half NdotV, half NdotL,half roughness)
{
	float Gs =max( NdotV * NdotL,(NdotV+NdotL)/2);
	//Gs = NdotV + NdotL;

	return Gs;
}

//subsurface scater
half3 GetSSSColor(half ndl, Texture2D sssTex,SamplerState sssSampler, half factor, half3 worldNormal, half3 worldPos)
{
	//BRDF Tex
	half2 sssUV;
	sssUV.x = ndl * 0.5 + 0.5;
	sssUV.y = factor;// saturate(_CurveFactor * (length(fwidth(worldNormal)) / length(fwidth(worldPos)))); //factor;

	half3 sssColor = SAMPLE_TEXTURE2D(sssTex, sssSampler,sssUV).xyz;
	return sssColor;
}
half3 GetSSSColor2(half ndl, Texture2D sssTex,SamplerState sssSampler, half factor,half3 wnormal,half3 halfVec,half skinGloss,half speins)
{
	//BRDF Tex
	half2 sssUV;
	//sssUV.x = ndl * 0.3 + 0.7;
	sssUV.x  = (ndl*0.4+0.6)*0.76;
	sssUV.y =  factor;//curvature;
	half specBase = max(0, dot(wnormal, halfVec));
	half spec = pow (specBase, skinGloss * 128.0) * speins;//gloss�߹ⷴ���е�ǿ��ϵ��
	half3 sssColor = SAMPLE_TEXTURE2D(sssTex,sssSampler, sssUV).xyz+spec;
	return sssColor;
}

// 球面高斯SSS 
// https://zhuanlan.zhihu.com/p/139836594
struct FSphericalGausian
{
	half3 Axis;
	half3 Sharpness;
	//half3 Amplitude;
};

half3 DotCosineLobe(FSphericalGausian SG, half3 normalWS)
{
	half muDotN = dot(SG.Axis, normalWS);
	half c0 = 0.36, c1 = 0.25 / c0;

	half3 eml = exp(-SG.Sharpness);
	half3 em2l = eml * eml;
	half3 rl = rcp(SG.Sharpness);

	half3 scale = 1 + 2 * em2l - rl;
	half3 bias = (eml - em2l) * rl - em2l;

	half3 x = sqrt(1 - scale);
	half3 x0 = c0 * muDotN;
	half3 x1 = c1 * x;

	half3 n = x0 + x1;
	half3 y = (abs(x0) <= x1) ? n * n / x : saturate(muDotN);

	return scale * y + bias;
}
FSphericalGausian MakeNormalizedSG(half3 lightDirWS, half3 sharpness)
{
	FSphericalGausian SG;
	SG.Axis = lightDirWS;
	SG.Sharpness = sharpness;
	//SG.Amplitude = SG.Sharpness / (TWO_PI * (1 - exp(-2 * SG.Sharpness)));
	return SG;
}
half3 SGDiffuseLighting(half3 normalWS, half3 lightDirWS, half3 SSSColor, half3 halfVec, half skinGloss, half speins)
{
	FSphericalGausian rgbKernel = MakeNormalizedSG(lightDirWS, rcp(max(SSSColor, 0.001)));
	half3 diffuse = DotCosineLobe(rgbKernel, normalWS);
	
	half specBase = max(0, dot(normalWS, halfVec));
	half spec = pow (specBase, skinGloss * 128.0) * speins;//gloss�߹ⷴ���е�ǿ��ϵ��
	
	return diffuse + spec;
}
//RimColor
half3 RimColor(half3 lightDirWS, half3 normalWS, half3 viewDirWS, half4 rimColor)
{
	half3 backLightDir = lightDirWS; // * half3(1, 0.5, 1);
	half NdotV = abs(dot(normalWS, viewDirWS));
	half NdotBL = dot(normalWS, backLightDir) * 0.5 + 0.5;
	half2 range = PositivePow(half2(1 - NdotV, NdotBL), rimColor.a);

	return range.yyy * range.xxx * rimColor.rgb;
}
//Rotate Martix
float3 rotateVectorAboutX(float angle, float3 vec)
{
	angle = radians(angle);
	float3x3 rotationMatrix = { float3(1.0,0.0,0.0),
							  float3(0.0,cos(angle),-sin(angle)),
							  float3(0.0,sin(angle),cos(angle)) };
	return mul(vec, rotationMatrix);
}
float3 rotateVectorAboutY(float angle, float3 vec)
{
	angle = radians(angle);
	float3x3 rotationMatrix = { float3(cos(angle),0.0,sin(angle)),
							  float3(0.0,1.0,0.0),
							  float3(-sin(angle),0.0,cos(angle)) };
	return mul(vec, rotationMatrix);
}
float3 rotateVectorAboutZ(float angle, float3 vec)
{
	angle = radians(angle);
	float3x3 rotationMatrix = { float3(cos(angle),0.0,sin(angle)),float3(0.0,1.0,0.0),float3(-sin(angle),0.0,cos(angle)) };
	return mul(vec, rotationMatrix);
}

float3x3 rotateVectorAboutVectorMatrix(float angle, float3 axis)
{
	angle = radians(angle);
	float cosa = cos(angle);
	float sina = sin(angle);
	float xy = axis.x*axis.y;
	float xz = axis.x*axis.z;
	float x = axis.x;
	float y = axis.y;
	float z = axis.z;
	float3x3 rotationMatrix = {cosa+(1-cosa)*x*x,(1-cosa)*xy-z*sina,(1-cosa)*x*z+y*sina,
								(1-cosa)*x*y+z*sina,cosa+(1-cosa)*y*y,(1-cosa)*y*z-x*sina,
								(1-cosa)*x*z-y*sina,(1-cosa)*y*z+x*sina,cosa+(1-cosa)*z*z};
	return rotationMatrix;
}

//OrenNayar diffuse
half OrenNayarDiffuse(half3 light, half3 view, half3 norm, half roughness)
{
	half VdotN = dot(view, norm);
	half LdotN = dot(light, norm);
	half cos_theta_i = LdotN;
	half theta_r = acos(VdotN);
	half theta_i = acos(cos_theta_i);
	half cos_phi_diff = dot(normalize(view - norm * VdotN), normalize(light - norm * LdotN));
	half alpha = max(theta_i, theta_r);
	half beta = min(theta_i, theta_r);
	half sigma2 = roughness * roughness;
	half A = 1.0 - 0.5 * sigma2 / (sigma2 + 0.33);
	half B = 0.45 * sigma2 / (sigma2 + 0.09);
	return saturate(cos_theta_i) *(A + (B * saturate(cos_phi_diff) * sin(alpha) * tan(beta)));
}

//anisotropic ndf

float WardAnisotropicNormalDistribution(float anisotropic, float _Glossiness, float NdotL, float NdotV, float NdotH, float HdotX, float HdotY)
{	
	float aspect = pow(1.0 - anisotropic * 0.9, 2);
	float X = max(.001, ((1.0 - _Glossiness)*(1.0 - _Glossiness)) / aspect) * 5;
	float Y = max(.001, ((1.0 - _Glossiness)*(1.0 - _Glossiness)) * aspect) * 5;
	float exponent = -2 * (((HdotX / X)*(HdotX / X)) + ((HdotY / Y)*(HdotY / Y))) / (1 + (NdotH));
	float Distribution = (1 * (max(0.0, sqrt(NdotL * NdotV))));
	Distribution *= exp(exponent);
	Distribution = saturate(Distribution);
	return Distribution;
}

float AnisotropicNormalDistribution_Mid(float anisotropic, float  _Glossiness,  float HdotX, float HdotY)
{
	float aspect =sqrt( 1.0 - 0.9 * anisotropic);
	float  _GlossinessSqr = _Glossiness * _Glossiness;
	float ax = _GlossinessSqr / aspect;
	float ay = _GlossinessSqr * aspect;
	float d = HdotX * HdotX / (ax*ax) + HdotY * HdotY / (ay*ax) ;
	return clamp(0.01 / (3.1415926535 * ax * ay * d * d),0,1);
}
float AnisotropicNormalDistribution_Low(float anisotropic, float  _Glossiness, float HdotX, float HdotY)
{
	float aspect = 1.0 - anisotropic;
	float ax = _Glossiness / aspect;
	float ay = _Glossiness * aspect;
	float d = HdotX * HdotX / (ax)+HdotY * HdotY / (ay);
	return clamp(0.01 / (3.1415926535 * ax * ay * d ), 0, 1);
}
//ACES ToneMapping
float3 ACESToneMapping(float3 color, float adapted_lum)
{
	const float A = 2.51f;
	const float B = 0.03f;
	const float C = 2.43f;
	const float D = 0.59f;
	const float E = 0.14f;

	color *= adapted_lum;
	return (color * (A * color + B)) / (color * (C * color + D) + E);
}

//back color

half3 CalcRimBackColor(float3 lightDir,float3 viewDir,float3 worldNormal ,float FresnelFactor)
{
	float ndv = dot(worldNormal.xyz, viewDir.xyz);
	ndv = (-ndv) + 1.0;
	ndv = clamp(ndv, 0.0, 1.0);

	#if defined(_CUSTOM_SH)
	float3 backDir = _CustomSHRimBackPos.xyz;
	float3 backColor = _BackColor.rgb*_BackIntensity;
	#else
	float3 backDir = normalize(_BackPos );
	float3 backColor = _BackColor.rgb*_BackIntensity;
	#endif
	half NdHb = clamp(dot(worldNormal, backDir),0,1);

	float rim = pow(ndv,max(1,FresnelFactor));

	return saturate( NdHb*rim*backColor);
}

half3 CalcFinalBackColor(float3 halfDir, float3 worldPos, float3 worldNormal, float roughness)
{
	float3 backDir = normalize(_BackPos );
	float3 backColor = _BackColor.rgb*_BackIntensity;

	half NdHb = saturate(dot(worldNormal, backDir));
	half LdHb = saturate(dot(backDir, halfDir));
	// half NdLb = saturate(dot(worldNormal, backDir));

	half3 specularTerm_Back = GetSpecularTerm(roughness, NdHb, LdHb);
	return (specularTerm_Back * backColor * NdHb);
}
half3 CalcFinalBackColor_Mid(float3 worldPos, float3 worldNormal,float3 worldView)
{
	float3 backDir = normalize(_BackPos - worldPos);
	float3 backColor = _BackColor.rgb*_BackIntensity;

	half2 NdHV = half2(saturate(dot(worldNormal, backDir)), 1 - saturate(dot(worldNormal, worldView)));
	NdHV *= NdHV;
	NdHV *= NdHV;
	half3 specularTerm_Back = 8*NdHV.x*NdHV.y* backColor;
	return specularTerm_Back;
}
half3 CalcFinalBackColor_Low(float3 worldPos, float3 worldNormal, float3 worldView)
{
	float3 backDir = normalize(_BackPos - worldPos);
	float3 backColor = _BackColor.rgb*_BackIntensity;
	half term = saturate(dot(worldNormal, backDir))* (1 - saturate(dot(worldNormal, worldView)));
	return term * backColor;
}

half Uncharted2Cloth(float3 normal, float3 view, float rimScale, float innerScale,float rimExp, float innerExp)
{
	half VdN = saturate(dot(normal,view));
	half rim = saturate(rimScale*pow(VdN,rimExp));
	half inner = saturate(innerScale*pow((1-VdN),innerExp));
	//return inner;
	return inner+rim;
}

half3 Uncharted4loth(float3 sColor,float NoL, float w)
{
	half wrap = saturate(Fd_Wrap(NoL,w));
	half3 color = sColor+ max(NoL,0);
	return color*wrap;
}

// half3 Shade2VertexLights (float3 worldPos, float3 worldNormal)
// {
// 	// float3 lightColor = Shade4PointLights(unity_4LightPosX0, 
// 	// 											unity_4LightPosY0, unity_4LightPosZ0,
// 	// 											unity_LightColor[0].rgb, unity_LightColor[1].rgb,
// 	// 											unity_LightColor[2].rgb, unity_LightColor[3].rgb,
// 	// 											unity_4LightAtten0, worldPos, worldNormal);
//
// 	float3 lightColor = VertexLighting(worldPos,worldNormal);
// 	return lightColor;
// }


#endif //SH_CGINC_INCLUDED