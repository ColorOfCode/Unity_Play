
float4 HSGraph(HSContext ctx){
float3 n0=HSUV(ctx,_DefaultUV);
float4 n1=SAMPLE_TEXTURE2D(_Tex0,sampler_Hsin_linear_repeat,(n0).xy);
float4 n2=float4(n1.rgb*_P0.x,1);
return n2;
}

