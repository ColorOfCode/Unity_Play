#ifndef HSIN_HAIR_LOCAL_SHADOW_RECEIVER
#define HSIN_HAIR_LOCAL_SHADOW_RECEIVER
TEXTURE2D(_HsinHairLocalShadowTex);SAMPLER(sampler_HsinHairLocalShadowTex);
TEXTURE2D(_HsinHairLocalHeadShadowTex);SAMPLER(sampler_HsinHairLocalHeadShadowTex);
float4x4 _HsinHairLocalWorldToUV,_HsinHairLocalHeadWorldToUV,_HsinHairLocalRasterVP;
float4 _HsinHairLocalDepthPlane,_HsinHairLocalHeadDepthPlane,_HsinHairLocalShadowParams;
float4 _HsinHairLocalGeometry,_HsinHairLocalHeadGeometry,_HsinCharacterToLight,_HsinHairLocalRasterDepthPlane;
float _HsinCharacterCasterIsFace;
// No ddx/ddy receiver-plane bias: smooth vertex normals give continuous bias across triangles.
float HsinFilterCharacterShadow(TEXTURE2D_PARAM(tex,samp),float2 uv,float depth,float3 normalWS,float4 geometry,float faceChannel){
 float nl=saturate(abs(dot(normalize(normalWS),normalize(_HsinCharacterToLight.xyz))));
 float slope=sqrt(saturate(1-nl*nl))/max(nl,.12);
 float bias=(_HsinHairLocalShadowParams.x+geometry.y*(.8+_HsinHairLocalShadowParams.y*slope))*geometry.z;
 float occlusion=0,weight=0;float radius=max(.5,_HsinHairLocalShadowParams.y)*geometry.x;
 [unroll]for(int y=-2;y<=2;y++)[unroll]for(int x=-2;x<=2;x++){
  float w=(3-abs(x))*(3-abs(y));float2 depths=SAMPLE_TEXTURE2D_LOD(tex,samp,uv+float2(x,y)*radius,0).rg;float stored=lerp(depths.r,depths.g,faceChannel);
  occlusion+=w*step(stored+bias,depth);weight+=w;
 }
 return 1-saturate(occlusion/weight)*_HsinHairLocalShadowParams.z;
}
float HsinSampleCharacterShadow(float3 positionWS,float3 normalWS,float faceChannel){
 if(_HsinHairLocalShadowParams.w<=0)return 1;
 float4 p=float4(positionWS,1);float2 huv=mul(_HsinHairLocalHeadWorldToUV,p).xy;
 float hd=dot(_HsinHairLocalHeadDepthPlane,p);
 if(all(huv>.02)&&all(huv<.98)&&hd>0&&hd<1)return HsinFilterCharacterShadow(TEXTURE2D_ARGS(_HsinHairLocalHeadShadowTex,sampler_HsinHairLocalHeadShadowTex),huv,hd,normalWS,_HsinHairLocalHeadGeometry,faceChannel);
 float2 uv=mul(_HsinHairLocalWorldToUV,p).xy;float depth=dot(_HsinHairLocalDepthPlane,p);
 if(any(uv<0)||any(uv>1)||depth<0||depth>1)return 1;
 return HsinFilterCharacterShadow(TEXTURE2D_ARGS(_HsinHairLocalShadowTex,sampler_HsinHairLocalShadowTex),uv,depth,normalWS,_HsinHairLocalGeometry,0);
}
// SDF face shading supplies its own facial form shadow. G excludes only its own face mesh; R retains it for neck/body/hair receivers.
float HsinFaceLocalShadow(float3 p,float3 n){return HsinSampleCharacterShadow(p,n,1);}
float HsinHairLocalShadow(float3 p,float3 n){return HsinSampleCharacterShadow(p,n,0);}
float HsinCharacterShadowAttenuation(float sceneShadow,float localShadow){return _HsinHairLocalShadowParams.w>0?localShadow:sceneShadow;}
float HsinCharacterMainShadow(float sceneShadow,float3 positionWS,float3 normalWS){return HsinCharacterShadowAttenuation(sceneShadow,HsinHairLocalShadow(positionWS,normalWS));}
#endif
