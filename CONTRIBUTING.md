# 贡献指南

小迪桌面是安装到车机的完整产品，所有改动必须遵守以下开发规范。

## 提交前门禁

```bash
./gradlew :app:testDebugUnitTest
./tools/test_host.sh
python3 -m unittest discover -s tools -p 'test_*.py'
./gradlew :app:assembleRelease
make verify
python3 tools/ci_hygiene.py
```

## 仓库纪律

- 不提交 `app/build/`、`build/`、`release/`、`dist/`、`*.apk`、`*.aab`、`*.idsig`、`reference-source/`、`verification/release-check.json`、`signing/`、`*.jks`、`*.keystore`、`keystore.properties`、`local.properties`。
- 全部源码使用可读 Java，不新增 Smali、APKTool 构建脚本或来路不明的二进制库。
- Java package 与 namespace 为 `com.kriszu.desktop`，Application ID 为 `com.kriszu`。
- 版本只改 `version.properties`，构建配置自动读取并生成 `BuildConfig`。
- UI 颜色/字体/圆角/阴影/图标统一从 `UiTokens`、`UiTheme` 获取；热区与绘制共用 `HudLayout`，并补充 `tools/tests` 几何断言。
- 数据必须真实或明确标注模拟；当前首页模拟数据集中 `DashboardData`，不得在 HUD 中散落硬编码。
- 所有界面使用高对比深色玻璃，确保在默认/深秋/冬日及昼夜背景上都可读；不重复展示同一信息。
- 提交信息使用 `feat/fix/refactor/test/docs/build/chore: 说明`；发布前更新 `CHANGELOG.md` 并打 `vX.Y.Z` tag。

详细规范见 [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md)、[docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)、[docs/RELEASE.md](docs/RELEASE.md)。
