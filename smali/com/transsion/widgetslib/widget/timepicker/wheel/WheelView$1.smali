.class public final Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$1;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$1;->this$0:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$1;->$r8$classId:I

    const/4 v1, 0x0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$1;->this$0:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsNeedMaxPull:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCyclic:Z

    if-nez v0, :cond_1

    invoke-virtual {p0, v1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getDataByIndex(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget v2, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v2, v0

    iget v3, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    iget v4, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mVisibleItems:I

    mul-int/2addr v3, v4

    int-to-float v3, v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    add-float v4, v3, v2

    iput v4, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mAmPmMaxUpPull:F

    sub-float/2addr v3, v2

    neg-float v3, v3

    iput v3, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mAmPmMaxDownPull:F

    add-float/2addr v0, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    iget v4, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMaxScrollY:I

    int-to-float v4, v4

    add-float/2addr v0, v4

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mNeedMaxUpPull:F

    sub-float/2addr v1, v2

    neg-float v0, v1

    div-float/2addr v0, v3

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mNeedMaxDownPull:F

    :cond_1
    :goto_0
    return-void

    :goto_1
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget-boolean v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    move v0, v1

    goto/16 :goto_5

    :cond_2
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v5

    iget-wide v7, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartTime:J

    sub-long/2addr v5, v7

    long-to-int v2, v5

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDuration:I

    if-ge v2, v5, :cond_6

    iget v6, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMode:I

    if-eqz v6, :cond_5

    if-eq v6, v3, :cond_3

    goto/16 :goto_4

    :cond_3
    int-to-float v2, v2

    int-to-float v5, v5

    div-float/2addr v2, v5

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float v7, v2, v6

    float-to-int v7, v7

    const/16 v8, 0x64

    if-ge v7, v8, :cond_4

    int-to-float v8, v7

    div-float/2addr v8, v6

    add-int/lit8 v9, v7, 0x1

    int-to-float v10, v9

    div-float/2addr v10, v6

    sget-object v6, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->SPLINE_POSITION:[F

    aget v7, v6, v7

    aget v6, v6, v9

    sub-float/2addr v6, v7

    sub-float/2addr v10, v8

    div-float/2addr v6, v10

    invoke-static {v2, v8, v6, v7}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(FFFF)F

    move-result v2

    goto :goto_2

    :cond_4
    const/high16 v2, 0x3f800000    # 1.0f

    move v6, v4

    :goto_2
    iget v7, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDistance:I

    int-to-float v7, v7

    mul-float/2addr v6, v7

    div-float/2addr v6, v5

    const/high16 v5, 0x447a0000    # 1000.0f

    mul-float/2addr v6, v5

    iput v6, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrVelocity:F

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartX:I

    iget v6, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalX:I

    sub-int/2addr v6, v5

    int-to-float v6, v6

    mul-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    add-int/2addr v6, v5

    iput v6, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrX:I

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMaxX:I

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    iput v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrX:I

    iget v6, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMinX:I

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrX:I

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartY:I

    iget v6, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalY:I

    sub-int/2addr v6, v5

    int-to-float v6, v6

    mul-float/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v2, v5

    iput v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrY:I

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMaxY:I

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrY:I

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMinY:I

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrY:I

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrX:I

    iget v6, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalX:I

    if-ne v5, v6, :cond_7

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalY:I

    if-ne v2, v5, :cond_7

    goto :goto_3

    :cond_5
    int-to-float v2, v2

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDurationReciprocal:F

    mul-float/2addr v2, v5

    iget-object v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mInterpolator:Landroid/view/animation/Interpolator;

    invoke-interface {v5, v2}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result v2

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartX:I

    iget v6, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDeltaX:F

    mul-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    add-int/2addr v6, v5

    iput v6, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrX:I

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartY:I

    iget v6, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDeltaY:F

    mul-float/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v2, v5

    iput v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrY:I

    goto :goto_4

    :cond_6
    iget v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalX:I

    iput v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrX:I

    iget v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalY:I

    iput v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrY:I

    :goto_3
    iput-boolean v3, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    :cond_7
    :goto_4
    move v0, v3

    :goto_5
    if-nez v0, :cond_8

    goto :goto_6

    :cond_8
    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    iget-object v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget-boolean v5, v2, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->getCurrY()I

    move-result v2

    int-to-float v2, v2

    iget-object v6, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    invoke-virtual {v6}, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->getFixedFlingValue()F

    move-result v6

    add-float/2addr v6, v2

    iput v6, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    iget-boolean v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCyclic:Z

    if-nez v2, :cond_b

    if-eqz v5, :cond_b

    cmpl-float v2, v0, v6

    if-nez v2, :cond_9

    goto :goto_6

    :cond_9
    iget-object v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mAnimatorAmpmReset:Landroid/animation/ValueAnimator;

    if-nez v2, :cond_a

    new-array v2, v1, [F

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mAnimatorAmpmReset:Landroid/animation/ValueAnimator;

    new-instance v5, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;

    const/high16 v7, 0x3e800000    # 0.25f

    invoke-direct {v5, v7, v4}, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;-><init>(FF)V

    invoke-virtual {v2, v5}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mAnimatorAmpmReset:Landroid/animation/ValueAnimator;

    const-wide/16 v4, 0xc8

    invoke-virtual {v2, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mAnimatorAmpmReset:Landroid/animation/ValueAnimator;

    new-instance v4, Lcom/transsion/widgetslib/view/damping/HeaderHelper$5;

    const/4 v5, 0x7

    invoke-direct {v4, v5, p0}, Lcom/transsion/widgetslib/view/damping/HeaderHelper$5;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    :cond_a
    iget-object v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mAnimatorAmpmReset:Landroid/animation/ValueAnimator;

    const/4 v4, 0x2

    new-array v4, v4, [F

    aput v0, v4, v1

    aput v6, v4, v3

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mAnimatorAmpmReset:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_6

    :cond_b
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->invalidateIfYChanged()V

    :goto_6
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget-boolean v0, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    if-eqz v0, :cond_c

    goto :goto_7

    :cond_c
    sget-object v0, Landroidx/core/view/ViewCompat;->sAccessibilityPaneVisibilityManager:Landroidx/core/view/ViewCompat$AccessibilityPaneVisibilityManager;

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollerRun:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$1;

    invoke-static {p0, v0}, Landroidx/core/view/ViewCompat$Api16Impl;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    :goto_7
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget-boolean v0, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    if-eqz v0, :cond_d

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :cond_d
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
