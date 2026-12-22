package com.vino.car3dwall;

import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.opengl.GLES30;
import android.opengl.GLUtils;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
final class GL {
    private static int boundProgram;

    GL() {
    }

    static void unbind() {
        if (boundProgram != 0) {
            GLES30.glUseProgram(0);
            boundProgram = 0;
        }
    }

    static final class Program {
        private final int id;
        private final HashMap<String, Integer> uniforms = new HashMap<>();

        Program(AssetManager assetManager, String str, String str2) throws IOException {
            int iGlCreateProgram = GLES30.glCreateProgram();
            this.id = iGlCreateProgram;
            int iCompile = compile(35633, Assets.text(assetManager, str + ".vert"), str);
            int iCompile2 = compile(35632, Assets.text(assetManager, str2 + ".frag"), str2);
            GLES30.glAttachShader(iGlCreateProgram, iCompile);
            GLES30.glAttachShader(iGlCreateProgram, iCompile2);
            GLES30.glLinkProgram(iGlCreateProgram);
            GLES30.glDeleteShader(iCompile);
            GLES30.glDeleteShader(iCompile2);
            int[] iArr = new int[1];
            GLES30.glGetProgramiv(iGlCreateProgram, 35714, iArr, 0);
            if (iArr[0] != 0) {
                return;
            }
            throw new IllegalStateException(str2 + " " + GLES30.glGetProgramInfoLog(iGlCreateProgram));
        }

        private static int compile(int i, String str, String str2) {
            int iGlCreateShader = GLES30.glCreateShader(i);
            GLES30.glShaderSource(iGlCreateShader, str);
            GLES30.glCompileShader(iGlCreateShader);
            int[] iArr = new int[1];
            GLES30.glGetShaderiv(iGlCreateShader, 35713, iArr, 0);
            if (iArr[0] != 0) {
                return iGlCreateShader;
            }
            throw new IllegalStateException(str2 + " " + GLES30.glGetShaderInfoLog(iGlCreateShader));
        }

        void use() {
            int i = GL.boundProgram;
            int i2 = this.id;
            if (i != i2) {
                GLES30.glUseProgram(i2);
                GL.boundProgram = this.id;
            }
        }

        void close() {
            GLES30.glDeleteProgram(this.id);
            if (GL.boundProgram == this.id) {
                GL.boundProgram = 0;
            }
        }

        int u(String str) {
            Integer numValueOf = this.uniforms.get(str);
            if (numValueOf == null) {
                numValueOf = Integer.valueOf(GLES30.glGetUniformLocation(this.id, str));
                this.uniforms.put(str, numValueOf);
            }
            return numValueOf.intValue();
        }

        void scalar(String str, float f) {
            GLES30.glUniform1f(u(str), f);
        }

        void integer(String str, int i) {
            GLES30.glUniform1i(u(str), i);
        }

        void vec3(String str, float[] fArr) {
            GLES30.glUniform3fv(u(str), 1, fArr, 0);
        }

        void matrix(String str, float[] fArr) {
            GLES30.glUniformMatrix4fv(u(str), 1, false, fArr, 0);
        }
    }

    static int texture(boolean z) {
        int[] iArr = new int[1];
        GLES30.glGenTextures(1, iArr, 0);
        GLES30.glBindTexture(3553, iArr[0]);
        GLES30.glTexParameteri(3553, 10241, z ? 9987 : 9729);
        GLES30.glTexParameteri(3553, 10240, 9729);
        GLES30.glTexParameteri(3553, 10242, z ? 10497 : 33071);
        GLES30.glTexParameteri(3553, 10243, z ? 10497 : 33071);
        return iArr[0];
    }

    static int bitmap(Bitmap bitmap, boolean z, boolean z2) {
        int iTexture = texture(z);
        if (z2) {
            ByteBuffer byteBufferAllocateDirect = ByteBuffer.allocateDirect(bitmap.getByteCount());
            bitmap.copyPixelsToBuffer(byteBufferAllocateDirect);
            GLES30.glTexImage2D(3553, 0, 35907, bitmap.getWidth(), bitmap.getHeight(), 0, 6408, 5121, byteBufferAllocateDirect);
        } else {
            GLUtils.texImage2D(3553, 0, bitmap, 0);
        }
        if (z) {
            GLES30.glGenerateMipmap(3553);
        }
        bitmap.recycle();
        return iTexture;
    }

    static int data(int i, int i2, int i3, int i4, int i5, ByteBuffer byteBuffer) {
        int iTexture = texture(false);
        GLES30.glTexImage2D(3553, 0, i, i4, i5, 0, i2, i3, byteBuffer);
        return iTexture;
    }

    static int buffer(int i, ByteBuffer byteBuffer) {
        int[] iArr = new int[1];
        GLES30.glGenBuffers(1, iArr, 0);
        GLES30.glBindBuffer(i, iArr[0]);
        GLES30.glBufferData(i, byteBuffer.remaining(), byteBuffer, 35044);
        return iArr[0];
    }
}
