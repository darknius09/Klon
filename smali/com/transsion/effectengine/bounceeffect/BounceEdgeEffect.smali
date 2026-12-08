.class public final Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;
.super Landroid/widget/EdgeEffect;
.source "SourceFile"


# static fields
.field public static mCurrentRefreshRate:F = 60.0f


# instance fields
.field public final z1OoOdo:Landroid/view/View;

.field public final z1OoOfor:Z

.field public final z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

.field public final z1OoOint:F

.field public z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;

.field public z1OoOtry:Landroidx/lifecycle/LiveData$1;


# direct methods
.method public constructor <init>(Landroid/view/View;ILz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;)V
    .locals 5

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/widget/EdgeEffect;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOfor:Z

    const/4 v1, 0x0

    iput v1, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOint:F

    iput-object p1, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOdo:Landroid/view/View;

    iput-object p3, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz p2, :cond_3

    if-eq p2, v0, :cond_2

    const/4 v3, 0x2

    const/high16 v4, -0x40800000    # -1.0f

    if-eq p2, v3, :cond_1

    const/4 v3, 0x3

    if-eq p2, v3, :cond_0

    goto :goto_2

    :cond_0
    iput v4, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOint:F

    goto :goto_0

    :cond_1
    iput v4, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOint:F

    goto :goto_1

    :cond_2
    iput v2, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOint:F

    :goto_0
    iput-boolean v0, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOfor:Z

    goto :goto_2

    :cond_3
    iput v2, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOint:F

    :goto_1
    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOfor:Z

    :goto_2
    iget-boolean p2, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOfor:Z

    if-eqz p2, :cond_4

    new-instance p2, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    sget-object v2, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->TRANSLATION_Y:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    invoke-direct {p2, p1, v2}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;-><init>(Ljava/lang/Object;Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;)V

    iput-object p2, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    const/high16 p1, 0x42d40000    # 106.0f

    const/high16 v2, 0x3f900000    # 1.125f

    goto :goto_3

    :cond_4
    new-instance p2, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    sget-object v3, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->TRANSLATION_X:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    invoke-direct {p2, p1, v3}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;-><init>(Ljava/lang/Object;Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;)V

    iput-object p2, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    const/high16 p1, 0x43480000    # 200.0f

    :goto_3
    iget-object p2, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    new-instance v3, Landroidx/dynamicanimation/animation/SpringForce;

    invoke-direct {v3, v1, v0}, Landroidx/dynamicanimation/animation/SpringForce;-><init>(FI)V

    invoke-virtual {v3, p1}, Landroidx/dynamicanimation/animation/SpringForce;->z1OoOif(F)V

    invoke-virtual {v3, v2}, Landroidx/dynamicanimation/animation/SpringForce;->z1OoOdo(F)V

    iput-object v3, p2, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    new-instance p1, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;)V

    iget-object p2, p2, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mEndListeners:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    iget-object p0, p0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    new-instance p1, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect$$ExternalSyntheticLambda1;

    invoke-direct {p1, p3}, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect$$ExternalSyntheticLambda1;-><init>(Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;)V

    invoke-virtual {p0, p1}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->addUpdateListener(Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOconst;)V

    return-void
.end method


# virtual methods
.method public final draw(Landroid/graphics/Canvas;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final onAbsorb(I)V
    .locals 20

    move-object/from16 v0, p0

    move/from16 v1, p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "on absorb:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "BounceEdgeEffect"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v4, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    iget-boolean v5, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOfor:Z

    const/4 v6, 0x1

    iget-object v7, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOdo:Landroid/view/View;

    if-nez v7, :cond_0

    goto :goto_1

    :cond_0
    if-eqz v5, :cond_1

    invoke-virtual {v7}, Landroid/view/View;->getTranslationY()F

    move-result v8

    goto :goto_0

    :cond_1
    invoke-virtual {v7}, Landroid/view/View;->getTranslationX()F

    move-result v8

    :goto_0
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "view tanslation:"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const v9, 0x7f7fffff    # Float.MAX_VALUE

    cmpl-float v9, v8, v9

    if-gtz v9, :cond_4

    const v9, -0x800001

    cmpg-float v8, v8, v9

    if-gez v8, :cond_2

    goto :goto_1

    :cond_2
    iget-boolean v8, v4, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mRunning:Z

    if-eqz v8, :cond_3

    goto :goto_1

    :cond_3
    move v8, v6

    goto :goto_2

    :cond_4
    :goto_1
    const/4 v8, 0x0

    :goto_2
    if-eqz v8, :cond_1d

    iget-object v8, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;

    iget v9, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOint:F

    const/4 v10, 0x0

    if-eqz v8, :cond_5

    if-eqz v5, :cond_5

    iget v8, v8, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOsuper:F

    mul-float/2addr v8, v9

    cmpg-float v8, v8, v10

    if-gez v8, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onAbsorb: mBase.getDirection() = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;

    iget v0, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOsuper:F

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, " error absorb."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_5
    if-nez v7, :cond_6

    const/high16 v8, 0x42700000    # 60.0f

    goto :goto_3

    :cond_6
    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    const-string v11, "window"

    invoke-virtual {v8, v11}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/WindowManager;

    invoke-interface {v8}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v8

    invoke-virtual {v8}, Landroid/view/Display;->getRefreshRate()F

    move-result v8

    :goto_3
    sput v8, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->mCurrentRefreshRate:F

    sget-boolean v8, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOchar/z1OoOif;->z1OoOint:Z

    const v14, 0x3f666666    # 0.9f

    const/high16 v15, 0x3f000000    # 0.5f

    const/high16 v16, 0x43160000    # 150.0f

    const v17, 0x3f6147ae    # 0.88f

    const-string v2, " damping="

    const/high16 v18, 0x3f800000    # 1.0f

    const/high16 v19, 0x43480000    # 200.0f

    if-eqz v8, :cond_e

    iget-object v11, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;

    if-eqz v11, :cond_c

    iget-boolean v12, v11, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOswitch:Z

    if-eqz v5, :cond_7

    if-eqz v12, :cond_7

    goto :goto_4

    :cond_7
    iget-boolean v13, v11, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOstatic:Z

    if-eqz v5, :cond_8

    if-eqz v13, :cond_8

    move v13, v15

    move/from16 v11, v16

    goto :goto_6

    :cond_8
    iget-boolean v11, v11, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOthrows:Z

    if-eqz v5, :cond_9

    if-eqz v11, :cond_9

    :goto_4
    const/high16 v11, 0x42d40000    # 106.0f

    const/high16 v13, 0x3f900000    # 1.125f

    goto :goto_6

    :cond_9
    if-nez v5, :cond_a

    if-eqz v12, :cond_a

    move v13, v14

    goto :goto_5

    :cond_a
    if-nez v5, :cond_b

    if-eqz v13, :cond_b

    const/high16 v11, 0x43340000    # 180.0f

    const v13, 0x3f19999a    # 0.6f

    goto :goto_6

    :cond_b
    if-nez v5, :cond_c

    if-eqz v11, :cond_c

    move/from16 v13, v17

    :goto_5
    const/high16 v11, 0x437a0000    # 250.0f

    goto :goto_6

    :cond_c
    move/from16 v13, v18

    move/from16 v11, v19

    :goto_6
    if-eqz v4, :cond_d

    new-instance v12, Landroidx/dynamicanimation/animation/SpringForce;

    invoke-direct {v12, v10, v6}, Landroidx/dynamicanimation/animation/SpringForce;-><init>(FI)V

    invoke-virtual {v12, v11}, Landroidx/dynamicanimation/animation/SpringForce;->z1OoOif(F)V

    invoke-virtual {v12, v13}, Landroidx/dynamicanimation/animation/SpringForce;->z1OoOdo(F)V

    iput-object v12, v4, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    :cond_d
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v12, "setDampingParameters1501 stiffness="

    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_9

    :cond_e
    iget-object v11, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;

    if-eqz v11, :cond_14

    iget-boolean v12, v11, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOswitch:Z

    if-eqz v5, :cond_f

    if-eqz v12, :cond_f

    const/high16 v11, 0x436b0000    # 235.0f

    move/from16 v13, v17

    goto :goto_8

    :cond_f
    iget-boolean v13, v11, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOstatic:Z

    if-eqz v5, :cond_10

    if-eqz v13, :cond_10

    move v13, v15

    move/from16 v11, v16

    goto :goto_8

    :cond_10
    iget-boolean v11, v11, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOthrows:Z

    if-eqz v5, :cond_11

    if-eqz v11, :cond_11

    const/high16 v11, 0x43700000    # 240.0f

    move v13, v14

    goto :goto_8

    :cond_11
    if-nez v5, :cond_12

    if-eqz v12, :cond_12

    move v13, v14

    goto :goto_7

    :cond_12
    if-nez v5, :cond_13

    if-eqz v13, :cond_13

    const/high16 v11, 0x43340000    # 180.0f

    const v13, 0x3f19999a    # 0.6f

    goto :goto_8

    :cond_13
    if-nez v5, :cond_14

    if-eqz v11, :cond_14

    move/from16 v13, v17

    :goto_7
    const/high16 v11, 0x437a0000    # 250.0f

    goto :goto_8

    :cond_14
    move/from16 v13, v18

    move/from16 v11, v19

    :goto_8
    if-eqz v4, :cond_15

    new-instance v12, Landroidx/dynamicanimation/animation/SpringForce;

    invoke-direct {v12, v10, v6}, Landroidx/dynamicanimation/animation/SpringForce;-><init>(FI)V

    invoke-virtual {v12, v11}, Landroidx/dynamicanimation/animation/SpringForce;->z1OoOif(F)V

    invoke-virtual {v12, v13}, Landroidx/dynamicanimation/animation/SpringForce;->z1OoOdo(F)V

    iput-object v12, v4, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    :cond_15
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v12, "setDampingParameters stiffness="

    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_9
    int-to-float v1, v1

    mul-float/2addr v1, v9

    iput v1, v4, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mVelocity:F

    invoke-virtual {v4}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->start()V

    if-eqz v8, :cond_17

    if-eqz v5, :cond_17

    iget-object v1, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;

    if-nez v1, :cond_16

    goto :goto_a

    :cond_16
    const-string v1, "checkStartModifyRefreshRateStatus: isRefreshRateLimited = false"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v1, v6

    goto :goto_b

    :cond_17
    :goto_a
    const/4 v1, 0x0

    :goto_b
    if-eqz v1, :cond_18

    const-string v1, "Maintain a high refresh rate."

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v6}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOchar/z1OoOdo;->z1OoOdo(I)V

    :cond_18
    if-eqz v7, :cond_1b

    iget-object v1, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;

    if-eqz v1, :cond_1b

    iget-boolean v1, v1, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOvolatile:Z

    if-eqz v1, :cond_1b

    sget-boolean v1, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOchar/z1OoOif;->z1OoOnew:Z

    if-eqz v1, :cond_1b

    sget-boolean v1, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOchar/z1OoOif;->z1OoOtry:Z

    if-eqz v1, :cond_1b

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_19

    const/4 v1, 0x0

    goto :goto_d

    :cond_19
    const-string v2, "android.permission.VIBRATE"

    invoke-virtual {v1, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1a

    move v1, v6

    goto :goto_c

    :cond_1a
    const/4 v1, 0x0

    :goto_c
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "hasVibratePermission: granted = "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_d
    if-eqz v1, :cond_1b

    move v2, v6

    goto :goto_e

    :cond_1b
    const/4 v2, 0x0

    :goto_e
    if-eqz v2, :cond_1d

    if-eqz v7, :cond_1c

    iget-object v1, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOtry:Landroidx/lifecycle/LiveData$1;

    if-nez v1, :cond_1c

    new-instance v1, Landroidx/lifecycle/LiveData$1;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/lifecycle/LiveData$1;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOtry:Landroidx/lifecycle/LiveData$1;

    :cond_1c
    invoke-virtual {v7}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v1

    if-eqz v1, :cond_1d

    iget-object v2, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOtry:Landroidx/lifecycle/LiveData$1;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOtry:Landroidx/lifecycle/LiveData$1;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1d
    return-void
.end method

.method public final onPull(F)V
    .locals 0

    .line 1
    const-string p0, "BounceEdgeEffect"

    const-string p1, "onPull"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onPull(FF)V
    .locals 0

    .line 2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onPull2\uff1a"

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "BounceEdgeEffect"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onRelease()V
    .locals 1

    const-string p0, "BounceEdgeEffect"

    const-string v0, "onRelease"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
