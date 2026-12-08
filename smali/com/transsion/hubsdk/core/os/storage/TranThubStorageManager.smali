.class public final Lcom/transsion/hubsdk/core/os/storage/TranThubStorageManager;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/os/storage/ITranStorageManagerAdapter;


# instance fields
.field public final mService:Lcom/transsion/hubsdk/os/storage/ITranStorageManager;


# direct methods
.method public static synthetic $r8$lambda$e1g2p9cPZNtgMCkwuxnOZxyYA6M(Lcom/transsion/hubsdk/core/os/storage/TranThubStorageManager;)Ljava/lang/Long;
    .locals 0

    invoke-direct {p0}, Lcom/transsion/hubsdk/core/os/storage/TranThubStorageManager;->lambda$getStorageLowBytes$0()Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    const-string v0, "storage_manager"

    invoke-static {v0}, Lcom/transsion/hubsdk/TranServiceManager;->getServiceIBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/hubsdk/os/storage/ITranStorageManager$Stub;->asInterface(Landroid/os/IBinder;)Lcom/transsion/hubsdk/os/storage/ITranStorageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/hubsdk/core/os/storage/TranThubStorageManager;->mService:Lcom/transsion/hubsdk/os/storage/ITranStorageManager;

    return-void
.end method

.method private synthetic lambda$getStorageLowBytes$0()Ljava/lang/Long;
    .locals 2

    iget-object p0, p0, Lcom/transsion/hubsdk/core/os/storage/TranThubStorageManager;->mService:Lcom/transsion/hubsdk/os/storage/ITranStorageManager;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/transsion/hubsdk/os/storage/ITranStorageManager;->getStorageLowBytes()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x77

    :goto_0
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final getStorageLowBytes()J
    .locals 5

    const-string v0, "storage_manager"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    :try_start_0
    invoke-direct {p0}, Lcom/transsion/hubsdk/core/os/storage/TranThubStorageManager;->lambda$getStorageLowBytes$0()Ljava/lang/Long;

    move-result-object p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-static {v0, p0}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->recordException(Ljava/lang/String;Landroid/os/RemoteException;)V

    const/4 p0, 0x0

    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    const-wide/16 v1, 0xc8

    cmp-long v1, v3, v1

    if-ltz v1, :cond_0

    invoke-static {v3, v4, v0}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->recordTimeout(JLjava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "getStorageLowBytes result:"

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "TranThubStorageManager"

    invoke-static {v2, p0}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-wide v0
.end method
