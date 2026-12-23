package com.vino.car3dwall;

/**
 * Platform-independent design tokens: spacing, radii, strokes and type scale.
 * Kept free of Android types so layout tests can run on the host JVM.
 */
final class UiTokens {
    // 8pt-based spacing scale (virtual 720p units).
    static final float SPACE_1 = 4f;
    static final float SPACE_2 = 8f;
    static final float SPACE_3 = 12f;
    static final float SPACE_4 = 16f;
    static final float SPACE_5 = 20f;
    static final float SPACE_6 = 24f;
    static final float SPACE_7 = 32f;
    static final float SPACE_8 = 40f;

    // Concentric radius scale: outer = inner + padding where nested.
    static final float RADIUS_SM = 12f;
    static final float RADIUS_CONTROL = 16f;
    static final float RADIUS_CARD = 22f;
    static final float RADIUS_DRAWER = 30f;
    static final float RADIUS_PILL = 999f;
    static final float STROKE = 1f;
    static final float ICON_STROKE = 2f;

    // Type scale (virtual 720p units; scaled with height/720).
    static final float TYPE_DISPLAY = 88f;
    static final float TYPE_METRIC = 23f;
    static final float TYPE_TITLE = 20f;
    static final float TYPE_BODY = 16f;
    static final float TYPE_LABEL = 14f;
    static final float TYPE_CAPTION = 12.5f;
    static final float TYPE_MICRO = 11.5f;

    private UiTokens() {
    }
}
