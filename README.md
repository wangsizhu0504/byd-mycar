# 小迪桌面 · 3D 车模动态壁纸与桌面组件

以 `VinoScape-0.1.6-SongPlusEV.apk` 为行为基线，保留原始 GLES 3 车机壁纸、宋 PLUS EV 模型/主题/GLSL/反射资源，以及 `Viewer`、`WallPaperEngine`、车辆 Binder、日志与公告服务的边界；不混入宋 Ultra GLB 或之前的 Compose/SceneView 壳。

- 应用显示名：**小迪桌面**
- Android 包名 / applicationId：**`com.kriszu`**
- 版本：`0.1.6` / versionCode `25`
- 发布 APK：[release/kriszu-0.1.6.apk](release/kriszu-0.1.6.apk)
- 静态校验结果：[verification/release-check.json](verification/release-check.json)

## 页面与交互重做（对齐参考图布局）

- **顶部遥测条**：左上车况状态大字（在线/授权/离线 + 只读标签），其右四个带进度条的数据块：可见轮胎平均胎压、平均胎温、实时测量帧率、当前画质/帧率策略；数据全部来自真实 `CarState`、渲染设置与 `Hud.draw` 帧间隔测量。
- **左上大时钟**：88px 虚拟字号的大号时间，下方星期/日期与当前场景昼夜说明；时钟与日期可分别关闭。
- **右上角只显示天气/场景卡片**：晴朗、深秋·晴或降雪与昼夜，不再放信号、蓝牙、胎压等杂物（原工程没有实时天气 API，因此由场景天气推导，不伪造温度）。
- **左下“当前壁纸”小卡片**（对应参考图左下媒体卡位置）：真实背景缩略图、场景名称、昼夜/画质、上一张/下一张（切换三种壁纸）、中央昼夜切换按钮、底部进度条；点击卡片进入壁纸中心。
- **底部居中宽 Dock**：只保留本软件真实具备的 6 项功能：`壁纸`、`外观`、`组件`、`系统`、`车况`、`隐藏`（不伪造参考图里的应用/地图/音乐入口）。Dock 可整体关闭，顺序可在“组件”页调整；`车况` 直接打开诊断页，`隐藏` 进入沉浸模式。
- **胎压/胎温直接标注在对应轮胎上**：按当前相机视角计算可见轮胎屏幕位置，每个轮胎上方显示玻璃胶囊标签 + 圆点锚定，拖动/旋转车辆时随车轮移动；每个标签是独立小纹理，只更新 GL 位置。可在“组件”页关闭“胎压标注”。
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

详细数据见 [PERFORMANCE.md](PERFORMANCE.md)，设计拆解与 token 体系见 [DESIGN-SYSTEM.md](DESIGN-SYSTEM.md)。

## 工程结构

```text
apktool-source/                 Apktool 构建源：Manifest、res、45 个 assets 与遗留 Smali
maintained/src/main/java/       可维护 Java 源：Desk、Hud、HudLayout、UiTheme、TyreProjection、
                                WeatherPolicy、WeatherCadence、MotionQuality、GL
maintained/stubs/java/          仅用于编译覆盖类的编译期桩，不进入 APK
maintained/src/test/java/       无依赖 Java 测试
maintained/test-stubs/          主机侧测试用最小 RectF
reference-source/               从当前 APK 生成的 JADX 只读参考
tools/                          同步 Java→Smali、构建、测试、静态校验脚本
verification/                   静态校验 JSON、资产哈希清单
release/                        签名后的发布 APK
```

维护说明见 [MAINTAINING.md](MAINTAINING.md)，恢复边界见 [SOURCE-STATUS.md](SOURCE-STATUS.md)。

## 构建与验证

需要 JDK 17+、Android SDK（platform 35、含 `d8/aapt2/zipalign/apksigner` 的 build-tools）与 Apktool 3.x。

```bash
./tools/test_maintained.sh       # MotionQuality + HUD 几何测试
./tools/sync_java_overrides.py   # Java → d8 → smali 同步
./tools/build.py                 # sync + Apktool + zipalign + 签名
./tools/verify_release.py release/kriszu-0.1.6.apk --json verification/release-check.json
python3 -m unittest discover -s tools -p 'test_*.py'
```

签名私钥、密码与 `signing/keystore.properties` 不进入 Git；说明见 [SIGNING.md](SIGNING.md)。

## 验证边界

已执行：Java 覆盖类编译与主机侧断言测试、Apktool 构建、zipalign、APK v2/v3 签名、aapt 包信息、作者可见字符串清理、45 个资产哈希校验、宋 PLUS EV profile/geometry 校验。

**没有安装或启动 APK 到模拟器/真机做运行验收**；按用户要求由用户自行验收。静态构建与断言测试不等价于所有运行时视觉/触控路径已实测。
