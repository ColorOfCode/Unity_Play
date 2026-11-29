float4 HSRamp0(float x){float4 c=_P18;c=lerp(c,_P19,saturate((x-_P15.x)/max(_P16.x-_P15.x,1e-7)));c=lerp(c,_P20,saturate((x-_P16.x)/max(_P17.x-_P16.x,1e-7)));return c;}
float4 HSRamp1(float x){float4 c=_P24;c=lerp(c,_P25,saturate((x-_P22.x)/max(_P23.x-_P22.x,1e-7)));return c;}
float4 HSRamp2(float x){float4 c=_P30;c=lerp(c,_P31,saturate((x-_P28.x)/max(_P29.x-_P28.x,1e-7)));return c;}
float4 HSRamp3(float x){float4 c=_P37;c=lerp(c,_P38,smoothstep(0,1,saturate((x-_P35.x)/max(_P36.x-_P35.x,1e-7))));return c;}
float4 HSRamp4(float x){float4 c=_P56;c=lerp(c,_P57,saturate((x-_P54.x)/max(_P55.x-_P54.x,1e-7)));return c;}
float4 HSRamp5(float x){float4 c=_P60;c=lerp(c,_P61,step(_P59.x,x));return c;}
float4 HSRamp6(float x){float4 c=_P66;c=lerp(c,_P67,smoothstep(0,1,saturate((x-_P64.x)/max(_P65.x-_P64.x,1e-7))));return c;}
float4 HSRamp7(float x){float4 c=_P73;c=lerp(c,_P74,smoothstep(0,1,saturate((x-_P71.x)/max(_P72.x-_P71.x,1e-7))));return c;}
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
float3 n32=HSVectorTransform(n13,0,2,1);
float3 n33=(n32*_P32.xyz+_P33.xyz);
float4 n34=SAMPLE_TEXTURE2D(_Tex2,sampler_Hsin_linear_repeat,(n33).xy);
float3 n35=HSUV(ctx,_DefaultUV);
float4 n36=SAMPLE_TEXTURE2D(_Tex3,sampler_Hsin_linear_repeat,(n35).xy);
float n37=dot(n36,_P34);
float4 n38=HSRamp3(n37);
float n39=dot(n38.rgb,float3(0.2126,0.7152,0.0722));
float n40=saturate(n39);
float4 n41=HSBlend_MULTIPLY(n31,n34,n40);
float4 n42=HSHueSaturation(n2,_P40.x,_P41.x,_P42.x,_P43.x);
float4 n43=HSBrightContrast(n42,_P44.x,_P45.x);
float n44=dot(n6,_P48);
float3 n45=float3(_P51.x,_P52.x,_P53.x);
float3 n46=HSVectorTransform(n45,2,0,1);
float3 n47=(n13+n46);
float4 n48=HSSpecularSurface(ctx,_P46,_P47,n44,_P49,_P50.x,n47);
float4 n49=n48;
float3 n50=HSRGBToHSV(n49.rgb);
float n51=n50.z;
float4 n52=HSRamp4(n51);
float4 n53=HSRamp5(n51);
float4 n54=lerp(n52,n53,_P62.x);
float n55=dot(n54.rgb,float3(0.2126,0.7152,0.0722));
float n56=saturate(n55);
float4 n57=HSBlend_ADD(_P39,n43,n56);
float n58=dot(n36,_P63);
float4 n59=HSRamp6(n58);
float n60=dot(n59.rgb,float3(0.2126,0.7152,0.0722));
float n61=saturate(n60);
float4 n62=HSBlend_LIGHTEN(n41,n57,n61);
float4 n68=float4(HSLightingTint(n15.rgb,_P68.x),1);
float4 n69=HSBlend_MULTIPLY(n62,n68,_P69.x);
float4 n70=float4(n69.rgb,1);
float3 n71=HSUV(ctx,_DefaultUV);
float4 n72=SAMPLE_TEXTURE2D(_Tex4,sampler_Hsin_linear_repeat,(n71).xy);
float n73=dot(n72,_P70);
float4 n74=HSRamp7(n73);
float n75=dot(n74.rgb,float3(0.2126,0.7152,0.0722));
float4 n76=lerp(n0,n70,saturate(n75));
return n76;
}

