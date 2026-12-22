package com.vino.car3dwall;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Configuration;
import android.graphics.Rect;
import android.os.PowerManager;
import android.service.wallpaper.WallpaperService;
import android.util.Log;
import android.view.MotionEvent;
import android.view.SurfaceHolder;
import com.vino.car3dwall.RenderSlot.Host;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Objects;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
public final class WallPaperEngine extends WallpaperService {
    private boolean screenOn;
    private final ArrayList<Consumer<Boolean>> displays = new ArrayList<>();
    private boolean powered = true;
    private final AccMonitor acc = new AccMonitor(new Consumer() { // from class: com.vino.car3dwall.WallPaperEngine$$ExternalSyntheticLambda0
        @Override // java.util.function.Consumer
        public final void accept(Object obj) {
            this.f$0.power(((Boolean) obj).booleanValue());
        }
    });
    private final BroadcastReceiver events = new BroadcastReceiver() { // from class: com.vino.car3dwall.WallPaperEngine.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if ("android.intent.action.USER_UNLOCKED".equals(intent.getAction())) {
                RenderSlot.get(context);
                return;
            }
            WallPaperEngine.this.screenOn = "android.intent.action.SCREEN_ON".equals(intent.getAction());
            Log.i("HanRender", "screen=" + WallPaperEngine.this.screenOn);
            Iterator it = WallPaperEngine.this.displays.iterator();
            while (it.hasNext()) {
                ((Consumer) it.next()).accept(false);
            }
        }
    };

    @Override // android.service.wallpaper.WallpaperService, android.app.Service
    public void onCreate() {
        super.onCreate();
        IntentFilter intentFilter = new IntentFilter("android.intent.action.USER_UNLOCKED");
        boolean zRegister = this.acc.register();
        this.screenOn = ((PowerManager) getSystemService(PowerManager.class)).isInteractive();
        intentFilter.addAction("android.intent.action.SCREEN_OFF");
        intentFilter.addAction("android.intent.action.SCREEN_ON");
        registerReceiver(this.events, intentFilter);
        Log.i("HanRender", "wallpaper service created acc=" + zRegister);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void power(boolean z) {
        if (z == this.powered) {
            return;
        }
        this.powered = z;
        Log.i("HanRender", "power=" + z);
        Iterator<Consumer<Boolean>> it = this.displays.iterator();
        while (it.hasNext()) {
            it.next().accept(Boolean.valueOf(z));
        }
    }

    @Override // android.service.wallpaper.WallpaperService, android.app.Service
    public void onDestroy() {
        unregisterReceiver(this.events);
        this.acc.unregister();
        super.onDestroy();
    }

    /* JADX INFO: renamed from: com.vino.car3dwall.WallPaperEngine$2, reason: invalid class name */
    class AnonymousClass2 extends WallpaperService.Engine {
        private RenderSlot.Host host;
        private final Consumer<Boolean> update;
        private boolean visible;

        AnonymousClass2() {
            super(WallPaperEngine.this);
            this.update = new Consumer() { // from class: com.vino.car3dwall.WallPaperEngine$2$$ExternalSyntheticLambda0
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.m56lambda$$0$comvinocar3dwallWallPaperEngine$2((Boolean) obj);
                }
            };
        }

        /* JADX INFO: renamed from: lambda$$0$com-vino-car3dwall-WallPaperEngine$2, reason: not valid java name */
        /* synthetic */ void m56lambda$$0$comvinocar3dwallWallPaperEngine$2(Boolean bool) {
            this.host.show(this.visible && WallPaperEngine.this.powered && WallPaperEngine.this.screenOn, bool.booleanValue());
        }

        @Override // android.service.wallpaper.WallpaperService.Engine
        public void onCreate(SurfaceHolder surfaceHolder) {
            super.onCreate(surfaceHolder);
            RenderSlot renderSlot = RenderSlot.get(WallPaperEngine.this);
            Objects.requireNonNull(renderSlot);
            this.host = renderSlot.new Host(isPreview() ? 2 : 0);
            WallPaperEngine.this.displays.add(this.update);
            Log.i("HanRender", "engine created preview=" + isPreview());
            setTouchEventsEnabled(true);
            setOffsetNotificationsEnabled(false);
        }

        @Override // android.service.wallpaper.WallpaperService.Engine
        public void onSurfaceCreated(SurfaceHolder surfaceHolder) {
            super.onSurfaceCreated(surfaceHolder);
            Rect surfaceFrame = surfaceHolder.getSurfaceFrame();
            Log.i("HanRender", "surface created " + surfaceFrame.width() + "x" + surfaceFrame.height());
            if (surfaceFrame.width() <= 0 || surfaceFrame.height() <= 0) {
                return;
            }
            this.host.resize(surfaceHolder, surfaceFrame.width(), surfaceFrame.height());
        }

        @Override // android.service.wallpaper.WallpaperService.Engine
        public void onSurfaceChanged(SurfaceHolder surfaceHolder, int i, int i2, int i3) {
            this.host.resize(surfaceHolder, i2, i3);
        }

        @Override // android.service.wallpaper.WallpaperService.Engine
        public void onSurfaceRedrawNeeded(SurfaceHolder surfaceHolder) {
            this.host.redraw();
        }

        @Override // android.service.wallpaper.WallpaperService.Engine
        public void onVisibilityChanged(boolean z) {
            this.visible = z;
            Log.i("HanRender", "wallpaper visible=" + z);
            this.update.accept(false);
        }

        @Override // android.service.wallpaper.WallpaperService.Engine
        public void onTouchEvent(MotionEvent motionEvent) {
            this.host.touch(motionEvent);
        }

        @Override // android.service.wallpaper.WallpaperService.Engine
        public void onSurfaceDestroyed(SurfaceHolder surfaceHolder) {
            this.host.destroy();
        }

        @Override // android.service.wallpaper.WallpaperService.Engine
        public void onDestroy() {
            WallPaperEngine.this.displays.remove(this.update);
            this.host.dispose();
            super.onDestroy();
        }
    }

    @Override // android.service.wallpaper.WallpaperService
    public WallpaperService.Engine onCreateEngine() {
        return new AnonymousClass2();
    }

    @Override // android.app.Service, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        RenderSlot.get(this).configurationChanged(configuration.uiMode);
    }

    @Override // android.app.Service, android.content.ComponentCallbacks2
    public void onTrimMemory(int i) {
        super.onTrimMemory(i);
        RenderSlot.get(this).trim(i);
    }

    @Override // android.app.Service, android.content.ComponentCallbacks
    public void onLowMemory() {
        super.onLowMemory();
        RenderSlot.get(this).trim(15);
    }
}
