package com.vino.car3dwall;

import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;

/* JADX INFO: compiled from: VehicleSource.java */
/* JADX INFO: loaded from: classes.dex */
final class Assets {
    Assets() {
    }

    static String text(AssetManager assetManager, String str) throws IOException {
        InputStream inputStreamOpen = assetManager.open(str);
        try {
            byte[] bArr = new byte[inputStreamOpen.available()];
            new DataInputStream(inputStreamOpen).readFully(bArr);
            String str2 = new String(bArr, StandardCharsets.UTF_8);
            if (inputStreamOpen != null) {
                inputStreamOpen.close();
            }
            return str2;
        } catch (Throwable th) {
            if (inputStreamOpen != null) {
                try {
                    inputStreamOpen.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    static ByteBuffer buffer(InputStream inputStream) throws IOException {
        try {
            ByteBuffer byteBufferAllocateDirect = ByteBuffer.allocateDirect(inputStream.available());
            byte[] bArr = new byte[32768];
            while (true) {
                int i = inputStream.read(bArr);
                if (i == -1) {
                    break;
                }
                byteBufferAllocateDirect.put(bArr, 0, i);
            }
            byteBufferAllocateDirect.flip();
            if (inputStream != null) {
                inputStream.close();
            }
            return byteBufferAllocateDirect;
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
    }

    static Bitmap image(InputStream inputStream) throws IOException {
        try {
            Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStream);
            if (inputStream != null) {
                inputStream.close();
            }
            return bitmapDecodeStream;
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
    }
}
