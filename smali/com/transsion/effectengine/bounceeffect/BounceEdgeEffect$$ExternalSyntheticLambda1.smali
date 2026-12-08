.class public final synthetic Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOconst;


# instance fields
.field public final synthetic f$0:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;


# direct methods
.method public synthetic constructor <init>(Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect$$ExternalSyntheticLambda1;->f$0:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;

    return-void
.end method


# virtual methods
.method public final z1OoOdo(F)V
    .locals 2

    iget-object p0, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect$$ExternalSyntheticLambda1;->f$0:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;

    if-eqz p0, :cond_1

    iget-object v0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOimport:Lcom/transsion/effectengine/bounceeffect/IOverScrollListener;

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoObyte:Z

    if-eqz v1, :cond_1

    invoke-interface {v0, p1}, Lcom/transsion/effectengine/bounceeffect/IOverScrollListener;->onOverScrollUpdated(F)V

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    iput-boolean p1, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOnative:Z

    :cond_1
    return-void
.end method
