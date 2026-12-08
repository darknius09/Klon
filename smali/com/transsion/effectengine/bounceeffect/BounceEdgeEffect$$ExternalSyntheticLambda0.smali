.class public final synthetic Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOclass;


# instance fields
.field public final synthetic f$0:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    return-void
.end method


# virtual methods
.method public final z1OoOdo()V
    .locals 5

    iget-object p0, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOchar/z1OoOif;->z1OoOint:Z

    const-string v1, "BounceEdgeEffect"

    iget-boolean v2, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOfor:Z

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    if-eqz v2, :cond_2

    iget-object v0, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    check-cast v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;

    iget v4, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;->$r8$classId:I

    packed-switch v4, :pswitch_data_0

    iget-object v0, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOdouble:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOfor;

    if-eqz v0, :cond_1

    invoke-interface {v0, p0}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOfor;->z1OoOdo(Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;)Z

    move-result v0

    goto :goto_0

    :cond_1
    :pswitch_0
    move v0, v3

    :goto_0
    iget-object p0, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v4, "checkModifyRefreshRateStatus: mIsVertical = "

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, "  isBounceEdgeAnimRunning = "

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " isRefreshRateLimited = false"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_2

    const/4 p0, 0x1

    goto :goto_2

    :cond_2
    :goto_1
    move p0, v3

    :goto_2
    if-eqz p0, :cond_3

    const-string p0, "Cancel high refresh rate."

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v3}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOchar/z1OoOdo;->z1OoOdo(I)V

    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "fling anim end--------  mIsVertical = "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "BounceEffect"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
