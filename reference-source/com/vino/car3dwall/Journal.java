package com.vino.car3dwall;

import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.security.DigestOutputStream;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.time.Instant;
import java.util.ArrayDeque;
import java.util.Arrays;
import java.util.Deque;
import java.util.Iterator;
import java.util.Locale;
import java.util.zip.GZIPOutputStream;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class Journal {
    private static final int BATCH = 8192;
    static final long BUCKET = 300000;
    private static final String DETAIL = "vehicle_detail";
    static final long LIMIT = 5242880;
    static final long RETAIN = 7200000;
    private static final int SHARD = 262144;
    private long batchBucket;
    private long bytes;
    private final File dir;
    private long elapsed;
    private long partNumber;
    private final Deque<File> parts = new ArrayDeque();
    private long begin = -1;
    private final ByteArrayOutputStream batch = new ByteArrayOutputStream(BATCH);

    static void clearLegacy(File file) {
        File file2 = new File(file, "diagnostics");
        File[] fileArrListFiles = file2.listFiles(new FilenameFilter() { // from class: com.vino.car3dwall.Journal$$ExternalSyntheticLambda0
            @Override // java.io.FilenameFilter
            public final boolean accept(File file3, String str) {
                return str.matches("[0-9]{12}-[0-9]{15}\\.jsonl");
            }
        });
        if (fileArrListFiles == null) {
            return;
        }
        for (File file3 : fileArrListFiles) {
            file3.delete();
        }
        file2.delete();
    }

    Journal(File file) throws IOException {
        this.dir = file;
        if (!file.isDirectory() && !file.mkdirs()) {
            throw new IOException("log directory");
        }
        File[] fileArrListFiles = file.listFiles(new FilenameFilter() { // from class: com.vino.car3dwall.Journal$$ExternalSyntheticLambda1
            @Override // java.io.FilenameFilter
            public final boolean accept(File file2, String str) {
                return str.matches("[0-9]{12}-[0-9]{15}\\.jsonl");
            }
        });
        if (fileArrListFiles == null) {
            throw new IOException("log listing");
        }
        Arrays.sort(fileArrListFiles);
        for (File file2 : fileArrListFiles) {
            this.parts.add(file2);
            this.bytes += file2.length();
        }
        if (this.parts.isEmpty()) {
            return;
        }
        String name = this.parts.getLast().getName();
        this.partNumber = Long.parseLong(name.substring(13, name.indexOf(46))) + 1;
        Iterator<File> itDescendingIterator = this.parts.descendingIterator();
        while (itDescendingIterator.hasNext()) {
            BufferedReader erVar = reader(itDescendingIterator.next());
            boolean z = false;
            while (true) {
                try {
                    String line = erVar.readLine();
                    if (line == null) {
                        break;
                    }
                    if (line.length() <= SHARD) {
                        try {
                            long jActiveOf = activeOf(new JSONObject(line));
                            if (jActiveOf >= 0) {
                                this.elapsed = Math.max(this.elapsed, jActiveOf);
                                z = true;
                            }
                        } catch (JSONException unused) {
                        }
                    }
                } catch (Throwable th) {
                    if (erVar != null) {
                        try {
                            erVar.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            }
            if (erVar != null) {
                erVar.close();
            }
            if (z) {
                break;
            }
        }
        trim(this.elapsed / BUCKET, 0);
    }

    private static BufferedReader reader(File file) throws IOException {
        return new BufferedReader(new InputStreamReader(new FileInputStream(file), StandardCharsets.UTF_8));
    }

    void visible(boolean z, long j) {
        if (z && this.begin < 0) {
            this.begin = j;
        }
        if (z) {
            return;
        }
        long j2 = this.begin;
        if (j2 >= 0) {
            this.elapsed += j - j2;
            this.begin = -1L;
        }
    }

    long at(long j) {
        long j2 = this.elapsed;
        long j3 = this.begin;
        return j2 + (j3 >= 0 ? j - j3 : 0L);
    }

    void add(long j, String str, String str2, String str3, Object... objArr) throws IOException {
        long jAt = at(j);
        long j2 = jAt / BUCKET;
        try {
            JSONObject jSONObject = new JSONObject();
            for (int i = 0; i < objArr.length; i += 2) {
                jSONObject.put((String) objArr[i], objArr[i + 1]);
            }
            if (!DETAIL.equals(str2) || VehicleDetailSchema.allows(str3, jSONObject)) {
                byte[] bytes = (new JSONObject().put("time", Instant.now().toString()).put("active_ms", jAt).put("level", str).put("module", str2).put("event", str3).put("data", jSONObject).toString() + "\n").getBytes(StandardCharsets.UTF_8);
                if (bytes.length > SHARD) {
                    throw new IOException("log entry size");
                }
                if (this.batch.size() > 0 && (this.batchBucket != j2 || this.batch.size() + bytes.length > SHARD)) {
                    flush(jAt);
                }
                this.batchBucket = j2;
                this.batch.write(bytes, 0, bytes.length);
                if (this.batch.size() >= BATCH || !"INFO".equals(str)) {
                    flush(jAt);
                }
            }
        } catch (JSONException e) {
            throw new IOException(e);
        }
    }

    private void trim(long j, int i) throws IOException {
        while (!this.parts.isEmpty()) {
            File first = this.parts.getFirst();
            if (j - Long.parseLong(first.getName().substring(0, 12)) < 24 && this.bytes + ((long) i) <= LIMIT) {
                return;
            }
            long length = first.length();
            if (!first.delete()) {
                throw new IOException("log trim");
            }
            this.parts.removeFirst();
            this.bytes -= length;
        }
    }

    void flush(long j) throws IOException {
        long j2 = j / BUCKET;
        if (this.batch.size() > 0 && j2 - this.batchBucket >= 24) {
            this.batch.reset();
        }
        trim(j2, this.batch.size());
        if (this.batch.size() == 0) {
            return;
        }
        String str = String.format(Locale.ROOT, "%012d-", Long.valueOf(this.batchBucket));
        File filePeekLast = this.parts.peekLast();
        if (filePeekLast == null || !filePeekLast.getName().startsWith(str) || filePeekLast.length() + ((long) this.batch.size()) > 262144) {
            File file = this.dir;
            StringBuilder sb = new StringBuilder();
            sb.append(str);
            Locale locale = Locale.ROOT;
            long j3 = this.partNumber;
            this.partNumber = 1 + j3;
            sb.append(String.format(locale, "%015d.jsonl", Long.valueOf(j3)));
            filePeekLast = new File(file, sb.toString());
        }
        long length = filePeekLast.length();
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(filePeekLast, true);
            try {
                this.batch.writeTo(fileOutputStream);
                fileOutputStream.close();
                if (filePeekLast.isFile() && filePeekLast != this.parts.peekLast()) {
                    this.parts.add(filePeekLast);
                }
                this.bytes += Math.max(0L, filePeekLast.length() - length);
                this.batch.reset();
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Throwable th3) {
            if (filePeekLast.isFile() && filePeekLast != this.parts.peekLast()) {
                this.parts.add(filePeekLast);
            }
            this.bytes += Math.max(0L, filePeekLast.length() - length);
            this.batch.reset();
            throw th3;
        }
    }

    static final class Archive {
        final long firstActiveMs;
        final byte[] gzip;
        final String hash;
        final boolean includeVehicleDetails;
        final long lastActiveMs;
        final int seconds;

        Archive(byte[] bArr, long j, long j2, String str, boolean z) {
            this.gzip = bArr;
            this.firstActiveMs = j;
            this.lastActiveMs = j2;
            this.seconds = (int) ((j2 - j) / 1000);
            this.hash = str;
            this.includeVehicleDetails = z;
        }
    }

    static MessageDigest sha256() {
        try {
            return MessageDigest.getInstance("SHA-256");
        } catch (NoSuchAlgorithmException e) {
            throw new AssertionError(e);
        }
    }

    static String hex(byte[] bArr) {
        StringBuilder sb = new StringBuilder(bArr.length * 2);
        for (byte b : bArr) {
            sb.append(Character.forDigit((b >> 4) & 15, 16));
            sb.append(Character.forDigit(b & 15, 16));
        }
        return sb.toString();
    }

    private static long activeOf(JSONObject jSONObject) {
        Object objOpt = jSONObject.opt("active_ms");
        if ((objOpt instanceof Integer) || (objOpt instanceof Long)) {
            return ((Number) objOpt).longValue();
        }
        return -1L;
    }

    private static void stripLegacy(Object obj, int i) throws JSONException {
        if (i > 32) {
            throw new JSONException("diagnostic data nesting");
        }
        if (obj instanceof JSONObject) {
            JSONObject jSONObject = (JSONObject) obj;
            jSONObject.remove("vehicle_night");
            jSONObject.remove(DETAIL);
            Iterator<String> itKeys = jSONObject.keys();
            while (itKeys.hasNext()) {
                stripLegacy(jSONObject.opt(itKeys.next()), i + 1);
            }
            return;
        }
        if (obj instanceof JSONArray) {
            JSONArray jSONArray = (JSONArray) obj;
            for (int i2 = 0; i2 < jSONArray.length(); i2++) {
                stripLegacy(jSONArray.opt(i2), i + 1);
            }
        }
    }

    private static JSONObject safeRow(JSONObject jSONObject, long j, boolean z) throws JSONException {
        Object objOpt = jSONObject.opt("time");
        Object objOpt2 = jSONObject.opt("level");
        Object objOpt3 = jSONObject.opt("module");
        Object objOpt4 = jSONObject.opt("event");
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
        if ((objOpt instanceof String) && (objOpt2 instanceof String) && (objOpt3 instanceof String) && (objOpt4 instanceof String) && jSONObjectOptJSONObject != null) {
            if (DETAIL.equals(objOpt3)) {
                if (!((String) objOpt).matches("[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}(?:\\.[0-9]{1,9})?Z") || !"INFO".equals(objOpt2) || !z || !VehicleDetailSchema.allows((String) objOpt4, jSONObjectOptJSONObject)) {
                    return null;
                }
            } else if (!DETAIL.equals(objOpt4) && (!"display".equals(objOpt3) || !"vehicle_theme".equals(objOpt4))) {
                stripLegacy(jSONObjectOptJSONObject, 0);
            }
            return new JSONObject().put("time", objOpt).put("active_ms", j).put("level", objOpt2).put("module", objOpt3).put("event", objOpt4).put("data", jSONObjectOptJSONObject);
        }
        return null;
    }

    Archive archive(long j) throws IOException {
        return archive(j, false);
    }

    Archive archive(long j, boolean z) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream;
        long jAt = at(j);
        flush(jAt);
        ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
        MessageDigest messageDigestSha256 = sha256();
        DigestOutputStream digestOutputStream = new DigestOutputStream(new GZIPOutputStream(byteArrayOutputStream2), messageDigestSha256);
        try {
            Iterator<File> it = this.parts.iterator();
            long j2 = -1;
            long jMax = -1;
            while (it.hasNext()) {
                BufferedReader erVar = reader(it.next());
                while (true) {
                    try {
                        String line = erVar.readLine();
                        if (line == null) {
                            break;
                        }
                        if (line.length() > SHARD) {
                            byteArrayOutputStream = byteArrayOutputStream2;
                        } else {
                            try {
                                JSONObject jSONObject = new JSONObject(line);
                                byteArrayOutputStream = byteArrayOutputStream2;
                                try {
                                    long jActiveOf = activeOf(jSONObject);
                                    if (jActiveOf >= 0 && jActiveOf >= jAt - RETAIN && jActiveOf <= jAt) {
                                        try {
                                            JSONObject jSONObjectSafeRow = safeRow(jSONObject, jActiveOf, z);
                                            if (jSONObjectSafeRow != null) {
                                                if (j2 < 0 || jActiveOf < j2) {
                                                    j2 = jActiveOf;
                                                }
                                                jMax = Math.max(jMax, jActiveOf);
                                                digestOutputStream.write(jSONObjectSafeRow.toString().getBytes(StandardCharsets.UTF_8));
                                                digestOutputStream.write(10);
                                            } else {
                                                continue;
                                            }
                                        } catch (JSONException unused) {
                                            continue;
                                        }
                                    }
                                } catch (JSONException unused2) {
                                }
                            } catch (JSONException unused3) {
                                byteArrayOutputStream = byteArrayOutputStream2;
                            }
                        }
                        byteArrayOutputStream2 = byteArrayOutputStream;
                    } catch (Throwable th) {
                        if (erVar == null) {
                            throw th;
                        }
                        try {
                            erVar.close();
                            throw th;
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                            throw th;
                        }
                    }
                    try {
                        digestOutputStream.close();
                        throw th;
                    } catch (Throwable th3) {
                        th.addSuppressed(th3);
                        throw th;
                    }
                }
                ByteArrayOutputStream byteArrayOutputStream3 = byteArrayOutputStream2;
                if (erVar != null) {
                    erVar.close();
                }
                byteArrayOutputStream2 = byteArrayOutputStream3;
            }
            digestOutputStream.close();
            return new Archive(byteArrayOutputStream2.toByteArray(), j2, jMax, hex(messageDigestSha256.digest()), z);
        } catch (Throwable th4) {
            digestOutputStream.close();
            throw th4;
        }
    }
}
