新刘海独立资源（Quadratic2）

使用对象：当前场景顶层 Hsin.Xin.Bangs；不替换 Hsin01 下的刘海。
Materials/Q2_Bangs.mat：独立头发材质。
Materials/Q2_Bangs_Outline.mat：独立描边材质。
Shaders/Q2_Bangs.shader：Shader 名称 Quadratic2/Bangs/Hair。
Shaders/Q2_Bangs_Outline.shader：Shader 名称 Quadratic2/Bangs/Outline。
Shaders/ 下的 HLSL 都是独立副本，局部 include 已在此目录内闭合。
Textures/ 下四张贴图均为独立副本，保留原导入设置并使用新 GUID。
Editor/Quadratic2BangsShaderGUI.cs：独立材质面板，避免类名冲突。

透明深度依赖：保留现有 HsinShaderBindings 和 HsinCharacterRenderFeature。
它们是项目公共渲染流程；读取新材质上的遮罩贴图和透明参数，因此仍能正确显示。
Reference/Q2_Bangs_NearestDepth.shader 仅为该公共深度 Shader 的独立参考副本；
公共 Render Feature 当前不会自动改用它。以后若重写深度流程，需要显式接入。
URP 的 Packages/Unity 内置 include 沿用项目安装版本。

Editor/Quadratic2BangsCopySetup.cs 仅用于本次材质切换和校验；不会修改 FBX、
旧材质、旧 Shader 或旧贴图。完成记录存在 SetupResult.json 后不再自动执行。
可通过 Tools > Quadratic2 > Bangs > Apply Independent Materials 手动重新运行。
