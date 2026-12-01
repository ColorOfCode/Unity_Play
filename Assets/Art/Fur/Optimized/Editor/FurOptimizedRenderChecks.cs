using System;
using System.IO;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;

public static class FurOptimizedRenderChecks
{
    [MenuItem("Tools/Fur/Run Opaque Base Render Check")]
    public static void Run()
    {
        RunFor("Fur_Base_Optimized.mat", "FurOpaqueBaseRenderCheck");
        RunFor("Fur_Base_LegacyOpaque.mat", "FurLegacyOpaqueBaseRenderCheck");
    }

    private static void RunFor(string materialName, string reportName)
    {
        var baseMaterial = AssetDatabase.LoadAssetAtPath<Material>(
            "Assets/Art/Fur/Optimized/" + materialName);
        if (!baseMaterial) throw new InvalidOperationException("Base material is missing: " + materialName);
        var preview = EditorSceneManager.NewPreviewScene();
        var material = new Material(baseMaterial);
        var transparentWhite = new Texture2D(2, 2, TextureFormat.RGBA32, false, true);
        var target = new RenderTexture(128, 128, 24, RenderTextureFormat.ARGB32)
        { antiAliasing = 1 };
        var readback = new Texture2D(128, 128, TextureFormat.RGBA32, false);
        var previous = RenderTexture.active;
        try
        {
            transparentWhite.SetPixels(new[] { new Color(1,1,1,0), new Color(1,1,1,0),
                new Color(1,1,1,0), new Color(1,1,1,0) });
            transparentWhite.Apply();
            material.SetTexture("_MainTex", transparentWhite);
            material.SetTexture("_FurMaskTex", Texture2D.blackTexture);
            material.SetColor("_Color", new Color(1,1,1,0));
            var quad = GameObject.CreatePrimitive(PrimitiveType.Quad);
            SceneManager.MoveGameObjectToScene(quad, preview);
            quad.layer = 31;
            quad.GetComponent<Renderer>().sharedMaterial = material;
            var cameraObject = new GameObject("Opaque base test camera");
            SceneManager.MoveGameObjectToScene(cameraObject, preview);
            var camera = cameraObject.AddComponent<Camera>();
            camera.overrideSceneCullingMask = EditorSceneManager.GetSceneCullingMask(preview);
            camera.cullingMask = 1 << 31;
            camera.transform.position = new Vector3(0,0,-2);
            camera.orthographic = true;
            camera.orthographicSize = 0.65f;
            camera.nearClipPlane = 0.1f;
            camera.farClipPlane = 10;
            camera.clearFlags = CameraClearFlags.SolidColor;
            camera.backgroundColor = new Color(1,0,1,0);
            camera.allowMSAA = false;
            camera.allowHDR = false;
            camera.targetTexture = target;
            camera.enabled = false;
            var lightObject = new GameObject("Opaque base test light");
            SceneManager.MoveGameObjectToScene(lightObject, preview);
            var light = lightObject.AddComponent<Light>();
            light.cullingMask = 1 << 31;
            light.type = LightType.Directional;
            light.intensity = 1;
            light.transform.rotation = Quaternion.identity;
            target.Create();
            camera.Render();
            RenderTexture.active = target;
            readback.ReadPixels(new Rect(0,0,128,128), 0, 0);
            readback.Apply();
            int holes = 0;
            // Entire central square is inside the quad, away from its silhouette.
            for (int y = 22; y < 106; ++y)
            for (int x = 22; x < 106; ++x)
            {
                Color pixel = readback.GetPixel(x,y);
                if (pixel.a < 0.99f || (pixel.r > 0.95f && pixel.b > 0.95f && pixel.g < 0.05f))
                    ++holes;
            }
            File.WriteAllBytes("Temp/" + reportName + ".png", readback.EncodeToPNG());
            string result = "OPAQUE_BASE_RENDER_CHECK\nAlbedoAlpha=0\nColorAlpha=0\nMask=Black"
                + "\nMSAA=Off\nCheckedInteriorPixels=7056\nTransparentOrClippedPixels=" + holes
                + "\nCenter=" + readback.GetPixel(64,64) + "\n";
            File.WriteAllText("Temp/" + reportName + ".txt", result);
            if (holes != 0) throw new InvalidOperationException(result);
            Debug.Log(result + "PASS: base remains solid with zero albedo/color alpha and a black fur mask.");
        }
        finally
        {
            RenderTexture.active = previous;
            UnityEngine.Object.DestroyImmediate(material);
            UnityEngine.Object.DestroyImmediate(transparentWhite);
            UnityEngine.Object.DestroyImmediate(readback);
            target.Release();
            UnityEngine.Object.DestroyImmediate(target);
            EditorSceneManager.ClosePreviewScene(preview);
        }
    }
}
