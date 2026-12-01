using System;
using UnityEngine;
using UnityEngine.Rendering;
using System.Collections;
using Microsoft.Win32;
using Object = UnityEngine.Object;

[RequireComponent(typeof(Renderer))]
[ExecuteAlways]
public class CommandDrawFur2 : MonoBehaviour
{
    //GPU instancing材质
    public Material material;
    [Tooltip("Solid first layer. The original material above still draws the fur shells.")]
    public Material baseMaterial;
    private Material runtimeBaseMaterial;
    private Material[] previousRendererMaterials;
    //GPU instancing网格
    private Mesh mesh;
    public Renderer render;
    private SkinnedMeshRenderer skinnedMeshRenderer;
    private bool isSkinMesh = false;
    public Renderer render2;

    //观察摄像机
    private Camera m_Camera;
    private CameraEvent cameraEvent = CameraEvent.AfterForwardOpaque;
    private CameraEvent preEvent = CameraEvent.AfterForwardOpaque;
    public int DrawCount = 30;
    public float FurLength = 0.3f; //毛发默认长度
    public Matrix4x4[] m_atrix4x4s;
    public float[] offsets;
    static int offsetId = Shader.PropertyToID("_Offset");
    public float FurTenacity = 0.5f;
    public bool EnableDynamicFur = true;

    MaterialPropertyBlock block;

    void InitData()
    {
        DrawCount = Mathf.Max(1, DrawCount);
        if (m_atrix4x4s == null || m_atrix4x4s.Length != DrawCount
            || offsets == null || offsets.Length != DrawCount)
        {
            m_atrix4x4s = new Matrix4x4[DrawCount];
            offsets = new float[DrawCount];
            ResetLayerTransforms();
            //layers = new GameObject[DrawCount];
        }

        if(material != null)
        {
            material.SetFloat("_FurLength",  FurLength * transform.lossyScale.x / 1.025f);
        }  
    }
    
    void OnEnable()
    {
        InitializeRenderer();
        ResetLayerTransforms();
        ApplyOpaqueBase();
    }

    void Start()
    {
        InitializeRenderer();
        ApplyOpaqueBase();
    }

    void InitializeRenderer()
    {
        preEvent = cameraEvent;
        if (block == null)
        {
            block = new MaterialPropertyBlock();
        }
        var filer = GetComponent<MeshFilter>();
        if (filer != null)
        {
            mesh = filer.sharedMesh;
            render = GetComponent<MeshRenderer>();
            //render2= GetComponent<MeshRenderer>();
        }
        else
        {
            skinnedMeshRenderer = GetComponent<SkinnedMeshRenderer>();
            render = skinnedMeshRenderer;
            //render2 = skinnedMeshRenderer;
            isSkinMesh = true;
        }
        if (material == null)
        {
            material = render.sharedMaterial;
        }
        if (m_Camera == null)
        {
            m_Camera = Camera.main;
        }
        InitData();
    }

    private void ApplyOpaqueBase()
    {
        if (render == null || material == null) return;
        Material solid = baseMaterial;
        if (solid == null)
        {
            Shader shader = Shader.Find("Fur/Legacy/Opaque Base");
            if (shader == null) return;
            if (runtimeBaseMaterial == null)
            {
                runtimeBaseMaterial = new Material(material)
                {
                    name = material.name + " (opaque base)",
                    shader = shader,
                    hideFlags = HideFlags.HideAndDontSave
                };
                runtimeBaseMaterial.renderQueue = -1;
                Color tint = runtimeBaseMaterial.GetColor("_Color");
                tint.a = 1f;
                runtimeBaseMaterial.SetColor("_Color", tint);
            }
            solid = runtimeBaseMaterial;
        }
        if (render.sharedMaterial == solid) return;
        if (previousRendererMaterials == null) previousRendererMaterials = render.sharedMaterials;
        Material[] materials = render.sharedMaterials;
        if (materials.Length == 0) return;
        materials[0] = solid;
        render.sharedMaterials = materials;
    }

    void OnDisable()
    {
        if (render != null && previousRendererMaterials != null
            && (render.sharedMaterial == baseMaterial || render.sharedMaterial == runtimeBaseMaterial))
            render.sharedMaterials = previousRendererMaterials;
        previousRendererMaterials = null;
        if (runtimeBaseMaterial != null)
        {
            if (Application.isPlaying) Destroy(runtimeBaseMaterial);
            else DestroyImmediate(runtimeBaseMaterial);
            runtimeBaseMaterial = null;
        }
    }

    private void GetBakedMesh()
    {
        if (!isSkinMesh)
        {
            return;
        }

        if (mesh == null)
        {
            mesh = new Mesh();
        }
        
        if(skinnedMeshRenderer != null)
        {
            skinnedMeshRenderer.BakeMesh(mesh);
        }
    }

    private void ResetLayerTransforms()
    {
        if (render == null || m_atrix4x4s == null) return;
        Transform target = render.transform;
        Matrix4x4 current = Matrix4x4.TRS(target.position, target.rotation, target.localScale);
        for (int i = 0; i < m_atrix4x4s.Length; ++i)
            m_atrix4x4s[i] = current;
    }

    void updatePos()
    {
        int count = m_atrix4x4s.Length;
        Transform target = render.transform;
        // Match FurShellRendererOptimized's whole-layer Tenacity following.
        for (int i = 0; i < count; ++i)
        {
            float speed = (count - i) * (1f / count) * FurTenacity;
            Vector3 previousPosition = m_atrix4x4s[i].GetColumn(3);
            m_atrix4x4s[i] = Matrix4x4.TRS(
                Vector3.Lerp(previousPosition, target.position, speed * Time.deltaTime * 120f),
                Quaternion.Lerp(m_atrix4x4s[i].rotation, target.rotation, speed * Time.deltaTime * 120f),
                Vector3.Lerp(m_atrix4x4s[i].lossyScale, target.localScale, count));
        }
    }
    
    void updateOffset()
    {
        if (block == null)
            return;

        for (int i = 0; i < DrawCount; i++)
        {
            float temp = (float)(i + 1);
            offsets[i] = Mathf.Lerp(0f, 1f, temp / DrawCount);
        }
        block.Clear();
        block.SetFloatArray(offsetId, offsets);
    }
    
    void OnDestroy()
    {
        if (Application.isPlaying)
        {
            if (isSkinMesh && mesh != null)
            {
                GameObject.Destroy(mesh);
                mesh = null;
            }
        }
    }

    private void RenderMesh()
    {

        if (material && material.enableInstancing) //GraphicsForDrawMeshInstanced();
        {
            updatePos();
            updateOffset();
            GetBakedMesh();
            Graphics.DrawMeshInstanced(mesh, 0, material, m_atrix4x4s, m_atrix4x4s.Length, block, ShadowCastingMode.Off,
                true, gameObject.layer);
        }
    }
    void Update()
    {
        InitData();
        ApplyOpaqueBase();
        RenderMesh();
        //UpdateShell_Move();
        preEvent = cameraEvent;
    }

    //备份
    //m_atrix4x4s[i] = render.transform.localToWorldMatrix;
    // if (scale.x != 1f)
    // {
    // Matrix4x4 scaleMatrix = Matrix4x4.Scale(new Vector3(1f / scale.x, 1f / scale.y, 1f / scale.z));
    // }
    //Matrix4x4 RotateMatrix = Matrix4x4.Rotate(rotation);
    //Matrix4x4 PosMatrix = Matrix4x4.Translate(Vector3.Lerp(m_atrix4x4s[i].GetColumn(3), render.transform.position,  lerpSpeed * Time.deltaTime *60));
    //m_atrix4x4s[i] = Matrix4x4.TRS(new Vector3(0,0,0), Quaternion.Euler(0,0,0), new Vector3(1,1,1));
    //m_atrix4x4s[i] = m_atrix4x4s[i] *  scaleMatrix ;
    //m_atrix4x4s[i] = Matrix4x4.TRS(pos, rotation, scale);
 
}
