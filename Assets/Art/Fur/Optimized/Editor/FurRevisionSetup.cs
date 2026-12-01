using System;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.SceneManagement;

public static class FurRevisionSetup
{
    private const string Root = "Assets/Art/Fur/Optimized/";
    private const string Original = "Assets/Art/Fur/barbarian_008_fur_001.mat";
    private const string MainScene = "Assets/Art/Fur/Fur Scene.unity";

    [MenuItem("Tools/Fur/Apply Fur Revision")]
    public static void Apply()
    {
        if (EditorApplication.isPlayingOrWillChangePlaymode) throw new InvalidOperationException("Use Edit Mode.");
        var target = Target();
        var legacy = target.GetComponent<CommandDrawFur2>();
        var optimized = target.GetComponent<FurShellRendererOptimized>();
        var renderer = target.GetComponent<SkinnedMeshRenderer>();
        var original = AssetDatabase.LoadAssetAtPath<Material>(Original);
        var shader = Shader.Find("Fur/Legacy/Opaque Base");
        var strandShader = Shader.Find("Fur/Optimized/Connected Strands");
        Compile(shader); Compile(strandShader);
        var solid = AssetDatabase.LoadAssetAtPath<Material>(Root + "Fur_Base_LegacyOpaque.mat");
        if (!solid)
        {
            solid = new Material(original) { name = "Fur_Base_LegacyOpaque", shader = shader, renderQueue = -1 };
            var tint = solid.GetColor("_Color"); tint.a = 1;
            solid.SetColor("_Color", tint);
            AssetDatabase.CreateAsset(solid, Root + "Fur_Base_LegacyOpaque.mat");
        }
        var strands = AssetDatabase.LoadAssetAtPath<Material>(Root + "Fur_Strands_Connected.mat");
        if (!strands)
        {
            strands = new Material(optimized.shellMaterial)
            { name = "Fur_Strands_Connected", shader = strandShader, enableInstancing = true, renderQueue = -1 };
            int triangles = renderer.sharedMesh.triangles.Length / 3;
            strands.SetFloat("_HairsPerTriangle", Mathf.Clamp(Mathf.RoundToInt(16000f / Mathf.Max(triangles, 1)), 1, 12));
            strands.SetFloat("_StrandWidth", 0.00055f);
            strands.SetFloat("_StrandTipWidth", 0.000025f);
            strands.SetFloat("_GroomStrength", 0.3f);
            strands.SetFloat("_RootAO", 0.8f);
            strands.SetFloat("_Specular", 0.85f);
            strands.SetFloat("_Cutoff", 0.05f);
            AssetDatabase.CreateAsset(strands, Root + "Fur_Strands_Connected.mat");
        }
        Undo.RecordObjects(new UnityEngine.Object[] { legacy, optimized, renderer }, "Configure fur comparison");
        legacy.baseMaterial = solid;
        optimized.strandMaterial = strands;
        optimized.UseConnectedStrands = true;
        EditorUtility.SetDirty(legacy); EditorUtility.SetDirty(optimized);
        AssetDatabase.SaveAssets();
        SwitchConnected(false);
        if (!EditorSceneManager.SaveScene(target.scene, Root + "Fur Scene Connected Strands.unity", true))
            throw new IOException("Could not save connected-strand comparison scene.");
        SwitchLegacy(false);
        EditorSceneManager.MarkSceneDirty(target.scene);
        EditorSceneManager.SaveScene(target.scene);
        Validate();
        CaptureComparison();
        Selection.activeGameObject = target;
        SceneView.RepaintAll();
        Debug.Log("FUR_REVISION_APPLIED: main scene = original fur with solid base; connected-strand comparison scene saved.");
    }

    private static GameObject Target()
    {
        var scene = EditorSceneManager.GetActiveScene();
        if (scene.path != MainScene && scene.path != Root + "Fur Scene Connected Strands.unity")
            throw new InvalidOperationException("Open a Fur scene first.");
        var found = scene.GetRootGameObjects().SelectMany(x => x.GetComponentsInChildren<Transform>(true))
            .Where(x => x.name == "Cylinder001").ToArray();
        if (found.Length != 1) throw new InvalidOperationException("Expected one Cylinder001.");
        return found[0].gameObject;
    }

    [MenuItem("Tools/Fur/Show Legacy With Opaque Base")]
    public static void ShowLegacy() { SwitchLegacy(true); }
    private static void SwitchLegacy(bool save)
    {
        if (EditorApplication.isPlayingOrWillChangePlaymode) return;
        var target = Target();
        var legacy = target.GetComponent<CommandDrawFur2>();
        var optimized = target.GetComponent<FurShellRendererOptimized>();
        optimized.enabled = false;
        legacy.material = AssetDatabase.LoadAssetAtPath<Material>(Original);
        legacy.baseMaterial = AssetDatabase.LoadAssetAtPath<Material>(Root + "Fur_Base_LegacyOpaque.mat");
        target.GetComponent<Renderer>().sharedMaterial = legacy.material;
        legacy.enabled = true;
        legacy.SendMessage("Update");
        if (save) Save(target);
        SceneView.RepaintAll();
    }

    [MenuItem("Tools/Fur/Show Connected Strands")]
    public static void ShowConnected() { SwitchConnected(true); }
    private static void SwitchConnected(bool save)
    {
        if (EditorApplication.isPlayingOrWillChangePlaymode) return;
        var target = Target();
        var legacy = target.GetComponent<CommandDrawFur2>();
        var optimized = target.GetComponent<FurShellRendererOptimized>();
        legacy.enabled = false;
        target.GetComponent<Renderer>().sharedMaterial = AssetDatabase.LoadAssetAtPath<Material>(Root + "Fur_Base_Optimized.mat");
        optimized.strandMaterial = AssetDatabase.LoadAssetAtPath<Material>(Root + "Fur_Strands_Connected.mat");
        optimized.UseConnectedStrands = true;
        optimized.enabled = true;
        if (save) Save(target);
        SceneView.RepaintAll();
    }
    private static void Save(GameObject target)
    {
        EditorUtility.SetDirty(target.GetComponent<Renderer>());
        EditorUtility.SetDirty(target.GetComponent<CommandDrawFur2>());
        EditorUtility.SetDirty(target.GetComponent<FurShellRendererOptimized>());
        EditorSceneManager.MarkSceneDirty(target.scene);
        EditorSceneManager.SaveScene(target.scene);
    }

    private static void Compile(Shader shader)
    {
        if (!shader || !shader.isSupported) throw new InvalidOperationException("Unsupported fur shader: " + shader);
        var temp = new Material(shader);
        for (int i = 0; i < temp.passCount; ++i) temp.SetPass(i);
        UnityEngine.Object.DestroyImmediate(temp);
        var errors = ShaderUtil.GetShaderMessages(shader).Where(x => x.severity.ToString() == "Error").ToArray();
        if (errors.Length != 0) throw new InvalidOperationException(shader.name + ": " + string.Join("; ", errors.Select(x => x.message)));
    }

    [MenuItem("Tools/Fur/Validate Fur Revision")]
    public static void Validate()
    {
        var target = Target();
        var optimized = target.GetComponent<FurShellRendererOptimized>();
        var legacy = target.GetComponent<CommandDrawFur2>();
        Compile(legacy.baseMaterial.shader);
        Compile(optimized.strandMaterial.shader);
        var collection = new ShaderVariantCollection();
        collection.Add(new ShaderVariantCollection.ShaderVariant(optimized.strandMaterial.shader,
            PassType.ScriptableRenderPipeline, "INSTANCING_ON", "_MAIN_LIGHT_SHADOWS_CASCADE", "_SHADOWS_SOFT", "_ADDITIONAL_LIGHTS"));
        collection.WarmUp();
        Compile(optimized.strandMaterial.shader);
        FurOptimizedRenderChecks.Run();
        var mesh = target.GetComponent<SkinnedMeshRenderer>().sharedMesh;
        var report = "FUR_REVISION_VALIDATED\nShaderErrors=0\nGeometryShaders=" + SystemInfo.supportsGeometryShaders
            + "\nSourceVertices=" + mesh.vertexCount + "\nSourceTriangles=" + mesh.triangles.Length / 3
            + "\nHairsPerTriangle=" + optimized.strandMaterial.GetFloat("_HairsPerTriangle")
            + "\nLayerCount=" + optimized.DrawCount + "\nOptimizedTenacity=" + optimized.FurTenacity
            + "\nLegacyTenacity=" + legacy.FurTenacity
            + "\nLegacyOuterMaterial=" + AssetDatabase.GetAssetPath(legacy.material)
            + "\nOpaqueBaseChecks=BothPassed\n";
        File.WriteAllText("Temp/FurRevisionValidation.txt", report);
        Debug.Log(report);
    }

    [MenuItem("Tools/Fur/Capture Fur Comparison")]
    public static void CaptureComparison()
    {
        var target = Target();
        var legacy = target.GetComponent<CommandDrawFur2>();
        var optimized = target.GetComponent<FurShellRendererOptimized>();
        Capture(target, legacy.baseMaterial, legacy.material, false, "FurLegacyOpaquePreview.png");
        Capture(target, AssetDatabase.LoadAssetAtPath<Material>(Root + "Fur_Base_Optimized.mat"),
            optimized.strandMaterial, true, "FurConnectedStrandsPreview.png");
    }

    [MenuItem("Tools/Fur/Validate Hair Density")]
    public static void ValidateDensity()
    {
        var scene = EditorSceneManager.GetActiveScene();
        var source = scene.GetRootGameObjects()
            .SelectMany(x => x.GetComponentsInChildren<FurShellRendererOptimized>(true))
            .FirstOrDefault(x => x.gameObject.activeInHierarchy && x.strandMaterial);
        if (!source) throw new InvalidOperationException("No active fur object with a strand material.");
        var target = source.gameObject;
        var material = new Material(source.strandMaterial);
        var solid = AssetDatabase.LoadAssetAtPath<Material>(Root + "Fur_Base_Optimized.mat");
        Color32[] previousImage = null;
        string report = "HAIR_DENSITY_RENDER_VALIDATION\n";
        try
        {
            Compile(material.shader);
            foreach (int density in new[] { 12, 24, 25, 60 })
            {
                material.SetFloat("_HairsPerTriangle", density);
                var pixels = Capture(target, solid, material, true, "FurDensity" + density + ".png");
                int changed = 0;
                if (previousImage != null)
                {
                    for (int i = 0; i < pixels.Length; ++i)
                    {
                        var a = previousImage[i]; var b = pixels[i];
                        if (Math.Abs(a.r-b.r) + Math.Abs(a.g-b.g) + Math.Abs(a.b-b.b) > 3) ++changed;
                    }
                    if (changed < 100) throw new InvalidOperationException("Density did not add visible roots: " + density);
                }
                report += "Density=" + density + "; ChangedPixels=" + changed + "\n";
                previousImage = pixels;
            }
            report += "PASS: density exceeds 12, and partial batches add distinct hairs.\n";
            File.WriteAllText("Temp/FurHairDensityValidation.txt", report);
            Debug.Log(report);
        }
        finally { UnityEngine.Object.DestroyImmediate(material); }
    }

    private static Color32[] Capture(GameObject target, Material solid, Material fur, bool connected, string filename)
    {
        var source = target.GetComponent<SkinnedMeshRenderer>();
        var optimized = target.GetComponent<FurShellRendererOptimized>();
        var legacy = target.GetComponent<CommandDrawFur2>();
        var preview = EditorSceneManager.NewPreviewScene();
        var mesh = new Mesh(); source.BakeMesh(mesh);
        var texture = new RenderTexture(1440,1080,24,RenderTextureFormat.ARGB32) { antiAliasing = 4 };
        var image = new Texture2D(1440,1080,TextureFormat.RGB24,false);
        var previous = RenderTexture.active;
        try
        {
            var surface = new GameObject("Fur preview surface");
            SceneManager.MoveGameObjectToScene(surface, preview);
            surface.layer = 31;
            surface.transform.SetPositionAndRotation(source.transform.position, source.transform.rotation);
            surface.transform.localScale = source.transform.lossyScale;
            surface.AddComponent<MeshFilter>().sharedMesh = mesh;
            surface.AddComponent<MeshRenderer>().sharedMaterial = solid;
            var cameraObject = new GameObject("Fur preview camera");
            SceneManager.MoveGameObjectToScene(cameraObject, preview);
            var camera = cameraObject.AddComponent<Camera>();
            camera.overrideSceneCullingMask = EditorSceneManager.GetSceneCullingMask(preview)
                | SceneCullingMasks.DefaultSceneCullingMask;
            camera.cullingMask = 1 << 31;
            camera.backgroundColor = new Color(0.12f,0.25f,0.43f,1);
            camera.clearFlags = CameraClearFlags.SolidColor;
            camera.fieldOfView = 35;
            camera.nearClipPlane = 0.01f; camera.farClipPlane = 100;
            camera.allowHDR = false; camera.allowMSAA = true;
            camera.targetTexture = texture; camera.enabled = false;
            var view = SceneView.lastActiveSceneView;
            var rotation = view ? view.camera.transform.rotation : Quaternion.identity;
            mesh.RecalculateBounds();
            var center = source.transform.TransformPoint(mesh.bounds.center);
            float radius = mesh.bounds.extents.magnitude * source.transform.lossyScale.x + optimized.FurLength * 0.65f;
            camera.transform.SetPositionAndRotation(center - rotation * Vector3.forward * radius / Mathf.Sin(17.5f * Mathf.Deg2Rad), rotation);
            var lightObject = new GameObject("Fur preview light");
            SceneManager.MoveGameObjectToScene(lightObject, preview);
            var light = lightObject.AddComponent<Light>(); light.type = LightType.Directional; light.cullingMask = 1 << 31;
            var main = GameObject.Find("Directional Light");
            light.transform.rotation = main ? main.transform.rotation : Quaternion.Euler(40,-30,0);
            light.intensity = main ? main.GetComponent<Light>().intensity : 1;
            light.color = main ? main.GetComponent<Light>().color : Color.white;
            light.shadows = LightShadows.Soft;
            int count = connected ? optimized.DrawCount : legacy.DrawCount;
            var matrices = new Matrix4x4[count]; var offsets = new float[count];
            for (int i = 0; i < count; ++i)
            {
                matrices[i] = Matrix4x4.TRS(source.transform.position,source.transform.rotation,source.transform.localScale);
                offsets[i] = (i + 1f) / count;
            }
            var block = new MaterialPropertyBlock();
            block.SetFloatArray("_Offset", offsets);
            block.SetMatrixArray("_PreviousLayerMatrix", matrices);
            block.SetFloat("_ShellCount", count);
            block.SetFloat("_FurLength", (connected ? optimized.FurLength : legacy.FurLength) * source.transform.lossyScale.x / 1.025f);
            texture.Create();
            if (connected)
            {
                // Exercise the actual runtime batching path, including tails.
                var draw = surface.AddComponent<FurShellRendererOptimized>();
                draw.sourceRenderer = surface.GetComponent<Renderer>();
                draw.strandMaterial = fur;
                draw.UseConnectedStrands = true;
                draw.DrawCount = count;
                draw.FurLength = optimized.FurLength;
                draw.FurTenacity = optimized.FurTenacity;
                draw.SendMessage("Update");
            }
            else Graphics.DrawMeshInstanced(mesh,0,fur,matrices,count,block,
                ShadowCastingMode.Off,true,31,camera);
            camera.Render();
            RenderTexture.active = texture;
            image.ReadPixels(new Rect(0,0,1440,1080),0,0); image.Apply();
            File.WriteAllBytes("Temp/" + filename,image.EncodeToPNG());
            return image.GetPixels32();
        }
        finally
        {
            RenderTexture.active = previous;
            texture.Release(); UnityEngine.Object.DestroyImmediate(texture);
            UnityEngine.Object.DestroyImmediate(image); UnityEngine.Object.DestroyImmediate(mesh);
            EditorSceneManager.ClosePreviewScene(preview);
        }
    }
}
