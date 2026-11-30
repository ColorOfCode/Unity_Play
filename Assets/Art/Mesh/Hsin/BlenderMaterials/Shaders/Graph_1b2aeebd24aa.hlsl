// Small symmetric tent kernel in SDF-data space. A linear distance ramp
// retains its isocontour; quantized local irregularities are averaged before
// the threshold, rather than blurring the final lit/shadow colours.
float4 HsinFaceSDFSample(float2 uv){
 float4 centre=SAMPLE_TEXTURE2D(_Tex1,sampler_Hsin_linear_repeat,uv);
 float2 d=_Tex1_TexelSize.xy*_FaceSDFDataSmoothing;
 float4 v=4*centre;
 v+=2*(SAMPLE_TEXTURE2D(_Tex1,sampler_Hsin_linear_repeat,uv+float2(d.x,0))
      +SAMPLE_TEXTURE2D(_Tex1,sampler_Hsin_linear_repeat,uv-float2(d.x,0))
      +SAMPLE_TEXTURE2D(_Tex1,sampler_Hsin_linear_repeat,uv+float2(0,d.y))
      +SAMPLE_TEXTURE2D(_Tex1,sampler_Hsin_linear_repeat,uv-float2(0,d.y)));
 v+=SAMPLE_TEXTURE2D(_Tex1,sampler_Hsin_linear_repeat,uv+d)
    +SAMPLE_TEXTURE2D(_Tex1,sampler_Hsin_linear_repeat,uv-d)
    +SAMPLE_TEXTURE2D(_Tex1,sampler_Hsin_linear_repeat,uv+float2(d.x,-d.y))
    +SAMPLE_TEXTURE2D(_Tex1,sampler_Hsin_linear_repeat,uv+float2(-d.x,d.y));
 return _FaceSDFDataSmoothing>0?v*(1.0/16.0):centre;
}
float4 HSRamp0(float x){float4 c=_P25;c=lerp(c,_P26,saturate((x-_P23.x)/max(_P24.x-_P23.x,1e-7)));return c;}
float4 HSRamp1(float x){float4 c=_P32;c=lerp(c,_P33,saturate((x-_P30.x)/max(_P31.x-_P30.x,1e-7)));return c;}
float4 HSRamp2(float x){float4 c=_P55;c=lerp(c,_P56,step(_P54.x,x));return c;}
float4 HSGraph(HSContext ctx){
float3 n0=HSUV(ctx,_DefaultUV);
float4 n1=SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,(n0).xy);
float4 n2=HSBlend_MULTIPLY(n1,_P0,_P1.x);
float4 n3=HSBlend_MULTIPLY(n1,_P2,_P3.x);
float3 n4=HSUV(ctx,_UV_UV0);
float3 n5=float3(_P7.x,_P8.x,_P9.x);
float4 n6=float4(n5,1);
float3 n7=float3(_P10.x,_P11.x,_P12.x);
float4 n8=float4(n7,1);
float3 n9=ctx.L;
// Source RIGHT is mirrored relative to the imported Unity head.x basis.
float3 n10=-_HeadRight.xyz;
float n11=dot(n9,n10);
// The zero-yaw plane has no meaningful left/right sign. Select a stable branch instead of amplifying transform roundoff.
float n12=float(n11>=_P13.x-1e-5);
float4 n13=lerp(n6,n8,n12);
float3 n14=n13.xyz;
float3 n15=HSMap(n4,_P5.xyz,_P6.xyz,n14,0);
float4 n16=HsinFaceSDFSample((n15).xy);
float n17=dot(n16,_P15);
float4 n18=float4(n17,n17,n17,1);
float n19=dot(n18.rgb,float3(0.2126,0.7152,0.0722));
// Blender SDF FRONT is Face_Pos +Y: backward, opposite Unity face forward.
float3 n20=-_HeadForward.xyz;
float n21=dot(n20,n9);
float n22=(n21*_P16.x+_P17.x);
// Pixel coverage at the SDF isocontour. A hard comparison aliases even
// with MSAA because this boundary lies inside an opaque triangle.
// Keep the original threshold and left/right mapping; filter only its edge.
float sdfDistance=n19-n22;
float sdfWidth=max(fwidth(sdfDistance)*_FaceSDFEdgeAA,1e-7);
float n23=_FaceSDFEdgeAA>0?saturate(.5+sdfDistance/sdfWidth):float(sdfDistance>0);
float4 n24=float4(n23,n23,n23,1);
float4 n25=float4(lerp(n24.rgb,1-n24.rgb,_P19.x),n24.a);
float n26=dot(n25.rgb,float3(0.2126,0.7152,0.0722));
float4 n27=float4(n26,n26,n26,1);
if(_FaceSDFDebug>.5 && _FaceSDFDebug<1.5)return n27;
float3 n28=ctx.N;
float4 n29=float4(_P21.rgb*HsinSkinDiffuseIrradiance(ctx.posWS,n28,ctx.localShadow,_FaceCastShadowStrength),1);
float4 n30=n29;
float n31=dot(n30.rgb,float3(0.2126,0.7152,0.0722));
float4 n32=HSRamp0(n31);
float3 n33=ctx.generated;
float3 n34=HSMap(n33,_P27.xyz,_P28.xyz,_P29.xyz,0);
float n35=dot(n34,float3(0.333333333,0.333333333,0.333333333));
float4 n36=HSRamp1(n35);
float n37=dot(n36.rgb,float3(0.2126,0.7152,0.0722));
float n38=saturate(n37);
float4 n39=lerp(_P20,n32,n38);
float n40=dot(n39.rgb,float3(0.2126,0.7152,0.0722));
float n41=saturate(n40);
float4 n42=lerp(_P4,n27,n41);
float n43=dot(n42.rgb,float3(0.2126,0.7152,0.0722));
float n44=saturate(n43);
if(_FaceSDFDebug>1.5)return float4(n44.xxx,1);
float4 n45=lerp(n2,n3,n44);
float4 n46=HSHueSaturation(n1,_P34.x,_P35.x,_P36.x,_P37.x);
float4 n47=HSHueSaturation(n1,_P38.x,_P39.x,_P40.x,_P41.x);
float n48=dot(n42.rgb,float3(0.2126,0.7152,0.0722));
float n49=saturate(n48);
float4 n50=lerp(n46,n47,n49);
float3 n51=HSUV(ctx,_DefaultUV);
float4 n52=SAMPLE_TEXTURE2D(_Tex2,sampler_Hsin_linear_repeat,(n51).xy);
float n53=dot(n52.rgb,float3(0.2126,0.7152,0.0722));
float n54=saturate(n53);
float4 n55=lerp(n45,n50,n54);
float3 n56=ctx.N;
float3 n57=HSVectorTransform(n56,0,2,1);
float3 n58=float3(_P43.x,_P44.x,_P45.x);
float3 n59=HSMap(n57,_P42.xyz,n58,_P46.xyz,0);
float4 n60=SAMPLE_TEXTURE2D(_Tex3,sampler_Hsin_linear_repeat,(n59).xy);
float n61=dot(n60.rgb,float3(0.2126,0.7152,0.0722));
float n62=(n61+_P47.x);
float n63=pow(max(0,n62),_P49.x);
float3 n64=ctx.N;
float n65=HSFresnel(dot(n64,ctx.V),_P51.x);
float n66=(n63*n65);
float4 n67=HSRamp2(n66);
float4 n68=HSBlend_MULTIPLY(n67,_P57,_P58.x);
float4 n69=HSBlend_ADD(n55,n68,_P59.x);
// Cast shadows already enter the source Diffuse-to-RGB/SDF mask above.
// A second output tint would overwrite the artist SDF with geometric shadows.
float4 n70=float4(HsinApplySkinEnvironment(n69.rgb,n1.rgb,ctx.N,ctx.V,ctx.posWS,ctx.ao,_SkinEnvironmentInfluence,_SkinReflectionInfluence),1);
return n70;
}



