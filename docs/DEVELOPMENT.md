# 开发规范

## 1. 分支与提交

- `main` 始终可构建；功能/修复使用短分支（`feat/...`、`fix/...`、`refactor/...`）。
- 一个提交只做一件事；提交格式 `类型: 说明`（`feat/fix/refactor/test/docs/build/chore`）。
- 禁止提交构建产物、APK、签名、本地 SDK 配置、反编译参考和临时文件。

## 2. 代码规范

1. 业务与 UI 全部写在 `app/src/main/java/com/kriszu/desktop`，保持可读 Java；不新增 Smali 或桥接构建。
2. 新 UI 先改 `UiTokens` / `UiTheme` / `HudLayout`，再改 `Hud` 绘制与 `Desk` 触控；热区必须与绘制共用矩形。
3. 每个控件在 1152×720（1280×800 车机）与 1280×720（16:9 车机）虚拟画布不得重叠；数值使用等宽数字，最小字号 11.5。
4. 界面固定使用高对比深色玻璃与边缘渐变遮罩；禁止在背景图直接叠低对比文字；同一信息只出现一次（例如右上天气，左侧不再重复）。
5. 轮播/贴轮数据使用小纹理缓存与 GL uniform，不因每帧相机变化重绘整层 HUD。
6. 状态持久化集中在 `Desk`，新增键设置兼容默认值。
7. 车辆数据保持只读；远程请求必须经过自有后端配置，默认离线；不得伪造真实车况字段，模拟数据须集中并在 README 标注。

## 3. 版本与发布

- 只改 `version.properties`；`app/build.gradle.kts` 自动设置 `versionName`/`versionCode` 并生成 `BuildConfig`。
- SemVer + `versionCode = major*10000 + minor*100 + patch`，必须严格递增。
- 发布前更新 `CHANGELOG.md`，执行 `make verify`，打 `vX.Y.Z` tag；APK 只通过 Releases/CI artifact 发布。

## 4. 测试与门禁

```bash
./gradlew :app:testDebugUnitTest
./tools/test_host.sh
python3 -m unittest discover -s tools -p 'test_*.py'
make verify
python3 tools/ci_hygiene.py
```

运行验收按 [MAINTAINING.md](MAINTAINING.md) 检查；未在车机/模拟器测试的内容不得写成已验证。

## 5. Review Checklist

- [ ] 结构仍是标准 Gradle `app/src/main`，无 Smali/APKTool/生成物入库？
- [ ] 版本只改 `version.properties`？包名 `com.kriszu`、namespace `com.kriszu.desktop`？
- [ ] UI 在任何场景图上文字清晰，无重复信息、左下无多余卡片、右侧无胶囊？
- [ ] 触控与绘制共用 `HudLayout`，小屏 1152×720 无重叠？
- [ ] 新数据源为真实或集中式模拟，不在 UI 散落硬编码？
- [ ] 资产哈希、签名、CI 与文档同步更新？
