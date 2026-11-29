#ifndef HSIN_HAIR_SHADING_INCLUDED
#define HSIN_HAIR_SHADING_INCLUDED
// Blender's image-node Cubic interpolation uses a cubic B-spline. Four
// bilinear samples reproduce the 4x4 kernel without blurring the color map.
float4 HsinHairCubicNormal(TEXTURE2D_PARAM(tex,smp),float2 uv,float4 texelSize)
{
 float2 p=uv*texelSize.zw-0.5,base=floor(p),f=frac(p),f2=f*f,f3=f2*f;
 float2 w0=(1.0-3.0*f+3.0*f2-f3)/6.0;
 float2 w1=(4.0-6.0*f2+3.0*f3)/6.0;
 float2 w2=(1.0+3.0*f+3.0*f2-3.0*f3)/6.0;
 float2 w3=f3/6.0,g0=w0+w1,g1=w2+w3;
 float2 a=(base-0.5+w1/g0)*texelSize.xy,b=(base+1.5+w3/g1)*texelSize.xy;
 float2 dx=ddx(uv),dy=ddy(uv);
 float4 q00=SAMPLE_TEXTURE2D_GRAD(tex,smp,a,dx,dy);
 float4 q10=SAMPLE_TEXTURE2D_GRAD(tex,smp,float2(b.x,a.y),dx,dy);
 float4 q01=SAMPLE_TEXTURE2D_GRAD(tex,smp,float2(a.x,b.y),dx,dy);
 float4 q11=SAMPLE_TEXTURE2D_GRAD(tex,smp,b,dx,dy);
 return lerp(lerp(q00,q10,g1.x),lerp(q01,q11,g1.x),g1.y);
}
// Box-integrated linear ramp. Softens only the lighting mask, leaving the
// painted black tips and strand texture sharp. Derivatives prevent aliasing.
float HsinHairFilteredStep(float x,float a,float b,float softness)
{
 float w=max(softness,max(fwidth(x)*0.5,1e-5));
 float span=max(b-a,1e-6),lo=x-w,hi=x+w;
 float u0=clamp(lo-a,0.0,span),u1=clamp(hi-a,0.0,span);
 float area=(u1*u1-u0*u0)/(2.0*span)+max(hi-b,0.0)-max(lo-b,0.0);
 return saturate(area/(2.0*w));
}
float4 HsinHairShadeRamp(float x,float3 stops,float4 a,float4 b,float4 c)
{
 float first=HsinHairFilteredStep(x,stops.x,stops.y,_HairShadowSoftness);
 float second=HsinHairFilteredStep(x,stops.y,stops.z,_HairShadowSoftness);
 return a+(b-a)*first+(c-b)*second;
}
#endif
