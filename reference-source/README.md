# JADX readable reference

Generated from `release/kriszu-0.1.6.apk` with `jadx --no-res`. This tree is
read-only reference material for understanding the bytecode; it is not the
build source and contains known JADX limitations (synthetic-lambda wrapper
fields, a few unsupported complex methods and unreachable/duplicated blocks).

`Hud.drawTopTelemetry` is one method that current JADX cannot decompile; the
authoritative readable implementation is
`maintained/src/main/java/com/vino/car3dwall/Hud.java`.

Source of truth:
- `maintained/src/main/java/` — clean Java for migrated classes (`Desk`, `Hud`,
  `HudLayout`, `UiTheme`, `TyreProjection`, `WeatherPolicy`, `WeatherCadence`,
  `MotionQuality`, `GL`).
- `apktool-source/` — authoritative Smali/resources for the remaining legacy
  classes.
