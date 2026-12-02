Shader "ObscuredByClouds/TimeOfDay 2D Dynamic Clouds"
{
    Properties {
        [HideInInspector] _CloudsBase("UE clouds_diverse",2D)="white"{}
        [HideInInspector] _OvercastNoise("UE CloudsTurbulence",2D)="gray"{}
    }
    SubShader {
        Tags {"RenderPipeline"="UniversalPipeline"}
        Pass {
            Name "TimeOfDay 2D Dynamic Clouds"
            ZWrite Off ZTest Always Cull Off Blend One OneMinusSrcAlpha
            HLSLPROGRAM
            #pragma target 4.5
            #pragma vertex Vert
            #pragma fragment Frag
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Assets/Art/ObscuredByClouds/DayNight/TimeOfDayHorizonFog.hlsl"
            TEXTURE2D_X_FLOAT(_TodCloudSceneDepth);SAMPLER(sampler_TodCloudSceneDepth);
            TEXTURE2D(_CloudsBase);SAMPLER(sampler_CloudsBase);
            TEXTURE2D(_OvercastNoise);SAMPLER(sampler_OvercastNoise);
            #include "Assets/Art/VolumetricCloud/Shaders/UDS2DCloudGraph.hlsl"
            float4x4 _UDSInverseVP;
            float3 _UDSCamera;
            float _C2Coverage,_C2OvercastTexture;
            float3 _ObcTodVolumeCloudTint;
            float _ObcTodVolumeCloudBrightness;
            struct Attributes {uint vertexID:SV_VertexID;};
            struct Varyings {float4 positionCS:SV_POSITION;float2 uv:TEXCOORD0;};
            Varyings Vert(Attributes a) {
                Varyings o;o.positionCS=GetFullScreenTriangleVertexPosition(a.vertexID);o.uv=GetFullScreenTriangleTexCoord(a.vertexID);return o;
            }
            float4 Frag(Varyings i):SV_Target {
                // Use the same complete foliage depth as the TimeOfDay volume renderer.
                float depth=SAMPLE_TEXTURE2D_X(_TodCloudSceneDepth,sampler_TodCloudSceneDepth,i.uv).r;
                #if UNITY_REVERSED_Z
                    if(depth>0.000001)return 0;
                #else
                    if(depth<.999999)return 0;
                #endif
                float3 ray=normalize(ComputeWorldSpacePosition(i.uv,.0001,_UDSInverseVP)-_UDSCamera);
                if(ray.y<=0||_C2Coverage<=0)return 0;
                float4 cloud=UDS2DClouds(ray.zxy,_UDSCamera.zxy*100);
                float horizon=smoothstep(0,.025,ray.y);
                float overcast=SAMPLE_TEXTURE2D(_OvercastNoise,sampler_OvercastNoise,ray.zx*2+_C2CloudPosition.xy/2443162.0+_C2FormationTime*.0002).r;
                cloud.rgb*=1.0+(overcast-.5)*_C2OvercastTexture*.12*saturate((_C2Coverage-6)/4);
                cloud.rgb*=max(0,_ObcTodVolumeCloudTint)*max(0,_ObcTodVolumeCloudBrightness);
                cloud.rgb=lerp(cloud.rgb,_ObcTodHorizonFogColor.rgb*cloud.a,ObcHorizonFogWeight(ray));
                return float4(max(0,cloud.rgb)*horizon,cloud.a*horizon);
            }
            ENDHLSL
        }
    }
}
