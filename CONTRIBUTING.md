# 贡献与开发规范

这是要安装到车机的完整产品，不是展示 demo。提交前请遵守以下规范，详细版本见 [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md)。

## 快速门禁

```bash
./tools/test_maintained.sh
python3 -m unittest discover -s tools -p 'test_*.py'
./tools/build.py
./tools/verify_release.py release/kriszu-$(sed -n 's/^versionName=//p' version.properties).apk --json verification/release-check.json
python3 tools/ci_hygiene.py
```

## 仓库纪律

- **不提交** `release/`、`dist/`、`build/`、`*.apk`、`*.aab`、`*.idsig`、`reference-source/`、`maintained/generated/`、Java 生成的 Smali、`signing/`、`*.jks`、`keystore.properties`、`verification/release-check.json`。
- 版本只改 [version.properties](version.properties)；构建时由 [tools/sync_version.py](tools/sync_version.py) 同步 Manifest、apktool.yml、BuildInfo、DriveApi、Reports。
- 可维护代码优先写 `maintained/src/main/java`；遗留 Smali 只做最小补丁并记录原因。
- 新增 UI 走 `UiTokens` / `UiTheme` / `HudLayout` 单一来源，并补充 `HudLayoutTest` 几何断言。
- 文案/数据/入口必须真实或明确标注模拟数据；不伪造不存在的车辆字段、音乐/地图/应用入口。
- 界面必须在 1152×720 与 1280×720 虚拟画布下无重叠，文字在任意场景背景上有足够对比度。
- 提交信息用 `feat/fix/refactor/test/docs/build/chore: 说明`；发布前更新 [CHANGELOG.md](CHANGELOG.md) 并打 `vX.Y.Z` tag。

架构、发布、签名和设计系统分别见 [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)、[docs/DEVELOPMENT.md](docs/DEVELOPMENT.md)、[docs/RELEASE.md](docs/RELEASE.md)、[docs/SIGNING.md](docs/SIGNING.md)、[docs/DESIGN-SYSTEM.md](docs/DESIGN-SYSTEM.md)。
