using System;
using UnityEngine;
using UnityEngine.Rendering;

/// <summary>
/// The source renderer draws the solid base. This component draws only shells.
/// Keeps the legacy layer-following and per-frame BakeMesh approach deliberately.
/// </summary>
[ExecuteAlways, DisallowMultipleComponent, RequireComponent(typeof(Renderer))]
public sealed class FurShellRendererOptimized : MonoBehaviour
{
    public Material shellMaterial;
    [Tooltip("Connected ribbon strands for geometry-shader capable platforms (DX11).")]
    public Material strandMaterial;
    public bool UseConnectedStrands = true;
    public Renderer sourceRenderer;
    [Range(1, 1023)] public int DrawCount = 30;
    [Min(0)] public float FurLength = 0.3f;
    public float FurTenacity = 0.5f;

    private Mesh mesh;
    private SkinnedMeshRenderer skinned;
    private bool ownsMesh;
    private Matrix4x4[] matrices;
    private Matrix4x4[] previousLayerMatrices;
    private float[] offsets;
    private MaterialPropertyBlock block;
    private MaterialPropertyBlock strandBlock;
    private Matrix4x4[] drawMatrices;
    private Matrix4x4[] drawPreviousMatrices;
    private float[] drawOffsets;
    private float[] drawHairStarts;
    // Matches forcemaxcount in FurConnectedStrands.shader; density is unbounded.
    private const int StrandInstancesPerDraw = 128;
    private static readonly int OffsetId = Shader.PropertyToID("_Offset");
    private static readonly int LengthId = Shader.PropertyToID("_FurLength");

    private void OnEnable()
    {
        if (!sourceRenderer) sourceRenderer = GetComponent<Renderer>();
        skinned = sourceRenderer as SkinnedMeshRenderer;
        block = new MaterialPropertyBlock();
        if (!skinned)
        {
            var filter = sourceRenderer ? sourceRenderer.GetComponent<MeshFilter>() : null;
            mesh = filter ? filter.sharedMesh : null;
        }
    }

    private void Update()
    {
        bool connected = UseConnectedStrands && strandMaterial && SystemInfo.supportsGeometryShaders;
        Material drawMaterial = connected ? strandMaterial : shellMaterial;
        if (!sourceRenderer || !sourceRenderer.enabled || !drawMaterial || !drawMaterial.enableInstancing)
            return;
        int count = Mathf.Clamp(DrawCount, 1, 1023);
        Transform target = sourceRenderer.transform;
        if (matrices == null || matrices.Length != count)
        {
            matrices = new Matrix4x4[count];
            previousLayerMatrices = new Matrix4x4[count];
            offsets = new float[count];
            for (int i = 0; i < count; ++i)
            {
                matrices[i] = Matrix4x4.TRS(target.position, target.rotation, target.localScale);
                offsets[i] = (i + 1f) / count;
            }
        }

        // Preserve the original whole-layer lag rather than replacing dynamics.
        for (int i = 0; i < count; ++i)
        {
            float speed = (count - i) * (1f / count) * FurTenacity;
            Vector3 previousPosition = matrices[i].GetColumn(3);
            matrices[i] = Matrix4x4.TRS(
                Vector3.Lerp(previousPosition, target.position, speed * Time.deltaTime * 120f),
                Quaternion.Lerp(matrices[i].rotation, target.rotation, speed * Time.deltaTime * 120f),
                Vector3.Lerp(matrices[i].lossyScale, target.localScale, count));
        }
        if (skinned)
        {
            if (!ownsMesh)
            {
                mesh = new Mesh { name = "Fur optimized baked mesh", hideFlags = HideFlags.HideAndDontSave };
                ownsMesh = true;
            }
            skinned.BakeMesh(mesh);
        }
        if (!mesh) return;
        if (block == null) block = new MaterialPropertyBlock();
        block.Clear();
        block.SetFloatArray(OffsetId, offsets);
        block.SetFloat(LengthId, FurLength * transform.lossyScale.x / 1.025f);
        for (int i = 0; i < count; ++i)
            previousLayerMatrices[i] = i == 0 ? target.localToWorldMatrix : matrices[i - 1];
        block.SetMatrixArray("_PreviousLayerMatrix", previousLayerMatrices);
        block.SetFloat("_ShellCount", count);
        if (connected) DrawConnectedStrands(drawMaterial, count);
        else Graphics.DrawMeshInstanced(mesh, 0, drawMaterial, matrices, count, block,
            ShadowCastingMode.On, true, gameObject.layer);
    }

    private void DrawConnectedStrands(Material drawMaterial, int layerCount)
    {
        float density = drawMaterial.GetFloat("_HairsPerTriangle");
        if (float.IsNaN(density) || float.IsInfinity(density)) return;
        double hairCount = Math.Max(1.0, Math.Floor((double)density));
        double batches = Math.Ceiling(hairCount / 12.0);
        double totalInstances = batches * layerCount;
        int capacity = (int)Math.Min(StrandInstancesPerDraw, totalInstances);
        if (strandBlock == null || drawMatrices == null || drawMatrices.Length != capacity)
        {
            drawMatrices = new Matrix4x4[capacity];
            drawPreviousMatrices = new Matrix4x4[capacity];
            drawOffsets = new float[capacity];
            drawHairStarts = new float[capacity];
            // Property-block arrays retain their initial capacity, so recreate
            // this block when changing the size of the staging arrays.
            strandBlock = new MaterialPropertyBlock();
        }
        for (double first = 0; first < totalInstances; first += capacity)
        {
            int drawCount = (int)Math.Min(capacity, totalInstances - first);
            for (int i = 0; i < drawCount; ++i)
            {
                double instance = first + i;
                int layer = (int)(instance % layerCount);
                drawMatrices[i] = matrices[layer];
                drawPreviousMatrices[i] = previousLayerMatrices[layer];
                drawOffsets[i] = offsets[layer];
                drawHairStarts[i] = (float)(Math.Floor(instance / layerCount) * 12.0);
            }
            strandBlock.Clear();
            strandBlock.SetFloatArray(OffsetId, drawOffsets);
            strandBlock.SetMatrixArray("_PreviousLayerMatrix", drawPreviousMatrices);
            strandBlock.SetFloatArray("_HairBatchStart", drawHairStarts);
            strandBlock.SetFloat("_ShellCount", layerCount);
            strandBlock.SetFloat(LengthId, FurLength * transform.lossyScale.x / 1.025f);
            Graphics.DrawMeshInstanced(mesh, 0, drawMaterial, drawMatrices, drawCount,
                strandBlock, ShadowCastingMode.On, true, gameObject.layer);
        }
    }

    private void OnDisable()
    {
        if (ownsMesh && mesh)
        {
            if (Application.isPlaying) Destroy(mesh);
            else DestroyImmediate(mesh);
        }
        mesh = null;
        ownsMesh = false;
        matrices = null;
    }
}
