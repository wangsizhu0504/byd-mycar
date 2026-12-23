# 仓库结构与工程成熟度 Review

## 结论

原仓库**不符合成熟产品的源码管理规范**：构建/发布/生成物与源码混在一起，缺少 CI、统一门禁和明确的贡献规范；但核心构建链、版本同步、可维护 Java 层和测试基础是可用的。本次已清理当前工作树并建立规范；历史提交中的旧产物未重写。

## 发现与处理

| 级别 | 发现 | 风险 | 处理 |
|---|---|---|---|
| P0 | 跟踪了 `release/kriszu-0.3.0.apk`（约 9MB） | 仓库膨胀、源码与发布物混淆、容易误发未验证包 | `git rm --cached`，`.gitignore` 忽略 `release/`/`*.apk`/`*.aab`/`*.idsig`，发布走 Releases/CI artifact |
| P1 | 跟踪 `reference-source/`（51 个 JADX Java 文件） | 生成的反编译参考污染源码、与真实源混淆 | 移出索引并忽略；保留 `tools/export_reference.sh` 本地生成 |
| P1 | 跟踪 `maintained/generated/.../BuildInfo.java` 与 15 个 Java 拥有的生成 Smali | 生成物可漂移、review 噪声、手工修改风险 | 移出索引并忽略；`tools/build.py`/`sync_java_overrides.py` 负责生成；干净构建验证通过 |
| P1 | `verification/release-check.json` 跟踪但含每次构建变化的哈希 | 每个 commit 产生无意义 diff | 移出索引并忽略；只保留 `verification/asset-hashes.sha256` 作为受控清单 |
| P2 | 根目录堆叠大量长文档；无 `docs/` | 入口不清晰 | 移入 `docs/`，根目录保留 README/CHANGELOG/CONTRIBUTING |
| P2 | 无 CI、无 Makefile、无 `.editorconfig` | 门禁靠记忆，跨机器格式漂移 | 新增 `.github/workflows/ci.yml`、`Makefile`、`.editorconfig`、`tools/ci_hygiene.py` |
| P2 | 无开发/发布/架构规范 | 贡献者容易提交生成物、改错层、跳版本 | 新增 `CONTRIBUTING.md`、`docs/DEVELOPMENT.md`、`docs/ARCHITECTURE.md`、`docs/RELEASE.md` |
| P2 | 版本虽已独立但缺来源说明/发布流程 | 上游协议标识与自有包名边界易被误改 | 新增 `docs/PROVENANCE.md`，`docs/VERSIONING.md` 明确单一版本源 |
| P3 | 历史 commit 仍含旧 APK/参考源码快照 | clone 体积历史无法通过新 commit 消除 | 不在本次重写历史；如合规要求彻底清除，单独执行 `git filter-repo` 并通知协作者重克隆 |
| P3 | 仓库无 LICENSE 文件 | 上游资产/反编译代码授权状态不能擅自声明 | 记录在 `docs/PROVENANCE.md`，由项目所有者确认授权后再添加 |

## 目标目录结构

```text
README.md / CHANGELOG.md / CONTRIBUTING.md
version.properties
.editorconfig / .gitignore / Makefile
.github/workflows/ci.yml
maintained/
  src/main/java/        # 可维护业务与 UI
  src/test/java/        # 主机测试
  stubs/java/           # 编译桩，不打包
  generated/            # 生成 BuildInfo，忽略
apktool-source/         # 唯一 APK 构建输入（资源/assets/遗留 Smali）
tools/                  # 版本/同步/构建/验证/卫生/参考导出脚本
verification/           # 仅受控资产清单
docs/                   # 架构/开发/发布/签名/设计/性能/Review/来源
release/                # 本地输出，忽略
reference-source/       # 本地参考，忽略
signing/                # 本地/CI secrets，忽略
```

## 仍需持续治理

1. **真实车机验收**：静态测试和构建通过不等于车机触摸、性能、Binder 兼容性通过；发布前按 `docs/MAINTAINING.md` 验收清单执行。
2. **AI/产品数据层**：首页目前是 `DashboardData` 模拟数据；接入真实车辆字段后替换数据提供层并补单元测试。
3. **遗留 Smali 迁移**：逐步把 `RenderSlot`/`Renderer`/`Orbit`/`VehicleFeed` 等迁移到可维护 Java，减少 Smali 补丁。
4. **发布资产**：GitHub Releases/CI artifact 尚未接入自动上传；当前先保证仓库不存二进制，发布时由人工/后续 workflow 上传。
5. **历史清理与 License**：见上表 P3。
