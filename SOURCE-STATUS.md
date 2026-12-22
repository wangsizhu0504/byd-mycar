# 源码恢复状态

## 基线

原始输入：`VinoScape-0.1.6-SongPlusEV.apk`（versionName `0.1.6`，versionCode `25`）。当前发布包：
- package/applicationId：`com.kriszu`
- 显示名：小迪桌面
- 代码命名空间：`com.vino.car3dwall`（保留，避免 Binder/组件/资源引用大范围改动）
- 要求 OpenGL ES 3.0，保留 `Viewer` 与 `WallPaperEngine`

## 当前可交付层

- `apktool-source/`：178 个 Smali 文件、Manifest、资源与 45 个 assets（已删除 `support.png`）。这是当前未迁移类的权威构建源。其中 `GL`、`GL$Program`、`MotionQuality` 的 Smali 由 `maintained/src/main/java/` 自动生成，勿手改。
- `maintained/src/main/java/`：已做语义还原的可维护 Java 类：`MotionQuality`（动态分辨率）、`GL`（GLES helper + program 绑定缓存）。带 `MotionQualityTest` 断言测试。
- `reference-source/`：从 `release/kriszu-0.1.6.apk` 重新生成的 JADX 只读参考（46 个 Java 文件；含 synthetic/lambda 与少量反编译告警），不是可编译源，也不是真相来源。

## 已还原的语义重点

- `MotionQuality`：按原版状态机重写（configure/size/begin/compact/samples/presented），保留 HD 超采样与 30Hz 帧预算阈值，只调整平衡画质像素目标与连续计数门槛。
- `GL`：保留着色器编译/链接、uniform 位置缓存、纹理/缓冲区创建签名；新增同上下文 `boundProgram` 缓存与 `unbind()`，并在 `Renderer.releaseModel()` 的 Smali 中接入。
- `Hud`：原作者行/支持入口的可见文案与点击语义已移除；Canvas 在图层重绘时复用并重置矩阵；版本/更新/项目主页行更新。
- `Desk`：禁用原“支持作者”点击分支；更新页外链改为项目仓库。
- `Reports`：`WEBSITE` 常量改为项目仓库。
- `VehicleProfile` 的 `paintTail` 校验、`VehicleFeed` 的 Binder 授权/控制边界、`WallPaperEngine` 生命周期与诊断 consent 路径未改动。

## 构建与静态校验

已执行并记录：
- `./tools/test_maintained.sh`：PASS
- `./tools/build.py`：Apktool 3.0.3 + aapt2 构建，zipalign，apksigner v2/v3 签名
- `./tools/verify_release.py release/kriszu-0.1.6.apk --json verification/release-check.json`
  - package `com.kriszu`，label `小迪桌面`
  - zipalign PASS，APK v2/v3 PASS
  - 原作者可见字符串与 `car.vinoz.tech` 均已从 DEX 移除
  - 资产 45 个，`support.png` 已移除，其余资产与基线逐字节一致
- `python3 -m unittest discover -s tools -p 'test_*.py'`：4/4 PASS

## 运行验证边界

按用户要求，**未安装或启动 APK 到模拟器/真机验收**。因此真实运行时的帧率、画面清晰度、HUD 交互、公告/更新在线行为与车辆 Binder 兼容性尚未实测，需要用户侧验收。

## 仍存在的 JADX 恢复限制

`VehicleProfile.<init>(JSONObject)`、`DriveApi.post(...)`、`Journal.archive(...)`、部分 synthetic lambda 闭包及 `RenderSlot`/`Renderer`/`Hud` 的少量控制流在 JADX 参考中仍不完整；它们当前不在 `maintained` Java 层中，运行时以 `apktool-source/smali/` 为准。后续迁移需逐类对照 Smali 并补测试。
