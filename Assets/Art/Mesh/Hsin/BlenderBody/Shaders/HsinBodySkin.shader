Shader "Hsin/Blender/Body Skin"
{
    Properties
    {
        [MainTexture] _BaseMap ("Skin Color (ganyu)", 2D) = "white" {}
        [MainColor] _BaseColor ("Color Multiplier", Color) = (1,1,1,1)
        _NeckMask ("Neck Mask", 2D) = "black" {}
        _NeckMask2 ("Neck Mask 02", 2D) = "black" {}
        _BlushMask ("Blush Mask", 2D) = "black" {}
        _BodyMask ("Body Mask", 2D) = "black" {}
        _DetailMap ("Skin Detail Height", 2D) = "gray" {}
        _LightScale ("Diffuse Light Scale", Range(0,3)) = 1
        _LightBias ("Diffuse Light Bias", Range(-0.5,0.5)) = 0
        _Roughness ("Highlight Roughness", Range(0.05,1)) = 0.415
        _SpecularStrength ("Highlight Strength", Range(0,2)) = 1
        _EnvironmentSpecular ("Environment Highlight", Range(0,2)) = 1
        _DetailStrength ("Detail Strength", Range(0,1)) = 0.2
        [Header(Skin Transition Filtering)]
        _SkinShadowSoftness ("Shadow Transition Softness", Range(0,0.15)) = 0.025
        _SkinRimSoftness ("Rim Transition Softness", Range(0,0.2)) = 0.035
        _SkinRimStrength ("Rim Strength", Range(0,1)) = 1
        [HideInInspector] _SkinDebug ("Skin Debug", Float) = 0
        [HideInInspector] _BoundsMin ("Object Bounds Min", Vector) = (0,0,0,0)
        [HideInInspector] _BoundsSize ("Object Bounds Size", Vector) = (1,1,1,0)
        _SkinScreenAOInfluence ("Screen Space AO Influence", Range(0,1)) = 0
        _AOWeight ("Ambient Occlusion Tint", Range(0,1)) = 1
        [HideInInspector] _SkinEnvironmentInfluence ("Shared Skin Environment", Float) = 0
        [HideInInspector] _SkinReflectionInfluence ("Shared Skin Reflections", Float) = 0
        [HideInInspector] _UVChannel ("UV Channel", Float) = 0
        [HideInInspector] _Cull ("Cull", Float) = 2
    }
    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" "Queue"="Geometry" }
        HLSLINCLUDE
        #include "HsinBodyCommon.hlsl"
        ENDHLSL
        Pass
        {
            Name "Forward"
            Tags { "LightMode"="UniversalForwardOnly" }
            Cull Back ZWrite On
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex HsinVertex
            #pragma fragment HsinFragment
            #pragma multi_compile_instancing
            #pragma multi_compile_fog
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
            #pragma multi_compile _ _ADDITIONAL_LIGHTS
            #pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
            #pragma multi_compile_fragment _ _SHADOWS_SOFT
            #pragma multi_compile_fragment _ _SCREEN_SPACE_OCCLUSION
            #pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING
            #pragma multi_compile_fragment _ _REFLECTION_PROBE_BOX_PROJECTION
            ENDHLSL
        }
        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode"="ShadowCaster" }
            Cull Back ZWrite On ColorMask 0
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex HsinShadowVertex
            #pragma fragment HsinDepthFragment
            #pragma multi_compile_instancing
            #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW
            #include "HsinBodyDepth.hlsl"
            ENDHLSL
        }
        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode"="DepthOnly" }
            Cull Back ZWrite On ColorMask 0
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex HsinVertex
            #pragma fragment HsinDepthFragment
            #pragma multi_compile_instancing
            #include "HsinBodyDepth.hlsl"
            ENDHLSL
        }
        Pass
        {
            Name "DepthNormals"
            Tags { "LightMode"="DepthNormals" }
            Cull Back ZWrite On
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex HsinVertex
            #pragma fragment HsinNormalFragment
            #pragma multi_compile_instancing
            #pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
            #include "HsinBodyDepth.hlsl"
            ENDHLSL
        }
    }
    FallBack Off
}

