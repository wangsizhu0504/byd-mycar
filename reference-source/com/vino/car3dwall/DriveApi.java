package com.vino.car3dwall;

import java.io.IOException;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.UUID;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ThreadFactory;
import java.util.function.Consumer;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class DriveApi {
    private static final String APP = "DriveScape";
    private static final String BASE = "https://api.vinoz.tech/v1/";
    static final int BUILD = 200;
    static final String DISPLAY_NAME = "VinoScape";
    static final String VERSION = "0.2.0";
    private static final ScheduledExecutorService deadlines = Executors.newSingleThreadScheduledExecutor(new ThreadFactory() { // from class: com.vino.car3dwall.DriveApi$$ExternalSyntheticLambda2
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return DriveApi.lambda$static$0(runnable);
        }
    });
    private final String packageName;
    private final Transport transport;

    interface Transport {
        JSONObject post(String str, String str2, byte[] bArr) throws JSONException, IOException;
    }

    static /* synthetic */ Thread lambda$static$0(Runnable runnable) {
        Thread thread = new Thread(runnable, "DriveDeadline");
        thread.setDaemon(true);
        return thread;
    }

    DriveApi(String str) {
        this(str, new Transport() { // from class: com.vino.car3dwall.DriveApi$$ExternalSyntheticLambda0
            @Override // com.vino.car3dwall.DriveApi.Transport
            public final JSONObject post(String str2, String str3, byte[] bArr) {
                return DriveApi.post(str2, str3, bArr);
            }
        });
    }

    DriveApi(String str, Transport transport) {
        this.packageName = str;
        this.transport = transport;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x00a4, code lost:
    
        if (r11 == com.vino.car3dwall.DriveApi.BUILD) goto L27;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static org.json.JSONObject post(java.lang.String r10, java.lang.String r11, byte[] r12) throws org.json.JSONException, java.io.IOException {
        /*
            Method dump skipped, instruction units count: 298
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.vino.car3dwall.DriveApi.post(java.lang.String, java.lang.String, byte[]):org.json.JSONObject");
    }

    private JSONObject request(String str, String str2, byte[] bArr) throws JSONException, IOException {
        JSONObject jSONObjectPost = this.transport.post(str, str2, bArr);
        if (jSONObjectPost.getInt("code") == 0) {
            return jSONObjectPost;
        }
        throw new IOException("request rejected");
    }

    String uploadOnce(Journal.Archive archive, String str, Consumer<String> consumer) throws JSONException, IOException {
        String str2 = archive.hash + ":";
        if (str != null && str.startsWith(str2) && validReceipt(str.substring(str2.length()))) {
            return str.substring(str2.length());
        }
        String strUpload = upload(archive);
        consumer.accept(str2 + strUpload);
        return strUpload;
    }

    private static boolean validReceipt(Object obj) {
        if (obj instanceof String) {
            String str = (String) obj;
            if (!"null".equalsIgnoreCase(str) && str.matches("[a-zA-Z0-9_-]{4,32}")) {
                return true;
            }
        }
        return false;
    }

    String upload(Journal.Archive archive) throws JSONException, IOException {
        String str = APP + UUID.randomUUID();
        StringBuilder sb = new StringBuilder();
        String[] strArr = {"app", APP, "version", VERSION, "schema_version", "1", "platform", "android", "duration_sec", Integer.toString(archive.seconds)};
        for (int i = 0; i < 10; i += 2) {
            sb.append("--");
            sb.append(str);
            sb.append("\r\nContent-Disposition: form-data; name=\"");
            sb.append(strArr[i]);
            sb.append("\"\r\n\r\n");
            sb.append(strArr[i + 1]);
            sb.append("\r\n");
        }
        sb.append("--");
        sb.append(str);
        sb.append("\r\nContent-Disposition: form-data; name=\"file\"; filename=\"logs.jsonl.gz\"\r\nContent-Type: application/gzip\r\n\r\n");
        byte[] bytes = sb.toString().getBytes(StandardCharsets.UTF_8);
        byte[] bytes2 = ("\r\n--" + str + "--\r\n").getBytes(StandardCharsets.UTF_8);
        int length = bytes.length + archive.gzip.length + bytes2.length;
        byte[] bArr = new byte[length];
        System.arraycopy(bytes, 0, bArr, 0, bytes.length);
        System.arraycopy(archive.gzip, 0, bArr, bytes.length, archive.gzip.length);
        System.arraycopy(bytes2, 0, bArr, length - bytes2.length, bytes2.length);
        Object objOpt = request("driveLogs", "multipart/form-data; boundary=" + str, bArr).getJSONObject("data").opt("diagnostic_id");
        if (!validReceipt(objOpt)) {
            throw new IOException("invalid diagnostic ID");
        }
        return (String) objOpt;
    }

    private JSONObject identity() throws JSONException {
        return new JSONObject().put("app", APP).put("platform", "android").put("package", this.packageName).put("version", VERSION).put("version_code", BUILD);
    }

    private JSONObject json(String str, JSONObject jSONObject) throws JSONException, IOException {
        return request(str, "application/json; charset=utf-8", jSONObject.toString().getBytes(StandardCharsets.UTF_8));
    }

    void usage(Usage.Batch batch) throws JSONException, IOException {
        JSONObject jSONObject = new JSONObject();
        for (int i = 0; i < Usage.KEYS.length; i++) {
            jSONObject.put(Usage.KEYS[i], batch.counts[i]);
        }
        JSONObject jSONObjectPut = identity().put("app", "vinoscape").put("schema_version", 2).put("session_id", batch.session).put("batch_id", batch.id).put("seq", batch.seq).put("sent_at", batch.sentAt).put("duration_delta_sec", batch.seconds).put("counts", jSONObject);
        for (String str : batch.attributes.keySet()) {
            jSONObjectPut.put(str, batch.attributes.get(str));
        }
        json("driveSpm", jSONObjectPut);
    }

    JSONObject notice(String str) throws JSONException, IOException {
        JSONObject jSONObjectJson = json("driveNotice", identity().put("app", DISPLAY_NAME).put("channel", "official").put("vehicle_model", str));
        if (jSONObjectJson.optBoolean("has_notice")) {
            return jSONObjectJson.optJSONObject("notice");
        }
        return null;
    }

    static final class Update {
        final String url;
        final String version;

        Update(String str, String str2) {
            this.version = str;
            this.url = str2;
        }
    }

    Update check(String str) throws JSONException, IOException {
        JSONObject jSONObject = json("driveUpdate", identity().put("vehicle_model", str)).getJSONObject("data");
        if (!jSONObject.getBoolean("has_update") || jSONObject.getInt("version_code") <= BUILD) {
            return null;
        }
        if (!str.equals(jSONObject.optString("vehicle_model", str))) {
            throw new IOException("wrong vehicle edition");
        }
        String string = jSONObject.getString("version");
        String string2 = jSONObject.getString("download_url");
        URL url = new URL(string2);
        if (!string.matches("[0-9][0-9A-Za-z.-]{0,19}") || !"https".equals(url.getProtocol()) || url.getHost().isEmpty()) {
            throw new IOException("invalid release");
        }
        return new Update(string, string2);
    }
}
