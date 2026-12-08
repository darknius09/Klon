.class public final Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;
.super Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;
.source "SourceFile"

# interfaces
.implements Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOfor;


# instance fields
.field public z1OoOdo:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

.field public z1OoOfor:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

.field public z1OoOif:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

.field public z1OoOint:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

.field public z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;


# virtual methods
.method public final createEdgeEffect(Landroidx/recyclerview/widget/RecyclerView;I)Landroid/widget/EdgeEffect;
    .locals 2

    if-eqz p2, :cond_3

    const/4 v0, 0x1

    if-eq p2, v0, :cond_2

    const/4 v0, 0x2

    if-eq p2, v0, :cond_1

    const/4 v0, 0x3

    if-eq p2, v0, :cond_0

    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;->createEdgeEffect(Landroidx/recyclerview/widget/RecyclerView;I)Landroid/widget/EdgeEffect;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    iget-object v1, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;

    invoke-direct {v0, p1, p2, v1}, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;-><init>(Landroid/view/View;ILz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;)V

    iput-object v0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;->z1OoOint:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    return-object v0

    :cond_1
    new-instance v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    iget-object v1, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;

    invoke-direct {v0, p1, p2, v1}, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;-><init>(Landroid/view/View;ILz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;)V

    iput-object v0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    return-object v0

    :cond_2
    new-instance v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    iget-object v1, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;

    invoke-direct {v0, p1, p2, v1}, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;-><init>(Landroid/view/View;ILz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;)V

    iput-object v0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;->z1OoOfor:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    return-object v0

    :cond_3
    new-instance v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    iget-object v1, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;

    invoke-direct {v0, p1, p2, v1}, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;-><init>(Landroid/view/View;ILz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;)V

    iput-object v0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;->z1OoOdo:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    return-object v0
.end method

.method public final z1OoOdo()V
    .locals 1

    iget-object v0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;->z1OoOdo:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    if-eqz v0, :cond_0

    .line 1
    iget-object v0, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    invoke-virtual {v0}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->cancel()V

    .line 2
    :cond_0
    iget-object v0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    if-eqz v0, :cond_1

    .line 3
    iget-object v0, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    invoke-virtual {v0}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->cancel()V

    .line 4
    :cond_1
    iget-object v0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;->z1OoOfor:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    if-eqz v0, :cond_2

    .line 5
    iget-object v0, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    invoke-virtual {v0}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->cancel()V

    .line 6
    :cond_2
    iget-object p0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;->z1OoOint:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    if-eqz p0, :cond_3

    .line 7
    iget-object p0, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    invoke-virtual {p0}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->cancel()V

    :cond_3
    return-void
.end method

.method public final z1OoOdo(Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;)Z
    .locals 2

    iget-object v0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;->z1OoOfor:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    if-eq v0, p1, :cond_1

    .line 8
    iget-object v0, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    if-eqz v0, :cond_0

    .line 9
    iget-boolean v0, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mRunning:Z

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    or-int/2addr v0, v1

    goto :goto_1

    :cond_1
    move v0, v1

    .line 10
    :goto_1
    iget-object p0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;->z1OoOint:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    if-eqz p0, :cond_3

    if-eq p0, p1, :cond_3

    .line 11
    iget-object p0, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    if-eqz p0, :cond_2

    .line 12
    iget-boolean v1, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mRunning:Z

    :cond_2
    or-int/2addr v0, v1

    :cond_3
    return v0
.end method
