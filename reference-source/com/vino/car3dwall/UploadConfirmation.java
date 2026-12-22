package com.vino.car3dwall;

import java.util.concurrent.atomic.AtomicLong;

/* JADX INFO: loaded from: classes.dex */
final class UploadConfirmation {
    private final AtomicLong readyAt = new AtomicLong(Long.MAX_VALUE);

    UploadConfirmation() {
    }

    void presented(long j) {
        this.readyAt.compareAndSet(Long.MAX_VALUE, j + 420);
    }

    boolean accepts(long j) {
        long j2 = this.readyAt.get();
        return j2 != Long.MAX_VALUE && j >= j2;
    }

    static final class Selection {
        private Journal.Archive archive;
        final boolean includeVehicleDetails;
        private final UploadConfirmation prompt = new UploadConfirmation();
        private boolean valid = true;

        Selection(boolean z) {
            this.includeVehicleDetails = z;
        }

        boolean prepared(Journal.Archive archive) {
            if (!this.valid || this.archive != null || archive == null || archive.includeVehicleDetails != this.includeVehicleDetails) {
                return false;
            }
            this.archive = archive;
            return true;
        }

        void invalidate() {
            this.valid = false;
            this.archive = null;
        }

        Journal.Archive archive() {
            return this.archive;
        }

        UploadConfirmation prompt() {
            if (this.archive == null) {
                return null;
            }
            return this.prompt;
        }

        Journal.Archive take(UploadConfirmation uploadConfirmation, long j) {
            UploadConfirmation uploadConfirmation2;
            if (this.archive == null || uploadConfirmation != (uploadConfirmation2 = this.prompt) || !uploadConfirmation2.accepts(j)) {
                return null;
            }
            Journal.Archive archive = this.archive;
            invalidate();
            return archive;
        }
    }
}
