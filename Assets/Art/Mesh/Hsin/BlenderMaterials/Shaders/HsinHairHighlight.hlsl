#ifndef HSIN_HAIR_HIGHLIGHT_INCLUDED
#define HSIN_HAIR_HIGHLIGHT_INCLUDED
float HsinHairLobe(float signedTH,float sharpness)
{
 // 0 = broad (exponent 8), 1 = very narrow (131072). Pixel filtering keeps
 // the narrow end stable instead of turning it into a flickering hard line.
 float exponent=exp2(lerp(3.0,17.0,saturate(sharpness)));
 float width=max(rsqrt(exponent),fwidth(signedTH)*0.45);
 exponent=rcp(max(width*width,1e-8));
 return pow(saturate(1.0-signedTH*signedTH),exponent*0.5);
}
float3 HsinAddHairHighlight(HSContext ctx,float3 color,float3 detailNormalWS,float materialLitMask)
{
 if(_HairHighlightEnabled<0.5)return color;
 if(_HairHighlightStrength<=0.0 && _HairHighlightDebug<0.5)return color;
 float3 up=HSSafeNormalize(cross(_HeadForward.xyz,_HeadRight.xyz));
 float scale=_HairHeadOriginWS.w;
 float3 center=scale>0 ? _HairHeadOriginWS.xyz+scale*(
     _HeadRight.xyz*_HairCenterOffset.x+up*_HairCenterOffset.y+_HeadForward.xyz*_HairCenterOffset.z)
     : TransformObjectToWorld(_BoundsMin.xyz+_BoundsSize.xyz*0.5);
 float3 radial=HSSafeNormalize(ctx.posWS-center);
 float3 n=HSSafeNormalize(lerp(radial,ctx.N,_HairRadialNormalBlend)
     +(detailNormalWS-ctx.N)*_HairDetailNormalStrength);
 float3 tangent=HSSafeNormalize(up-n*dot(up,n));
 // Rectangular strand UV can be selected after the artist supplies it.
 float2 uv=HSUV(ctx,_HairStrandUV).xy;
 float3 noiseCoord=float3(uv*_HairStrandTiling.xy,0.0);
 float noise=(HSNoise(noiseCoord)+0.5*HSNoise(noiseCoord*2.03+17.1))/1.5;
 float filter=1.0-smoothstep(0.7,2.0,length(fwidth(noiseCoord.xy)));
 float strandShift=(noise-0.5)*2.0*_HairStrandNoise*filter;
 Light light=GetMainLight(HSShadowCoord(ctx.posWS));
 float localShadow=ctx.localShadow;
 float castLit=smoothstep(0.6,0.98,HsinCharacterShadowAttenuation(light.shadowAttenuation,localShadow));
 float3 diffuseNormal=HSSafeNormalize(lerp(ctx.geoN,detailNormalWS,_HairDiffuseNormalInfluence));
 float facing=smoothstep(0.0,0.15,dot(diffuseNormal,light.direction));
 float mask=smoothstep(_HairHighlightMaskThreshold,
     min(1.0,_HairHighlightMaskThreshold+max(_HairHighlightMaskSoftness,0.001)),materialLitMask);
 float visibility=mask*castLit*facing*light.distanceAttenuation*step(1e-4,max(light.color.r,max(light.color.g,light.color.b)));
 float3 halfVector=HSSafeNormalize(light.direction+ctx.V);
 float signedTH=dot(tangent,halfVector)+_HairHighlightShift+strandShift;
 float primary=HsinHairLobe(signedTH,_HairHighlightSharpness);
 float secondary=HsinHairLobe(signedTH+0.18,max(0.0,_HairHighlightSharpness-2.0/14.0));
 float lobe=saturate(primary+secondary*_HairSecondaryStrength)*visibility;
 float underTH=dot(tangent,halfVector)+_HairHighlightShift+_HairUndercoatOffset+strandShift*0.35;
 float upper=lerp(0.004,0.6,_HairUndercoatUpperWidth*_HairUndercoatUpperWidth);
 float lower=lerp(0.004,0.6,_HairUndercoatLowerWidth*_HairUndercoatLowerWidth);
 float underWidth=underTH<0?upper:lower;
 underWidth=max(underWidth,fwidth(underTH)*0.45);
 float undercoat=exp(-0.5*underTH*underTH/(underWidth*underWidth))*visibility;
 // Undercoat is applied first; the bright strand lobe is composed above it.
 float3 result=lerp(color,_HairUndercoatColor.rgb,saturate(undercoat*_HairUndercoatStrength));
 float3 lightColor=max(light.color,0);
 float luminance=dot(lightColor,float3(0.2126,0.7152,0.0722));
 float3 energy=lightColor/(1.0+luminance*0.5);
 float3 fringe=lerp(float3(1.0,0.80,1.0),float3(0.79,1.0,0.94),smoothstep(-0.12,0.12,signedTH));
 float3 tint=_HairHighlightColor.rgb*lerp(1.0.xxx,fringe,_HairChromaticTint);
 result+=max(tint-result,0.0)*saturate(lobe*_HairHighlightStrength*energy);
 if(_HairHighlightDebug>4.5)return (noise*visibility).xxx;
 if(_HairHighlightDebug>3.5)return undercoat.xxx;
 if(_HairHighlightDebug>2.5)return localShadow.xxx;
 if(_HairHighlightDebug>1.5)return visibility.xxx;
 if(_HairHighlightDebug>0.5)return tint*lobe;
 return result;
}
#endif
