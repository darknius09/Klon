.class public final Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final DECELERATION_RATE:F

.field public static final SPLINE_POSITION:[F

.field public static final SPLINE_TIME:[F


# instance fields
.field public mCurrVelocity:F

.field public mCurrX:I

.field public mCurrY:I

.field public mDeceleration:F

.field public mDeltaX:F

.field public mDeltaY:F

.field public mDistance:I

.field public mDuration:I

.field public mDurationReciprocal:F

.field public mFinalX:I

.field public mFinalY:I

.field public mFinished:Z

.field public mFixedFlingValue:F

.field public mFlingFriction:F

.field public final mFlywheel:Z

.field public final mInterpolator:Landroid/view/animation/Interpolator;

.field public mMaxX:I

.field public mMaxY:I

.field public mMinX:I

.field public mMinY:I

.field public mMode:I

.field public final mPhysicalCoeff:F

.field public final mPpi:F

.field public final mSpring:Landroidx/dynamicanimation/animation/SpringAnimation;

.field public mStartTime:J

.field public mStartX:I

.field public mStartY:I

.field public mVelocity:F


# direct methods
.method public static constructor <clinit>()V
    .locals 19

    const-wide v0, 0x3fe8f5c28f5c28f6L    # 0.78

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide v2, 0x3feccccccccccccdL    # 0.9

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    div-double/2addr v0, v2

    double-to-float v0, v0

    sput v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->DECELERATION_RATE:F

    const/16 v0, 0x65

    new-array v1, v0, [F

    sput-object v1, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->SPLINE_POSITION:[F

    new-array v0, v0, [F

    sput-object v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->SPLINE_TIME:[F

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v1

    move v1, v0

    :goto_0
    const/16 v3, 0x64

    const/high16 v4, 0x3f800000    # 1.0f

    if-ge v2, v3, :cond_4

    int-to-float v3, v2

    const/high16 v5, 0x42c80000    # 100.0f

    div-float v5, v3, v5

    move v3, v4

    :goto_1
    sub-float v6, v3, v0

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v6, v0

    const/high16 v8, 0x40400000    # 3.0f

    mul-float v9, v6, v8

    sub-float v10, v4, v6

    mul-float/2addr v9, v10

    const v11, 0x3e333333    # 0.175f

    mul-float v12, v10, v11

    const v13, 0x3eb33334    # 0.35000002f

    mul-float v14, v6, v13

    add-float/2addr v14, v12

    mul-float/2addr v14, v9

    mul-float v12, v6, v6

    mul-float/2addr v12, v6

    add-float/2addr v14, v12

    sub-float v15, v14, v5

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v15

    move/from16 v16, v14

    float-to-double v13, v15

    const-wide v17, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v13, v13, v17

    if-gez v13, :cond_2

    sget-object v3, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->SPLINE_POSITION:[F

    const/high16 v13, 0x3f000000    # 0.5f

    mul-float/2addr v10, v13

    add-float/2addr v10, v6

    mul-float/2addr v10, v9

    add-float/2addr v10, v12

    aput v10, v3, v2

    move v3, v4

    :goto_2
    sub-float v6, v3, v1

    div-float/2addr v6, v7

    add-float/2addr v6, v1

    mul-float v9, v6, v8

    sub-float v10, v4, v6

    mul-float/2addr v9, v10

    mul-float v12, v10, v13

    add-float/2addr v12, v6

    mul-float/2addr v12, v9

    mul-float v14, v6, v6

    mul-float/2addr v14, v6

    add-float/2addr v12, v14

    sub-float v15, v12, v5

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v15

    float-to-double v7, v15

    cmpg-double v7, v7, v17

    if-gez v7, :cond_0

    sget-object v3, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->SPLINE_TIME:[F

    mul-float/2addr v10, v11

    const v7, 0x3eb33334    # 0.35000002f

    mul-float/2addr v6, v7

    add-float/2addr v6, v10

    mul-float/2addr v6, v9

    add-float/2addr v6, v14

    aput v6, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const v7, 0x3eb33334    # 0.35000002f

    cmpl-float v8, v12, v5

    if-lez v8, :cond_1

    move v3, v6

    goto :goto_3

    :cond_1
    move v1, v6

    :goto_3
    const/high16 v7, 0x40000000    # 2.0f

    const/high16 v8, 0x40400000    # 3.0f

    goto :goto_2

    :cond_2
    cmpl-float v7, v16, v5

    if-lez v7, :cond_3

    move v3, v6

    goto :goto_1

    :cond_3
    move v0, v6

    goto :goto_1

    :cond_4
    sget-object v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->SPLINE_POSITION:[F

    sget-object v1, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->SPLINE_TIME:[F

    aput v4, v1, v3

    aput v4, v0, v3

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/animation/OvershootInterpolator;)V
    .locals 4

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v1, 0xb

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Landroid/view/ViewConfiguration;->getScrollFriction()F

    move-result v1

    iput v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFlingFriction:F

    new-instance v1, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller$1;

    invoke-direct {v1, p0, v3}, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller$1;-><init>(Ljava/lang/Object;I)V

    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mInterpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x43200000    # 160.0f

    mul-float/2addr p1, p2

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mPpi:F

    invoke-static {}, Landroid/view/ViewConfiguration;->getScrollFriction()F

    move-result p2

    const v2, 0x43c10b3d

    mul-float v3, p1, v2

    mul-float/2addr v3, p2

    iput v3, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDeceleration:F

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFlywheel:Z

    mul-float/2addr p1, v2

    const/high16 p2, 0x3e800000    # 0.25f

    mul-float/2addr p1, p2

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mPhysicalCoeff:F

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mSpring:Landroidx/dynamicanimation/animation/SpringAnimation;

    if-nez p1, :cond_1

    new-instance p1, Landroidx/dynamicanimation/animation/SpringAnimation;

    invoke-direct {p1, p0, v1}, Landroidx/dynamicanimation/animation/SpringAnimation;-><init>(Ljava/lang/Object;Loneid/a;)V

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mSpring:Landroidx/dynamicanimation/animation/SpringAnimation;

    :cond_1
    return-void
.end method


# virtual methods
.method public getCurrVelocity()F
    .locals 6

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrVelocity:F

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mVelocity:F

    iget v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDeceleration:F

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartTime:J

    sub-long/2addr v2, v4

    long-to-int p0, v2

    int-to-float p0, p0

    mul-float/2addr v1, p0

    const/high16 p0, 0x44fa0000    # 2000.0f

    div-float/2addr v1, p0

    sub-float p0, v0, v1

    :goto_0
    return p0
.end method

.method public final getCurrX()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrX:I

    return p0
.end method

.method public final getCurrY()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrY:I

    return p0
.end method

.method public final getDuration()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDuration:I

    return p0
.end method

.method public final getFinalX()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalX:I

    return p0
.end method

.method public final getFinalY()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalY:I

    return p0
.end method

.method public getFixedFlingValue()F
    .locals 4

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMode:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartTime:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    iget v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDuration:I

    if-ge v0, v1, :cond_3

    if-lez v1, :cond_3

    iget-boolean v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    int-to-float v0, v0

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mInterpolator:Landroid/view/animation/Interpolator;

    if-eqz v1, :cond_2

    invoke-interface {v1, v0}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result v0

    :cond_2
    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFixedFlingValue:F

    mul-float/2addr v0, p0

    return v0

    :cond_3
    :goto_0
    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFixedFlingValue:F

    return p0
.end method

.method public final getStartX()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartX:I

    return p0
.end method

.method public final getStartY()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartY:I

    return p0
.end method

.method public setFinalX(I)V
    .locals 1

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalX:I

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartX:I

    sub-int/2addr p1, v0

    int-to-float p1, p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDeltaX:F

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    return-void
.end method

.method public setFinalY(I)V
    .locals 1

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalY:I

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartY:I

    sub-int/2addr p1, v0

    int-to-float p1, p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDeltaY:F

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    return-void
.end method

.method public setFixedFlingValue(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFixedFlingValue:F

    return-void
.end method

.method public final setFriction(F)V
    .locals 2

    const v0, 0x43c10b3d

    iget v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mPpi:F

    mul-float/2addr v1, v0

    mul-float/2addr v1, p1

    iput v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDeceleration:F

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFlingFriction:F

    return-void
.end method

.method public final startSpring(FFZ)V
    .locals 3

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mSpring:Landroidx/dynamicanimation/animation/SpringAnimation;

    if-eqz v0, :cond_0

    iget-boolean v1, v0, Landroidx/dynamicanimation/animation/SpringAnimation;->mRunning:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->cancel()V

    :cond_0
    new-instance v1, Landroidx/dynamicanimation/animation/SpringForce;

    const/4 v2, 0x0

    invoke-direct {v1, p2, v2}, Landroidx/dynamicanimation/animation/SpringForce;-><init>(FI)V

    const/high16 p2, 0x42480000    # 50.0f

    invoke-virtual {v1, p2}, Landroidx/dynamicanimation/animation/SpringForce;->setStiffness(F)V

    const p2, 0x3f8ccccd    # 1.1f

    invoke-virtual {v1, p2}, Landroidx/dynamicanimation/animation/SpringForce;->setDampingRatio(F)V

    iput-object v1, v0, Landroidx/dynamicanimation/animation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    if-nez p3, :cond_1

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mVelocity:F

    const/high16 p2, 0x457a0000    # 4000.0f

    invoke-static {p0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p0

    iput p0, v0, Landroidx/dynamicanimation/animation/SpringAnimation;->mVelocity:F

    :cond_1
    iput p1, v0, Landroidx/dynamicanimation/animation/SpringAnimation;->mValue:F

    const/4 p0, 0x1

    iput-boolean p0, v0, Landroidx/dynamicanimation/animation/SpringAnimation;->mStartValueIsSet:Z

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->start()V

    return-void
.end method
