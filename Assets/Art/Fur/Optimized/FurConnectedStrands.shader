Shader "Fur/Optimized/Connected Strands"
{
    Properties
    {
        [MainColor] _Color ("Color", Color) = (1,1,1,1)
        [MainTexture] _MainTex ("Albedo", 2D) = "white" {}
        _FurMaskTex ("Fur mask (linear; black = no fur)", 2D) = "white" {}
        _MaskPower ("Mask power", Range(0.1,4)) = 1.5
        _FlowMap ("Groom: RG direction, B length (linear)", 2D) = "gray" {}
        _GroomStrength ("Groom strength", Range(0,2)) = 0.65
        _LengthVariation ("Length variation", Range(0,1)) = 0.65
        _FurLength ("Fur length", Range(0,1)) = 0.3
        _ForceGlobal ("Legacy bend direction (object space)", Vector) = (-0.5,0,0.9,0)
        _GravityStrength ("Legacy bend strength", Range(0,1)) = 0.3
        _Cutoff ("Hair coverage cutoff", Range(0.01,0.8)) = 0.12
        _OcclusionColor ("Root tint", Color) = (0.65,0.45,0.35,1)
        _RootAO ("Root ambient light", Range(0,1)) = 0.65
        _Specular ("Specular strength", Range(0,3)) = 0.65
        _SpecExp ("Specular: XY exponent, ZW shift", Vector) = (40,12,0.12,-0.18)
        [HDR] _SPColor1 ("Primary specular", Color) = (0.8,0.6,0.5,1)
        [HDR] _SPColor2 ("Secondary specular", Color) = (0.4,0.25,0.2,1)
        _Transmission ("Backlight transmission", Range(0,1)) = 0.25
        _RimStrength ("Light driven rim", Range(0,1)) = 0.12
        _HairsPerTriangle ("Hair density (integer per face)", Float) = 10
        _StrandWidth ("Hair root half width", Range(0.00005,0.003)) = 0.00065
        _StrandTipWidth ("Hair tip half width", Range(0.00001,0.001)) = 0.00004
        [HideInInspector] _Offset ("Shell height", Float) = 0
        [HideInInspector] _HairBatchStart ("Hair batch start", Float) = 0
    }
    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="TransparentCutout" "Queue"="AlphaTest" }
        Cull Off
        ZWrite On
        Blend Off
        HLSLINCLUDE
        #define FUR_SHELL 1
        #define FUR_CONNECTED_STRANDS 1
        #include "FurOptimizedCommon.hlsl"
        ENDHLSL
        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode"="UniversalForwardOnly" }
            AlphaToMask On
            HLSLPROGRAM
            #pragma target 4.5
            #pragma require geometry
            #pragma vertex FurStrandVertex
            #pragma geometry FurStrandGeometry
            #pragma fragment FurFragment
            #pragma multi_compile_instancing
            #pragma instancing_options forcemaxcount:128
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
            #pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
            #pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
            #pragma multi_compile_fragment _ _SHADOWS_SOFT
            #pragma multi_compile_fog
            #include "FurConnectedStrands.hlsl"
            ENDHLSL
        }
        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode"="ShadowCaster" }
            ColorMask 0
            HLSLPROGRAM
            #pragma target 4.5
            #pragma require geometry
            #define FUR_STRAND_SHADOW 1
            #pragma vertex FurStrandVertex
            #pragma geometry FurStrandGeometry
            #pragma fragment FurDepthFragment
            #pragma multi_compile_instancing
            #pragma instancing_options forcemaxcount:128
            #pragma multi_compile _ _CASTING_PUNCTUAL_LIGHT_SHADOW
            #include "FurConnectedStrands.hlsl"
            ENDHLSL
        }
        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode"="DepthOnly" }
            AlphaToMask On
            ColorMask 0
            HLSLPROGRAM
            #pragma target 4.5
            #pragma require geometry
            #pragma vertex FurStrandVertex
            #pragma geometry FurStrandGeometry
            #pragma fragment FurDepthFragment
            #pragma multi_compile_instancing
            #pragma instancing_options forcemaxcount:128
            #include "FurConnectedStrands.hlsl"
            ENDHLSL
        }
        Pass
        {
            Name "DepthNormals"
            Tags { "LightMode"="DepthNormalsOnly" }
            AlphaToMask On
            HLSLPROGRAM
            #pragma target 4.5
            #pragma require geometry
            #pragma vertex FurStrandVertex
            #pragma geometry FurStrandGeometry
            #pragma fragment FurDepthNormalsFragment
            #pragma multi_compile_instancing
            #pragma instancing_options forcemaxcount:128
            #pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
            #include "FurConnectedStrands.hlsl"
            ENDHLSL
        }
    }
    Fallback Off
}
