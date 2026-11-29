float4 HSRamp0(float x){return HsinHairShadeRamp(x,float3(_P15.x,_P16.x,_P17.x),_P18,_P19,_P20);}
float4 HSRamp1(float x){float4 c=_P30;c=lerp(c,_P31,saturate((x-_P28.x)/max(_P29.x-_P28.x,1e-7)));return c;}
float4 HSRamp2(float x){float4 c=_P37;c=lerp(c,_P38,saturate((x-_P35.x)/max(_P36.x-_P35.x,1e-7)));return c;}
float4 HSRamp3(float x){float4 c=_P43;c=lerp(c,_P44,saturate((x-_P41.x)/max(_P42.x-_P41.x,1e-7)));return c;}
float4 HSGraphHair(HSContext ctx,out float hairLitMask){
float3 n0=HSUV(ctx,_DefaultUV);
float4 n1=SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,(n0).xy);
float4 n2=HSHueSaturation(n1,_P0.x,_P1.x,_P2.x,_P3.x);
float4 n3=HSHueSaturation(n1,_P4.x,_P5.x,_P6.x,_P7.x);
float3 n4=HSUV(ctx,_DefaultUV);
float4 n5=HsinHairCubicNormal(TEXTURE2D_ARGS(_Tex1,sampler_Hsin_linear_repeat),(n4).xy,_Tex1_TexelSize);
float n6=dot(n5,_P10);
float n7=dot(n5,_P11);
float4 n8=float4(n7,n7,n7,1);
float4 n9=float4(lerp(n8.rgb,1-n8.rgb,_P12.x),n8.a);
float n10=dot(n9.rgb,float3(0.2126,0.7152,0.0722));
float4 n11=float4(n6,n10,_P13.x,1);
float3 n12=HSNormalMap(ctx,n11,_P14.x);
float4 n13=HSDiffuse(ctx,_P8,_P9.x,HSSafeNormalize(lerp(ctx.geoN,n12,_HairDiffuseNormalInfluence)));
// Blender Diffuse BSDF includes the Lambert 1/PI normalization.
n13.rgb*=INV_PI;
float4 n14=n13;
float3 n15=HSRGBToHSV(n14.rgb);
float n16=n15.z;
float4 n17=HSRamp0(n16);
float n18=dot(n17.rgb,float3(0.2126,0.7152,0.0722));
float n19=saturate(n18);
hairLitMask=saturate(1.0-n19);
n19*=_HairShadeStrength;
float4 n20=lerp(n2,n3,n19);
float4 n21=HSHueSaturation(n1,_P21.x,_P22.x,_P23.x,_P24.x);
float4 n22=HSBrightContrast(n21,_P25.x,_P26.x);
float3 n23=HSUV(ctx,_DefaultUV);
float4 n24=SAMPLE_TEXTURE2D(_Tex2,sampler_Hsin_linear_repeat,(n23).xy);
float n25=dot(n24,_P27);
float4 n26=HSRamp1(n25);
float n27=dot(n24,_P34);
float4 n28=HSRamp2(n27);
float n29=dot(n28.rgb,float3(0.2126,0.7152,0.0722));
float4 n30=HSSpecularSurface(ctx,_P32,_P33,n29,_P39,_P40.x,n12);
n30.rgb*=_HairSourceSpecularGain;
float4 n31=n30;
float n32=dot(n31.rgb,float3(0.2126,0.7152,0.0722));
float4 n33=HSRamp3(n32);
float4 n34=HSBlend_MULTIPLY(n26,n33,_P45.x);
float n35=dot(n34.rgb,float3(0.2126,0.7152,0.0722));
float n36=saturate(n35);
float4 n37=HSBlend_LIGHTEN(n20,n22,n36);
float4 n43=float4(HSLightingTint(n14.rgb,_P46.x),1);
float4 n44=HSBlend_MULTIPLY(n37,n43,_P47.x);
float4 n45=float4(n44.rgb,1);
return n45;
}


float4 HSGraph(HSContext ctx){float unusedMask;return HSGraphHair(ctx,unusedMask);}
