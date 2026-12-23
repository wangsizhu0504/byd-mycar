# 开发规范

## 1. 分支与提交

- 主分支 `main` 始终可构建；功能/修复使用短分支，例如 `feat/dashboard-data`、`fix/contrast`。
- 一个提交只做一件事；提交信息使用 `类型: 说明`（`feat/fix/refactor/test/docs/build/chore`），UTF-8 中文可读即可。
- 禁止提交生成的 APK/AAB、`.idsig`、`release/`、`reference-source/`、`maintained/generated/`、Java 拥有的生成 Smali、签名文件、`keystore.properties`、`signing/`、`build/`、`verification/release-check.json`。
- 发布通过 Git tag + GitHub Releases / CI artifact，不把二进制塞进源码树。

## 2. 代码分层

1. 优先修改 `maintained/src/main/java` 的可读 Java。
2. `maintained/stubs/java` 只用于编译期桩，禁止把业务逻辑放进桩。
3. `apktool-source` 是构建输入：Manifest/资源/assets 可直接改；遗留 Smali 只在迁移前做最小受控补丁，并写明原因。
4. 不要手改 Java 生成的 Smali；改 Java 后运行 `./tools/sync_java_overrides.py`。
5. 新增控件：先在 `HudLayout` 定义矩形，再在 `UiTokens/UiTheme` 取 token，然后绘制/绑定 `Desk` 触控，最后在 `HudLayoutTest` 加边界断言。
6. 新增 UI 文案必须考虑 1152×720 虚拟宽度（1280×800 车机）和 1280×720（16:9 车机）两种最小横向空间；数值使用等宽数字。
7. 页面对比度：界面一律使用高对比深色玻璃；禁止在动态背景上直接叠加低对比文字；所有浮层阴影/圆角从 `UiTheme` 取。
8. 轮胎投影等 per-frame 数据不重绘整层 HUD；优先使用缓存小纹理/GL uniform 更新。

## 3. 数据与状态

- 车辆数据通过 `CarState` / `VehicleFeed` 的只读边界获取；不得调用写车接口。
- 首页模拟数据集中在 `DashboardData`；接真实数据时保持 `Hud` 只读不可变模型。
- 持久化偏好键集中在 `Desk`，新增键必须设置兼容默认值并做覆盖安装验证。
- 网络、公告、更新、日志上传必须保持用户确认/同意边界。

## 4. 版本与发布

- 只改 `version.properties`；`tools/build.py` 自动运行 `tools/sync_version.py`。
- SemVer + `versionCode = major*10000 + minor*100 + patch`，且严格递增。
- 每个发布提交更新 `CHANGELOG.md`，打 `vX.Y.Z` tag；构建/验证产物不提交。
- 发布验证清单见 [RELEASE.md](RELEASE.md)；签名说明见 [SIGNING.md](SIGNING.md)。

## 5. 必跑门禁

```bash
./tools/test_maintained.sh
python3 -m unittest discover -s tools -p 'test_*.py'
./tools/build.py
./tools/verify_release.py release/kriszu-<version>.apk --json verification/release-check.json
python3 tools/ci_hygiene.py
```

真机/模拟器验收：按 [MAINTAINING.md](MAINTAINING.md#4-运行验收清单用户侧) 执行；未实测不得在发布说明中声称运行通过。

## 6. Review Checklist

- [ ] 构建源/生成文件/发布文件边界正确？
- [ ] 版本号只在 `version.properties` 修改并同步？
- [ ] 文字在深色/浅色场景图上均清晰可读，无重复信息？
- [ ] 触控热区与绘制共用 `HudLayout`，小屏 1152×720 不重叠？
- [ ] 未伪造无数据源的车速/SOC/续航/媒体功能，或明确标注为模拟数据？
- [ ] 新增资产已更新 `verification/asset-hashes.sha256`？
- [ ] 无密钥、签名、本机路径、作者可见信息泄漏？
