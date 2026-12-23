package com.vino.car3dwall;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Build;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.widget.FrameLayout;
import android.widget.Toast;
import com.vino.car3dwall.RenderSlot.Host;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class Viewer extends Activity implements SurfaceHolder.Callback2 {
    private RenderSlot.Host host;
    private RenderSlot slot;

    @Override // android.view.SurfaceHolder.Callback
    public void surfaceCreated(SurfaceHolder surfaceHolder) {
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        RenderSlot renderSlot = RenderSlot.get(this);
        this.slot = renderSlot;
        Objects.requireNonNull(renderSlot);
        this.host = renderSlot.new Host(1);
        FrameLayout frameLayout = new FrameLayout(this);
        SurfaceView surfaceView = new SurfaceView(this);
        surfaceView.getHolder().addCallback(this);
        surfaceView.setOnTouchListener(new View.OnTouchListener() { // from class: com.vino.car3dwall.Viewer$$ExternalSyntheticLambda1
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return this.f$0.m54lambda$onCreate$0$comvinocar3dwallViewer(view, motionEvent);
            }
        });
        frameLayout.addView(surfaceView);
        setContentView(frameLayout);
        immersive();
        this.slot.desk.reports.viewerStarted();
    }

    /* JADX INFO: renamed from: lambda$onCreate$0$com-vino-car3dwall-Viewer, reason: not valid java name */
    /* synthetic */ boolean m54lambda$onCreate$0$comvinocar3dwallViewer(View view, MotionEvent motionEvent) {
        this.host.touch(motionEvent);
        return true;
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.slot.desk.agreed && this.slot.closePanel()) {
            return;
        }
        super.onBackPressed();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void choose() {
        Intent intent = new Intent("android.service.wallpaper.CHANGE_LIVE_WALLPAPER");
        intent.putExtra("android.service.wallpaper.extra.LIVE_WALLPAPER_COMPONENT", new ComponentName(this, (Class<?>) WallPaperEngine.class));
        try {
            try {
                startActivity(intent);
            } catch (ActivityNotFoundException | SecurityException unused) {
                startActivity(new Intent("android.service.wallpaper.LIVE_WALLPAPER_CHOOSER"));
            }
        } catch (ActivityNotFoundException | SecurityException unused2) {
            Toast.makeText(this, "系统未提供壁纸选择器", 0).show();
        }
    }

    private void immersive() {
        if (Build.VERSION.SDK_INT >= 30) {
            getWindow().setDecorFitsSystemWindows(false);
            WindowInsetsController insetsController = getWindow().getInsetsController();
            if (insetsController == null) {
                return;
            }
            insetsController.setSystemBarsBehavior(2);
            insetsController.hide(WindowInsets.Type.systemBars());
            return;
        }
        getWindow().getDecorView().setSystemUiVisibility(5894);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            immersive();
        }
    }

    @Override // android.view.SurfaceHolder.Callback
    public void surfaceChanged(SurfaceHolder surfaceHolder, int i, int i2, int i3) {
        this.host.resize(surfaceHolder, i2, i3);
    }

    @Override // android.view.SurfaceHolder.Callback2
    public void surfaceRedrawNeeded(SurfaceHolder surfaceHolder) {
        this.host.redraw();
    }

    @Override // android.view.SurfaceHolder.Callback
    public void surfaceDestroyed(SurfaceHolder surfaceHolder) {
        this.host.destroy();
    }

    @Override // android.app.Activity
    public void onStart() {
        super.onStart();
        this.slot.desk.choose = new Runnable() { // from class: com.vino.car3dwall.Viewer$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.choose();
            }
        };
        this.host.show(true);
    }

    @Override // android.app.Activity
    public void onStop() {
        this.slot.desk.choose = null;
        this.host.show(false);
        super.onStop();
    }

    @Override // android.app.Activity
    public void onDestroy() {
        this.host.dispose();
        super.onDestroy();
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        this.slot.configurationChanged(configuration.uiMode);
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks2
    public void onTrimMemory(int i) {
        super.onTrimMemory(i);
        this.slot.trim(i);
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onLowMemory() {
        super.onLowMemory();
        this.slot.trim(15);
    }
}
