package com.vino.car3dwall;

import android.content.res.AssetManager;
import android.opengl.GLES30;
import android.opengl.Matrix;
import android.os.SystemClock;
import android.util.Log;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.util.Iterator;
import java.util.List;
import org.json.JSONException;

/* JADX INFO: loaded from: classes.dex */
final class Renderer {
    private static final int ANISOTROPY = 34046;
    private static final byte[] BEAM_BOX = {0, 2, 3, 0, 3, 1, 4, 5, 7, 4, 7, 6, 0, 4, 6, 0, 6, 2, 1, 3, 7, 1, 7, 5, 0, 1, 5, 0, 5, 4, 2, 6, 7, 2, 7, 3};
    private static final float[][] HAN_REAR_LIGHTS = {new float[]{-2.305f, 0.945f, 0.646f, 0.13f, 3.0f, 0.0f}, new float[]{-2.199f, 0.929f, 0.764f, 0.12f, 3.0f, 0.0f}, new float[]{-2.362f, 0.953f, 0.514f, 0.14f, 3.0f, 1.0f}, new float[]{-2.283f, 0.957f, 0.725f, 0.18f, 4.0f, 0.0f}, new float[]{-2.412f, 0.975f, 0.44f, 0.18f, 4.0f, 1.0f}};
    private static final int MAX_ANISOTROPY = 34047;
    private static final int MESH_HAN_HIGH_BRAKE = 1;
    private static final int MESH_HAN_REAR_GLASS_DEPTH = 2;
    private static final int MESH_NORMAL = 0;
    private final AssetManager assets;
    private int backdrop;
    private GL.Program beam;
    private int beamVao;
    private int beamVbo;
    private BodyMotion body;
    private int buffer;
    private boolean cached;
    private float cover;
    private final Desk desk;
    private int environment;
    private Paints.Finish finish;
    private int frameH;
    private int frameW;
    private long frostUs;
    private GL.Program glass;
    private GL.Program glow;
    private int haloCount;
    private int haloVao;
    private int haloVbo;
    private boolean hanDmiRearLampTest;
    private int height;
    private Hud hud;
    private boolean lastCompact;
    private int[] maps;
    private boolean night;
    private String number;
    private final Orbit orbit;
    private GL.Program paint;
    private GL.Program plate;
    private int plateMap;
    private VehicleProfile profile;
    private GL.Program resolve;
    private long sceneUs;
    private int shade;
    private GL.Program shadow;
    private final GL.Program sky;
    private VehicleSource source;
    private int targetCover;
    private int theme;
    private int[] vaos;
    private Weather weather;
    private int width;
    private int writtenH;
    private int writtenW;
    private final SnowBudget snow = new SnowBudget();
    private final float[] pigment = new float[4];
    private final float[] model = new float[16];
    private final float[] mvp = new float[16];
    private final int[] target = new int[3];
    final MotionQuality budget = new MotionQuality();

    Renderer(AssetManager assetManager, Orbit orbit, Desk desk) throws IOException {
        this.assets = assetManager;
        this.orbit = orbit;
        this.desk = desk;
        synchronized (desk) {
            this.night = desk.night;
            this.theme = desk.theme;
        }
        this.hud = new Hud(assetManager, desk);
        this.sky = new GL.Program(assetManager, "screen", "scene");
        this.backdrop = GL.bitmap(Assets.image(assetManager.open(Desk.image(this.theme, this.night))), false, false);
        GLES30.glTexParameteri(3553, 10242, 10497);
    }

    void presented(long j) {
        this.hud.presented(j);
    }

    void upload(VehicleSource vehicleSource, VehicleProfile vehicleProfile) throws IOException {
        this.source = vehicleSource;
        this.profile = vehicleProfile;
        this.hanDmiRearLampTest = "han-dmi-2023".equals(vehicleProfile.id);
        this.beam = new GL.Program(this.assets, "beam", "beam");
        this.glow = new GL.Program(this.assets, "glow", "glow");
        this.paint = new GL.Program(this.assets, "car", "pbr");
        this.glass = new GL.Program(this.assets, "car", "glass");
        this.shadow = new GL.Program(this.assets, "quad", "shadow");
        this.plate = new GL.Program(this.assets, "quad", "plate");
        this.resolve = new GL.Program(this.assets, "screen", "resolve");
        this.environment = GL.data(34842, 6408, 5131, 384, 512, reflection());
        String str = this.desk.plate;
        this.number = str;
        this.plateMap = GL.bitmap(Hud.plate(this.assets, str), true, false);
        GLES30.glGenFramebuffers(MESH_HAN_HIGH_BRAKE, this.target, 0);
        this.target[MESH_HAN_HIGH_BRAKE] = GL.texture(false);
        GLES30.glTexParameteri(3553, 10241, 9728);
        GLES30.glTexParameteri(3553, 10240, 9728);
        this.target[MESH_HAN_REAR_GLASS_DEPTH] = GL.texture(false);
        light();
        checkUpload("setup");
        try {
            uploadVehicle();
        } catch (GpuAllocationException e) {
            throw e;
        } catch (Exception e2) {
            throw new VehicleLoadException(e2);
        }
    }

    static final class GpuAllocationException extends IllegalStateException {
        GpuAllocationException(String str) {
            super(str);
        }
    }

    private static void checkUpload(String str) {
        int iGlGetError = GLES30.glGetError();
        if (iGlGetError == 1285) {
            throw new GpuAllocationException(str + " GL_OUT_OF_MEMORY");
        }
        if (iGlGetError == 0) {
            return;
        }
        throw new IllegalStateException(str + " GL " + iGlGetError);
    }

    private static float mapFilter() {
        int[] iArr = new int[MESH_HAN_HIGH_BRAKE];
        GLES30.glGetIntegerv(33309, iArr, 0);
        for (int i = 0; i < iArr[0]; i += MESH_HAN_HIGH_BRAKE) {
            String strGlGetStringi = GLES30.glGetStringi(7939, i);
            if ("GL_EXT_texture_filter_anisotropic".equals(strGlGetStringi) || "GL_ARB_texture_filter_anisotropic".equals(strGlGetStringi)) {
                float[] fArr = {1.0f};
                GLES30.glGetFloatv(MAX_ANISOTROPY, fArr, 0);
                return Math.min(8.0f, fArr[0]);
            }
        }
        return 1.0f;
    }

    private void uploadVehicle() throws JSONException, IOException {
        char c;
        this.body = new BodyMotion(this.profile, this.night);
        this.shade = GL.data(33321, 6403, 5121, 500, 300, Assets.buffer(this.source.open(VehicleAsset.SHADOW, 0)));
        this.maps = new int[this.profile.maps];
        float fMapFilter = mapFilter();
        int i = 0;
        while (true) {
            int[] iArr = this.maps;
            if (i >= iArr.length) {
                break;
            }
            iArr[i] = GL.bitmap(Assets.image(this.source.open(VehicleAsset.MAP, i)), true, true);
            checkUpload("vehicle map");
            if (fMapFilter > 1.0f) {
                GLES30.glTexParameterf(3553, ANISOTROPY, fMapFilter);
            }
            i += MESH_HAN_HIGH_BRAKE;
        }
        this.buffer = GL.buffer(34962, Assets.buffer(this.source.open(VehicleAsset.GEOMETRY, 0)));
        int[] iArr2 = new int[this.profile.meshes.size()];
        this.vaos = iArr2;
        GLES30.glGenVertexArrays(iArr2.length, iArr2, 0);
        int i2 = 0;
        while (true) {
            c = 2;
            if (i2 >= this.vaos.length) {
                break;
            }
            VehicleProfile.Mesh mesh = this.profile.meshes.get(i2);
            GLES30.glBindVertexArray(this.vaos[i2]);
            GLES30.glBindBuffer(34963, this.buffer);
            GLES30.glEnableVertexAttribArray(0);
            GLES30.glVertexAttribPointer(0, 3, 5126, false, mesh.stride, mesh.pos);
            GLES30.glEnableVertexAttribArray(MESH_HAN_HIGH_BRAKE);
            GLES30.glVertexAttribPointer(MESH_HAN_HIGH_BRAKE, 3, 5120, true, mesh.stride, mesh.norm);
            if (mesh.uvType != 0) {
                GLES30.glEnableVertexAttribArray(MESH_HAN_REAR_GLASS_DEPTH);
                GLES30.glVertexAttribPointer(MESH_HAN_REAR_GLASS_DEPTH, MESH_HAN_REAR_GLASS_DEPTH, mesh.uvType, mesh.uvType != 5126 ? MESH_HAN_HIGH_BRAKE : false, mesh.stride, mesh.uv);
            }
            i2 += MESH_HAN_HIGH_BRAKE;
        }
        GLES30.glBindVertexArray(0);
        GLES30.glBindBuffer(34962, 0);
        this.shadow.use();
        GLES30.glUniform2fv(this.shadow.u("wheels"), 4, this.profile.wheels, 0);
        int size = this.profile.lights.halos.size() + (this.hanDmiRearLampTest ? HAN_REAR_LIGHTS.length * MESH_HAN_REAR_GLASS_DEPTH : 0);
        this.haloCount = size;
        FloatBuffer floatBufferAsFloatBuffer = ByteBuffer.allocateDirect(size * 44).order(ByteOrder.nativeOrder()).asFloatBuffer();
        Iterator<VehicleProfile.Halo> it = this.profile.lights.halos.iterator();
        while (true) {
            float f = 0.0f;
            if (!it.hasNext()) {
                break;
            }
            VehicleProfile.Halo next = it.next();
            FloatBuffer floatBufferPut = floatBufferAsFloatBuffer.put(next.pos[0]).put(next.pos[MESH_HAN_HIGH_BRAKE]).put(next.pos[MESH_HAN_REAR_GLASS_DEPTH]).put(next.size).put(next.turnPos[0]).put(next.turnPos[MESH_HAN_HIGH_BRAKE]).put(next.turnPos[MESH_HAN_REAR_GLASS_DEPTH]).put(next.turnMask).put(next.kind).put(next.side);
            if ("trunk".equals(next.parent)) {
                f = 1.0f;
            }
            floatBufferPut.put(f);
        }
        if (this.hanDmiRearLampTest) {
            float[][] fArr = HAN_REAR_LIGHTS;
            int length = fArr.length;
            int i3 = 0;
            while (i3 < length) {
                float[] fArr2 = fArr[i3];
                int i4 = -1;
                while (i4 <= MESH_HAN_HIGH_BRAKE) {
                    float f2 = i4;
                    float f3 = fArr2[c] * f2;
                    floatBufferAsFloatBuffer.put(fArr2[0]).put(fArr2[MESH_HAN_HIGH_BRAKE]).put(f3).put(fArr2[3]).put(fArr2[0]).put(fArr2[MESH_HAN_HIGH_BRAKE]).put(f3).put(0.0f).put(fArr2[4]).put(f2).put(fArr2[5]);
                    i4 += MESH_HAN_REAR_GLASS_DEPTH;
                    c = 2;
                }
                i3 += MESH_HAN_HIGH_BRAKE;
                c = 2;
            }
        }
        floatBufferAsFloatBuffer.flip();
        int[] iArr3 = new int[MESH_HAN_HIGH_BRAKE];
        GLES30.glGenVertexArrays(MESH_HAN_HIGH_BRAKE, iArr3, 0);
        int i5 = iArr3[0];
        this.haloVao = i5;
        GLES30.glBindVertexArray(i5);
        GLES30.glGenBuffers(MESH_HAN_HIGH_BRAKE, iArr3, 0);
        int i6 = iArr3[0];
        this.haloVbo = i6;
        GLES30.glBindBuffer(34962, i6);
        GLES30.glBufferData(34962, this.haloCount * 44, floatBufferAsFloatBuffer, 35044);
        GLES30.glEnableVertexAttribArray(0);
        GLES30.glVertexAttribPointer(0, 4, 5126, false, 44, 0);
        GLES30.glEnableVertexAttribArray(MESH_HAN_HIGH_BRAKE);
        GLES30.glVertexAttribPointer(MESH_HAN_HIGH_BRAKE, 4, 5126, false, 44, 16);
        GLES30.glEnableVertexAttribArray(MESH_HAN_REAR_GLASS_DEPTH);
        GLES30.glVertexAttribPointer(MESH_HAN_REAR_GLASS_DEPTH, 3, 5126, false, 44, 32);
        GLES30.glBindVertexArray(0);
        GLES30.glBindBuffer(34962, 0);
        uploadBeams();
        checkUpload("vehicle");
    }

    private void uploadBeams() {
        float[] fArr = this.profile.lights.beamOrigins;
        ByteBuffer byteBufferOrder = ByteBuffer.allocateDirect(BEAM_BOX.length * 48).order(ByteOrder.nativeOrder());
        for (int i = 0; i < 6; i += 3) {
            float f = fArr[i];
            float f2 = fArr[i + MESH_HAN_HIGH_BRAKE];
            float f3 = fArr[i + MESH_HAN_REAR_GLASS_DEPTH];
            byte[] bArr = BEAM_BOX;
            int length = bArr.length;
            for (int i2 = 0; i2 < length; i2 += MESH_HAN_HIGH_BRAKE) {
                byte b = bArr[i2];
                byteBufferOrder.putFloat(((b & 1) * 5.4f) + f).putFloat(((b >> 1) & MESH_HAN_HIGH_BRAKE) * 1.22f).putFloat((f3 - 1.02f) + ((b >> 2) * 2.04f));
                byteBufferOrder.putFloat(f).putFloat(f2).putFloat(f3);
            }
        }
        byteBufferOrder.flip();
        int[] iArr = new int[MESH_HAN_HIGH_BRAKE];
        GLES30.glGenVertexArrays(MESH_HAN_HIGH_BRAKE, iArr, 0);
        int i3 = iArr[0];
        this.beamVao = i3;
        GLES30.glBindVertexArray(i3);
        this.beamVbo = GL.buffer(34962, byteBufferOrder);
        GLES30.glEnableVertexAttribArray(0);
        GLES30.glVertexAttribPointer(0, 3, 5126, false, 24, 0);
        GLES30.glEnableVertexAttribArray(MESH_HAN_HIGH_BRAKE);
        GLES30.glVertexAttribPointer(MESH_HAN_HIGH_BRAKE, 3, 5126, false, 24, 12);
        GLES30.glBindVertexArray(0);
        GLES30.glBindBuffer(34962, 0);
    }

    void releaseModel() {
        GL.unbind();
        GLES30.glBindVertexArray(0);
        int[] iArr = this.vaos;
        if (iArr != null) {
            GLES30.glDeleteVertexArrays(iArr.length, iArr, 0);
        }
        int i = this.haloVao;
        if (i != 0) {
            GLES30.glDeleteVertexArrays(MESH_HAN_HIGH_BRAKE, new int[]{i}, 0);
        }
        int i2 = this.beamVao;
        if (i2 != 0) {
            GLES30.glDeleteVertexArrays(MESH_HAN_HIGH_BRAKE, new int[]{i2}, 0);
        }
        GLES30.glDeleteBuffers(3, new int[]{this.buffer, this.haloVbo, this.beamVbo}, 0);
        this.beamVbo = 0;
        this.beamVao = 0;
        GLES30.glDeleteFramebuffers(MESH_HAN_HIGH_BRAKE, this.target, 0);
        Weather weather = this.weather;
        if (weather != null) {
            weather.close();
        }
        int[] iArr2 = this.maps;
        if (iArr2 != null) {
            GLES30.glDeleteTextures(iArr2.length, iArr2, 0);
        }
        int[] iArr3 = this.target;
        GLES30.glDeleteTextures(5, new int[]{iArr3[MESH_HAN_HIGH_BRAKE], iArr3[MESH_HAN_REAR_GLASS_DEPTH], this.environment, this.shade, this.plateMap}, 0);
        GL.Program[] programArr = {this.paint, this.glass, this.shadow, this.plate, this.resolve, this.beam, this.glow};
        for (int i3 = 0; i3 < 7; i3 += MESH_HAN_HIGH_BRAKE) {
            GL.Program program = programArr[i3];
            if (program != null) {
                program.close();
            }
        }
        this.glow = null;
        this.beam = null;
        this.resolve = null;
        this.plate = null;
        this.shadow = null;
        this.glass = null;
        this.paint = null;
        this.snow.reset();
        this.weather = null;
        this.body = null;
        this.maps = null;
        this.vaos = null;
        int[] iArr4 = this.target;
        this.haloCount = 0;
        this.haloVbo = 0;
        this.haloVao = 0;
        this.plateMap = 0;
        this.shade = 0;
        this.environment = 0;
        this.buffer = 0;
        iArr4[MESH_HAN_REAR_GLASS_DEPTH] = 0;
        iArr4[MESH_HAN_HIGH_BRAKE] = 0;
        iArr4[0] = 0;
        this.writtenH = 0;
        this.writtenW = 0;
        this.lastCompact = false;
        this.cached = false;
        this.budget.begin(false);
        this.cover = 0.0f;
    }

    void close() {
        releaseModel();
        this.hud.close();
        this.sky.close();
        GLES30.glDeleteTextures(MESH_HAN_HIGH_BRAKE, new int[]{this.backdrop}, 0);
    }

    private static void lamp(GL.Program program, String str, int i, float f) {
        float[] fArr = new float[3];
        for (int i2 = 0; i2 < 3; i2 += MESH_HAN_HIGH_BRAKE) {
            double d = ((double) ((i >> (16 - (i2 * 8))) & 255)) / 255.0d;
            fArr[i2] = ((float) (d <= 0.04045d ? d / 12.92d : Math.pow((d + 0.055d) / 1.055d, 2.4d))) * f;
        }
        program.vec3(str, fArr);
    }

    private ByteBuffer reflection() throws IOException {
        ByteBuffer byteBufferBuffer = Assets.buffer(this.assets.open(this.night ? "reflection-night.bin" : "reflection.bin"));
        if (byteBufferBuffer.remaining() == 1572864) {
            return byteBufferBuffer;
        }
        throw new IOException("invalid CubeUV reflection size");
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    private void light() {
        int i;
        int i2;
        int i3;
        int i4;
        float f;
        this.paint.use();
        this.paint.integer("envMap", MESH_HAN_HIGH_BRAKE);
        boolean z = false;
        GLES30.glUniform2fv(this.paint.u("paintTail"), MESH_HAN_HIGH_BRAKE, this.profile.paintTail, 0);
        this.paint.integer("night", this.night ? 1 : 0);
        this.paint.scalar("intensity", this.night ? 0.64f : 0.61f);
        this.paint.scalar("toneMappingExposure", this.night ? 0.96f : 1.1f);
        boolean z2 = this.night;
        Object[] objArr = (z2 || this.theme != MESH_HAN_HIGH_BRAKE) ? false : MESH_HAN_HIGH_BRAKE;
        if (!z2 && this.theme == MESH_HAN_REAR_GLASS_DEPTH) {
            z = MESH_HAN_HIGH_BRAKE;
        }
        float f2 = (objArr == true || z) ? 0.4f : 0.7f;
        float f3 = (objArr == true || z) ? 0.46f : 0.52f;
        GL.Program program = this.paint;
        if (z2) {
            i = 15002879;
        } else if (objArr == true) {
            i = 16773595;
        } else {
            i = z ? 16775925 : 14543103;
        }
        lamp(program, "lamps[0]", i, z2 ? 0.37f : 1.8f);
        GL.Program program2 = this.paint;
        boolean z3 = this.night;
        if (z3) {
            i2 = 16775669;
        } else if (objArr == true) {
            i2 = 16766627;
        } else {
            i2 = z ? 16770765 : 16775925;
        }
        float f4 = 1.3f;
        lamp(program2, "lamps[1]", i2, z3 ? 0.25f : 1.3f);
        GL.Program program3 = this.paint;
        boolean z4 = this.night;
        if (z4) {
            i3 = 13950968;
        } else {
            i3 = objArr != false ? 16771270 : 16775925;
        }
        lamp(program3, "lamps[2]", i3, z4 ? 0.08f : f2);
        GL.Program program4 = this.paint;
        boolean z5 = this.night;
        int i5 = z5 ? 14869741 : 16775925;
        if (z5) {
            f2 = 0.08f;
        }
        lamp(program4, "lamps[3]", i5, f2);
        GL.Program program5 = this.paint;
        boolean z6 = this.night;
        lamp(program5, "ambientTop", z6 ? 14609407 : 14609146, z6 ? 0.3f : f3);
        GL.Program program6 = this.paint;
        boolean z7 = this.night;
        if (z7) {
            i4 = 8751771;
        } else if (objArr == true) {
            i4 = 15319711;
        } else {
            i4 = z ? 13887999 : 6646167;
        }
        if (z7) {
            f3 = 0.3f;
        }
        lamp(program6, "ambientLow", i4, f3);
        this.glass.use();
        this.glass.scalar("night", this.night ? 1.0f : 0.0f);
        GL.Program program7 = this.glass;
        int i6 = this.theme;
        if (i6 == MESH_HAN_REAR_GLASS_DEPTH) {
            f4 = 0.2f;
        } else if (i6 != MESH_HAN_HIGH_BRAKE) {
            f4 = 1.0f;
        }
        program7.scalar("amber", f4);
        this.shadow.use();
        GL.Program program8 = this.shadow;
        if (this.night) {
            f = 0.054f;
        } else if (objArr == true) {
            f = 0.225f;
        } else {
            f = z ? 0.16f : 0.115f;
        }
        program8.scalar("sun", f);
    }

    boolean resize(int i, int i2) {
        boolean z = this.desk.hd;
        if (this.width == i && this.height == i2 && this.budget.hd == z) {
            return false;
        }
        this.width = i;
        this.height = i2;
        this.cached = false;
        this.snow.reset();
        int[] iArr = new int[MESH_HAN_REAR_GLASS_DEPTH];
        int[] iArr2 = new int[MESH_HAN_HIGH_BRAKE];
        GLES30.glGetIntegerv(3379, iArr2, 0);
        GLES30.glGetIntegerv(3386, iArr, 0);
        this.budget.configure(i, i2, Math.min(iArr[0], iArr2[0]), Math.min(iArr[MESH_HAN_HIGH_BRAKE], iArr2[0]), z);
        this.frameW = this.budget.maxWidth();
        this.frameH = this.budget.maxHeight();
        StringBuilder sb = new StringBuilder();
        sb.append(z ? "HD" : "Balanced");
        sb.append(" render=");
        sb.append(this.frameW);
        sb.append("x");
        sb.append(this.frameH);
        Log.i("HanRender", sb.toString());
        if (this.writtenW != 0) {
            allocateFrame();
        }
        return true;
    }

    private void allocateFrame() {
        GLES30.glBindTexture(3553, this.target[MESH_HAN_REAR_GLASS_DEPTH]);
        GLES30.glTexImage2D(3553, 0, 32856, this.frameW, this.frameH, 0, 6408, 5121, null);
        checkUpload("scene color");
        GLES30.glBindTexture(3553, this.target[MESH_HAN_HIGH_BRAKE]);
        GLES30.glTexImage2D(3553, 0, 33190, this.frameW, this.frameH, 0, 6402, 5125, null);
        checkUpload("scene depth");
        GLES30.glBindFramebuffer(36160, this.target[0]);
        GLES30.glFramebufferTexture2D(36160, 36064, 3553, this.target[MESH_HAN_REAR_GLASS_DEPTH], 0);
        GLES30.glFramebufferTexture2D(36160, 36096, 3553, this.target[MESH_HAN_HIGH_BRAKE], 0);
        int iGlCheckFramebufferStatus = GLES30.glCheckFramebufferStatus(36160);
        GLES30.glBindFramebuffer(36160, 0);
        if (iGlCheckFramebufferStatus == 36053) {
            return;
        }
        throw new GpuAllocationException("scene framebuffer " + iGlCheckFramebufferStatus);
    }

    int renderedWidth() {
        return this.writtenW;
    }

    int renderedHeight() {
        return this.writtenH;
    }

    boolean usedCompact() {
        return this.lastCompact;
    }

    int frameKiB() {
        return ((this.frameW * this.frameH) * 8) / 1024;
    }

    int scene() {
        return this.theme;
    }

    boolean isNight() {
        return this.night;
    }

    boolean weatherActive() {
        Weather weather = this.weather;
        return (weather == null || weather.frozen()) ? false : true;
    }

    private boolean balancedSnow() {
        return (this.theme != MESH_HAN_REAR_GLASS_DEPTH || this.budget.hd || this.weather == null) ? false : true;
    }

    boolean weatherDue(long j, long j2) {
        if (this.weather != null && !this.budget.hd) {
            Weather weather = this.weather;
            if (balancedSnow()) {
                j = j2;
            }
            if (!weather.due(j)) {
                return false;
            }
        }
        return true;
    }

    void pause() {
        this.budget.begin(false);
        if (balancedSnow()) {
            this.cached = false;
        }
        this.snow.reset();
        Weather weather = this.weather;
        if (weather != null) {
            weather.pause();
        }
    }

    void background(boolean z, boolean z2) {
        GLES30.glViewport(0, 0, this.width, this.height);
        drawSky();
        if (z2 && this.desk.unlocked) {
            if (this.desk.agreed && this.desk.reports.notices.active == null) {
                return;
            }
            this.hud.draw(this.width, this.height, z, false);
        }
    }

    private void drawSky() {
        GLES30.glDisable(3042);
        GLES30.glDisable(2929);
        GLES30.glDisable(2884);
        this.sky.use();
        GLES30.glUniformMatrix3fv(this.sky.u("basis"), MESH_HAN_HIGH_BRAKE, false, this.orbit.basis, 0);
        GLES30.glUniform4fv(this.sky.u("lens"), MESH_HAN_HIGH_BRAKE, this.orbit.lens, 0);
        GLES30.glBindTexture(3553, this.backdrop);
        GLES30.glDrawArrays(4, 0, 3);
    }

    private void ground() {
        this.shadow.use();
        GLES30.glBindTexture(3553, this.shade);
        Matrix.setIdentityM(this.model, 0);
        Matrix.translateM(this.model, 0, 0.0f, 0.002f, 0.0f);
        Matrix.rotateM(this.model, 0, -90.0f, 1.0f, 0.0f, 0.0f);
        Matrix.scaleM(this.model, 0, 10.0f, 6.0f, 1.0f);
        quad(this.shadow);
    }

    private void quad(GL.Program program) {
        Matrix.multiplyMM(this.mvp, 0, this.orbit.vp, 0, this.model, 0);
        program.matrix("mvp", this.mvp);
        GLES30.glDrawArrays(5, 0, 4);
    }

    private void plates() {
        this.plate.use();
        if (this.night) {
            this.plate.vec3("tint", new float[]{0.42f, 0.46f, 0.54f});
        } else {
            int i = this.theme;
            if (i == MESH_HAN_HIGH_BRAKE) {
                this.plate.vec3("tint", new float[]{0.96f, 0.91f, 0.85f});
            } else if (i == MESH_HAN_REAR_GLASS_DEPTH) {
                this.plate.vec3("tint", new float[]{0.93f, 0.95f, 0.98f});
            } else {
                this.plate.vec3("tint", new float[]{0.92f, 0.94f, 0.97f});
            }
        }
        GLES30.glBindVertexArray(0);
        GLES30.glDisable(2884);
        GLES30.glBindTexture(3553, this.plateMap);
        VehicleProfile.Plate[] plateArr = this.profile.plates;
        int length = plateArr.length;
        for (int i2 = 0; i2 < length; i2 += MESH_HAN_HIGH_BRAKE) {
            VehicleProfile.Plate plate = plateArr[i2];
            System.arraycopy(this.body.partTransform(plate.parent), 0, this.model, 0, 16);
            Matrix.translateM(this.model, 0, plate.pos[0], plate.pos[MESH_HAN_HIGH_BRAKE], plate.pos[MESH_HAN_REAR_GLASS_DEPTH]);
            Matrix.rotateM(this.model, 0, plate.yaw, 0.0f, 1.0f, 0.0f);
            Matrix.rotateM(this.model, 0, plate.pitch, 1.0f, 0.0f, 0.0f);
            Matrix.scaleM(this.model, 0, plate.width, plate.height, 1.0f);
            quad(this.plate);
        }
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    private void material(VehicleProfile.Mesh mesh) {
        this.paint.integer("hasMap", mesh.tex >= 0 ? MESH_HAN_HIGH_BRAKE : 0);
        if (mesh.tex >= 0) {
            GLES30.glBindTexture(3553, this.maps[mesh.tex]);
        }
        boolean z = mesh.bodyPaint;
        GLES30.glUniform4fv(this.paint.u("factor"), MESH_HAN_HIGH_BRAKE, z ? this.pigment : mesh.color, 0);
        float f = 0.0f;
        GLES30.glUniform4f(this.paint.u("surface"), z ? this.finish.metalness : mesh.metal, z ? this.finish.roughness : mesh.rough, z ? this.finish.coat() : 0.0f, z ? 1.0f : 0.0f);
        this.paint.scalar("cover", z ? this.cover : 0.0f);
        this.paint.integer("strip", mesh.strip ? 1 : 0);
        this.paint.scalar("stripX", mesh.stripX);
        int iU = this.paint.u("emission");
        CarState carState = this.body.state;
        if (this.body.blink && mesh.turnSide != 0 && (mesh.turnSide >= 0 ? carState.right : carState.left)) {
            this.paint.integer("strip", 0);
            GLES30.glUniform4f(iU, 1.0f, 0.47f, 0.008f, 1.0f);
        }
        String str = mesh.emitRole;
        str.hashCode();
        switch (str) {
            case "frontFog":
                GLES30.glUniform4f(iU, 0.98f, 0.93f, 0.8f, carState.frontFog ? 1.0f : 0.0f);
                break;
            case "marker":
                GLES30.glUniform4f(iU, 0.66f, 0.88f, 1.0f, this.body.markerLevel());
                break;
            case "highBrake":
            case "brake":
                GLES30.glUniform4f(iU, 1.0f, 0.24f, 0.18f, this.body.brakeLit ? 1.0f : 0.0f);
                break;
            case "tailBrake":
                if (!this.body.brakeLit) {
                    GLES30.glUniform4f(iU, 1.0f, 0.045f, 0.073f, this.body.markerLevel());
                    break;
                } else {
                    GLES30.glUniform4f(iU, 1.0f, 0.24f, 0.18f, 1.0f);
                    break;
                }
                break;
            case "beam":
                GLES30.glUniform4f(iU, 1.0f, 1.0f, 1.0f, this.body.value[10]);
                break;
            case "tail":
                GLES30.glUniform4f(iU, 1.0f, 0.045f, 0.073f, this.body.markerLevel());
                break;
            case "strip":
            case "daylight":
                if (this.body.daylightLit()) {
                    f = mesh.strip ? 1.0f : 0.94f;
                }
                GLES30.glUniform4f(iU, 0.94f, 1.0f, 1.0f, f);
                break;
            case "rearFog":
                GLES30.glUniform4f(iU, 1.0f, 0.075f, 0.045f, carState.rearFogFor(this.profile.id) ? 1.0f : 0.0f);
                break;
            case "reverse":
                GLES30.glUniform4f(iU, 1.0f, 1.0f, 1.0f, carState.reverse ? 1.0f : 0.0f);
                break;
            default:
                GLES30.glUniform4f(iU, 0.0f, 0.0f, 0.0f, 0.0f);
                break;
        }
    }

    private void drawMeshes(boolean z, boolean z2, boolean z3) {
        drawMeshes(z, z2, z3, 0);
    }

    /* JADX WARN: Code duplicated, block: B:95:0x018e  */
    /* JADX WARN: Multi-variable type inference failed */
    private void drawMeshes(boolean z, boolean z2, boolean z3, int i) {
        char c;
        boolean z4 = z2;
        int i2 = i;
        GL.Program program = z3 ? this.glass : this.paint;
        program.use();
        program.matrix("vp", this.orbit.vp);
        program.vec3("camera", this.orbit.eye);
        program.matrix("part", this.body.identity);
        char c2 = 0;
        if (z3) {
            program.scalar("cut", 3.0f);
            program.scalar("cover", this.cover);
        }
        int i3 = MESH_HAN_HIGH_BRAKE;
        GLES30.glDepthMask((i2 == MESH_HAN_HIGH_BRAKE || (z4 && !z3)) ? false : MESH_HAN_HIGH_BRAKE);
        int i4 = 0;
        while (i4 < this.vaos.length) {
            VehicleProfile.Mesh mesh = this.profile.meshes.get(i4);
            if (mesh.blend == z4 && mesh.glass == z3 && (i2 != i3 || "highBrake".equals(mesh.emitRole))) {
                int i5 = (z3 && mesh.frostRole == MESH_HAN_REAR_GLASS_DEPTH && "Body_Windshield_Rear".equals(mesh.name)) ? i3 : 0;
                if (i2 == MESH_HAN_REAR_GLASS_DEPTH && i5 == 0) {
                    c = c2;
                } else {
                    if (z3 && i2 == 0 && this.hanDmiRearLampTest && this.body.brakeLit) {
                        GLES30.glDepthMask(i5 ^ MESH_HAN_HIGH_BRAKE);
                    }
                    int i6 = z ? mesh.compact : mesh.count;
                    if (i6 == 0) {
                        c = c2;
                    } else {
                        int i7 = mesh.first;
                        if (z && mesh.compact != mesh.count) {
                            i7 += mesh.count * (mesh.type == 5125 ? 4 : MESH_HAN_REAR_GLASS_DEPTH);
                        }
                        if (mesh.twoSided) {
                            GLES30.glDisable(2884);
                        } else {
                            GLES30.glEnable(2884);
                        }
                        GLES30.glBindVertexArray(this.vaos[i4]);
                        program.vec3("offset", mesh.offset);
                        if (z3) {
                            program.integer("frostRole", mesh.frostRole);
                        } else {
                            material(mesh);
                        }
                        List<BodyMotion.Slice> list = this.body.sections.get(i4);
                        if (!this.body.exposed || list.isEmpty()) {
                            c = c2;
                            GLES30.glDrawElements(4, i6, mesh.type, i7);
                        } else {
                            int i8 = mesh.type == 5125 ? 4 : MESH_HAN_REAR_GLASS_DEPTH;
                            int i9 = 0;
                            for (BodyMotion.Slice slice : list) {
                                if (slice.first > i9) {
                                    GLES30.glDrawElements(4, slice.first - i9, mesh.type, (i9 * i8) + i7);
                                }
                                program.matrix("part", this.body.transforms[slice.part]);
                                if (z3 && mesh.windowIndex >= 0) {
                                    program.scalar("cut", mesh.windowTop + ((mesh.windowBottom - mesh.windowTop) * this.body.value[mesh.windowIndex + 4]));
                                }
                                GLES30.glDrawElements(4, slice.count, mesh.type, (slice.first * i8) + i7);
                                i9 = slice.first + slice.count;
                                program.matrix("part", this.body.identity);
                                if (z3) {
                                    program.scalar("cut", 3.0f);
                                }
                                c2 = 0;
                            }
                            c = c2;
                            if (i9 < i6) {
                                GLES30.glDrawElements(4, i6 - i9, mesh.type, i7 + (i8 * i9));
                            }
                        }
                    }
                }
            } else {
                c = c2;
            }
            i4 += MESH_HAN_HIGH_BRAKE;
            i2 = i;
            c2 = c;
            i3 = MESH_HAN_HIGH_BRAKE;
            z4 = z2;
        }
    }

    private void hanBrakeBehindGlass(boolean z) {
        if (this.hanDmiRearLampTest && this.body.brakeLit) {
            GLES30.glDepthFunc(515);
            GLES30.glBlendColor(0.0f, 0.0f, 0.0f, (this.night ? 0.28f : 0.38f) * (1.0f - (this.cover * 0.45f)));
            GLES30.glBlendFunc(32771, 32772);
            drawMeshes(z, false, false, MESH_HAN_HIGH_BRAKE);
            GLES30.glBlendFunc(770, 771);
            GLES30.glColorMask(false, false, false, false);
            drawMeshes(z, true, true, MESH_HAN_REAR_GLASS_DEPTH);
            GLES30.glColorMask(true, true, true, true);
            GLES30.glDepthFunc(513);
        }
    }

    private void enableWeather() throws IOException {
        if (this.weather == null) {
            this.weather = new Weather(this.assets, this.source, this.profile.lights.weatherLamp);
            checkUpload("weather");
        }
        this.weather.init(this.theme);
    }

    private void updateOptions(long j, long j2, int i) throws IOException {
        int i2;
        boolean z;
        Paints.Finish finish;
        Weather weather;
        synchronized (this.desk) {
            i2 = this.desk.theme;
            z = this.desk.night;
            finish = this.desk.paint;
        }
        int iRound = 0;
        boolean z2 = this.theme != i2 ? MESH_HAN_HIGH_BRAKE : false;
        boolean z3 = this.night != z ? MESH_HAN_HIGH_BRAKE : false;
        if (z2 || z3) {
            this.theme = i2;
            this.night = z;
            this.snow.reset();
            GLES30.glDeleteTextures(MESH_HAN_HIGH_BRAKE, new int[]{this.backdrop}, 0);
            this.backdrop = GL.bitmap(Assets.image(this.assets.open(Desk.image(this.theme, this.night))), false, false);
            GLES30.glTexParameteri(3553, 10242, 10497);
            checkUpload("landscape");
            if (z3) {
                GLES30.glBindTexture(3553, this.environment);
                GLES30.glTexSubImage2D(3553, 0, 0, 0, 384, 512, 6408, 5131, reflection());
                checkUpload("reflection");
            }
            light();
            this.cached = false;
        }
        if (this.theme == 0) {
            Weather weather2 = this.weather;
            if (weather2 != null) {
                weather2.close();
                this.weather = null;
            }
        } else if (z2 || this.weather == null) {
            enableWeather();
        }
        Paints.Finish finish2 = this.finish;
        if (finish2 != finish) {
            if (finish2 == null || finish2.rgb != finish.rgb) {
                int i3 = finish.rgb;
                for (int i4 = 0; i4 < 3; i4 += MESH_HAN_HIGH_BRAKE) {
                    double d = ((double) ((i3 >> (16 - (i4 * 8))) & 255)) / 255.0d;
                    this.pigment[i4] = (float) (d <= 0.04045d ? d / 12.92d : Math.pow((d + 0.055d) / 1.055d, 2.4d));
                }
                this.pigment[3] = 1.0f;
            }
            this.finish = finish;
            this.cached = false;
        }
        if (!this.number.equals(this.desk.plate)) {
            this.number = this.desk.plate;
            GLES30.glDeleteTextures(MESH_HAN_HIGH_BRAKE, new int[]{this.plateMap}, 0);
            this.plateMap = GL.bitmap(Hud.plate(this.assets, this.number), true, false);
            checkUpload("plate");
            this.cached = false;
        }
        Weather weather3 = this.weather;
        if (weather3 != null) {
            weather3.advance(balancedSnow() ? j2 : j, this.budget.hd, this.orbit, this.height, i);
        }
        if (this.theme == MESH_HAN_REAR_GLASS_DEPTH && (weather = this.weather) != null) {
            iRound = Math.round(weather.cover() * 255.0f);
        }
        this.targetCover = iRound;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    private void halos() {
        float f;
        GLES30.glDepthMask(false);
        GLES30.glBlendFunc(770, MESH_HAN_HIGH_BRAKE);
        this.glow.use();
        this.glow.matrix("vp", this.orbit.vp);
        this.glow.matrix("lid", this.body.partTransform("trunk"));
        this.glow.vec3("eye", this.orbit.eye);
        this.glow.scalar("focal", this.writtenH / (this.orbit.lens[MESH_HAN_HIGH_BRAKE] * 2.0f));
        CarState carState = this.body.state;
        float f2 = this.body.value[10];
        int iU = this.glow.u("lights");
        float f3 = this.body.daylightLit() ? 1.0f : 0.0f;
        float fMarkerLevel = this.body.markerLevel();
        if (this.hanDmiRearLampTest && this.body.brakeLit) {
            f = this.night ? 0.62f : 0.76f;
        } else {
            f = 0.0f;
        }
        GLES30.glUniform4f(iU, f2, f3, fMarkerLevel, f);
        this.glow.integer("hanDmiRearLampTest", this.hanDmiRearLampTest ? 1 : 0);
        GLES30.glUniform2f(this.glow.u("flash"), (this.body.blink && carState.left) ? 1.0f : 0.0f, (this.body.blink && carState.right) ? 1.0f : 0.0f);
        GLES30.glBindVertexArray(this.haloVao);
        GLES30.glDrawArrays(0, 0, this.haloCount);
        GLES30.glBindVertexArray(0);
    }

    private void shafts() {
        if (this.body.value[10] <= 0.0f) {
            return;
        }
        GLES30.glEnable(2884);
        GLES30.glBlendFunc(770, MESH_HAN_HIGH_BRAKE);
        this.beam.use();
        this.beam.matrix("vp", this.orbit.vp);
        this.beam.vec3("cameraPosition", this.orbit.eye);
        this.beam.scalar("headlights", this.body.value[10]);
        this.beam.scalar("high", this.body.state.lamps == MESH_HAN_REAR_GLASS_DEPTH ? 1.0f : 0.0f);
        this.beam.integer("samples", this.budget.samples());
        GLES30.glBindVertexArray(this.beamVao);
        GLES30.glDrawArrays(4, 0, BEAM_BOX.length * MESH_HAN_REAR_GLASS_DEPTH);
        GLES30.glBindVertexArray(0);
    }

    boolean render(boolean z, boolean z2, boolean z3, boolean z4, long j, long j2, int i, boolean z5) throws IOException {
        boolean z6;
        updateOptions(j, j2, i);
        boolean z7 = this.body.blink;
        boolean z8 = this.body.brakeLit;
        CarState carState = this.body.state;
        boolean zStep = this.body.step(this.desk.state, this.night, j);
        boolean z9 = false;
        if (carState != this.body.state && !this.body.state.sameReadings(carState)) {
            this.cached = false;
        }
        if (zStep || carState.lamps != this.body.state.lamps || z8 != this.body.brakeLit || ((this.body.state.left || this.body.state.right) && z7 != this.body.blink)) {
            this.cached = false;
        }
        this.budget.begin(z2, z3);
        boolean z10 = this.body.exposed;
        if (!z10 && zStep) {
            for (int i2 = 0; i2 < 10; i2 += MESH_HAN_HIGH_BRAKE) {
                z10 |= this.body.goal[i2] > 0.0f ? MESH_HAN_HIGH_BRAKE : false;
            }
        }
        boolean zCompact = this.budget.compact(z10);
        this.frostUs = 0L;
        this.sceneUs = 0L;
        boolean z11 = (this.cached && z4 && !z2) ? false : MESH_HAN_HIGH_BRAKE;
        int iRound = Math.round(this.cover * 255.0f);
        if (!balancedSnow() || this.snow.inline(j, iRound, this.targetCover, z11)) {
            z6 = (iRound != this.targetCover ? MESH_HAN_HIGH_BRAKE : false) | z11;
        } else {
            z6 = z11;
        }
        if (z6) {
            drawScene(zCompact);
            if (!z11) {
                this.frostUs = this.sceneUs;
            }
            if (!z && !zStep && !z2) {
                z9 = MESH_HAN_HIGH_BRAKE;
            }
            this.cached = z9;
        }
        resolveFrame();
        Weather weather = this.weather;
        if (weather != null) {
            weather.draw(this.orbit, this.body, this.target[MESH_HAN_HIGH_BRAKE], this.width, this.height, this.writtenW / this.frameW, this.writtenH / this.frameH);
        }
        TyreProjection.update(this.desk, this.profile, this.orbit, this.width, this.height);
        this.hud.draw(this.width, this.height, z5, this.orbit.labels());
        return zStep;
    }

    private void drawScene(boolean z) {
        long jNanoTime = balancedSnow() ? System.nanoTime() : 0L;
        this.cover = this.targetCover / 255.0f;
        if (this.writtenW == 0) {
            allocateFrame();
        }
        this.writtenW = this.budget.width();
        this.writtenH = this.budget.height();
        GLES30.glBindFramebuffer(36160, this.target[0]);
        GLES30.glViewport(0, 0, this.writtenW, this.writtenH);
        GLES30.glDepthMask(true);
        GLES30.glClear(256);
        drawSky();
        GLES30.glBlendFunc(770, 771);
        GLES30.glEnable(3042);
        ground();
        shafts();
        GLES30.glBlendFunc(770, 771);
        GLES30.glDisable(3042);
        GLES30.glEnable(2929);
        GLES30.glActiveTexture(33985);
        GLES30.glBindTexture(3553, this.environment);
        GLES30.glActiveTexture(33984);
        drawMeshes(z, false, false);
        plates();
        GLES30.glEnable(3042);
        drawMeshes(z, true, false);
        drawMeshes(z, true, true);
        hanBrakeBehindGlass(z);
        GLES30.glBindVertexArray(0);
        halos();
        GLES30.glDisable(3042);
        GLES30.glDisable(2929);
        GLES30.glDisable(2884);
        GLES30.glBindFramebuffer(36160, 0);
        this.lastCompact = z;
        if (jNanoTime != 0) {
            this.sceneUs = (System.nanoTime() - jNanoTime) / 1000;
        }
    }

    void afterSwap(long j, long j2, int i, boolean z) {
        if (balancedSnow()) {
            if (z && this.cached && !this.lastCompact && this.snow.ready(Math.round(this.cover * 255.0f), this.targetCover) && this.desk.theme == this.theme && this.desk.night == this.night && !this.desk.hd && this.weather.spareTime(SystemClock.uptimeMillis())) {
                drawScene(false);
                GLES30.glFlush();
                this.frostUs = this.sceneUs;
                this.snow.prepared();
            }
            if (this.weather.frozen()) {
                this.snow.interrupt();
                return;
            }
            String strRecord = this.snow.record(j, j2, this.weather.fresh(), this.weather.particleUs, this.sceneUs, this.frostUs, i);
            if (strRecord != null) {
                Log.i("HanRender", strRecord);
            }
        }
    }

    void showSwitch(boolean z, VehicleEntry vehicleEntry) {
        if (this.writtenW > 0) {
            resolveFrame();
        } else {
            background(z, false);
        }
        this.hud.loading = vehicleEntry;
        this.hud.draw(this.width, this.height, z, false);
    }

    private void resolveFrame() {
        GLES30.glViewport(0, 0, this.width, this.height);
        this.resolve.use();
        GLES30.glUniform2f(this.resolve.u("extent"), this.writtenW / this.frameW, this.writtenH / this.frameH);
        GLES30.glBindTexture(3553, this.target[MESH_HAN_REAR_GLASS_DEPTH]);
        GLES30.glDrawArrays(4, 0, 3);
    }
}
