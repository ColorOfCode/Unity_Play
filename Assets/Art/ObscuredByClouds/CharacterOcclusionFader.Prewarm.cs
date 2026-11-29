using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;

namespace ObscuredByClouds.Gameplay
{
    public sealed partial class CharacterOcclusionFader
    {
        sealed class FadeWarmup
        {
            public int key;
            public Material original, faded;
            public Mesh mesh;
            public int submesh;
            public OcclusionFadeTarget configuration;
        }
        readonly List<FadeWarmup> fadeWarmups = new List<FadeWarmup>();
        readonly HashSet<int> queuedFadeStates = new HashSet<int>();
        readonly HashSet<int> warmedFadeStates = new HashSet<int>();
        readonly Dictionary<TreeTemplate, Stack<Group>> preparedTreeVisuals = new Dictionary<TreeTemplate, Stack<Group>>();

        static bool WantsOcclusionPrewarm(OcclusionFadeTarget configuration)
        {
            return configuration && configuration.enabled && configuration.allowFade && configuration.prewarmOcclusion;
        }
        void StartOcclusionPrewarm()
        {
            RenderPipelineManager.endCameraRendering -= WarmOcclusionStates;
            RenderPipelineManager.endCameraRendering += WarmOcclusionStates;
        }
        void StopOcclusionPrewarm()
        {
            RenderPipelineManager.endCameraRendering -= WarmOcclusionStates;
            fadeWarmups.Clear(); queuedFadeStates.Clear(); warmedFadeStates.Clear();
        }
        void PrewarmGroup(Group group)
        {
            if (!WantsOcclusionPrewarm(group.configuration)) return;
            // Build each unique query mesh before the first character intersection.
            foreach (var renderer in group.renderers)
            {
                if (!renderer) continue;
                var filter = renderer.GetComponent<MeshFilter>();
                if (filter && filter.sharedMesh) GetGeometry(filter.sharedMesh);
            }
            // Bind prepares private materials without assigning them to visible renderers.
            Bind(group);
            foreach (var part in group.parts)
            {
                if (!part.renderer) continue;
                var filter = part.renderer.GetComponent<MeshFilter>();
                if (!filter || !filter.sharedMesh) continue;
                for (int i = 0; i < part.original.Length && i < filter.sharedMesh.subMeshCount; i++)
                {
                    var source = part.original[i]; var faded = part.faded[i];
                    if (!source || !faded) continue;
                    var binding = group.configuration.BindingFor(source);
                    int template = binding != null && binding.transitionMaterial ? binding.transitionMaterial.GetInstanceID() : 0;
                    int key = unchecked((source.GetInstanceID() * 397 ^ faded.shader.GetInstanceID()) * 397 ^ template);
                    if (warmedFadeStates.Contains(key) || !queuedFadeStates.Add(key)) continue;
                    fadeWarmups.Add(new FadeWarmup { key = key, original = source, faded = faded,
                        mesh = filter.sharedMesh, submesh = i, configuration = group.configuration });
                }
            }
        }
        void WarmOcclusionStates(ScriptableRenderContext context, Camera camera)
        {
            if (camera != view || !Application.isPlaying || fadeWarmups.Count == 0) return;
            var commands = new CommandBuffer { name = "Prepare character occlusion render states" };
            var texture = RenderTexture.GetTemporary(8, 8, 24, RenderTextureFormat.ARGB32);
            try
            {
                // Draw both actual material states into a private target. This also prepares
                // GPU blend/depth states that a shader-variant-only warmup would miss.
                commands.SetRenderTarget(texture);
                commands.SetViewport(new Rect(0, 0, 8, 8));
                commands.ClearRenderTarget(true, true, Color.clear);
                commands.SetViewProjectionMatrices(camera.worldToCameraMatrix, GL.GetGPUProjectionMatrix(camera.projectionMatrix, true));
                var matrix = Matrix4x4.TRS(camera.transform.position + camera.transform.forward * Mathf.Max(1, camera.nearClipPlane * 2),
                    camera.transform.rotation, Vector3.one * .001f);
                foreach (var item in fadeWarmups)
                {
                    if (!item.original || !item.faded || !item.mesh || !WantsOcclusionPrewarm(item.configuration)) continue;
                    int opaquePass = item.original.FindPass("ForwardLit"), fadePass = item.faded.FindPass("ForwardLit");
                    if (opaquePass < 0 || fadePass < 0) continue;
                    commands.DrawMesh(item.mesh, matrix, item.original, item.submesh, opaquePass);
                    commands.DrawMesh(item.mesh, matrix, item.faded, item.submesh, fadePass);
                }
                if (camera.targetTexture) commands.SetRenderTarget(camera.targetTexture);
                else commands.SetRenderTarget(BuiltinRenderTextureType.CameraTarget);
                commands.SetViewport(camera.pixelRect);
                commands.SetViewProjectionMatrices(camera.worldToCameraMatrix, GL.GetGPUProjectionMatrix(camera.projectionMatrix, camera.targetTexture != null));
                context.ExecuteCommandBuffer(commands);
                context.Submit();
                foreach (var item in fadeWarmups)
                    if (item.original && item.faded && WantsOcclusionPrewarm(item.configuration)) warmedFadeStates.Add(item.key);
            }
            finally
            {
                commands.Release(); RenderTexture.ReleaseTemporary(texture);
                fadeWarmups.Clear(); queuedFadeStates.Clear();
            }
        }
        bool EnsureRuntimeTreeData(TreeTerrain state)
        {
            if (!state.terrain || !state.source) return false;
            if (!state.runtime)
            {
                state.runtime = Instantiate(state.source);
                state.runtime.name = state.source.name + " (runtime occlusion trees)";
                state.runtime.hideFlags = HideFlags.DontSave;
                state.terrain.terrainData = state.runtime;
            }
            return state.terrain.terrainData == state.runtime;
        }
        void PrewarmTerrainTrees(TreeTerrain state)
        {
            var prepared = new HashSet<TreeTemplate>();
            foreach (var cell in state.cells.Values) foreach (var tree in cell)
            {
                var template = tree.template;
                if (!WantsOcclusionPrewarm(template.configuration) || !prepared.Add(template)) continue;
                if (!EnsureRuntimeTreeData(state)) continue;
                var holder = new GameObject("Prepare terrain tree occlusion");
                holder.SetActive(false); holder.hideFlags = HideFlags.HideAndDontSave;
                UnityEngine.SceneManagement.SceneManager.MoveGameObjectToScene(holder, gameObject.scene);
                var visual = Instantiate(template.prefab, holder.transform);
                foreach (var collider in visual.GetComponentsInChildren<Collider>(true)) collider.enabled = false;
                foreach (var body in visual.GetComponentsInChildren<Rigidbody>(true)) { body.isKinematic = true; body.detectCollisions = false; }
                foreach (var behaviour in visual.GetComponentsInChildren<MonoBehaviour>(true))
                    if (!(behaviour is Snowfield.TerrainSnowMaterialMatcher)) behaviour.enabled = false;
                var configuration = visual.GetComponent<OcclusionFadeTarget>();
                var selected = new List<Renderer>();
                foreach (var renderer in visual.GetComponentsInChildren<MeshRenderer>(true))
                    if (configuration && configuration.Includes(renderer)) selected.Add(renderer);
                var group = new Group { root = visual.transform, renderers = selected.ToArray(), configuration = template.configuration };
                PrewarmGroup(group);
                visual.SetActive(false); visual.transform.SetParent(null, true); visual.hideFlags = HideFlags.HideAndDontSave;
                if (!preparedTreeVisuals.TryGetValue(template, out var pool))
                { pool = new Stack<Group>(); preparedTreeVisuals.Add(template, pool); }
                pool.Push(group);
                Destroy(holder);
            }
        }
        GameObject RentPreparedTreeVisual(Group group)
        {
            var template = group.terrainTree.template;
            if (!WantsOcclusionPrewarm(template.configuration) || !preparedTreeVisuals.TryGetValue(template, out var pool)) return null;
            while (pool.Count > 0)
            {
                var prepared = pool.Pop();
                if (!prepared.root) { Release(prepared); continue; }
                group.root = prepared.root; group.renderers = prepared.renderers; group.bound = prepared.bound;
                group.parts.AddRange(prepared.parts); group.clones.AddRange(prepared.clones);
                prepared.parts.Clear(); prepared.clones.Clear();
                return group.root.gameObject;
            }
            return null;
        }
        bool CachePreparedTreeVisual(Group group)
        {
            var template = group.terrainTree.template;
            if (!WantsOcclusionPrewarm(template.configuration)) return false;
            if (!preparedTreeVisuals.TryGetValue(template, out var pool))
            { pool = new Stack<Group>(); preparedTreeVisuals.Add(template, pool); }
            // Keep a bounded number of spare visuals per prototype, not one per terrain tree.
            if (pool.Count >= 2) return false;
            Restore(group);
            var prepared = new Group { root = group.root, renderers = group.renderers, configuration = group.configuration, bound = group.bound };
            prepared.parts.AddRange(group.parts); prepared.clones.AddRange(group.clones);
            group.parts.Clear(); group.clones.Clear();
            prepared.root.gameObject.SetActive(false); prepared.root.gameObject.hideFlags = HideFlags.HideAndDontSave;
            pool.Push(prepared);
            return true;
        }
        void ReleasePreparedTreeVisuals(TreeTerrain state)
        {
            foreach (var template in state.templates)
            {
                if (template == null || !preparedTreeVisuals.TryGetValue(template, out var pool)) continue;
                foreach (var prepared in pool)
                {
                    Release(prepared);
                    if (prepared.root) Destroy(prepared.root.gameObject);
                }
                preparedTreeVisuals.Remove(template);
            }
        }
    }
}
