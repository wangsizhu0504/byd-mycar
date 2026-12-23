# JADX readable reference

Generated from `release/kriszu-0.1.6.apk` with `jadx --no-res`. This tree is
read-only reference material for understanding the bytecode; it is not the
build source and contains known JADX limitations (synthetic-lambda wrapper
fields, a few unsupported complex methods and unreachable/duplicated blocks).

Authoritative readable implementations live in
`maintained/src/main/java/com/vino/car3dwall/` (`Desk`, `Hud`, `HudLayout`,
`UiTokens`, `UiTheme`, `TyreProjection`, `WeatherPolicy`, `WeatherCadence`,
`MotionQuality`, `GL`); `apktool-source/` remains authoritative for the
remaining legacy Smali and all resources.
