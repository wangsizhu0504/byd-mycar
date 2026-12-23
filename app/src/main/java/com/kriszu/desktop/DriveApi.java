package com.kriszu.desktop;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.SocketTimeoutException;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.UUID;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.ThreadFactory;
import java.util.function.Consumer;
import org.json.JSONException;
import org.json.JSONObject;

final class DriveApi {
    private static final String APP = "XiaoDiDesktop";
    /**
 * Optional product backend endpoint. Configure this to the first-party
 * service when announcements/update/diagnostics upload are enabled.
 * Empty keeps the app fully offline and avoids third-party calls.
 */
    private static final String BASE = "";
    static final int BUILD = BuildConfig.VERSION_CODE;
    static final String DISPLAY_NAME = "小迪桌面";
    static final String VERSION = BuildConfig.VERSION_NAME;
    private static final ScheduledExecutorService deadlines = Executors.newSingleThreadScheduledExecutor(new ThreadFactory() {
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
        this(str, new Transport() {
            @Override // com.kriszu.desktop.DriveApi.Transport
            public final JSONObject post(String str2, String str3, byte[] bArr) throws JSONException, IOException {
                return DriveApi.post(str2, str3, bArr);
            }
        });
    }

    DriveApi(String str, Transport transport) {
        this.packageName = str;
        this.transport = transport;
    }

    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static JSONObject post(String path, String contentType, byte[] body) throws JSONException, IOException {
        if (BASE.isEmpty()) {
            throw new IOException("remote service not configured");
        }
        final HttpURLConnection connection = (HttpURLConnection) new URL(BASE + path).openConnection();
        int timeoutMs = "driveNotice".equals(path) ? 3000
                : "driveSpm".equals(path) ? 5000
                : "driveUpdate".equals(path) ? 15000 : 30000;
        ScheduledFuture<?> deadline = deadlines.schedule(connection::disconnect, timeoutMs, TimeUnit.MILLISECONDS);
        try {
            connection.setConnectTimeout(Math.min(6000, timeoutMs));
            connection.setReadTimeout(Math.min(12000, timeoutMs));
            connection.setInstanceFollowRedirects(false);
            connection.setRequestMethod("POST");
            connection.setRequestProperty("Content-Type", contentType);
            connection.setRequestProperty("User-Agent", "XiaoDiDesktop/" + VERSION);
            connection.setDoOutput(true);
            connection.setFixedLengthStreamingMode(body.length);
            try (OutputStream out = connection.getOutputStream()) {
                out.write(body);
            }
            int responseCode = connection.getResponseCode();
            boolean strictOk = "driveSpm".equals(path) || "driveNotice".equals(path);
            boolean accepted = strictOk ? responseCode == 200 : (responseCode >= 200 && responseCode < 300);
            if (!accepted) {
                throw new IOException("HTTP " + responseCode);
            }
            try (InputStream in = connection.getInputStream()) {
                ByteArrayOutputStream buffer = new ByteArrayOutputStream();
                byte[] chunk = new byte[4096];
                int n;
                while ((n = in.read(chunk)) != -1) {
                    if (buffer.size() + n > 65536) {
                        throw new IOException("response size");
                    }
                    buffer.write(chunk, 0, n);
                }
                if (deadline.getDelay(TimeUnit.MILLISECONDS) <= 0L) {
                    throw new SocketTimeoutException();
                }
                return new JSONObject(buffer.toString("UTF-8"));
            }
        } finally {
            deadline.cancel(false);
            connection.disconnect();
        }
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
        JSONObject jSONObjectPut = identity().put("app", "xiaodi").put("schema_version", 2).put("session_id", batch.session).put("batch_id", batch.id).put("seq", batch.seq).put("sent_at", batch.sentAt).put("duration_delta_sec", batch.seconds).put("counts", jSONObject);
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
