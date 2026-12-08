.class public final Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;


# instance fields
.field public final mService:Lcom/transsion/hubsdk/content/pm/ITranPackageManager;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "package"

    invoke-static {v0}, Lcom/transsion/hubsdk/TranServiceManager;->getServiceIBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/hubsdk/content/pm/ITranPackageManager$Stub;->asInterface(Landroid/os/IBinder;)Lcom/transsion/hubsdk/content/pm/ITranPackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;->mService:Lcom/transsion/hubsdk/content/pm/ITranPackageManager;

    return-void
.end method

.method private synthetic lambda$deletePackageAsUser$7(Ljava/lang/String;Lcom/transsion/hubsdk/aosp/content/pm/TranAospPackageManagerExt$ITranPackageDeleteObserver;II)V
    .locals 2

    iget-object v0, p0, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;->mService:Lcom/transsion/hubsdk/content/pm/ITranPackageManager;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager$TranPackageDeleteObserver;

    invoke-direct {v1, p0, p2}, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager$TranPackageDeleteObserver;-><init>(Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;Lcom/transsion/hubsdk/aosp/content/pm/TranAospPackageManagerExt$ITranPackageDeleteObserver;)V

    invoke-interface {v0, p1, v1, p3, p4}, Lcom/transsion/hubsdk/content/pm/ITranPackageManager;->deletePackageAsUser(Ljava/lang/String;Lcom/transsion/hubsdk/content/pm/ITranPackageDeleteObserver;II)V

    :cond_0
    return-void
.end method

.method private synthetic lambda$getInstalledApplicationsAsUser$5(II)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;->mService:Lcom/transsion/hubsdk/content/pm/ITranPackageManager;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lcom/transsion/hubsdk/content/pm/ITranPackageManager;->getInstalledApplicationsAsUserExt(II)Lcom/transsion/hubsdk/content/pm/TranParceledListSlice;

    move-result-object p0

    invoke-virtual {p0}, Lcom/transsion/hubsdk/content/pm/TranParceledListSlice;->getList()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$installExistingPackageAsUser$8(Ljava/lang/String;I)Ljava/lang/Integer;
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;->mService:Lcom/transsion/hubsdk/content/pm/ITranPackageManager;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lcom/transsion/hubsdk/content/pm/ITranPackageManager;->installExistingPackageAsUser(Ljava/lang/String;I)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$queryIntentActivitiesAsUser$6(IILandroid/content/Intent;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;->mService:Lcom/transsion/hubsdk/content/pm/ITranPackageManager;

    if-eqz p0, :cond_0

    invoke-interface {p0, p3, p1, p2}, Lcom/transsion/hubsdk/content/pm/ITranPackageManager;->queryIntentActivitiesAsUserExt(Landroid/content/Intent;II)Lcom/transsion/hubsdk/content/pm/TranParceledListSlice;

    move-result-object p0

    invoke-virtual {p0}, Lcom/transsion/hubsdk/content/pm/TranParceledListSlice;->getList()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$setComponentEnabledSetting$4(Landroid/content/ComponentName;III)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;->mService:Lcom/transsion/hubsdk/content/pm/ITranPackageManager;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/transsion/hubsdk/content/pm/ITranPackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;III)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final deletePackageAsUser(Ljava/lang/String;Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;I)V
    .locals 4

    const-string v0, "package"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const/4 v3, 0x4

    :try_start_0
    invoke-direct {p0, p1, p2, v3, p3}, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;->lambda$deletePackageAsUser$7(Ljava/lang/String;Lcom/transsion/hubsdk/aosp/content/pm/TranAospPackageManagerExt$ITranPackageDeleteObserver;II)V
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

    const-wide/16 p2, 0xc8

    cmp-long p2, p0, p2

    if-ltz p2, :cond_0

    invoke-static {p0, p1, v0}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->recordTimeout(JLjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final getApplicationInfoAsUser(Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;
    .locals 2

    iget-object p0, p0, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;->mService:Lcom/transsion/hubsdk/content/pm/ITranPackageManager;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    const/16 v1, 0x3e7

    :try_start_0
    invoke-interface {p0, p1, v0, v1}, Lcom/transsion/hubsdk/content/pm/ITranPackageManager;->getApplicationInfoAsUser(Ljava/lang/String;II)Landroid/content/pm/ApplicationInfo;

    move-result-object p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "getApplicationInfoAsUser fail:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TranThubPackageManager"

    invoke-static {p1, p0}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final getInstalledApplicationsAsUser(I)Ljava/util/List;
    .locals 5

    const-string v0, "package"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const v3, 0x20002000

    :try_start_0
    invoke-direct {p0, v3, p1}, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;->lambda$getInstalledApplicationsAsUser$5(II)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/List;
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

    cmp-long p1, v3, v1

    if-ltz p1, :cond_0

    invoke-static {v3, v4, v0}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->recordTimeout(JLjava/lang/String;)V

    :cond_0
    check-cast p0, Ljava/util/List;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "getInstalledApplicationsAsUser applicationInfos:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TranThubPackageManager"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public final getInstalledPackagesAsUser(I)Ljava/util/List;
    .locals 1

    iget-object p0, p0, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;->mService:Lcom/transsion/hubsdk/content/pm/ITranPackageManager;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    :try_start_0
    invoke-interface {p0, v0, p1}, Lcom/transsion/hubsdk/content/pm/ITranPackageManager;->getInstalledPackagesAsUserExt(II)Lcom/transsion/hubsdk/content/pm/TranParceledListSlice;

    move-result-object p0

    invoke-virtual {p0}, Lcom/transsion/hubsdk/content/pm/TranParceledListSlice;->getList()Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "getInstalledPackagesAsUser fail:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TranThubPackageManager"

    invoke-static {p1, p0}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final installExistingPackageAsUser(Ljava/lang/String;I)I
    .locals 3

    const-string v0, "package"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;->lambda$installExistingPackageAsUser$8(Ljava/lang/String;I)Ljava/lang/Integer;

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

    move-result-wide p1

    sub-long/2addr p1, v1

    const-wide/16 v1, 0xc8

    cmp-long v1, p1, v1

    if-ltz v1, :cond_0

    invoke-static {p1, p2, v0}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->recordTimeout(JLjava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "installExistingPackageAsUser result:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TranThubPackageManager"

    invoke-static {p2, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    return p0
.end method

.method public final queryIntentActivitiesAsUser(IILandroid/content/Intent;)Ljava/util/List;
    .locals 3

    const-string v0, "package"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    :try_start_0
    invoke-direct {p0, p1, p2, p3}, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;->lambda$queryIntentActivitiesAsUser$6(IILandroid/content/Intent;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-static {v0, p0}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->recordException(Ljava/lang/String;Landroid/os/RemoteException;)V

    const/4 p0, 0x0

    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    sub-long/2addr p1, v1

    const-wide/16 v1, 0xc8

    cmp-long p3, p1, v1

    if-ltz p3, :cond_0

    invoke-static {p1, p2, v0}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->recordTimeout(JLjava/lang/String;)V

    :cond_0
    check-cast p0, Ljava/util/List;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "queryIntentActivitiesAsUser mResolveInfos:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TranThubPackageManager"

    invoke-static {p2, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public final setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    .locals 4

    const-string v0, "package"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const/4 v3, 0x1

    :try_start_0
    invoke-direct {p0, p1, p2, v3, p3}, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;->lambda$setComponentEnabledSetting$4(Landroid/content/ComponentName;III)V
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

    const-wide/16 p2, 0xc8

    cmp-long p2, p0, p2

    if-ltz p2, :cond_0

    invoke-static {p0, p1, v0}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->recordTimeout(JLjava/lang/String;)V

    :cond_0
    return-void
.end method
