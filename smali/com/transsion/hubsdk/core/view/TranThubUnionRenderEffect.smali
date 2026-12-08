.class public final Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;


# instance fields
.field public mTranUnionRenderEffect:Lcom/transsion/hubsdk/view/TranUnionRenderEffect;


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    new-instance p1, Lcom/transsion/hubsdk/view/TranUnionRenderEffect;

    invoke-direct {p1}, Lcom/transsion/hubsdk/view/TranUnionRenderEffect;-><init>()V

    iput-object p1, p0, Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;->mTranUnionRenderEffect:Lcom/transsion/hubsdk/view/TranUnionRenderEffect;

    :cond_0
    return-void
.end method


# virtual methods
.method public final enableBlendColorDark(IIIIII)V
    .locals 7

    iget-object v0, p0, Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;->mTranUnionRenderEffect:Lcom/transsion/hubsdk/view/TranUnionRenderEffect;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/transsion/hubsdk/view/TranUnionRenderEffect;->enableBlendColorDark(IIIIII)V

    return-void
.end method

.method public final enableBlendColorLight(IIIIII)V
    .locals 7

    iget-object v0, p0, Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;->mTranUnionRenderEffect:Lcom/transsion/hubsdk/view/TranUnionRenderEffect;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/transsion/hubsdk/view/TranUnionRenderEffect;->enableBlendColorLight(IIIIII)V

    return-void
.end method

.method public final enableCrossWindowBlur()V
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;->mTranUnionRenderEffect:Lcom/transsion/hubsdk/view/TranUnionRenderEffect;

    invoke-virtual {p0}, Lcom/transsion/hubsdk/view/TranUnionRenderEffect;->enableCrossWindowBlur()V

    return-void
.end method

.method public final enableLocalBlurRadius(F)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;->mTranUnionRenderEffect:Lcom/transsion/hubsdk/view/TranUnionRenderEffect;

    invoke-virtual {p0, p1}, Lcom/transsion/hubsdk/view/TranUnionRenderEffect;->enableLocalBlurRadius(F)V

    return-void
.end method

.method public final enableUnionBlur()V
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;->mTranUnionRenderEffect:Lcom/transsion/hubsdk/view/TranUnionRenderEffect;

    invoke-virtual {p0}, Lcom/transsion/hubsdk/view/TranUnionRenderEffect;->enableUnionBlur()V

    return-void
.end method

.method public final getRealObject()Lcom/transsion/hubsdk/view/TranUnionRenderEffect;
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;->mTranUnionRenderEffect:Lcom/transsion/hubsdk/view/TranUnionRenderEffect;

    return-object p0
.end method

.method public final setRequestWindowType()V
    .locals 1

    const/4 v0, 0x1

    iget-object p0, p0, Lcom/transsion/hubsdk/core/view/TranThubUnionRenderEffect;->mTranUnionRenderEffect:Lcom/transsion/hubsdk/view/TranUnionRenderEffect;

    invoke-virtual {p0, v0}, Lcom/transsion/hubsdk/view/TranUnionRenderEffect;->setRequestWindowType(I)V

    return-void
.end method
