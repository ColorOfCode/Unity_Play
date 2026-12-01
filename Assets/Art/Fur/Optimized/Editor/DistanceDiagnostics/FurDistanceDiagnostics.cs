using System;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.SceneManagement;

public static class FurDistanceDiagnostics
{
    private const string Folder = "Temp/FurDistance";

    [MenuItem("Tools/Fur/Diagnose Distance Brightness")]
    public static void Run()
    {
        Directory.CreateDirectory(Folder);
        var scene = EditorSceneManager.GetActiveScene();
        var candidates = scene.GetRootGameObjects().SelectMany(x => x.GetComponentsInChildren<CommandDrawFur2>(true));
        var source = candidates.FirstOrDefault(x => x.isActiveAndEnabled)
            ?? candidates.FirstOrDefault(x => x.gameObject.activeInHierarchy);
        if (!source || !source.material) throw new InvalidOperationException("No legacy fur source found.");
        var shader = Shader.Find("Hidden/FurDistance/Diagnostic");
        if (!shader) throw new InvalidOperationException("Diagnostic shader not imported.");
        var material = new Material(source.material) { shader = shader, enableInstancing = true };
        string report = "FUR_DISTANCE_DIAGNOSTICS\nNoise=" + material.GetTexture("_Furnoise").name + "\n";
        try
        {
            material.SetFloat("_DistanceAlphaOnly", 1);
            material.SetFloat("_FurMadkpow", 1);
            material.SetTexture("_FurMaskTex", Texture2D.whiteTexture);
            material.SetFloat("_FurLength", 0);
            foreach (float height in new[] { 0.3f, 0.5f, 0.65f })
            foreach (bool fixedLod in new[] { false, true })
            {
                material.SetFloat("_DistanceFixedLod", fixedLod ? 1 : 0);
                double near = Quad(material, height, 0.55f);
                double far = Quad(material, height, 2.2f);
                report += "Alpha Height=" + height + "; FixedLOD=" + fixedLod
                    + "; Near=" + near.ToString("F6") + "; Far=" + far.ToString("F6")
                    + "; Change=" + ((far / Math.Max(near, 0.000001) - 1) * 100).ToString("F2") + "%\n";
            }
            UnityEngine.Object.DestroyImmediate(material);
            material = new Material(source.material) { shader = shader, enableInstancing = true };
            material.SetFloat("_DistanceAlphaOnly", 0);
            foreach (bool fixedLod in new[] { false, true })
            {
                material.SetFloat("_DistanceFixedLod", fixedLod ? 1 : 0);
                var label = fixedLod ? "FixedLOD" : "Current";
                double near = Model(source, material, 1f, label + "_Near");
                double far = Model(source, material, 3.5f, label + "_Far");
                report += "Model " + label + "; Near=" + near.ToString("F6") + "; Far=" + far.ToString("F6")
                    + "; Change=" + ((far / Math.Max(near, 0.000001) - 1) * 100).ToString("F2") + "%\n";
            }
            UnityEngine.Object.DestroyImmediate(material);
            material = new Material(source.material) { enableInstancing = true };
            double appliedNear = Model(source, material, 1f, "Applied_Near");
            double appliedFar = Model(source, material, 3.5f, "Applied_Far");
            report += "Model Applied; Near=" + appliedNear.ToString("F6") + "; Far=" + appliedFar.ToString("F6")
                + "; Change=" + ((appliedFar / Math.Max(appliedNear, 0.000001) - 1) * 100).ToString("F2") + "%\n";
            var productionErrors = ShaderUtil.GetShaderMessages(material.shader).Where(x => x.severity.ToString() == "Error").ToArray();
            if (productionErrors.Length != 0) throw new InvalidOperationException(string.Join("; ", productionErrors.Select(x => x.message)));
            var errors = ShaderUtil.GetShaderMessages(shader).Where(x => x.severity.ToString() == "Error").ToArray();
            if (errors.Length != 0) throw new InvalidOperationException(string.Join("; ", errors.Select(x => x.message)));
            File.WriteAllText(Folder + "/Report.txt", report);
            Debug.Log(report);
        }
        finally { if (material) UnityEngine.Object.DestroyImmediate(material); }
    }

    private static Camera CameraFor(Scene scene, RenderTexture target)
    {
        var go = new GameObject("Distance diagnostic camera");
        SceneManager.MoveGameObjectToScene(go, scene);
        var camera = go.AddComponent<Camera>();
        camera.enabled = false;
        camera.overrideSceneCullingMask = EditorSceneManager.GetSceneCullingMask(scene)
            | SceneCullingMasks.DefaultSceneCullingMask;
        camera.cullingMask = 1 << 31;
        camera.clearFlags = CameraClearFlags.SolidColor;
        camera.backgroundColor = Color.black;
        camera.allowHDR = false;
        camera.allowMSAA = false;
        camera.nearClipPlane = 0.01f;
        camera.farClipPlane = 200;
        camera.targetTexture = target;
        return camera;
    }
    private static Color32[] Read(Camera camera, RenderTexture target, Texture2D image)
    {
        camera.Render();
        RenderTexture.active = target;
        image.ReadPixels(new Rect(0, 0, target.width, target.height), 0, 0);
        image.Apply();
        return image.GetPixels32();
    }
    private static double Luminance(Color32 pixel)
    {
        return (pixel.r * 0.2126 + pixel.g * 0.7152 + pixel.b * 0.0722) / 255.0;
    }
    private static double Quad(Material material, float height, float orthoSize)
    {
        const int size = 1024;
        var preview = EditorSceneManager.NewPreviewScene();
        var target = new RenderTexture(size,size,24,RenderTextureFormat.ARGB32);
        var image = new Texture2D(size,size,TextureFormat.RGB24,false);
        var previous = RenderTexture.active;
        try
        {
            var primitive = GameObject.CreatePrimitive(PrimitiveType.Quad);
            var mesh = primitive.GetComponent<MeshFilter>().sharedMesh;
            primitive.SetActive(false);
            SceneManager.MoveGameObjectToScene(primitive, preview);
            var camera = CameraFor(preview, target);
            camera.orthographic = true;
            camera.orthographicSize = orthoSize;
            camera.transform.position = new Vector3(0,0,-3);
            var block = new MaterialPropertyBlock();
            block.SetFloatArray("_Offset", new[] { height });
            block.SetFloat("_FurLength", 0);
            target.Create();
            Graphics.DrawMeshInstanced(mesh,0,material,new[] { Matrix4x4.identity },1,block,
                ShadowCastingMode.Off,false,31,camera);
            var pixels = Read(camera,target,image);
            int half = (int)(size / (2f * orthoSize) * 0.25f);
            double sum = 0; int samples = 0;
            for (int y = size/2-half; y < size/2+half; ++y)
            for (int x = size/2-half; x < size/2+half; ++x)
            { sum += Luminance(pixels[y*size+x]); ++samples; }
            return sum / samples;
        }
        finally
        {
            RenderTexture.active = previous;
            target.Release(); UnityEngine.Object.DestroyImmediate(target);
            UnityEngine.Object.DestroyImmediate(image);
            EditorSceneManager.ClosePreviewScene(preview);
        }
    }
    private static double Model(CommandDrawFur2 source, Material material, float distanceScale, string label)
    {
        const int size = 1024;
        var renderer = source.GetComponent<SkinnedMeshRenderer>();
        var preview = EditorSceneManager.NewPreviewScene();
        var mesh = new Mesh(); renderer.BakeMesh(mesh); mesh.RecalculateBounds();
        var target = new RenderTexture(size,size,24,RenderTextureFormat.ARGB32);
        var image = new Texture2D(size,size,TextureFormat.RGB24,false);
        var maskMaterial = new Material(Shader.Find("Universal Render Pipeline/Unlit"));
        maskMaterial.SetColor("_BaseColor", Color.white);
        var previous = RenderTexture.active;
        try
        {
            var surface = new GameObject("Diagnostic base");
            SceneManager.MoveGameObjectToScene(surface,preview); surface.layer = 31;
            surface.transform.SetPositionAndRotation(renderer.transform.position,renderer.transform.rotation);
            surface.transform.localScale = renderer.transform.lossyScale;
            surface.AddComponent<MeshFilter>().sharedMesh = mesh;
            var root = surface.AddComponent<MeshRenderer>(); root.sharedMaterial = source.baseMaterial;
            var camera = CameraFor(preview,target);
            camera.fieldOfView = 35;
            var view = SceneView.lastActiveSceneView;
            var rotation = view ? view.camera.transform.rotation : Quaternion.identity;
            var center = renderer.transform.TransformPoint(mesh.bounds.center);
            float radius = mesh.bounds.extents.magnitude * renderer.transform.lossyScale.x + source.FurLength * 0.7f;
            float distance = radius / Mathf.Sin(17.5f * Mathf.Deg2Rad) * distanceScale;
            camera.transform.SetPositionAndRotation(center - rotation * Vector3.forward * distance,rotation);
            var lightGo = new GameObject("Diagnostic light");
            SceneManager.MoveGameObjectToScene(lightGo,preview);
            var light = lightGo.AddComponent<Light>(); light.type = LightType.Directional;
            light.cullingMask = 1 << 31;
            var main = GameObject.Find("Directional Light");
            light.transform.rotation = main ? main.transform.rotation : Quaternion.Euler(40,-30,0);
            light.intensity = main ? main.GetComponent<Light>().intensity : 1;
            light.color = main ? main.GetComponent<Light>().color : Color.white;
            int count = Mathf.Clamp(source.DrawCount,1,1023);
            var matrices = new Matrix4x4[count]; var offsets = new float[count];
            for (int i=0;i<count;++i)
            {
                matrices[i] = Matrix4x4.TRS(renderer.transform.position,renderer.transform.rotation,renderer.transform.localScale);
                offsets[i] = (i+1f)/count;
            }
            var block = new MaterialPropertyBlock(); block.SetFloatArray("_Offset",offsets);
            block.SetFloat("_FurLength",source.FurLength * renderer.transform.lossyScale.x / 1.025f);
            target.Create();
            Graphics.DrawMeshInstanced(mesh,0,material,matrices,count,block,ShadowCastingMode.Off,true,31,camera);
            var colors = Read(camera,target,image);
            File.WriteAllBytes(Folder+"/"+label+".png",image.EncodeToPNG());
            surface.layer=30; root.sharedMaterial=maskMaterial; camera.cullingMask=1<<30;
            var mask = Read(camera,target,image);
            double sum=0;int samples=0;
            for(int i=0;i<mask.Length;++i) if(mask[i].r>250 && mask[i].g>250 && mask[i].b>250)
            {sum+=Luminance(colors[i]);++samples;}
            return samples>0?sum/samples:0;
        }
        finally
        {
            RenderTexture.active=previous;
            target.Release();UnityEngine.Object.DestroyImmediate(target);
            UnityEngine.Object.DestroyImmediate(image);UnityEngine.Object.DestroyImmediate(maskMaterial);
            UnityEngine.Object.DestroyImmediate(mesh);EditorSceneManager.ClosePreviewScene(preview);
        }
    }
}
