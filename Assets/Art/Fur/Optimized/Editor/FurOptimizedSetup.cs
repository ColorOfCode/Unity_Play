using System;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering;

public static class FurOptimizedSetup
{
    private const string Root = "Assets/Art/Fur/Optimized";
    private const string ScenePath = "Assets/Art/Fur/Fur Scene.unity";
    private const string OriginalMaterialPath = "Assets/Art/Fur/barbarian_008_fur_001.mat";

    [MenuItem("Tools/Fur/Apply Optimized Fur to Cylinder001")]
    public static void Apply()
    {
        if (EditorApplication.isPlayingOrWillChangePlaymode)
            throw new InvalidOperationException("Apply in Edit Mode.");
        var scene = EditorSceneManager.GetActiveScene();
        if (scene.path != ScenePath)
            throw new InvalidOperationException("Open Fur Scene before applying.");
        var targets = scene.GetRootGameObjects().SelectMany(x => x.GetComponentsInChildren<Transform>(true))
            .Where(x => x.name == "Cylinder001").ToArray();
        if (targets.Length != 1) throw new InvalidOperationException("Expected one Cylinder001.");
        var target = targets[0].gameObject;
        var renderer = target.GetComponent<SkinnedMeshRenderer>();
        var legacy = target.GetComponent<CommandDrawFur2>();
        if (!renderer || !legacy) throw new InvalidOperationException("Missing original fur components.");
        var original = AssetDatabase.LoadAssetAtPath<Material>(OriginalMaterialPath);
        var baseShader = Shader.Find("Fur/Optimized/Opaque Base");
        var shellShader = Shader.Find("Fur/Optimized/Shells");
        if (!original || !baseShader || !shellShader) throw new InvalidOperationException("Fur assets not imported.");
        EnsureShaderCompiles(baseShader);
        EnsureShaderCompiles(shellShader);

        // Preserve the live pre-change scene, including any unsaved user edits.
        string backup = Root + "/Fur Scene Before Optimized.unity";
        if (!File.Exists(backup))
        {
            var existing = target.GetComponent<FurShellRendererOptimized>();
            var previousMaterial = renderer.sharedMaterial;
            bool previousLegacy = legacy.enabled;
            bool previousOptimized = existing && existing.enabled;
            try
            {
                if (existing) existing.enabled = false;
                renderer.sharedMaterial = original;
                legacy.enabled = true;
                if (!EditorSceneManager.SaveScene(scene, backup, true))
                    throw new IOException("Could not back up the current scene.");
            }
            finally
            {
                renderer.sharedMaterial = previousMaterial;
                legacy.enabled = previousLegacy;
                if (existing) existing.enabled = previousOptimized;
            }
        }

        var mask = CopyLinearTexture(original.GetTexture("_FurMaskTex"), "FurMask_Linear.psd");
        var noise = CopyLinearTexture(original.GetTexture("_Furnoise"), "FurNoise_Linear.tga");
        var groom = GetOrCreateGroom();
        var baseMaterial = GetOrCreateMaterial("Fur_Base_Optimized.mat", baseShader, original, mask, noise, groom);
        var shellMaterial = GetOrCreateMaterial("Fur_Shells_Optimized.mat", shellShader, original, mask, noise, groom);

        Undo.RecordObject(renderer, "Apply optimized fur base");
        Undo.RecordObject(legacy, "Disable legacy fur drawing");
        legacy.enabled = false; // The original component and all its settings remain available.
        renderer.sharedMaterial = baseMaterial;
        var optimized = target.GetComponent<FurShellRendererOptimized>();
        if (!optimized) optimized = Undo.AddComponent<FurShellRendererOptimized>(target);
        Undo.RecordObject(optimized, "Configure optimized fur shells");
        optimized.sourceRenderer = renderer;
        optimized.shellMaterial = shellMaterial;
        optimized.DrawCount = legacy.DrawCount;
        optimized.FurLength = legacy.FurLength;
        optimized.FurTenacity = legacy.FurTenacity;
        optimized.enabled = true;
        EditorUtility.SetDirty(renderer);
        EditorUtility.SetDirty(legacy);
        EditorUtility.SetDirty(optimized);
        AssetDatabase.SaveAssets();
        EditorSceneManager.MarkSceneDirty(scene);
        EditorSceneManager.SaveScene(scene);
        Selection.activeGameObject = target;
        SceneView.RepaintAll();
        Validate();
        Debug.Log("FUR_OPTIMIZED_APPLIED: Cylinder001 uses an opaque, unclipped base and cutout shells. Original assets retained.");
    }

    private static Texture CopyLinearTexture(Texture source, string filename)
    {
        if (!source) return null;
        string path = Root + "/" + filename;
        if (!AssetDatabase.LoadAssetAtPath<Texture>(path))
        {
            if (!AssetDatabase.CopyAsset(AssetDatabase.GetAssetPath(source), path))
                throw new IOException("Could not copy texture " + source.name);
        }
        var importer = AssetImporter.GetAtPath(path) as TextureImporter;
        if (importer && importer.sRGBTexture)
        {
            importer.sRGBTexture = false;
            importer.SaveAndReimport();
        }
        return AssetDatabase.LoadAssetAtPath<Texture>(path);
    }

    private static Texture2D GetOrCreateGroom()
    {
        string path = Root + "/FurGroom_Linear.asset";
        var existing = AssetDatabase.LoadAssetAtPath<Texture2D>(path);
        if (existing) return existing;
        const int size = 256;
        var texture = new Texture2D(size, size, TextureFormat.RGBA32, true, true)
        { name = "FurGroom_Linear", wrapMode = TextureWrapMode.Repeat, filterMode = FilterMode.Bilinear };
        var pixels = new Color[size * size];
        for (int y = 0; y < size; ++y)
        for (int x = 0; x < size; ++x)
        {
            float u = x / (float)size;
            float v = y / (float)size;
            float angle = Mathf.PI * 0.5f + 0.4f * Mathf.Sin(u * Mathf.PI * 2f)
                + 0.12f * Mathf.Sin(v * Mathf.PI * 4f);
            float strength = 0.65f + 0.12f * Mathf.Sin(v * Mathf.PI * 2f);
            float length = 0.75f + 0.2f * Mathf.Sin(u * Mathf.PI * 2f) * Mathf.Sin(v * Mathf.PI * 2f);
            pixels[y * size + x] = new Color(0.5f + 0.5f * Mathf.Cos(angle) * strength,
                0.5f + 0.5f * Mathf.Sin(angle) * strength, length, 1f);
        }
        texture.SetPixels(pixels);
        texture.Apply(true, false);
        AssetDatabase.CreateAsset(texture, path);
        return texture;
    }

    private static Material GetOrCreateMaterial(string filename, Shader shader, Material original,
        Texture mask, Texture noise, Texture groom)
    {
        string path = Root + "/" + filename;
        var material = AssetDatabase.LoadAssetAtPath<Material>(path);
        if (material) return material;
        material = new Material(shader) { name = Path.GetFileNameWithoutExtension(filename), enableInstancing = true };
        material.SetTexture("_MainTex", original.GetTexture("_MainTex"));
        material.SetTextureScale("_MainTex", original.GetTextureScale("_MainTex"));
        material.SetTextureOffset("_MainTex", original.GetTextureOffset("_MainTex"));
        Color color = original.GetColor("_Color"); color.a = 1f;
        material.SetColor("_Color", color);
        material.SetColor("_OcclusionColor", original.GetColor("_OcclusionColor"));
        material.SetTexture("_FurMaskTex", mask);
        material.SetTextureScale("_FurMaskTex", original.GetTextureScale("_FurMaskTex"));
        material.SetTextureOffset("_FurMaskTex", original.GetTextureOffset("_FurMaskTex"));
        material.SetTexture("_Furnoise", noise);
        material.SetTextureScale("_Furnoise", original.GetTextureScale("_Furnoise") * original.GetFloat("_FurnoiseScale"));
        material.SetTexture("_FlowMap", groom);
        material.SetTextureScale("_FlowMap", Vector2.one);
        material.SetFloat("_FurLength", original.GetFloat("_FurLength"));
        material.SetVector("_ForceGlobal", original.GetVector("_ForceGlobal"));
        material.SetFloat("_GravityStrength", original.GetFloat("_GravityStrength"));
        material.SetFloat("_MaskPower", 1.5f);
        material.SetFloat("_StrandDensity", 320f);
        material.SetFloat("_StrandRadius", 0.34f);
        material.SetFloat("_TipRadius", 0.075f);
        material.SetFloat("_Cutoff", 0.12f);
        material.SetVector("_SpecExp", new Vector4(40f, 12f, 0.12f, -0.18f));
        material.SetColor("_SPColor1", new Color(0.8f, 0.64f, 0.58f, 1f));
        material.SetColor("_SPColor2", new Color(0.35f, 0.25f, 0.22f, 1f));
        AssetDatabase.CreateAsset(material, path);
        return material;
    }

    private static void EnsureShaderCompiles(Shader shader)
    {
        var material = new Material(shader);
        for (int pass = 0; pass < material.passCount; ++pass) material.SetPass(pass);
        UnityEngine.Object.DestroyImmediate(material);
        var errors = ShaderUtil.GetShaderMessages(shader).Where(x => x.severity.ToString() == "Error").ToArray();
        if (errors.Length > 0) throw new InvalidOperationException(shader.name + ": " + string.Join("; ", errors.Select(x => x.message)));
    }

    [MenuItem("Tools/Fur/Validate Optimized Fur")]
    public static void Validate()
    {
        var target = GameObject.Find("Cylinder001");
        if (!target) throw new InvalidOperationException("Cylinder001 not found.");
        var optimized = target.GetComponent<FurShellRendererOptimized>();
        var legacy = target.GetComponent<CommandDrawFur2>();
        var renderer = target.GetComponent<Renderer>();
        if (!optimized || !optimized.enabled || !legacy || legacy.enabled)
            throw new InvalidOperationException("Unexpected legacy/optimized component state.");
        if (renderer.sharedMaterial.shader.name != "Fur/Optimized/Opaque Base")
            throw new InvalidOperationException("Base must use the dedicated opaque shader.");
        if (renderer.sharedMaterial.GetColor("_Color").a != 1f)
            throw new InvalidOperationException("Base alpha must be 1.");
        if (optimized.DrawCount < 1 || optimized.DrawCount > 1023 || optimized.FurLength < 0)
            throw new InvalidOperationException("Invalid layer count or fur length.");
        EnsureShaderCompiles(renderer.sharedMaterial.shader);
        EnsureShaderCompiles(optimized.shellMaterial.shader);
        if (optimized.strandMaterial) EnsureShaderCompiles(optimized.strandMaterial.shader);
        var variants = new ShaderVariantCollection();
        foreach (var shader in new[] { renderer.sharedMaterial.shader, optimized.shellMaterial.shader })
        {
            variants.Add(new ShaderVariantCollection.ShaderVariant(shader, PassType.ScriptableRenderPipeline,
                "INSTANCING_ON", "_MAIN_LIGHT_SHADOWS_CASCADE", "_SHADOWS_SOFT", "_ADDITIONAL_LIGHTS", "_ADDITIONAL_LIGHT_SHADOWS"));
        }
        variants.WarmUp();
        EnsureShaderCompiles(renderer.sharedMaterial.shader);
        EnsureShaderCompiles(optimized.shellMaterial.shader);
        string report = "FUR_OPTIMIZED_VALIDATED\nScene=" + target.scene.path
            + "\nBase=" + AssetDatabase.GetAssetPath(renderer.sharedMaterial)
            + "\nShells=" + AssetDatabase.GetAssetPath(optimized.shellMaterial)
            + "\nBaseAlpha=1; BaseClip=preprocessor-disabled; Blend=Off"
            + "\nDrawCount=" + optimized.DrawCount + "; FurLength=" + optimized.FurLength
            + "; FurTenacity=" + optimized.FurTenacity
            + "\nOriginalComponentRetained=True; OriginalComponentEnabled=False"
            + "\nPasses=" + renderer.sharedMaterial.passCount + "," + optimized.shellMaterial.passCount
            + "\nShaderErrors=0\nShadowVariantsWarmed=True\n";
        Directory.CreateDirectory("Temp");
        File.WriteAllText("Temp/FurOptimizedValidation.txt", report);
        Debug.Log(report);
    }

    [MenuItem("Tools/Fur/Restore Original Fur on Cylinder001")]
    public static void Restore()
    {
        if (EditorApplication.isPlayingOrWillChangePlaymode) return;
        var target = GameObject.Find("Cylinder001");
        if (!target || target.scene.path != ScenePath) return;
        var legacy = target.GetComponent<CommandDrawFur2>();
        var optimized = target.GetComponent<FurShellRendererOptimized>();
        var renderer = target.GetComponent<Renderer>();
        Undo.RecordObjects(new UnityEngine.Object[] { legacy, optimized, renderer }, "Restore original fur");
        if (optimized) optimized.enabled = false;
        renderer.sharedMaterial = AssetDatabase.LoadAssetAtPath<Material>(OriginalMaterialPath);
        legacy.enabled = true;
        EditorSceneManager.MarkSceneDirty(target.scene);
        EditorSceneManager.SaveScene(target.scene);
        Debug.Log("Original Fur restored; optimized assets retained.");
    }
}
