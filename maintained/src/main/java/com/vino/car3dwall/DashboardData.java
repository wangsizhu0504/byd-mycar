package com.vino.car3dwall;

/**
 * Dashboard telemetry shown on the home HUD.
 *
 * <p>The current build intentionally uses mock values so the full product
 * layout can be reviewed before the vehicle service exposes speed, gear,
 * range and state-of-charge. Replace {@link #CURRENT} with a live provider
 * once those fields are available; the HUD only reads this immutable model.
 */
final class DashboardData {
    static final DashboardData CURRENT = new DashboardData(
            0f, true, "P",
            132, 96,
            504, 36,
            636,
            7, 60, 96,
            6, "晴");

    final float speedKmh;
    final boolean ready;
    final String gear;
    final int rangeKm;
    final int rangePercent;
    final int secondaryRangeKm;
    final int secondaryRangePercent;
    final int totalRangeKm;
    final int latencyMs;
    final int fps;
    final int socPercent;
    final int outsideTemp;
    final String weather;

    private DashboardData(float speedKmh, boolean ready, String gear,
                          int rangeKm, int rangePercent,
                          int secondaryRangeKm, int secondaryRangePercent,
                          int totalRangeKm, int latencyMs, int fps, int socPercent,
                          int outsideTemp, String weather) {
        this.speedKmh = speedKmh;
        this.ready = ready;
        this.gear = gear;
        this.rangeKm = rangeKm;
        this.rangePercent = rangePercent;
        this.secondaryRangeKm = secondaryRangeKm;
        this.secondaryRangePercent = secondaryRangePercent;
        this.totalRangeKm = totalRangeKm;
        this.latencyMs = latencyMs;
        this.fps = fps;
        this.socPercent = socPercent;
        this.outsideTemp = outsideTemp;
        this.weather = weather;
    }
}
