# 小迪桌面 · 3D 车模动态壁纸与桌面组件

以 `VinoScape-0.1.6-SongPlusEV.apk` 为行为基线，保留原始 GLES 3 车机壁纸、宋 PLUS EV 模型/主题/GLSL/反射资源，以及 `Viewer`、`WallPaperEngine`、车辆 Binder、日志与公告服务的边界；不混入宋 Ultra GLB 或之前的 Compose/SceneView 壳。

- 应用显示名：**小迪桌面**
- Android 包名 / applicationId：**`com.kriszu`**
- 当前版本：`0.3.0` / versionCode `300`（独立于上游 0.1.6；规则见 [VERSIONING.md](docs/VERSIONING.md)，记录见 [CHANGELOG.md](CHANGELOG.md)）
- 发布方式：运行 `./tools/build.py` 生成本地 `release/kriszu-<version>.apk`；**发布物不进 Git**，通过 GitHub Releases / CI artifact 分发
- 静态校验：本地生成 `verification/release-check.json`（不提交），资产哈希清单 [verification/asset-hashes.sha256](verification/asset-hashes.sha256) 受版本管理

## 页面与交互重做（对齐参考图布局）

- **通用高对比深色 UI**：所有场景/昼夜统一使用深色玻璃卡片与白色主文字，顶部/底部/左侧加渐变遮罩，彻底解决文字与背景混合、看不清的问题。
- **顶部遥测条（当前为集中式模拟数据）**：左侧车速 `0 km/h` + `READY` + `P` 挡；三组绿色续航数字与进度条（132km/96%、504km/36%、636km 总续航）；四个紧凑数据方片（7ms 时延 / 60fps 帧率 / 96% 电量 / 636km 总续航）。模拟数据集中在 `DashboardData`，后续替换真实车控字段即可。
- **左上大时钟**：88px 半压缩粗体数字；下方星期/时段、日期、场景昼夜分行显示，**不重复显示天气**。
- **右上角只显示天气**：无卡片、无胶囊的纯天气图标 + 温度 + 天气文字；当前显示模拟数据 `6° 晴`，无信号/蓝牙等杂物。
- **左下角不加卡片**：移除壁纸迷你卡，保持车辆展示区干净。
- **右侧不加胶囊**：没有任何右侧垂直信息胶囊；胎压/胎温只在车轮位置显示。
- **胎压/胎温直接标注在对应轮胎上**：按当前相机视角计算可见轮胎屏幕位置，每个轮胎上方显示胶囊标签 + 圆点锚定，拖动/旋转车辆时随车轮移动；可在“组件”页关闭。
- **底部居中宽 Dock**：只保留本软件真实具备的 6 项功能：`壁纸`、`外观`、`组件`、`系统`、`车况`、`隐藏`（不伪造参考图里的应用/地图/音乐入口）。Dock 可整体关闭，顺序可在“组件”页调整；`车况` 直接打开诊断页，`隐藏` 进入沉浸模式。
- **背景保持我们当前资源**：继续使用原工程的默认/深秋/冬日昼夜背景图与宋 PLUS EV 3D 场景，不引入参考软件的紫色背景或替换模型。
- **沉浸隐藏**：隐藏后底部中央保留可见的“显示桌面组件”胶囊，点击恢复；其余区域仍可拖动旋转车辆。


### 2. 四页玻璃设置抽屉

右侧滑出式抽屉（`壁纸与桌面`），统一圆角、描边、深浅主题 tokens：

- **场景 / 动态壁纸中心**：默认、深秋金韵、冬日极光三张实时主题缩略卡；昼夜模式（自动/白天/黑夜）；渲染画质（高清/平衡）；“设为动态壁纸”按钮调用系统动态壁纸选择器。
- **外观**：车漆色板（选择/高亮）、自定义车漆完整编辑器（颜色 HSV、Hex、材质预设与滑杆、对比重置）、车牌更换/清除、车型与当前方案摘要。
- **组件**：时钟、日期、车况状态、右上天气、底部 Dock、胎压标注六个显隐开关；Dock 6 个项目上移/下移排序；所有开关与顺序持久化到 SharedPreferences。
- **系统**：帧率策略（自动/30 帧/60 帧）、雨雪粒子档位（低/标准/高）、检查更新、车况诊断、版本与包名信息。

### 3. 保留并重整的功能页

- 首次使用免责声明/同意页、公告页（图片/滚动/按钮/强制公告）、检查更新与日志上传确认页、车况诊断、车牌键盘、自定义车漆编辑器。
- 所有新页面均为 `maintained/src/main/java` 下的可读 Java，绘制与触控共用 `HudLayout`，避免样式与热区漂移。

## 性能与省电

- **平衡画质动态分辨率**：1080p 空闲场景约减少 39% 场景像素；720p 约减少 21%；移动/面板档位同步收敛。
- **帧率策略**：`自动`（交互/面板时 60fps，静止时 30fps）、固定 `30`、固定 `60`；30Hz 屏保持正常节奏。
- **雨雪粒子档位**：低/标准/高缩放 `WeatherPolicy.count()` 的粒子预算，保留粒子生命周期与积雪逻辑。
- **GL 绑定缓存**：同上下文跳过重复 `glUseProgram`，`GL.unbind()` 在模型释放时正确失效。
- **HUD 图层缓存与 Canvas 复用**：整层仅在 revision/尺寸/模式变化时重绘上传；复用 `Canvas` 并重置矩阵。
- **轮胎标注小纹理**：每个轮胎标签单独缓存小尺寸纹理，按帧只更新 GL 位置，不因相机拖动重绘整张 HUD。
- 其余动态分辨率、雪天预算、内存恢复、Direct Boot/壁纸服务逻辑保留。

详细数据见 [PERFORMANCE.md](docs/PERFORMANCE.md)，设计拆解与 token 体系见 [DESIGN-SYSTEM.md](docs/DESIGN-SYSTEM.md)。

## 工程结构

```text
maintained/src/main/java/       可维护 Java 源（Desk/Hud/HudLayout/UiTokens/UiTheme/
                                DashboardData/TyreProjection/Weather*/MotionQuality/GL）
maintained/src/test/java/       主机 JVM 单元测试
maintained/stubs/java/          仅编译期桩，不进入 APK
maintained/generated/java/      版本生成代码（Git 忽略）
apktool-source/                 Apktool 构建源：Manifest、res、assets、遗留 Smali
                                （Java 拥有的 Smali 由构建自动生成，Git 忽略）
tools/                          版本同步、Java→Smali 同步、构建、验证、仓库卫生脚本
verification/                   asset-hashes.sha256（提交）；release-check.json（本地生成）
docs/                           架构、开发规范、发布、签名、设计系统、性能、仓库 review
release/                        本地构建输出（Git 忽略，不提交）
reference-source/               本地 JADX 参考（Git 忽略，用 tools/export_reference.sh 生成）
```

入口文档：开发规范 [CONTRIBUTING.md](CONTRIBUTING.md) / [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md)，架构 [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)，发布 [docs/RELEASE.md](docs/RELEASE.md)，维护 [docs/MAINTAINING.md](docs/MAINTAINING.md)，仓库 review [docs/REPOSITORY-REVIEW.md](docs/REPOSITORY-REVIEW.md)。

## 构建与验证

需要 JDK 17+、Android SDK（platform 35、含 `d8/aapt2/zipalign/apksigner` 的 build-tools）与 Apktool 3.x。

```bash
./tools/test_maintained.sh       # MotionQuality + HUD 几何测试
./tools/sync_java_overrides.py   # Java → d8 → smali 同步
./tools/build.py                 # sync + Apktool + zipalign + 签名
./tools/verify_release.py release/kriszu-0.3.0.apk --json verification/release-check.json  # 本地校验，结果不提交
python3 -m unittest discover -s tools -p 'test_*.py'
```

签名私钥、密码与 `signing/keystore.properties` 不进入 Git；说明见 [SIGNING.md](docs/SIGNING.md)。

## 验证边界

已执行：Java 覆盖类编译与主机侧断言测试、Apktool 构建、zipalign、APK v2/v3 签名、aapt 包信息、作者可见字符串清理、45 个资产哈希校验、宋 PLUS EV profile/geometry 校验。

**没有安装或启动 APK 到模拟器/真机做运行验收**；按用户要求由用户自行验收。静态构建与断言测试不等价于所有运行时视觉/触控路径已实测。
