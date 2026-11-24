using System;
using System.Collections.Generic;
using System.IO;
using UnityEditor;
using UnityEngine;

/// <summary>
/// 工具菜单 -> 按通道拆图
/// 在 Project 窗口选中一张图片后打开本窗口：
/// 1. 显示选中图片的名字 / 路径 / 尺寸 / 通道数
/// 2. RGB 显示 3 个命名槽（默认 R、G、B），RGBA 显示 4 个命名槽（默认 R、G、B、A），槽名可改
/// 3. 点击"拆解"后，在源文件所在文件夹生成灰度 PNG（原名_槽名.png），原图保留不动
/// </summary>
public class ChannelSplitTool : EditorWindow
{
    [MenuItem("工具/按通道拆图")]
    public static void OpenWindow()
    {
        var win = GetWindow<ChannelSplitTool>();
        win.titleContent = new GUIContent("按通道拆图");
        win.minSize = new Vector2(500f, 360f);
    }

    // ---------------------------------------------------------------
    // 数据
    // ---------------------------------------------------------------
    // 可作为源图的扩展名
    private static readonly string[] SupportedExts =
    {
        ".png", ".jpg", ".jpeg", ".tga", ".psd", ".tif", ".tiff",
        ".bmp", ".exr", ".hdr", ".dds"
    };

    // 通道标识（用于槽位左边的字母与默认槽名）
    private static readonly string[] ChannelLabels = { "R", "G", "B", "A" };

    private Texture2D _source;          // 选中的贴图资源
    private string _sourcePath = "";    // 贴图路径（Assets/...）
    private Texture2D _decoded;         // 源文件解码结果（取像素 / 预览 / 尺寸）
    private string _decodeError = "";   // 解码失败原因
    private int _width;
    private int _height;

    private bool _detectedAlpha;        // 自动检测到的通道数是否为 4
    private bool _useAlpha;             // 当前采用的通道数（可手动覆盖）
    private readonly string[] _slotNames = { "R", "G", "B", "A" };

    private bool _suppressFollow;       // 程序自己改选择时，不跟随刷新
    private string _message = "";
    private MessageType _messageType = MessageType.None;
    private Vector2 _scroll;

    // ---------------------------------------------------------------
    // 生命周期
    // ---------------------------------------------------------------
    private void OnEnable()
    {
        RefreshFromSelection();
    }

    private void OnDisable()
    {
        DestroyDecoded();
    }

    private void OnSelectionChange()
    {
        if (_suppressFollow)
            return;

        // 选中换成另一张图片时自动跟随；选中别的资源（材质、Prefab 等）则保持当前图片
        var tex = GetSelectedTexture(out var path);
        if (tex != null && path != _sourcePath)
            RefreshFromSelection();

        Repaint();
    }

    private void DestroyDecoded()
    {
        if (_decoded != null)
        {
            DestroyImmediate(_decoded);
            _decoded = null;
        }
    }

    // ---------------------------------------------------------------
    // 读取选中的贴图
    // ---------------------------------------------------------------
    private static Texture2D GetSelectedTexture(out string path)
    {
        path = "";

        var obj = Selection.activeObject;
        if (obj == null)
            return null;

        var assetPath = AssetDatabase.GetAssetPath(obj);
        if (string.IsNullOrEmpty(assetPath) || AssetDatabase.IsValidFolder(assetPath))
            return null;

        var ext = Path.GetExtension(assetPath).ToLowerInvariant();
        if (Array.IndexOf(SupportedExts, ext) < 0)
            return null;

        var tex = AssetDatabase.LoadAssetAtPath<Texture2D>(assetPath);
        if (tex == null)
            return null;

        path = assetPath;
        return tex;
    }

    private void RefreshFromSelection()
    {
        var tex = GetSelectedTexture(out var path);
        if (tex == null)
            return; // 没选中图片：窗口保留上一次的图，避免误清空

        var pathChanged = path != _sourcePath;

        _source = tex;
        _sourcePath = path;

        DestroyDecoded();
        _decoded = DecodeSource(path, out _decodeError);

        // 尺寸：优先用源文件解码尺寸（不受导入设置 MaxSize 影响）
        if (_decoded != null)
        {
            _width = _decoded.width;
            _height = _decoded.height;
        }
        else if (!TryGetSourceSize(path, out _width, out _height))
        {
            _width = tex.width;
            _height = tex.height;
        }

        // 通道数：自动检测，换图时重置
        _detectedAlpha = DetectSourceAlpha(path);
        if (pathChanged)
        {
            _useAlpha = _detectedAlpha;
            for (var i = 0; i < _slotNames.Length; i++)
                _slotNames[i] = ChannelLabels[i];
            _message = "";
            _messageType = MessageType.None;
        }

        Repaint();
    }

    // 直接解码源文件：不受导入设置（压缩、MaxSize、Alpha 处理）影响
    private static Texture2D DecodeSource(string path, out string error)
    {
        error = "";

        var ext = Path.GetExtension(path).ToLowerInvariant();
        switch (ext)
        {
            case ".png":
            case ".jpg":
            case ".jpeg":
            case ".tga":
            case ".bmp":
            case ".exr":
                break;
            default:
                // psd / tif / hdr / dds 等交给导入器可读化兜底（不提示，属于正常路径）
                return null;
        }

        try
        {
            var bytes = File.ReadAllBytes(path);
            var tex = new Texture2D(2, 2, TextureFormat.RGBA32, false);
            if (tex.LoadImage(bytes))
            {
                tex.name = "ChannelSplit_Decoded";
                return tex;
            }

            DestroyImmediate(tex);
            // LoadImage 不支持该编码时走导入器兜底，属于正常路径，不提示
        }
        catch (Exception e)
        {
            error = "源文件解码异常：" + e.Message;
        }

        return null;
    }

    // 源文件真实尺寸（导入器接口，兜底用）
    private static bool TryGetSourceSize(string path, out int width, out int height)
    {
        width = 0;
        height = 0;

        var importer = AssetImporter.GetAtPath(path) as TextureImporter;
        if (importer == null)
            return false;

        try
        {
            importer.GetSourceTextureWidthAndHeight(out width, out height);
            return width > 0 && height > 0;
        }
        catch
        {
            return false;
        }
    }

    // 判断源文件是否带 Alpha 通道
    private static bool DetectSourceAlpha(string path)
    {
        var importer = AssetImporter.GetAtPath(path) as TextureImporter;
        if (importer != null)
        {
            try
            {
                if (importer.DoesSourceTextureHaveAlpha())
                    return true;
            }
            catch
            {
                // 部分格式不支持检测，走下面的文件头兜底
            }

            if (importer.alphaSource == TextureImporterAlphaSource.FromGrayScale)
                return true;
        }

        // 兜底：直接看文件头，避免受导入设置影响
        try
        {
            var bytes = File.ReadAllBytes(path);
            var ext = Path.GetExtension(path).ToLowerInvariant();

            // PNG：IHDR 里 bitDepth 在 24，colorType 在 25；4=灰度+Alpha，6=RGB+Alpha
            if (ext == ".png" && bytes.Length > 26 &&
                bytes[0] == 0x89 && bytes[1] == 0x50 && bytes[2] == 0x4E && bytes[3] == 0x47)
            {
                var colorType = bytes[25];
                return colorType == 4 || colorType == 6;
            }

            // TGA：文件头第 16 字节是每像素位数，32 位即含 Alpha
            if (ext == ".tga" && bytes.Length > 18)
                return bytes[16] == 32;
        }
        catch
        {
            // 读不到文件就当没有 Alpha
        }

        return false;
    }

    // ---------------------------------------------------------------
    // UI
    // ---------------------------------------------------------------
    private void OnGUI()
    {
        _scroll = EditorGUILayout.BeginScrollView(_scroll);

        if (_source == null)
        {
            EditorGUILayout.Space(10f);
            EditorGUILayout.HelpBox(
                "请先在 Project 窗口选中一张图片（png / jpg / tga ...）。\n" +
                "选中后本窗口会自动读取该图。",
                MessageType.Info);
            EditorGUILayout.Space(4f);
            if (GUILayout.Button("读取当前选中图片", GUILayout.Height(26f)))
                RefreshFromSelection();

            EditorGUILayout.EndScrollView();
            return;
        }

        DrawSourceInfo();
        EditorGUILayout.Space(6f);
        DrawChannelSlots();
        EditorGUILayout.Space(6f);
        DrawActions();

        EditorGUILayout.EndScrollView();
    }

    private void DrawSourceInfo()
    {
        EditorGUILayout.Space(6f);

        EditorGUILayout.BeginHorizontal();
        DrawPreview();

        EditorGUILayout.BeginVertical();
        var nameStyle = new GUIStyle(EditorStyles.boldLabel) { fontSize = 13 };
        EditorGUILayout.LabelField(_source.name, nameStyle);

        var pathStyle = new GUIStyle(EditorStyles.miniLabel) { wordWrap = true };
        EditorGUILayout.LabelField(_sourcePath, pathStyle);

        EditorGUILayout.LabelField($"尺寸：{_width} x {_height}", EditorStyles.miniLabel);
        EditorGUILayout.LabelField(
            $"通道：{(_useAlpha ? "RGBA（4 通道）" : "RGB（3 通道）")}" +
            $"    自动检测：{(_detectedAlpha ? "RGBA" : "RGB")}",
            EditorStyles.miniLabel);
        EditorGUILayout.EndVertical();

        EditorGUILayout.EndHorizontal();
    }

    private void DrawPreview()
    {
        const float size = 76f;
        var rect = GUILayoutUtility.GetRect(size, size, GUILayout.Width(size), GUILayout.Height(size));

        // 棋盘格底，方便看透明区域
        const float cell = 8f;
        for (var y = 0; y < size; y += (int)cell)
        {
            for (var x = 0; x < size; x += (int)cell)
            {
                var light = ((int)(x / cell) + (int)(y / cell)) % 2 == 0;
                EditorGUI.DrawRect(new Rect(rect.x + x, rect.y + y, cell, cell),
                    light ? new Color(0.26f, 0.26f, 0.26f, 1f) : new Color(0.2f, 0.2f, 0.2f, 1f));
            }
        }

        var tex = _decoded;
        if (tex == null)
            tex = AssetPreview.GetAssetPreview(_source);
        if (tex == null)
            tex = _source;

        if (tex != null)
            GUI.DrawTexture(rect, tex, ScaleMode.ScaleToFit, true);
    }

    private void DrawChannelSlots()
    {
        EditorGUILayout.BeginHorizontal();
        EditorGUILayout.LabelField("通道命名", EditorStyles.boldLabel, GUILayout.Width(64f));

        // 通道数自动检测，允许手动切换（例如 PNG 带 Alpha 但本次只想拆 RGB）
        var useAlpha = EditorGUILayout.ToggleLeft("包含 A（Alpha）通道", _useAlpha, GUILayout.Width(150f));
        _useAlpha = useAlpha;

        GUILayout.FlexibleSpace();
        EditorGUILayout.LabelField($"将生成 {(_useAlpha ? 4 : 3)} 张 PNG", EditorStyles.miniLabel, GUILayout.Width(110f));
        EditorGUILayout.EndHorizontal();

        var count = _useAlpha ? 4 : 3;
        var baseName = Path.GetFileNameWithoutExtension(_sourcePath);

        for (var i = 0; i < count; i++)
        {
            EditorGUILayout.BeginHorizontal(EditorStyles.helpBox);
            GUILayout.Label(ChannelLabels[i], EditorStyles.boldLabel, GUILayout.Width(14f));
            _slotNames[i] = EditorGUILayout.TextField(_slotNames[i] ?? "", GUILayout.Width(160f));

            GUILayout.Label("→", EditorStyles.miniLabel, GUILayout.Width(14f));
            GUILayout.Label($"{baseName}_{SafeSlotName(i)}.png", EditorStyles.miniLabel);
            EditorGUILayout.EndHorizontal();
        }

        EditorGUILayout.Space(2f);
        EditorGUILayout.HelpBox(
            "每张输出为 8 位灰度 PNG（R = G = B = 该通道值，A = 255），\n" +
            "保存在原图所在文件夹内，原图不会被修改。",
            MessageType.None);
    }

    private void DrawActions()
    {
        EditorGUILayout.Space(6f);

        if (GUILayout.Button("拆解", GUILayout.Height(32f)))
            SplitChannels();

        if (!string.IsNullOrEmpty(_decodeError))
            EditorGUILayout.HelpBox(_decodeError, MessageType.Warning);

        if (!string.IsNullOrEmpty(_message))
            EditorGUILayout.HelpBox(_message, _messageType);
    }

    // ---------------------------------------------------------------
    // 槽名处理
    // ---------------------------------------------------------------
    private string SafeSlotName(int index)
    {
        var raw = (_slotNames[index] ?? "").Trim();
        if (raw.Length == 0)
            raw = ChannelLabels[index];

        foreach (var c in Path.GetInvalidFileNameChars())
            raw = raw.Replace(c, '_');

        raw = raw.Replace('/', '_').Replace('\\', '_').Replace(':', '_')
                 .Replace('*', '_').Replace('?', '_').Replace('"', '_')
                 .Replace('<', '_').Replace('>', '_').Replace('|', '_');

        raw = raw.Trim().TrimEnd('.', ' ');
        return raw.Length > 0 ? raw : ChannelLabels[index];
    }

    // 同一批里有重名时自动加 _2、_3，避免互相覆盖
    private List<string> BuildUniqueSlotNames(int count)
    {
        var result = new List<string>();
        var used = new HashSet<string>(StringComparer.OrdinalIgnoreCase);

        for (var i = 0; i < count; i++)
        {
            var baseName = SafeSlotName(i);
            var candidate = baseName;
            var suffix = 2;
            while (!used.Add(candidate))
            {
                candidate = baseName + "_" + suffix;
                suffix++;
            }
            result.Add(candidate);
        }

        return result;
    }

    // ---------------------------------------------------------------
    // 拆解
    // ---------------------------------------------------------------
    private void SplitChannels()
    {
        if (_source == null || string.IsNullOrEmpty(_sourcePath))
            return;

        if (!TryGetSourcePixels(out var pixels, out var width, out var height, out var error))
        {
            _message = "读取像素失败：" + error;
            _messageType = MessageType.Error;
            Debug.LogError($"[按通道拆图] 读取像素失败：{error}（{_sourcePath}）");
            return;
        }

        var count = _useAlpha ? 4 : 3;
        var slotNames = BuildUniqueSlotNames(count);
        var baseName = Path.GetFileNameWithoutExtension(_sourcePath);
        var folder = Path.GetDirectoryName(_sourcePath) ?? "Assets";

        var outPaths = new List<string>();
        for (var i = 0; i < count; i++)
            outPaths.Add(Path.Combine(folder, $"{baseName}_{slotNames[i]}.png").Replace('\\', '/'));

        // 同名文件覆盖提示
        var existsCount = 0;
        foreach (var p in outPaths)
        {
            if (File.Exists(p))
                existsCount++;
        }

        if (existsCount > 0 && !EditorUtility.DisplayDialog("确认拆解",
                $"有 {existsCount} 个同名文件已存在，将被覆盖。\n原图 {_source.name} 不会被修改。\n\n继续？",
                "确定拆解", "取消"))
            return;

        var created = new List<string>();
        var failed = new List<string>();

        try
        {
            for (var c = 0; c < count; c++)
            {
                if (EditorUtility.DisplayCancelableProgressBar("按通道拆图",
                        $"({c + 1}/{count}) {baseName}_{slotNames[c]}.png",
                        (float)c / count))
                    break;

                try
                {
                    var buffer = new Color32[width * height];
                    for (var i = 0; i < pixels.Length; i++)
                    {
                        var p = pixels[i];
                        byte v;
                        switch (c)
                        {
                            case 0: v = p.r; break;
                            case 1: v = p.g; break;
                            case 2: v = p.b; break;
                            default: v = p.a; break;
                        }
                        buffer[i] = new Color32(v, v, v, 255);
                    }

                    var outTex = new Texture2D(width, height, TextureFormat.RGBA32, false);
                    outTex.SetPixels32(buffer);
                    outTex.Apply();

                    File.WriteAllBytes(outPaths[c], outTex.EncodeToPNG());
                    DestroyImmediate(outTex);

                    created.Add(outPaths[c]);
                }
                catch (Exception e)
                {
                    failed.Add($"{slotNames[c]}：{e.Message}");
                }
            }
        }
        finally
        {
            EditorUtility.ClearProgressBar();
            AssetDatabase.Refresh();

            // 新图的导入设置：分辨率不被裁剪、不压缩（通道图被 BC 压缩会糊）
            if (created.Count > 0)
                TuneCreatedImporters(created, width, height);
        }

        // ---- 结果反馈 ----
        if (created.Count > 0)
        {
            var lines = string.Join("\n", created);
            _message = $"已生成 {created.Count} 张 PNG（同目录，原图保留）：\n{lines}";
            _messageType = MessageType.Info;
            Debug.Log("[按通道拆图] 生成完成：\n" + lines);

            // 在 Project 窗口定位第一张结果（期间不跟随刷新，保持当前源图）
            var first = AssetDatabase.LoadAssetAtPath<Texture2D>(created[0]);
            if (first != null)
            {
                _suppressFollow = true;
                EditorGUIUtility.PingObject(first);
                EditorApplication.delayCall += () => _suppressFollow = false;
            }

            ShowNotification(new GUIContent($"已生成 {created.Count} 张 PNG"));
        }

        if (failed.Count > 0)
        {
            var msg = $"失败 {failed.Count} 张：\n{string.Join("\n", failed)}";
            _message = (_message.Length > 0 ? _message + "\n\n" : "") + msg;
            _messageType = MessageType.Error;
            Debug.LogError("[按通道拆图] " + msg);
        }
    }

    // 新图的导入设置：MaxSize 不小于源尺寸、关掉压缩与 Mipmap
    private static void TuneCreatedImporters(List<string> paths, int width, int height)
    {
        var needMax = Mathf.Clamp(Mathf.NextPowerOfTwo(Mathf.Max(width, height)), 32, 8192);

        foreach (var path in paths)
        {
            var importer = AssetImporter.GetAtPath(path) as TextureImporter;
            if (importer == null)
                continue;

            if (importer.maxTextureSize < needMax)
                importer.maxTextureSize = needMax;
            importer.textureCompression = TextureImporterCompression.Uncompressed;
            importer.mipmapEnabled = false;
            importer.sRGBTexture = true;
            importer.SaveAndReimport();
        }
    }

    // 取源图像素：优先用解码结果，解码不了再临时把导入设置改成"可读 + 不压缩"
    private bool TryGetSourcePixels(out Color32[] pixels, out int width, out int height, out string error)
    {
        pixels = null;
        width = 0;
        height = 0;
        error = "";

        if (_decoded != null)
        {
            width = _decoded.width;
            height = _decoded.height;
            pixels = _decoded.GetPixels32();
            if (pixels != null && pixels.Length == width * height)
                return true;

            error = "源文件解码结果无效";
            return false;
        }

        var importer = AssetImporter.GetAtPath(_sourcePath) as TextureImporter;
        if (importer == null)
        {
            error = "无法获取导入设置（该贴图可能由其它资源生成）";
            return false;
        }

        var oldReadable = importer.isReadable;
        var oldCompression = importer.textureCompression;
        var oldMaxSize = importer.maxTextureSize;

        try
        {
            importer.isReadable = true;
            importer.textureCompression = TextureImporterCompression.Uncompressed;
            importer.maxTextureSize = 16384; // 保证不裁剪源分辨率
            importer.SaveAndReimport();

            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>(_sourcePath);
            if (tex == null)
            {
                error = "贴图加载失败";
                return false;
            }

            width = tex.width;
            height = tex.height;
            pixels = tex.GetPixels32();
            return pixels != null && pixels.Length == width * height;
        }
        catch (Exception e)
        {
            error = e.Message;
            return false;
        }
        finally
        {
            // 还原导入设置（原图文件与导入参数都不动）
            importer.isReadable = oldReadable;
            importer.textureCompression = oldCompression;
            importer.maxTextureSize = oldMaxSize;
            importer.SaveAndReimport();
        }
    }
}
