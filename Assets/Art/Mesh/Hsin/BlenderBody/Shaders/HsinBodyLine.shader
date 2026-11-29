Shader "Hsin/Blender/Body Line"
{
    Properties { [MainColor] _OutlineColor ("Blender Outline Color", Color) = (0.102473855,0.023046041,0.026602529,1) }
    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" "Queue"="Geometry+1" }
        Pass
        {
            Name "Outline"
            Tags { "LightMode"="SRPDefaultUnlit" }
            // The FBX already contains Blender's flipped solidify shell (0.0005m).
            // Keep its original winding: another extrusion or Cull Front would double it.
            Cull Back ZWrite On
            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_instancing
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            CBUFFER_START(UnityPerMaterial)
            float4 _OutlineColor;
            CBUFFER_END
            struct A {float4 positionOS:POSITION; UNITY_VERTEX_INPUT_INSTANCE_ID};
            struct V {float4 positionCS:SV_POSITION; float fog:TEXCOORD0; UNITY_VERTEX_OUTPUT_STEREO};
            V vert(A i) { V o=(V)0; UNITY_SETUP_INSTANCE_ID(i); UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o); o.positionCS=TransformObjectToHClip(i.positionOS.xyz); o.fog=ComputeFogFactor(o.positionCS.z); return o; }
            half4 frag(V i):SV_Target { return half4(MixFog(_OutlineColor.rgb,i.fog),1); }
            ENDHLSL
        }
        // Deliberately no ShadowCaster: Blender's Is Shadow Ray switches to Transparent.
    }
    FallBack Off
}
