package com.vino.car3dwall;

import android.content.Context;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
final class BydReader {
    private static final String[] AREAS = {"LEFT_FRONT", "RIGHT_FRONT", "LEFT_REAR", "RIGHT_REAR"};
    private static final int[] TEMPERATURE_AREAS = {3, 1, 4, 2};
    private final int[] area;
    private final Device body;
    private final Device gearbox;
    private final Device instrument;
    private final int invalid;
    private final Device lights;
    private final Device tyres;

    static final class Device {
        static final int MISSING = Integer.MIN_VALUE;
        private Object api;
        boolean denied;
        private final Map<String, Method> methods = new HashMap();

        Device(Context context, String str) {
            try {
                this.api = Class.forName("android.hardware.bydauto." + str).getMethod("getInstance", Context.class).invoke(null, context);
            } catch (LinkageError | ReflectiveOperationException | RuntimeException e) {
                failure(e);
            }
        }

        Device(Object obj) {
            this.api = obj;
        }

        private void failure(Throwable th) {
            if (th instanceof InvocationTargetException) {
                th = th.getCause();
            }
            boolean z = (th instanceof SecurityException) || (th instanceof IllegalAccessException);
            this.denied = z;
            if (z) {
                this.api = null;
            }
        }

        int constant(String str, int i) {
            Object obj = this.api;
            if (obj == null) {
                return i;
            }
            try {
                return obj.getClass().getField(str).getInt(null);
            } catch (LinkageError | ReflectiveOperationException | RuntimeException unused) {
                return i;
            }
        }

        /* JADX WARN: Code duplicated, block: B:31:0x0067  */
        /* JADX WARN: Code duplicated, block: B:34:0x006f  */
        /* JADX WARN: Code duplicated, block: B:36:0x0073  */
        int read(String str, int... iArr) {
            if (this.api == null) {
                return MISSING;
            }
            try {
                if (!this.methods.containsKey(str)) {
                    Class<?> cls = this.api.getClass();
                    this.methods.put(str, iArr.length == 0 ? cls.getMethod(str, null) : cls.getMethod(str, Integer.TYPE));
                }
                Method method = this.methods.get(str);
                if (method == null) {
                    return MISSING;
                }
                Object objInvoke = iArr.length == 0 ? method.invoke(this.api, null) : method.invoke(this.api, Integer.valueOf(iArr[0]));
                return objInvoke instanceof Number ? ((Number) objInvoke).intValue() : MISSING;
            } catch (LinkageError e) {
                e = e;
                if (e instanceof InvocationTargetException) {
                    e = e.getCause();
                }
                if (!(e instanceof SecurityException) || (e instanceof IllegalAccessException)) {
                    this.denied = true;
                    this.methods.put(str, null);
                }
                return MISSING;
            } catch (NoSuchMethodException unused) {
                this.methods.put(str, null);
                return MISSING;
            } catch (ReflectiveOperationException e2) {
                e = e2;
                if (e instanceof InvocationTargetException) {
                    e = e.getCause();
                }
                if (!(e instanceof SecurityException)) {
                    this.denied = true;
                    this.methods.put(str, null);
                } else {
                    this.denied = true;
                    this.methods.put(str, null);
                }
                return MISSING;
            } catch (RuntimeException e3) {
                e = e3;
                if (e instanceof InvocationTargetException) {
                    e = e.getCause();
                }
                if (!(e instanceof SecurityException)) {
                    this.denied = true;
                    this.methods.put(str, null);
                } else {
                    this.denied = true;
                    this.methods.put(str, null);
                }
                return MISSING;
            }
        }
    }

    BydReader(Context context) {
        this(new Device(context, "bodywork.BYDAutoBodyworkDevice"), new Device(context, "light.BYDAutoLightDevice"), new Device(context, "tyre.BYDAutoTyreDevice"), new Device(context, "instrument.BYDAutoInstrumentDevice"), new Device(context, "gearbox.BYDAutoGearboxDevice"));
    }

    BydReader(Device device, Device device2, Device device3, Device device4, Device device5) {
        this.area = new int[4];
        this.body = device;
        this.lights = device2;
        this.tyres = device3;
        this.instrument = device4;
        this.gearbox = device5;
        for (int i = 0; i < 4; i++) {
            this.area[i] = device3.constant("TYRE_COMMAND_AREA_" + AREAS[i], i);
        }
        this.invalid = device3.constant("TYRE_COMMAND_INVALID_VALUE", -1);
    }

    boolean available() {
        return (this.body.api == null && this.lights.api == null && this.tyres.api == null && this.instrument.api == null && this.gearbox.api == null) ? false : true;
    }

    String status(int i) {
        boolean z = this.body.denied || this.lights.denied || this.tyres.denied || this.instrument.denied || this.gearbox.denied;
        if (i <= 0) {
            if (z) {
                return "权限受限";
            }
            return available() ? "无有效读数" : "接口不可用";
        }
        StringBuilder sb = new StringBuilder();
        sb.append(i);
        sb.append(" 项");
        sb.append(z ? " · 部分受限" : "");
        return sb.toString();
    }

    private static void put(Map<String, Number> map, String str, int i) {
        Number numberValue = Readings.value(str, Integer.valueOf(i));
        if (numberValue != null) {
            map.put(str, numberValue);
        }
    }

    Map<String, Number> read() {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        int i = 0;
        while (i < 4) {
            String str = CarState.SIDES[i];
            int i2 = i + 1;
            put(linkedHashMap, "body.doors." + str + ".state", this.body.read("getDoorState", i2));
            put(linkedHashMap, "body.windows." + str + ".position", this.body.read("getWindowOpenPercent", i2));
            int i3 = this.instrument.read("getWheelTemperature", TEMPERATURE_AREAS[i]);
            if (i3 >= 0 && i3 <= 150) {
                linkedHashMap.put("tyre." + str + ".temperature", Integer.valueOf(i3));
            }
            int i4 = this.tyres.read("getTyrePressureValue", this.area[i]);
            if (i4 > 0 && i4 != this.invalid && i4 < 4092) {
                linkedHashMap.put("tyre." + str + ".pressure", Double.valueOf(((double) i4) / 100.0d));
            }
            i = i2;
        }
        put(linkedHashMap, "body.tailgate.state", this.body.read("getDoorState", 6));
        put(linkedHashMap, "body.sunroof.position", this.body.read("getSunroofPosition", new int[0]));
        put(linkedHashMap, "light.side", this.lights.read("getLightStatus", 1));
        put(linkedHashMap, "light.lowBeam", this.lights.read("getLightStatus", 2));
        put(linkedHashMap, "light.highBeam", this.lights.read("getLightStatus", 3));
        put(linkedHashMap, "light.frontFog", this.lights.read("getLightStatus", 6));
        put(linkedHashMap, "light.rearFog", this.lights.read("getLightStatus", 7));
        put(linkedHashMap, "light.brake", this.lights.read("getStopLightState", new int[0]));
        put(linkedHashMap, "driving.gear", this.gearbox.read("getCurrentGear", new int[0]));
        put(linkedHashMap, "light.hazard", this.lights.read("getDoubleFlashLightState", new int[0]));
        int i5 = this.lights.read("getDayRunningLightState", new int[0]);
        if (i5 < 0) {
            i5 = this.lights.read("getDayTimeLightState", new int[0]);
        }
        put(linkedHashMap, "light.daytimeRunning", i5);
        int i6 = 1;
        while (i6 <= 2) {
            int i7 = this.lights.read("getTurnLightState", i6);
            if (i7 >= 1 && i7 <= 9) {
                linkedHashMap.put("light.turnSignal.".concat(i6 == 1 ? "left" : "right"), Integer.valueOf(i7 == 1 ? 0 : 1));
            }
            i6++;
        }
        return linkedHashMap;
    }
}
