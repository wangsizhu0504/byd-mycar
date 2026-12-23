package com.vino.car3dwall;

import android.graphics.RectF;

/* JADX INFO: loaded from: classes.dex */
final class HudLayout {
    static final float BASE_H = 720.0f;
    static final float DOCK_H = 68.0f;
    static final float DOCK_ITEM_W = 92.0f;
    static final float DRAWER_H = 684.0f;
    static final float DRAWER_MARGIN = 18.0f;
    static final float DRAWER_W = 500.0f;
    static final float LIST_ROW = 46.0f;
    static final float MARGIN = 28.0f;
    static final float MODAL_W = 444.0f;
    static final float ORDER_ROW = 34.0f;
    static final float TAB_COUNT = 4.0f;

    private HudLayout() {
    }

    static float scale(int i, int i2) {
        return Math.max(0.5f, i2 / BASE_H);
    }

    static float vw(int i, int i2) {
        return i / scale(i, i2);
    }

    static RectF topStatusRect(float f) {
        return new RectF(32.0f, DRAWER_MARGIN, 238.0f, 108.0f);
    }

    static RectF clockRect(float f) {
        return new RectF(32.0f, 146.0f, 388.0f, 284.0f);
    }

    static RectF statusRect(float f) {
        float f2 = f - MARGIN;
        return new RectF(f2 - 336.0f, 22.0f, f2, 104.0f);
    }

    static RectF miniCard(float f) {
        return new RectF(MARGIN, 566.0f, Math.min(258.0f, f * 0.225f) + MARGIN, 692.0f);
    }

    static RectF miniThumb(float f) {
        RectF rectFMiniCard = miniCard(f);
        return new RectF(rectFMiniCard.left + 10.0f, rectFMiniCard.top + 15.0f, rectFMiniCard.left + 106.0f, rectFMiniCard.top + 111.0f);
    }

    static RectF miniPrev(float f) {
        RectF rectFMiniCard = miniCard(f);
        return new RectF(rectFMiniCard.left + 118.0f, rectFMiniCard.top + 80.0f, rectFMiniCard.left + 146.0f, rectFMiniCard.top + 110.0f);
    }

    static RectF miniCenter(float f) {
        RectF rectFMiniCard = miniCard(f);
        return new RectF(rectFMiniCard.left + 152.0f, rectFMiniCard.top + 76.0f, rectFMiniCard.left + 186.0f, rectFMiniCard.top + 110.0f);
    }

    static RectF miniNext(float f) {
        RectF rectFMiniCard = miniCard(f);
        return new RectF(rectFMiniCard.left + 192.0f, rectFMiniCard.top + 80.0f, rectFMiniCard.left + 220.0f, rectFMiniCard.top + 110.0f);
    }

    static RectF fallbackSettings(float f) {
        float f2 = f - MARGIN;
        return new RectF(f2 - 54.0f, 638.0f, f2, 692.0f);
    }

    static RectF restorePill(float f) {
        float f2 = f * 0.5f;
        return new RectF(f2 - DOCK_ITEM_W, 654.0f, f2 + DOCK_ITEM_W, 692.0f);
    }

    static RectF dock(float f, int i) {
        float fMax = (Math.max(1, i) * DOCK_ITEM_W) + 16.0f;
        float f2 = (f * 0.5f) - (0.5f * fMax);
        return new RectF(f2, 624.0f, fMax + f2, 692.0f);
    }

    static RectF dockItem(float f, int i, int i2) {
        RectF rectFDock = dock(f, i);
        float f2 = rectFDock.left + 8.0f + (i2 * DOCK_ITEM_W);
        return new RectF(f2, rectFDock.top + 5.0f, (DOCK_ITEM_W + f2) - 6.0f, rectFDock.bottom - 5.0f);
    }

    static RectF drawer(float f) {
        float f2 = f - DRAWER_MARGIN;
        return new RectF(f2 - DRAWER_W, DRAWER_MARGIN, f2, 702.0f);
    }

    static RectF content(float f) {
        RectF rectFDrawer = drawer(f);
        return new RectF(rectFDrawer.left + 24.0f, rectFDrawer.top + 122.0f, rectFDrawer.right - 24.0f, rectFDrawer.bottom - 24.0f);
    }

    static RectF closeRect(float f) {
        RectF rectFDrawer = drawer(f);
        return new RectF(rectFDrawer.right - 62.0f, rectFDrawer.top + 16.0f, rectFDrawer.right - 22.0f, rectFDrawer.top + 56.0f);
    }

    static RectF tabRect(float f, int i) {
        RectF rectFDrawer = drawer(f);
        RectF rectFContent = content(f);
        float fWidth = (rectFContent.width() - DRAWER_MARGIN) / TAB_COUNT;
        float f2 = rectFContent.left + (i * (6.0f + fWidth));
        return new RectF(f2, rectFDrawer.top + DOCK_H, fWidth + f2, rectFDrawer.top + 108.0f);
    }

    static RectF wallpaperCard(float f, int i) {
        RectF rectFContent = content(f);
        float fWidth = (rectFContent.width() - 20.0f) / 3.0f;
        float f2 = rectFContent.left + (i * (10.0f + fWidth));
        float f3 = rectFContent.top + 30.0f;
        return new RectF(f2, f3, fWidth + f2, 150.0f + f3);
    }

    static RectF applyWallpaper(float f) {
        RectF rectFDrawer = drawer(f);
        RectF rectFContent = content(f);
        return new RectF(rectFContent.left, (rectFDrawer.bottom - 24.0f) - 52.0f, rectFContent.right, rectFDrawer.bottom - 24.0f);
    }

    static RectF bottomSeg(float f, float f2) {
        RectF rectFContent = content(f);
        float f3 = rectFContent.top + f2;
        return new RectF(rectFContent.left, f3, rectFContent.right, 44.0f + f3);
    }

    static RectF swatchCell(float f, int i) {
        RectF rectFContent = content(f);
        float fWidth = (rectFContent.width() - 36.0f) / TAB_COUNT;
        float f2 = rectFContent.left + ((i % 4) * (12.0f + fWidth));
        float f3 = rectFContent.top + 48.0f + ((i / 4) * 64.0f);
        return new RectF(f2, f3, fWidth + f2, 54.0f + f3);
    }

    static RectF customPaintButton(float f) {
        RectF rectFContent = content(f);
        return new RectF(rectFContent.left, rectFContent.top + 186.0f, rectFContent.right, rectFContent.top + 234.0f);
    }

    static RectF plateEditButton(float f) {
        RectF rectFContent = content(f);
        return new RectF(rectFContent.left, rectFContent.top + 288.0f, rectFContent.left + ((rectFContent.width() - 10.0f) * 0.5f), rectFContent.top + 336.0f);
    }

    static RectF plateClearButton(float f) {
        RectF rectFContent = content(f);
        return new RectF(rectFContent.right - ((rectFContent.width() - 10.0f) * 0.5f), rectFContent.top + 288.0f, rectFContent.right, rectFContent.top + 336.0f);
    }

    static RectF widgetRow(float f, int i) {
        RectF rectFContent = content(f);
        float f2 = rectFContent.top + 6.0f + (i * LIST_ROW);
        return new RectF(rectFContent.left, f2, rectFContent.right, 42.0f + f2);
    }

    static RectF widgetSwitch(float f, int i) {
        RectF rectFWidgetRow = widgetRow(f, i);
        return new RectF(rectFWidgetRow.right - 54.0f, rectFWidgetRow.centerY() - 14.0f, rectFWidgetRow.right - 2.0f, rectFWidgetRow.centerY() + 14.0f);
    }

    static RectF dockOrderRow(float f, int i) {
        RectF rectFContent = content(f);
        float f2 = rectFContent.top + 322.0f + (i * ORDER_ROW);
        return new RectF(rectFContent.left, f2, rectFContent.right, 30.0f + f2);
    }

    static RectF dockOrderButton(float f, int i, boolean z) {
        RectF rectFDockOrderRow = dockOrderRow(f, i);
        if (z) {
            return new RectF(rectFDockOrderRow.right - 86.0f, rectFDockOrderRow.top + 1.0f, rectFDockOrderRow.right - LIST_ROW, rectFDockOrderRow.bottom - 1.0f);
        }
        return new RectF(rectFDockOrderRow.right - 40.0f, rectFDockOrderRow.top + 1.0f, rectFDockOrderRow.right, rectFDockOrderRow.bottom - 1.0f);
    }

    static RectF updateButton(float f) {
        RectF rectFContent = content(f);
        return new RectF(rectFContent.left, rectFContent.top + 196.0f, rectFContent.right, rectFContent.top + 246.0f);
    }

    static RectF diagnosticsButton(float f) {
        RectF rectFContent = content(f);
        return new RectF(rectFContent.left, rectFContent.top + 258.0f, rectFContent.right, rectFContent.top + 308.0f);
    }

    static RectF modal(float f, float f2) {
        float f3 = (f - MODAL_W) * 0.5f;
        float f4 = (BASE_H - f2) * 0.5f;
        return new RectF(f3, f4, MODAL_W + f3, f2 + f4);
    }

    static boolean contains(RectF rectF, float f, float f2) {
        return rectF.contains(f, f2);
    }

    static int segmentAt(RectF rectF, float f, int i) {
        if (f <= rectF.left) {
            return 0;
        }
        return f >= rectF.right ? i - 1 : Math.max(0, Math.min(i - 1, (int) (((f - rectF.left) * i) / rectF.width())));
    }
}
