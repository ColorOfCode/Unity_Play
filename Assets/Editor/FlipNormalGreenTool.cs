using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;

/// <summary>
/// 工具菜单 -> 翻转法线图（支持多选）
/// UE 导出的法线贴图通常是 DirectX 格式（Green 向下 / Y-），Unity 使用 OpenGL 格式（Green 向上 / Y+）。
/// 本工具把列表里每张图的 G 通道取反（8 位：255 - G；浮点：1 - G）后，按原格式直接覆盖写回原文件。
/// 打开窗口时自动载入 Project 里当前多选的所有贴图，也可随时追加 / 拖入 / 逐行移除。
/// 覆盖前会弹窗确认，可选把每张原图备份到工程根目录（Assets 之外，不会被 Unity 导入）。
/// </summary>
public class FlipNormalGreenTool : EditorWindow
{
    [MenuItem("工具/翻转法线图")]
    public static void OpenWindow()
    {
        var win = GetWindow<FlipNormalGreenTool>();
        win.titleContent = new GUIContent("翻转法线图");
        win.minSize = new Vector2(660f, 460f);
    }

    // ---------------------------------------------------------------
    // 数据
    // ---------------------------------------------------------------
    private static readonly string[] SupportedExts =
    {
        ".png", ".jpg", ".jpeg", ".tga", ".exr",
        ".psd", ".tif", ".tiff", ".bmp", ".hdr", ".dds"
    };

    // Unity 有内置编码器、可以覆盖写回的格式
    private static readonly string[] WritableExts =
    {
        ".png", ".jpg", ".jpeg", ".tga", ".exr"
    };

    private enum StatusKind { Pending, Done, Failed, Unsupported }

    private class Item
    {
        public string Path;
        public string Name;
        public string Ext;
        public Texture2D Asset;
        public int Width;
        public int Height;
        public string TypeLabel;
        public bool IsNormalMap;
        public bool Writable;

        public Texture2D CurrentPreview;   // Unity 自带预览（不归我们销毁）
        public Texture2D ResultPreview;    // 翻转后的缩略图（我们创建的，需要销毁）

        public StatusKind Status = StatusKind.Pending;
        public string StatusText = "待翻转";
        public string Detail = "";
    }

    private class SourceData
    {
        public int Width;
        public int Height;
        public bool IsFloat;        // EXR/HDR 走浮点通路
        public Color32[] Bytes;
        public Color[] Floats;
    }

    private readonly List<Item> _items = new List<Item>();

    private bool _backup = true;
    private string _message = "";
    private MessageType _messageType = MessageType.None;
    private Vector2 _scroll;

    private static GUIStyle _okStyle;
    private static GUIStyle _errStyle;
    private static GUIStyle _pendingStyle;

    private static GUIStyle StatusStyle(StatusKind kind)
    {
        switch (kind)
        {
            case StatusKind.Done:
                if (_okStyle == null)
                {
                    _okStyle = new GUIStyle(EditorStyles.miniLabel);
                    _okStyle.normal.textColor = EditorGUIUtility.isProSkin
                        ? new Color(0.4f, 0.85f, 0.5f) : new Color(0.1f, 0.5f, 0.2f);
                }
                return _okStyle;
            case StatusKind.Failed:
            case StatusKind.Unsupported:
                if (_errStyle == null)
                {
                    _errStyle = new GUIStyle(EditorStyles.miniLabel);
                    _errStyle.normal.textColor = EditorGUIUtility.isProSkin
                        ? new Color(1f, 0.45f, 0.4f) : new Color(0.72f, 0.12f, 0.12f);
                }
                return _errStyle;
            default:
                if (_pendingStyle == null)
                {
                    _pendingStyle = new GUIStyle(EditorStyles.miniLabel);
                    _pendingStyle.normal.textColor = EditorGUIUtility.isProSkin
                        ? new Color(0.75f, 0.78f, 0.85f) : new Color(0.35f, 0.35f, 0.4f);
                }
                return _pendingStyle;
        }
    }

    // ---------------------------------------------------------------
    // 生命周期
    // ---------------------------------------------------------------
    private void OnEnable()
    {
        // 打开窗口时，把 Project 里当前多选的所有贴图一次性载入
        AddSelected(false);
    }

    private void OnDisable()
    {
        DestroyAllResultPreviews();
    }

    private void OnSelectionChange()
    {
        // 只刷新工具栏上「可添加数量」，不自动改动列表，避免误加
        Repaint();
    }

    private void DestroyAllResultPreviews()
    {
        foreach (var item in _items)
        {
            if (item.ResultPreview != null)
            {
                DestroyImmediate(item.ResultPreview);
                item.ResultPreview = null;
            }
        }
    }

    // ---------------------------------------------------------------
    // 列表管理
    // ---------------------------------------------------------------
    private static bool IsTexturePath(string path)
    {
        if (string.IsNullOrEmpty(path) || AssetDatabase.IsValidFolder(path))
            return false;
        if (Array.IndexOf(SupportedExts, Path.GetExtension(path).ToLowerInvariant()) < 0)
            return false;
        return AssetDatabase.LoadAssetAtPath<Texture2D>(path) != null;
    }

    // Project 窗口多选时 assetGUIDs 最全，objects 作为补充
    private static List<string> GetSelectedTexturePaths()
    {
        var result = new List<string>();
        var seen = new HashSet<string>(StringComparer.OrdinalIgnoreCase);

        Action<string> tryAdd = p =>
        {
            if (IsTexturePath(p) && seen.Add(p))
                result.Add(p);
        };

        foreach (var guid in Selection.assetGUIDs)
            tryAdd(AssetDatabase.GUIDToAssetPath(guid));

        foreach (var obj in Selection.objects)
            tryAdd(AssetDatabase.GetAssetPath(obj));

        if (Selection.activeObject != null)
            tryAdd(AssetDatabase.GetAssetPath(Selection.activeObject));

        return result;
    }

    private bool AddItem(string path)
    {
        if (!IsTexturePath(path))
            return false;
        if (_items.Any(i => string.Equals(i.Path, path, StringComparison.OrdinalIgnoreCase)))
            return false; // 去重

        var asset = AssetDatabase.LoadAssetAtPath<Texture2D>(path);
        if (asset == null)
            return false;

        var ext = Path.GetExtension(path).ToLowerInvariant();
        var importer = AssetImporter.GetAtPath(path) as TextureImporter;

        var w = 0;
        var h = 0;
        if (importer != null)
        {
            try
            {
                importer.GetSourceTextureWidthAndHeight(out w, out h);
            }
            catch
            {
                w = 0;
                h = 0;
            }
        }
        if (w <= 0 || h <= 0)
        {
            w = asset.width;
            h = asset.height;
        }

        var writable = Array.IndexOf(WritableExts, ext) >= 0;
        _items.Add(new Item
        {
            Path = path,
            Name = asset.name,
            Ext = ext,
            Asset = asset,
            Width = w,
            Height = h,
            TypeLabel = importer == null ? "未知" : importer.textureType.ToString(),
            IsNormalMap = importer != null && importer.textureType == TextureImporterType.NormalMap,
            Writable = writable,
            Status = writable ? StatusKind.Pending : StatusKind.Unsupported,
            StatusText = writable ? "待翻转" : "格式不支持覆盖写回",
            Detail = writable ? "" : "Unity 没有该格式的编码器，请另存为 PNG / TGA"
        });

        return true;
    }

    private void AddSelected(bool notify)
    {
        var paths = GetSelectedTexturePaths();
        var added = 0;
        foreach (var p in paths)
        {
            if (AddItem(p))
                added++;
        }

        if (added > 0 && notify)
            ShowNotification(new GUIContent($"已添加 {added} 张"));
        else if (added == 0 && notify)
            ShowNotification(new GUIContent("没有可添加的新贴图"));

        Repaint();
    }

    private void RemoveAt(int index)
    {
        if (index < 0 || index >= _items.Count)
            return;

        var item = _items[index];
        if (item.ResultPreview != null)
            DestroyImmediate(item.ResultPreview);
        _items.RemoveAt(index);
    }

    private void ClearAll()
    {
        DestroyAllResultPreviews();
        _items.Clear();
        _message = "";
        _messageType = MessageType.None;
    }

    // ---------------------------------------------------------------
    // 拖放添加
    // ---------------------------------------------------------------
    private void HandleDragDrop()
    {
        var evt = Event.current;
        if (evt.type == EventType.DragUpdated)
        {
            DragAndDrop.visualMode = DragAndDropVisualMode.Copy;
            evt.Use();
        }
        else if (evt.type == EventType.DragPerform)
        {
            DragAndDrop.AcceptDrag();

            var added = 0;
            foreach (var path in DragAndDrop.paths)
            {
                if (AddItem(path))
                    added++;
            }

            ShowNotification(new GUIContent(added > 0 ? $"已添加 {added} 张" : "拖入内容里没有可用贴图"));
            evt.Use();
        }
    }

    // ---------------------------------------------------------------
    // 源图像素
    // ---------------------------------------------------------------
    private static SourceData LoadSourceData(string path, string ext, out string error)
    {
        error = "";

        // PNG/JPG：直接解码磁盘上的原始字节。
        // 关键：绕开 Unity 导入器，NormalMap 的 DXT5nm 通道重排不会污染读到的 R/G/B。
        if (ext == ".png" || ext == ".jpg" || ext == ".jpeg")
        {
            try
            {
                var raw = File.ReadAllBytes(path);
                var tex = new Texture2D(2, 2, TextureFormat.RGBA32, false);
                if (tex.LoadImage(raw))
                {
                    var data = new SourceData
                    {
                        Width = tex.width,
                        Height = tex.height,
                        Bytes = tex.GetPixels32()
                    };
                    DestroyImmediate(tex);
                    return data;
                }
                DestroyImmediate(tex);
            }
            catch (Exception e)
            {
                error = e.Message;
            }
            // 解码失败时继续走导入器兜底
        }

        return LoadViaImporter(path, ext, out error);
    }

    // TGA / EXR / PSD 等：临时把导入设置切成「Default + 可读 + 不压缩」再取像素，读完还原。
    // 这一步必须切 textureType，否则 NormalMap 会被 swizzle，读到的不是源文件的通道。
    private static SourceData LoadViaImporter(string path, string ext, out string error)
    {
        error = "";

        var importer = AssetImporter.GetAtPath(path) as TextureImporter;
        if (importer == null)
        {
            error = "找不到 TextureImporter";
            return null;
        }

        var wantFloat = ext == ".exr" || ext == ".hdr";

        var oldType = importer.textureType;
        var oldReadable = importer.isReadable;
        var oldCompression = importer.textureCompression;
        var oldMaxSize = importer.maxTextureSize;
        var oldSrgb = importer.sRGBTexture;

        var data = new SourceData();
        try
        {
            importer.textureType = TextureImporterType.Default;
            importer.isReadable = true;
            importer.textureCompression = TextureImporterCompression.Uncompressed;
            importer.maxTextureSize = 16384; // 不裁剪源分辨率
            importer.SaveAndReimport();

            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>(path);
            if (tex == null)
            {
                error = "贴图加载失败";
                return null;
            }

            data.Width = tex.width;
            data.Height = tex.height;

            if (wantFloat)
            {
                data.IsFloat = true;
                data.Floats = tex.GetPixels();
            }
            else
            {
                data.Bytes = tex.GetPixels32();
            }

            return data;
        }
        catch (Exception e)
        {
            error = e.Message;
            return null;
        }
        finally
        {
            // 还原导入设置（不改动用户的 Normal Map / sRGB 等配置）
            importer.textureType = oldType;
            importer.isReadable = oldReadable;
            importer.textureCompression = oldCompression;
            importer.maxTextureSize = oldMaxSize;
            importer.sRGBTexture = oldSrgb;
            importer.SaveAndReimport();
        }
    }

    private static Color32 Sample(SourceData data, int x, int y)
    {
        if (data.IsFloat)
        {
            var c = data.Floats[y * data.Width + x];
            return new Color32(ToByte(c.r), ToByte(c.g), ToByte(c.b), ToByte(c.a));
        }
        return data.Bytes[y * data.Width + x];
    }

    private static byte ToByte(float v)
    {
        return (byte)Mathf.Clamp(Mathf.RoundToInt(v * 255f), 0, 255);
    }

    // 从翻转后的像素数据生成一张小缩略图（只存 56x56，不常驻全尺寸纹理）
    private static Texture2D MakeResultPreview(SourceData data, int size)
    {
        var pixels = new Color32[size * size];
        for (var y = 0; y < size; y++)
        {
            for (var x = 0; x < size; x++)
            {
                var sx = Mathf.Min(data.Width - 1, (int)((long)x * data.Width / size));
                var sy = Mathf.Min(data.Height - 1, (int)((long)y * data.Height / size));
                pixels[y * size + x] = Sample(data, sx, sy);
            }
        }

        var tex = new Texture2D(size, size, TextureFormat.RGBA32, false);
        tex.SetPixels32(pixels);
        tex.Apply();
        tex.hideFlags = HideFlags.HideAndDontSave;
        return tex;
    }

    // ---------------------------------------------------------------
    // UI
    // ---------------------------------------------------------------
    private void OnGUI()
    {
        HandleDragDrop();

        DrawToolbar();

        _scroll = EditorGUILayout.BeginScrollView(_scroll, GUILayout.ExpandHeight(true));
        if (_items.Count == 0)
        {
            DrawEmptyHint();
        }
        else
        {
            var removeIndex = -1;
            var flipIndex = -1;
            for (var i = 0; i < _items.Count; i++)
            {
                DrawRow(_items[i], i, ref removeIndex, ref flipIndex);
            }

            if (removeIndex >= 0)
            {
                RemoveAt(removeIndex);
                Repaint();
            }
            else if (flipIndex >= 0)
            {
                FlipItems(new List<Item> { _items[flipIndex] });
            }
        }
        EditorGUILayout.EndScrollView();

        DrawFooter();
    }

    private void DrawToolbar()
    {
        EditorGUILayout.Space(4f);
        EditorGUILayout.BeginHorizontal(EditorStyles.toolbar);

        var selectable = GetSelectedTexturePaths().Count(p =>
            !_items.Any(i => string.Equals(i.Path, p, StringComparison.OrdinalIgnoreCase)));

        if (GUILayout.Button($"添加当前选中图片（{selectable}）", EditorStyles.toolbarButton, GUILayout.Width(190f)))
            AddSelected(true);

        if (GUILayout.Button("清空列表", EditorStyles.toolbarButton, GUILayout.Width(80f)))
            ClearAll();

        GUILayout.FlexibleSpace();
        GUILayout.Label($"共 {_items.Count} 张", EditorStyles.miniLabel);
        EditorGUILayout.EndHorizontal();
    }

    private void DrawEmptyHint()
    {
        EditorGUILayout.Space(16f);
        EditorGUILayout.HelpBox(
            "列表是空的。\n\n" +
            "· 在 Project 窗口多选法线贴图后重新打开本工具，或点上方「添加当前选中图片」\n" +
            "· 也可以直接把贴图拖进本窗口\n" +
            "· 列表里的每一张都可以单独「移除」，不会被翻转",
            MessageType.Info);
    }

    private void DrawRow(Item item, int index, ref int removeIndex, ref int flipIndex)
    {
        EditorGUILayout.BeginHorizontal(EditorStyles.helpBox, GUILayout.Height(88f));

        // 当前图（Unity 自带预览，异步，第一次可能为空）
        if (item.CurrentPreview == null && item.Asset != null)
            item.CurrentPreview = AssetPreview.GetAssetPreview(item.Asset);
        DrawThumb(item.CurrentPreview, "当前");

        GUILayout.Label("→", EditorStyles.miniLabel, GUILayout.Width(16f));

        // 翻转结果（翻转成功后才有）
        DrawThumb(item.ResultPreview, "结果");

        EditorGUILayout.BeginVertical(GUILayout.ExpandWidth(true));
        var nameStyle = new GUIStyle(EditorStyles.boldLabel) { fontSize = 12 };
        EditorGUILayout.LabelField(item.Name, nameStyle);

        var pathStyle = new GUIStyle(EditorStyles.miniLabel) { wordWrap = false };
        EditorGUILayout.LabelField(item.Path, pathStyle);
        EditorGUILayout.LabelField(
            $"{item.Width} x {item.Height}    {item.Ext.ToUpperInvariant().TrimStart('.')}    {item.TypeLabel}",
            EditorStyles.miniLabel);
        EditorGUILayout.LabelField(item.StatusText, StatusStyle(item.Status));
        if (!string.IsNullOrEmpty(item.Detail))
            EditorGUILayout.LabelField(item.Detail, EditorStyles.miniLabel);
        EditorGUILayout.EndVertical();

        EditorGUILayout.BeginVertical(GUILayout.Width(58f));
        using (new EditorGUI.DisabledScope(!item.Writable))
        {
            if (GUILayout.Button("翻转", GUILayout.Height(24f)))
                flipIndex = index;
        }
        if (GUILayout.Button(new GUIContent("移除", "仅从本窗口列表移除，不会删除磁盘文件"),
                GUILayout.Height(24f)))
            removeIndex = index;
        EditorGUILayout.EndVertical();

        EditorGUILayout.EndHorizontal();
    }

    private static void DrawThumb(Texture2D tex, string label)
    {
        EditorGUILayout.BeginVertical(GUILayout.Width(56f));
        GUILayout.Label(label, EditorStyles.miniLabel, GUILayout.Width(56f));

        const float size = 56f;
        var rect = GUILayoutUtility.GetRect(size, size, GUILayout.Width(size), GUILayout.Height(size));
        DrawCheckerboard(rect, size);

        if (tex != null)
            GUI.DrawTexture(rect, tex, ScaleMode.ScaleToFit, true);

        EditorGUILayout.EndVertical();
        GUILayout.Space(4f);
    }

    private static void DrawCheckerboard(Rect rect, float size)
    {
        const float cell = 8f;
        var cells = Mathf.CeilToInt(size / cell);
        for (var y = 0; y < cells; y++)
        {
            for (var x = 0; x < cells; x++)
            {
                var light = (x + y) % 2 == 0;
                EditorGUI.DrawRect(
                    new Rect(rect.x + x * cell, rect.y + y * cell, cell, cell),
                    light ? new Color(0.26f, 0.26f, 0.26f, 1f) : new Color(0.2f, 0.2f, 0.2f, 1f));
            }
        }
    }

    private void DrawFooter()
    {
        EditorGUILayout.Space(4f);

        EditorGUILayout.HelpBox(
            "UE 导出的法线多为 DirectX（Green 向下 / Y-），Unity 使用 OpenGL（Green 向上 / Y+）。\n" +
            "G 通道取反（8 位：255 − G；浮点：1 − G）后按原格式直接覆盖原文件，不改导入设置。\n" +
            "注意：已经是 OpenGL 格式的图再次翻转会变回 DX。",
            MessageType.None);

        var warnings = BuildWarnings();
        if (!string.IsNullOrEmpty(warnings))
            EditorGUILayout.HelpBox(warnings, MessageType.Warning);

        _backup = EditorGUILayout.ToggleLeft(
            "翻转前备份每张原图（存到工程根目录 NormalFlipBackup/，不进 Assets、不会被导入）", _backup);

        var writableCount = _items.Count(i => i.Writable);
        EditorGUILayout.Space(2f);
        using (new EditorGUI.DisabledScope(writableCount == 0))
        {
            if (GUILayout.Button($"一键翻转全部（{writableCount}）", GUILayout.Height(34f)))
                FlipItems(_items.Where(i => i.Writable).ToList());
        }

        if (!string.IsNullOrEmpty(_message))
            EditorGUILayout.HelpBox(_message, _messageType);
    }

    private string BuildWarnings()
    {
        var lines = new List<string>();

        var unsupported = _items.Count(i => !i.Writable);
        if (unsupported > 0)
            lines.Add($"{unsupported} 张格式不支持覆盖写回（Unity 无编码器），已跳过，请先另存为 PNG / TGA。");

        var notNormal = _items.Count(i => i.Writable && !i.IsNormalMap);
        if (notNormal > 0)
            lines.Add($"{notNormal} 张导入类型不是 Normal Map，翻转后请在 Inspector 里改过来。");

        var jpg = _items.Count(i => i.Writable && (i.Ext == ".jpg" || i.Ext == ".jpeg"));
        if (jpg > 0)
            lines.Add($"{jpg} 张是 JPG（有损），覆盖会二次压缩，建议先另存为 PNG / TGA。");

        return string.Join("\n", lines);
    }

    // ---------------------------------------------------------------
    // 翻转并覆盖
    // ---------------------------------------------------------------
    private void FlipItems(List<Item> targets)
    {
        targets = targets.Where(i => i.Writable).ToList();
        if (targets.Count == 0)
        {
            _message = "没有可翻转的图片（格式不支持覆盖写回，或列表为空）。";
            _messageType = MessageType.Warning;
            return;
        }

        var skipped = _items.Count(i => !i.Writable);
        var isBatch = targets.Count == _items.Count(i => i.Writable);
        var skippedNote = (skipped > 0 && isBatch)
            ? $"\n另有 {skipped} 张格式不支持写回，将被跳过。"
            : "";

        if (!EditorUtility.DisplayDialog("确认翻转法线图",
                $"将把列表中 {targets.Count} 张贴图的 G 通道取反（DX → OpenGL），\n" +
                "并直接覆盖各自的原文件。\n\n" +
                "此操作不可撤销" + (_backup ? "（已开启备份）" : "") + "。" + skippedNote,
                "确定翻转", "取消"))
            return;

        var ok = 0;
        var failed = new List<string>();
        var backups = new List<string>();

        try
        {
            for (var i = 0; i < targets.Count; i++)
            {
                var item = targets[i];
                if (EditorUtility.DisplayCancelableProgressBar("翻转法线图",
                        $"({i + 1}/{targets.Count}) {item.Name}",
                        (float)i / targets.Count))
                    break; // 用户取消，已完成的保留

                if (FlipOne(item, out var error, out var backupPath))
                {
                    ok++;
                    if (!string.IsNullOrEmpty(backupPath))
                        backups.Add(backupPath);
                }
                else
                {
                    failed.Add($"{item.Name}：{error}");
                }
            }
        }
        finally
        {
            EditorUtility.ClearProgressBar();
        }

        var msg = $"翻转完成：成功 {ok} 张" + (failed.Count > 0 ? $"，失败 {failed.Count} 张" : "") + "。";
        if (backups.Count > 0)
            msg += $"\n原图备份 {backups.Count} 份，目录：{Path.GetDirectoryName(backups[0])}";
        if (failed.Count > 0)
            msg += "\n\n失败明细：\n" + string.Join("\n", failed.Take(10)) +
                   (failed.Count > 10 ? $"\n……等共 {failed.Count} 张" : "");

        _message = msg;
        _messageType = failed.Count > 0 ? MessageType.Warning : MessageType.Info;
        ShowNotification(new GUIContent($"翻转完成 {ok} 张"));
        Debug.Log("[翻转法线图] " + msg);

        Repaint();
    }

    private bool FlipOne(Item item, out string error, out string backupPath)
    {
        error = "";
        backupPath = "";

        if (!item.Writable)
        {
            error = "格式不支持覆盖写回";
            return false;
        }

        var data = LoadSourceData(item.Path, item.Ext, out error);
        if (data == null || data.Width <= 0 || data.Height <= 0 ||
            (data.IsFloat ? data.Floats == null : data.Bytes == null))
        {
            if (string.IsNullOrEmpty(error))
                error = "源图像素无效";
            MarkFailed(item, error);
            return false;
        }

        var count = data.IsFloat ? data.Floats.Length : data.Bytes.Length;
        if (count != data.Width * data.Height)
        {
            error = "像素数量与尺寸不匹配";
            MarkFailed(item, error);
            return false;
        }

        SourceData flippedData = null;
        byte[] encoded = null;

        try
        {
            if (_backup)
                backupPath = BackupSource(item.Path);

            Texture2D dst;
            if (data.IsFloat)
            {
                var flipped = new Color[count];
                for (var i = 0; i < count; i++)
                {
                    var p = data.Floats[i];
                    flipped[i] = new Color(p.r, 1f - p.g, p.b, p.a);
                }
                flippedData = new SourceData
                {
                    Width = data.Width, Height = data.Height, IsFloat = true, Floats = flipped
                };
                dst = new Texture2D(data.Width, data.Height, TextureFormat.RGBAFloat, false, true);
                dst.SetPixels(flipped);
            }
            else
            {
                var flipped = new Color32[count];
                for (var i = 0; i < count; i++)
                {
                    var p = data.Bytes[i];
                    flipped[i] = new Color32(p.r, (byte)(255 - p.g), p.b, p.a);
                }
                flippedData = new SourceData
                {
                    Width = data.Width, Height = data.Height, Bytes = flipped
                };
                dst = new Texture2D(data.Width, data.Height, TextureFormat.RGBA32, false);
                dst.SetPixels32(flipped);
            }

            dst.Apply();
            encoded = EncodeByExt(dst, item.Ext);
            DestroyImmediate(dst);

            if (encoded == null || encoded.Length == 0)
                throw new Exception("编码器返回空数据");

            File.WriteAllBytes(item.Path, encoded);
        }
        catch (Exception e)
        {
            error = e.Message;
            MarkFailed(item, error);
            Debug.LogError($"[翻转法线图] {item.Path}：{error}");
            return false;
        }

        // 重新导入被覆盖的文件（导入设置保持不变）
        AssetDatabase.ImportAsset(item.Path, ImportAssetOptions.ForceUpdate);
        item.Asset = AssetDatabase.LoadAssetAtPath<Texture2D>(item.Path);
        item.CurrentPreview = null; // 让 Unity 重新生成预览

        if (item.ResultPreview != null)
            DestroyImmediate(item.ResultPreview);
        item.ResultPreview = MakeResultPreview(flippedData, 56);

        item.Status = StatusKind.Done;
        item.StatusText = "完成（已覆盖为 OpenGL）";
        item.Detail = string.IsNullOrEmpty(backupPath) ? "" : "备份：" + Path.GetFileName(backupPath);
        return true;
    }

    private static void MarkFailed(Item item, string error)
    {
        item.Status = StatusKind.Failed;
        item.StatusText = "失败";
        item.Detail = error;
    }

    // 备份放在工程根目录（Assets 之外），避免生成 .meta 或被 Unity 当成资源导入
    private static string BackupSource(string path)
    {
        var projectRoot = Directory.GetParent(Application.dataPath).FullName;
        var dir = Path.Combine(projectRoot, "NormalFlipBackup");
        Directory.CreateDirectory(dir);

        var fileName = Path.GetFileName(path);
        var stamp = DateTime.Now.ToString("yyyyMMdd_HHmmss_fff"); // 带毫秒，批量时不会重名
        var dst = Path.Combine(dir, stamp + "_" + fileName);
        File.Copy(path, dst, true);
        return dst;
    }

    private static byte[] EncodeByExt(Texture2D dst, string ext)
    {
        switch (ext)
        {
            case ".png": return dst.EncodeToPNG();
            case ".jpg":
            case ".jpeg": return dst.EncodeToJPG(100);
            case ".tga": return dst.EncodeToTGA();
            case ".exr": return dst.EncodeToEXR();
            default: return null;
        }
    }
}
