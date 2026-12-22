# 维护指南

## 1. 源图层级

1. **`maintained/src/main/java/`：优先修改这里。** 已迁移类：
   - `com.vino.car3dwall.MotionQuality` — 动态场景分辨率与帧率自适应。
   - `com.vino.car3dwall.GL` / `GL.Program` — GLES 3 着色器、纹理与 program 绑定缓存。
   修改后运行 `./tools/sync_java_overrides.py`，脚本会用 `javac → d8 → apktool d` 重新生成并覆盖 `apktool-source/smali/com/vino/car3dwall/` 内对应 Smali。
2. **`apktool-source/`：当前 APK 的权威构建源。** 未迁移类（`RenderSlot`、`Renderer`、`Hud`、`Desk`、`Weather` 等）仍以 Smali 为唯一构建源，资源、assets、Manifest 也在其中。不要同时手改已迁移类在 `apktool-source/` 中的生成 Smali；改 Java 再同步。
3. **`reference-source/`：只读 JADX 参考。** 从当前 APK 自动生成，存在已知 JADX 缺陷（合成 lambda 包装类、部分不可达/重复块、个别条件反转），不能直接当可编译项目或真相来源。判断语义时以 Smali/`maintained` 为准。

## 2. 语义约束（不要破坏）

- `applicationId/package` 为 `com.kriszu`；组件仍声明为 `com.vino.car3dwall.Viewer` / `WallPaperEngine`。修改包名时不要把整个 Java 命名空间机械重命名，除非同步更新所有 Smali、Binder 协议和配置。
- 车辆模型只使用 `assets/songplusev2023/` 的宋 PLUS EV profile、geometry、map、shadow/height 资源；不要引入 `song_ultra_ev.glb`。
- `VehicleProfile` 的 `paintTail` 校验、`VehicleFeed` 的 Binder 授权/只读边界、`WallPaperEngine` 直启（directBootAware）与 `BIND_WALLPAPER` 权限、公告/诊断 consent 分支均保持原语义。
- 原版 `DriveApi` 的后端 `BASE`、`APP`、`DISPLAY_NAME`（公告协议字段）暂保留为兼容标识；它们的改动可能影响公告/更新/日志服务，需单独验证。
- `MotionQuality` 仍兼容 30Hz：34ms 以上的帧才计为慢帧，22ms 以内才计为快帧。修改 `samples()`、`compact()` 会影响 GPU 负载和车辆阴影质量，应与 Renderer 同测。
- `GL.unbind()` 必须与 `GL.Program.use()` 的静态缓存保持成对使用；若新增直接 `glUseProgram(0)` 的代码，要改为 `GL.unbind()`，否则缓存会与真实 GL 状态不一致。

## 3. 修改流程

```bash
# 修改 maintained/src/main/java 中的类
./tools/sync_java_overrides.py
./tools/test_maintained.sh
./tools/build.py --skip-sync
./tools/verify_release.py release/kriszu-0.1.6.apk --json verification/release-check.json
python3 -m unittest discover -s tools -p 'test_*.py'
```

修改 `apktool-source/` 中遗留 Smali 后：

```bash
apktool b apktool-source -o build/test.apk   # 先确认可汇编
./tools/build.py                              # 重建并签名
./tools/verify_release.py release/kriszu-0.1.6.apk
```

## 4. 迁移建议

- 优先把性能/UI 热点类继续迁移到 `maintained/src/main/java`：`Renderer`、`RenderSlot`、`Weather`、`Hud`、`Desk`。每迁一个类先核对 Smali 的分支、异常处理与 JADX 告警，再补纯 Java 测试。
- `MotionQualityTest` 是无 Android 依赖的可运行断言；新增纯逻辑类可沿用同一方式。
- `Hud` 的文字与画布路径当前在 `apktool-source/smali/` 手工维护；改动后需搜索确认没有重新引入原作者文案，并更新 `tools/verify_release.py` 的校验字表。
- 设备上的运行验收由用户完成；若在真机/模拟器验收，重点看：桌面启动、壁纸服务、拖动动态帧率/清晰度、设置页版本/更新行、HUD 时钟与面板切换、车况授权流程。
