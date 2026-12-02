using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Serialization;
#if UNITY_EDITOR
using UnityEditor;
using UnityEditor.SceneManagement;
#endif

namespace ObscuredByClouds.Gameplay
{
    /// <summary>Procedural day/night sky and volumetric clouds, driven by one directional light.</summary>
    [ExecuteAlways, DisallowMultipleComponent]
    [AddComponentMenu("ObscuredByClouds/Time Of Day 昼夜变化")]
    public sealed partial class TimeOfDay : MonoBehaviour
    {
        [Header("天空与唯一平行光")]
        public Material SkyboxMaterial;
        [Tooltip("白天照太阳，夜间切换为月光；始终复用这一盏 Directional Light。")]
        public Transform SunLight;
        public Texture2D MoonTexture;
        public float SunMoonAngleAdjust = -5;
        [Header("时间控制")]
        public bool UseTimeline = true;
        [Range(0, 24)] public float Timeline = 12;
        public float TimelineOffset = -12;
        public bool ProgressTime = true;
        [Tooltip("每秒经过的游戏小时数；0.02 对应现实 20 分钟一个昼夜。")]
        public float TimelineSpeed = .02f;
        public float Latitude = 130.5f;
        public float Longitude = 87;
        [Header("天空颜色（原 TimeOfDay 曲线）")]
        [GradientUsage(true)] public Gradient HorizonColor = new Gradient();
        [GradientUsage(true)] public Gradient ZenithColor = new Gradient();
        public AnimationCurve HorizonFalloff = AnimationCurve.Linear(-1, 1, 1, 1);
        public float HorizonTilt = .2f;
        public float HorizonOffset = -.2f;
        [Header("太阳与月亮")]
        [GradientUsage(true)] public Gradient SunColor = new Gradient();
        public AnimationCurve SunIntensity = AnimationCurve.Linear(-1, .5f, 1, .5f);
        public float SunRadius = .02f, SunBloom = 1.27f, SunScattering = .3f;
        [GradientUsage(true)] public Gradient MoonColor = new Gradient();
        public AnimationCurve MoonIntensity = AnimationCurve.Linear(-1, .5f, 1, .5f);
        [Tooltip("月亮尺寸倍率，默认 2；无上限，增大数值会持续放大月亮。")]
        public float MoonSize = 2f;
        public float MoonBloom = 5, MoonScattering = .5f;
        [Header("夜空")]
        [GradientUsage(true)] public Gradient StarsColor = new Gradient();
        [Min(0)] public float StarsIntensity = 100f;
        public Vector2 StarTilling = new Vector2(2, 2);
        [Header("体积云昼夜颜色")]
        [Tooltip("按太阳高度采样，控制体积云颜色；不影响天空、太阳、月亮或主光颜色。")]
        [GradientUsage(true)] public Gradient CloudsBackgroundColor = new Gradient();
        [Tooltip("横轴为太阳高度 -1～1，纵轴为体积云亮度倍率；0 为黑色云，保持云的遮挡与密度。")]
        public AnimationCurve CloudsBackgroundBrightness = AnimationCurve.Linear(-1, .5f, 1, .5f);
        [Header("主光与环境光")]
        public bool ControlLighting = true;
        public Gradient SunLightColor = new Gradient();
        public AnimationCurve SunLightIntensity = AnimationCurve.Linear(0, 1, 1, 1);
        public Gradient MoonLightColor = new Gradient();
        public AnimationCurve MoonLightIntensity = AnimationCurve.Linear(0, 1, 1, .5f);
        [GradientUsage(true)] public Gradient SkyLightColor = new Gradient();
        [Min(0)] public float DayLightMultiplier = 1;
        [Min(0)] public float MoonLightMultiplier = .15f;
        public Color DayAmbientSky, DayAmbientEquator, DayAmbientGround;
        [Range(0, 1)] public float NightAmbientBrightness = .15f;
        [Header("雾效控制")]
        public bool ControlFog = true;
        [FormerlySerializedAs("DayFogColor"), SerializeField, HideInInspector]
        Color legacyDayFogColor;
        [InspectorName("Day Fog Color"), GradientUsage(true)]
        [Tooltip("与 Zenith Color 一样按太阳高度采样：左端为夜间，中部约为日出/日落，右端为白天。首次升级复制 Zenith Color，此后可独立编辑雾色；颜色直接用于雾，不再额外叠加环境光染色。需启用 Control Lighting 和 Control Fog。")]
        public Gradient DayFogColorGradient = new Gradient();
        [SerializeField, HideInInspector] bool fogColorGradientInitialized;
        [InspectorName("Start（雾起始距离）"), Min(0)]
        [Tooltip("对应 Lighting / Environment 的 Fog Start，单位为米；线性雾从这里开始。首次接入沿用场景原值。")]
        public float FogStartDistance = 58f;
        [InspectorName("End（雾结束距离）"), Min(0)]
        [Tooltip("对应 Lighting / Environment 的 Fog End，单位为米；整体雾效强度为 1 时与 Environment 一致，大于 1 时缩短雾的过渡距离。Start / End 仅对 Linear 雾模式生效。")]
        public float FogEndDistance = 250f;
        [SerializeField, HideInInspector] bool fogDistancesInitialized;
        [InspectorName("整体雾效强度")]
        [Tooltip("以接入时场景的雾设置为基准：1 保持原效果，0 关闭雾，大于 1 增强雾。线性雾保持起点并缩短过渡距离，指数雾增加密度。需启用 Control Lighting 和 Control Fog。")]
        [Min(0)] public float GlobalFogStrength = 1f;
        [InspectorName("海水昼夜雾效影响（调试）"), Range(0, 1)]
        [Tooltip("统一控制海水昼夜雾与天空地平线雾色渐变：0 保持原水面和天空；1 完整叠加，中间值平滑混合。需启用 Control Lighting 和 Control Fog。")]
        public float WaterFogInfluence = 0f;
        [InspectorName("天空雾色渐变宽度（度）"), Range(.1f, 60f)]
        [Tooltip("从世界水平线向上、向下各自淡出的角度范围；水平线处最浓，超过此角度恢复原天空。强度共用 Water Fog Influence，颜色共用 Day Fog Color Gradient。")]
        public float SkyFogGradientWidth = 12f;
        [Header("环境光总强度 / 十二时辰")]
        [InspectorName("环境光总强度")]
        [Tooltip("三路环境光共同的亮度倍率。最终环境光 = 原有昼夜环境光 × 此强度 × 时辰曲线；1 保持原亮度，0 关闭环境补光。")]
        [Min(0)] public float GlobalAmbientLightStrength = 1f;
        [InspectorName("环境光时辰曲线（0～24小时）")]
        [Tooltip("横轴直接对应 Timeline 小时，纵轴为环境光倍率。0/24 子、2 丑、4 寅、6 卯、8 辰、10 巳、12 午、14 未、16 申、18 酉、20 戌、22 亥。默认全为 1；建议 0 与 24 的值相同，以便昼夜循环衔接。")]
        public AnimationCurve AmbientLightByTimeline = new AnimationCurve(
            new Keyframe(0, 1), new Keyframe(2, 1), new Keyframe(4, 1),
            new Keyframe(6, 1), new Keyframe(8, 1), new Keyframe(10, 1),
            new Keyframe(12, 1), new Keyframe(14, 1), new Keyframe(16, 1),
            new Keyframe(18, 1), new Keyframe(20, 1), new Keyframe(22, 1), new Keyframe(24, 1));
        public float CurrentAmbientLightStrength { get; private set; } = 1f;
        [Header("天空环境反射 / 材质间接光")]
        [Tooltip("启用后，总强度与时间曲线同时控制天空环境反射及已接入 Shader 的间接光；关闭后恢复原有昼夜反射强度。")]
        public bool ControlIndirectLighting = true;
        [Tooltip("天空反射 = 原有昼夜反射强度 × 此倍率 × 时间曲线；已接入 Shader 的材质间接光也继续使用此倍率。0 关闭天空环境反射。")]
        [Min(0)] public float GlobalIndirectLightStrength = 1f;
        [Tooltip("横轴直接使用 Timeline 的 0～24 小时，纵轴为天空环境反射与已接入材质间接光的共同倍率。12 对应中午，建议 0 与 24 的值保持一致。")]
        public AnimationCurve IndirectLightByTimeline = new AnimationCurve(
            new Keyframe(0, .025f), new Keyframe(5, .04f), new Keyframe(6, .12f),
            new Keyframe(8, .65f), new Keyframe(12, 1f), new Keyframe(16, .7f),
            new Keyframe(18, .16f), new Keyframe(20, .05f), new Keyframe(24, .025f));
        public float CurrentIndirectLightStrength { get; private set; } = 1f;
        [Header("环境反射更新")]
        [Tooltip("按设定间隔刷新天空环境反射缓存，编辑模式与运行模式均生效。此开关控制缓存刷新，反射亮度由上方总强度与时间曲线控制。")]
        public bool UpdateEnvironment = true;
        [Tooltip("天空环境反射缓存的刷新间隔，单位为秒，最小 0.5 秒。固定 Timeline 时也会按此间隔刷新；此数值不是反射强度。")]
        [Min(.5f)] public float EnvironmentUpdateInterval = 2;
        public float SunElevation { get; private set; }
        public bool IsNight => SunElevation < 0;
        public float EffectiveHour => Mathf.Repeat(Timeline + TimelineOffset, 24);
        float lastEnvironmentTime = float.NegativeInfinity;
        Material previousSky;
        Quaternion previousRotation;
        Color previousLightColor, previousAmbientSky, previousAmbientEquator, previousAmbientGround, previousFog;
        float previousLightIntensity, previousReflection;
        bool previousFogEnabled;
        float previousFogDensity, previousFogStart, previousFogEnd;
        // Persist the unscaled settings so saving/reopening never compounds the multiplier.
        [SerializeField, HideInInspector] bool fogBaselineInitialized;
        [SerializeField, HideInInspector] bool baselineFogEnabled;
        [SerializeField, HideInInspector] float baselineFogDensity, baselineFogStart, baselineFogEnd;
        AmbientMode previousAmbientMode;
        DefaultReflectionMode previousReflectionMode;
        Light previousSun;
        bool captured;
        Quaternion manualSunRotation, lastAppliedRotation;
        bool manualInitialized;

        void OnEnable()
        {
            lastEnvironmentTime = float.NegativeInfinity;
#if UNITY_EDITOR
            EditorApplication.update -= TickEditorEnvironment;
            EditorApplication.update += TickEditorEnvironment;
#endif
            if (!SunLight || !SkyboxMaterial) return;
            var light = SunLight.GetComponent<Light>();
            if (!light || light.type != LightType.Directional) return;
            previousSky = RenderSettings.skybox; previousSun = RenderSettings.sun;
            previousRotation = SunLight.rotation; previousLightColor = light.color; previousLightIntensity = light.intensity;
            previousAmbientMode = RenderSettings.ambientMode;
            previousAmbientSky = RenderSettings.ambientSkyColor; previousAmbientEquator = RenderSettings.ambientEquatorColor; previousAmbientGround = RenderSettings.ambientGroundColor;
            previousFog = RenderSettings.fogColor; previousReflection = RenderSettings.reflectionIntensity; previousReflectionMode = RenderSettings.defaultReflectionMode;
            previousFogEnabled = RenderSettings.fog; previousFogDensity = RenderSettings.fogDensity;
            previousFogStart = RenderSettings.fogStartDistance; previousFogEnd = RenderSettings.fogEndDistance;
            captured = true; ApplyTimeOfDay();
        }
        void OnValidate()
        {
            EnsureFogColorGradient();
            Timeline = Mathf.Repeat(Timeline, 24);
            FogStartDistance = Mathf.Max(0, FogStartDistance);
            FogEndDistance = Mathf.Max(FogStartDistance + .01f, FogEndDistance);
#if UNITY_EDITOR
            EditorApplication.delayCall -= RefreshEditorLighting;
            EditorApplication.delayCall += RefreshEditorLighting;
#endif
        }
#if UNITY_EDITOR
        void TickEditorEnvironment()
        {
            if (!this || !isActiveAndEnabled || EditorApplication.isPlayingOrWillChangePlaymode
                || EditorUtility.IsPersistent(this) || PrefabStageUtility.GetPrefabStage(gameObject) != null) return;
            // Material GI responds immediately even when cubemap refresh is disabled.
            ApplyIndirectLightControl();
            if (!ShouldUpdateEnvironment() || !SunLight || !SkyboxMaterial) return;
            var light = SunLight.GetComponent<Light>();
            if (light && light.type == LightType.Directional) RefreshEditorLighting();
        }
        void RefreshEditorLighting()
        {
            if (!this || !isActiveAndEnabled) return;
            ApplyTimeOfDay(); SceneView.RepaintAll(); EditorApplication.QueuePlayerLoopUpdate();
        }
#endif
        bool ShouldUpdateEnvironment() => UpdateEnvironment
            && Time.realtimeSinceStartup - lastEnvironmentTime >= Mathf.Max(.5f, EnvironmentUpdateInterval);
        void Update()
        {
            if (Application.IsPlaying(gameObject) && ProgressTime) Timeline = Mathf.Repeat(Timeline + TimelineSpeed * Time.deltaTime, 24);
            ApplyTimeOfDay();
        }
        static Vector4 Rgb(Color c) => new Vector4(c.r, c.g, c.b, c.a);
        static Color Ratio(Color value, Color reference) => new Color(value.r / Mathf.Max(.02f, reference.r), value.g / Mathf.Max(.02f, reference.g), value.b / Mathf.Max(.02f, reference.b));
        void EnsureFogColorGradient()
        {
            if (fogColorGradientInitialized && DayFogColorGradient != null) return;
            DayFogColorGradient = new Gradient();
            if (ZenithColor != null)
            {
                DayFogColorGradient.SetKeys(ZenithColor.colorKeys, ZenithColor.alphaKeys);
                DayFogColorGradient.mode = ZenithColor.mode;
            }
            else
                DayFogColorGradient.SetKeys(new[] { new GradientColorKey(legacyDayFogColor, 0), new GradientColorKey(legacyDayFogColor, 1) },
                    new[] { new GradientAlphaKey(1, 0), new GradientAlphaKey(1, 1) });
            fogColorGradientInitialized = true;
        }
        void ApplyFog(Color color)
        {
            if (!fogBaselineInitialized)
            {
                baselineFogEnabled = RenderSettings.fog; baselineFogDensity = RenderSettings.fogDensity;
                baselineFogStart = RenderSettings.fogStartDistance; baselineFogEnd = RenderSettings.fogEndDistance;
                fogBaselineInitialized = true;
            }
            if (!fogDistancesInitialized)
            {
                FogStartDistance = Mathf.Max(0, baselineFogStart);
                FogEndDistance = Mathf.Max(FogStartDistance + .01f, baselineFogEnd);
                fogDistancesInitialized = true;
            }
            float start = Mathf.Max(0, FogStartDistance), end = Mathf.Max(start + .01f, FogEndDistance);
            float strength = Mathf.Max(0, GlobalFogStrength);
            RenderSettings.fog = baselineFogEnabled && strength > 0;
            RenderSettings.fogDensity = baselineFogDensity * strength;
            RenderSettings.fogStartDistance = start;
            RenderSettings.fogEndDistance = RenderSettings.fogMode == FogMode.Linear && strength > 0
                ? start + (end - start) / Mathf.Max(.0001f, strength) : end;
            RenderSettings.fogColor = color;
        }
        void ApplyIndirectLightControl()
        {
            CurrentIndirectLightStrength = 1f;
            if (ControlIndirectLighting)
            {
                float strength = Mathf.Max(0, GlobalIndirectLightStrength);
                float curve = Mathf.Max(0, IndirectLightByTimeline != null ? IndirectLightByTimeline.Evaluate(Mathf.Repeat(Timeline, 24)) : 1f);
                CurrentIndirectLightStrength = strength > 0 && curve > 0 ? strength * curve : 0f;
            }
            Shader.SetGlobalVector("_OBCIndirectLightControl", new Vector4(ControlIndirectLighting ? 1f : 0f, CurrentIndirectLightStrength, 0, 0));
        }
        public void ApplyTimeOfDay()
        {
            EnsureFogColorGradient();
            if (!isActiveAndEnabled) return;
#if UNITY_EDITOR
            if (EditorUtility.IsPersistent(this) || PrefabStageUtility.GetPrefabStage(gameObject) != null) return;
#endif
            // Publishing the material multiplier does not require a skybox or main light.
            ApplyIndirectLightControl();
            Shader.SetGlobalFloat("_ObcTodWaterFogInfluence", ControlLighting && ControlFog && GlobalFogStrength > 0 ? Mathf.Clamp01(WaterFogInfluence) : 0f);
            if (!SunLight || !SkyboxMaterial) return;
            var light = SunLight.GetComponent<Light>();
            if (!light || light.type != LightType.Directional) return;
            if (!UseTimeline && (!manualInitialized || Quaternion.Angle(SunLight.rotation, lastAppliedRotation) > .01f))
            { manualSunRotation = SunLight.rotation; manualInitialized = true; }
            Quaternion sun = UseTimeline ? Quaternion.Euler(0, Longitude, -Latitude) * Quaternion.Euler(EffectiveHour * 15 - 90, 180, 0) : manualSunRotation;
            Quaternion moon = sun * Quaternion.Euler(SunMoonAngleAdjust, -180, 0);
            Vector3 sunDirection = -(sun * Vector3.forward), moonDirection = -(moon * Vector3.forward);
            SunElevation = sunDirection.y;
            float elevation01 = Mathf.Clamp01(SunElevation * .5f + .5f), moonElevation = moonDirection.y;
            Color horizonFog = DayFogColorGradient.Evaluate(elevation01);
            if (QualitySettings.activeColorSpace == ColorSpace.Linear) horizonFog = horizonFog.linear;
            Shader.SetGlobalVector("_ObcTodHorizonFogColor", Rgb(horizonFog));
            Shader.SetGlobalFloat("_ObcTodHorizonFogSinWidth", Mathf.Sin(Mathf.Clamp(SkyFogGradientWidth, .1f, 60f) * Mathf.Deg2Rad));
            float maximumElevation = Mathf.Max(.1f, Mathf.Abs(Mathf.Cos(Latitude * Mathf.Deg2Rad)));
            float dayReference = .5f + maximumElevation * .5f;
            float daylight = Mathf.SmoothStep(0, 1, Mathf.InverseLerp(-.15f, .25f, SunElevation));
            bool hdriMode = SelectedSkyMode == CloudSkyMode.HDRI;
            Shader.SetGlobalFloat("_ObcTodEnabled", hdriMode ? 0 : 1);
            Color horizon = HorizonColor.Evaluate(elevation01), zenith = ZenithColor.Evaluate(elevation01);
            Color sunColor = SunColor.Evaluate(elevation01), moonColor = MoonColor.Evaluate(elevation01);
            Color stars = StarsColor.Evaluate(elevation01), clouds = CloudsBackgroundColor.Evaluate(elevation01);
            float sunIntensity = Mathf.Max(0, SunIntensity.Evaluate(SunElevation)), moonIntensity = Mathf.Max(0, MoonIntensity.Evaluate(moonElevation));
            float falloff = Mathf.Max(.001f, HorizonFalloff.Evaluate(SunElevation));
            float cloudBrightness = Mathf.Max(0, CloudsBackgroundBrightness.Evaluate(SunElevation));
            RenderSettings.skybox = hdriMode ? ApplyHDRISky(clouds, cloudBrightness) : SkyboxMaterial;
            Shader.SetGlobalVector("_ObcTodHorizonColor", Rgb(horizon));
            Shader.SetGlobalVector("_ObcTodZenithColor", Rgb(zenith));
            Shader.SetGlobalVector("_ObcTodSkyParams", new Vector4(falloff, HorizonTilt, HorizonOffset, 0));
            Shader.SetGlobalVector("_ObcTodSunDirection", sunDirection);
            Shader.SetGlobalVector("_ObcTodMoonDirection", moonDirection);
            Shader.SetGlobalVector("_ObcTodSunColor", Rgb(sunColor));
            Shader.SetGlobalVector("_ObcTodMoonColor", Rgb(moonColor));
            Shader.SetGlobalVector("_ObcTodDiscParams", new Vector4(Mathf.Max(0, SunRadius), Mathf.Max(.0001f, MoonSize), SunBloom, MoonBloom));
            Shader.SetGlobalVector("_ObcTodScatterParams", new Vector4(SunScattering, MoonScattering, sunIntensity, moonIntensity));
            Shader.SetGlobalVector("_ObcTodStars", Rgb(stars * Mathf.Max(0, StarsIntensity)));
            Shader.SetGlobalVector("_ObcTodCloudColor", Rgb(clouds));
            // T_Background still supplies stars and twinkle; its static cloud channel is replaced.
            float staticCloudBrightness = VolumetricClouds ? 0 : cloudBrightness;
            Shader.SetGlobalVector("_ObcTodBackgroundParams", new Vector4(StarTilling.x, StarTilling.y, staticCloudBrightness, 0));
            Shader.SetGlobalTexture("_ObcTodMoonTex", MoonTexture ? MoonTexture : Texture2D.whiteTexture);
            var background = SkyboxMaterial.GetTexture("_BackGroundTex");
            Shader.SetGlobalTexture("_ObcTodBackgroundTex", background ? background : Texture2D.blackTexture);
            // Keep the original ProcedualSky material controls live as well as
            // passing the same values to the ocean's reflection/horizon shader.
            SkyboxMaterial.SetVector("_SunDirection", sunDirection); SkyboxMaterial.SetVector("_MoonDirection", moonDirection);
            SkyboxMaterial.SetColor("_HorizonColor", horizon); SkyboxMaterial.SetColor("_ZenithColor", zenith);
            SkyboxMaterial.SetFloat("_HorizonFalloff", falloff); SkyboxMaterial.SetFloat("_HorizonTilt", HorizonTilt); SkyboxMaterial.SetFloat("_HorizonOffset", HorizonOffset);
            SkyboxMaterial.SetColor("_SunColor", sunColor); SkyboxMaterial.SetFloat("_SunIntensity", sunIntensity);
            SkyboxMaterial.SetFloat("_SunRadius", Mathf.Max(0, SunRadius)); SkyboxMaterial.SetFloat("_SunBloom", SunBloom); SkyboxMaterial.SetFloat("_SunScattering", SunScattering);
            SkyboxMaterial.SetColor("_MoonColor", moonColor); SkyboxMaterial.SetFloat("_MoonIntensity", moonIntensity);
            SkyboxMaterial.SetFloat("_MoonSize", Mathf.Max(.0001f, MoonSize)); SkyboxMaterial.SetFloat("_MoonBloom", MoonBloom); SkyboxMaterial.SetFloat("_MoonScattering", MoonScattering);
            if (MoonTexture) SkyboxMaterial.SetTexture("_MoonTex", MoonTexture);
            SkyboxMaterial.SetColor("_StarsColor", stars); SkyboxMaterial.SetFloat("_StarsIntensity", Mathf.Max(0, StarsIntensity));
            SkyboxMaterial.SetVector("_StarTilling", new Vector4(StarTilling.x, StarTilling.y, 0, 0));
            SkyboxMaterial.SetColor("_CloudsBackgroundColor", clouds); SkyboxMaterial.SetFloat("_CloudsBackgroundBrightness", staticCloudBrightness);
            float ambientCurve = AmbientLightByTimeline != null && AmbientLightByTimeline.length > 0
                ? AmbientLightByTimeline.Evaluate(Mathf.Repeat(Timeline, 24)) : 1f;
            CurrentAmbientLightStrength = ControlLighting
                ? Mathf.Max(0, GlobalAmbientLightStrength) * Mathf.Max(0, ambientCurve) : 1f;
            if (ControlLighting)
            {
                // Fade to zero around the horizon before changing the single light's direction.
                bool sunIsKey = SunElevation >= 0;
                Vector3 direction = sunIsKey ? sunDirection : moonDirection;
                light.transform.rotation = Quaternion.LookRotation(-direction);
                lastAppliedRotation = light.transform.rotation;
                float visibility = Mathf.SmoothStep(0, 1, Mathf.InverseLerp(0, .12f, Mathf.Abs(SunElevation)))
                    * Mathf.SmoothStep(0, 1, Mathf.InverseLerp(0, .03f, direction.y));
                light.color = (sunIsKey ? SunLightColor.Evaluate(SunElevation) : MoonLightColor.Evaluate(moonElevation)).linear;
                light.intensity = visibility * Mathf.Max(0, sunIsKey ? SunLightIntensity.Evaluate(SunElevation) * DayLightMultiplier : MoonLightIntensity.Evaluate(moonElevation) * MoonLightMultiplier);
                RenderSettings.sun = light;
                Color ambientTint = Ratio(SkyLightColor.Evaluate(elevation01), SkyLightColor.Evaluate(dayReference));
                float ambientStrength = Mathf.Lerp(NightAmbientBrightness, 1, daylight) * CurrentAmbientLightStrength;
                RenderSettings.ambientMode = AmbientMode.Trilight;
                RenderSettings.ambientSkyColor = DayAmbientSky * ambientTint * ambientStrength;
                RenderSettings.ambientEquatorColor = DayAmbientEquator * ambientTint * ambientStrength;
                RenderSettings.ambientGroundColor = DayAmbientGround * ambientTint * ambientStrength;
                if (ControlFog) ApplyFog(DayFogColorGradient.Evaluate(elevation01));
                RenderSettings.defaultReflectionMode = DefaultReflectionMode.Skybox;
                RenderSettings.reflectionIntensity = Mathf.Lerp(.12f, 1, daylight) * CurrentIndirectLightStrength;
            }
            ApplyVolumetricClouds(clouds, cloudBrightness, light);
            if (ShouldUpdateEnvironment())
            {
                DynamicGI.UpdateEnvironment(); lastEnvironmentTime = Time.realtimeSinceStartup;
            }
        }
        void OnDisable()
        {
            DisableVolumetricClouds();
#if UNITY_EDITOR
            EditorApplication.update -= TickEditorEnvironment;
            EditorApplication.delayCall -= RefreshEditorLighting;
#endif
            Shader.SetGlobalVector("_OBCIndirectLightControl", Vector4.zero);
            Shader.SetGlobalFloat("_ObcTodEnabled", 0);
            Shader.SetGlobalFloat("_ObcTodWaterFogInfluence", 0);
            if (!captured) return;
            if (RenderSettings.skybox == SkyboxMaterial) RenderSettings.skybox = previousSky;
            if (SunLight)
            {
                var light = SunLight.GetComponent<Light>(); SunLight.rotation = previousRotation;
                if (light) { light.color = previousLightColor; light.intensity = previousLightIntensity; }
            }
            RenderSettings.sun = previousSun; RenderSettings.ambientMode = previousAmbientMode;
            RenderSettings.ambientSkyColor = previousAmbientSky; RenderSettings.ambientEquatorColor = previousAmbientEquator; RenderSettings.ambientGroundColor = previousAmbientGround;
            RenderSettings.fogColor = previousFog; RenderSettings.reflectionIntensity = previousReflection; RenderSettings.defaultReflectionMode = previousReflectionMode;
            RenderSettings.fog = previousFogEnabled; RenderSettings.fogDensity = previousFogDensity;
            RenderSettings.fogStartDistance = previousFogStart; RenderSettings.fogEndDistance = previousFogEnd;
            captured = false;
        }
    }
}
