package com.vino.car3dwall;

/** Dependency-free assertions for the migrated adaptive-resolution state machine. */
public final class MotionQualityTest {
    private static void check(boolean condition, String message) {
        if (!condition) {
            throw new AssertionError(message);
        }
    }

    public static void main(String[] args) {
        MotionQuality budget = new MotionQuality();

        budget.configure(1920, 1080, 8192, 8192, false);
        int idleW = budget.width();
        int idleH = budget.height();
        check(idleW >= 1600 && idleW <= 1750, "1080p balanced idle width: " + idleW);
        check(idleH >= 900 && idleH <= 980, "1080p balanced idle height: " + idleH);
        check(budget.maxWidth() == idleW && budget.maxHeight() == idleH, "max dimensions must match idle");

        budget.begin(true);
        int moveW = budget.width();
        int moveH = budget.height();
        check(moveW < idleW && moveH < idleH, "motion must step down from idle");
        check(moveW >= 1300 && moveH >= 700, "motion must remain sharp enough: " + moveW + "x" + moveH);

        // Sustained over-budget frames step down after three samples; steady jitter resets counters.
        check(budget.presented(30) == 0, "30ms must be treated as in-budget in this model");
        check(budget.presented(35) == 0 && budget.presented(35) == 0 && budget.level() == 0,
                "must not step down before three slow samples");
        check(budget.presented(35) == 1 && budget.level() == 1, "third slow sample must step down");
        check(budget.level() == 1, "level must advance by one");
        for (int i = 0; i < 17; i++) {
            check(budget.presented(20) == 0 && budget.level() == 1, "must wait for recovery window");
        }
        check(budget.presented(20) == -1 && budget.level() == 0, "18th fast sample must recover");

        MotionQuality hd = new MotionQuality();
        hd.configure(1920, 1080, 8192, 8192, true);
        check(hd.width() > 1920 && hd.height() > 1080, "HD mode must keep supersampling");
        check(hd.width() <= 2730 && hd.height() <= 1536, "HD mode must respect pixel ceiling");

        MotionQuality panel = new MotionQuality();
        panel.configure(1920, 1080, 8192, 8192, false);
        panel.begin(false, true);
        check(panel.compact(false), "balanced panel should use compact mesh path");
        check(panel.width() < idleW && panel.height() < idleH, "panel backdrop must be capped below idle");

        MotionQuality small = new MotionQuality();
        small.configure(1280, 720, 8192, 8192, false);
        check(small.width() == 1280 && small.height() == 720,
                "720p balanced idle must stay at native pixel count without supersampling");

        System.out.println("MotionQualityTest: PASS");
        System.out.println("1080p balanced idle=" + idleW + "x" + idleH + ", moving=" + moveW + "x" + moveH
                + ", panel=" + panel.width() + "x" + panel.height());
    }
}
