.class public final Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# instance fields
.field public final synthetic this$0:Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16;


# direct methods
.method public constructor <init>(Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16;)V
    .locals 0

    iput-object p1, p0, Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16$1;->this$0:Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final doFrame(J)V
    .locals 21

    move-object/from16 v0, p0

    iget-object v0, v0, Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16$1;->this$0:Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16;

    iget-object v0, v0, Landroidx/lifecycle/Lifecycle;->mInternalScopeRef:Ljava/lang/Object;

    check-cast v0, Lcom/transsion/athena/anateh/aethna;

    iget-object v0, v0, Lcom/transsion/athena/anateh/aethna;->b:Ljava/lang/Object;

    check-cast v0, Landroidx/dynamicanimation/animation/AnimationHandler;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    const/4 v5, 0x0

    :goto_0
    iget-object v6, v0, Landroidx/dynamicanimation/animation/AnimationHandler;->mAnimationCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v5, v7, :cond_8

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/dynamicanimation/animation/AnimationHandler$AnimationFrameCallback;

    if-nez v6, :cond_0

    goto/16 :goto_6

    :cond_0
    iget-object v7, v0, Landroidx/dynamicanimation/animation/AnimationHandler;->mDelayedCallbackStartTime:Landroidx/collection/SimpleArrayMap;

    const/4 v8, 0x0

    invoke-virtual {v7, v6, v8}, Landroidx/collection/SimpleArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    if-nez v8, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    cmp-long v8, v8, v3

    if-gez v8, :cond_2

    invoke-virtual {v7, v6}, Landroidx/collection/SimpleArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    const/4 v7, 0x1

    goto :goto_2

    :cond_2
    const/4 v7, 0x0

    :goto_2
    if-eqz v7, :cond_7

    check-cast v6, Landroidx/dynamicanimation/animation/SpringAnimation;

    iget-wide v7, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mLastFrameTime:J

    const-wide/16 v9, 0x0

    cmp-long v9, v7, v9

    if-nez v9, :cond_3

    iput-wide v1, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mLastFrameTime:J

    iget v7, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mValue:F

    invoke-virtual {v6, v7}, Landroidx/dynamicanimation/animation/SpringAnimation;->setPropertyValue(F)V

    goto/16 :goto_6

    :cond_3
    sub-long v7, v1, v7

    iput-wide v1, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mLastFrameTime:J

    iget v9, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mPendingPosition:F

    const v10, 0x7f7fffff    # Float.MAX_VALUE

    cmpl-float v9, v9, v10

    iget-object v11, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    if-eqz v9, :cond_4

    iget-wide v12, v11, Landroidx/dynamicanimation/animation/SpringForce;->mFinalPosition:D

    iget v9, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mValue:F

    float-to-double v12, v9

    iget v9, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mVelocity:F

    float-to-double v14, v9

    const-wide/16 v16, 0x2

    div-long v7, v7, v16

    move-wide/from16 v16, v7

    invoke-virtual/range {v11 .. v17}, Landroidx/dynamicanimation/animation/SpringForce;->updateValues(DDJ)Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;

    move-result-object v9

    iget-object v11, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    iget v12, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mPendingPosition:F

    float-to-double v12, v12

    iput-wide v12, v11, Landroidx/dynamicanimation/animation/SpringForce;->mFinalPosition:D

    iput v10, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mPendingPosition:F

    iget v12, v9, Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;->mValue:F

    float-to-double v12, v12

    iget v9, v9, Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;->mVelocity:F

    goto :goto_3

    :cond_4
    iget v9, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mValue:F

    float-to-double v12, v9

    iget v9, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mVelocity:F

    :goto_3
    move-wide/from16 v19, v7

    move-object v14, v11

    move-wide v15, v12

    float-to-double v7, v9

    move-wide/from16 v17, v7

    invoke-virtual/range {v14 .. v20}, Landroidx/dynamicanimation/animation/SpringForce;->updateValues(DDJ)Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;

    move-result-object v7

    iget v8, v7, Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;->mValue:F

    iput v8, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mValue:F

    iget v7, v7, Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;->mVelocity:F

    iput v7, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mVelocity:F

    const v7, -0x800001

    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iput v8, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mValue:F

    invoke-static {v8, v10}, Ljava/lang/Math;->min(FF)F

    move-result v8

    iput v8, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mValue:F

    iget v9, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mVelocity:F

    iget-object v11, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    float-to-double v12, v9

    iget-wide v14, v11, Landroidx/dynamicanimation/animation/SpringForce;->mVelocityThreshold:D

    cmpg-double v9, v12, v14

    if-gez v9, :cond_5

    iget-wide v12, v11, Landroidx/dynamicanimation/animation/SpringForce;->mFinalPosition:D

    double-to-float v9, v12

    sub-float/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    float-to-double v8, v8

    iget-wide v11, v11, Landroidx/dynamicanimation/animation/SpringForce;->mValueThreshold:D

    cmpg-double v8, v8, v11

    if-gez v8, :cond_5

    const/4 v8, 0x1

    goto :goto_4

    :cond_5
    const/4 v8, 0x0

    :goto_4
    if-eqz v8, :cond_6

    iget-object v8, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    iget-wide v8, v8, Landroidx/dynamicanimation/animation/SpringForce;->mFinalPosition:D

    double-to-float v8, v8

    iput v8, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mValue:F

    const/4 v8, 0x0

    iput v8, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mVelocity:F

    const/4 v8, 0x1

    goto :goto_5

    :cond_6
    const/4 v8, 0x0

    :goto_5
    iget v9, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mValue:F

    invoke-static {v9, v10}, Ljava/lang/Math;->min(FF)F

    move-result v9

    iput v9, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mValue:F

    invoke-static {v9, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    iput v7, v6, Landroidx/dynamicanimation/animation/SpringAnimation;->mValue:F

    invoke-virtual {v6, v7}, Landroidx/dynamicanimation/animation/SpringAnimation;->setPropertyValue(F)V

    if-eqz v8, :cond_7

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroidx/dynamicanimation/animation/SpringAnimation;->endAnimationInternal(Z)V

    :cond_7
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_8
    iget-boolean v1, v0, Landroidx/dynamicanimation/animation/AnimationHandler;->mListDirty:Z

    if-eqz v1, :cond_b

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_9
    :goto_7
    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_a

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_9

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_7

    :cond_a
    const/4 v1, 0x0

    iput-boolean v1, v0, Landroidx/dynamicanimation/animation/AnimationHandler;->mListDirty:Z

    :cond_b
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_d

    iget-object v1, v0, Landroidx/dynamicanimation/animation/AnimationHandler;->mProvider:Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16;

    if-nez v1, :cond_c

    new-instance v1, Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16;

    iget-object v2, v0, Landroidx/dynamicanimation/animation/AnimationHandler;->mCallbackDispatcher:Lcom/transsion/athena/anateh/aethna;

    invoke-direct {v1, v2}, Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16;-><init>(Lcom/transsion/athena/anateh/aethna;)V

    iput-object v1, v0, Landroidx/dynamicanimation/animation/AnimationHandler;->mProvider:Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16;

    :cond_c
    iget-object v0, v0, Landroidx/dynamicanimation/animation/AnimationHandler;->mProvider:Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16;

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16;->postFrameCallback()V

    :cond_d
    return-void
.end method
