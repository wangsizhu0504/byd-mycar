package com.kriszu.desktop;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

import org.junit.Test;

public final class DashboardDataTest {
    @Test
    public void mockDashboardMatchesProductSpec() {
        DashboardData data = DashboardData.CURRENT;
        assertEquals(0f, data.speedKmh, 0.001f);
        assertTrue(data.ready);
        assertEquals("P", data.gear);
        assertEquals(132, data.rangeKm);
        assertEquals(96, data.rangePercent);
        assertEquals(504, data.secondaryRangeKm);
        assertEquals(36, data.secondaryRangePercent);
        assertEquals(636, data.totalRangeKm);
        assertEquals(7, data.latencyMs);
        assertEquals(60, data.fps);
        assertEquals(96, data.socPercent);
        assertEquals(6, data.outsideTemp);
        assertEquals("晴", data.weather);
    }
}
