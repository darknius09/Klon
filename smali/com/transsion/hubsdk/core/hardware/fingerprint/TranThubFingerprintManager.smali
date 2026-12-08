.class public final Lcom/transsion/hubsdk/core/hardware/fingerprint/TranThubFingerprintManager;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;


# instance fields
.field public mContext:Landroid/content/Context;

.field public mTranFingerprintManager:Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprintManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p0, "fingerprint"

    invoke-static {p0}, Lcom/transsion/hubsdk/TranServiceManager;->getServiceIBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/hubsdk/hardware/fingerprint/ITranFingerprintService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/transsion/hubsdk/hardware/fingerprint/ITranFingerprintService;

    return-void
.end method


# virtual methods
.method public final getAppPackagename(I)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/transsion/hubsdk/core/hardware/fingerprint/TranThubFingerprintManager;->getTranFingerprintManager()Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprintManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprintManager;->getAppPackagename(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getAppUserId(I)I
    .locals 0

    invoke-virtual {p0}, Lcom/transsion/hubsdk/core/hardware/fingerprint/TranThubFingerprintManager;->getTranFingerprintManager()Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprintManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprintManager;->getAppUserId(I)I

    move-result p0

    return p0
.end method

.method public final getEnrolledFingerprints()Ljava/util/ArrayList;
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Lcom/transsion/hubsdk/core/hardware/fingerprint/TranThubFingerprintManager;->getTranFingerprintManager()Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprintManager;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprintManager;->getEnrolledFingerprints(I)Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprint;

    new-instance v2, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;

    invoke-direct {v2}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;-><init>()V

    invoke-virtual {v2}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;->getUserId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;->setUserId(I)V

    invoke-virtual {v1}, Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprint;->getName()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;->setName(Ljava/lang/CharSequence;)V

    invoke-virtual {v1}, Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprint;->getAppPkgName()Ljava/lang/CharSequence;

    invoke-virtual {v1}, Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprint;->getDeviceId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;->setDeviceId(J)V

    invoke-virtual {v1}, Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprint;->getGroupId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;->setGroupId(I)V

    invoke-virtual {v1}, Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprint;->getBiometricId()I

    move-result v1

    invoke-virtual {v2, v1}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;->setBiometricId(I)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public final getTranFingerprintManager()Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprintManager;
    .locals 2

    invoke-static {}, Lokhttp3/Cookie$Companion;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/hubsdk/core/hardware/fingerprint/TranThubFingerprintManager;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/transsion/hubsdk/core/hardware/fingerprint/TranThubFingerprintManager;->mTranFingerprintManager:Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprintManager;

    if-nez v0, :cond_0

    new-instance v0, Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprintManager;

    iget-object v1, p0, Lcom/transsion/hubsdk/core/hardware/fingerprint/TranThubFingerprintManager;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprintManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/transsion/hubsdk/core/hardware/fingerprint/TranThubFingerprintManager;->mTranFingerprintManager:Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprintManager;

    :cond_0
    iget-object p0, p0, Lcom/transsion/hubsdk/core/hardware/fingerprint/TranThubFingerprintManager;->mTranFingerprintManager:Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprintManager;

    return-object p0
.end method

.method public final setAppAndUserIdForBiometrics(I)V
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/transsion/hubsdk/core/hardware/fingerprint/TranThubFingerprintManager;->getTranFingerprintManager()Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprintManager;

    move-result-object p0

    const-string v1, ""

    invoke-virtual {p0, p1, v1, v0}, Lcom/transsion/hubsdk/hardware/fingerprint/TranFingerprintManager;->setAppAndUserIdForBiometrics(ILjava/lang/String;I)V

    return-void
.end method
