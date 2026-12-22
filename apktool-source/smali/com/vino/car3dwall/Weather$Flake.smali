.class final Lcom/vino/car3dwall/Weather$Flake;
.super Ljava/lang/Object;
.source "Weather.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/Weather;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Flake"
.end annotation


# instance fields
.field age:F

.field angle:F

.field ground:Z

.field hasWind:Z

.field resting:Z

.field seed:F

.field size:F

.field strain:F

.field vx:F

.field vy:F

.field vz:F

.field x:F

.field y:F

.field z:F


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/vino/car3dwall/Weather$1;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/vino/car3dwall/Weather$Flake;-><init>()V

    return-void
.end method
