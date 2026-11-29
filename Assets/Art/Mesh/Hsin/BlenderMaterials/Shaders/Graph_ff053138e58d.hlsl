float4 HSRamp0(float x){float4 c=_P4;c=lerp(c,_P5,saturate((x-_P2.x)/max(_P3.x-_P2.x,1e-7)));return c;}
float4 HSRamp1(float x){float4 c=_P11;c=lerp(c,_P12,saturate((x-_P8.x)/max(_P9.x-_P8.x,1e-7)));c=lerp(c,_P13,saturate((x-_P9.x)/max(_P10.x-_P9.x,1e-7)));return c;}
float4 HSRamp2(float x){float4 c=_P16;c=lerp(c,_P17,saturate((x-_P14.x)/max(_P15.x-_P14.x,1e-7)));return c;}
float4 HSRamp3(float x){float4 c=_P24;c=lerp(c,_P25,saturate((x-_P22.x)/max(_P23.x-_P22.x,1e-7)));return c;}
float4 HSRamp4(float x){float4 c=_P29;c=lerp(c,_P30,smoothstep(0,1,saturate((x-_P27.x)/max(_P28.x-_P27.x,1e-7))));return c;}
float4 HSGraph(HSContext ctx){
float4 n0=float4(0,0,0,0);
float3 n1=HSUV(ctx,_DefaultUV);
float4 n2=SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,(n1).xy);
float4 n3=float4(_P1.rgb*ctx.ao,1);
float n4=dot(n3.rgb,float3(0.2126,0.7152,0.0722));
float4 n5=HSRamp0(n4);
float n6=dot(n5.rgb,float3(0.2126,0.7152,0.0722));
float n7=saturate(n6);
float4 n8=HSBlend_MULTIPLY(n2,_P0,n7);
float3 n9=ctx.N;
float4 n10=HSDiffuse(ctx,_P6,_P7.x,n9);
float4 n11=n10;
float n12=dot(n11.rgb,float3(0.2126,0.7152,0.0722));
float4 n13=HSRamp1(n12);
float n14=dot(n11.rgb,float3(0.2126,0.7152,0.0722));
float4 n15=HSRamp2(n14);
float n16=dot(n15.rgb,float3(0.2126,0.7152,0.0722));
float n17=saturate(n16);
float4 n18=HSBlend_MULTIPLY(n8,n13,n17);
float4 n19=HSBrightContrast(_P18,_P19.x,_P20.x);
float3 n20=ctx.N;
float n21=HSFresnel(dot(n20,ctx.V),1/max(1-_P21.x,0.001));
float4 n22=HSRamp3(n21);
float n23=dot(n22.rgb,float3(0.2126,0.7152,0.0722));
float n24=saturate(n23);
float4 n25=lerp(n18,n19,n24);
float4 n26=float4(n25.rgb,1);
float3 n27=HSUV(ctx,_DefaultUV);
float4 n28=SAMPLE_TEXTURE2D(_Tex1,sampler_Hsin_linear_repeat,(n27).xy);
float n29=dot(n28,_P26);
float4 n30=HSRamp4(n29);
float n31=dot(n30.rgb,float3(0.2126,0.7152,0.0722));
float4 n32=lerp(n0,n26,saturate(n31));
return n32;
}

