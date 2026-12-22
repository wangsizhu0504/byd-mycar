package com.vino.car3dwall;

/**
 * Adaptive scene-resolution budget.
 *
 * <p>Semantics restored from the shipped 0.1.6 bytecode. The original uses a
 * capped scene-resolution ladder and steps down while motion frames exceed the
 * budget. The rebuilt version keeps the same API and state machine, but lowers
 * balanced-mode pixel targets so 1080p-class head units do not supersample the
 * 3D scene while idle, and adapts one step sooner under sustained frame drops.
 */
final class MotionQuality {
    /** Balanced-mode idle target; around 1688x950 at 1080p instead of 2160x1215. */
    private static final double BALANCED_IDLE_PIXELS = 1_600_000.0d;
    /** Balanced-mode moving ladder relative to the balanced idle scale. */
    private static final double BALANCED_MOVE_SCALE = 0.84d;
    private static final double BALANCED_DEEP_SCALE = 0.69d;
    private static final double BALANCED_LOW_SCALE = 0.61d;
    /** Panel backdrop targets, capped relative to the GPU texture limit. */
    private static final double PANEL_PIXELS = 1_300_000.0d;
    private static final double PANEL_LOW_PIXELS = 1_000_000.0d;
    /** HD mode stays supersampled, with the shipped 4.19M-pixel ceiling. */
    private static final double HD_PIXELS = 4_194_304.0d;

    private final int[] widths = new int[4];
    private final int[] heights = new int[4];
    private final int[] panelW = new int[2];
    private final int[] panelH = new int[2];
    private int fast;
    private int slow;
    private int level;
    private boolean moving;
    private boolean panel;
    boolean hd;

    MotionQuality() {
    }

    void configure(int width, int height, int maxTextureW, int maxTextureH, boolean hd) {
        this.hd = hd;
        double w = width;
        double h = height;
        double fit = Math.min(maxTextureW / w, maxTextureH / h);
        double relative = Math.sqrt(BALANCED_IDLE_PIXELS / (w * h));
        double balanced = Math.min(fit, Math.min(1.0d, relative));
        if (hd) {
            double scale = Math.min(fit, Math.min(1.5d, Math.sqrt(HD_PIXELS / (w * h))));
            int w1 = Math.max(1, (int) (w * scale));
            int h1 = Math.max(1, (int) (scale * h));
            widths[1] = w1;
            widths[0] = w1;
            heights[1] = h1;
            heights[0] = h1;
            size(2, width, height, balanced);
            widths[2] = Math.min(widths[2], widths[0]);
            heights[2] = Math.min(heights[2], heights[0]);
        } else {
            size(0, width, height, balanced);
            size(1, width, height, Math.min(fit, balanced * BALANCED_MOVE_SCALE));
            size(2, width, height, Math.min(fit, balanced * BALANCED_DEEP_SCALE));
            size(3, width, height, Math.min(fit, balanced * BALANCED_LOW_SCALE));
        }
        double panelScale = Math.min(0.85d, Math.sqrt(PANEL_PIXELS / (w * h)));
        for (int i = 0; i < 2; i++) {
            double scale = i == 0 ? panelScale : Math.min(panelScale, Math.sqrt(PANEL_LOW_PIXELS / (w * h)));
            panelW[i] = Math.min(widths[0], Math.max(1, (int) Math.round(w * scale)));
            panelH[i] = Math.min(heights[0], Math.max(1, (int) Math.round(scale * h)));
        }
        begin(false);
    }

    private void size(int index, int width, int height, double scale) {
        widths[index] = Math.max(1, (int) Math.round(width * scale));
        heights[index] = Math.max(1, (int) Math.round(height * scale));
    }

    int maxWidth() {
        return widths[0];
    }

    int maxHeight() {
        return heights[0];
    }

    int width() {
        if (panel) {
            return panelW[level];
        }
        return widths[moving ? level + 1 : 0];
    }

    int height() {
        if (panel) {
            return panelH[level];
        }
        return heights[moving ? level + 1 : 0];
    }

    int level() {
        return level;
    }

    boolean compact(boolean exposed) {
        return moving && (panel || !hd) && !exposed;
    }

    int samples() {
        return (!moving || (!panel && hd)) ? 14 : 7;
    }

    void begin(boolean moving) {
        begin(moving, false);
    }

    void begin(boolean moving, boolean panel) {
        boolean active = moving || panel;
        this.moving = active;
        if (!active || this.panel != panel) {
            fast = 0;
            slow = 0;
            level = 0;
        }
        this.panel = panel;
    }

    int presented(long frameMs) {
        if (!moving) {
            return 0;
        }
        if (frameMs > 34) {
            fast = 0;
            if (level < ((panel || hd) ? 1 : 2)) {
                slow++;
                if (slow >= 3) {
                    level++;
                    slow = 0;
                    return 1;
                }
            }
        } else if (frameMs <= 22) {
            slow = 0;
            if (level > 0) {
                fast++;
                if (fast >= 18) {
                    level--;
                    fast = 0;
                    return -1;
                }
            }
        } else {
            fast = 0;
            slow = 0;
        }
        return 0;
    }
}
