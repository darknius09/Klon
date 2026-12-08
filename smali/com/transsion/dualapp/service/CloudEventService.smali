.class public Lcom/transsion/dualapp/service/CloudEventService;
.super Lcom/hoffnung/tpms_sdk/TpmsEventService;
.source "SourceFile"


# static fields
.field public static sCloudRefresh:Z = true


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/hoffnung/tpms_sdk/TpmsEventService;-><init>()V

    return-void
.end method


# virtual methods
.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Not yet implemented"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
