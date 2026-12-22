package com.vino.car3dwall;

import java.time.OffsetDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.ThreadLocalRandom;
import java.util.function.Supplier;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class Usage {
    private static final long ACTIVE_MS = 30000;
    static final int DOWNLOAD_CLICKS = 9;
    private static final long IDLE_AFTER_MS = 60000;
    private static final long IDLE_MS = 300000;
    static final int OPENS = 0;
    static final int ROTATIONS = 2;
    static final int SETTINGS = 3;
    static final int TYRES = 4;
    static final int UPDATE_CHECKS = 8;
    static final int WALLPAPERS = 1;
    private final Supplier<Map<String, Object>> attributes;
    private long earliest;
    private int failures;
    private boolean force;
    private boolean inFlight;
    private long lastInteractionAt;
    private long lastSuccessAt;
    private boolean launched;
    long millis;
    private Batch pending;
    private NoticeDelta pendingNotice;
    private long retryAt;
    private int seq;
    static final String[] KEYS = {"opens", "wallpapers", "rotations", "settings", "tyres", "notice_impressions", "notice_clicks", "notice_closes", "update_checks", "download_clicks", "image_clicks", "button_clicks"};
    static final int NOTICE_IMPRESSIONS = 5;
    static final int NOTICE_CLICKS = 6;
    static final int NOTICE_CLOSES = 7;
    static final int IMAGE_CLICKS = 10;
    static final int BUTTON_CLICKS = 11;
    static final int[] NOTICE_KEYS = {NOTICE_IMPRESSIONS, NOTICE_CLICKS, NOTICE_CLOSES, IMAGE_CLICKS, BUTTON_CLICKS};
    final ArrayDeque<NoticeDelta> notices = new ArrayDeque<>();
    private final String session = UUID.randomUUID().toString();
    final long[] counts = new long[KEYS.length];
    private long since = -1;

    static final class NoticeDelta {
        final String id;
        final String level;
        final long[] values = new long[Usage.KEYS.length];

        NoticeDelta(String str, String str2) {
            this.id = str;
            this.level = str2;
        }

        long events() {
            long[] jArr = this.values;
            return jArr[Usage.NOTICE_IMPRESSIONS] + jArr[Usage.NOTICE_CLICKS] + jArr[Usage.NOTICE_CLOSES];
        }
    }

    static final class Batch {
        final Map<String, Object> attributes;
        final long[] counts;
        final String id;
        final long seconds;
        final String sentAt;
        final int seq;
        final String session;

        Batch(String str, int i, long j, long[] jArr, Map<String, Object> map) {
            this.id = UUID.randomUUID().toString();
            this.sentAt = OffsetDateTime.now().format(DateTimeFormatter.ISO_OFFSET_DATE_TIME);
            this.attributes = map;
            this.session = str;
            this.seq = i;
            this.seconds = j;
            this.counts = (long[]) jArr.clone();
        }

        private Batch(JSONObject jSONObject) throws JSONException {
            this.session = jSONObject.getString("session");
            this.id = jSONObject.getString("id");
            this.sentAt = jSONObject.getString("sentAt");
            this.seq = jSONObject.getInt("seq");
            this.seconds = jSONObject.getLong("seconds");
            this.counts = new long[Usage.KEYS.length];
            JSONArray jSONArray = jSONObject.getJSONArray("counts");
            int i = Usage.OPENS;
            while (true) {
                long[] jArr = this.counts;
                if (i >= jArr.length) {
                    break;
                }
                jArr[i] = jSONArray.getLong(i);
                i += Usage.WALLPAPERS;
            }
            this.attributes = new HashMap();
            JSONObject jSONObject2 = jSONObject.getJSONObject("fields");
            Iterator<String> itKeys = jSONObject2.keys();
            while (itKeys.hasNext()) {
                String next = itKeys.next();
                this.attributes.put(next, jSONObject2.get(next));
            }
        }

        String checkpoint() {
            JSONArray jSONArray = new JSONArray();
            long[] jArr = this.counts;
            int length = jArr.length;
            for (int i = Usage.OPENS; i < length; i += Usage.WALLPAPERS) {
                jSONArray.put(jArr[i]);
            }
            try {
                return new JSONObject().put("session", this.session).put("id", this.id).put("sentAt", this.sentAt).put("seq", this.seq).put("seconds", this.seconds).put("counts", jSONArray).put("fields", new JSONObject(this.attributes)).toString();
            } catch (JSONException unused) {
                return null;
            }
        }
    }

    String frozen() {
        Batch batch = this.pending;
        if (batch == null) {
            return null;
        }
        return batch.checkpoint();
    }

    /* JADX WARN: Multi-variable type inference failed */
    void restoreFrozen(String str) {
        if (str == null) {
            return;
        }
        try {
            Batch batch = new Batch(new JSONObject(str));
            if (batch.seconds <= this.millis / 1000 && batch.seconds >= 0) {
                NoticeDelta noticeDeltaPeekFirst = batch.attributes.containsKey("notice_id") ? this.notices.peekFirst() : null;
                if (!batch.attributes.containsKey("notice_id") || (noticeDeltaPeekFirst != null && noticeDeltaPeekFirst.id.equals(batch.attributes.get("notice_id")))) {
                    int i = OPENS;
                    while (true) {
                        long[] jArr = this.counts;
                        if (i < jArr.length) {
                            long j = (noticeDeltaPeekFirst == null || !(((i < NOTICE_IMPRESSIONS || i > NOTICE_CLOSES) && i < IMAGE_CLICKS) ? OPENS : true)) ? jArr[i] : noticeDeltaPeekFirst.values[i];
                            if (batch.counts[i] >= 0 && batch.counts[i] <= j) {
                                i += WALLPAPERS;
                            }
                            return;
                        }
                        this.pending = batch;
                        this.pendingNotice = noticeDeltaPeekFirst;
                        return;
                    }
                }
            }
        } catch (JSONException unused) {
        }
    }

    Usage(Supplier<Map<String, Object>> supplier) {
        this.attributes = supplier;
    }

    void start(long j) {
        this.lastInteractionAt = j;
        this.lastSuccessAt = j;
        if (this.pending == null && nonempty()) {
            this.pending = snapshot();
        }
    }

    void accrue(long j) {
        long j2 = this.since;
        if (j2 >= 0) {
            this.millis += j - j2;
            this.since = j;
        }
    }

    boolean visible() {
        return this.since >= 0;
    }

    void visible(long j, boolean z) {
        accrue(j);
        this.since = z ? j : -1L;
        if (z) {
            this.lastInteractionAt = j;
        } else {
            this.force = true;
        }
    }

    boolean interaction(long j) {
        boolean z = j - this.lastInteractionAt >= IDLE_AFTER_MS;
        this.lastInteractionAt = j;
        return z;
    }

    void notice(String str, String str2, int i) {
        NoticeDelta noticeDeltaPeekLast = this.notices.peekLast();
        if (noticeDeltaPeekLast == null || !noticeDeltaPeekLast.id.equals(str) || !noticeDeltaPeekLast.level.equals(str2)) {
            noticeDeltaPeekLast = new NoticeDelta(str, str2);
            this.notices.addLast(noticeDeltaPeekLast);
        }
        long[] jArr = noticeDeltaPeekLast.values;
        jArr[i] = jArr[i] + 1;
        if (i == IMAGE_CLICKS || i == BUTTON_CLICKS) {
            long[] jArr2 = noticeDeltaPeekLast.values;
            jArr2[NOTICE_CLICKS] = jArr2[NOTICE_CLICKS] + 1;
        }
    }

    void event(int i) {
        if (i == 0) {
            if (this.launched) {
                return;
            } else {
                this.launched = true;
            }
        }
        long[] jArr = this.counts;
        jArr[i] = jArr[i] + 1;
    }

    private long events() {
        long jEvents = 0;
        for (int i = OPENS; i < IMAGE_CLICKS; i += WALLPAPERS) {
            jEvents += this.counts[i];
        }
        Iterator<NoticeDelta> it = this.notices.iterator();
        while (it.hasNext()) {
            jEvents += it.next().events();
        }
        return jEvents;
    }

    private boolean nonempty() {
        return this.millis >= 1000 || events() > 0;
    }

    private Batch snapshot() {
        Map<String, Object> map;
        this.pendingNotice = this.notices.peekFirst();
        Map<String, Object> map2 = this.attributes.get();
        if (this.pendingNotice != null) {
            HashMap map3 = new HashMap(map2);
            map3.put("notice_id", this.pendingNotice.id);
            map3.put("notice_level", this.pendingNotice.level);
            map = map3;
        } else {
            map = map2;
        }
        String str = this.session;
        int i = this.seq + WALLPAPERS;
        this.seq = i;
        Batch batch = new Batch(str, i, this.millis / 1000, this.counts, map);
        if (this.pendingNotice != null) {
            int[] iArr = NOTICE_KEYS;
            int length = iArr.length;
            for (int i2 = OPENS; i2 < length; i2 += WALLPAPERS) {
                int i3 = iArr[i2];
                batch.counts[i3] = this.pendingNotice.values[i3];
            }
        }
        return batch;
    }

    long due(long j) {
        accrue(j);
        if (this.inFlight) {
            return Long.MAX_VALUE;
        }
        if (this.pending != null) {
            return this.retryAt;
        }
        long jEvents = events();
        boolean z = j - this.lastInteractionAt >= IDLE_AFTER_MS ? WALLPAPERS : OPENS;
        long j2 = this.counts[NOTICE_IMPRESSIONS];
        Iterator<NoticeDelta> it = this.notices.iterator();
        while (it.hasNext()) {
            j2 += it.next().values[NOTICE_IMPRESSIONS];
        }
        long j3 = this.lastSuccessAt + ((z && jEvents == j2) ? IDLE_MS : ACTIVE_MS);
        long j4 = this.millis;
        if (j4 < 1000 && jEvents == 0) {
            this.force = false;
            if (this.since < 0) {
                return Long.MAX_VALUE;
            }
            return Math.max(j3, (j + 1000) - j4);
        }
        if (this.force) {
            return j;
        }
        if (this.counts[OPENS] > 0 || jEvents >= 20 || this.notices.size() > WALLPAPERS) {
            return this.earliest;
        }
        return Math.max(this.earliest, j3);
    }

    Batch take(long j) {
        if (due(j) > j) {
            return null;
        }
        if (this.pending == null) {
            this.pending = snapshot();
        }
        this.inFlight = true;
        this.force = false;
        return this.pending;
    }

    void complete(long j, boolean z) {
        this.inFlight = false;
        if (!z) {
            int i = this.failures;
            long j2 = i >= SETTINGS ? 297000L : ACTIVE_MS << i;
            this.failures = i + WALLPAPERS;
            this.retryAt = j + Math.min(IDLE_MS, j2 + ThreadLocalRandom.current().nextLong(3001L));
            return;
        }
        this.millis -= this.pending.seconds * 1000;
        int i2 = OPENS;
        while (true) {
            long[] jArr = this.counts;
            if (i2 >= jArr.length) {
                break;
            }
            boolean z2 = ((i2 < NOTICE_IMPRESSIONS || i2 > NOTICE_CLOSES) && i2 < IMAGE_CLICKS) ? OPENS : WALLPAPERS;
            NoticeDelta noticeDelta = this.pendingNotice;
            if (noticeDelta == null || !z2) {
                jArr[i2] = jArr[i2] - this.pending.counts[i2];
            } else {
                long[] jArr2 = noticeDelta.values;
                jArr2[i2] = jArr2[i2] - this.pending.counts[i2];
            }
            i2 += WALLPAPERS;
        }
        NoticeDelta noticeDelta2 = this.pendingNotice;
        if (noticeDelta2 != null) {
            if (noticeDelta2.events() == 0) {
                this.notices.removeFirst();
            }
            this.pendingNotice = null;
        }
        this.pending = null;
        this.failures = OPENS;
        this.earliest = 5000 + j;
        this.lastSuccessAt = j;
        if (this.since < 0) {
            this.force = true;
        }
    }
}
