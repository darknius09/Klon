.class public final Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public mAospService:Lokhttp3/Cookie$Companion;

.field public mThubService:Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33411:Ljava/lang/String;

    const/4 v1, 0x1

    .line 1
    invoke-virtual {p0, v0, v1}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->getService(Ljava/lang/String;Z)Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;

    return-void
.end method

.method public constructor <init>(Lcom/transsion/hubsdk/view/TranUnionRenderEffect;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33411:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->getService(Ljava/lang/String;Z)Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;

    move-result-object p0

    instance-of v0, p0, Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;

    .line 2
    iput-object p1, p0, Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;->mTranUnionRenderEffect:Lcom/transsion/hubsdk/view/TranUnionRenderEffect;

    goto :goto_0

    .line 3
    :cond_0
    sget-boolean p0, Lcom/transsion/hubsdk/common/util/TranSdkLog;->DEBUG:Z

    const-string p0, "TranUnionRenderEffectProxy"

    const-string p1, "re-establish TranUnionRenderEffectProxy fail: mAospService not support."

    .line 4
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static final getApiLevel()I
    .locals 1

    invoke-static {}, Lcom/transsion/hubsdk/view/TranUnionRenderEffect;->getApiLevel()I

    move-result v0

    return v0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;

    if-eqz v1, :cond_1

    check-cast p1, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;

    invoke-virtual {p1}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->getRealObject()Lcom/transsion/hubsdk/view/TranUnionRenderEffect;

    move-result-object p1

    invoke-virtual {p0}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->getRealObject()Lcom/transsion/hubsdk/view/TranUnionRenderEffect;

    move-result-object p0

    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public final getRealObject()Lcom/transsion/hubsdk/view/TranUnionRenderEffect;
    .locals 2

    sget-object v0, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33411:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->getService(Ljava/lang/String;Z)Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;

    move-result-object p0

    invoke-interface {p0}, Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;->getRealObject()Lcom/transsion/hubsdk/view/TranUnionRenderEffect;

    move-result-object p0

    return-object p0
.end method

.method public final getService(Ljava/lang/String;Z)Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;
    .locals 1

    invoke-static {p1}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result p1

    const-string v0, "TranUnionRenderEffectProxy"

    if-eqz p1, :cond_1

    const-string p1, "TranThubUnionRenderEffect"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->mThubService:Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;

    if-nez p1, :cond_0

    new-instance p1, Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;

    invoke-direct {p1, p2}, Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;-><init>(Z)V

    iput-object p1, p0, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->mThubService:Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;

    :cond_0
    return-object p1

    :cond_1
    const-string p1, "TranAospUnionRenderEffect"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->mAospService:Lokhttp3/Cookie$Companion;

    if-nez p1, :cond_2

    new-instance p1, Lokhttp3/Cookie$Companion;

    invoke-direct {p1}, Lokhttp3/Cookie$Companion;-><init>()V

    iput-object p1, p0, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->mAospService:Lokhttp3/Cookie$Companion;

    :cond_2
    return-object p1
.end method
