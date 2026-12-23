# 发布规范

## 本地构建

需要 JDK 17+、Android SDK platform 35、build-tools（`aapt2`/`d8`/`zipalign`/`apksigner`）、Apktool 3.x。

```bash
./tools/test_maintained.sh
python3 -m unittest discover -s tools -p 'test_*.py'
./tools/build.py
# 产物：release/kriszu-<version.properties 的 versionName>.apk（release/ 被 .gitignore 忽略）
./tools/verify_release.py release/kriszu-<version>.apk --json verification/release-check.json
```

签名材料只放本地 `signing/` 或 CI Secrets；参见 [SIGNING.md](SIGNING.md)。

## 发布步骤

1. `version.properties` 更新 `versionName` 与 `versionCode`。
2. `CHANGELOG.md` 增加对应版本说明。
3. 运行全部门禁并真机/模拟器验收。
4. 提交 `main`（不包含 APK/生成物/签名）。
5. 打 tag：`git tag -a vX.Y.Z -m "小迪桌面 X.Y.Z"` 并推送。
6. 通过 GitHub Releases 或 CI artifact 上传 APK、SHA-256、变更说明；仓库不保存二进制。

## 回滚

- 版本回退不修改历史 tag；发布新的 patch 版本（例如 `0.3.1`）或从上一 tag 创建修复分支。
- `versionCode` 必须始终大于车机已安装版本，避免无法覆盖安装。

## CI 范围

`.github/workflows/ci.yml` 在每次 push/PR 运行主机单元测试、Python 测试、版本同步一致性和仓库卫生检查；Android SDK/Apktool 构建在具备这些工具的环境执行（本地或专用构建机），签名密钥只通过 Secrets 注入。
