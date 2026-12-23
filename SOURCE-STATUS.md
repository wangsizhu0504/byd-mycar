# 源码恢复状态

## 基线

原始输入：`VinoScape-0.1.6-SongPlusEV.apk`（versionName `0.1.6`，versionCode `25`）。独立版本线：0.3.0（versionCode 300）。当前发布包：
- package/applicationId：`com.kriszu`
- 显示名：小迪桌面
- 代码命名空间：`com.vino.car3dwall`（保留，避免 Binder/组件/资源引用大范围改动）
- 要求 OpenGL ES 3.0，保留 `Viewer` 与 `WallPaperEngine`

## 当前可交付层

- `maintained/src/main/java/`：已语义还原并扩展的可维护 Java 类：
  - `Desk`：状态/触控/设置页/组件与性能偏好；
  - `Hud`：Canvas 图层与全部页面绘制（首页、设置、壁纸、外观、组件、系统、胎压及旧弹窗页）；
  - `HudLayout` / `UiTheme`：绘制与热区共用几何、主题 tokens；
  - `WeatherPolicy` / `WeatherCadence`：原节奏逻辑 + 粒子档位；
  `TyreProjection`、`MotionQuality`、`GL`：轮胎投影、动态分辨率与 GL 帮助类。
- `apktool-source/`：Manifest、资源与 45 个 assets（已移除 `support.png`）。`Desk`、`Hud`、`HudLayout`、`UiTheme`、`WeatherPolicy`、`WeatherCadence`、`MotionQuality`、`GL` 的 Smali 由 Java 覆盖层自动生成；旧的 `SettingsLayout`、`Desk$Panel` 与旧合成 lambda 已清理。
- `maintained/stubs/java/`：编译桩，不打包；用于让 `Desk`/`Hud` 在主机侧编译时引用遗留类签名。
- `reference-source/`：从当前发布 APK 生成的 JADX 只读参考（非构建源）。

## 已还原/保留的语义重点

- `Desk`：保留供 `RenderSlot`/`Orbit`/`Renderer`/`Reports`/`UsageReporter` 使用的字段与方法描述符；保留同意/公告/报告/诊断/车漆/车牌/画质/昼夜/主题/刷新/授权回调；新增四个设置 Tab、组件显隐、Dock 排序、隐藏 HUD、帧率 & 粒子偏好与触摸持久化。
- `Hud`：完整重写为现代 Canvas UI；保留同意页、公告页（含 `Announcements` 的图片/滚动/热区 geometry）、检查更新/上传确认、车况诊断、车牌键盘、自定义车漆编辑器（颜色 HSV/Hex/材质预设与滑杆）；`Hud.plate()` 车牌贴图生成保持原语义。
- `Desk` 的 `left/panelWidth/panelScale/panelTop/reveal` 改为新抽屉几何，供 `Orbit` 相机避让使用。
- `WeatherPolicy`/`WeatherCadence`：保留原粒子生命周期与节奏公式；仅增加粒子档位缩放。
- `MotionQuality`：保留状态机与 30Hz 阈值，调整平衡模式像素预算和降/恢复连续帧阈值。
- `GL`：保留着色器/纹理/缓冲区 API，增加 program 绑定缓存与 `unbind()`；`Renderer.releaseModel()` 已接入。
- 未迁移类（`RenderSlot`、`Renderer`、`Orbit`、`VehicleFeed`、`Reports`、`Announcements`、`UsageReporter` 等）仍以 `apktool-source/smali/` 为运行时来源；其中 `RenderSlot.onDisplayFrame` 仅加入一行 `Desk.shouldSkipFrame` 帧率门控。

## 构建与静态校验

已执行并记录：
- `./tools/test_maintained.sh`：MotionQualityTest PASS；HudLayoutTest PASS（5 种屏幕尺寸几何断言）
- `./tools/build.py`：Apktool 3.0.3 + aapt2 构建，zipalign，apksigner v2/v3 签名
- `./tools/verify_release.py release/kriszu-0.2.0.apk --json verification/release-check.json`
  - package `com.kriszu`，label `小迪桌面`
  - zipalign PASS，APK v2/v3 PASS
  - 原作者可见字符串与 `car.vinoz.tech` 已从 DEX 移除
  - 45 个资产与 `verification/asset-hashes.sha256` 一一匹配（继承自上一版验证过的原始资产）
- `python3 -m unittest discover -s tools -p 'test_*.py'`：4/4 PASS
- `tools/validate_assets.py`：宋 PLUS EV profile/geometry `VALIDATION=PASS`

## 运行验证边界

按用户要求，**未安装或启动 APK 到模拟器/真机验收**。因此真实运行时的视觉、触控热区、帧率/粒子档位、公告/更新在线行为与车辆 Binder 兼容性尚未实测，需要用户侧验收。

## JADX 参考限制

JADX 参考中 `VehicleProfile.<init>`、`DriveApi.post`、部分 synthetic lambda 及遗留控制流仍有反编译告警；它们不作为构建源。后续迁移遗留类时继续逐类对照 Smali、补桩与主机测试。
