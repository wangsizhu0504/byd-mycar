# JADX readable reference

Generated from `release/kriszu-0.1.6.apk` with `jadx --no-res`. This tree is
read-only reference material for understanding the bytecode; it is not the
build source and contains known JADX limitations (for example synthetic-lambda
wrapper fields and a few unreachable/duplicated blocks).

Source of truth:
- `maintained/src/main/java/` — clean Java for migrated classes (`Desk`, `Hud`,
  `HudLayout`, `UiTheme`, `TyreProjection`, `WeatherPolicy`, `WeatherCadence`,
  `MotionQuality`, `GL`).
- `apktool-source/` — authoritative Smali/resources for the remaining legacy
  classes.
