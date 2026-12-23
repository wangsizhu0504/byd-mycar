# 版本管理

小迪桌面使用独立语义化版本，当前版本 `0.4.0`（versionCode `400`）。

## 单一版本源

只修改根目录 `version.properties`：

```properties
versionName=0.4.0
versionCode=400
```

- `versionName` 为 `MAJOR.MINOR.PATCH`。
- `versionCode = major * 10000 + minor * 100 + patch`：`0.4.0 -> 400`，`0.4.1 -> 401`，`1.0.0 -> 10000`。
- `versionCode` 严格递增，保证车机覆盖安装。

`app/build.gradle.kts` 直接读取 `version.properties` 设置 Android `versionName`/`versionCode`；`BuildConfig.VERSION_NAME` 与 `BuildConfig.VERSION_CODE` 自动生成，`DriveApi` 与 `Reports` 从 `BuildConfig` 取版本，不再修改源码常量。

## 发布

1. 修改 `version.properties`。
2. 更新 `CHANGELOG.md`。
3. 执行 `make verify`。
4. 提交并打 `vX.Y.Z` tag；APK 上传 GitHub Releases 或 CI artifact，不提交仓库。
