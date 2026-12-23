package com.vino.car3dwall;

/** Compile-time stub. */
final class Reports {
    static final String WEBSITE = "https://github.com/wangsizhu0504/byd-mycar";
    enum Page { NONE, PACKING, CONFIRM, UPLOADING, SENT, FAILED, CHECKING, LATEST, UPDATE, CHECK_FAILED, OPEN_FAILED }
    volatile Page page = Page.NONE;
    String detail = "";
    final Announcements notices = null;

    UploadConfirmation prompt() { return null; }
    Journal.Archive preparedArchive() { return null; }
    static boolean awaitingUpload(Page page) { return false; }
    void prepare() {}
    void confirmUpload(UploadConfirmation c, long t) {}
    void dismiss() {}
    void check() {}
    void action() {}
    boolean openLink(String url) { return false; }
    void interaction() {}
    void settings() {}
    void tyres() {}
    void rotation() {}
}
