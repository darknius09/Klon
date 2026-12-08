.class public final Lcom/transsion/hubsdk/api/view/TranView;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public mAospService:Lcom/transsion/hubsdk/aosp/view/TranAospView;

.field public mThubService:Lcom/transsion/hubsdk/core/view/TranThubView;


# virtual methods
.method public final getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/view/ITranViewAdapter;
    .locals 1

    invoke-static {p1}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result p1

    const-string v0, "Tson"

    if-eqz p1, :cond_1

    const-string p1, "TranThubView"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/transsion/hubsdk/api/view/TranView;->mThubService:Lcom/transsion/hubsdk/core/view/TranThubView;

    if-nez p1, :cond_0

    new-instance p1, Lcom/transsion/hubsdk/core/view/TranThubView;

    invoke-direct {p1}, Lcom/transsion/hubsdk/core/view/TranThubView;-><init>()V

    iput-object p1, p0, Lcom/transsion/hubsdk/api/view/TranView;->mThubService:Lcom/transsion/hubsdk/core/view/TranThubView;

    :cond_0
    return-object p1

    :cond_1
    const-string p1, "TranAospView"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/transsion/hubsdk/api/view/TranView;->mAospService:Lcom/transsion/hubsdk/aosp/view/TranAospView;

    if-nez p1, :cond_2

    new-instance p1, Lcom/transsion/hubsdk/aosp/view/TranAospView;

    invoke-direct {p1}, Lcom/transsion/hubsdk/aosp/view/TranAospView;-><init>()V

    iput-object p1, p0, Lcom/transsion/hubsdk/api/view/TranView;->mAospService:Lcom/transsion/hubsdk/aosp/view/TranAospView;

    :cond_2
    return-object p1
.end method
