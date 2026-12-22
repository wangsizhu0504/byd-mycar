package com.vino.car3dwall;

import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.RectF;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.view.MotionEvent;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.time.LocalDate;
import java.util.Collections;
import java.util.HashSet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class Announcements {
    static final int WIDTH = 528;
    volatile Notice active;
    private final Context context;
    private String day;
    private final Desk desk;
    private float downX;
    private float downY;
    Bitmap image;
    float maxScroll;
    private final SharedPreferences prefs;
    private boolean pressed;
    private boolean recorded;
    private final Runnable redraw;
    private final Reports reports;
    float scroll;
    private float startScroll;
    static final RectF IMAGE = new RectF(28.0f, 78.0f, 500.0f, 270.0f);
    static final RectF CLOSE = new RectF(458.0f, 8.0f, 520.0f, 70.0f);
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ExecutorService worker = Executors.newSingleThreadExecutor(new ThreadFactory() { // from class: com.vino.car3dwall.Announcements$$ExternalSyntheticLambda3
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return Announcements.lambda$new$0(runnable);
        }
    });

    static /* synthetic */ Thread lambda$new$0(Runnable runnable) {
        return new Thread(runnable, "DriveNotice");
    }

    Announcements(Context context, Reports reports, Desk desk, Runnable runnable) {
        this.context = context;
        this.reports = reports;
        this.desk = desk;
        this.redraw = runnable;
        this.prefs = context.getSharedPreferences("driveNotice", 0);
    }

    void start() {
        final String string = LocalDate.now().toString();
        if (string.equals(this.day)) {
            return;
        }
        this.day = string;
        clear();
        if (string.equals(this.prefs.getString("day", "")) && this.prefs.getInt("build", 0) == 25) {
            String string2 = this.prefs.getString("pending", null);
            if (string2 != null) {
                try {
                    display(new JSONObject(string2));
                    return;
                } catch (JSONException unused) {
                    return;
                }
            }
            return;
        }
        this.prefs.edit().putString("day", string).putInt("build", 25).remove("pending").apply();
        this.worker.execute(new Runnable() { // from class: com.vino.car3dwall.Announcements$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m5lambda$start$2$comvinocar3dwallAnnouncements(string);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$start$2$com-vino-car3dwall-Announcements, reason: not valid java name */
    /* synthetic */ void m5lambda$start$2$comvinocar3dwallAnnouncements(final String str) {
        try {
            final JSONObject jSONObjectNotice = this.reports.api.notice(this.desk.edition);
            if (jSONObjectNotice != null) {
                this.main.post(new Runnable() { // from class: com.vino.car3dwall.Announcements$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m4lambda$start$1$comvinocar3dwallAnnouncements(str, jSONObjectNotice);
                    }
                });
            }
        } catch (IOException | RuntimeException | JSONException unused) {
        }
    }

    /* JADX INFO: renamed from: lambda$start$1$com-vino-car3dwall-Announcements, reason: not valid java name */
    /* synthetic */ void m4lambda$start$1$comvinocar3dwallAnnouncements(String str, JSONObject jSONObject) {
        if (str.equals(this.day)) {
            display(jSONObject);
        }
    }

    private void display(JSONObject jSONObject) {
        final Notice notice = Notice.parse(jSONObject);
        if (notice == null || !notice.shouldShow(this.prefs.getStringSet("seen", Collections.emptySet()))) {
            return;
        }
        this.prefs.edit().putString("pending", jSONObject.toString()).apply();
        synchronized (this.desk) {
            this.active = notice;
            this.desk.revision++;
        }
        this.redraw.run();
        if (notice.image == null) {
            return;
        }
        this.worker.execute(new Runnable() { // from class: com.vino.car3dwall.Announcements$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m2lambda$display$4$comvinocar3dwallAnnouncements(notice);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$display$4$com-vino-car3dwall-Announcements, reason: not valid java name */
    /* synthetic */ void m2lambda$display$4$comvinocar3dwallAnnouncements(final Notice notice) {
        try {
            final Bitmap bitmapDownload = download(notice.image);
            if (bitmapDownload != null) {
                this.main.post(new Runnable() { // from class: com.vino.car3dwall.Announcements$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m1lambda$display$3$comvinocar3dwallAnnouncements(notice, bitmapDownload);
                    }
                });
            }
        } catch (IOException | RuntimeException unused) {
        }
    }

    /* JADX INFO: renamed from: lambda$display$3$com-vino-car3dwall-Announcements, reason: not valid java name */
    /* synthetic */ void m1lambda$display$3$comvinocar3dwallAnnouncements(Notice notice, Bitmap bitmap) {
        if (this.active != notice) {
            bitmap.recycle();
            return;
        }
        synchronized (this.desk) {
            this.image = bitmap;
            this.desk.revision++;
        }
        this.redraw.run();
    }

    private static Bitmap download(String str) throws IOException {
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
        httpURLConnection.setInstanceFollowRedirects(false);
        httpURLConnection.setConnectTimeout(3000);
        httpURLConnection.setReadTimeout(3000);
        try {
            if (httpURLConnection.getResponseCode() != 200) {
                httpURLConnection.disconnect();
                return null;
            }
            InputStream inputStream = httpURLConnection.getInputStream();
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[8192];
                while (true) {
                    int i = inputStream.read(bArr);
                    if (i == -1) {
                        byte[] byteArray = byteArrayOutputStream.toByteArray();
                        BitmapFactory.Options options = new BitmapFactory.Options();
                        options.inJustDecodeBounds = true;
                        BitmapFactory.decodeByteArray(byteArray, 0, byteArray.length, options);
                        options.inJustDecodeBounds = false;
                        options.inSampleSize = 1;
                        while (true) {
                            if (options.outWidth / options.inSampleSize <= 1400 && options.outHeight / options.inSampleSize <= 1000) {
                                break;
                            }
                            options.inSampleSize *= 2;
                        }
                        Bitmap bitmapDecodeByteArray = BitmapFactory.decodeByteArray(byteArray, 0, byteArray.length, options);
                        if (inputStream != null) {
                            inputStream.close();
                        }
                        httpURLConnection.disconnect();
                        return bitmapDecodeByteArray;
                    }
                    if (byteArrayOutputStream.size() + i > 4194304) {
                        if (inputStream != null) {
                            inputStream.close();
                        }
                        httpURLConnection.disconnect();
                        return null;
                    }
                    byteArrayOutputStream.write(bArr, 0, i);
                    httpURLConnection.disconnect();
                    throw th;
                }
            } catch (Throwable th) {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Throwable th3) {
            httpURLConnection.disconnect();
            throw th3;
        }
    }

    void presented(final Notice notice) {
        this.main.post(new Runnable() { // from class: com.vino.car3dwall.Announcements$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m3lambda$presented$5$comvinocar3dwallAnnouncements(notice);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: record, reason: merged with bridge method [inline-methods] */
    public void m3lambda$presented$5$comvinocar3dwallAnnouncements(Notice notice) {
        if (this.active != notice || this.recorded) {
            return;
        }
        this.recorded = true;
        this.reports.usage.notice(notice, 5);
        if (this.active.forced) {
            return;
        }
        SharedPreferences.Editor editorRemove = this.prefs.edit().remove("pending");
        if (this.active.once) {
            HashSet hashSet = new HashSet(this.prefs.getStringSet("seen", Collections.emptySet()));
            hashSet.add(this.active.id);
            editorRemove.putStringSet("seen", hashSet);
        }
        editorRemove.apply();
    }

    private void clear() {
        synchronized (this.desk) {
            Bitmap bitmap = this.image;
            if (bitmap != null) {
                bitmap.recycle();
            }
            this.image = null;
            this.active = null;
            this.maxScroll = 0.0f;
            this.scroll = 0.0f;
            this.recorded = false;
            this.pressed = false;
            this.desk.revision++;
        }
        this.redraw.run();
    }

    boolean back() {
        if (this.active == null) {
            return false;
        }
        if (!this.recorded || this.active.forced) {
            return true;
        }
        this.reports.usage.notice(this.active, 7);
        clear();
        return true;
    }

    int height() {
        return (this.image == null ? 184 : 420) + (this.active.label == null ? 0 : 68);
    }

    float scale(int i, int i2, boolean z) {
        float f = i2;
        return Math.min(Math.min(i * 0.9f, 0.91f * f) / 528.0f, (f * ((z || i < i2) ? 0.78f : 0.47f)) / height());
    }

    float top(int i, int i2, boolean z) {
        return (i2 * ((z || i < i2) ? 0.5f : 0.385f)) - ((height() * scale(i, i2, z)) * 0.5f);
    }

    void touch(MotionEvent motionEvent, int i, int i2, boolean z) {
        String str;
        if (this.recorded) {
            float fScale = scale(i, i2, z);
            float x = ((motionEvent.getX() - (i * 0.5f)) / fScale) + 264.0f;
            float y = (motionEvent.getY() - top(i, i2, z)) / fScale;
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.downX = x;
                this.downY = y;
                this.startScroll = this.scroll;
                this.pressed = true;
                return;
            }
            if (actionMasked != 1) {
                if (actionMasked != 2) {
                    if (actionMasked == 3 || actionMasked == 5) {
                        this.pressed = false;
                        return;
                    }
                    return;
                }
                if (this.pressed) {
                    float f = this.maxScroll;
                    if (f > 0.0f) {
                        this.scroll = Math.max(0.0f, Math.min(f, (this.startScroll + this.downY) - y));
                        this.desk.revision++;
                        this.redraw.run();
                        return;
                    }
                    return;
                }
                return;
            }
            if (!this.pressed || Math.hypot(x - this.downX, y - this.downY) > 12.0d) {
                return;
            }
            this.pressed = false;
            if (CLOSE.contains(x, y)) {
                back();
                return;
            }
            if (this.active.label == null || x < 28.0f || x > 500.0f || y < height() - 74 || y > height() - 22) {
                str = (this.image == null || !IMAGE.contains(x, y)) ? null : this.active.imageLink;
            } else {
                str = this.active.link;
            }
            if (str != null) {
                this.reports.usage.notice(this.active, (!IMAGE.contains(x, y) || this.image == null) ? 11 : 10);
                try {
                    this.context.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)).addCategory("android.intent.category.BROWSABLE").addFlags(268435456));
                    if (this.active.forced) {
                        return;
                    }
                    clear();
                } catch (ActivityNotFoundException | SecurityException unused) {
                }
            }
        }
    }
}
