float4 HSRamp0(float x){return HsinHairShadeRamp(x,float3(_P15.x,_P16.x,_P17.x),_P18,_P19,_P20);}
float4 HSRamp1(float x){float4 c=_P30;c=lerp(c,_P31,saturate((x-_P28.x)/max(_P29.x-_P28.x,1e-7)));return c;}
float4 HSRamp3(float x){float4 c=_P43;c=lerp(c,_P44,saturate((x-_P41.x)/max(_P42.x-_P41.x,1e-7)));return c;}
float4 HSRamp4(float x){float4 c=_P49;c=lerp(c,_P50,saturate((x-_P47.x)/max(_P48.x-_P47.x,1e-7)));return c;}
float4 HSRamp5(float x){float4 c=_P57;c=lerp(c,_P58,saturate((x-_P55.x)/max(_P56.x-_P55.x,1e-7)));return c;}
// Fixed original colour: neutral hue, HSV saturation x1.5, value x6.28,
// brightness 3 and contrast 1.5. A neutral-hue HSV edit is an RGB chroma
// stretch around the maximum component; no RGB->HSV->RGB round trip is needed.
float4 HsinOriginalHighlightColor(float4 source){
 float peak=max(source.r,max(source.g,source.b));
 float low=min(source.r,min(source.g,source.b));
 float chroma=peak-low;
 float saturationScale=min(1.5,peak/max(chroma,1e-10));
 float3 calibrated=(peak-(peak-source.rgb)*saturationScale)*6.28;
 float3 color=lerp(source.rgb,calibrated,_P24.x);
 // Original affine brightness/contrast: a=1+1.5*.01, b=(3-1.5*.5)*.01.
 return float4(max(0,color*1.015+0.0225),source.a);
}
// Specular-only form of HSLighting. The original HDR colour binding keeps its
// colour-space semantics; the removed black diffuse/emission and zero coat /
// transparency do not leave unused lighting work in this path.
float4 HsinOriginalSpecular(HSContext ctx,float rough,float3 normal){
 float3 f0=_HsinOriginalFixedSpecular.rgb;
 Light light=GetMainLight(HSShadowCoord(ctx.posWS),ctx.posWS,half4(1,1,1,1));
 light.shadowAttenuation=HsinCharacterShadowAttenuation(light.shadowAttenuation,ctx.localShadow);
 float3 specular=HSDirectSpec(ctx,light,normal,rough,f0);
 #if defined(_ADDITIONAL_LIGHTS) || defined(_ADDITIONAL_LIGHTS_VERTEX)
 for(uint li=0;li<(uint)GetAdditionalLightsCount();li++){
  Light extra=GetAdditionalLight(li,ctx.posWS,half4(1,1,1,1));
  specular+=HSDirectSpec(ctx,extra,normal,rough,f0);
 }
 #endif
 specular+=GlossyEnvironmentReflection(reflect(-ctx.V,normal),ctx.posWS,rough,ctx.ao)*(f0+(1-f0)*HSPow5(1-saturate(dot(normal,ctx.V))));
 return float4(specular,1);
}
float4 HSGraphHair(HSContext ctx,out float hairLitMask){
float4 n0=float4(0,0,0,0);
float3 n1=HSUV(ctx,_DefaultUV);
float4 n2=SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,(n1).xy);
float4 n3=HSHueSaturation(n2,_P0.x,_P1.x,_P2.x,_P3.x);
float4 n4=HSHueSaturation(n2,_P4.x,_P5.x,_P6.x,_P7.x);
float3 n5=HSUV(ctx,_DefaultUV);
float4 n6=HsinHairCubicNormal(TEXTURE2D_ARGS(_Tex1,sampler_Hsin_linear_repeat),(n5).xy,_Tex1_TexelSize);
float n7=dot(n6,_P10);
float n8=dot(n6,_P11);
float4 n9=float4(n8,n8,n8,1);
float4 n10=float4(lerp(n9.rgb,1-n9.rgb,_P12.x),n9.a);
float n11=dot(n10.rgb,float3(0.2126,0.7152,0.0722));
float4 n12=float4(n7,n11,_P13.x,1);
float3 n13=HSNormalMap(ctx,n12,_P14.x);
float4 n14=HSDiffuse(ctx,_P8,_P9.x,HSSafeNormalize(lerp(ctx.geoN,n13,_HairDiffuseNormalInfluence)));
// Blender Diffuse BSDF includes the Lambert 1/PI normalization.
n14.rgb*=INV_PI;
float4 n15=n14;
float3 n16=HSRGBToHSV(n15.rgb);
float n17=n16.z;
float4 n18=HSRamp0(n17);
float n19=dot(n18.rgb,float3(0.2126,0.7152,0.0722));
float n20=saturate(n19);
hairLitMask=saturate(1.0-n20);
n20*=_HairShadeStrength;
float4 n21=lerp(n3,n4,n20);
float4 n41=n21;
if(_HairOriginalEnabled>.5 && _HairOriginalStrength>0){
float4 n23=HsinOriginalHighlightColor(n2);
// Original HN/HM use fixed UV0; no channel dispatch or identity UV transform.
float2 originalUV=ctx.uv0;
// HM uses Blender Cubic interpolation for all three source mask channels.
float4 n25=HsinHairCubicNormal(TEXTURE2D_ARGS(_Tex2,sampler_Hsin_linear_repeat),originalUV,_Tex2_TexelSize);
float n26=dot(n25,_P27);
float4 n27=HSRamp1(n26);
// White-to-black scalar ramp from HM green (.01 .. .99). Channel dot,
// RGBA ramp interpolation and luminance conversion are no longer needed.
float n30=1.0-saturate((n25.g-0.01)/(0.99-0.01));
n30=saturate(n30*exp2((_HairOriginalWidth-.5)*4.0));
// Reuse the existing cubic HN sample when the base also uses UV0. A different
// base UV still gets an independent UV0 sample, so the two effects stay separate.
float4 originalHN=n6;
if(_DefaultUV>.5)originalHN=HsinHairCubicNormal(TEXTURE2D_ARGS(_Tex1,sampler_Hsin_linear_repeat),originalUV,_Tex1_TexelSize);
float2 normalXY=(float2(originalHN.r,1.0-originalHN.g)*2.0-1.0)*0.75;
float3 originalNormal=normalize(ctx.T*normalXY.x+ctx.B*normalXY.y+ctx.geoN);
float4 n31=HsinOriginalSpecular(ctx,n30,originalNormal);
n31.rgb*=_HairSourceSpecularGain;
float4 n32=n31;
float n33=dot(n32.rgb,float3(0.2126,0.7152,0.0722));
float4 n34=HSRamp3(n33);
float4 n35=HSBlend_MULTIPLY(n27,n34,_P45.x);
float n36=dot(n25,_P46);
float4 n37=HSRamp4(n36);
float4 n38=HSBlend_MULTIPLY(n35,n37,_P51.x);
float n39=dot(n38.rgb,float3(0.2126,0.7152,0.0722));
float n40=saturate(n39);
n41=HSBlend_LIGHTEN(n21,n23,saturate(n40*_HairOriginalStrength));
}
float4 n47=float4(HSLightingTint(n15.rgb,_P52.x),1);
float4 n48=HSBlend_MULTIPLY(n41,n47,_P53.x);
float4 n49=float4(n48.rgb,1);
float3 n50=HSUV(ctx,_DefaultUV);
float4 n51=SAMPLE_TEXTURE2D(_Tex3,sampler_Hsin_linear_repeat,(n50).xy);
float n52=dot(n51,_P54);
float4 n53=HSRamp5(n52);
float n54=dot(n53.rgb,float3(0.2126,0.7152,0.0722));
float opacity=lerp(1.0,lerp(_BangsOpacity,1.0,saturate((n54-.35)/.65)),_BangsOpacityStrength);
float4 n55=lerp(n0,n49,opacity);
return n55;
}


float4 HSGraph(HSContext ctx){float unusedMask;return HSGraphHair(ctx,unusedMask);}
