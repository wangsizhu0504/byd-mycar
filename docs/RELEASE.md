# 发布规范

## 环境

JDK 21（17+ 可用）、Android SDK Platform 36、Build-Tools 36.0.0。`ANDROID_HOME` 指向 SDK。

## 本地发布

```bash
./gradlew :app:testDebugUnitTest
./tools/test_host.sh
python3 -m unittest discover -s tools -p 'test_*.py'
make build
make verify
```

- 标准构建输出：`app/build/outputs/apk/release/app-release.apk`
- `make build` 复制为 `release/kriszu-<version.properties 的 versionName>.apk`（Git 忽略）
- `verification/release-check.json` 是本地校验报告（Git 忽略）
- 资产哈希清单 `verification/asset-hashes.sha256` 受版本管理

签名：`signing/keystore.properties` 存在时 Gradle 自动配置 release 签名；参见 [SIGNING.md](SIGNING.md)。密钥仅存本地/CI Secrets。

## 步骤

1. 更新 `version.properties` 与 `CHANGELOG.md`。
2. 跑全部门禁并真机/模拟器验收。
3. 提交 `main`（确认无 APK、签名、构建产物）。
4. 打标签 `vX.Y.Z` 并推送。
5. 通过 GitHub Releases 或 CI artifact 上传 APK、SHA-256 与变更说明。

## 回滚

不改历史 tag；从上一 tag 建 fix 分支并发布更高 patch 版本。`versionCode` 必须始终大于车机上已安装版本。
