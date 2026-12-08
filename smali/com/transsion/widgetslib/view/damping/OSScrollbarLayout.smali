.class public Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public mAnimScrollBarFade:Landroid/animation/ValueAnimator;

.field public mBarBottom:I

.field public mBarCanSlideDistance:I

.field public mBarMarginRight:I

.field public mBarMarginTop:I

.field public mBarMinLen:I

.field public mBarPullMinLen:I

.field public mBarTop:I

.field public mBarWidth:I

.field public mBottomEdgeAnimListener:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;

.field public mHasScrollBar:Z

.field public mHeight:I

.field public mIsDownScroll:Z

.field public mLayoutContentCanSlideDistance:I

.field public mLayoutType:I

.field public final mRect:Landroid/graphics/Rect;

.field public final mRunnableFade:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$6;

.field public mScrollRange:I

.field public mSpringAnimBottomEdge:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

.field public mSpringAnimTopEdge:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

.field public mTopEdgeAnimListener:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;

.field public mTranslationY:F

.field public mViewOver:Landroid/view/View;

.field public mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

.field public mWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mRect:Landroid/graphics/Rect;

    const/4 v0, 0x0

    iput v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mLayoutType:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mTranslationY:F

    new-instance v1, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$6;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$6;-><init>(Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;I)V

    iput-object v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mRunnableFade:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$6;

    sget-object v1, Lcom/transsion/widgetslib/R$styleable;->OSScrollbarLayout:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v2, v1, p2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v2, v3, p2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    float-to-int v3, v3

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v2, v4, p2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v4

    float-to-int v4, v4

    if-nez p1, :cond_0

    iput v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarMarginRight:I

    iput v3, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarMarginTop:I

    iput v4, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarWidth:I

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarMarginRight:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarMarginTop:I

    const/4 v0, 0x2

    invoke-virtual {p1, v0, v4}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarWidth:I

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    :goto_0
    const/high16 p1, 0x41000000    # 8.0f

    invoke-static {v2, p1, p2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarPullMinLen:I

    const/high16 p1, 0x42700000    # 60.0f

    invoke-static {v2, p1, p2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarMinLen:I

    return-void
.end method

.method public static cancelAnim(Landroid/animation/ValueAnimator;)V
    .locals 0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/Animator;->cancel()V

    :cond_0
    return-void
.end method


# virtual methods
.method public final onDetachedFromWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->cancelAnim(Landroid/animation/ValueAnimator;)V

    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mRunnableFade:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$6;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public final onSizeChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewOver:Landroid/view/View;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2, p2}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->updateScrollBar(Landroid/view/View;II)V

    return-void
.end method

.method public final onVisibilityAggregated(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->onVisibilityAggregated(Z)V

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->playAnimScrollBarFade()V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-static {p0}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->cancelAnim(Landroid/animation/ValueAnimator;)V

    :goto_0
    return-void
.end method

.method public final playAnimScrollBarFade()V
    .locals 5

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mHasScrollBar:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_1

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewOver:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getScrollBarFadeDuration()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/transsion/widgetslib/view/damping/HeaderHelper$5;

    const/4 v2, 0x4

    invoke-direct {v1, v2, p0}, Lcom/transsion/widgetslib/view/damping/HeaderHelper$5;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    :cond_1
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewOver:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getScrollBarDefaultDelayBeforeFade()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x4

    mul-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    :cond_2
    :goto_0
    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method public final sendScrollBarFadeMsg()V
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mHasScrollBar:Z

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mRunnableFade:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$6;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    const-wide/16 v1, 0x64

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method public setOverScrollView(Landroid/view/View;)V
    .locals 9

    const-string v0, "getFieldValue error"

    if-nez p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewOver:Landroid/view/View;

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setVerticalScrollbarThumbDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    instance-of v3, p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v3, :cond_1

    iput v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mLayoutType:I

    move-object v3, p1

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView;

    new-instance v4, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$2;

    invoke-direct {v4, p0, v3}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$2;-><init>(Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {v3, v4}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    :cond_1
    instance-of v3, p1, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;

    if-eqz v3, :cond_2

    check-cast p1, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;

    new-instance v3, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$3;

    invoke-direct {v3, p0, p1}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$3;-><init>(Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;)V

    invoke-virtual {p1, v3}, Landroid/view/View;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    :cond_2
    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewOver:Landroid/view/View;

    instance-of v3, p1, Landroidx/recyclerview/widget/RecyclerView;

    const-wide/16 v4, 0x64

    if-eqz v3, :cond_3

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    new-instance v3, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;

    const/4 v6, 0x5

    invoke-direct {v3, p0, v6, p1}, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p0, v3, v4, v5}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewOver:Landroid/view/View;

    instance-of v3, p1, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;

    if-eqz v3, :cond_c

    if-nez p1, :cond_4

    goto/16 :goto_2

    :cond_4
    iget-object v3, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mSpringAnimTopEdge:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    const/4 v6, 0x0

    const-string v7, "OSScrollbarLayout"

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mSpringAnimBottomEdge:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    if-nez v3, :cond_9

    :cond_5
    instance-of v3, p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v3, :cond_7

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    const-string v3, "mTopGlow"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    :try_start_0
    invoke-virtual {v8, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    invoke-static {v7, v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v3, v6

    :goto_0
    instance-of v8, v3, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    if-eqz v8, :cond_6

    iget-object v8, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mSpringAnimTopEdge:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    if-nez v8, :cond_6

    check-cast v3, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    iget-object v3, v3, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    iput-object v3, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mSpringAnimTopEdge:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    :cond_6
    const-string v3, "mBottomGlow"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    :try_start_1
    invoke-virtual {v8, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    invoke-static {v7, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object p1, v6

    :goto_1
    instance-of v0, p1, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mSpringAnimBottomEdge:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    if-nez v0, :cond_7

    check-cast p1, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    iget-object p1, p1, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    iput-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mSpringAnimBottomEdge:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    :cond_7
    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewOver:Landroid/view/View;

    instance-of v0, p1, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;

    if-eqz v0, :cond_9

    check-cast p1, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;

    invoke-virtual {p1}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->getEdgeGlowTop()Landroid/widget/EdgeEffect;

    move-result-object v0

    instance-of v0, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->getEdgeGlowTop()Landroid/widget/EdgeEffect;

    move-result-object v0

    check-cast v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    iget-object v0, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    iput-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mSpringAnimTopEdge:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    :cond_8
    invoke-virtual {p1}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->getEdgeGlowBottom()Landroid/widget/EdgeEffect;

    move-result-object v0

    instance-of v0, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    if-eqz v0, :cond_9

    invoke-virtual {p1}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->getEdgeGlowBottom()Landroid/widget/EdgeEffect;

    move-result-object p1

    check-cast p1, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    iget-object p1, p1, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    iput-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mSpringAnimBottomEdge:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    :cond_9
    :try_start_2
    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mSpringAnimTopEdge:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    if-eqz p1, :cond_a

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mTopEdgeAnimListener:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;

    if-nez v0, :cond_a

    new-instance v0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;

    invoke-direct {v0, p0, v2}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;-><init>(Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;I)V

    iput-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mTopEdgeAnimListener:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;

    invoke-virtual {p1, v0}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->addUpdateListener(Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOconst;)V

    :cond_a
    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mSpringAnimBottomEdge:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    if-eqz p1, :cond_b

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBottomEdgeAnimListener:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;

    if-nez v0, :cond_b

    new-instance v0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;

    invoke-direct {v0, p0, v1}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;-><init>(Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;I)V

    iput-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBottomEdgeAnimListener:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;

    invoke-virtual {p1, v0}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->addUpdateListener(Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOconst;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception p1

    iput-object v6, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBottomEdgeAnimListener:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;

    iput-object v6, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mTopEdgeAnimListener:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;

    const-string v0, "onEdgeEffect error"

    invoke-static {v7, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_b
    :goto_2
    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewOver:Landroid/view/View;

    check-cast p1, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;

    new-instance v0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;

    const/4 v1, 0x6

    invoke-direct {v0, p0, v1, p1}, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p0, v0, v4, v5}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_c
    return-void
.end method

.method public final translateScrollBar(I)V
    .locals 3

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mHasScrollBar:Z

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-static {v1}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->cancelAnim(Landroid/animation/ValueAnimator;)V

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    int-to-float p1, p1

    mul-float/2addr p1, v2

    iget v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mLayoutContentCanSlideDistance:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    iget v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarCanSlideDistance:I

    int-to-float v1, v1

    mul-float/2addr p1, v1

    iget v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarMarginTop:I

    int-to-float v1, v1

    add-float/2addr v1, p1

    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p1

    iget v2, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mLayoutType:I

    if-ne v2, v0, :cond_2

    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mIsDownScroll:Z

    if-eqz v0, :cond_1

    cmpl-float p1, v1, p1

    if-lez p1, :cond_3

    goto :goto_0

    :cond_1
    cmpg-float p1, v1, p1

    if-gez p1, :cond_3

    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTranslationY(F)V

    :cond_3
    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mTranslationY:F

    :cond_4
    return-void
.end method

.method public final updateScrollBar(Landroid/view/View;II)V
    .locals 8

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getVerticalScrollbarThumbDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    const-string v3, "OSScrollbarLayout"

    const/4 v4, 0x0

    if-lez v1, :cond_9

    if-lez v0, :cond_9

    if-ge v0, p2, :cond_9

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto/16 :goto_0

    :cond_1
    iget v5, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mScrollRange:I

    if-ne v5, p2, :cond_2

    iget v5, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mHeight:I

    if-ne v5, v0, :cond_2

    iget v5, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mWidth:I

    if-ne v5, v1, :cond_2

    invoke-virtual {p0, p3}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->translateScrollBar(I)V

    return-void

    :cond_2
    iget-object v5, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    if-nez v5, :cond_3

    new-instance v5, Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const/4 v7, 0x1

    invoke-direct {v5, v6, v7}, Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;-><init>(Landroid/content/Context;I)V

    iput-object v5, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {p0, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v5, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    const-string v6, "#7FA1A1A1"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v5, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {p0, v5}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    iget v5, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarWidth:I

    sub-int/2addr p1, v5

    iget v5, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarMarginRight:I

    sub-int/2addr p1, v5

    iget-object v5, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-static {}, Lcom/transsion/widgetthemes/util/Utils;->isRtl()Z

    move-result v6

    if-eqz v6, :cond_4

    neg-int p1, p1

    :cond_4
    int-to-float p1, p1

    invoke-virtual {v5, p1}, Landroid/view/View;->setTranslationX(F)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v5, "updateScrollBar, mScrollRange: "

    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mScrollRange:I

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", scrollRange: "

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", mHeight: "

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mHeight:I

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", height: "

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", mWidth: "

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mWidth:I

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", width: "

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    iget-object v2, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    iput p1, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget v3, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarWidth:I

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v3, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarMinLen:I

    if-ge p1, v3, :cond_6

    if-le v3, v0, :cond_5

    iput v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarMinLen:I

    :cond_5
    iget p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarMinLen:I

    iput p1, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_6
    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {p0, p1, v2}, Landroid/view/ViewGroup;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    sub-int p1, p2, v0

    iput p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mLayoutContentCanSlideDistance:I

    iget p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarMarginTop:I

    mul-int/lit8 p1, p1, 0x2

    sub-int p1, v0, p1

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    sub-int/2addr p1, v2

    iput p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarCanSlideDistance:I

    if-gez p1, :cond_8

    iput v4, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarCanSlideDistance:I

    :cond_8
    iput p2, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mScrollRange:I

    iput v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mHeight:I

    iput v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mWidth:I

    new-instance p1, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$6;

    invoke-direct {p1, p0, v4}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$6;-><init>(Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p0, p3}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->translateScrollBar(I)V

    return-void

    :cond_9
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object p1

    if-eqz p1, :cond_a

    iget-object p2, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mRunnableFade:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$6;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result p3

    if-eqz p3, :cond_a

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_a
    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-static {p1}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->cancelAnim(Landroid/animation/ValueAnimator;)V

    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    if-eqz p1, :cond_b

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    :cond_b
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "updateScrollBar, mHasScrollBar: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p2, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mHasScrollBar:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, ", mViewScrollBar:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean v4, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mHasScrollBar:Z

    return-void
.end method

.method public final updateScrollBarTop(I)V
    .locals 3

    iget v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarTop:I

    add-int/2addr p1, v0

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mRect:Landroid/graphics/Rect;

    iput p1, v0, Landroid/graphics/Rect;->top:I

    iget v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarPullMinLen:I

    add-int/2addr p1, v1

    iget v2, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarBottom:I

    if-lt p1, v2, :cond_0

    sub-int/2addr v2, v1

    iput v2, v0, Landroid/graphics/Rect;->top:I

    :cond_0
    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    iget p0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mTranslationY:F

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    add-float/2addr p0, v0

    invoke-virtual {p1, p0}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method
