package com.kriszu.desktop;

import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.opengl.GLES30;
import android.opengl.GLUtils;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.HashMap;

/**
 * Small GLES 3 shader/buffer helper.
 *
 * <p>Semantics restored from the shipped 0.1.6 bytecode with one safe hot-path
 * optimisation: the bound program id is cached for the active GL context, so
 * repeated draw calls do not issue redundant glUseProgram calls. Call
 * {@link #unbind()} anywhere the pipeline intentionally unbinds to program 0.
 */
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

        Program(AssetManager assetManager, String vertex, String fragment) throws IOException {
            int program = GLES30.glCreateProgram();
            id = program;
            int v = compile(35633, Assets.text(assetManager, vertex + ".vert"), vertex);
            int f = compile(35632, Assets.text(assetManager, fragment + ".frag"), fragment);
            GLES30.glAttachShader(program, v);
            GLES30.glAttachShader(program, f);
            GLES30.glLinkProgram(program);
            GLES30.glDeleteShader(v);
            GLES30.glDeleteShader(f);
            int[] status = new int[1];
            GLES30.glGetProgramiv(program, 35714, status, 0);
            if (status[0] != 0) {
                return;
            }
            throw new IllegalStateException(fragment + " " + GLES30.glGetProgramInfoLog(program));
        }

        private static int compile(int type, String source, String label) {
            int shader = GLES30.glCreateShader(type);
            GLES30.glShaderSource(shader, source);
            GLES30.glCompileShader(shader);
            int[] status = new int[1];
            GLES30.glGetShaderiv(shader, 35713, status, 0);
            if (status[0] != 0) {
                return shader;
            }
            throw new IllegalStateException(label + " " + GLES30.glGetShaderInfoLog(shader));
        }

        void use() {
            if (boundProgram != id) {
                GLES30.glUseProgram(id);
                boundProgram = id;
            }
        }

        void close() {
            GLES30.glDeleteProgram(id);
            if (boundProgram == id) {
                boundProgram = 0;
            }
        }

        int u(String name) {
            Integer location = uniforms.get(name);
            if (location == null) {
                location = Integer.valueOf(GLES30.glGetUniformLocation(id, name));
                uniforms.put(name, location);
            }
            return location.intValue();
        }

        void scalar(String name, float value) {
            GLES30.glUniform1f(u(name), value);
        }

        void integer(String name, int value) {
            GLES30.glUniform1i(u(name), value);
        }

        void vec3(String name, float[] value) {
            GLES30.glUniform3fv(u(name), 1, value, 0);
        }

        void matrix(String name, float[] value) {
            GLES30.glUniformMatrix4fv(u(name), 1, false, value, 0);
        }
    }

    static int texture(boolean mipmapped) {
        int[] ids = new int[1];
        GLES30.glGenTextures(1, ids, 0);
        GLES30.glBindTexture(3553, ids[0]);
        GLES30.glTexParameteri(3553, 10241, mipmapped ? 9987 : 9729);
        GLES30.glTexParameteri(3553, 10240, 9729);
        GLES30.glTexParameteri(3553, 10242, mipmapped ? 10497 : 33071);
        GLES30.glTexParameteri(3553, 10243, mipmapped ? 10497 : 33071);
        return ids[0];
    }

    static int bitmap(Bitmap bitmap, boolean mipmapped, boolean premultiplied) {
        int texture = texture(mipmapped);
        if (premultiplied) {
            ByteBuffer pixels = ByteBuffer.allocateDirect(bitmap.getByteCount());
            bitmap.copyPixelsToBuffer(pixels);
            pixels.flip();
            GLES30.glTexImage2D(3553, 0, 35907, bitmap.getWidth(), bitmap.getHeight(), 0, 6408, 5121, pixels);
        } else {
            GLUtils.texImage2D(3553, 0, bitmap, 0);
        }
        if (mipmapped) {
            GLES30.glGenerateMipmap(3553);
        }
        bitmap.recycle();
        return texture;
    }

    static int data(int internalFormat, int format, int type, int width, int height, ByteBuffer pixels) {
        int texture = texture(false);
        GLES30.glTexImage2D(3553, 0, internalFormat, width, height, 0, format, type, pixels);
        return texture;
    }

    static int buffer(int target, ByteBuffer data) {
        int[] ids = new int[1];
        GLES30.glGenBuffers(1, ids, 0);
        GLES30.glBindBuffer(target, ids[0]);
        GLES30.glBufferData(target, data.remaining(), data, 35044);
        return ids[0];
    }
}
