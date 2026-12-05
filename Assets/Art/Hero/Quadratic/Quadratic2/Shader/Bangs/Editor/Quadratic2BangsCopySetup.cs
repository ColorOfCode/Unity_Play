using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;

public static class Quadratic2BangsCopySetup
{
    const string Root = "Assets/Art/Hero/Quadratic/Quadratic2/Shader/Bangs";
    const string Report = Root + "/SetupResult.json";
    const string Model = "Assets/Art/Hero/Quadratic/Quadratic2/Hsin.Xin.Bangs.fbx";
    [Serializable] public class Result {
        public bool success, originalMaterialsUnchanged, sceneSaved;
        public string scene, renderer, shader, outlineShader, error;
        public string[] materials, textures, dependencies;
    }
    [InitializeOnLoadMethod] static void Initialize() {
        if (!File.Exists(Report)) EditorApplication.delayCall += AutoApply;
    }
    static int attempts;
    static void AutoApply() {
        if (File.Exists(Report)) return;
        if (EditorApplication.isCompiling || EditorApplication.isUpdating) {
            if (++attempts < 80) EditorApplication.delayCall += AutoApply;
            return;
        }
        Apply();
    }
    [MenuItem("Tools/Quadratic2/Bangs/Apply Independent Materials")]
    public static void Apply() {
        var result = new Result();
        try {
            if (EditorApplication.isPlayingOrWillChangePlaymode) throw new InvalidOperationException("Exit Play mode first.");
            var scene = SceneManager.GetActiveScene();
            if (scene.path != "Assets/Art/Hero/Quadratic/Quadratic2/二次元角色Hsin_Scene_my.unity")
                throw new InvalidOperationException("The intended Quadratic2 scene is not active.");
            var candidates = scene.GetRootGameObjects().Where(g => g.name == "Hsin.Xin.Bangs")
                .Select(g => g.GetComponent<MeshRenderer>()).Where(r => r != null).ToArray();
            if (candidates.Length != 1) throw new InvalidOperationException("Expected exactly one standalone Bangs renderer.");
            var renderer = candidates[0];
            if (AssetDatabase.GetAssetPath(renderer.GetComponent<MeshFilter>().sharedMesh) != Model)
                throw new InvalidOperationException("The selected root does not use the new Bangs FBX.");
            var original = scene.GetRootGameObjects().Single(g => g.name == "Hsin01");
            var oldMaterials = original.GetComponentsInChildren<Renderer>(true)
                .ToDictionary(r => r, r => r.sharedMaterials);
            var material = AssetDatabase.LoadAssetAtPath<Material>(Root + "/Materials/Q2_Bangs.mat");
            var outline = AssetDatabase.LoadAssetAtPath<Material>(Root + "/Materials/Q2_Bangs_Outline.mat");
            if (!material || !outline || !material.shader || !outline.shader)
                throw new InvalidOperationException("Copied materials or shaders have not imported.");
            if (material.shader.name != "Quadratic2/Bangs/Hair" || outline.shader.name != "Quadratic2/Bangs/Outline")
                throw new InvalidOperationException("Copied materials still reference original shaders.");
            if (ShaderUtil.ShaderHasError(material.shader) || ShaderUtil.ShaderHasError(outline.shader))
                throw new InvalidOperationException("A copied shader has compilation errors.");
            var textures = material.GetTexturePropertyNames().Select(material.GetTexture).Where(t => t)
                .Select(AssetDatabase.GetAssetPath).Distinct().ToArray();
            if (textures.Length != 4 || textures.Any(p => !p.StartsWith(Root + "/Textures/", StringComparison.Ordinal)))
                throw new InvalidOperationException("A material texture still references an original texture.");
            var dirtyBefore = scene.isDirty;
            Undo.RecordObject(renderer, "Use independent Quadratic2 bangs materials");
            renderer.sharedMaterials = new[] { material, outline };
            PrefabUtility.RecordPrefabInstancePropertyModifications(renderer);
            EditorUtility.SetDirty(renderer);
            if (!oldMaterials.All(pair => pair.Key.sharedMaterials.SequenceEqual(pair.Value)))
                throw new InvalidOperationException("Original Hsin01 material references changed.");
            EditorSceneManager.MarkSceneDirty(scene);
            result.success = true;
            result.originalMaterialsUnchanged = true;
            result.scene = scene.path;
            result.renderer = renderer.name;
            result.shader = material.shader.name;
            result.outlineShader = outline.shader.name;
            result.materials = new[] {AssetDatabase.GetAssetPath(material), AssetDatabase.GetAssetPath(outline)};
            result.textures = textures;
            result.dependencies = AssetDatabase.GetDependencies(result.materials, true);
            if (!dirtyBefore) result.sceneSaved = EditorSceneManager.SaveScene(scene);
            Selection.activeGameObject = renderer.gameObject;
            SceneView.RepaintAll();
            Debug.Log("Quadratic2 Bangs: independent materials assigned; original Hsin01 unchanged. Scene saved=" + result.sceneSaved);
        } catch (Exception e) {
            result.error = e.ToString();
            Debug.LogError("Quadratic2 Bangs setup: " + e.Message);
        }
        File.WriteAllText(Report, JsonUtility.ToJson(result, true));
    }
}
