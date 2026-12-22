# 小迪桌面 · VinoScape 0.1.6 语义重建与性能维护版

以 `VinoScape-0.1.6-SongPlusEV.apk` 为行为基线，保留原始 GLES 3 车机壁纸、宋 PLUS EV 模型/主题/GLSL/反射资源，以及 `Viewer`、`WallPaperEngine`、车辆 Binder、日志与公告服务的边界；不混入宋 Ultra GLB 或之前的 Compose/SceneView 壳。

- 应用显示名：**小迪桌面**
- Android 包名 / applicationId：**`com.kriszu`**（原单段 `kriszu` 会被 aapt2 判为非法 Android 包名，因此采用合法反向域名形式）
- 版本：`0.1.6` / versionCode `25`
- 发布 APK：[release/kriszu-0.1.6.apk](release/kriszu-0.1.6.apk)
- 静态校验结果：[verification/release-check.json](verification/release-check.json)

## 本次变更

### 页面与身份

- 包名迁移到 `com.kriszu`；Java/Smali 类命名空间仍为 `com.vino.car3dwall`，避免破坏 Binder、Manifest 组件与资源引用。
- 移除应用内原作者的作者名、“支持作者”入口与赞赏码资源（`assets/support.png`），点击原作者行不再进入赞赏页。
- 更新页原官网链接改为项目主页：`https://github.com/wangsizhu0504/byd-mycar`；应用内相应文案改为“项目主页：byd-mycar”。
- 版本信息行重排：第一行显示版本号，第二行保留“检查更新”。
- 保留 `DriveApi` 的线上协议标识/接口地址，避免改包名时顺带破坏公告、更新检查、日志上传兼容性。

### 性能

- **平衡画质动态分辨率**（`MotionQuality`）：重新标定场景渲染像素预算，空闲场景不再超采样到 2160×1215；1080p 级别约减少 39% 场景像素，720p 级别约减少 21%，移动/面板档位同步收敛。
- **更快的帧率自适应**：连续 3 帧超预算（>34ms）即降一级，连续 18 帧低耗时（≤22ms）再逐级恢复；保持 30Hz 屏兼容的阈值语义。
- **GL 程序绑定缓存**（`GL.Program`）：同一 EGL 上下文内跳过重复 `glUseProgram`；`Renderer.releaseModel()` 通过 `GL.unbind()` 显式失效缓存。
- **HUD Canvas 复用**：尺寸变化时复用 `Canvas`，`setBitmap` 后重置矩阵，避免每次重绘分配新的 Canvas。
- 保留原版 EGL 生命周期、雪天预算、HUD 图层按 revision 缓存与 GPU 显存恢复/降级逻辑。

详细数据与静态估算见 [PERFORMANCE.md](PERFORMANCE.md)。

## 工程结构

```text
apktool-source/                 Apktool 构建源：Manifest、res、assets 与遗留 Smali
maintained/src/main/java/       已语义还原的可维护 Java 源（MotionQuality、GL）
maintained/stubs/java/          仅用于编译覆盖类的编译期桩，不进入 APK
maintained/src/test/java/       无依赖 Java 断言测试
reference-source/               从当前 APK 生成的 JADX 只读参考，非构建源
tools/                          编译覆盖类、构建、测试、静态校验脚本
verification/                   静态校验 JSON / 报告
release/                        签名后的发布 APK
```

维护说明见 [MAINTAINING.md](MAINTAINING.md)，源码恢复边界见 [SOURCE-STATUS.md](SOURCE-STATUS.md)。

## 构建

本机需要 JDK 17+、Android SDK（platform 35、build-tools 36.0.0 或其他含 `d8/aapt2/zipalign/apksigner` 的版本）与 Apktool 3.x。

```bash
./tools/test_maintained.sh       # 覆盖类纯 Java 断言测试
./tools/build.py                 # 编译 maintained Java → 同步 smali → Apktool → zipalign → 签名
./tools/verify_release.py release/kriszu-0.1.6.apk
python3 -m unittest discover -s tools -p 'test_*.py'
```

无本地签名配置时可用 `./tools/build.py --unsigned` 生成未签名 APK。签名私钥、密码与 `signing/keystore.properties` 不进入 Git；说明见 [SIGNING.md](SIGNING.md)。

## 验证边界

已执行：Java 覆盖类编译与断言测试、Apktool 资源/Smali 构建、APK v2/v3 签名校验、zipalign、aapt 包信息检查、移除原作者可见字符串检查、保留资产逐字节哈希比对、宋 PLUS EV profile/geometry 校验。

**没有安装或启动 APK 到模拟器/真机做运行验收**；按用户要求由用户自行验收。静态构建与校验通过，不等价于全部运行时视觉/车控路径已实测。
