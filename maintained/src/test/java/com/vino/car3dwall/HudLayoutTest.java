package com.vino.car3dwall;

import android.graphics.RectF;

/** Host-JVM geometry checks for the redesigned HUD. */
public final class HudLayoutTest {
    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }

    private static void inside(RectF r, float vw, String name) {
        check(r.left >= 0f && r.top >= 0f && r.right <= vw + 0.01f && r.bottom <= HudLayout.BASE_H + 0.01f,
                name + " outside screen: " + r.left + "," + r.top + "," + r.right + "," + r.bottom);
    }

    public static void main(String[] args) {
        int[][] sizes = {{1280, 720}, {1280, 800}, {1920, 1080}, {1920, 720}, {2340, 1080}};
        for (int[] size : sizes) {
            float vw = HudLayout.vw(size[0], size[1]);
            RectF dock = HudLayout.dock(vw, 6);
            inside(dock, vw, "dock");
            for (int i = 0; i < 6; i++) {
                RectF item = HudLayout.dockItem(vw, 6, i);
                inside(item, vw, "dock item " + i);
                check(item.left >= dock.left && item.right <= dock.right, "dock item horizontal containment");
                if (i > 0) {
                    RectF prev = HudLayout.dockItem(vw, 6, i - 1);
                    check(item.left > prev.right, "dock items must not overlap");
                }
            }
            RectF mini = HudLayout.miniCard(vw);
            inside(mini, vw, "mini card");
            check(mini.right < dock.left, "mini card must not overlap dock at vw=" + vw + " mini.right=" + mini.right + " dock.left=" + dock.left);
            inside(HudLayout.topStatusRect(vw), vw, "top status");
            inside(HudLayout.clockRect(vw), vw, "clock");
            check(HudLayout.topStatusRect(vw).bottom < HudLayout.clockRect(vw).top, "top status above clock");
            RectF drawer = HudLayout.drawer(vw);
            RectF content = HudLayout.content(vw);
            inside(drawer, vw, "drawer");
            inside(content, vw, "content");
            check(content.left > drawer.left && content.right < drawer.right, "content horizontal padding");
            check(content.top > drawer.top && content.bottom < drawer.bottom, "content vertical padding");
            for (int i = 0; i < 4; i++) {
                RectF tab = HudLayout.tabRect(vw, i);
                inside(tab, vw, "tab " + i);
                if (i > 0) {
                    RectF prev = HudLayout.tabRect(vw, i - 1);
                    check(tab.left > prev.right, "tabs must not overlap");
                }
            }
            for (int i = 0; i < 3; i++) {
                RectF card = HudLayout.wallpaperCard(vw, i);
                inside(card, vw, "wallpaper card " + i);
                if (i > 0) {
                    RectF prev = HudLayout.wallpaperCard(vw, i - 1);
                    check(card.left > prev.right, "wallpaper cards must not overlap");
                }
            }
            inside(HudLayout.applyWallpaper(vw), vw, "apply wallpaper");
            inside(HudLayout.widgetRow(vw, 5), vw, "last widget row");
            inside(HudLayout.dockOrderRow(vw, 5), vw, "last dock order row");
            inside(HudLayout.diagnosticsButton(vw), vw, "diagnostics button");
            for (float height : new float[]{476f, 560f}) {
                RectF modal = HudLayout.modal(vw, height);
                inside(modal, vw, "modal " + height);
                check(Math.abs(modal.centerX() - vw * 0.5f) < 0.01f, "modal horizontal centre");
                check(Math.abs(modal.centerY() - HudLayout.BASE_H * 0.5f) < 0.01f, "modal vertical centre");
            }
            RectF seg = HudLayout.bottomSeg(vw, 34f);
            check(HudLayout.segmentAt(seg, seg.left, 3) == 0, "left segment");
            check(HudLayout.segmentAt(seg, seg.centerX(), 3) == 1, "middle segment");
            check(HudLayout.segmentAt(seg, seg.right, 3) == 2, "right segment");
        }
        System.out.println("HudLayoutTest: PASS (" + sizes.length + " display sizes)");
    }
}
