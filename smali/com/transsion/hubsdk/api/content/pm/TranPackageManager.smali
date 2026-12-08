.class public final Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public mAospService:Lcom/transsion/hubsdk/aosp/content/pm/TranAospPackageManager;

.field public mThubService:Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;


# virtual methods
.method public final getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;
    .locals 1

    invoke-static {p1}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result p1

    const-string v0, "TranPackageManager"

    if-eqz p1, :cond_1

    const-string p1, "TranThubPackageManager"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;->mThubService:Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;

    if-nez p1, :cond_0

    new-instance p1, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;

    invoke-direct {p1}, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;-><init>()V

    iput-object p1, p0, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;->mThubService:Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;

    :cond_0
    return-object p1

    :cond_1
    const-string p1, "TranAospPackageManager"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;->mAospService:Lcom/transsion/hubsdk/aosp/content/pm/TranAospPackageManager;

    if-nez p1, :cond_2

    new-instance p1, Lcom/transsion/hubsdk/aosp/content/pm/TranAospPackageManager;

    invoke-direct {p1}, Lcom/transsion/hubsdk/aosp/content/pm/TranAospPackageManager;-><init>()V

    iput-object p1, p0, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;->mAospService:Lcom/transsion/hubsdk/aosp/content/pm/TranAospPackageManager;

    :cond_2
    return-object p1
.end method

.method public final queryIntentActivitiesAsUser(IILandroid/content/Intent;)Ljava/util/List;
    .locals 1

    if-ltz p2, :cond_0

    const v0, 0x7fffffff

    if-ge p2, v0, :cond_0

    sget-object v0, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33211:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;->queryIntentActivitiesAsUser(IILandroid/content/Intent;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "userId is wrong"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
