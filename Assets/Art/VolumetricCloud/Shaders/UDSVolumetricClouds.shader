Shader "VolumetricCloud/UDS Volumetric Clouds URP"
{
    Properties {
        [HideInInspector] _Formation("Formation", 3D) = "white" {}
        [HideInInspector] _DetailNoise("Detail Noise", 3D) = "white" {}
        [HideInInspector] _CloudProfile("Cloud Profile", 2D) = "white" {}
        [HideInInspector] _CloudPaint("Cloud Paint", 2D) = "black" {}
        [HideInInspector] _LayerMap("Layer Map", 2D) = "white" {}
        [HideInInspector] _UDS_Clouds_Position("Source cloud position", Vector) = (0,0,0,0)
        [HideInInspector] _UDS_Clouds_B_Time("Source cloud time", Float) = 0
    }
    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" }
        HLSLINCLUDE
        #pragma target 4.5
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"
        TEXTURE3D(_Formation); SAMPLER(sampler_Formation);
        TEXTURE3D(_DetailNoise); SAMPLER(sampler_DetailNoise);
        TEXTURE2D(_CloudProfile); SAMPLER(sampler_CloudProfile);
        TEXTURE2D(_CloudPaint); SAMPLER(sampler_CloudPaint);
        TEXTURE2D(_LayerMap); SAMPLER(sampler_LayerMap);
        TEXTURE2D(_UDSCloudBuffer); SAMPLER(sampler_UDSCloudBuffer);
        #include "UDSDensity.hlsl"
        float4x4 _UDSInverseVP;
        float3 _UDSCamera, _UDSSunDirection, _UDSSunColor;
        float3 _UDSTopAmbient, _UDSBottomAmbient, _UDSAlbedo;
        float4 _UDSQuality; // steps, shadow steps, max distance, extinction gain
        float4 _UDSScattering; // phase g, phase g2, blend, multiple scattering
        float4 _UDSCloudBuffer_TexelSize;
        float _UDSShadowDistance, _UDSLightIntensity, _UDSAmbientIntensity;
        struct Attributes { uint vertexID : SV_VertexID; };
        struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; };
        Varyings Vert(Attributes a) {
            Varyings o;
            o.positionCS=GetFullScreenTriangleVertexPosition(a.vertexID);
            o.uv=GetFullScreenTriangleTexCoord(a.vertexID);
            return o;
        }
        float3 Ray(float2 uv) {
            float3 p=ComputeWorldSpacePosition(uv,0.0001,_UDSInverseVP);
            return normalize(p-_UDSCamera);
        }
        float2 Sphere(float3 origin, float3 direction, float radius) {
            float3 o=origin+float3(0,6371000,0);
            float b=dot(o,direction),c=dot(o,o)-radius*radius;
            float d=b*b-c;
            if(d<0)return float2(-1,-1);
            float s=sqrt(d);return float2(-b-s,-b+s);
        }
        bool CloudInterval(float3 origin,float3 direction,out float enter,out float leave) {
            float bottom=_UDS_Bottom_Altitude*.01,top=_UDS_Top_Altitude*.01;
            float2 outer=Sphere(origin,direction,6371000+top);
            float2 inner=Sphere(origin,direction,6371000+bottom);
            float altitude=length(origin+float3(0,6371000,0))-6371000;
            enter=max(0,outer.x);leave=outer.y;
            if(altitude<bottom)enter=inner.y;
            else if(inner.x>0)leave=min(leave,inner.x);
            // The solid planet blocks the far side of the shell.
            float2 ground=Sphere(origin,direction,6371000);
            if(ground.x>0)leave=min(leave,ground.x);
            leave=min(leave,_UDSQuality.z);
            return leave>max(0,enter) && enter>=0;
        }
        float3 ToUE(float3 p) {
            // UE X forward, Y right, Z up, centimeters -> Unity Z forward, X right, Y up, meters.
            float altitude=length(p+float3(0,6371000,0))-6371000;
            return float3(p.z,p.x,altitude)*100;
        }
        float Extinction(float3 p, bool detail) {
            float3 ue=ToUE(p);
            if(ue.z<_UDS_Bottom_Altitude || ue.z>_UDS_Top_Altitude)return 0;
            float4 con=UDSConservative(ue);
            if(con.x<=0)return 0;
            return max(0,UDSExtinction(ue,_UDSCamera.zxy*100,con))*_UDSQuality.w;
        }
        float Phase(float cosTheta,float g) {
            return (1-g*g)/(12.5663706*pow(max(.001,1+g*g-2*g*cosTheta),1.5));
        }
        float LightVisibility(float3 p) {
            float optical=0, steps=_UDSQuality.y;
            [loop] for(int j=0;j<(int)steps;j++) {
                float a=(j+.5)/steps;
                float dist=a*a*_UDSShadowDistance;
                float width=2*a*_UDSShadowDistance/steps;
                optical+=Extinction(p+_UDSSunDirection*dist,true)*width;
            }
            return exp(-optical);
        }
        float DepthDistance(float2 uv,float3 ray) {
            float depth=SampleSceneDepth(uv);
            #if UNITY_REVERSED_Z
                if(depth<=.000001)return _UDSQuality.z;
            #else
                if(depth>=.999999)return _UDSQuality.z;
                depth=lerp(UNITY_NEAR_CLIP_VALUE,1,depth);
            #endif
            float3 p=ComputeWorldSpacePosition(uv,depth,_UDSInverseVP);
            return length(p-_UDSCamera);
        }
        float4 March(Varyings i):SV_Target {
            float3 ray=Ray(i.uv);
            float begin,end;
            if(!CloudInterval(_UDSCamera,ray,begin,end))return 0;
            end=min(end,DepthDistance(i.uv,ray));
            if(end<=begin)return 0;
            float dt=(end-begin)/_UDSQuality.x;
            // Stable spatial jitter avoids animated noise in edit mode.
            float jitter=frac(52.9829189*frac(dot(i.positionCS.xy,float2(.06711056,.00583715))));
            float trans=1;float3 radiance=0;
            float phase=lerp(Phase(dot(ray,_UDSSunDirection),_UDSScattering.y),Phase(dot(ray,_UDSSunDirection),_UDSScattering.x),_UDSScattering.z);
            [loop] for(int s=0;s<(int)_UDSQuality.x;s++) {
                float distance=begin+(s+jitter)*dt;
                float3 p=_UDSCamera+ray*distance;
                float sigma=Extinction(p,true);
                if(sigma>.000001) {
                    float light=LightVisibility(p);
                    float height=saturate((ToUE(p).z-_UDS_Bottom_Altitude)/(_UDS_Top_Altitude-_UDS_Bottom_Altitude));
                    float3 ambient=lerp(_UDSBottomAmbient,_UDSTopAmbient,height)*_UDSAmbientIntensity;
                    float multiple=_UDSScattering.w*(.15+.85*sqrt(light));
                    float3 source=ambient+_UDSSunColor*_UDSLightIntensity*_UDSAlbedo*(phase*light+multiple);
                    float opacity=1-exp(-sigma*dt);
                    float3 haze=float3(.39,.53,.72);
                    source=lerp(source,haze,1-exp(-distance*.000018));
                    radiance+=trans*source*opacity;
                    trans*=1-opacity;
                    if(trans<.005)break;
                }
            }
            return float4(radiance,1-trans);
        }
        float4 Composite(Varyings i):SV_Target {
            float3 ray=Ray(i.uv);float begin,end;
            if(!CloudInterval(_UDSCamera,ray,begin,end) || DepthDistance(i.uv,ray)<begin)return 0;
            return SAMPLE_TEXTURE2D(_UDSCloudBuffer,sampler_UDSCloudBuffer,i.uv);
        }
        ENDHLSL
        Pass {
            Name "Cloud raymarch"
            ZTest Always ZWrite Off Cull Off
            HLSLPROGRAM
            #pragma vertex Vert
            #pragma fragment March
            ENDHLSL
        }
        Pass {
            Name "Cloud composite"
            ZTest Always ZWrite Off Cull Off Blend One OneMinusSrcAlpha
            HLSLPROGRAM
            #pragma vertex Vert
            #pragma fragment Composite
            ENDHLSL
        }
    }
}
