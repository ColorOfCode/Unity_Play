Shader "ObscuredByClouds/TimeOfDay HDRI Sky"
{
    Properties
    {
        _Tint ("Tint Color", Color) = (.5,.5,.5,.5)
        [Gamma] _Exposure ("Exposure", Range(0,8)) = 1
        _Rotation ("Rotation", Range(0,360)) = 0
        [NoScaleOffset] _Tex ("Cubemap (HDR)", Cube) = "grey" {}
    }
    SubShader
    {
        Tags { "Queue"="Background" "RenderType"="Background" "PreviewType"="Skybox" }
        Cull Off ZWrite Off
        Pass
        {
            CGPROGRAM
            #pragma vertex Vert
            #pragma fragment Frag
            #pragma target 3.0
            #include "UnityCG.cginc"
            #include "Assets/Art/ObscuredByClouds/DayNight/TimeOfDayHorizonFog.hlsl"
            samplerCUBE _Tex;
            half4 _Tex_HDR, _Tint;
            half _Exposure;
            float _Rotation;
            struct Attributes { float4 vertex:POSITION; UNITY_VERTEX_INPUT_INSTANCE_ID };
            struct Varyings { float4 position:SV_POSITION; float3 texcoord:TEXCOORD0; float3 worldDirection:TEXCOORD1; UNITY_VERTEX_OUTPUT_STEREO };
            Varyings Vert(Attributes v)
            {
                Varyings o; UNITY_SETUP_INSTANCE_ID(v); UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
                float s,c; sincos(_Rotation * UNITY_PI / 180.0, s,c);
                float2 rotated = mul(float2x2(c,-s,s,c),v.vertex.xz);
                float3 direction = float3(rotated.x,v.vertex.y,rotated.y);
                o.position=UnityObjectToClipPos(float4(direction,1));
                // Skybox draw matrices contain Unity's internal cube scale.
                // The rotated cube direction is already the world viewing ray.
                o.texcoord=v.vertex.xyz; o.worldDirection=direction; return o;
            }
            half4 Frag(Varyings i):SV_Target
            {
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(i);
                half3 color=DecodeHDR(texCUBE(_Tex,i.texcoord),_Tex_HDR);
                color *= _Tint.rgb * unity_ColorSpaceDouble.rgb * _Exposure;
                return half4(ApplyObcHorizonFog(color,i.worldDirection),1);
            }
            ENDCG
        }
    }
    Fallback Off
}
