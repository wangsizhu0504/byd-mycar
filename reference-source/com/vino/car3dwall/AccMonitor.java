package com.vino.car3dwall;

import android.os.Binder;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.Parcel;
import android.os.RemoteException;
import android.util.Log;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
final class AccMonitor extends Binder {
    private static final String LISTENER = "android.os.IAccModeListener";
    private final Consumer<Boolean> changed;
    private Object listener;
    private final Handler main = new Handler(Looper.getMainLooper());
    private Object manager;
    private Class<?> managerType;
    private Class<?> type;

    AccMonitor(Consumer<Boolean> consumer) {
        this.changed = consumer;
        attachInterface(null, LISTENER);
    }

    boolean register() {
        try {
            this.type = Class.forName(LISTENER);
            this.managerType = Class.forName("android.os.IAccModeManager");
            IBinder iBinder = (IBinder) Class.forName("android.os.ServiceManager").getMethod("getService", String.class).invoke(null, "accmodemanager");
            if (iBinder == null) {
                return false;
            }
            this.manager = Class.forName(this.managerType.getName() + "$Stub").getMethod("asInterface", IBinder.class).invoke(null, iBinder);
            this.listener = Class.forName("android.os.IAccModeListener$Stub").getMethod("asInterface", IBinder.class).invoke(null, this);
            this.managerType.getMethod("addListener", this.type).invoke(this.manager, this.listener);
            return true;
        } catch (LinkageError | ReflectiveOperationException | RuntimeException unused) {
            this.listener = null;
            return false;
        }
    }

    void unregister() {
        if (this.listener == null) {
            return;
        }
        try {
            this.managerType.getMethod("removeListener", this.type).invoke(this.manager, this.listener);
        } catch (ReflectiveOperationException | RuntimeException unused) {
            Log.w("HanRender", "ACC listener unavailable");
        }
        this.listener = null;
    }

    @Override // android.os.Binder
    protected boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        if (i != 1) {
            return super.onTransact(i, parcel, parcel2, i2);
        }
        parcel.enforceInterface(LISTENER);
        final boolean z = parcel.readInt() != 0;
        this.main.post(new Runnable() { // from class: com.vino.car3dwall.AccMonitor$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m0lambda$onTransact$0$comvinocar3dwallAccMonitor(z);
            }
        });
        if (parcel2 != null) {
            parcel2.writeNoException();
        }
        return true;
    }

    /* JADX INFO: renamed from: lambda$onTransact$0$com-vino-car3dwall-AccMonitor, reason: not valid java name */
    /* synthetic */ void m0lambda$onTransact$0$comvinocar3dwallAccMonitor(boolean z) {
        if (this.listener != null) {
            this.changed.accept(Boolean.valueOf(z));
        }
    }
}
