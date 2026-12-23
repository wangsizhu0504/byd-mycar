# 仓库 Review（最终整改）

## 结论

仓库已从混合 APKTool 工程整改为标准 Android Gradle 产品工程，满足成熟产品源码管理要求。

## 整改项

| 问题 | 处理 |
|---|---|
| APK 被提交到仓库 | 移出并 `.gitignore`；发布走 Releases/CI artifact |
| 反编译参考、生成 Smali、编译桩混在源码 | 全部删除；业务代码完整迁移为 49 个 Java 源文件 |
| APKTool 构建链不透明、不可维护 | 移除 APKTool/Smali 构建；改用标准 `app/src/main` + Gradle Wrapper + AGP 9.4.1 |
| 旧品牌、旧命名空间、旧远端地址残留 | 清理文档、DEX 字符串、资源与命名空间；统一 `com.kriszu.desktop`，远程服务默认离线 |
| 版本散落多处 | `version.properties` 单一来源；Gradle 自动生成 `BuildConfig` |
| 缺少测试/CI/规范 | 新增 JUnit、主机布局断言、资源/发布校验、仓库卫生脚本、GitHub Actions、Makefile、`.editorconfig` |
| 缺少产品文档 | 重写 README、架构、开发、设计系统、性能、版本、发布、签名文档 |

## 当前结构

```text
app/
  build.gradle.kts
  src/main/AndroidManifest.xml
  src/main/java/com/kriszu/desktop/   49 Java files
  src/main/res/
  src/main/assets/                     45 retained assets
  src/test/java/com/kriszu/desktop/    JUnit tests
gradle/wrapper/, gradlew
tools/, docs/, verification/
version.properties, README.md, CHANGELOG.md, CONTRIBUTING.md, Makefile
```

## 仍需产品化

1. 真实车辆数据接入（当前首页为 `DashboardData` 模拟数据）。
2. 自有后端配置（`DriveApi.BASE` 默认为空，公告/更新/日志上传离线）。
3. 真机/模拟器运行与视觉验收。
4. 项目授权与分发策略由所有者确定。
