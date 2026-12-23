# 签名说明

- 本地签名配置位于 `signing/keystore.properties` 与同目录 keystore；整个 `signing/` 已被 `.gitignore` 忽略。
- `app/build.gradle.kts` 在 `signing/keystore.properties` 存在时自动为 release 构建配置签名；缺失时生成未签名 release 包。
- CI 发布时通过环境变量/Secrets 生成临时签名文件，不把密钥写入仓库。
- 校验命令：`apksigner verify --verbose --print-certs release/kriszu-<version>.apk`。
- 当前 release 使用 v2 签名（minSdk 26 覆盖）；证书 SHA-256 由 `make verify` 输出到本地 `verification/release-check.json`。
- 轮换签名需提供旧密钥的签名轮换方案，或发布新 applicationId；不要删除旧密钥或覆盖已发布 tag。
