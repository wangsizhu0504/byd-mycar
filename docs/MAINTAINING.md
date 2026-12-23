# 维护指南

## 1. 源图层级

1. **`maintained/src/main/java/`：已语义还原的 Java 源，优先修改这里。**
   - `Desk`：状态、偏好、触控热区、设置/场景/外观/组件/系统四个 Tab、画布与诊断/日志/车漆/车牌子页。
   - `Hud`：整层 Cache Canvas HUD、首页、设置抽屉、壁纸选择、胎压、公告/同意/报告/诊断/车漆/车牌绘制。
   - `HudLayout`：绘制与触控共用的虚拟 720 高布局几何（唯一热区来源）。
   - `UiTokens`：与平台无关的间距、圆角、字号 token，可被主机测试直接引用。
   - `UiTheme`：深浅主题颜色、字体、玻璃材质/阴影、开关/图标绘制。
   - `WeatherPolicy` / `WeatherCadence`：天气节奏与粒子预算；`WeatherPolicy.setParticleQuality` 由 Desk 读写。
   - `MotionQuality`：动态分辨率与帧率自适应。
   - `TyreProjection`：把 `Orbit.vp/eye` 与 `VehicleProfile.wheelList` 的可见轮胎投影到屏幕像素，写入 `Desk.tyre*`；由 `Renderer.render` 在 `Hud.draw` 前调用。
   - `GL` / `GL.Program`：GLES 帮助类与 program 绑定缓存。
   运行 `./tools/sync_java_overrides.py` 会用 `javac → d8 → apktool d` 重新生成并覆盖 `apktool-source/smali/com/vino/car3dwall/` 中对应顶层类及其内部/合成类，旧 Smali 会自动清理。
2. **`apktool-source/`：资源、Manifest、assets 与未迁移类的权威构建源。** 仍为 Smali 的大类包括 `RenderSlot`、`Renderer`、`Orbit`、`VehicleFeed`、`Reports`、`Announcements`、`UsageReporter` 等。不要手改已迁移类的生成 Smali。
3. **`maintained/stubs/java/`：编译桩。** 只用于让覆盖类在主机上编译通过；同步脚本把桩单独编译为 classpath，不打包它们。运行时实际类来自 `apktool-source`。新增对遗留类的调用时，必须同步补齐桩并核对 Smali 方法描述符。
4. **`reference-source/`：从当前 APK 生成的本地 JADX 只读参考（Git 忽略，用 `tools/export_reference.sh` 生成）。** 存在 synthetic lambda 等反编译缺陷，不能当真相来源；语义以 Smali / `maintained` 为准。

## 2. 语义约束（不要破坏）

- `applicationId/package` 为 `com.kriszu`；组件仍声明为 `com.vino.car3dwall.Viewer` / `WallPaperEngine`。不要机械重命名整个 Java 命名空间，除非同步更新全部 Smali、Binder 协议和配置。
- 车辆模型只使用 `assets/songplusev2023/` 的宋 PLUS EV profile、geometry、map、shadow/height 资源；不要引入 `song_ultra_ev.glb`。
- `Desk` 对外字段/方法被 `RenderSlot`、`Orbit`、`Renderer`、`Reports`、`UsageReporter` 直接引用；改动前先检索 Smali 引用。特别是 `left/panelWidth/panelScale/panelTop/reveal` 同时用于 Orbit 的相机避让，必须与实际抽屉几何一致。
- `VehicleProfile` 的 `paintTail` 校验、`VehicleFeed` 的 Binder 授权/只读边界、`WallPaperEngine` 的 `directBootAware` 与 `BIND_WALLPAPER`、公告/诊断 consent 分支保持原语义。
- 原版 `DriveApi` 的后端 `BASE`、`APP`、`DISPLAY_NAME`（公告协议字段）暂保留为兼容标识；修改可能影响公告/更新/日志服务，需单独验证。
- `HudLayout` 是热区唯一来源；新增控件时先在 `HudLayout` 加矩形，再让 `Hud` 绘制、`Desk` 判定，最后在 `HudLayoutTest` 加边界断言。
- `Hud` 的 GL overlay 使用预乘 alpha 纹理：Canvas ARGB_8888 → `texImage2D` → `glBlendFunc(1, 771)`；不要改回非预乘混合，除非同步调整 bitmap。
- `Desk.shouldSkipFrame(long)` 与 `RenderSlot.onDisplayFrame` 配对：在 60Hz 上跳一帧实现 30fps；30Hz 屏间隔约 33ms 不会误跳。修改 `Desk.touch` 时保持任何 Down 被 Desk 消费的手势也必须消费对应 Up/Cancel，否则 Orbit 会卡在 pressed 状态（时钟、状态卡、Dock、恢复胶囊均已按此处理）。
- 新增 SharedPreferences 键：`showDate`、`showStatus`、`showWeather`、`showTyreLabels`、`showDock`、`hudHidden`、`fpsMode`、`snowQuality`、`dockOrder`（6 项）。默认值必须与旧版兼容（显示、自动帧率、标准粒子、默认顺序）。
- 轮胎标注：`TyreProjection` 使用与 `Orbit.hit()` 相同的 `wheel.z * 1.09f` 投影与 `eye[2] * wheel.z >= 0` 可见面剔除；`wheelList` 顺序与 `CarState.SIDES`（frontLeft/frontRight/rearLeft/rearRight）一致。Hud 中每个轮胎标签是独立小纹理（`tyreTex`），仅在文本或缩放变化时重建，位置每帧用 `hud` shader 的 `rect` uniform 更新；这样旋转车辆时标注跟随车轮而无需重绘整张 HUD。
- 首页布局对齐参考图：顶部状态+4 个真实遥测块（胎压/胎温/实时 FPS/画质策略，带进度条）；左上大时钟；右上只画天气/场景卡；左下 `当前壁纸` 迷你卡（缩略图 + 前后切换 + 昼夜切换，真实功能）；底部居中宽 Dock 只有 6 个真实功能项（`壁纸/外观/组件/系统/车况/隐藏`）。
- 不伪造参考图中的车速、SOC、续航、音乐/应用/地图：车辆模型没有这些数据源，顶部只展示 `CarState` 与渲染层真实可得的读数，缺失显示 `--`；左下媒体卡位置改为“当前壁纸”控制卡，功能真实可用。
- 轮胎标注：`TyreProjection` 使用与 `Orbit.hit()` 相同的 `wheel.z * 1.09f` 投影与 `eye[2] * wheel.z >= 0` 可见面剔除；`wheelList` 顺序与 `CarState.SIDES` 一致。Hud 中每个轮胎标签是独立小纹理（`tyreTex`），只更新 `rect`，不重绘整屏。
- `Hud.draw` 每秒更新一次实测 FPS 并写入 `displayFps`；仅在 HOME 模式且显示值变化时触发布局层重绘，避免每帧全屏上传。

## 3. 修改与验证流程

```bash
# 改 maintained/src/main/java 后：
./tools/sync_java_overrides.py
./tools/test_maintained.sh
./tools/build.py --skip-sync
./tools/verify_release.py release/kriszu-0.3.0.apk --json verification/release-check.json
python3 -m unittest discover -s tools -p 'test_*.py'
```

当前主机侧测试：
- `MotionQualityTest`：1080p/720p 分辨率档位、慢帧降档/快帧恢复、HD/面板/compact。
- `HudLayoutTest`：1280×720、1280×800、1920×1080、1920×720、2340×1080 五种屏幕下 6 项 Dock/抽屉/Tab/壁纸卡/6 行组件/6 行排序/模态框均在界内且不重叠。

修改 Smali 遗留类后先 `apktool b apktool-source -o build/test.apk` 确认汇编，再走 `./tools/build.py`。`apktool-source/SettingsLayout` 与 `Desk$Panel` 已随旧 Hud/Desk 移除；若后续需要旧常量请从 Git 历史查阅。

## 4. 运行验收清单（用户侧）

- 首次启动同意页 → 首页时钟/状态卡/Dock 显示。
- 底部 `壁纸`：切换三种主题与昼夜/画质，点击“设为动态壁纸”进入系统选择器。
- `外观`：车漆色板、自定义车漆颜色/材质编辑、车牌键盘与清除、保存后 3D 车体同步变化。
- `组件`：逐个关闭/开启组件并重启验证持久化；Dock 上移/下移后首页顺序变化。
- `系统`：自动/30/60 帧率、粒子低/中/高；检查更新与车况诊断页；日志上传确认页。
- 首页“隐藏”→ 仅剩恢复胶囊，点击恢复；隐藏期间拖动车身仍可旋转。
- 公告图片/滚动/点击、强制公告、退出重进后的公告状态。

真机/模拟器运行验收由用户完成；本仓库只提供静态构建与主机侧测试证据。
