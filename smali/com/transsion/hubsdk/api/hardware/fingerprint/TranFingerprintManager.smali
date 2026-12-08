.class public final Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public mAospService:Lcom/transsion/hubsdk/aosp/hardware/fingerprint/TranAospFingerprintManager;

.field public mThubService:Lcom/transsion/hubsdk/core/hardware/fingerprint/TranThubFingerprintManager;


# virtual methods
.method public final getEnrolledFingerprints()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33161:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;

    move-result-object p0

    invoke-interface {p0}, Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;->getEnrolledFingerprints()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public final getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;
    .locals 1

    invoke-static {p1}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result p1

    const-string v0, "TranFingerprintManager"

    if-eqz p1, :cond_1

    const-string p1, "TranThubFingerprintManager"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;->mThubService:Lcom/transsion/hubsdk/core/hardware/fingerprint/TranThubFingerprintManager;

    if-nez p1, :cond_0

    new-instance p1, Lcom/transsion/hubsdk/core/hardware/fingerprint/TranThubFingerprintManager;

    invoke-direct {p1}, Lcom/transsion/hubsdk/core/hardware/fingerprint/TranThubFingerprintManager;-><init>()V

    iput-object p1, p0, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;->mThubService:Lcom/transsion/hubsdk/core/hardware/fingerprint/TranThubFingerprintManager;

    :cond_0
    return-object p1

    :cond_1
    const-string p1, "TranAospFingerprintManager"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;->mAospService:Lcom/transsion/hubsdk/aosp/hardware/fingerprint/TranAospFingerprintManager;

    if-nez p1, :cond_2

    new-instance p1, Lcom/transsion/hubsdk/aosp/hardware/fingerprint/TranAospFingerprintManager;

    invoke-direct {p1}, Lcom/transsion/hubsdk/aosp/hardware/fingerprint/TranAospFingerprintManager;-><init>()V

    iput-object p1, p0, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;->mAospService:Lcom/transsion/hubsdk/aosp/hardware/fingerprint/TranAospFingerprintManager;

    :cond_2
    return-object p1
.end method
