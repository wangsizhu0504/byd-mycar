package com.vino.car3dwall;

import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import java.io.IOException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;
import java.util.function.Consumer;
import org.json.JSONException;

/* JADX INFO: loaded from: classes.dex */
final class Reports {
    static final String WEBSITE = "https://github.com/wangsizhu0504/byd-mycar";
    DriveApi api;
    private final Context context;
    private final Desk desk;
    private final DriveLog log;
    final Announcements notices;
    private final Runnable redraw;
    private UploadConfirmation.Selection selection;
    private int serial;
    private DriveApi.Update update;
    final UsageReporter usage;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ExecutorService network = Executors.newSingleThreadExecutor(new ThreadFactory() { // from class: com.vino.car3dwall.Reports$$ExternalSyntheticLambda3
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return Reports.lambda$new$0(runnable);
        }
    });
    private Consumer<Runnable> beforeArchive = new Consumer() { // from class: com.vino.car3dwall.Reports$$ExternalSyntheticLambda4
        @Override // java.util.function.Consumer
        public final void accept(Object obj) {
            ((Runnable) obj).run();
        }
    };
    volatile Page page = Page.NONE;
    String detail = "";

    enum Page {
        NONE,
        PACKING,
        CONFIRM,
        UPLOADING,
        SENT,
        FAILED,
        CHECKING,
        LATEST,
        UPDATE,
        CHECK_FAILED,
        OPEN_FAILED
    }

    static /* synthetic */ Thread lambda$new$0(Runnable runnable) {
        return new Thread(runnable, "DriveNetwork");
    }

    Reports(Context context, Desk desk, DriveLog driveLog, Runnable runnable) {
        this.context = context;
        this.desk = desk;
        this.log = driveLog;
        this.redraw = runnable;
        this.api = new DriveApi(context.getPackageName());
        this.usage = new UsageReporter(context, context.getSharedPreferences("usageV1", 0), this, desk);
        this.notices = new Announcements(context, this, desk, runnable);
    }

    void viewerStarted() {
        if (this.desk.agreed) {
            this.usage.event(0);
        }
    }

    void visible(boolean z, int i) {
        this.usage.visible(z, i);
        if (z && this.desk.agreed && this.desk.onlineEnabled) {
            this.notices.start();
        }
    }

    void interaction() {
        this.usage.interaction();
    }

    void settings() {
        this.usage.event(3);
    }

    void tyres() {
        this.usage.event(4);
    }

    void rotation() {
        this.usage.event(2);
    }

    private void show(Page page, String str) {
        synchronized (this.desk) {
            this.detail = str;
            this.page = page;
            this.desk.revision++;
        }
        this.redraw.run();
    }

    void dismiss() {
        synchronized (this.desk) {
            this.serial++;
            invalidateSelection();
            this.page = Page.NONE;
            this.update = null;
            this.detail = "";
            this.desk.revision++;
        }
    }

    void beforeArchive(Consumer<Runnable> consumer) {
        synchronized (this.desk) {
            this.beforeArchive = consumer;
        }
    }

    Journal.Archive preparedArchive() {
        UploadConfirmation.Selection selection = this.selection;
        if (selection == null) {
            return null;
        }
        return selection.archive();
    }

    UploadConfirmation prompt() {
        UploadConfirmation.Selection selection;
        if (this.page != Page.CONFIRM || (selection = this.selection) == null) {
            return null;
        }
        return selection.prompt();
    }

    static boolean awaitingUpload(Page page) {
        return page == Page.PACKING || page == Page.CONFIRM;
    }

    private void invalidateSelection() {
        UploadConfirmation.Selection selection = this.selection;
        if (selection != null) {
            selection.invalidate();
        }
        this.selection = null;
    }

    void prepare() {
        synchronized (this.desk) {
            if (this.desk.agreed && this.desk.diagnostics && this.page == Page.NONE) {
                prepareSelection();
            }
        }
    }

    private void prepareSelection() {
        final int i = this.serial + 1;
        this.serial = i;
        invalidateSelection();
        final UploadConfirmation.Selection selection = new UploadConfirmation.Selection(false);
        this.selection = selection;
        show(Page.PACKING, "");
        this.beforeArchive.accept(new Runnable() { // from class: com.vino.car3dwall.Reports$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m35lambda$prepareSelection$4$comvinocar3dwallReports(i, selection);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$prepareSelection$4$com-vino-car3dwall-Reports, reason: not valid java name */
    /* synthetic */ void m35lambda$prepareSelection$4$comvinocar3dwallReports(final int i, final UploadConfirmation.Selection selection) {
        this.main.post(new Runnable() { // from class: com.vino.car3dwall.Reports$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m34lambda$prepareSelection$3$comvinocar3dwallReports(i, selection);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$prepareSelection$3$com-vino-car3dwall-Reports, reason: not valid java name */
    /* synthetic */ void m34lambda$prepareSelection$3$comvinocar3dwallReports(final int i, final UploadConfirmation.Selection selection) {
        synchronized (this.desk) {
            if (this.serial == i && this.selection == selection && this.page == Page.PACKING) {
                this.log.prepare(new Consumer() { // from class: com.vino.car3dwall.Reports$$ExternalSyntheticLambda8
                    @Override // java.util.function.Consumer
                    public final void accept(Object obj) {
                        this.f$0.m33lambda$prepareSelection$2$comvinocar3dwallReports(i, selection, (Journal.Archive) obj);
                    }
                });
            }
        }
    }

    /* JADX INFO: renamed from: lambda$prepareSelection$2$com-vino-car3dwall-Reports, reason: not valid java name */
    /* synthetic */ void m33lambda$prepareSelection$2$comvinocar3dwallReports(final int i, final UploadConfirmation.Selection selection, final Journal.Archive archive) {
        this.main.post(new Runnable() { // from class: com.vino.car3dwall.Reports$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m32lambda$prepareSelection$1$comvinocar3dwallReports(i, selection, archive);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$prepareSelection$1$com-vino-car3dwall-Reports, reason: not valid java name */
    /* synthetic */ void m32lambda$prepareSelection$1$comvinocar3dwallReports(int i, UploadConfirmation.Selection selection, Journal.Archive archive) {
        synchronized (this.desk) {
            if (this.serial == i && this.selection == selection && this.page == Page.PACKING) {
                if (selection.prepared(archive)) {
                    show(Page.CONFIRM, "");
                } else {
                    show(Page.FAILED, "未能生成日志");
                }
            }
        }
    }

    void confirmUpload(UploadConfirmation uploadConfirmation, long j) {
        UploadConfirmation.Selection selection;
        synchronized (this.desk) {
            if (this.desk.agreed && this.desk.diagnostics && this.page == Page.CONFIRM && (selection = this.selection) != null) {
                Journal.Archive archiveTake = selection.take(uploadConfirmation, j);
                if (archiveTake != null) {
                    upload(archiveTake);
                }
            }
        }
    }

    private void upload(final Journal.Archive archive) {
        final int i = this.serial + 1;
        this.serial = i;
        show(Page.UPLOADING, "");
        this.network.execute(new Runnable() { // from class: com.vino.car3dwall.Reports$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m38lambda$upload$8$comvinocar3dwallReports(archive, i);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$upload$8$com-vino-car3dwall-Reports, reason: not valid java name */
    /* synthetic */ void m38lambda$upload$8$comvinocar3dwallReports(Journal.Archive archive, final int i) {
        try {
            final SharedPreferences sharedPreferences = this.context.getSharedPreferences("driveReceiptsV1", 0);
            final String strUploadOnce = this.api.uploadOnce(archive, sharedPreferences.getString("archive", null), new Consumer() { // from class: com.vino.car3dwall.Reports$$ExternalSyntheticLambda5
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    sharedPreferences.edit().putString("archive", (String) obj).commit();
                }
            });
            this.main.post(new Runnable() { // from class: com.vino.car3dwall.Reports$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m36lambda$upload$6$comvinocar3dwallReports(i, strUploadOnce);
                }
            });
        } catch (IOException | JSONException e) {
            this.log.error("network", "logs_failed", e);
            this.main.post(new Runnable() { // from class: com.vino.car3dwall.Reports$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m37lambda$upload$7$comvinocar3dwallReports(i);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$upload$6$com-vino-car3dwall-Reports, reason: not valid java name */
    /* synthetic */ void m36lambda$upload$6$comvinocar3dwallReports(int i, String str) {
        synchronized (this.desk) {
            if (this.serial == i) {
                show(Page.SENT, str);
            }
        }
    }

    /* JADX INFO: renamed from: lambda$upload$7$com-vino-car3dwall-Reports, reason: not valid java name */
    /* synthetic */ void m37lambda$upload$7$comvinocar3dwallReports(int i) {
        synchronized (this.desk) {
            if (this.serial == i) {
                show(Page.FAILED, "上传失败，请稍后重试");
            }
        }
    }

    void check() {
        this.usage.event(8);
        final int i = this.serial + 1;
        this.serial = i;
        show(Page.CHECKING, "");
        this.network.execute(new Runnable() { // from class: com.vino.car3dwall.Reports$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m30lambda$check$11$comvinocar3dwallReports(i);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$check$11$com-vino-car3dwall-Reports, reason: not valid java name */
    /* synthetic */ void m30lambda$check$11$comvinocar3dwallReports(final int i) {
        try {
            final DriveApi.Update updateCheck = this.api.check(this.desk.edition);
            this.main.post(new Runnable() { // from class: com.vino.car3dwall.Reports$$ExternalSyntheticLambda11
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m31lambda$check$9$comvinocar3dwallReports(i, updateCheck);
                }
            });
        } catch (IOException | JSONException e) {
            this.log.error("network", "update_failed", e);
            this.main.post(new Runnable() { // from class: com.vino.car3dwall.Reports$$ExternalSyntheticLambda12
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m29lambda$check$10$comvinocar3dwallReports(i);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$check$9$com-vino-car3dwall-Reports, reason: not valid java name */
    /* synthetic */ void m31lambda$check$9$comvinocar3dwallReports(int i, DriveApi.Update update) {
        if (this.serial != i) {
            return;
        }
        this.update = update;
        if (update == null) {
            show(Page.LATEST, "0.2.0");
        } else {
            show(Page.UPDATE, update.version);
        }
    }

    /* JADX INFO: renamed from: lambda$check$10$com-vino-car3dwall-Reports, reason: not valid java name */
    /* synthetic */ void m29lambda$check$10$comvinocar3dwallReports(int i) {
        if (this.serial == i) {
            show(Page.CHECK_FAILED, "暂时无法检查更新");
        }
    }

    boolean openLink(String str) {
        try {
            this.context.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)).addCategory("android.intent.category.BROWSABLE").addFlags(268435456));
            return true;
        } catch (ActivityNotFoundException | SecurityException unused) {
            return false;
        }
    }

    void action() {
        int iOrdinal = this.page.ordinal();
        if (iOrdinal == 1 || iOrdinal == 2) {
            return;
        }
        if (iOrdinal == 5) {
            synchronized (this.desk) {
                if (this.desk.agreed && this.desk.diagnostics && this.page == Page.FAILED) {
                    prepareSelection();
                }
            }
            return;
        }
        if (iOrdinal != 8) {
            if (iOrdinal == 9) {
                check();
                return;
            } else {
                dismiss();
                return;
            }
        }
        this.usage.event(9);
        if (openLink(this.update.url)) {
            dismiss();
        } else {
            show(Page.OPEN_FAILED, "无法打开下载页面");
        }
    }
}
