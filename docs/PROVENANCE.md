# 来源与边界说明

- 上游行为与资源基线：`VinoScape-0.1.6-SongPlusEV.apk`（原始 versionName 0.1.6 / versionCode 25）。
- 当前产品：小迪桌面，包名 `com.kriszu`，自有版本线从 `0.2.0` 开始，当前 `0.3.0`。
- 保留 `com.vino.car3dwall` 运行时命名空间和部分远端兼容标识（`DriveApi` 的 `APP`/`DISPLAY_NAME`、`VinoScape/版本` User-Agent 前缀），原因是组件类名、Binder 协议和在线更新/公告接口已经存在；版本号本身由 `version.properties` 统一更新。
- `apktool-source/assets/songplusev2023/` 是宋 PLUS EV 的资源；禁止引入 `song_ultra_ev.glb` 或其它车型资源的混合包。
- `reference-source/` 仅由发布 APK 本地 JADX 导出，不提交、不作为构建输入。
- 本仓库没有添加开源 LICENSE；反编译代码与第三方资源的授权范围由项目所有者/上游授权决定，不能默认视为可再分发。
