.class public abstract Lcom/transsion/hubsdk/common/verifykey/TranVerifyKeyManager;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final mBinder:Landroid/os/Binder;

.field public static mService:Lcom/transsion/hubsdk/verifykey/ITranVerifyKeyManager;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    sput-object v0, Lcom/transsion/hubsdk/common/verifykey/TranVerifyKeyManager;->mBinder:Landroid/os/Binder;

    return-void
.end method

.method public static getService(Ljava/lang/String;)Lcom/transsion/hubsdk/verifykey/ITranVerifyKeyManager;
    .locals 0

    invoke-static {p0}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/transsion/hubsdk/common/verifykey/TranVerifyKeyManager;->mService:Lcom/transsion/hubsdk/verifykey/ITranVerifyKeyManager;

    if-nez p0, :cond_0

    const-string p0, "verify_key"

    invoke-static {p0}, Lcom/transsion/hubsdk/TranServiceManager;->getServiceIBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/hubsdk/verifykey/ITranVerifyKeyManager$Stub;->asInterface(Landroid/os/IBinder;)Lcom/transsion/hubsdk/verifykey/ITranVerifyKeyManager;

    move-result-object p0

    sput-object p0, Lcom/transsion/hubsdk/common/verifykey/TranVerifyKeyManager;->mService:Lcom/transsion/hubsdk/verifykey/ITranVerifyKeyManager;

    :cond_0
    sget-object p0, Lcom/transsion/hubsdk/common/verifykey/TranVerifyKeyManager;->mService:Lcom/transsion/hubsdk/verifykey/ITranVerifyKeyManager;

    return-object p0
.end method

.method public static verify(Landroid/content/Context;)V
    .locals 4

    sget-object v0, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33101:Ljava/lang/String;

    invoke-static {v0}, Lcom/transsion/hubsdk/common/verifykey/TranVerifyKeyManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/verifykey/ITranVerifyKeyManager;

    move-result-object v0

    if-eqz v0, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/transsion/hubsdk/util/TranSignUtils;->getCertSHA1(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/16 v2, 0x80

    invoke-virtual {p0, v0, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    sget-object v2, Lcom/transsion/hubsdk/common/verifykey/TranVerifyKeyManager;->mBinder:Landroid/os/Binder;

    if-nez p0, :cond_1

    :try_start_1
    const-string p0, "AppKey is null"

    invoke-static {p0}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->w(Ljava/lang/String;)V

    sget-object p0, Lcom/transsion/hubsdk/common/verifykey/TranVerifyKeyManager;->mService:Lcom/transsion/hubsdk/verifykey/ITranVerifyKeyManager;

    const/4 v3, 0x0

    invoke-interface {p0, v2, v3, v0, v1}, Lcom/transsion/hubsdk/verifykey/ITranVerifyKeyManager;->verify(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    const-string v3, "com.transsion.appkey"

    invoke-virtual {p0, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v3, Lcom/transsion/hubsdk/common/verifykey/TranVerifyKeyManager;->mService:Lcom/transsion/hubsdk/verifykey/ITranVerifyKeyManager;

    invoke-interface {v3, v2, p0, v0, v1}, Lcom/transsion/hubsdk/verifykey/ITranVerifyKeyManager;->verify(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TranVerifyKeyManager verify Exception:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TranVerifyKeyManager"

    invoke-static {v0, p0}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "service or context is null "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/transsion/hubsdk/common/verifykey/TranVerifyKeyManager;->mService:Lcom/transsion/hubsdk/verifykey/ITranVerifyKeyManager;

    if-nez v0, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->w(Ljava/lang/String;)V

    return-void
.end method
