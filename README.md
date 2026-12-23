# 小迪桌面

小迪桌面是面向车机的中文 3D 动态壁纸与桌面 HUD 应用。项目使用标准 Android Gradle 工程维护，全部业务与界面代码为可读 Java，不包含 Smali、反编译参考或 APK 构建脚本。

| 项目 | 值 |
|---|---|
| 应用名 | 小迪桌面 |
| Application ID | `com.kriszu` |
| Java package / namespace | `com.kriszu.desktop` |
| 当前版本 | `0.4.0` / versionCode `400` |
| 最低系统 | Android 8.0（API 26） |
| Target SDK | 35 |
| 渲染 | OpenGL ES 3.0 |
| 构建工具 | Gradle 9.6 / Android Gradle Plugin 9.4.1 / JDK 21 |

## 产品能力

- **3D 动态壁纸**：宋 PLUS EV 车模、昼夜光照、车漆材质、反射、雨雪天气与地面光晕，支持系统动态壁纸服务与独立预览。
- **高对比桌面 HUD**：统一深色玻璃视觉，避免文字与背景混合。顶部仪表盘显示车速、`READY`、挡位、续航进度条、时延、帧率、电量与总续航；右上角只保留天气信息，左侧只保留时间、日期与场景，不重复信息。
- **集中式模拟数据层**：`DashboardData` 提供 0 km/h、READY、P 挡、132 km / 96%、504 km / 36%、636 km、7 ms、60 fps、96%、6° / 晴等展示数据。后续接入真实车辆字段时，只需替换数据提供层，无需改动 HUD 布局。
- **四页设置抽屉**：壁纸中心（场景缩略图、昼夜模式、画质、“设为动态壁纸”）、外观（车漆色板、自定义车漆 HSV/Hex/材质编辑、车牌编辑与清除）、组件（时钟/日期/车况/天气/Dock/胎压标注显隐，Dock 排序）、系统（帧率策略、雨雪粒子档位、检查更新、车况诊断、版本信息）。
- **胎压标注**：按当前相机投影将可见轮胎的胎压/胎温锚定到车轮位置，旋转时跟随；每个标签使用独立小纹理缓存，不重绘整层 HUD。
- **性能策略**：平衡模式动态分辨率、自动/30/60 帧率、低/标准/高雨雪粒子档位、GL program 绑定缓存、HUD 整层缓存与 Canvas 复用。
- **车机边界**：车辆数据只读；公告、更新、诊断日志上传等远程接口在未配置自有后端时保持离线，不访问第三方服务。

## 工程结构

```text
.
├── settings.gradle.kts          Gradle 多模块入口
├── build.gradle.kts             Android Gradle Plugin 版本声明
├── gradle.properties            Gradle / Android 构建属性
├── gradle/wrapper/              Gradle Wrapper（9.6）
├── gradlew / gradlew.bat        可复现构建入口
├── app/
│   ├── build.gradle.kts         applicationId、版本读取、签名配置、JUnit
│   ├── proguard-rules.pro
│   └── src/
│       ├── main/
│       │   ├── AndroidManifest.xml
│       │   ├── java/com/kriszu/desktop/    全部可读 Java 源码（49 个）
│       │   ├── res/                         布局无关资源、字符串、样式、动态壁纸声明
│       │   └── assets/                      3D 模型、着色器、背景图与车漆数据
│       └── test/java/com/kriszu/desktop/    JUnit 主机单元测试
├── docs/                        架构、开发、设计系统、性能、发布、签名、版本规范
├── tools/                       主机布局测试、资源校验、发布校验、仓库卫生、参考导出
├── verification/asset-hashes.sha256  受控资产哈希清单
├── version.properties          版本号唯一来源
├── Makefile                    常用开发/构建/校验入口
└── signing/                     本地签名材料（Git 忽略）
```

`release/`、`app/build/`、`reference-source/`、`verification/release-check.json` 与签名材料均被 Git 忽略；仓库不保存 APK、构建产物或反编译参考。

## 构建

需要 JDK 21（17+ 可用）、Android SDK Platform 36、Build-Tools 36.0.0。`ANDROID_HOME` 指向本地 SDK，或提供未入库的 `local.properties`。

```bash
./gradlew :app:testDebugUnitTest      # JUnit 单元测试
./tools/test_host.sh                  # 5 种屏幕尺寸 HUD 几何断言
python3 -m unittest discover -s tools -p 'test_*.py'
./gradlew :app:assembleRelease        # 标准构建产物 app/build/outputs/apk/release/app-release.apk
make build                            # 构建并复制到 release/kriszu-<version>.apk
make verify                           # 构建 + aapt/zipalign/apksigner/资产/DEX 校验
```

签名：若存在 `signing/keystore.properties`，Gradle 自动为 release 配置签名；否则构建未签名发布包。签名文件与密码永远不进入 Git。

## 版本管理

版本只修改根目录 `version.properties`。`app/build.gradle.kts` 直接读取并写入 `versionName`、`versionCode`，`BuildConfig` 自动生成版本常量；`versionCode = major*10000 + minor*100 + patch`。发布前更新 `CHANGELOG.md`、打 `vX.Y.Z` tag，并通过 GitHub Releases 或 CI artifact 分发 APK。规则见 [docs/VERSIONING.md](docs/VERSIONING.md)。

## 验证范围

当前自动化验证覆盖：Gradle 构建、JUnit 状态机/模拟数据测试、主机 HUD 几何断言、Python 工具测试、APK 版本/包名/标签检查、zipalign、v2 签名验证、45 个资产哈希与 DEX 关键字检查。

**未在真实车机或模拟器上执行运行时验收**；真实车辆数据接入、车机 Binder 兼容性与不同屏幕上的最终视觉仍需安装后验证。

## 文档

- [架构说明](docs/ARCHITECTURE.md)
- [开发规范](docs/DEVELOPMENT.md) 与 [贡献指南](CONTRIBUTING.md)
- [设计系统](docs/DESIGN-SYSTEM.md)
- [性能说明](docs/PERFORMANCE.md)
- [版本管理](docs/VERSIONING.md)
- [发布流程](docs/RELEASE.md) 与 [签名](docs/SIGNING.md)
- [维护指南](docs/MAINTAINING.md)
- [仓库 Review](docs/REPOSITORY-REVIEW.md)
- [更新日志](CHANGELOG.md)
