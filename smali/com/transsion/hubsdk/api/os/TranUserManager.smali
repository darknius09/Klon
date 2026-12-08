.class public final Lcom/transsion/hubsdk/api/os/TranUserManager;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public mAospService:Lcom/transsion/hubsdk/aosp/os/TranAospUserManager;

.field public mThubService:Lcom/transsion/hubsdk/core/os/TranThubUserManager;


# virtual methods
.method public final getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;
    .locals 1

    invoke-static {p1}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result p1

    const-string v0, "TranUserManager"

    if-eqz p1, :cond_1

    const-string p1, "TranThubUserManager"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/transsion/hubsdk/api/os/TranUserManager;->mThubService:Lcom/transsion/hubsdk/core/os/TranThubUserManager;

    if-nez p1, :cond_0

    new-instance p1, Lcom/transsion/hubsdk/core/os/TranThubUserManager;

    invoke-direct {p1}, Lcom/transsion/hubsdk/core/os/TranThubUserManager;-><init>()V

    iput-object p1, p0, Lcom/transsion/hubsdk/api/os/TranUserManager;->mThubService:Lcom/transsion/hubsdk/core/os/TranThubUserManager;

    :cond_0
    return-object p1

    :cond_1
    const-string p1, "TranAospUserManager"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/transsion/hubsdk/api/os/TranUserManager;->mAospService:Lcom/transsion/hubsdk/aosp/os/TranAospUserManager;

    if-nez p1, :cond_2

    new-instance p1, Lcom/transsion/hubsdk/aosp/os/TranAospUserManager;

    invoke-direct {p1}, Lcom/transsion/hubsdk/aosp/os/TranAospUserManager;-><init>()V

    iput-object p1, p0, Lcom/transsion/hubsdk/api/os/TranUserManager;->mAospService:Lcom/transsion/hubsdk/aosp/os/TranAospUserManager;

    :cond_2
    return-object p1
.end method

.method public final removeUserEvenWhenDisallowed(I)Z
    .locals 1

    const/high16 v0, -0x80000000

    if-le p1, v0, :cond_0

    const v0, 0x7fffffff

    if-ge p1, v0, :cond_0

    sget-object v0, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33161:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/transsion/hubsdk/api/os/TranUserManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;->removeUserEvenWhenDisallowed(I)Z

    move-result p0

    return p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "userId is wrong"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final setUserRestriction(Ljava/lang/String;ZLandroid/os/UserHandle;)V
    .locals 1

    sget-object v0, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33171:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/transsion/hubsdk/api/os/TranUserManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;->setUserRestriction(Ljava/lang/String;ZLandroid/os/UserHandle;)V

    return-void
.end method
