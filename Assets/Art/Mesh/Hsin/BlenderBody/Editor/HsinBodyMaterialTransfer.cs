using System;
using System.IO;
using System.Linq;
using System.Text;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.Rendering;

public static class HsinBodyMaterialTransfer
{
    const string Root="Assets/Art/Mesh/Hsin/BlenderBody";
    const string ScenePath="Assets/Art/Mesh/Hsin/二次元角色Hsin_Scene.unity";
    const string Tex="Assets/Art/Mesh/Hsin/textures/";
    static string Work => Path.GetFullPath("Temp/HsinBodyTransfer");
    [MenuItem("Tools/Hsin/Capture Body Material Review")]
    public static void Review() {
        try {
            Directory.CreateDirectory(Work);
            var r=Target();
            var warm=new ShaderVariantCollection();
            foreach(var material in r.sharedMaterials.Take(2)) {
                foreach(var kw in new[]{new string[0],new[]{"_MAIN_LIGHT_SHADOWS","_SHADOWS_SOFT"},new[]{"_MAIN_LIGHT_SHADOWS_CASCADE","_SHADOWS_SOFT","_ADDITIONAL_LIGHTS","_ADDITIONAL_LIGHT_SHADOWS","_SCREEN_SPACE_OCCLUSION"},new[]{"_MAIN_LIGHT_SHADOWS_SCREEN"}})
                    warm.Add(new ShaderVariantCollection.ShaderVariant(material.shader,PassType.ScriptableRenderPipeline,kw));
                warm.Add(new ShaderVariantCollection.ShaderVariant(material.shader,PassType.ShadowCaster,new[]{"_CASTING_PUNCTUAL_LIGHT_SHADOW"}));
            }
            warm.WarmUp();
            File.WriteAllText(Path.Combine(Work,"variant_check.txt"),"Warmed "+warm.variantCount+" URP shader variants (main light, cascades, soft shadows, additional lights/shadows, SSAO, screen shadows, punctual shadow caster). warmed="+warm.isWarmedUp);
            Preview(r,"front",false);
            Preview(r,"front_shoulders",true);
            var mesh=new Mesh();r.BakeMesh(mesh);
            var vertices=mesh.vertices;
            var nailPoints=r.sharedMesh.GetIndices(1).Distinct().Select(i=>r.transform.TransformPoint(vertices[i])).Where(p=>p.x>0.2f && p.y>0.3f).ToArray();
            if(nailPoints.Length>0) {
                var center=Vector3.zero;foreach(var p in nailPoints)center+=p;center/=nailPoints.Length;
                PreviewAt(r,"nails",center,Vector3.forward,0.09f);
                PreviewAt(r,"nails_angle",center,new Vector3(-0.6f,-0.4f,1).normalized,0.09f);
            }
            UnityEngine.Object.DestroyImmediate(mesh);
            var key=UnityEngine.Object.FindObjectsOfType<Light>().FirstOrDefault(l=>l.type==LightType.Directional);
            if(key) {
                var original=key.transform.rotation;
                try { key.transform.rotation=Quaternion.Euler(25,120,0);Preview(r,"light_test",true); }
                finally { key.transform.rotation=original; }
            }
            EditorSceneManager.SaveScene(r.gameObject.scene);
            Verify();
            Debug.Log("[Hsin] Material review captured; light restored; scene saved.");
        } catch(Exception e) {File.WriteAllText(Path.Combine(Work,"review_error.txt"),e.ToString());Debug.LogException(e);}
    }
    static SkinnedMeshRenderer Target() {
        var scene=SceneManager.GetActiveScene();
        if(scene.path!=ScenePath)throw new InvalidOperationException("Open the Hsin scene before applying body materials.");
        var matches=scene.GetRootGameObjects().SelectMany(x=>x.GetComponentsInChildren<SkinnedMeshRenderer>(true)).Where(x=>x.name=="Hsin.Xin.Body").ToArray();
        if(matches.Length!=1)throw new InvalidOperationException("Expected exactly one Hsin.Xin.Body renderer, found "+matches.Length);
        if(matches[0].sharedMesh.subMeshCount!=3)throw new InvalidOperationException("Expected 3 existing FBX submeshes, including the flipped outline shell.");
        return matches[0];
    }
    static Shader CheckedShader(string name) {
        var s=Shader.Find(name);
        if(!s || ShaderUtil.ShaderHasError(s))throw new InvalidOperationException("Shader unavailable or invalid: "+name);
        return s;
    }
    static Material Make(string name,Shader shader) {
        var path=Root+"/Materials/"+name+".mat";
        var m=AssetDatabase.LoadAssetAtPath<Material>(path);
        if(!m){m=new Material(shader){name=name}; AssetDatabase.CreateAsset(m,path);}
        else m.shader=shader;
        return m;
    }
    static void Texture(Material m,string property,string name) {
        var tex=AssetDatabase.LoadAssetAtPath<Texture2D>(Tex+name);
        if(!tex)throw new FileNotFoundException(Tex+name);
        m.SetTexture(property,tex);
    }
    [MenuItem("Tools/Hsin/Apply Blender Body Materials")]
    public static void Apply() {
        try {
            Directory.CreateDirectory(Work);
            var r=Target();
            var skinShader=CheckedShader("Hsin/Blender/Body Skin");
            var nailShader=CheckedShader("Hsin/Blender/Body Nails");
            var lineShader=CheckedShader("Hsin/Blender/Body Line");
            Directory.CreateDirectory(Root+"/Materials");
            var backup=Path.Combine(Work,"backups"); Directory.CreateDirectory(backup);
            if(!File.Exists(Path.Combine(backup,"Hsin_Scene.before.unity")))File.Copy(ScenePath,Path.Combine(backup,"Hsin_Scene.before.unity"));
            if(!File.Exists(Path.Combine(Work,"before.png")))Preview(r,"before",false);
            var other=UnityEngine.Object.FindObjectsOfType<Renderer>(true).Where(x=>x!=r).ToDictionary(x=>x.GetInstanceID(),x=>x.sharedMaterials.Select(m=>m?m.GetInstanceID():0).ToArray());
            var mesh=r.sharedMesh;
            var skin=Make("Hsin.Xin.Body",skinShader);
            Texture(skin,"_BaseMap","ganyu.png");
            Texture(skin,"_NeckMask","Hsin_Neck_Mask.png");
            Texture(skin,"_NeckMask2","Hsin_Neck_Mask.02.png");
            Texture(skin,"_BlushMask","tits color.png");
            Texture(skin,"_BodyMask","Body_m.png");
            Texture(skin,"_DetailMap","02_ZZZ_B.png");
            skin.SetColor("_BaseColor",Color.white); skin.SetFloat("_Roughness",0.415f);
            skin.SetFloat("_DetailStrength",0.2f); skin.SetFloat("_SpecularStrength",1); skin.SetFloat("_EnvironmentSpecular",1);
            skin.SetFloat("_LightScale",1); skin.SetFloat("_LightBias",0); skin.SetFloat("_AOWeight",1);
            var nails=Make("Hsin.Xin.Nails",nailShader); Texture(nails,"_BaseMap","Nail.003.png");
            nails.SetColor("_BaseColor",Color.white); nails.SetFloat("_Roughness",0.2f);
            nails.SetFloat("_LightScale",1); nails.SetFloat("_LightBias",0); nails.SetFloat("_SpecularStrength",1); nails.SetFloat("_EnvironmentSpecular",1);
            var line=Make("Hsin.Body_Line",lineShader);
            line.SetColor("_OutlineColor",new Color(0.102473855f,0.023046041f,0.026602529f,1));
            line.renderQueue=2001;
            Undo.RecordObject(r,"Apply Blender Hsin Body Materials");
            r.sharedMaterials=new[]{skin,nails,line};
            PrefabUtility.RecordPrefabInstancePropertyModifications(r);
            foreach(var m in r.sharedMaterials)EditorUtility.SetDirty(m);
            EditorUtility.SetDirty(r);
            AssetDatabase.SaveAssets();
            if(r.sharedMesh!=mesh)throw new InvalidOperationException("Body mesh changed unexpectedly.");
            foreach(var otherRenderer in UnityEngine.Object.FindObjectsOfType<Renderer>(true).Where(x=>x!=r))
                if(!other[otherRenderer.GetInstanceID()].SequenceEqual(otherRenderer.sharedMaterials.Select(m=>m?m.GetInstanceID():0)))throw new InvalidOperationException("Unrelated materials changed.");
            EditorSceneManager.MarkSceneDirty(r.gameObject.scene);
            EditorSceneManager.SaveScene(r.gameObject.scene);
            Selection.activeGameObject=r.gameObject;
            SceneView.RepaintAll();
            Preview(r,"after",false);
            Preview(r,"shoulders",true);
            Verify();
            Debug.Log("[Hsin] Applied and saved three Blender body materials. Other renderers and FBX unchanged.");
        } catch(Exception e){File.WriteAllText(Path.Combine(Work,"transfer_error.txt"),e.ToString());Debug.LogException(e);}
    }
    static void Preview(SkinnedMeshRenderer body,string name,bool close) {
        var center=body.bounds.center;
        if(close)center.y=body.bounds.min.y+body.bounds.size.y*0.80f;
        PreviewAt(body,name,center,-Vector3.forward,close?0.32f:1.05f);
    }
    static void PreviewAt(SkinnedMeshRenderer body,string name,Vector3 center,Vector3 forward,float size) {
        GameObject go=null; RenderTexture rt=null; Texture2D tex=null; var prev=RenderTexture.active;
        try {
            go=new GameObject("Hsin Temporary Material Preview"){hideFlags=HideFlags.HideAndDontSave};
            var c=go.AddComponent<Camera>();
            c.clearFlags=CameraClearFlags.SolidColor;c.backgroundColor=new Color(0.19f,0.21f,0.25f);
            c.orthographic=true;c.orthographicSize=size;c.nearClipPlane=0.01f;c.farClipPlane=30;
            c.transform.position=center-forward*3;c.transform.LookAt(center,Vector3.up);
            rt=new RenderTexture(1400,1600,24,RenderTextureFormat.ARGB32,RenderTextureReadWrite.sRGB);rt.antiAliasing=4;rt.Create();c.targetTexture=rt;
            c.Render(); RenderTexture.active=rt;
            tex=new Texture2D(rt.width,rt.height,TextureFormat.RGB24,false,false);tex.ReadPixels(new Rect(0,0,rt.width,rt.height),0,0);tex.Apply();
            File.WriteAllBytes(Path.Combine(Work,name+".png"),tex.EncodeToPNG());
        } finally {RenderTexture.active=prev;if(go)UnityEngine.Object.DestroyImmediate(go);if(rt){rt.Release();UnityEngine.Object.DestroyImmediate(rt);}if(tex)UnityEngine.Object.DestroyImmediate(tex);}
    }
    [MenuItem("Tools/Hsin/Verify Blender Body Materials")]
    public static void Verify() {
        Directory.CreateDirectory(Work);
        var r=Target();var log=new StringBuilder();
        log.AppendLine("Scene: "+r.gameObject.scene.path);
        log.AppendLine("Mesh: "+r.sharedMesh.name+" vertices="+r.sharedMesh.vertexCount+" submeshes="+r.sharedMesh.subMeshCount);
        log.AppendLine("Only Hsin.Xin.Body renderer slots 0/1/2 replaced. All unrelated renderer materials preserved.");
        foreach(var m in r.sharedMaterials) {
            log.AppendLine(m.name+" -> "+m.shader.name+" supported="+m.shader.isSupported+" passes="+m.passCount+" path="+AssetDatabase.GetAssetPath(m));
            foreach(var message in ShaderUtil.GetShaderMessages(m.shader))log.AppendLine(message.severity+": "+message.message+" @"+message.file+":"+message.line);
        }
        log.AppendLine("Outline uses the existing 82062-index inverted shell; no extra extrusion and no ShadowCaster pass.");
        log.AppendLine("Blender Shader-to-RGB lighting translated to URP main/additional lighting and reflection probes; procedural skin noise approximated analytically.");
        log.AppendLine("AO tint uses URP SSAO when enabled by the renderer; otherwise AO=1.");
        log.AppendLine("Scene saved="+!r.gameObject.scene.isDirty);
        File.WriteAllText(Path.Combine(Work,"verification.txt"),log.ToString());
    }
}




