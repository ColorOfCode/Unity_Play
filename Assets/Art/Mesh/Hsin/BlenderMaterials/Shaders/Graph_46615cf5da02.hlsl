float4 HSRamp0(float x){float4 c=_P18;c=lerp(c,_P19,saturate((x-_P15.x)/max(_P16.x-_P15.x,1e-7)));c=lerp(c,_P20,saturate((x-_P16.x)/max(_P17.x-_P16.x,1e-7)));return c;}
float4 HSRamp1(float x){float4 c=_P24;c=lerp(c,_P25,saturate((x-_P22.x)/max(_P23.x-_P22.x,1e-7)));return c;}
float4 HSRamp2(float x){float4 c=_P30;c=lerp(c,_P31,saturate((x-_P28.x)/max(_P29.x-_P28.x,1e-7)));return c;}
float4 HSRamp3(float x){float4 c=_P37;c=lerp(c,_P38,smoothstep(0,1,saturate((x-_P35.x)/max(_P36.x-_P35.x,1e-7))));return c;}
float4 HSGraph(HSContext ctx){
float4 n0=float4(0,0,0,0);
float3 n1=HSUV(ctx,_DefaultUV);
float4 n2=SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,(n1).xy);
float4 n3=HSHueSaturation(n2,_P0.x,_P1.x,_P2.x,_P3.x);
float4 n4=HSHueSaturation(n2,_P4.x,_P5.x,_P6.x,_P7.x);
float3 n5=HSUV(ctx,_DefaultUV);
float4 n6=SAMPLE_TEXTURE2D(_Tex1,sampler_Hsin_linear_repeat,(n5).xy);
float n7=dot(n6,_P10);
float n8=dot(n6,_P11);
float4 n9=float4(n8,n8,n8,1);
float4 n10=float4(lerp(n9.rgb,1-n9.rgb,_P12.x),n9.a);
float n11=dot(n10.rgb,float3(0.2126,0.7152,0.0722));
float4 n12=float4(n7,n11,_P13.x,1);
float3 n13=HSNormalMap(ctx,n12,_P14.x);
float4 n14=HSDiffuse(ctx,_P8,_P9.x,n13);
float4 n15=n14;
float3 n16=HSRGBToHSV(n15.rgb);
float n17=n16.z;
float4 n18=HSRamp0(n17);
float n19=dot(n18.rgb,float3(0.2126,0.7152,0.0722));
float n20=saturate(n19);
float4 n21=lerp(n3,n4,n20);
float n22=dot(n2,_P21);
float4 n23=HSRamp1(n22);
float3 n24=ctx.N;
float4 n25=HSDiffuse(ctx,_P26,_P27.x,n24);
float4 n26=n25;
float n27=dot(n26.rgb,float3(0.2126,0.7152,0.0722));
float4 n28=HSRamp2(n27);
float n29=dot(n28.rgb,float3(0.2126,0.7152,0.0722));
float n30=saturate(n29);
float4 n31=HSBlend_MULTIPLY(n21,n23,n30);
float4 n37=float4(HSLightingTint(n15.rgb,_P32.x),1);
float4 n38=HSBlend_MULTIPLY(n31,n37,_P33.x);
float4 n39=float4(n38.rgb,1);
float3 n40=HSUV(ctx,_DefaultUV);
float4 n41=SAMPLE_TEXTURE2D(_Tex2,sampler_Hsin_linear_repeat,(n40).xy);
float n42=dot(n41,_P34);
float4 n43=HSRamp3(n42);
float n44=dot(n43.rgb,float3(0.2126,0.7152,0.0722));
float4 n45=lerp(n0,n39,saturate(n44));
return n45;
}

