// Ported from the current DemoMap UDS material graph. Coordinates in UE centimeters.
float _UDS_3D_Erosion;
float _UDS_3D_Erosion_Power;
float4 _UDS_3D_Noise_Scale;
float _UDS_Bottom_Altitude;
float _UDS_Cloud_Density;
float _UDS_Clouds_B_Speed;
float _UDS_Clouds_B_Time;
float _UDS_Clouds_Mip_Level;
float4 _UDS_Clouds_Position;
float _UDS_Clouds_Scale;
float _UDS_Extinction_Scale;
float _UDS_Floor_Variation_Clear;
float _UDS_Floor_Variation_Cloudy;
float _UDS_HF_Distortion;
float _UDS_HF_Octave_Zero_Distance;
float _UDS_HF_Octaves;
float _UDS_High_Frequency_Noise;
float _UDS_Lerp_to_Simplified;
float _UDS_Macro_Scale;
float _UDS_Macro_Variation;
float _UDS_Minimum_Erosion;
float _UDS_Top_Altitude;
float _UDS_Z_Formation_Shift;

float UDSHighFrequency(float3 uvw, float octaves)
{
    float result = 0.5, strength = 1.0;
    [loop] for (int i=0; i<5 && octaves>0.3; ++i) {
        result += (SAMPLE_TEXTURE3D_LOD(_DetailNoise, sampler_DetailNoise, frac(uvw), 0).x-0.55)*strength*saturate(octaves*4.0);
        strength *= 0.6; uvw *= 2.0; octaves -= 1.0;
    }
    return result;
}
float4 UDSConservative(float3 positionUE)
{
    float2 v0 = (positionUE).rg; // MaterialExpressionComponentMask_0
    float2 v1 = (_UDS_Clouds_Position).rg; // MaterialExpressionComponentMask_3
    float2 v2 = (v0 + v1); // MaterialExpressionAdd_4
    float2 v3 = (v2 / _UDS_Clouds_Scale); // MaterialExpressionDivide_1
    float v4 = (_UDS_Clouds_B_Time * _UDS_Clouds_B_Speed); // MaterialExpressionMultiply_7
    float v5 = (v4 / 100.000000); // MaterialExpressionDivide_9
    float v6 = (saturate((positionUE.z - _UDS_Bottom_Altitude) / max(1.0, _UDS_Top_Altitude - _UDS_Bottom_Altitude)) * _UDS_Z_Formation_Shift); // MaterialExpressionMultiply_1
    float v7 = (v5 - v6); // MaterialExpressionSubtract_2
    float3 v8 = float3(v3, v7); // MaterialExpressionAppendVector_4
    float v9 = floor(_UDS_Clouds_Mip_Level); // MaterialExpressionFloor_0
    float4 v10 = SAMPLE_TEXTURE3D_LOD(_Formation, sampler_Formation, v8, max(0.0, v9)); // MaterialExpressionTextureSampleParameterVolume_0
    float2 v11 = (v3 / _UDS_Macro_Scale); // MaterialExpressionDivide_7
    float2 v12 = frac(v11); // MaterialExpressionFrac_2
    float2 v13 = sin(v12 * 6.28318530718); // MaterialExpressionSine_2
    float v14 = (v13).r; // MaterialExpressionComponentMask_16
    float v15 = (v13).g; // MaterialExpressionComponentMask_17
    float v16 = (v14 * v15); // MaterialExpressionMultiply_11
    float v17 = (1.0 - _UDS_Lerp_to_Simplified); // MaterialExpressionOneMinus_0
    float v18 = (_UDS_Macro_Variation * v17); // MaterialExpressionMultiply_13
    float v19 = (v16 * v18); // MaterialExpressionMultiply_4
    float v20 = (v19 + _UDS_Cloud_Density); // MaterialExpressionAdd_1
    float v21 = (v20 / 6.500000); // MaterialExpressionDivide_3
    float v22 = (1.0 - v21); // MaterialExpressionOneMinus_8
    float v23 = pow(max(v22, 0.0), 3.000000); // MaterialExpressionPower_1
    float v24 = (v23 - 0.250000); // MaterialExpressionSubtract_0
    float v25 = (v10.r - v24); // MaterialExpressionSubtract_3
    float v26 = saturate(v25); // MaterialExpressionSaturate_3
    float v27 = (1.0 - v24); // MaterialExpressionOneMinus_4
    float v28 = (v26 / v27); // MaterialExpressionDivide_6
    float v29 = (v20 / 3.000000); // MaterialExpressionDivide_4
    float v30 = saturate(saturate((positionUE.z - _UDS_Bottom_Altitude) / max(1.0, _UDS_Top_Altitude - _UDS_Bottom_Altitude))); // MaterialExpressionSaturate_0
    float4 v31 = SAMPLE_TEXTURE3D_LOD(_Formation, sampler_Formation, v8, max(0.0, v9)); // MaterialExpressionTextureSampleParameterVolume_0
    float v32 = pow(max(v31.b, 0.0), 2.0); // MaterialExpressionPower_0
    float v33 = (v20 - 1.500000); // MaterialExpressionSubtract_6
    float v34 = saturate(v33); // MaterialExpressionSaturate_1
    float v35 = lerp(_UDS_Floor_Variation_Clear, _UDS_Floor_Variation_Cloudy, v34); // MaterialExpressionLinearInterpolate_6
    float v36 = (v32 * v35); // MaterialExpressionMultiply_6
    float v37 = (v36 * -1.000000); // MaterialExpressionMultiply_12
    float v38 = lerp(v30, 1.0, v37); // MaterialExpressionLinearInterpolate_1
    float v39 = saturate(v38); // MaterialExpressionSaturate_4
    float v40 = (1.0 - v39); // MaterialExpressionOneMinus_2
    float2 v41 = float2(v29, v40); // MaterialExpressionAppendVector_2
    float4 v42 = SAMPLE_TEXTURE2D_LOD(_CloudProfile, sampler_CloudProfile, v41, max(0.0, 0.0)); // MaterialExpressionTextureSampleParameter2D_3
    float v43 = (1.0 - v42.r); // MaterialExpressionOneMinus_3
    float v44 = (v28 - v43); // MaterialExpressionSubtract_4
    float v45 = saturate(v44); // MaterialExpressionSaturate_5
    float2 v46 = float2(v45, v39); // MaterialExpressionAppendVector_1
    float3 v47 = float3(v46, v20); // MaterialExpressionAppendVector_0
    float4 v48 = float4(v47, _UDS_Extinction_Scale); // MaterialExpressionAppendVector_5
    return v48;
}

float UDSExtinction(float3 positionUE, float3 cameraUE, float4 conservative)
{
    float v0 = (conservative).r; // MaterialExpressionComponentMask_6
    float3 v1 = (_UDS_Clouds_Position).rgb; // MaterialExpressionComponentMask_5
    float3 v2 = (positionUE + v1); // MaterialExpressionAdd_7
    float3 v3 = (_UDS_3D_Noise_Scale).rgb; // MaterialExpressionComponentMask_0
    float3 v4 = (v2 / v3); // MaterialExpressionDivide_0
    float4 v5 = SAMPLE_TEXTURE3D_LOD(_DetailNoise, sampler_DetailNoise, v4, max(0.0, 0.0)); // MaterialExpressionTextureSample_0
    float v6 = (v5.rgb).r; // MaterialExpressionComponentMask_11
    float v7 = lerp(v6, 0.500000, _UDS_Lerp_to_Simplified); // MaterialExpressionLinearInterpolate_3
    float v8 = pow(max(v7, 0.0), _UDS_3D_Erosion_Power); // MaterialExpressionPower_0
    float v9 = (conservative).b; // MaterialExpressionComponentMask_17
    float v10 = (v9 / 3.000000); // MaterialExpressionDivide_1
    float v11 = (conservative).g; // MaterialExpressionComponentMask_16
    float v12 = (1.0 - v11); // MaterialExpressionOneMinus_1
    float2 v13 = float2(v10, v12); // MaterialExpressionAppendVector_2
    float4 v14 = SAMPLE_TEXTURE2D_LOD(_CloudProfile, sampler_CloudProfile, v13, max(0.0, 0.0)); // MaterialExpressionTextureSampleParameter2D_3
    float v15 = (v14.rgb).b; // MaterialExpressionComponentMask_18
    float v16 = max(v15, _UDS_Minimum_Erosion); // MaterialExpressionMax_0
    float v17 = (_UDS_3D_Erosion * v16); // MaterialExpressionMultiply_1
    float v18 = (v8 * v17); // MaterialExpressionMultiply_27
    float v19 = (v0 - v18); // MaterialExpressionSubtract_3
    float3 v20 = (v4 * 3.500000); // MaterialExpressionMultiply_15
    float3 v21 = (v5.rgb * _UDS_HF_Distortion); // MaterialExpressionMultiply_20
    float3 v22 = (v20 + v21); // MaterialExpressionAdd_0
    float v23 = distance(cameraUE, positionUE); // MaterialExpressionDistance_1
    float v24 = (_UDS_HF_Octave_Zero_Distance / v23); // MaterialExpressionDivide_4
    float v25 = (float2(1.0, 1.0)).g; // MaterialExpressionComponentMask_2
    float v26 = (v24 / v25); // MaterialExpressionDivide_5
    float v27 = min(v26, _UDS_HF_Octaves); // MaterialExpressionMin_0
    float v28 = UDSHighFrequency(v22, v27); // MaterialExpressionCustom_0
    float v29 = (v28 - 0.550000); // MaterialExpressionSubtract_6
    float v30 = (v5.rgb).b; // MaterialExpressionComponentMask_13
    float v31 = (_UDS_High_Frequency_Noise * v30); // MaterialExpressionMultiply_28
    float v32 = (v29 * v31); // MaterialExpressionMultiply_29
    float v33 = (v19 + v32); // MaterialExpressionAdd_6
    float v34 = (conservative).a; // MaterialExpressionComponentMask_1
    float v35 = (v14.rgb).g; // MaterialExpressionComponentMask_19
    float v36 = pow(max(v35, 0.0), 3.000000); // MaterialExpressionPower_2
    float v37 = (v34 * v36); // MaterialExpressionMultiply_34
    float v38 = (v33 * v37); // MaterialExpressionMultiply_31
    return v38;
}
