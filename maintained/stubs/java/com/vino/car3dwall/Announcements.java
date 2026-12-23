package com.vino.car3dwall;

import android.graphics.Bitmap;
import android.graphics.RectF;
import android.view.MotionEvent;

/** Compile-time stub. */
final class Announcements {
    static final int WIDTH = 528;
    static final RectF IMAGE = new RectF(28f, 78f, 500f, 270f);
    static final RectF CLOSE = new RectF(458f, 8f, 520f, 70f);
    volatile Notice active;
    Bitmap image;
    float scroll;
    float maxScroll;

    int height() {
        return 0;
    }

    float scale(int w, int h, boolean viewer) {
        return 1f;
    }

    float top(int w, int h, boolean viewer) {
        return 0f;
    }

    void touch(MotionEvent e, int w, int h, boolean viewer) {
    }

    void presented(Notice notice) {
    }

    boolean back() {
        return false;
    }
}
