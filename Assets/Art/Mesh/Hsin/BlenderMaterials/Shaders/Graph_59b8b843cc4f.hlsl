
float4 HSGraph(HSContext ctx){
float3 n0=HSUV(ctx,_DefaultUV);
float4 n1=SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,(n0).xy);
float3 n2=ctx.N;
float4 n3=HSPrincipled(ctx,n1,_P0.x,_P1.x,_P2.x,_P3.x,_P4.x,_P5,_P6.x,_P7.x,_P8.x,n2);
float4 n4=float4(0,0,0,0);
float3 n5=HSUV(ctx,_DefaultUV);
float4 n6=SAMPLE_TEXTURE2D(_Tex1,sampler_Hsin_linear_repeat,(n5).xy);
float n7=dot(n6.rgb,float3(0.2126,0.7152,0.0722));
float3 n8=float3(0,0,0);
float n9=dot(n8,float3(0.333333333,0.333333333,0.333333333));
float n10=(n7*n9);
float3 n11=HSUV(ctx,_DefaultUV);
float4 n12=SAMPLE_TEXTURE2D(_Tex2,sampler_Hsin_linear_repeat,(n11).xy);
float n13=dot(n12.rgb,float3(0.2126,0.7152,0.0722));
float3 n14=HSUV(ctx,_DefaultUV);
float4 n15=SAMPLE_TEXTURE2D(_Tex3,sampler_Hsin_linear_repeat,(n14).xy);
float n16=dot(n15.rgb,float3(0.2126,0.7152,0.0722));
float3 n17=float3(0,0,0);
float n18=dot(n17,float3(0.333333333,0.333333333,0.333333333));
float n19=(n18-_P10.x);
float n20=saturate(n19);
float n21=lerp(n13,n16,n20);
float3 n22=float3(0,0,0);
float n23=dot(n22,float3(0.333333333,0.333333333,0.333333333));
float n24=(n21*n23);
float n25=(n10+n24);
float4 n26=lerp(n3,n4,saturate(n25));
return n26;
}

