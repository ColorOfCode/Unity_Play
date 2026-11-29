float4 HSRamp0(float x){float4 c=_P18;c=lerp(c,_P19,saturate((x-_P15.x)/max(_P16.x-_P15.x,1e-7)));c=lerp(c,_P20,saturate((x-_P16.x)/max(_P17.x-_P16.x,1e-7)));return c;}
float4 HSRamp1(float x){float4 c=_P24;c=lerp(c,_P25,saturate((x-_P22.x)/max(_P23.x-_P22.x,1e-7)));return c;}
float4 HSRamp2(float x){float4 c=_P30;c=lerp(c,_P31,saturate((x-_P28.x)/max(_P29.x-_P28.x,1e-7)));return c;}
float4 HSRamp3(float x){float4 c=_P37;c=lerp(c,_P38,smoothstep(0,1,saturate((x-_P35.x)/max(_P36.x-_P35.x,1e-7))));return c;}
float4 HSRamp4(float x){float4 c=_P56;c=lerp(c,_P57,saturate((x-_P54.x)/max(_P55.x-_P54.x,1e-7)));return c;}
float4 HSRamp5(float x){float4 c=_P60;c=lerp(c,_P61,step(_P59.x,x));return c;}
float4 HSRamp6(float x){float4 c=_P66;c=lerp(c,_P67,smoothstep(0,1,saturate((x-_P64.x)/max(_P65.x-_P64.x,1e-7))));return c;}
float4 HSGraph(HSContext ctx){
float3 n0=HSUV(ctx,_DefaultUV);
float4 n1=SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,(n0).xy);
float4 n2=HSHueSaturation(n1,_P0.x,_P1.x,_P2.x,_P3.x);
float4 n3=HSHueSaturation(n1,_P4.x,_P5.x,_P6.x,_P7.x);
float3 n4=HSUV(ctx,_DefaultUV);
float4 n5=SAMPLE_TEXTURE2D(_Tex1,sampler_Hsin_linear_repeat,(n4).xy);
float n6=dot(n5,_P10);
float n7=dot(n5,_P11);
float4 n8=float4(n7,n7,n7,1);
float4 n9=float4(lerp(n8.rgb,1-n8.rgb,_P12.x),n8.a);
float n10=dot(n9.rgb,float3(0.2126,0.7152,0.0722));
float4 n11=float4(n6,n10,_P13.x,1);
float3 n12=HSNormalMap(ctx,n11,_P14.x);
float4 n13=HSDiffuse(ctx,_P8,_P9.x,n12);
float4 n14=n13;
float3 n15=HSRGBToHSV(n14.rgb);
float n16=n15.z;
float4 n17=HSRamp0(n16);
float n18=dot(n17.rgb,float3(0.2126,0.7152,0.0722));
float n19=saturate(n18);
float4 n20=lerp(n2,n3,n19);
float n21=dot(n1,_P21);
float4 n22=HSRamp1(n21);
float3 n23=ctx.N;
float4 n24=HSDiffuse(ctx,_P26,_P27.x,n23);
float4 n25=n24;
float n26=dot(n25.rgb,float3(0.2126,0.7152,0.0722));
float4 n27=HSRamp2(n26);
float n28=dot(n27.rgb,float3(0.2126,0.7152,0.0722));
float n29=saturate(n28);
float4 n30=HSBlend_MULTIPLY(n20,n22,n29);
float3 n31=HSVectorTransform(n12,0,2,1);
float3 n32=(n31*_P32.xyz+_P33.xyz);
float4 n33=SAMPLE_TEXTURE2D(_Tex2,sampler_Hsin_linear_repeat,(n32).xy);
float3 n34=HSUV(ctx,_DefaultUV);
float4 n35=SAMPLE_TEXTURE2D(_Tex3,sampler_Hsin_linear_repeat,(n34).xy);
float n36=dot(n35,_P34);
float4 n37=HSRamp3(n36);
float n38=dot(n37.rgb,float3(0.2126,0.7152,0.0722));
float n39=saturate(n38);
float4 n40=HSBlend_MULTIPLY(n30,n33,n39);
float4 n41=HSHueSaturation(n1,_P40.x,_P41.x,_P42.x,_P43.x);
float4 n42=HSBrightContrast(n41,_P44.x,_P45.x);
float n43=dot(n5,_P48);
float3 n44=float3(_P51.x,_P52.x,_P53.x);
float3 n45=HSVectorTransform(n44,2,0,1);
float3 n46=(n12+n45);
float4 n47=HSSpecularSurface(ctx,_P46,_P47,n43,_P49,_P50.x,n46);
float4 n48=n47;
float3 n49=HSRGBToHSV(n48.rgb);
float n50=n49.z;
float4 n51=HSRamp4(n50);
float4 n52=HSRamp5(n50);
float4 n53=lerp(n51,n52,_P62.x);
float n54=dot(n53.rgb,float3(0.2126,0.7152,0.0722));
float n55=saturate(n54);
float4 n56=HSBlend_ADD(_P39,n42,n55);
float n57=dot(n35,_P63);
float4 n58=HSRamp6(n57);
float n59=dot(n58.rgb,float3(0.2126,0.7152,0.0722));
float n60=saturate(n59);
float4 n61=HSBlend_LIGHTEN(n40,n56,n60);
float4 n67=float4(HSLightingTint(n14.rgb,_P68.x),1);
float4 n68=HSBlend_MULTIPLY(n61,n67,_P69.x);
float4 n69=float4(n68.rgb,1);
return n69;
}

