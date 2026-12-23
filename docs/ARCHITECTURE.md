# 架构说明

## 1. 总体结构

标准单模块 Android 应用：

```text
app/src/main/java/com/kriszu/desktop/
  应用入口与窗口       Viewer, WallPaperEngine, EglWindow, RenderSlot
  3D 渲染              Renderer, GL, Orbit, BodyMotion, BodyPose, Weather, WeatherPolicy,
                       WeatherCadence, MotionQuality, SnowBudget, TyreProjection
  桌面 HUD             Hud, HudLayout, UiTokens, UiTheme, DashboardData
  状态与交互           Desk, CarState, VehicleFeed, BydReader, Readings, VehicleLink,
                       VehicleCatalog, VehicleProfile, VehicleAsset, AssetVehicleSource, Paints,
                       PaintMaterial, Notice, Announcements, UploadConfirmation
  诊断与网络           Reports, DriveApi, DriveLog, Journal, FrameStats, Usage, UsageReporter, AccMonitor
```

没有 Smali、没有编译桩、没有 APKTool 构建步骤；`./gradlew :app:assembleRelease` 直接从 `app/src/main` 生成 APK。

## 2. 运行时

- `WallPaperEngine` 是系统 `WallpaperService`，在独立进程/引擎中运行；`Viewer` 是设置与预览 Activity。
- `RenderSlot` 管理 EGL 上下文、渲染线程、触摸与可见性；`Renderer` 负责 GLES 3 场景、车漆、灯光、反射与动态分辨率。
- `Desk` 是状态中心，持有 `SharedPreferences`、触摸热区与页面模式；`Hud` 将界面绘制到离屏 `Bitmap` 后通过 GL 纹理合成。
- 首页数据来自 `DashboardData.CURRENT`（集中式模拟模型）；后续接入真实车辆读数时替换数据提供层，`Hud` 不直接依赖车辆协议。
- 车辆数据通过只读 Binder 适配读取；`DriveApi.BASE` 默认为空，未配置自有后端时不会发出任何网络请求。

## 3. 设计约束

- 单一事实来源：版本 `version.properties`；设计 token `UiTokens`/`UiTheme`；布局与热区 `HudLayout`；首页读数 `DashboardData`；资产清单 `verification/asset-hashes.sha256`。
- 性能：HUD 整层缓存、Canvas 复用、轮胎小纹理按帧只更新位置；动态分辨率与帧率策略由 `MotionQuality`/`Desk` 控制。
- 安全：签名材料仅存本地或 CI Secrets；车辆只读；外部网络默认关闭。
