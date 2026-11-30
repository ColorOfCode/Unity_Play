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
// One normalized width for each v3 band: 0 = very thin, 1 = broad.
// A shared Gaussian profile keeps all three width sliders consistent.
float HsinHairWidthLobe(float signedTH,float bandWidth)
{
 float w=saturate(bandWidth);
 float sigma=max(lerp(0.001,0.6,w*w),fwidth(signedTH)*0.45);
 return exp(-0.5*signedTH*signedTH/(sigma*sigma));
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
 #if !defined(HSIN_BANGS_HIGHLIGHT_V3)
 float castLit=smoothstep(0.6,0.98,HsinCharacterShadowAttenuation(light.shadowAttenuation,localShadow));
 #endif
 #if defined(HSIN_BANGS_HIGHLIGHT_V3)
 // A view-centred azimuth envelope for all three bands. Use the radial sphere,
 // not the strand/detail normal, so the gradient stays smooth across cards.
 float3 viewHorizontal=ctx.V-up*dot(ctx.V,up);
 // Shape offsets must not displace the view-following envelope off the head.
 float3 envelopeCenter=scale>0?_HairHeadOriginWS.xyz:TransformObjectToWorld(_BoundsMin.xyz+_BoundsSize.xyz*0.5);
 float3 envelopeRadial=ctx.posWS-envelopeCenter;
 float3 radialHorizontal=envelopeRadial-up*dot(envelopeRadial,up);
 float3 viewAzimuth=dot(viewHorizontal,viewHorizontal)>1e-8
     ? HSSafeNormalize(viewHorizontal):HSSafeNormalize(_HeadForward.xyz);
 float3 bandAzimuth=dot(radialHorizontal,radialHorizontal)>1e-8
     ? HSSafeNormalize(radialHorizontal):viewAzimuth;
 float alignment=saturate(0.5+0.5*dot(bandAzimuth,viewAzimuth));
 float falloffPower=exp2(5.0*saturate(_HairBandViewFalloff))-1.0;
 float bandFalloff=pow(max(alignment,1e-6),falloffPower);
 // The added layer is deliberately independent of toon/material shadow
 // masks, cast shadows and diffuse-facing tests, as requested for Bangs.
 float visibility=bandFalloff*light.distanceAttenuation
     *step(1e-4,max(light.color.r,max(light.color.g,light.color.b)));
 #else
 float3 diffuseNormal=HSSafeNormalize(lerp(ctx.geoN,detailNormalWS,_HairDiffuseNormalInfluence));
 float facing=smoothstep(0.0,0.15,dot(diffuseNormal,light.direction));
 float mask=smoothstep(_HairHighlightMaskThreshold,
     min(1.0,_HairHighlightMaskThreshold+max(_HairHighlightMaskSoftness,0.001)),materialLitMask);
 float visibility=mask*castLit*facing*light.distanceAttenuation*step(1e-4,max(light.color.r,max(light.color.g,light.color.b)));
 #endif
 #if defined(HSIN_BANGS_HIGHLIGHT_V3)
 // The added Bangs bands are view-locked, not a physical L+V reflection.
 // Using L+V here would pull the band's peak away from its view envelope.
 float bandTH=dot(tangent,HSSafeNormalize(ctx.V));
 float signedTH=bandTH+_HairHighlightShift+strandShift;
 #else
 float3 halfVector=HSSafeNormalize(light.direction+ctx.V);
 float signedTH=dot(tangent,halfVector)+_HairHighlightShift+strandShift;
 #endif
 #if defined(HSIN_BANGS_HIGHLIGHT_V3)
 float primary=HsinHairWidthLobe(signedTH,_HairHighlightWidth);
 float secondary=HsinHairWidthLobe(signedTH+_HairSecondaryOffset,_HairSecondaryWidth);
 #else
 float primary=HsinHairLobe(signedTH,_HairHighlightSharpness);
 float secondary=HsinHairLobe(signedTH+0.18,max(0.0,_HairHighlightSharpness-2.0/14.0));
 #endif
 float lobe=saturate(primary+secondary*_HairSecondaryStrength)*visibility;
 #if defined(HSIN_BANGS_HIGHLIGHT_V3)
 float underTH=bandTH+_HairHighlightShift+_HairUndercoatOffset+strandShift*0.35;
 #else
 float underTH=dot(tangent,halfVector)+_HairHighlightShift+_HairUndercoatOffset+strandShift*0.35;
 #endif
 #if defined(HSIN_BANGS_HIGHLIGHT_V3)
 float undercoat=HsinHairWidthLobe(underTH,_HairUndercoatWidth)*visibility;
 #else
 float upper=lerp(0.004,0.6,_HairUndercoatUpperWidth*_HairUndercoatUpperWidth);
 float lower=lerp(0.004,0.6,_HairUndercoatLowerWidth*_HairUndercoatLowerWidth);
 float underWidth=underTH<0?upper:lower;
 underWidth=max(underWidth,fwidth(underTH)*0.45);
 float undercoat=exp(-0.5*underTH*underTH/(underWidth*underWidth))*visibility;
 #endif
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
