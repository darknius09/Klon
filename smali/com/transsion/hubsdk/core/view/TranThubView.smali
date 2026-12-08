.class public final Lcom/transsion/hubsdk/core/view/TranThubView;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/view/ITranViewAdapter;


# instance fields
.field public mTranView:Lcom/transsion/hubsdk/view/TranView;


# virtual methods
.method public final getTranViewImpl()Lcom/transsion/hubsdk/view/TranView;
    .locals 1

    iget-object v0, p0, Lcom/transsion/hubsdk/core/view/TranThubView;->mTranView:Lcom/transsion/hubsdk/view/TranView;

    if-nez v0, :cond_0

    new-instance v0, Lcom/transsion/hubsdk/view/TranView;

    invoke-direct {v0}, Lcom/transsion/hubsdk/view/TranView;-><init>()V

    iput-object v0, p0, Lcom/transsion/hubsdk/core/view/TranThubView;->mTranView:Lcom/transsion/hubsdk/view/TranView;

    :cond_0
    iget-object p0, p0, Lcom/transsion/hubsdk/core/view/TranThubView;->mTranView:Lcom/transsion/hubsdk/view/TranView;

    return-object p0
.end method

.method public final getUnionRenderEffect(Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;)Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;
    .locals 4

    invoke-virtual {p0}, Lcom/transsion/hubsdk/core/view/TranThubView;->getTranViewImpl()Lcom/transsion/hubsdk/view/TranView;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    const-class v3, Landroid/view/View;

    aput-object v3, v1, v2

    const-string v2, "getUnionRenderEffect"

    invoke-static {v0, v2, v1}, Loneid/c;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/hubsdk/core/view/TranThubView;->getTranViewImpl()Lcom/transsion/hubsdk/view/TranView;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/transsion/hubsdk/view/TranView;->getUnionRenderEffect(Landroid/view/View;)Lcom/transsion/hubsdk/view/TranUnionRenderEffect;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/transsion/hubsdk/view/TranUnionRenderEffect;->getUnionRenderObject()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    new-instance p1, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;

    invoke-direct {p1, p0}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;-><init>(Lcom/transsion/hubsdk/view/TranUnionRenderEffect;)V

    return-object p1

    :cond_1
    return-object v1
.end method

.method public final setUnionRenderEffect(Landroid/view/View;Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;)V
    .locals 4

    invoke-virtual {p0}, Lcom/transsion/hubsdk/core/view/TranThubView;->getTranViewImpl()Lcom/transsion/hubsdk/view/TranView;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    const-class v3, Landroid/view/View;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-class v3, Lcom/transsion/hubsdk/view/TranUnionRenderEffect;

    aput-object v3, v1, v2

    const-string v2, "setUnionRenderEffect"

    invoke-static {v0, v2, v1}, Loneid/c;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/hubsdk/core/view/TranThubView;->getTranViewImpl()Lcom/transsion/hubsdk/view/TranView;

    move-result-object p0

    if-nez p2, :cond_1

    const/4 p2, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->getRealObject()Lcom/transsion/hubsdk/view/TranUnionRenderEffect;

    move-result-object p2

    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/transsion/hubsdk/view/TranView;->setUnionRenderEffect(Landroid/view/View;Lcom/transsion/hubsdk/view/TranUnionRenderEffect;)V

    return-void
.end method
