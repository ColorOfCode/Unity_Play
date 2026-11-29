float4 HSRamp0(float x){float4 c=_P2;c=lerp(c,_P3,smoothstep(0,1,saturate((x-_P0.x)/max(_P1.x-_P0.x,1e-7))));return c;}
float4 HSRamp1(float x){float4 c=_P8;c=lerp(c,_P9,saturate((x-_P6.x)/max(_P7.x-_P6.x,1e-7)));return c;}
float4 HSRamp2(float x){float4 c=_P15;c=lerp(c,_P16,saturate((x-_P12.x)/max(_P13.x-_P12.x,1e-7)));c=lerp(c,_P17,saturate((x-_P13.x)/max(_P14.x-_P13.x,1e-7)));return c;}
float4 HSRamp3(float x){float4 c=_P20;c=lerp(c,_P21,saturate((x-_P18.x)/max(_P19.x-_P18.x,1e-7)));return c;}
float4 HSRamp4(float x){float4 c=_P27;c=lerp(c,_P28,saturate((x-_P25.x)/max(_P26.x-_P25.x,1e-7)));return c;}
float4 HSRamp5(float x){float4 c=_P44;c=lerp(c,_P45,saturate((x-_P42.x)/max(_P43.x-_P42.x,1e-7)));return c;}
float4 HSRamp6(float x){float4 c=_P53;c=lerp(c,_P54,saturate((x-_P51.x)/max(_P52.x-_P51.x,1e-7)));return c;}
float4 HSRamp7(float x){float4 c=_P57;c=lerp(c,_P58,smoothstep(0,1,saturate((x-_P55.x)/max(_P56.x-_P55.x,1e-7))));return c;}
float4 HSGraph(HSContext ctx){
float4 n0=float4(0,0,0,0);
float3 n1=HSUV(ctx,_DefaultUV);
float4 n2=SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,(n1).xy);
float n3=dot(n2.rgb,float3(0.2126,0.7152,0.0722));
float4 n4=HSRamp0(n3);
float4 n5=float4(_P5.rgb*ctx.ao,1);
float n6=dot(n5.rgb,float3(0.2126,0.7152,0.0722));
float4 n7=HSRamp1(n6);
float n8=dot(n7.rgb,float3(0.2126,0.7152,0.0722));
float n9=saturate(n8);
float4 n10=HSBlend_MULTIPLY(n4,_P4,n9);
float3 n11=ctx.N;
float4 n12=HSDiffuse(ctx,_P10,_P11.x,n11);
float4 n13=n12;
float n14=dot(n13.rgb,float3(0.2126,0.7152,0.0722));
float4 n15=HSRamp2(n14);
float n16=dot(n13.rgb,float3(0.2126,0.7152,0.0722));
float4 n17=HSRamp3(n16);
float n18=dot(n17.rgb,float3(0.2126,0.7152,0.0722));
float n19=saturate(n18);
float4 n20=HSBlend_MULTIPLY(n10,n15,n19);
float4 n21=HSBrightContrast(n4,_P22.x,_P23.x);
float3 n22=ctx.N;
float n23=HSFresnel(dot(n22,ctx.V),1/max(1-_P24.x,0.001));
float4 n24=HSRamp4(n23);
float n25=dot(n24.rgb,float3(0.2126,0.7152,0.0722));
float n26=saturate(n25);
float4 n27=lerp(n20,n21,n26);
float4 n28=HSHueSaturation(n4,_P29.x,_P30.x,_P31.x,_P32.x);
float3 n29=ctx.posOS;
float3 n30=HSMap(n29,_P38.xyz,_P39.xyz,_P40.xyz,0);
float n31=HSNoise(n30*_P41.x);
float4 n32=HSRamp5(n31);
float n33=dot(n32.rgb,float3(0.2126,0.7152,0.0722));
float3 n34=ctx.N;
float3 n35=HSBump(ctx,n33,_P46.x,_P47.x,n34,1);
float4 n36=float4(n35,1);
float3 n37=HSUV(ctx,_DefaultUV);
float4 n38=SAMPLE_TEXTURE2D(_Tex1,sampler_Hsin_linear_repeat,(n37).xy);
float n39=dot(n38.rgb,float3(0.2126,0.7152,0.0722));
float3 n40=ctx.N;
float3 n41=HSBump(ctx,n39,_P48.x,_P49.x,n40,-1);
float4 n42=float4(n41,1);
float4 n43=HSBlend_DARKEN(n36,n42,_P50.x);
float3 n44=n43.xyz;
float4 n45=HSSpecularSurface(ctx,_P33,_P34,_P35.x,_P36,_P37.x,n44);
float4 n46=n45;
float n47=dot(n46.rgb,float3(0.2126,0.7152,0.0722));
float4 n48=HSRamp6(n47);
float n49=dot(n48.rgb,float3(0.2126,0.7152,0.0722));
float n50=saturate(n49);
float4 n51=lerp(n27,n28,n50);
float4 n52=float4(n51.rgb,1);
float3 n53=HSUV(ctx,_DefaultUV);
float4 n54=SAMPLE_TEXTURE2D(_Tex2,sampler_Hsin_linear_repeat,(n53).xy);
float n55=dot(n54.rgb,float3(0.2126,0.7152,0.0722));
float4 n56=HSRamp7(n55);
float n57=dot(n56.rgb,float3(0.2126,0.7152,0.0722));
float4 n58=lerp(n0,n52,saturate(n57));
return n58;
}

