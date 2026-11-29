#ifndef OBC_INDIRECT_CONTROL_INCLUDED
#define OBC_INDIRECT_CONTROL_INCLUDED
// A disabled or absent TimeOfDay leaves existing materials unchanged.
float4 _OBCIndirectLightControl;
float OBCGlobalIndirectStrength()
{
    return _OBCIndirectLightControl.x > .5 ? max(0, _OBCIndirectLightControl.y) : 1.0h;
}
float OBCIndirectStrength(float materialStrength)
{
    float globalStrength = OBCGlobalIndirectStrength();
    // Zero disables GI before evaluating a potentially very large material multiplier.
    if (globalStrength <= 0.0)
        return 0.0;
    return max(0.0, materialStrength) * globalStrength;
}
#endif
