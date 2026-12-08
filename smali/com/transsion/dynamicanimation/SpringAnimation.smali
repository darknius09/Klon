.class public final Lcom/transsion/dynamicanimation/SpringAnimation;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/dynamicanimation/AnimationHandler$AnimationFrameCallback;


# static fields
.field public static final ALPHA:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

.field public static final ROTATION:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

.field public static final ROTATION_X:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

.field public static final ROTATION_Y:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

.field public static final SCALE_X:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

.field public static final SCALE_Y:Lcom/transsion/dynamicanimation/DynamicAnimation$1;


# instance fields
.field public mAnimationHandler:Lcom/transsion/dynamicanimation/AnimationHandler;

.field public final mEndListeners:Ljava/util/ArrayList;

.field public mLastFrameTime:J

.field public mMinVisibleChange:F

.field public mPendingPosition:F

.field public final mProperty:Loneid/a;

.field public mRunning:Z

.field public mSpring:Lcom/transsion/dynamicanimation/SpringForce;

.field public mStartValueIsSet:Z

.field public final mTarget:Ljava/lang/Object;

.field public final mUpdateListeners:Ljava/util/ArrayList;

.field public mValue:F

.field public mVelocity:F


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;-><init>(I)V

    sput-object v0, Lcom/transsion/dynamicanimation/SpringAnimation;->SCALE_X:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    new-instance v0, Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;-><init>(I)V

    sput-object v0, Lcom/transsion/dynamicanimation/SpringAnimation;->SCALE_Y:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    new-instance v0, Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;-><init>(I)V

    sput-object v0, Lcom/transsion/dynamicanimation/SpringAnimation;->ROTATION:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    new-instance v0, Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    const/16 v1, 0xb

    invoke-direct {v0, v1}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;-><init>(I)V

    sput-object v0, Lcom/transsion/dynamicanimation/SpringAnimation;->ROTATION_X:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    new-instance v0, Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    const/16 v1, 0xc

    invoke-direct {v0, v1}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;-><init>(I)V

    sput-object v0, Lcom/transsion/dynamicanimation/SpringAnimation;->ROTATION_Y:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    new-instance v0, Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;-><init>(I)V

    sput-object v0, Lcom/transsion/dynamicanimation/SpringAnimation;->ALPHA:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lcom/transsion/dynamicanimation/DynamicAnimation$1;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mVelocity:F

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    iput v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mStartValueIsSet:Z

    iput-boolean v1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mRunning:Z

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mLastFrameTime:J

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mEndListeners:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mUpdateListeners:Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mTarget:Ljava/lang/Object;

    iput-object p2, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mProperty:Loneid/a;

    sget-object p1, Lcom/transsion/dynamicanimation/SpringAnimation;->ROTATION:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    if-eq p2, p1, :cond_4

    sget-object p1, Lcom/transsion/dynamicanimation/SpringAnimation;->ROTATION_X:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    if-eq p2, p1, :cond_4

    sget-object p1, Lcom/transsion/dynamicanimation/SpringAnimation;->ROTATION_Y:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    if-ne p2, p1, :cond_0

    goto :goto_1

    :cond_0
    sget-object p1, Lcom/transsion/dynamicanimation/SpringAnimation;->ALPHA:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    if-ne p2, p1, :cond_1

    const/high16 p1, 0x3b800000    # 0.00390625f

    goto :goto_2

    :cond_1
    sget-object p1, Lcom/transsion/dynamicanimation/SpringAnimation;->SCALE_X:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    if-eq p2, p1, :cond_3

    sget-object p1, Lcom/transsion/dynamicanimation/SpringAnimation;->SCALE_Y:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    if-ne p2, p1, :cond_2

    goto :goto_0

    :cond_2
    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_3
    :goto_0
    const p1, 0x3b03126f    # 0.002f

    goto :goto_2

    :cond_4
    :goto_1
    const p1, 0x3dcccccd    # 0.1f

    :goto_2
    iput p1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mMinVisibleChange:F

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mSpring:Lcom/transsion/dynamicanimation/SpringForce;

    iput v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mPendingPosition:F

    return-void
.end method


# virtual methods
.method public final doAnimationFrame(J)Z
    .locals 13

    iget-wide v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mLastFrameTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    const/4 v5, 0x0

    if-nez v4, :cond_0

    iput-wide p1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mLastFrameTime:J

    iget p1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    invoke-virtual {p0, p1}, Lcom/transsion/dynamicanimation/SpringAnimation;->setPropertyValue(F)V

    goto/16 :goto_5

    :cond_0
    sub-long v0, p1, v0

    iput-wide p1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mLastFrameTime:J

    iget p1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mPendingPosition:F

    const p2, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {p1, p2}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    if-eqz p1, :cond_1

    iget-object v6, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mSpring:Lcom/transsion/dynamicanimation/SpringForce;

    iget p1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    float-to-double v7, p1

    iget p1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mVelocity:F

    float-to-double v9, p1

    const-wide/16 v11, 0x2

    div-long/2addr v0, v11

    move-wide v11, v0

    invoke-virtual/range {v6 .. v12}, Lcom/transsion/dynamicanimation/SpringForce;->updateValues(DDJ)Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;

    move-result-object p1

    iget-object v4, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mSpring:Lcom/transsion/dynamicanimation/SpringForce;

    iget v6, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mPendingPosition:F

    float-to-double v6, v6

    iput-wide v6, v4, Lcom/transsion/dynamicanimation/SpringForce;->mFinalPosition:D

    iput p2, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mPendingPosition:F

    iget v6, p1, Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;->mValue:F

    float-to-double v6, v6

    iget p1, p1, Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;->mVelocity:F

    goto :goto_0

    :cond_1
    iget-object v4, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mSpring:Lcom/transsion/dynamicanimation/SpringForce;

    iget p1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    float-to-double v6, p1

    iget p1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mVelocity:F

    move-wide v11, v0

    :goto_0
    move-wide v7, v6

    move-object v6, v4

    float-to-double v9, p1

    invoke-virtual/range {v6 .. v12}, Lcom/transsion/dynamicanimation/SpringForce;->updateValues(DDJ)Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;

    move-result-object p1

    iget v0, p1, Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;->mValue:F

    iput v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    iget p1, p1, Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;->mVelocity:F

    iput p1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mVelocity:F

    const p1, -0x800001

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    iget v1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mVelocity:F

    iget-object v4, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mSpring:Lcom/transsion/dynamicanimation/SpringForce;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-double v6, v1

    iget-wide v8, v4, Lcom/transsion/dynamicanimation/SpringForce;->mVelocityThreshold:D

    cmpg-double v1, v6, v8

    const/4 v6, 0x1

    if-gez v1, :cond_2

    iget-wide v7, v4, Lcom/transsion/dynamicanimation/SpringForce;->mFinalPosition:D

    double-to-float v1, v7

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v0, v0

    iget-wide v7, v4, Lcom/transsion/dynamicanimation/SpringForce;->mValueThreshold:D

    cmpg-double v0, v0, v7

    if-gez v0, :cond_2

    move v0, v6

    goto :goto_1

    :cond_2
    move v0, v5

    :goto_1
    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mSpring:Lcom/transsion/dynamicanimation/SpringForce;

    iget-wide v0, v0, Lcom/transsion/dynamicanimation/SpringForce;->mFinalPosition:D

    double-to-float v0, v0

    iput v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mVelocity:F

    move v0, v6

    goto :goto_2

    :cond_3
    move v0, v5

    :goto_2
    iget v1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    iput p2, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    invoke-virtual {p0, p1}, Lcom/transsion/dynamicanimation/SpringAnimation;->setPropertyValue(F)V

    if-eqz v0, :cond_8

    iput-boolean v5, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mRunning:Z

    invoke-virtual {p0}, Lcom/transsion/dynamicanimation/SpringAnimation;->getAnimationHandler()Lcom/transsion/dynamicanimation/AnimationHandler;

    move-result-object p1

    iget-object p2, p1, Lcom/transsion/dynamicanimation/AnimationHandler;->mDelayedCallbackStartTime:Landroid/util/ArrayMap;

    invoke-virtual {p2, p0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p1, Lcom/transsion/dynamicanimation/AnimationHandler;->mAnimationCallbacks:Ljava/util/ArrayList;

    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    const/4 v4, 0x0

    if-ltz v1, :cond_4

    invoke-virtual {p2, v1, v4}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    iput-boolean v6, p1, Lcom/transsion/dynamicanimation/AnimationHandler;->mListDirty:Z

    :cond_4
    iput-wide v2, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mLastFrameTime:J

    iput-boolean v5, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mStartValueIsSet:Z

    :goto_3
    iget-object p1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mEndListeners:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge v5, p2, :cond_6

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_5

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_5
    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/Object;)V

    throw v4

    :cond_6
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    :cond_7
    :goto_4
    add-int/lit8 p0, p0, -0x1

    if-ltz p0, :cond_8

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_7

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_4

    :cond_8
    move v5, v0

    :goto_5
    return v5
.end method

.method public final getAnimationHandler()Lcom/transsion/dynamicanimation/AnimationHandler;
    .locals 3

    iget-object v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mAnimationHandler:Lcom/transsion/dynamicanimation/AnimationHandler;

    if-nez v0, :cond_1

    sget-object v0, Lcom/transsion/dynamicanimation/AnimationHandler;->sAnimatorHandler:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Lcom/transsion/dynamicanimation/AnimationHandler;

    new-instance v2, Lcom/transsion/athena/aethna/anehat/athena;

    invoke-direct {v2}, Lcom/transsion/athena/aethna/anehat/athena;-><init>()V

    invoke-direct {v1, v2}, Lcom/transsion/dynamicanimation/AnimationHandler;-><init>(Lcom/transsion/athena/aethna/anehat/athena;)V

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_0
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/dynamicanimation/AnimationHandler;

    iput-object v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mAnimationHandler:Lcom/transsion/dynamicanimation/AnimationHandler;

    :cond_1
    iget-object p0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mAnimationHandler:Lcom/transsion/dynamicanimation/AnimationHandler;

    return-object p0
.end method

.method public final setMinimumVisibleChange()V
    .locals 1

    const v0, 0x3b03126f    # 0.002f

    iput v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mMinVisibleChange:F

    return-void
.end method

.method public final setPropertyValue(F)V
    .locals 3

    iget-object v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mProperty:Loneid/a;

    check-cast v0, Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    iget v1, v0, Lcom/transsion/dynamicanimation/DynamicAnimation$1;->$r8$classId:I

    iget-object v2, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mTarget:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2, p1}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;->setValue(Landroid/view/View;F)V

    goto :goto_0

    :pswitch_1
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2, p1}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;->setValue(Landroid/view/View;F)V

    goto :goto_0

    :pswitch_2
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2, p1}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;->setValue(Landroid/view/View;F)V

    goto :goto_0

    :pswitch_3
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2, p1}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;->setValue(Landroid/view/View;F)V

    goto :goto_0

    :pswitch_4
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2, p1}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;->setValue(Landroid/view/View;F)V

    goto :goto_0

    :pswitch_5
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2, p1}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;->setValue(Landroid/view/View;F)V

    :goto_0
    const/4 p1, 0x0

    :goto_1
    iget-object v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mUpdateListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_0
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    :cond_2
    :goto_2
    add-int/lit8 p0, p0, -0x1

    if-ltz p0, :cond_3

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_2

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_2

    :cond_3
    return-void

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_5
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final start()V
    .locals 7

    iget-object v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mSpring:Lcom/transsion/dynamicanimation/SpringForce;

    if-eqz v0, :cond_6

    iget-wide v1, v0, Lcom/transsion/dynamicanimation/SpringForce;->mFinalPosition:D

    double-to-float v1, v1

    float-to-double v1, v1

    const v3, 0x7f7fffff    # Float.MAX_VALUE

    float-to-double v4, v3

    cmpl-double v4, v1, v4

    if-gtz v4, :cond_5

    const v4, -0x800001

    float-to-double v5, v4

    cmpg-double v1, v1, v5

    if-ltz v1, :cond_4

    iget v1, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mMinVisibleChange:F

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    iput-wide v1, v0, Lcom/transsion/dynamicanimation/SpringForce;->mValueThreshold:D

    const-wide v5, 0x404f400000000000L    # 62.5

    mul-double/2addr v1, v5

    iput-wide v1, v0, Lcom/transsion/dynamicanimation/SpringForce;->mVelocityThreshold:D

    iget-boolean v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mRunning:Z

    if-nez v0, :cond_3

    if-nez v0, :cond_3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mRunning:Z

    iget-boolean v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mStartValueIsSet:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mProperty:Loneid/a;

    check-cast v0, Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    iget v1, v0, Lcom/transsion/dynamicanimation/DynamicAnimation$1;->$r8$classId:I

    iget-object v2, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mTarget:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;->getValue(Landroid/view/View;)F

    move-result v0

    goto :goto_0

    :pswitch_1
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;->getValue(Landroid/view/View;)F

    move-result v0

    goto :goto_0

    :pswitch_2
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;->getValue(Landroid/view/View;)F

    move-result v0

    goto :goto_0

    :pswitch_3
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;->getValue(Landroid/view/View;)F

    move-result v0

    goto :goto_0

    :pswitch_4
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;->getValue(Landroid/view/View;)F

    move-result v0

    goto :goto_0

    :pswitch_5
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2}, Lcom/transsion/dynamicanimation/DynamicAnimation$1;->getValue(Landroid/view/View;)F

    move-result v0

    :goto_0
    iput v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    :cond_0
    iget v0, p0, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    cmpl-float v1, v0, v3

    if-gtz v1, :cond_2

    cmpg-float v0, v0, v4

    if-ltz v0, :cond_2

    invoke-virtual {p0}, Lcom/transsion/dynamicanimation/SpringAnimation;->getAnimationHandler()Lcom/transsion/dynamicanimation/AnimationHandler;

    move-result-object v0

    iget-object v1, v0, Lcom/transsion/dynamicanimation/AnimationHandler;->mAnimationCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, v0, Lcom/transsion/dynamicanimation/AnimationHandler;->mRunnable:Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    iget-object v0, v0, Lcom/transsion/dynamicanimation/AnimationHandler;->mScheduler:Lcom/transsion/dynamicanimation/AnimationHandler$FrameCallbackScheduler;

    invoke-interface {v0, v2}, Lcom/transsion/dynamicanimation/AnimationHandler$FrameCallbackScheduler;->postFrameCallback(Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;)V

    :cond_1
    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Starting value need to be in between min value and max value"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_1
    return-void

    :cond_4
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Final position of the spring cannot be less than the min value."

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Final position of the spring cannot be greater than the max value."

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Incomplete SpringAnimation: Either final position or a spring force needs to be set."

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_5
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
