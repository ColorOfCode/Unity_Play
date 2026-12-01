Shader "Fur/Optimized/Shells"
{
    Properties
    {
        [MainColor] _Color ("Color", Color) = (1,1,1,1)
        [MainTexture] _MainTex ("Albedo", 2D) = "white" {}
        _FurMaskTex ("Fur mask (linear; black = no fur)", 2D) = "white" {}
        _MaskPower ("Mask power", Range(0.1,4)) = 1.5
        _Furnoise ("Density variation (linear)", 2D) = "gray" {}
        _FlowMap ("Groom: RG direction, B length (linear)", 2D) = "gray" {}
        _GroomStrength ("Groom strength", Range(0,2)) = 0.65
        _LengthVariation ("Length variation", Range(0,1)) = 0.65
        _FurLength ("Fur length", Range(0,1)) = 0.3
        _ForceGlobal ("Legacy bend direction (object space)", Vector) = (-0.5,0,0.9,0)
        _GravityStrength ("Legacy bend strength", Range(0,1)) = 0.3
        _StrandDensity ("Strands per UV axis", Range(10,800)) = 320
        _StrandRadius ("Root radius (cell units)", Range(0.05,0.5)) = 0.34
        _TipRadius ("Tip radius (cell units)", Range(0.01,0.2)) = 0.075
        _NoiseVariation ("Density variation strength", Range(0,1)) = 0.35
        _Cutoff ("Shell coverage cutoff", Range(0.01,0.8)) = 0.12
        _OcclusionColor ("Root tint", Color) = (0.65,0.45,0.35,1)
        _RootAO ("Root ambient light", Range(0,1)) = 0.65
        _Specular ("Specular strength", Range(0,3)) = 0.65
        _SpecExp ("Specular: XY exponent, ZW shift", Vector) = (40,12,0.12,-0.18)
        [HDR] _SPColor1 ("Primary specular", Color) = (0.8,0.6,0.5,1)
        [HDR] _SPColor2 ("Secondary specular", Color) = (0.4,0.25,0.2,1)
        _Transmission ("Backlight transmission", Range(0,1)) = 0.25
        _RimStrength ("Light driven rim", Range(0,1)) = 0.12
        [HideInInspector] _Offset ("Shell height", Float) = 0
    }
    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="TransparentCutout" "Queue"="AlphaTest" }
        Cull Back
        ZWrite On
        Blend Off
        HLSLINCLUDE
        #define FUR_SHELL 1
        #include "FurOptimizedCommon.hlsl"
        ENDHLSL
        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode"="UniversalForwardOnly" }
            AlphaToMask On
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex FurVertex
            #pragma fragment FurFragment
            #pragma multi_compile_instancing
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
            #pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
            #pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
            #pragma multi_compile_fragment _ _SHADOWS_SOFT
            #pragma multi_compile_fog
            ENDHLSL
        }
        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode"="ShadowCaster" }
            ColorMask 0
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex FurShadowVertex
            #pragma fragment FurDepthFragment
            #pragma multi_compile_instancing
            #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW
            ENDHLSL
        }
        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode"="DepthOnly" }
            AlphaToMask On
            ColorMask 0
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex FurVertex
            #pragma fragment FurDepthFragment
            #pragma multi_compile_instancing
            ENDHLSL
        }
        Pass
        {
            Name "DepthNormals"
            Tags { "LightMode"="DepthNormalsOnly" }
            AlphaToMask On
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex FurVertex
            #pragma fragment FurDepthNormalsFragment
            #pragma multi_compile_instancing
            #pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
            ENDHLSL
        }
    }
    Fallback Off
}
