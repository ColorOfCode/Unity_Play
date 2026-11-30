#ifndef HSIN_BODY_FILTERING_INCLUDED
#define HSIN_BODY_FILTERING_INCLUDED
// Analytic box filtering of a linear ramp. Artist softness is in ramp-input
// units; the derivative floor integrates at least one pixel at any distance.
float HsinSkinRamp(float x,float a,float b,float softness){
 float w=max(softness,max(fwidth(x)*0.5,1e-6));
 float span=max(b-a,1e-7),lo=x-w,hi=x+w;
 float u0=clamp(lo-a,0.0,span),u1=clamp(hi-a,0.0,span);
 float area=(u1*u1-u0*u0)/(2.0*span)+max(hi-b,0.0)-max(lo-b,0.0);
 return saturate(area/(2.0*w));
}
float HsinSkinShadowMask(float x){return 1.0-HsinSkinRamp(x,.436363697,.454546452,_SkinShadowSoftness);}
float3 HsinSkinShadowColor(float x){
 float3 a=float3(.600000024,.336122721,.330000013),b=float3(1,.772893310,.795292318);
 return a+(b-a)*HsinSkinRamp(x,.354545146,.429545283,_SkinShadowSoftness)
     +(1.0-b)*HsinSkinRamp(x,.429545283,.431818336,_SkinShadowSoftness);
}
float HsinSkinRim(float fresnel){return HsinSkinRamp(fresnel,.381818771,.409090966,_SkinRimSoftness)*_SkinRimStrength;}
float HsinSkinHighlight(float x){return HsinSkinRamp(x,.0175,.417499989,0);}

float HsinSkinCellHash(int3 p){
 uint3 q=asuint(p);uint h=q.x*1597334677u^q.y*3812015801u^q.z*2798796415u;
 h=(h^(h>>16))*2246822519u;h=(h^(h>>13))*3266489917u;h^=h>>16;
 return float(h&0x00ffffffu)*(1.0/16777215.0);
}
// Object-locked noise with an analytic 3D gradient. Do not differentiate a
// pixel-sampled procedural height or its distance fade with ddx/ddy.
float HsinSkinNoiseGradient(float3 p,out float3 gradient){
 int3 c=(int3)floor(p);float3 f=frac(p),u=f*f*f*(f*(f*6.0-15.0)+10.0);
 float3 du=30.0*f*f*(f-1.0)*(f-1.0);
 float a=HsinSkinCellHash(c),b=HsinSkinCellHash(c+int3(1,0,0));
 float d=HsinSkinCellHash(c+int3(0,1,0)),e=HsinSkinCellHash(c+int3(1,1,0));
 float g=HsinSkinCellHash(c+int3(0,0,1)),h=HsinSkinCellHash(c+int3(1,0,1));
 float j=HsinSkinCellHash(c+int3(0,1,1)),k=HsinSkinCellHash(c+int3(1,1,1));
 float x0=lerp(a,b,u.x),x1=lerp(d,e,u.x),x2=lerp(g,h,u.x),x3=lerp(j,k,u.x);
 float y0=lerp(x0,x1,u.y),y1=lerp(x2,x3,u.y);
 gradient=float3(lerp(lerp(b-a,e-d,u.y),lerp(h-g,k-j,u.y),u.z)*du.x,
     lerp(x1-x0,x3-x2,u.z)*du.y,(y1-y0)*du.z);
 return lerp(y0,y1,u.z);
}
// Match the source image nodes' cubic B-spline interpolation. Evaluate the
// kernel in each mip's texel grid, then blend levels explicitly: the imported
// textures use bilinear filtering and otherwise switch mips abruptly.
float4 HsinSkinCubicLevel(TEXTURE2D_PARAM(tex,smp),float2 uv,float4 texelSize,float lod){
 float2 size=max(floor(texelSize.zw*exp2(-lod)),float2(1,1));
 float2 p=uv*size-.5,cell=floor(p),f=frac(p),f2=f*f,f3=f2*f;
 float2 w0=(1-3*f+3*f2-f3)/6,w1=(4-6*f2+3*f3)/6;
 float2 w2=(1+3*f+3*f2-3*f3)/6,w3=f3/6,g0=w0+w1,g1=w2+w3;
 float2 a=(cell-.5+w1/g0)/size,b=(cell+1.5+w3/g1)/size;
 float4 q00=SAMPLE_TEXTURE2D_LOD(tex,smp,a,lod);
 float4 q10=SAMPLE_TEXTURE2D_LOD(tex,smp,float2(b.x,a.y),lod);
 float4 q01=SAMPLE_TEXTURE2D_LOD(tex,smp,float2(a.x,b.y),lod);
 float4 q11=SAMPLE_TEXTURE2D_LOD(tex,smp,b,lod);
 return lerp(lerp(q00,q10,g1.x),lerp(q01,q11,g1.x),g1.y);
}
float4 HsinSkinCubicLod(TEXTURE2D_PARAM(tex,smp),float2 uv,float4 texelSize,float lod){
 float level=clamp(lod,0,floor(log2(max(max(texelSize.z,texelSize.w),1.0))));
 float a=floor(level),t=level-a;
 float4 lower=HsinSkinCubicLevel(TEXTURE2D_ARGS(tex,smp),uv,texelSize,a);
 if(t<=0.0001)return lower;
 return lerp(lower,HsinSkinCubicLevel(TEXTURE2D_ARGS(tex,smp),uv,texelSize,a+1),t);
}
float4 HsinSkinCubic(TEXTURE2D_PARAM(tex,smp),float2 uv,float4 texelSize){
 float2 dx=ddx(uv)*texelSize.zw,dy=ddy(uv)*texelSize.zw;
 float lod=max(0.0,.5*log2(max(max(dot(dx,dx),dot(dy,dy)),1e-8)));
 return HsinSkinCubicLod(TEXTURE2D_ARGS(tex,smp),uv,texelSize,lod);
}

float HsinSkinHeight(float2 uv,float lod){
 return dot(HsinSkinCubicLod(TEXTURE2D_ARGS(_DetailMap,sampler_DetailMap),uv,_DetailMap_TexelSize,lod).rgb,
     float3(.2126,.7152,.0722));
}
float3 HsinSkinTextureGradient(float3 p,float3 n,float2 uv){
 float2 dx=ddx(uv),dy=ddy(uv),tx=dx*_DetailMap_TexelSize.zw,ty=dy*_DetailMap_TexelSize.zw;
 float lod=max(0.0,.5*log2(max(max(dot(tx,tx),dot(ty,ty)),1e-8)));
 float2 stepUV=max(_DetailMap_TexelSize.xy*exp2(lod),float2(1e-8,1e-8));
 float2 gradUV=float2(HsinSkinHeight(uv+float2(stepUV.x,0),lod)-HsinSkinHeight(uv-float2(stepUV.x,0),lod),
     HsinSkinHeight(uv+float2(0,stepUV.y),lod)-HsinSkinHeight(uv-float2(0,stepUV.y),lod))/(2.0*stepUV);
 float3 sx=ddx(p),sy=ddy(p),r1=cross(sy,n),r2=cross(n,sx);float det=dot(sx,r1);
 if(abs(det)<1e-16)return 0;
 return (dot(gradUV,dx)*r1+dot(gradUV,dy)*r2)/det;
}
float3 HsinSkinBumpNormal(float3 n,float3 gradient,float strength){
 gradient-=n*dot(n,gradient);
 float3 bumped=SafeNormalize(n-gradient);
 // Blender applies strength after normalizing the full bumped normal.
 return SafeNormalize(lerp(n,bumped,saturate(strength)));
}
float3 HsinSkinDetailNormal(float3 posWS,float3 posOS,float3 n,float2 uv){
 float strength=saturate(_DetailStrength);
 if(strength<=0)return n;
 float3 textureN=HsinSkinBumpNormal(n,HsinSkinTextureGradient(posWS,n,uv),strength);
 float3 extent=max(abs(_BoundsSize.xyz),float3(1e-5,1e-5,1e-5));
 float3 coord=(posOS-_BoundsMin.xyz)/extent*3500.0,gradient;
 float value=HsinSkinNoiseGradient(coord,gradient);
 float footprint=max(length(ddx(coord)),length(ddy(coord)));
 float fade=1.0-smoothstep(.25,.85,footprint);
 float rampWidth=max(.002,footprint*.2);
 gradient*=smoothstep(.125-rampWidth,.125+rampWidth,value)
     *(1.0-smoothstep(.735-rampWidth,.735+rampWidth,value))/.61;
 float3 gradientOS=gradient*3500.0/extent;
 float3 gradientWS=mul(gradientOS,(float3x3)unity_WorldToObject);
 float3 poreN=HsinSkinBumpNormal(n,gradientWS,strength*fade);
 // The source mixes two independent Bump outputs at factor 0.5.
 return SafeNormalize(lerp(textureN,poreN,.5));
}
#endif
