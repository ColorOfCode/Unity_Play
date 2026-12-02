using UnityEditor;
using UnityEngine;

namespace UDSUnity.Editor
{
    [CustomEditor(typeof(UDSVolumetricClouds)),CanEditMultipleObjects]
    public sealed class UDSCloudModesInspector : UnityEditor.Editor
    {
        // Optional integrations can extend this selector without changing standalone cloud modes.
        public static System.Func<UnityEditor.Editor,bool> DrawSkyModeOverride;
        bool volume=true,twoD=true,lighting,quality,resources;
        void Fields(params string[] names) {foreach(string name in names){var p=serializedObject.FindProperty(name);if(p!=null)EditorGUILayout.PropertyField(p,true);}}
        public override void OnInspectorGUI() {
            serializedObject.Update();
            bool customMode=DrawSkyModeOverride!=null && DrawSkyModeOverride(this);
            if(!customMode) {
            Fields("skyMode");
            EditorGUILayout.BeginHorizontal();
            if(GUILayout.Button("体积云"))serializedObject.FindProperty("skyMode").enumValueIndex=0;
            if(GUILayout.Button("2D 动态云"))serializedObject.FindProperty("skyMode").enumValueIndex=1;
            EditorGUILayout.EndHorizontal();
            }
            Fields("cloudCoverage","animate","showRuntimeModeSwitch");
            EditorGUILayout.Space();
            Fields("cloudSpeed","cloudDirection","cloudPhase","formationChangeSpeed","randomizeCloudFormationOnRun","cloudRandomSeed","previewCloudMovementInEditor","cloudsMoveWithTimeOfDay");
            if(serializedObject.FindProperty("cloudsMoveWithTimeOfDay").boolValue)Fields("timeOfDayMovementMultiplier","timeOfDayHours");
            volume=EditorGUILayout.Foldout(volume,"Volumetric Clouds 参数",true);
            if(volume) {EditorGUI.indentLevel++;Fields("bottomAltitude","layerHeight","cloudScale","densityMultiplier","erosionMultiplier","detailMultiplier");EditorGUI.indentLevel--;}
            twoD=EditorGUILayout.Foldout(twoD,"2D Dynamic Clouds 参数",true);
            if(twoD) {
                EditorGUI.indentLevel++;
                Fields("soften2DCloudLayer1","soften2DCloudLayer2","sharpen2DCloudOuterEdge","cloud2DTiling","useSingle2DCloudLayer","cloud2DHeight","cloud2DOvercastTexture","soften2DCloudHorizon","cloud2DFormationTexture","cloud2DSunShaderIntensity","cloud2DDirectionalLightingIntensity","cloud2DSunHighlightRadiusScale","cloud2DOpacity","cloud2DHorizonDensityMultiplier","cloud2DZenithDensityMultiplier","cloud2DLatitudeGradientPosition","cloud2DLatitudeGradientWidth","cloud2DAroundSunDensityMultiplier","cloud2DAroundSunDensityExponent","cloud2DAroundMoonDensityMultiplier","cloud2DAroundMoonDensityExponent","cloud2DShadingOffset","cloud2DShineIntensityCurve","cloud2DSunHighlightIntensityCurve","cloud2DSunHighlightRadiusCurve");
                EditorGUI.indentLevel--;
            }
            lighting=EditorGUILayout.Foldout(lighting,"光照",true);
            if(lighting)Fields("sun","moon","lightIntensity","ambientIntensity","topAmbient","bottomAmbient","multipleScattering","cloud2DLightColor","cloud2DDarkColor","cloud2DLightingExposure");
            quality=EditorGUILayout.Foldout(quality,"体积云质量",true);
            if(quality)Fields("raySteps","shadowSteps","resolutionScale","maxDistance","shadowDistance","renderInSceneView");
            resources=EditorGUILayout.Foldout(resources,"迁移资源和源参数",true);
            if(resources)Fields("cloudMaterial","dynamicCloudMaterial","sourceParameters","cloud2DSourceParameters");
            serializedObject.ApplyModifiedProperties();
            if(GUI.changed){UnityEditorInternal.InternalEditorUtility.RepaintAllViews();EditorApplication.QueuePlayerLoopUpdate();}
        }
    }
}
