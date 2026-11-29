using System;
using System.Linq;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;

public static class HsinNeckShapeTools
{
    [MenuItem("Tools/Hsin/Match Blender Neck Corrective")]
    public static void Apply()
    {
        var candidates=UnityEngine.Object.FindObjectsOfType<SkinnedMeshRenderer>(true)
            .Where(r=>r.name=="Hsin.Xin.Body" && r.sharedMesh && r.sharedMesh.GetBlendShapeIndex("Neck_For_Hsin")>=0).ToArray();
        if(candidates.Length!=1)throw new InvalidOperationException("Expected exactly one Hsin body with Neck_For_Hsin.");
        var renderer=candidates[0];
        Undo.RecordObject(renderer,"Match Blender neck corrective shape");
        // Source Blender key value 1.0 corresponds to Unity's 100 percent.
        renderer.SetBlendShapeWeight(renderer.sharedMesh.GetBlendShapeIndex("Neck_For_Hsin"),100);
        PrefabUtility.RecordPrefabInstancePropertyModifications(renderer);
        EditorUtility.SetDirty(renderer);
        EditorSceneManager.MarkSceneDirty(renderer.gameObject.scene);
        SceneView.RepaintAll();
        Debug.Log("[Hsin] Neck_For_Hsin matched to Blender: 100. Scene remains unsaved.");
    }
}
