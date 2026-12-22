package com.vino.car3dwall;

import java.net.URI;
import java.util.Set;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class Notice {
    final String body;
    final boolean forced;
    final String id;
    final String image;
    final String imageLink;
    final String label;
    final String level;
    final String link;
    final boolean once;
    final String title;

    private Notice(JSONObject jSONObject) {
        this.id = jSONObject.optString("id", "").trim();
        this.title = jSONObject.optString("title", "");
        this.body = jSONObject.optString("body", "");
        String strOptString = jSONObject.optString("level", "info");
        this.level = strOptString;
        boolean zEquals = strOptString.equals("force");
        this.forced = zEquals;
        this.once = strOptString.equals("info") && jSONObject.optBoolean("show_once");
        this.image = https(jSONObject.optString("image_url"));
        String strHttps = https(jSONObject.optString("link_url"));
        this.link = strHttps;
        String str = null;
        this.imageLink = zEquals ? null : https(jSONObject.optString("image_link_url"));
        String strTrim = jSONObject.isNull("link_text") ? "" : jSONObject.optString("link_text").trim();
        if (strHttps != null) {
            if (!strTrim.isEmpty()) {
                str = strTrim;
            } else if (zEquals) {
                str = "前往更新";
            }
        }
        this.label = str;
    }

    static Notice parse(JSONObject jSONObject) {
        boolean z;
        if (jSONObject == null) {
            return null;
        }
        Notice notice = new Notice(jSONObject);
        if (notice.id.isEmpty() || ((z = notice.forced) && notice.link == null)) {
            return null;
        }
        if (z || notice.level.equals("info") || notice.level.equals("important")) {
            return notice;
        }
        return null;
    }

    boolean shouldShow(Set<String> set) {
        return (this.once && set.contains(this.id)) ? false : true;
    }

    private static String https(String str) {
        try {
            URI uriCreate = URI.create(str);
            if (!"https".equalsIgnoreCase(uriCreate.getScheme()) || uriCreate.getHost() == null) {
                return null;
            }
            return str;
        } catch (IllegalArgumentException unused) {
            return null;
        }
    }
}
