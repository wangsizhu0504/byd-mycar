package com.kriszu.desktop;

import java.io.IOException;

final class VehicleLoadException extends IOException {
    VehicleLoadException(Exception exc) {
        super(exc);
    }
}
