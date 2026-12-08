.class public final Lcom/hoffnung/tpms_sdk/TPMSDelegator;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static INSTANCE:Lcom/hoffnung/tpms_sdk/TPMSDelegator;


# instance fields
.field public iTpmsProxy:Ljava/lang/Object;

.field public final mBindIntent:Landroid/os/Parcelable;

.field public final mContext:Landroid/content/Context;

.field public final mHandler:Ljava/lang/Object;

.field public final mPendingRunnable:Ljava/lang/Object;

.field public final mServiceConnection:Ljava/lang/Object;

.field public final mWorkThread:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 4

    const-string v0, "TPMSDelegator"

    const/4 v1, 0x1

    if-eq p2, v1, :cond_0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p2, Lcom/transsion/ga/aethna;

    invoke-direct {p2, v1, p0}, Lcom/transsion/ga/aethna;-><init>(ILjava/lang/Object;)V

    iput-object p2, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mServiceConnection:Ljava/lang/Object;

    iput-object p1, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mContext:Landroid/content/Context;

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    iput-object p1, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mBindIntent:Landroid/os/Parcelable;

    const-string p2, "com.hoffnung"

    const-string v1, "com.hoffnung.external.ExternalService"

    invoke-virtual {p1, p2, v1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    new-instance p1, Landroid/os/HandlerThread;

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mWorkThread:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    new-instance p2, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mHandler:Ljava/lang/Object;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mPendingRunnable:Ljava/lang/Object;

    const-string p0, "TPMS SDK version = 1.0.1"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p2, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p2}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object p2, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mWorkThread:Ljava/lang/Object;

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mBindIntent:Landroid/os/Parcelable;

    const/4 v1, 0x2

    new-array v2, v1, [I

    iput-object v2, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mPendingRunnable:Ljava/lang/Object;

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mServiceConnection:Ljava/lang/Object;

    iput-object p1, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c001b

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->iTpmsProxy:Ljava/lang/Object;

    const v2, 0x7f09015a

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mHandler:Ljava/lang/Object;

    invoke-virtual {p2, v0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    iput-object p0, p2, Landroid/view/WindowManager$LayoutParams;->packageName:Ljava/lang/String;

    const/16 p0, 0x3ea

    iput p0, p2, Landroid/view/WindowManager$LayoutParams;->type:I

    const/4 p0, -0x2

    iput p0, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    iput p0, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    const/4 p0, -0x3

    iput p0, p2, Landroid/view/WindowManager$LayoutParams;->format:I

    const p0, 0x7f120006

    iput p0, p2, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    const/16 p0, 0x18

    iput p0, p2, Landroid/view/WindowManager$LayoutParams;->flags:I

    return-void
.end method


# virtual methods
.method public final subscribeEvent(Lcom/hoffnung/tpms_sdk/TPMSDelegator$Callback;)V
    .locals 3

    new-instance v0, Lcom/transsion/core/log/LogUtils$1;

    const/4 v1, 0x5

    const-string v2, "app_install"

    invoke-direct {v0, p0, v2, p1, v1}, Lcom/transsion/core/log/LogUtils$1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object p1, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mHandler:Ljava/lang/Object;

    check-cast p1, Landroid/os/Handler;

    new-instance v1, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2, v0}, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
