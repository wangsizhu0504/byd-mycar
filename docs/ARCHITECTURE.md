# 架构说明

## 1. 构建模型

本项目是**可复现的混合 APK 重建工程**，不是常规 Gradle Android 工程：

```text
maintained/src/main/java/   可维护 Java 源（Desk/Hud/HudLayout/UiTokens/UiTheme/
                            DashboardData/TyreProjection/WeatherPolicy/WeatherCadence/
                            MotionQuality/GL）
maintained/src/test/java/   主机 JVM 单元测试（无 Android 设备依赖）
maintained/test-stubs/      主机测试用最小 Android RectF
maintained/stubs/java/      仅编译期桩，不进入 APK
maintained/generated/java/  version.properties 生成的 BuildInfo（忽略，构建时生成）
apktool-source/             Manifest、资源、45 个 assets、遗留 Smali 的唯一构建源
tools/                      版本同步、Java→Smali 同步、构建、验证、导出参考脚本
version.properties          版本号唯一来源
docs/                       架构、开发规范、发布/签名、设计系统、性能说明
```

Java 覆盖层通过 `javac → d8 → apktool d` 生成对应 Smali；`apktool-source` 中这些 Java 拥有的 Smali 和 `BuildInfo.java` 不进入 Git，`tools/build.py` 每次构建前自动生成。遗留类仍直接编辑 `apktool-source/smali`，直到迁移完成。

## 2. 运行时边界

- `package` / `applicationId`：`com.kriszu`，显示名：小迪桌面。
- 组件类名保留 `com.vino.car3dwall.Viewer` / `WallPaperEngine`，避免 Binder、Manifest、资源引用大范围破坏。
- 车辆模型与资源来自 `assets/songplusev2023/` 的宋 PLUS EV；不引入宋 Ultra GLB。
- `RenderSlot`、`Renderer`、`Orbit`、`VehicleFeed`、`Reports`、`Announcements` 等尚未全部迁移的类以 `apktool-source/smali` 为运行时来源；`Renderer.render` 与 `RenderSlot.onDisplayFrame` 仅有小范围受控补丁（轮胎投影、帧率门控）。
- 首页当前使用 `DashboardData.CURRENT` 集中式模拟数据。真实车控字段可用后，仅替换数据提供层，不得在 `Hud` 中散落硬编码读数。

## 3. 单一事实来源

| 领域 | 唯一来源 |
|---|---|
| 版本号 | `version.properties` |
| 颜色/字体/玻璃/阴影 | `UiTokens.java` + `UiTheme.java` |
| 绘制与触控几何 | `HudLayout.java` |
| 当前首页读数 | `DashboardData.java` |
| 资源校验 | `verification/asset-hashes.sha256` + `tools/validate_assets.py` |
| 签名材料 | 本地 `signing/` 或 CI Secrets（不进入 Git） |
