package com.vino.car3dwall;

import android.graphics.RectF;

/**
 * Single source of truth for HUD geometry. Both Hud (drawing) and Desk
 * (hit-testing) call these methods, preventing visual/touch drift.
 *
 * <p>Coordinates use a 720-high virtual canvas; Hud scales the Canvas by
 * height / 720 before drawing and Desk divides touch coordinates by the same
 * factor.
 */
final class HudLayout {
    static final float BASE_H = 720f;
    static final float MARGIN = UiTokens.SPACE_7;
    static final float DRAWER_MARGIN = 18f;
    static final float DRAWER_W = 500f;
    static final float DRAWER_H = 684f;
    static final float DOCK_H = 68f;
    static final float DOCK_ITEM_W = 92f;
    static final float TAB_COUNT = 4f;
    static final float MODAL_W = 444f;
    static final float LIST_ROW = 46f;
    static final float ORDER_ROW = 34f;

    private HudLayout() {
    }

    static float scale(int w, int h) {
        return Math.max(0.5f, h / BASE_H);
    }

    static float vw(int w, int h) {
        return w / scale(w, h);
    }

    static RectF topStatusRect(float vw) {
        return new RectF(MARGIN + 4f, 18f, MARGIN + 210f, 108f);
    }

    static RectF clockRect(float vw) {
        return new RectF(MARGIN + 4f, 146f, MARGIN + 360f, 284f);
    }

    static RectF statusRect(float vw) {
        return new RectF(vw - MARGIN - 336f, 22f, vw - MARGIN, 104f);
    }

    /** Bottom-left scene mini-player card (mirrors the reference media panel position). */
    static RectF miniCard(float vw) {
        float width = Math.min(258f, vw * 0.225f);
        float top = BASE_H - MARGIN - 126f;
        return new RectF(MARGIN, top, MARGIN + width, top + 126f);
    }

    static RectF miniThumb(float vw) {
        RectF c = miniCard(vw);
        return new RectF(c.left + 10f, c.top + 15f, c.left + 106f, c.top + 111f);
    }

    static RectF miniPrev(float vw) {
        RectF c = miniCard(vw);
        return new RectF(c.left + 118f, c.top + 80f, c.left + 146f, c.top + 110f);
    }

    static RectF miniCenter(float vw) {
        RectF c = miniCard(vw);
        return new RectF(c.left + 152f, c.top + 76f, c.left + 186f, c.top + 110f);
    }

    static RectF miniNext(float vw) {
        RectF c = miniCard(vw);
        return new RectF(c.left + 192f, c.top + 80f, c.left + 220f, c.top + 110f);
    }

    static RectF fallbackSettings(float vw) {
        return new RectF(vw - MARGIN - 54f, BASE_H - MARGIN - 54f, vw - MARGIN, BASE_H - MARGIN);
    }

    static RectF restorePill(float vw) {
        return new RectF(vw * 0.5f - 92f, BASE_H - MARGIN - 38f, vw * 0.5f + 92f, BASE_H - MARGIN);
    }

    static RectF dock(float vw, int count) {
        float width = Math.max(1, count) * DOCK_ITEM_W + 16f;
        float left = vw * 0.5f - width * 0.5f;
        float top = BASE_H - MARGIN - DOCK_H;
        return new RectF(left, top, left + width, top + DOCK_H);
    }

    static RectF dockItem(float vw, int count, int slot) {
        RectF d = dock(vw, count);
        float left = d.left + 8f + slot * DOCK_ITEM_W;
        return new RectF(left, d.top + 5f, left + DOCK_ITEM_W - 6f, d.bottom - 5f);
    }

    static RectF drawer(float vw) {
        float left = vw - DRAWER_MARGIN - DRAWER_W;
        return new RectF(left, DRAWER_MARGIN, vw - DRAWER_MARGIN, DRAWER_MARGIN + DRAWER_H);
    }

    static RectF content(float vw) {
        RectF d = drawer(vw);
        return new RectF(d.left + 24f, d.top + 122f, d.right - 24f, d.bottom - 24f);
    }

    static RectF closeRect(float vw) {
        RectF d = drawer(vw);
        return new RectF(d.right - 62f, d.top + 16f, d.right - 22f, d.top + 56f);
    }

    static RectF tabRect(float vw, int index) {
        RectF d = drawer(vw);
        RectF c = content(vw);
        float gap = 6f;
        float width = (c.width() - gap * 3f) / 4f;
        float left = c.left + index * (width + gap);
        return new RectF(left, d.top + 68f, left + width, d.top + 108f);
    }

    static RectF wallpaperCard(float vw, int index) {
        RectF c = content(vw);
        float gap = 10f;
        float width = (c.width() - gap * 2f) / 3f;
        float left = c.left + index * (width + gap);
        float top = c.top + 30f;
        return new RectF(left, top, left + width, top + 150f);
    }

    static RectF applyWallpaper(float vw) {
        RectF d = drawer(vw);
        RectF c = content(vw);
        return new RectF(c.left, d.bottom - 24f - 52f, c.right, d.bottom - 24f);
    }

    static RectF bottomSeg(float vw, float offset) {
        RectF c = content(vw);
        float top = c.top + offset;
        return new RectF(c.left, top, c.right, top + 44f);
    }

    static RectF swatchCell(float vw, int index) {
        RectF c = content(vw);
        float gap = 12f;
        float width = (c.width() - gap * 3f) / 4f;
        int col = index % 4;
        int row = index / 4;
        float left = c.left + col * (width + gap);
        float top = c.top + 48f + row * 64f;
        return new RectF(left, top, left + width, top + 54f);
    }

    static RectF customPaintButton(float vw) {
        RectF c = content(vw);
        return new RectF(c.left, c.top + 186f, c.right, c.top + 234f);
    }

    static RectF plateEditButton(float vw) {
        RectF c = content(vw);
        float half = (c.width() - 10f) * 0.5f;
        return new RectF(c.left, c.top + 288f, c.left + half, c.top + 336f);
    }

    static RectF plateClearButton(float vw) {
        RectF c = content(vw);
        float half = (c.width() - 10f) * 0.5f;
        return new RectF(c.right - half, c.top + 288f, c.right, c.top + 336f);
    }

    static RectF widgetRow(float vw, int index) {
        RectF c = content(vw);
        float top = c.top + 6f + index * LIST_ROW;
        return new RectF(c.left, top, c.right, top + 42f);
    }

    static RectF widgetSwitch(float vw, int index) {
        RectF row = widgetRow(vw, index);
        return new RectF(row.right - 54f, row.centerY() - 14f, row.right - 2f, row.centerY() + 14f);
    }

    static RectF dockOrderRow(float vw, int index) {
        RectF c = content(vw);
        float top = c.top + 322f + index * ORDER_ROW;
        return new RectF(c.left, top, c.right, top + 30f);
    }

    static RectF dockOrderButton(float vw, int index, boolean up) {
        RectF row = dockOrderRow(vw, index);
        if (up) {
            return new RectF(row.right - 86f, row.top + 1f, row.right - 46f, row.bottom - 1f);
        }
        return new RectF(row.right - 40f, row.top + 1f, row.right, row.bottom - 1f);
    }

    static RectF updateButton(float vw) {
        RectF c = content(vw);
        return new RectF(c.left, c.top + 196f, c.right, c.top + 246f);
    }

    static RectF diagnosticsButton(float vw) {
        RectF c = content(vw);
        return new RectF(c.left, c.top + 258f, c.right, c.top + 308f);
    }

    /** Centered 444-wide legacy card for reports/diagnostics/paint/plate pages. */
    static RectF modal(float vw, float height) {
        float left = (vw - MODAL_W) * 0.5f;
        float top = (BASE_H - height) * 0.5f;
        return new RectF(left, top, left + MODAL_W, top + height);
    }

    static boolean contains(RectF rect, float x, float y) {
        return rect.contains(x, y);
    }

    static int segmentAt(RectF rect, float x, int count) {
        if (x <= rect.left) return 0;
        if (x >= rect.right) return count - 1;
        return Math.max(0, Math.min(count - 1, (int) ((x - rect.left) * count / rect.width())));
    }
}
