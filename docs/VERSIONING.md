# 版本管理

小迪桌面从 `0.2.0` 开始（当前 `0.3.0`）使用独立于上游 `VinoScape 0.1.6` 的语义化版本。

## 单一版本源

修改版本只改根目录 `version.properties`：

```properties
versionName=0.2.0
versionCode=200
```

约束：

- `versionName` 必须为 `MAJOR.MINOR.PATCH`。
- `versionCode = major * 10000 + minor * 100 + patch`：`0.2.0 -> 200`，`0.2.1 -> 201`，`1.0.0 -> 10000`。
- `versionCode` 必须大于上游基线 25 和上一版，保证车机可以覆盖安装。

## 自动传播

运行 `python3 tools/sync_version.py`（`tools/build.py` 会自动调用）会同步更新：

- `apktool-source/AndroidManifest.xml` 的 `android:versionCode` / `android:versionName`
- `apktool-source/apktool.yml` 的 `apkFileName` / `versionInfo`
- `maintained/generated/java/com/vino/car3dwall/BuildInfo.java`（HUD 版本显示）
- `apktool-source/smali/.../DriveApi.smali`（上报的 version / version_code / User-Agent 版本）
- `apktool-source/smali/.../Reports.smali`（更新检查的当前版本）

不要手改上述生成结果；修改 `version.properties` 后重新运行脚本。

## 发布流程

1. 更新 `version.properties`。
2. 更新 `CHANGELOG.md`。
3. `./tools/test_maintained.sh && ./tools/build.py`。
4. `./tools/verify_release.py release/kriszu-<versionName>.apk --json verification/release-check.json`。
5. 提交并打标签：`git tag -a v<versionName> -m "小迪桌面 <versionName>"`，推送提交和标签。
