using System;
using System.Collections.Generic;
using System.IO;
using UnityEditor;
using UnityEngine;

/// <summary>
/// 工具菜单 -> 合并通道图
/// 把分别代表 R / G / B / A 的贴图（从 Project 拖入槽位）合成为一张 PNG。
/// 1. 窗口固定显示 R / G / B / A 四个槽，可把资源里的贴图拖到任意槽，也可用「取选中」按钮
/// 2. 实时显示合成结果的缩略图，并可以修改输出文件名
/// 3. 点击「合成」后生成 PNG，保存到 R 槽贴图所在的文件夹（输出尺寸也以 R 槽为准）
/// 4. 「3 通道 RGB / 4 通道 RGBA」开关：3 通道时 A 槽不参与且输出不带 Alpha，4 通道时读取 A 槽
///
/// 取像素一律绕开导入器直接解码源文件（与「按通道拆图」一致），避免 NormalMap 的 DXT5nm
/// 通道重排 / 压缩 / MaxSize 影响读到的通道值。槽位默认读取源图的 R 通道——因为拆图工具
/// 生成的灰度图把数值存在 R/G/B 里、A 恒为 255，所以读 R 才能正确还原。
/// </summary>
public class ChannelMergeTool : EditorWindow
{
    [MenuItem("工具/合并通道图")]
    public static void OpenWindow()
    {
        var win = GetWindow<ChannelMergeTool>();
        win.titleContent = new GUIContent("合并通道图");
        win.minSize = new Vector2(560f, 640f);
    }

    // ---------------------------------------------------------------
    // 常量与数据
    // ---------------------------------------------------------------
    private static readonly string[] SupportedExts =
    {
        ".png", ".jpg", ".jpeg", ".tga", ".psd", ".tif", ".tiff",
        ".bmp", ".exr", ".hdr", ".dds"
    };

    private static readonly string[] ChannelLabels = { "R", "G", "B", "A" };
    private static readonly string[] SrcChannelNames = { "R", "G", "B", "A", "亮度" };

    // 槽位字母标的底色（浅色/深色主题下都用白字，均可读）
    private static readonly Color[] ChannelColors =
    {
        new Color(0.78f, 0.24f, 0.24f),
        new Color(0.24f, 0.60f, 0.30f),
        new Color(0.24f, 0.42f, 0.80f),
        new Color(0.48f, 0.48f, 0.52f)
    };

    private class PixelData
    {
        public int Width;
        public int Height;
        public Color32[] Pixels;
    }

    private class Slot
    {
        public string Path = "";
        public Texture2D Asset;
        public string Name = "";
        public string Ext = "";
        public int Width;
        public int Height;
        public PixelData Data;
        public Texture2D Thumb;      // 该通道取出来后的灰度缩略图（我们创建的，需销毁）
        public string Error = "";
    }

    private readonly Slot[] _slots = { new Slot(), new Slot(), new Slot(), new Slot() };
    private readonly int[] _srcCh = { 0, 0, 0, 0 };   // 每个槽取源图的哪个通道，默认 R
    private readonly Rect[] _slotRects = new Rect[4];  // 拖放命中检测用

    private bool _use4 = true;          // true = 4 通道 RGBA，false = 3 通道 RGB
    private bool _linear;               // 输出导入设置：关闭 sRGB（线性数据，ORM / Mask 图）
    private string _outName = "";
    private bool _nameEdited;           // 用户手动改过名字后，不再随 R 槽自动更新
    private bool _previewDirty = true;
    private Texture2D _preview;         // 合成结果缩略图（我们创建的，需销毁）

    private int _hoverSlot = -1;
    private Vector2 _scroll;
    private string _message = "";
    private MessageType _messageType = MessageType.None;

    private static GUIStyle _badgeStyle;
    private static GUIStyle _nameStyle;
    private static GUIStyle _miniStyle;
    private static GUIStyle _wrapMiniStyle;

    // ---------------------------------------------------------------
    // 生命周期
    // ---------------------------------------------------------------
    private void OnEnable()
    {
        _previewDirty = true;
    }

    private void OnDisable()
    {
        DestroyVisuals();
    }

    private void OnSelectionChange()
    {
        Repaint(); // 让「取选中」按钮的状态跟着刷新
    }

    private void DestroyVisuals()
    {
        for (var i = 0; i < 4; i++)
        {
            if (_slots[i].Thumb != null)
            {
                DestroyImmediate(_slots[i].Thumb);
                _slots[i].Thumb = null;
            }
        }
        if (_preview != null)
        {
            DestroyImmediate(_preview);
            _preview = null;
        }
    }

    private static void EnsureStyles()
    {
        if (_badgeStyle == null)
        {
            _badgeStyle = new GUIStyle(EditorStyles.boldLabel)
            {
                alignment = TextAnchor.MiddleCenter,
                fontSize = 12,
                normal = { textColor = Color.white }
            };
        }
        if (_nameStyle == null)
        {
            _nameStyle = new GUIStyle(EditorStyles.boldLabel) { fontSize = 12 };
        }
        if (_miniStyle == null)
        {
            _miniStyle = new GUIStyle(EditorStyles.miniLabel) { wordWrap = false };
        }
        if (_wrapMiniStyle == null)
        {
            _wrapMiniStyle = new GUIStyle(EditorStyles.miniLabel) { wordWrap = true };
        }
    }

    private static bool SlotEnabled(int index)
    {
        return index < 3 || _use4Static;
    }

    // 静态方法里拿不到实例字段，改用一个由 OnGUI 同步的静态镜像
    private static bool _use4Static = true;

    // ---------------------------------------------------------------
    // 资源判定 / 选择 / 拖放
    // ---------------------------------------------------------------
    private static bool IsTexturePath(string path)
    {
        if (string.IsNullOrEmpty(path) || AssetDatabase.IsValidFolder(path))
            return false;
        if (Array.IndexOf(SupportedExts, Path.GetExtension(path).ToLowerInvariant()) < 0)
            return false;
        return AssetDatabase.LoadAssetAtPath<Texture2D>(path) != null;
    }

    private static List<string> GetSelectedTexturePaths()
    {
        var result = new List<string>();
        var seen = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        Action<string> add = p => { if (IsTexturePath(p) && seen.Add(p)) result.Add(p); };

        foreach (var guid in Selection.assetGUIDs)
            add(AssetDatabase.GUIDToAssetPath(guid));
        foreach (var obj in Selection.objects)
            add(AssetDatabase.GetAssetPath(obj));
        if (Selection.activeObject != null)
            add(AssetDatabase.GetAssetPath(Selection.activeObject));

        return result;
    }

    private static List<string> GetDraggedTexturePaths()
    {
        var result = new List<string>();
        var seen = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        Action<string> add = p => { if (IsTexturePath(p) && seen.Add(p)) result.Add(p); };

        foreach (var p in DragAndDrop.paths)
            add(p);
        foreach (var obj in DragAndDrop.objectReferences)
        {
            if (obj is Texture2D)
                add(AssetDatabase.GetAssetPath(obj));
        }

        return result;
    }

    private static bool HasDraggedTextures()
    {
        foreach (var p in DragAndDrop.paths)
            if (IsTexturePath(p)) return true;
        foreach (var obj in DragAndDrop.objectReferences)
            if (obj is Texture2D) return true;
        return false;
    }

    // 在滚动视图内部调用：此时的鼠标坐标与槽位 Rect 同属一套 GUI 坐标系
    private void HandleDragDrop()
    {
        var evt = Event.current;
        if (evt.type != EventType.DragUpdated && evt.type != EventType.DragPerform)
            return;
        if (!HasDraggedTextures())
            return;

        DragAndDrop.visualMode = DragAndDropVisualMode.Copy;
        _hoverSlot = FindSlotAt(evt.mousePosition);

        if (evt.type == EventType.DragPerform)
        {
            DragAndDrop.AcceptDrag();
            var paths = GetDraggedTexturePaths();

            var start = _hoverSlot;
            if (start < 0 || !SlotEnabled(start))
            {
                // 没落在具体槽位（或落在被禁用的 A 槽）：从第一个空槽开始依次填充
                start = -1;
                for (var i = 0; i < 4; i++)
                {
                    if (SlotEnabled(i) && string.IsNullOrEmpty(_slots[i].Path))
                    {
                        start = i;
                        break;
                    }
                }
                if (start < 0) start = FirstEmptyEnabledSlot();
            }

            var added = AssignTextures(paths, start);
            ShowNotification(new GUIContent(added > 0 ? $"已放入 {added} 张贴图" : "拖入内容里没有可用贴图"));
        }

        Repaint();
        evt.Use();
    }

    private int FindSlotAt(Vector2 mouse)
    {
        for (var i = 0; i < 4; i++)
        {
            if (_slotRects[i].width > 0 && _slotRects[i].Contains(mouse))
                return i;
        }
        return -1;
    }

    // 从 start 槽起，按启用顺序把多张贴图依次填进后面的槽
    private int AssignTextures(List<string> paths, int start)
    {
        var added = 0;
        var slot = Mathf.Clamp(start, 0, 3);
        foreach (var p in paths)
        {
            while (slot < 4 && !SlotEnabled(slot)) slot++;
            if (slot >= 4) break;
            if (AssignSlot(slot, p))
            {
                added++;
                slot++;
            }
        }
        return added;
    }

    private void ClearSlot(int index)
    {
        var s = _slots[index];
        if (s.Thumb != null)
        {
            DestroyImmediate(s.Thumb);
            s.Thumb = null;
        }
        s.Path = "";
        s.Asset = null;
        s.Name = "";
        s.Ext = "";
        s.Width = 0;
        s.Height = 0;
        s.Data = null;
        s.Error = "";
        _previewDirty = true;
    }

    private void ClearAll()
    {
        for (var i = 0; i < 4; i++)
            ClearSlot(i);
        _message = "";
        _messageType = MessageType.None;
    }

    // ---------------------------------------------------------------
    // 源图像素读取（绕开导入器，直接解码磁盘字节）
    // ---------------------------------------------------------------
    private static PixelData LoadPixelData(string path, out string error)
    {
        error = "";
        var ext = Path.GetExtension(path).ToLowerInvariant();

        // PNG / JPG / TGA / BMP / EXR：优先用 LoadImage 直接解码原始字节
        if (ext == ".png" || ext == ".jpg" || ext == ".jpeg" ||
            ext == ".tga" || ext == ".bmp" || ext == ".exr")
        {
            try
            {
                var raw = File.ReadAllBytes(path);
                var tex = new Texture2D(2, 2, TextureFormat.RGBA32, false);
                if (tex.LoadImage(raw))
                {
                    var d = new PixelData
                    {
                        Width = tex.width,
                        Height = tex.height,
                        Pixels = tex.GetPixels32()
                    };
                    DestroyImmediate(tex);
                    if (d.Width > 0 && d.Height > 0 && d.Pixels != null && d.Pixels.Length == d.Width * d.Height)
                        return d;
                    error = "解码结果尺寸异常";
                    return null;
                }
                DestroyImmediate(tex);
            }
            catch (Exception e)
            {
                error = e.Message;
            }
            // 解码失败继续走导入器兜底
        }

        return LoadViaImporter(path, out error);
    }

    // psd / tif / hdr / dds 等：临时切成「Default + 可读 + 不压缩」取像素，读完还原。
    // 必须切 textureType，否则 NormalMap 会被 swizzle，读到的不是源文件的通道。
    private static PixelData LoadViaImporter(string path, out string error)
    {
        error = "";
        var importer = AssetImporter.GetAtPath(path) as TextureImporter;
        if (importer == null)
        {
            error = "找不到 TextureImporter";
            return null;
        }

        var oldType = importer.textureType;
        var oldReadable = importer.isReadable;
        var oldCompression = importer.textureCompression;
        var oldMaxSize = importer.maxTextureSize;
        var oldSrgb = importer.sRGBTexture;

        try
        {
            importer.textureType = TextureImporterType.Default;
            importer.isReadable = true;
            importer.textureCompression = TextureImporterCompression.Uncompressed;
            importer.maxTextureSize = 16384;
            importer.SaveAndReimport();

            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>(path);
            if (tex == null)
            {
                error = "贴图加载失败";
                return null;
            }

            var d = new PixelData
            {
                Width = tex.width,
                Height = tex.height,
                Pixels = tex.GetPixels32()
            };
            if (d.Width <= 0 || d.Height <= 0 || d.Pixels == null || d.Pixels.Length != d.Width * d.Height)
            {
                error = "源图像素无效";
                return null;
            }
            return d;
        }
        catch (Exception e)
        {
            error = e.Message;
            return null;
        }
        finally
        {
            importer.textureType = oldType;
            importer.isReadable = oldReadable;
            importer.textureCompression = oldCompression;
            importer.maxTextureSize = oldMaxSize;
            importer.sRGBTexture = oldSrgb;
            importer.SaveAndReimport();
        }
    }

    private bool AssignSlot(int index, string path)
    {
        if (!IsTexturePath(path))
            return false;

        var data = LoadPixelData(path, out var err);
        var s = _slots[index];
        if (data == null)
        {
            s.Error = "读取失败：" + (string.IsNullOrEmpty(err) ? "无法解码该贴图" : err);
            Debug.LogError($"[合并通道图] 槽 {ChannelLabels[index]} 读取 {path} 失败：{s.Error}");
            _message = s.Error;
            _messageType = MessageType.Error;
            return false;
        }

        if (s.Thumb != null)
        {
            DestroyImmediate(s.Thumb);
            s.Thumb = null;
        }

        s.Path = path;
        s.Asset = AssetDatabase.LoadAssetAtPath<Texture2D>(path);
        s.Name = s.Asset != null ? s.Asset.name : Path.GetFileNameWithoutExtension(path);
        s.Ext = Path.GetExtension(path).ToLowerInvariant();
        s.Width = data.Width;
        s.Height = data.Height;
        s.Data = data;
        s.Error = "";

        if (index == 0 && !_nameEdited)
            _outName = MakeDefaultName(s.Name);

        _previewDirty = true;
        return true;
    }

    private void ReloadAll()
    {
        var n = 0;
        for (var i = 0; i < 4; i++)
        {
            var p = _slots[i].Path;
            if (string.IsNullOrEmpty(p)) continue;
            if (AssignSlot(i, p)) n++;
        }
        ShowNotification(new GUIContent(n > 0 ? $"已重新读取 {n} 张" : "列表为空"));
    }

    // ---------------------------------------------------------------
    // 通道采样与合成
    // ---------------------------------------------------------------
    private static byte PickChannel(int ch, float r, float g, float b, float a)
    {
        float v;
        switch (ch)
        {
            case 0: v = r; break;
            case 1: v = g; break;
            case 2: v = b; break;
            case 3: v = a; break;
            default: v = 0.2126f * r + 0.7152f * g + 0.0722f * b; break; // Rec.709 亮度
        }
        return (byte)Mathf.Clamp(Mathf.RoundToInt(v), 0, 255);
    }

    // 双线性采样（尺寸一致时坐标落在整数上，结果与原像素完全一致）
    private static void SampleColor(PixelData d, float u, float v,
        out float r, out float g, out float b, out float a)
    {
        var sx = Mathf.Clamp(u * d.Width - 0.5f, 0f, d.Width - 1f);
        var sy = Mathf.Clamp(v * d.Height - 0.5f, 0f, d.Height - 1f);
        var x0 = Mathf.FloorToInt(sx);
        var y0 = Mathf.FloorToInt(sy);
        var x1 = Mathf.Min(x0 + 1, d.Width - 1);
        var y1 = Mathf.Min(y0 + 1, d.Height - 1);
        var fx = sx - x0;
        var fy = sy - y0;

        var p00 = d.Pixels[y0 * d.Width + x0];
        var p10 = d.Pixels[y0 * d.Width + x1];
        var p01 = d.Pixels[y1 * d.Width + x0];
        var p11 = d.Pixels[y1 * d.Width + x1];

        r = Mathf.Lerp(Mathf.Lerp(p00.r, p10.r, fx), Mathf.Lerp(p01.r, p11.r, fx), fy);
        g = Mathf.Lerp(Mathf.Lerp(p00.g, p10.g, fx), Mathf.Lerp(p01.g, p11.g, fx), fy);
        b = Mathf.Lerp(Mathf.Lerp(p00.b, p10.b, fx), Mathf.Lerp(p01.b, p11.b, fx), fy);
        a = Mathf.Lerp(Mathf.Lerp(p00.a, p10.a, fx), Mathf.Lerp(p01.a, p11.a, fx), fy);
    }

    private byte ChannelByte(int index, float u, float v, bool fast, int x, int y)
    {
        var s = _slots[index];
        if (s.Data == null || s.Data.Pixels == null)
            return index == 3 ? (byte)255 : (byte)0; // 空槽：RGB 填 0，A 填 255

        var p = fast
            ? s.Data.Pixels[y * s.Width + x]
            : default(Color32);
        if (fast)
            return PickChannel(_srcCh[index], p.r, p.g, p.b, p.a);

        SampleColor(s.Data, u, v, out var r, out var g, out var b, out var a);
        return PickChannel(_srcCh[index], r, g, b, a);
    }

    // 生成合成像素。fast = 所有已填槽尺寸都等于输出尺寸时走直接索引（精确且快）
    private Color32[] Compose(int w, int h, bool fast)
    {
        var buf = new Color32[w * h];
        for (var y = 0; y < h; y++)
        {
            var v = (y + 0.5f) / h;
            for (var x = 0; x < w; x++)
            {
                var u = (x + 0.5f) / w;
                var r = ChannelByte(0, u, v, fast, x, y);
                var g = ChannelByte(1, u, v, fast, x, y);
                var b = ChannelByte(2, u, v, fast, x, y);
                var a = _use4 ? ChannelByte(3, u, v, fast, x, y) : (byte)255;
                buf[y * w + x] = new Color32(r, g, b, a);
            }
        }
        return buf;
    }

    private bool CanFastPath(int w, int h)
    {
        for (var i = 0; i < 4; i++)
        {
            if (!SlotEnabled(i)) continue;
            var d = _slots[i].Data;
            if (d == null) continue;
            if (d.Width != w || d.Height != h) return false;
        }
        return true;
    }

    // ---------------------------------------------------------------
    // 预览
    // ---------------------------------------------------------------
    private void RefreshPreview()
    {
        _previewDirty = false;

        for (var i = 0; i < 4; i++)
        {
            if (_slots[i].Thumb != null)
            {
                DestroyImmediate(_slots[i].Thumb);
                _slots[i].Thumb = null;
            }
            var d = _slots[i].Data;
            if (d != null)
                _slots[i].Thumb = MakeChannelThumb(d, _srcCh[i], 64);
        }

        if (_preview != null)
        {
            DestroyImmediate(_preview);
            _preview = null;
        }
        var px = Compose(128, 128, false);
        _preview = new Texture2D(128, 128, TextureFormat.RGBA32, false);
        _preview.SetPixels32(px);
        _preview.Apply();
        _preview.hideFlags = HideFlags.HideAndDontSave;
    }

    // 单通道的灰度缩略图：直观显示该槽真正会写入的通道数据
    private static Texture2D MakeChannelThumb(PixelData d, int ch, int size)
    {
        var px = new Color32[size * size];
        for (var y = 0; y < size; y++)
        {
            var v = (y + 0.5f) / size;
            for (var x = 0; x < size; x++)
            {
                var u = (x + 0.5f) / size;
                SampleColor(d, u, v, out var r, out var g, out var b, out var a);
                var val = PickChannel(ch, r, g, b, a);
                px[y * size + x] = new Color32(val, val, val, 255);
            }
        }
        var tex = new Texture2D(size, size, TextureFormat.RGBA32, false);
        tex.SetPixels32(px);
        tex.Apply();
        tex.hideFlags = HideFlags.HideAndDontSave;
        return tex;
    }

    // ---------------------------------------------------------------
    // UI
    // ---------------------------------------------------------------
    private void OnGUI()
    {
        EnsureStyles();
        _use4Static = _use4;

        _scroll = EditorGUILayout.BeginScrollView(_scroll);

        HandleDragDrop();
        if (_previewDirty)
            RefreshPreview();

        DrawToolbar();
        EditorGUILayout.Space(4f);
        for (var i = 0; i < 4; i++)
            DrawSlot(i);
        EditorGUILayout.Space(6f);
        DrawOutput();
        DrawFooter();

        EditorGUILayout.EndScrollView();
    }

    private void DrawToolbar()
    {
        EditorGUILayout.BeginHorizontal(EditorStyles.toolbar);

        GUILayout.Label("合并通道数", EditorStyles.miniLabel, GUILayout.Width(70f));
        var mode = _use4 ? 1 : 0;
        var newMode = GUILayout.Toolbar(mode, new[] { "3 通道 RGB", "4 通道 RGBA" }, GUILayout.Width(210f));
        if (newMode != mode)
        {
            _use4 = newMode == 1;
            _use4Static = _use4;
            _previewDirty = true;
        }

        GUILayout.FlexibleSpace();

        if (GUILayout.Button(new GUIContent("选中图依次填充", "把 Project 里当前选中的多张贴图按顺序填进 R/G/B/A"),
                EditorStyles.toolbarButton, GUILayout.Width(110f)))
        {
            var paths = GetSelectedTexturePaths();
            var added = AssignTextures(paths, FirstEmptyEnabledSlot());
            ShowNotification(new GUIContent(added > 0 ? $"已填充 {added} 张" : "没有可填充的新贴图"));
        }
        if (GUILayout.Button("重载", EditorStyles.toolbarButton, GUILayout.Width(48f)))
            ReloadAll();
        if (GUILayout.Button("清空", EditorStyles.toolbarButton, GUILayout.Width(48f)))
            ClearAll();

        EditorGUILayout.EndHorizontal();
    }

    private int FirstEmptyEnabledSlot()
    {
        for (var i = 0; i < 4; i++)
            if (SlotEnabled(i) && string.IsNullOrEmpty(_slots[i].Path))
                return i;
        return 0;
    }

    private void DrawSlot(int index)
    {
        const float rowH = 78f;
        var s = _slots[index];
        var enabled = SlotEnabled(index);
        var rect = EditorGUILayout.GetControlRect(false, rowH, GUILayout.ExpandWidth(true));
        _slotRects[index] = rect;

        GUI.Box(rect, GUIContent.none, EditorStyles.helpBox);

        // 拖放悬停高亮
        if (_hoverSlot == index && HasDraggedTextures())
        {
            var c = ChannelColors[index];
            EditorGUI.DrawRect(new Rect(rect.x, rect.y, 3f, rect.height), c);
            EditorGUI.DrawRect(new Rect(rect.x, rect.y, rect.width, 2f), c);
            EditorGUI.DrawRect(new Rect(rect.x, rect.yMax - 2f, rect.width, 2f), c);
        }

        const float pad = 6f;
        const float rightCol = 152f;
        var left = rect.x + pad;
        var top = rect.y + pad;
        var right = rect.xMax - pad - rightCol;
        var contentW = Mathf.Max(60f, right - left - 8f);

        // 通道字母标
        var badge = new Rect(left, top, 24f, 24f);
        EditorGUI.DrawRect(badge, enabled ? ChannelColors[index] : new Color(0.42f, 0.42f, 0.45f));
        GUI.Label(badge, ChannelLabels[index], _badgeStyle);

        // 通道灰度缩略图（棋盘格底）
        var thumbRect = new Rect(left, top + 28f, 40f, 40f);
        DrawCheckerboard(thumbRect, 40f, 8f);
        if (s.Thumb != null)
            GUI.DrawTexture(thumbRect, s.Thumb, ScaleMode.ScaleToFit, true);
        EditorGUI.DrawRect(new Rect(thumbRect.x, thumbRect.y, thumbRect.width, 1f), new Color(0f, 0f, 0f, 0.35f));

        var textLeft = left + 46f;
        var textW = Mathf.Max(60f, contentW - 46f);

        if (!string.IsNullOrEmpty(s.Path))
        {
            EditorGUI.LabelField(new Rect(textLeft, top, textW, 18f), s.Name, _nameStyle);
            EditorGUI.LabelField(new Rect(textLeft, top + 18f, textW, 16f), s.Path, _miniStyle);
            EditorGUI.LabelField(new Rect(textLeft, top + 34f, textW, 16f),
                $"{s.Width} x {s.Height}    {s.Ext.ToUpperInvariant().TrimStart('.')}    取源图 {SrcChannelNames[_srcCh[index]]} 通道",
                _miniStyle);
            EditorGUI.LabelField(new Rect(textLeft, top + 50f, textW, 16f),
                enabled ? "已就绪（可拖入其它贴图替换）" : "3 通道模式：本槽不参与，输出 A = 255",
                _miniStyle);
        }
        else
        {
            var hint = enabled ? "把贴图拖到这个槽里" : "3 通道模式：本槽不参与，输出 A = 255";
            EditorGUI.LabelField(new Rect(textLeft, top + 4f, textW, 20f), $"[{ChannelLabels[index]}] 空槽", _nameStyle);
            EditorGUI.LabelField(new Rect(textLeft, top + 26f, textW, 16f), hint, _miniStyle);
            EditorGUI.LabelField(new Rect(textLeft, top + 42f, textW, 16f),
                index == 3 ? "空槽默认值：A = 255（不透明）" : $"空槽默认值：{ChannelLabels[index]} = 0",
                _miniStyle);
        }

        if (!string.IsNullOrEmpty(s.Error))
            EditorGUI.LabelField(new Rect(textLeft, top + 62f, textW + rightCol, 14f), s.Error, _miniStyle);

        // 右列：取值通道 / 取选中 / 清除
        using (new EditorGUI.DisabledScope(!enabled))
        {
            EditorGUI.LabelField(new Rect(right, top, rightCol, 16f), "取源图通道", _miniStyle);
            var newCh = EditorGUI.Popup(new Rect(right, top + 18f, rightCol, 18f), _srcCh[index], SrcChannelNames);
            if (newCh != _srcCh[index])
            {
                _srcCh[index] = newCh;
                _previewDirty = true;
            }

            if (GUI.Button(new Rect(right, top + 42f, rightCol * 0.5f - 2f, 20f),
                    new GUIContent("取选中", "把 Project 里当前选中的贴图放入本槽")))
            {
                var obj = Selection.activeObject;
                var p = obj != null ? AssetDatabase.GetAssetPath(obj) : "";
                if (IsTexturePath(p))
                {
                    AssignSlot(index, p);
                    ShowNotification(new GUIContent($"已放入 {ChannelLabels[index]} 槽"));
                }
                else
                {
                    ShowNotification(new GUIContent("当前选中的不是可用贴图"));
                }
            }

            using (new EditorGUI.DisabledScope(string.IsNullOrEmpty(s.Path)))
            {
                if (GUI.Button(new Rect(right + rightCol * 0.5f + 2f, top + 42f, rightCol * 0.5f - 2f, 20f),
                        new GUIContent("清除", "仅清空本槽，不删除磁盘文件")))
                    ClearSlot(index);
            }
        }

    }

    private static void DrawCheckerboard(Rect rect, float size, float cell)
    {
        var cells = Mathf.CeilToInt(size / cell);
        for (var y = 0; y < cells; y++)
        {
            for (var x = 0; x < cells; x++)
            {
                var light = (x + y) % 2 == 0;
                EditorGUI.DrawRect(
                    new Rect(rect.x + x * cell, rect.y + y * cell, cell, cell),
                    light ? new Color(0.30f, 0.30f, 0.30f, 1f) : new Color(0.22f, 0.22f, 0.22f, 1f));
            }
        }
    }

    private void DrawOutput()
    {
        EditorGUILayout.LabelField("合成结果", EditorStyles.boldLabel);
        EditorGUILayout.BeginHorizontal(EditorStyles.helpBox);

        const float size = 128f;
        var previewRect = GUILayoutUtility.GetRect(size, size, GUILayout.Width(size), GUILayout.Height(size));
        DrawCheckerboard(previewRect, size, 10f);
        if (_preview != null)
            GUI.DrawTexture(previewRect, _preview, ScaleMode.ScaleToFit, true);
        var border = new Color(0f, 0f, 0f, 0.4f);
        EditorGUI.DrawRect(new Rect(previewRect.x, previewRect.y, previewRect.width, 1f), border);
        EditorGUI.DrawRect(new Rect(previewRect.x, previewRect.yMax - 1f, previewRect.width, 1f), border);

        EditorGUILayout.BeginVertical(GUILayout.ExpandWidth(true));
        EditorGUILayout.LabelField("实时预览（棋盘格显示透明区域）", _wrapMiniStyle);
        EditorGUILayout.Space(4f);

        EditorGUILayout.BeginHorizontal();
        EditorGUILayout.LabelField("文件名", _miniStyle, GUILayout.Width(48f));
        var newName = EditorGUILayout.TextField(_outName);
        if (newName != _outName)
        {
            _outName = newName;
            _nameEdited = true;
        }
        EditorGUILayout.LabelField(".png", _miniStyle, GUILayout.Width(30f));
        EditorGUILayout.EndHorizontal();

        var folder = OutputFolder();
        EditorGUILayout.LabelField(string.IsNullOrEmpty(folder)
                ? "保存位置：请先给 R 槽指定一张图"
                : "保存位置：" + OutputPath(),
            _wrapMiniStyle);
        EditorGUILayout.LabelField(
            $"尺寸：{(_slots[0].Width > 0 ? _slots[0].Width + " x " + _slots[0].Height : "—")}    " +
            $"输出：{(_use4 ? "RGBA（4 通道）" : "RGB（3 通道）")}    PNG",
            _wrapMiniStyle);
        EditorGUILayout.EndVertical();

        EditorGUILayout.EndHorizontal();
    }

    private void DrawFooter()
    {
        EditorGUILayout.Space(4f);

        var warnings = BuildWarnings();
        if (!string.IsNullOrEmpty(warnings))
            EditorGUILayout.HelpBox(warnings, MessageType.Warning);

        _linear = EditorGUILayout.ToggleLeft(
            "线性数据（关闭 sRGB）—— 打包 ORM / 遮罩 / 数据图时勾选，颜色图请留空", _linear);

        EditorGUILayout.HelpBox(
            "每个槽默认读取源图的 R 通道：按通道拆图生成的灰度图数值存在 R/G/B，A 恒为 255。\n" +
            "若源图是彩色图，请在右侧「取源图通道」里改选 G / B / A / 亮度。\n" +
            "尺寸不一致的槽会自动缩放到 R 槽尺寸；输出为 8 位 PNG，四张源图保持不动。",
            MessageType.None);

        var canMerge = _slots[0].Data != null && !string.IsNullOrEmpty(OutputFolder());
        EditorGUILayout.Space(2f);
        using (new EditorGUI.DisabledScope(!canMerge))
        {
            if (GUILayout.Button($"合成并生成 PNG  →  {(_use4 ? "RGBA" : "RGB")}", GUILayout.Height(36f)))
                DoMerge();
        }

        if (!string.IsNullOrEmpty(_message))
            EditorGUILayout.HelpBox(_message, _messageType);
    }

    private string BuildWarnings()
    {
        var lines = new List<string>();

        if (_slots[0].Data == null)
            lines.Add("R 槽为空：请拖入一张贴图，输出尺寸与保存文件夹都以它为准。");

        var w = _slots[0].Width;
        var h = _slots[0].Height;
        if (w > 0)
        {
            for (var i = 1; i < 4; i++)
            {
                if (!SlotEnabled(i)) continue;
                var s = _slots[i];
                if (s.Data == null) continue;
                if (s.Width != w || s.Height != h)
                    lines.Add($"{ChannelLabels[i]} 槽尺寸 {s.Width}×{s.Height} 与 R 槽 {w}×{h} 不同，将缩放到 R 槽尺寸。");
            }
        }

        var empty = new List<string>();
        for (var i = 0; i < 4; i++)
        {
            if (!SlotEnabled(i)) continue;
            if (_slots[i].Data == null) empty.Add(ChannelLabels[i]);
        }
        if (empty.Count > 0)
            lines.Add($"空槽 {string.Join(" / ", empty)} 使用默认值（RGB = 0，A = 255）。");

        var outPath = OutputPath();
        if (!string.IsNullOrEmpty(outPath))
        {
            for (var i = 0; i < 4; i++)
            {
                if (string.Equals(_slots[i].Path, outPath, StringComparison.OrdinalIgnoreCase))
                {
                    lines.Add("输出文件名与某张源图同名，请改名后再合成，避免覆盖源图。");
                    break;
                }
            }
        }

        return string.Join("\n", lines);
    }

    // ---------------------------------------------------------------
    // 输出路径
    // ---------------------------------------------------------------
    private string OutputFolder()
    {
        var r = _slots[0].Path;
        if (string.IsNullOrEmpty(r)) return "";
        return (Path.GetDirectoryName(r) ?? "Assets").Replace('\\', '/');
    }

    private string OutputPath()
    {
        var folder = OutputFolder();
        if (string.IsNullOrEmpty(folder)) return "";
        return Path.Combine(folder, SafeFileName(_outName) + ".png").Replace('\\', '/');
    }

    private static string MakeDefaultName(string rName)
    {
        var n = string.IsNullOrEmpty(rName) ? "Merged" : rName;
        foreach (var suffix in new[] { "_R", "_Red", "_r" })
        {
            if (n.EndsWith(suffix, StringComparison.Ordinal))
            {
                n = n.Substring(0, n.Length - suffix.Length);
                break;
            }
        }
        return n + "_Merged";
    }

    private static string SafeFileName(string raw)
    {
        var s = (raw ?? "").Trim();
        foreach (var c in Path.GetInvalidFileNameChars())
            s = s.Replace(c, '_');
        s = s.Replace('/', '_').Replace('\\', '_').Replace(':', '_')
             .Replace('*', '_').Replace('?', '_').Replace('"', '_')
             .Replace('<', '_').Replace('>', '_').Replace('|', '_');
        s = s.Trim().TrimEnd('.', ' ');
        return s.Length > 0 ? s : "ChannelMerge";
    }

    // ---------------------------------------------------------------
    // 合成并写出
    // ---------------------------------------------------------------
    private void DoMerge()
    {
        var r = _slots[0];
        if (r.Data == null)
        {
            SetMessage("请先在 R 槽放入一张贴图（它决定输出尺寸与保存位置）。", MessageType.Error);
            return;
        }

        var outPath = OutputPath();
        if (string.IsNullOrEmpty(outPath))
        {
            SetMessage("无法确定输出路径，请检查 R 槽贴图。", MessageType.Error);
            return;
        }

        // 严禁覆盖四张源图中的任何一张
        for (var i = 0; i < 4; i++)
        {
            if (string.Equals(_slots[i].Path, outPath, StringComparison.OrdinalIgnoreCase))
            {
                SetMessage("输出文件名与源图同名，会覆盖源图。请修改文件名后再合成。", MessageType.Error);
                return;
            }
        }

        if (File.Exists(outPath) && !EditorUtility.DisplayDialog("确认合成",
                $"文件已存在，将被覆盖：\n{outPath}\n\n四张源图不会被修改。\n\n继续？",
                "确定合成", "取消"))
            return;

        var width = r.Width;
        var height = r.Height;
        var fast = CanFastPath(width, height);

        try
        {
            EditorUtility.DisplayProgressBar("合并通道图", "正在合成像素…", 0.35f);
            var pixels = Compose(width, height, fast);

            EditorUtility.DisplayProgressBar("合并通道图", "正在编码 PNG…", 0.8f);
            // 3 通道模式用 RGB24，编码出来的是不带 Alpha 的 RGB PNG；4 通道用 RGBA32
            var bytes = EncodePixels(pixels, width, height, _use4);
            if (bytes == null || bytes.Length == 0)
                throw new Exception("PNG 编码器返回空数据");

            File.WriteAllBytes(outPath, bytes);
        }
        catch (Exception e)
        {
            SetMessage("合成失败，未生成文件：" + e.Message, MessageType.Error);
            Debug.LogError($"[合并通道图] 合成失败：{e.Message}");
            return;
        }
        finally
        {
            EditorUtility.ClearProgressBar();
        }

        AssetDatabase.Refresh();
        TuneCreatedImporter(outPath, width, height);

        var created = AssetDatabase.LoadAssetAtPath<Texture2D>(outPath);
        if (created != null)
            EditorGUIUtility.PingObject(created);

        var msg = $"已生成：{outPath}\n" +
                  $"{width} x {height} · {(_use4 ? "RGBA 4 通道" : "RGB 3 通道")} · 8 位 PNG\n" +
                  $"四张源图保持不动；导入设置已设为不压缩 / 关 Mipmap / MaxSize ≥ 源尺寸。";
        SetMessage(msg, MessageType.Info);
        Debug.Log("[合并通道图] " + msg);
        ShowNotification(new GUIContent("合成完成"));
    }

    // 优先用目标格式编码；个别 Unity 版本不允许在 RGB24 上 SetPixels32 时，退回 RGBA32
    // （此时 PNG 会带一条恒为 255 的 Alpha 通道，通道数据本身完全一致）
    private static byte[] EncodePixels(Color32[] pixels, int width, int height, bool rgba)
    {
        var formats = rgba
            ? new[] { TextureFormat.RGBA32 }
            : new[] { TextureFormat.RGB24, TextureFormat.RGBA32 };

        foreach (var format in formats)
        {
            var tex = new Texture2D(width, height, format, false);
            try
            {
                tex.SetPixels32(pixels);
                tex.Apply();
                return tex.EncodeToPNG();
            }
            catch
            {
                if (format == TextureFormat.RGBA32)
                    throw; // 最后一种格式仍失败，把异常交给外层
            }
            finally
            {
                DestroyImmediate(tex);
            }
        }
        return null;
    }

    private void TuneCreatedImporter(string path, int width, int height)
    {
        var importer = AssetImporter.GetAtPath(path) as TextureImporter;
        if (importer == null) return;

        var needMax = Mathf.Clamp(Mathf.NextPowerOfTwo(Mathf.Max(width, height)), 32, 8192);
        if (importer.maxTextureSize < needMax)
            importer.maxTextureSize = needMax;
        importer.textureCompression = TextureImporterCompression.Uncompressed;
        importer.mipmapEnabled = false;
        importer.sRGBTexture = !_linear;
        importer.SaveAndReimport();
    }

    private void SetMessage(string text, MessageType type)
    {
        _message = text;
        _messageType = type;
        Repaint();
    }
}
