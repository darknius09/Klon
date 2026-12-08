.class public final Lcom/transsion/hubsdk/core/devicepolicy/TranThubDevicePolicyManager;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/devicepolicy/ITranDevicePolicyManagerAdapter;


# instance fields
.field public final mService:Lcom/transsion/hubsdk/app/admin/ITranDevicePolicyManager;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "devicepolicy"

    invoke-static {v0}, Lcom/transsion/hubsdk/TranServiceManager;->getServiceIBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/hubsdk/app/admin/ITranDevicePolicyManager$Stub;->asInterface(Landroid/os/IBinder;)Lcom/transsion/hubsdk/app/admin/ITranDevicePolicyManager;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/hubsdk/core/devicepolicy/TranThubDevicePolicyManager;->mService:Lcom/transsion/hubsdk/app/admin/ITranDevicePolicyManager;

    return-void
.end method

.method private synthetic lambda$setDualProfileEnabled$0(Landroid/content/ComponentName;I)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/devicepolicy/TranThubDevicePolicyManager;->mService:Lcom/transsion/hubsdk/app/admin/ITranDevicePolicyManager;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lcom/transsion/hubsdk/app/admin/ITranDevicePolicyManager;->setDualProfileEnabled(Landroid/content/ComponentName;I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final setDualProfileEnabled(Landroid/content/ComponentName;I)V
    .locals 3

    const-string v0, "devicepolicy"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/transsion/hubsdk/core/devicepolicy/TranThubDevicePolicyManager;->lambda$setDualProfileEnabled$0(Landroid/content/ComponentName;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-static {v0, p0}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->recordException(Ljava/lang/String;Landroid/os/RemoteException;)V

    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sub-long/2addr p0, v1

    const-wide/16 v1, 0xc8

    cmp-long p2, p0, v1

    if-ltz p2, :cond_0

    invoke-static {p0, p1, v0}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->recordTimeout(JLjava/lang/String;)V

    :cond_0
    const-string p0, "TranThubDevicePolicyManager"

    const-string p1, "setDualProfileEnabled."

    invoke-static {p0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
