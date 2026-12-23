package com.kriszu.desktop;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

import org.junit.Test;

/** Unit tests for the adaptive-resolution state machine. */
public final class MotionQualityTest {
    @Test
    public void adaptiveResolutionKeepsQualityAndRecovers() {
        MotionQuality budget = new MotionQuality();
        budget.configure(1920, 1080, 8192, 8192, false);
        int idleW = budget.width();
        int idleH = budget.height();
        assertTrue("1080p balanced idle width: " + idleW, idleW >= 1600 && idleW <= 1750);
        assertTrue("1080p balanced idle height: " + idleH, idleH >= 900 && idleH <= 980);
        assertEquals(idleW, budget.maxWidth());
        assertEquals(idleH, budget.maxHeight());

        budget.begin(true);
        int moveW = budget.width();
        int moveH = budget.height();
        assertTrue(moveW < idleW && moveH < idleH);
        assertTrue(moveW >= 1300 && moveH >= 700);

        assertEquals(0, budget.presented(30));
        assertEquals(0, budget.presented(35));
        assertEquals(0, budget.presented(35));
        assertEquals(0, budget.level());
        assertEquals(1, budget.presented(35));
        assertEquals(1, budget.level());
        for (int i = 0; i < 17; i++) {
            assertEquals(0, budget.presented(20));
            assertEquals(1, budget.level());
        }
        assertEquals(-1, budget.presented(20));
        assertEquals(0, budget.level());

        MotionQuality hd = new MotionQuality();
        hd.configure(1920, 1080, 8192, 8192, true);
        assertTrue(hd.width() > 1920 && hd.height() > 1080);
        assertTrue(hd.width() <= 2730 && hd.height() <= 1536);

        MotionQuality panel = new MotionQuality();
        panel.configure(1920, 1080, 8192, 8192, false);
        panel.begin(false, true);
        assertTrue(panel.compact(false));
        assertTrue(panel.width() < idleW && panel.height() < idleH);

        MotionQuality small = new MotionQuality();
        small.configure(1280, 720, 8192, 8192, false);
        assertEquals(1280, small.width());
        assertEquals(720, small.height());
    }
}
