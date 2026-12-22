package com.vino.car3dwall;

import android.opengl.EGL14;
import android.opengl.EGLConfig;
import android.opengl.EGLContext;
import android.opengl.EGLDisplay;
import android.opengl.EGLSurface;
import android.view.Surface;

/* JADX INFO: loaded from: classes.dex */
final class EglWindow {
    private final EGLConfig config;
    private final EGLContext context;
    private final EGLDisplay display;
    private final EGLSurface idle;
    private EGLSurface window;

    EglWindow() {
        EGLDisplay eGLDisplayEglGetDisplay = EGL14.eglGetDisplay(0);
        this.display = eGLDisplayEglGetDisplay;
        this.window = EGL14.EGL_NO_SURFACE;
        require(EGL14.eglInitialize(eGLDisplayEglGetDisplay, null, 0, null, 0));
        EGLConfig[] eGLConfigArr = new EGLConfig[1];
        int[] iArr = new int[1];
        require(EGL14.eglChooseConfig(eGLDisplayEglGetDisplay, new int[]{12352, 64, 12339, 5, 12324, 8, 12323, 8, 12322, 8, 12321, 8, 12344}, 0, eGLConfigArr, 0, 1, iArr, 0) && iArr[0] > 0);
        EGLConfig eGLConfig = eGLConfigArr[0];
        this.config = eGLConfig;
        EGLContext eGLContextEglCreateContext = EGL14.eglCreateContext(eGLDisplayEglGetDisplay, eGLConfig, EGL14.EGL_NO_CONTEXT, new int[]{12440, 3, 12344}, 0);
        this.context = eGLContextEglCreateContext;
        require(eGLContextEglCreateContext != EGL14.EGL_NO_CONTEXT);
        EGLSurface eGLSurfaceEglCreatePbufferSurface = EGL14.eglCreatePbufferSurface(eGLDisplayEglGetDisplay, eGLConfig, new int[]{12375, 1, 12374, 1, 12344}, 0);
        this.idle = eGLSurfaceEglCreatePbufferSurface;
        require(eGLSurfaceEglCreatePbufferSurface != EGL14.EGL_NO_SURFACE);
        require(EGL14.eglMakeCurrent(eGLDisplayEglGetDisplay, eGLSurfaceEglCreatePbufferSurface, eGLSurfaceEglCreatePbufferSurface, eGLContextEglCreateContext));
    }

    void attach(Surface surface) {
        EGLSurface eGLSurfaceEglCreateWindowSurface = EGL14.eglCreateWindowSurface(this.display, this.config, surface, new int[]{12344}, 0);
        this.window = eGLSurfaceEglCreateWindowSurface;
        require(eGLSurfaceEglCreateWindowSurface != EGL14.EGL_NO_SURFACE);
        EGLDisplay eGLDisplay = this.display;
        EGLSurface eGLSurface = this.window;
        require(EGL14.eglMakeCurrent(eGLDisplay, eGLSurface, eGLSurface, this.context));
    }

    void present() {
        require(EGL14.eglSwapBuffers(this.display, this.window));
    }

    void detach() {
        if (this.window == EGL14.EGL_NO_SURFACE) {
            return;
        }
        EGLDisplay eGLDisplay = this.display;
        EGLSurface eGLSurface = this.idle;
        require(EGL14.eglMakeCurrent(eGLDisplay, eGLSurface, eGLSurface, this.context));
        EGL14.eglDestroySurface(this.display, this.window);
        this.window = EGL14.EGL_NO_SURFACE;
    }

    void close() {
        detach();
        EGL14.eglMakeCurrent(this.display, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_CONTEXT);
        EGL14.eglDestroySurface(this.display, this.idle);
        EGL14.eglDestroyContext(this.display, this.context);
        EGL14.eglTerminate(this.display);
        EGL14.eglReleaseThread();
    }

    private static void require(boolean z) {
        if (z) {
            return;
        }
        throw new IllegalStateException("EGL 0x" + Integer.toHexString(EGL14.eglGetError()));
    }
}
