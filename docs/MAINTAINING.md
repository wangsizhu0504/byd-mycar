# 维护指南

## 常用命令

```bash
./gradlew :app:testDebugUnitTest
./tools/test_host.sh
python3 -m unittest discover -s tools -p 'test_*.py'
./gradlew :app:assembleRelease
make verify
python3 tools/ci_hygiene.py
```

## 修改 UI

- 颜色/字体/圆角/玻璃/阴影：`UiTokens.java`、`UiTheme.java`
- 布局与点击热区：`HudLayout.java`，同步更新 `tools/tests/com/kriszu/desktop/HudLayoutTest.java`
- 绘制：`Hud.java`；状态/触摸/持久化：`Desk.java`
- 首页模拟数据：`DashboardData.java`

## 修改车辆/网络逻辑

- 车辆只读边界：`VehicleFeed`、`BydReader`、`Readings`、`CarState`。
- 远程服务：`DriveApi.BASE` 默认为空，接入自有后端后填写并验证公告/更新/日志上传；不得恢复第三方服务地址。
- 签名：本地 `signing/keystore.properties`，保持不入库。

## 资产校验

```bash
python3 tools/validate_assets.py app/src/main/assets/songplusev2023/profile.json
```

新增/替换资产后更新 `verification/asset-hashes.sha256`（45 个受控资产）并重新 `make verify`。

## 真机验收清单

- 安装后壁纸服务与预览 Activity 可启动。
- 首页顶部模拟数据、左上时钟、右上天气显示清晰无重叠；左下无卡片、右侧无胶囊。
- 四种设置 Tab、壁纸切换、昼夜/画质、自定义车漆、车牌键盘正常。
- 组件显隐/Dock 排序持久化；胎压贴轮位置随旋转移动；隐藏后底部恢复胶囊可用。
- 公告/更新/诊断/日志页面可进入；未配置后端时错误处理不崩溃。
