# APK 签名说明

`release/kriszu-0.1.6.apk` 使用本地生成的 RSA 3072 自签名证书，APK Signature Scheme v2 与 v3 校验通过。

- 证书 DN：`CN=kriszu, C=CN`（不含原项目作者/重建者署名）
- 证书 SHA-256：`2ac207f848d89bd0034b57c105601194572f54a9d0c451c973db1d6711eb1d82`
- release APK SHA-256 见 `verification/release-check.json`

签名私钥、`signing/` 目录与 `signing/keystore.properties` 已被 `.gitignore` 排除，**不会提交到 Git**。重新构建时可通过环境变量提供：

```bash
export KEYSTORE_FILE=/abs/path/to/kriszu-release.jks
export KEYSTORE_PASSWORD='...'
export KEY_ALIAS=kriszu
export KEY_PASSWORD='...'   # 可选，默认同 KEYSTORE_PASSWORD
./tools/build.py
```

若从别处克隆仓库，`./tools/build.py --unsigned` 可先生成未签名 APK；要生成可安装发布包需自备 keystore。升级安装时需保持相同签名证书。
