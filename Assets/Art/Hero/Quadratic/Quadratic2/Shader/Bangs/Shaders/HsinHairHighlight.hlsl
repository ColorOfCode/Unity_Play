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
 float sigma=lerp(0.001,0.6,w*w);
 #if defined(HSIN_BANGS_HIGHLIGHT_V3)
 // Approximate pixel integration of the warped Gaussian. Preserve band energy
 // instead of broadening to full brightness as the pixel footprint grows.
 float variance=sigma*sigma+dot(float2(ddx(signedTH),ddy(signedTH)),float2(ddx(signedTH),ddy(signedTH)))/12.0;
 return (sigma*rsqrt(variance))*exp(-0.5*signedTH*signedTH/variance);
 #else
 sigma=max(sigma,fwidth(signedTH)*0.45);
 return exp(-0.5*signedTH*signedTH/(sigma*sigma));
 #endif
}
#if defined(HSIN_BANGS_HIGHLIGHT_V3)
// Read the selected UV's smooth longitudinal direction in the skinned frame.
// This path never reads noise strength, tiling, or the noise UV channel.
float3 HsinHairUVFlow(HSContext ctx,float2 uv,float3 shadingNormal,float3 reference){
 float weight=saturate(_HairUVFlowStrength);
 if(weight<=0)return reference;
 int channel=clamp((int)round(_HairStrandUV),0,4);
 float present=fmod(floor(ctx.hairFlow4.z/exp2((float)channel)),2.0);
 if(ctx.hairFlow4.w<.5||present<.5)return reference;
 float2 coeff=channel==0?ctx.hairFlow01.xy:channel==1?ctx.hairFlow01.zw:
     channel==2?ctx.hairFlow23.xy:channel==3?ctx.hairFlow23.zw:ctx.hairFlow4.xy;
 if(dot(coeff,coeff)<1e-8)return reference;
 // V follows the length of the rectangular UV strip; U runs across it.
 if(_HairUVFlowAxis<.5)coeff=float2(-coeff.y,coeff.x);
 float3 flow=ctx.T*coeff.x+ctx.B*coeff.y;
 flow-=shadingNormal*dot(shadingNormal,flow);
 if(dot(flow,flow)<1e-12)return reference;
 flow=normalize(flow);
 // Anisotropic fibre orientation is an unoriented line. Keep its hemisphere
 // consistent with the existing band offsets even on mirrored UV islands.
 if(dot(flow,reference)<0)flow=-flow;
 return HSSafeNormalize(lerp(reference,flow,weight));
}
#endif
float3 HsinAddHairHighlight(HSContext ctx,float3 color,float3 detailNormalWS,float materialLitMask,float paintedLitMask=1.0)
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
 #if defined(HSIN_BANGS_HIGHLIGHT_V3)
 float2 strandUV=HSUV(ctx,_HairStrandUV).xy;
 tangent=HsinHairUVFlow(ctx,strandUV,n,tangent);
 // Noise has its own coordinate selector and an independent strength.
 float2 uv=HSUV(ctx,_HairNoiseUV).xy;
 #else
 float2 uv=HSUV(ctx,_HairStrandUV).xy;
 #endif
 float3 noiseCoord=float3(uv*_HairStrandTiling.xy,0.0);
 float noise=(HSNoise(noiseCoord)+0.5*HSNoise(noiseCoord*2.03+17.1))/1.5;
 #if defined(HSIN_BANGS_HIGHLIGHT_V3)
 // Strength is a UV-space displacement, independent of zoom/resolution.
 // Pixel filtering belongs to the final lobe, never to the warp amplitude.
 float filter=1.0;
 #else
 float filter=1.0-smoothstep(0.7,2.0,length(fwidth(noiseCoord.xy)));
 #endif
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
 // Combine form/toon shading, painted black tips, scene/local shadows and AO.
 // min avoids multiplying occlusion already present in the toon mask twice.
 float3 diffuseNormal=HSSafeNormalize(lerp(ctx.geoN,detailNormalWS,_HairDiffuseNormalInfluence));
 float facing=smoothstep(-0.05,0.2,dot(diffuseNormal,light.direction));
 float castLit=saturate(HsinCharacterShadowAttenuation(light.shadowAttenuation,localShadow));
 float darkLit=min(min(saturate(materialLitMask),saturate(paintedLitMask)),min(facing,min(castLit,saturate(ctx.ao))));
 float darkVisibility=lerp(1.0,darkLit,saturate(_HairHighlightDarkInfluence));
 float visibility=bandFalloff*darkVisibility*light.distanceAttenuation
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
 #if defined(HSIN_BANGS_HIGHLIGHT_V3)
 if(_HairHighlightDebug>9.5)return saturate(ctx.ao).xxx;
 if(_HairHighlightDebug>8.5)return darkLit.xxx;
 if(_HairHighlightDebug>7.5)return (0.5+strandShift).xxx;
 if(_HairHighlightDebug>5.5)return tangent*.5+.5;
 #endif
 if(_HairHighlightDebug>4.5)return (noise*visibility).xxx;
 if(_HairHighlightDebug>3.5)return undercoat.xxx;
 if(_HairHighlightDebug>2.5)return localShadow.xxx;
 if(_HairHighlightDebug>1.5)return visibility.xxx;
 if(_HairHighlightDebug>0.5)return tint*lobe;
 return result;
}
#endif
