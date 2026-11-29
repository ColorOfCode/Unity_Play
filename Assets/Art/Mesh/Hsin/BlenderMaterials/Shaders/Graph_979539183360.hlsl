
float4 HSGraph(HSContext ctx){
float3 n0=HSUV(ctx,_DefaultUV);
float4 n1=SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,(n0).xy);
float4 n2=saturate(_P0);
float n3=saturate(_P1.x);
float3 n4=HSUV(ctx,_UV_UV0);
float4 n5=SAMPLE_TEXTURE2D(_Tex1,sampler_Hsin_linear_repeat,(n4).xy);
float n6=dot(n5,_P2);
float n7=(n3*n6);
float n8=saturate(n7);
float n9=saturate(n8);
float4 n10=lerp(n1,n2,n9);
float4 n11=float4(n10.rgb*_P4.x,1);
float3 n12=ctx.N;
float4 n13=HSGlass(ctx,n10,_P5.x,_P6.x,n12);
float4 n14=HSAddSurface(n11,n13);
return n14;
}

