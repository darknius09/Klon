.class public Lcom/transsion/widgetslib/view/damping/DampingLayout;
.super Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;
.source "SourceFile"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public mActivity:Landroid/app/Activity;

.field public mAnimRefreshFinish:Landroid/animation/ValueAnimator;

.field public mAnimScrollBarFade:Landroid/animation/ValueAnimator;

.field public mAnimatorUnfold:Landroid/animation/ValueAnimator;

.field public mBarCanSlideDistance:I

.field public final mBarMarginRight:I

.field public final mBarMarginTop:I

.field public mBarMinLen:I

.field public mBarPullMinLen:I

.field public mBarWidth:I

.field public mCubicInterpolator:Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;

.field public mDampingLayoutHeight:I

.field public mDampingMode:I

.field public mHasScrollBar:Z

.field public mHeightRefreshLayout:I

.field public mIsAbortRefreshing:Z

.field public mIsRefreshing:Z

.field public mLayoutContent:Landroid/view/View;

.field public mLayoutContentCanSlideDistance:I

.field public mLayoutContentHeight:I

.field public mLoadingView:Lcom/transsion/widgetslib/view/LoadingView;

.field public mLoadingViewHeight:I

.field public mLoadingViewTransDistance:F

.field public mOffsetY:F

.field public mOverScrollDecor:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;

.field public mOverScrollDistance:F

.field public final mRect:Landroid/graphics/Rect;

.field public mRunnable:Lcom/transsion/widgetslib/view/damping/DampingLayout$1;

.field public final mRunnableFade:Lcom/transsion/widgetslib/view/damping/DampingLayout$1;

.field public mTextRefreshing:Landroid/widget/TextView;

.field public mTextRefreshingTransDistance:F

.field public mUseScene:I

.field public mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    invoke-direct {p0, p1, p2}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mRect:Landroid/graphics/Rect;

    new-instance v0, Lcom/transsion/widgetslib/view/damping/DampingLayout$1;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lcom/transsion/widgetslib/view/damping/DampingLayout$1;-><init>(Lcom/transsion/widgetslib/view/damping/DampingLayout;I)V

    iput-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mRunnableFade:Lcom/transsion/widgetslib/view/damping/DampingLayout$1;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    sget-object v2, Lcom/transsion/widgetslib/R$styleable;->DampingLayout:[I

    const/4 v3, 0x0

    invoke-virtual {p1, p2, v2, v3, v3}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x4

    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mDampingMode:I

    invoke-virtual {p1, v1, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mUseScene:I

    const/4 p2, 0x1

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p2, v1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p1, v3, v2}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v2

    iput v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarMarginRight:I

    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v2

    iput v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarMarginTop:I

    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {p2, v2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    const/4 v2, 0x3

    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarWidth:I

    const/4 v0, 0x5

    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/high16 v0, 0x41700000    # 15.0f

    invoke-static {p2, v0, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mTextRefreshingTransDistance:F

    invoke-static {p2, v1, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLoadingViewTransDistance:F

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0701ac

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mHeightRefreshLayout:I

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0701ad

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLoadingViewHeight:I

    iget v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mTextRefreshingTransDistance:F

    int-to-float v0, v0

    add-float/2addr v1, v0

    iput v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mTextRefreshingTransDistance:F

    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {p2, v0, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarPullMinLen:I

    const/high16 v0, 0x42700000    # 60.0f

    invoke-static {p2, v0, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarMinLen:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    instance-of p1, p1, Landroid/app/Activity;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    iput-object p1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mActivity:Landroid/app/Activity;

    :cond_0
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p1, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setVerticalScrollbarThumbDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    return-void
.end method

.method public static cancelAnim(Landroid/animation/ValueAnimator;)V
    .locals 1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/Animator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/animation/Animator;->cancel()V

    :cond_0
    return-void
.end method

.method private getBarLayoutAttach()Landroid/view/ViewGroup;
    .locals 5

    iget v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mUseScene:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    instance-of v1, v0, Landroid/widget/FrameLayout;

    if-nez v1, :cond_1

    instance-of v1, v0, Landroid/widget/RelativeLayout;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    move-object v2, v3

    goto :goto_1

    :cond_1
    :goto_0
    move-object v2, v0

    :cond_2
    :goto_1
    return-object v2

    :cond_3
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    return-object p0

    :cond_5
    :goto_2
    return-object v2
.end method


# virtual methods
.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mOverScrollDecor:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_0
    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mIsRefreshing:Z

    if-nez v0, :cond_a

    iget v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mDampingMode:I

    if-nez v0, :cond_a

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    if-eq v0, v1, :cond_3

    goto/16 :goto_2

    :cond_1
    iget v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mOverScrollDistance:F

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_a

    iget v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mHeightRefreshLayout:I

    int-to-float v1, v1

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_2

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLayoutContent:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setTranslationY(F)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mTextRefreshing:Landroid/widget/TextView;

    const v1, 0x7f1101c1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    iget v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mOverScrollDistance:F

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->refreshTitleLayout(F)V

    goto/16 :goto_2

    :cond_2
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mTextRefreshing:Landroid/widget/TextView;

    const v1, 0x7f1101c5

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLayoutContent:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    move-result v0

    iget v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mHeightRefreshLayout:I

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_a

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->playAnimatorUnfold()V

    goto :goto_2

    :cond_3
    iget v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mOverScrollDistance:F

    iget v3, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mHeightRefreshLayout:I

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_9

    iput-boolean v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mIsRefreshing:Z

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mTextRefreshing:Landroid/widget/TextView;

    const v2, 0x7f1101c4

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLoadingView:Lcom/transsion/widgetslib/view/LoadingView;

    iget-boolean v2, v0, Lcom/transsion/widgetslib/view/LoadingView;->mIsAutoAnim:Z

    if-nez v2, :cond_6

    iget-object v0, v0, Lcom/transsion/widgetslib/view/LoadingView;->mAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    iget-object v2, v0, Lcom/airbnb/lottie/LottieAnimationView;->lottieDrawable:Lcom/airbnb/lottie/LottieDrawable;

    iget-object v2, v2, Lcom/airbnb/lottie/LottieDrawable;->animator:Lcom/airbnb/lottie/utils/LottieValueAnimator;

    if-nez v2, :cond_4

    const/4 v2, 0x0

    goto :goto_0

    :cond_4
    iget-boolean v2, v2, Lcom/airbnb/lottie/utils/LottieValueAnimator;->running:Z

    :goto_0
    if-eqz v2, :cond_5

    goto :goto_1

    :cond_5
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->playAnimation()V

    :cond_6
    :goto_1
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLayoutContent:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    move-result v0

    iget v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mHeightRefreshLayout:I

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_7

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->playAnimatorUnfold()V

    :cond_7
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mRunnable:Lcom/transsion/widgetslib/view/damping/DampingLayout$1;

    if-nez v0, :cond_8

    new-instance v0, Lcom/transsion/widgetslib/view/damping/DampingLayout$1;

    invoke-direct {v0, p0, v1}, Lcom/transsion/widgetslib/view/damping/DampingLayout$1;-><init>(Lcom/transsion/widgetslib/view/damping/DampingLayout;I)V

    iput-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mRunnable:Lcom/transsion/widgetslib/view/damping/DampingLayout$1;

    :cond_8
    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mRunnable:Lcom/transsion/widgetslib/view/damping/DampingLayout$1;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2

    :cond_9
    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->refreshFinishAnim()V

    :cond_a
    :goto_2
    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final draw(Landroid/graphics/Canvas;)V
    .locals 12

    invoke-super {p0, p1}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->computeVerticalScrollRange()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getVerticalScrollbarThumbDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v2, 0x0

    if-lez v0, :cond_e

    if-ge v0, p1, :cond_e

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_5

    :cond_0
    iget v3, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLayoutContentHeight:I

    if-ne v3, p1, :cond_1

    iget v3, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mDampingLayoutHeight:I

    if-ne v3, v0, :cond_1

    return-void

    :cond_1
    iget-object v3, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    if-nez v3, :cond_3

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->getBarLayoutAttach()Landroid/view/ViewGroup;

    move-result-object v3

    if-nez v3, :cond_2

    return-void

    :cond_2
    new-instance v4, Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5, v2}, Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;-><init>(Landroid/content/Context;I)V

    iput-object v4, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v4, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    const-string v5, "#7FA1A1A1"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v4, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    :cond_3
    iget v3, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mUseScene:I

    iget v4, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarMarginRight:I

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-ne v3, v6, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->getRight()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v7

    sub-int/2addr v3, v7

    iget v7, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarWidth:I

    sub-int/2addr v3, v7

    sub-int/2addr v3, v4

    iget-object v4, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result v7

    if-eqz v7, :cond_4

    neg-int v3, v3

    :cond_4
    int-to-float v3, v3

    invoke-virtual {v4, v3}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v3

    int-to-float v3, v3

    iput v3, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mOffsetY:F

    goto/16 :goto_4

    :cond_5
    new-array v3, v5, [I

    invoke-virtual {p0, v3}, Landroid/view/View;->getLocationInWindow([I)V

    aget v7, v3, v2

    aget v3, v3, v6

    invoke-virtual {p0}, Landroid/view/View;->getRight()I

    move-result v8

    add-int/2addr v8, v7

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v9

    sub-int/2addr v8, v9

    iget v9, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarWidth:I

    sub-int/2addr v8, v9

    sub-int/2addr v8, v4

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result v9

    if-eqz v9, :cond_7

    iget-object v9, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mActivity:Landroid/app/Activity;

    if-eqz v9, :cond_7

    invoke-virtual {v9}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v9

    if-eqz v9, :cond_7

    iget-object v9, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mActivity:Landroid/app/Activity;

    invoke-virtual {v9}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v9

    invoke-interface {v9}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v9

    if-eqz v9, :cond_7

    invoke-virtual {v9}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v10

    if-eqz v10, :cond_7

    invoke-virtual {v9}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v8

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v10

    iget v10, v10, Landroid/content/res/Configuration;->orientation:I

    if-ne v10, v5, :cond_6

    invoke-virtual {v9}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object v9

    if-eqz v9, :cond_6

    invoke-virtual {v9}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v10

    if-eqz v10, :cond_6

    invoke-virtual {v9}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v9

    goto :goto_0

    :cond_6
    move v9, v2

    :goto_0
    iget v10, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarWidth:I

    add-int/2addr v7, v10

    add-int/2addr v7, v4

    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v4

    sub-int/2addr v7, v4

    add-int v8, v7, v9

    goto :goto_1

    :cond_7
    move v9, v2

    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v7, "android"

    const-string v10, "status_bar_height"

    const-string v11, "dimen"

    invoke-virtual {v4, v10, v11, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    goto :goto_2

    :cond_8
    move v4, v2

    :goto_2
    iget-object v7, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mActivity:Landroid/app/Activity;

    if-eqz v7, :cond_9

    invoke-virtual {v7}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v7

    if-eqz v7, :cond_9

    iget-object v7, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mActivity:Landroid/app/Activity;

    invoke-virtual {v7}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v7

    invoke-virtual {v7}, Landroid/app/ActionBar;->getHeight()I

    move-result v7

    goto :goto_3

    :cond_9
    move v7, v2

    :goto_3
    sub-int v4, v3, v4

    sub-int/2addr v4, v7

    int-to-float v4, v4

    iput v4, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mOffsetY:F

    iget-object v4, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mActivity:Landroid/app/Activity;

    if-eqz v4, :cond_a

    invoke-virtual {v4}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    if-eqz v4, :cond_a

    iget-object v4, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mActivity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v4

    iget v4, v4, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    if-ne v4, v6, :cond_a

    int-to-float v3, v3

    iput v3, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mOffsetY:F

    sub-int/2addr v8, v9

    :cond_a
    iget-object v3, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    int-to-float v4, v8

    invoke-virtual {v3, v4}, Landroid/view/View;->setTranslationX(F)V

    :goto_4
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget-object v3, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iput v1, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget v4, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarWidth:I

    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v4, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarMinLen:I

    if-ge v1, v4, :cond_c

    if-le v4, v0, :cond_b

    iput v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarMinLen:I

    :cond_b
    iget v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarMinLen:I

    iput v1, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_c
    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iget-object v4, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {v1, v4, v3}, Landroid/view/ViewGroup;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sub-int v1, p1, v0

    iput v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLayoutContentCanSlideDistance:I

    iget v1, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    sub-int v1, v0, v1

    iget v3, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarMarginTop:I

    mul-int/2addr v3, v5

    sub-int/2addr v1, v3

    iput v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarCanSlideDistance:I

    if-gez v1, :cond_d

    iput v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarCanSlideDistance:I

    :cond_d
    iput p1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLayoutContentHeight:I

    iput v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mDampingLayoutHeight:I

    new-instance p1, Lcom/transsion/widgetslib/view/damping/DampingLayout$1;

    invoke-direct {p1, p0, v6}, Lcom/transsion/widgetslib/view/damping/DampingLayout$1;-><init>(Lcom/transsion/widgetslib/view/damping/DampingLayout;I)V

    const-wide/16 v0, 0x64

    invoke-virtual {p0, p1, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->translateScrollBar(I)V

    return-void

    :cond_e
    :goto_5
    iget-boolean p1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mHasScrollBar:Z

    if-eqz p1, :cond_f

    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    if-eqz p1, :cond_f

    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-static {p1}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->cancelAnim(Landroid/animation/ValueAnimator;)V

    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_f
    iput-boolean v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mHasScrollBar:Z

    return-void
.end method

.method public getLoadingView()Lcom/transsion/widgetslib/view/LoadingView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLoadingView:Lcom/transsion/widgetslib/view/LoadingView;

    return-object p0
.end method

.method public final initUpOverScroll()V
    .locals 3

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->VERSION_T_GO:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mOverScrollDecor:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->setUpOverScroll()Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mOverScrollDecor:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;

    if-nez v0, :cond_2

    return-void

    :cond_2
    new-instance v1, Lcom/transsion/athena/anateh/aethna;

    const/16 v2, 0x1d

    invoke-direct {v1, v2, p0}, Lcom/transsion/athena/anateh/aethna;-><init>(ILjava/lang/Object;)V

    iput-object v1, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOimport:Lcom/transsion/effectengine/bounceeffect/IOverScrollListener;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->getEdgeGlowTop()Landroid/widget/EdgeEffect;

    move-result-object v0

    instance-of v0, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->getEdgeGlowTop()Landroid/widget/EdgeEffect;

    move-result-object v0

    check-cast v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    iget-object v0, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    if-eqz v0, :cond_3

    new-instance v1, Lcom/transsion/widgetslib/view/damping/DampingLayout$9;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/transsion/widgetslib/view/damping/DampingLayout$9;-><init>(Lcom/transsion/widgetslib/view/damping/DampingLayout;I)V

    invoke-virtual {v0, v1}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->addUpdateListener(Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOconst;)V

    :cond_3
    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->getEdgeGlowBottom()Landroid/widget/EdgeEffect;

    move-result-object v0

    instance-of v0, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->getEdgeGlowBottom()Landroid/widget/EdgeEffect;

    move-result-object v0

    check-cast v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;

    iget-object v0, v0, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->z1OoOif:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    if-eqz v0, :cond_4

    new-instance v1, Lcom/transsion/widgetslib/view/damping/DampingLayout$9;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/transsion/widgetslib/view/damping/DampingLayout$9;-><init>(Lcom/transsion/widgetslib/view/damping/DampingLayout;I)V

    invoke-virtual {v0, v1}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->addUpdateListener(Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOconst;)V

    :cond_4
    return-void
.end method

.method public final onAttachedToWindow()V
    .locals 3

    invoke-super {p0}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->onAttachedToWindow()V

    iget v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mDampingMode:I

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mUseScene:I

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    new-instance v0, Lcom/transsion/widgetslib/view/damping/DampingLayout$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/transsion/widgetslib/view/damping/DampingLayout$1;-><init>(Lcom/transsion/widgetslib/view/damping/DampingLayout;I)V

    const-wide/16 v1, 0x64

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->initUpOverScroll()V

    :cond_2
    :goto_1
    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 2

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimatorUnfold:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->cancelAnim(Landroid/animation/ValueAnimator;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimRefreshFinish:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->cancelAnim(Landroid/animation/ValueAnimator;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->cancelAnim(Landroid/animation/ValueAnimator;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLoadingView:Lcom/transsion/widgetslib/view/LoadingView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/transsion/widgetslib/view/LoadingView;->release()V

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mRunnable:Lcom/transsion/widgetslib/view/damping/DampingLayout$1;

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1
    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mRunnableFade:Lcom/transsion/widgetslib/view/damping/DampingLayout$1;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_2
    return-void
.end method

.method public final onFinishInflate()V
    .locals 7

    invoke-super {p0}, Landroid/view/View;->onFinishInflate()V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLayoutContent:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->setNestedScrollingEnabled(Z)V

    iget-object v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLayoutContent:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    iget v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mDampingMode:I

    if-nez v2, :cond_1

    invoke-virtual {p0, v1}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->setFillViewport(Z)V

    new-instance v1, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;

    const/high16 v2, 0x3e800000    # 0.25f

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;-><init>(FF)V

    iput-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mCubicInterpolator:Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLayoutContent:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget-object v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLayoutContent:Landroid/view/View;

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v4, 0x7f0c0061

    const/4 v5, 0x0

    invoke-static {v2, v4, v5}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    new-instance v4, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iget v5, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mHeightRefreshLayout:I

    const/4 v6, -0x1

    invoke-virtual {v4, v2, v6, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    iget-object v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLayoutContent:Landroid/view/View;

    invoke-virtual {v4, v2, v6, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    invoke-virtual {p0, v4, v1}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v1, 0x7f0900a2

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mTextRefreshing:Landroid/widget/TextView;

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleX(F)V

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mTextRefreshing:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/view/View;->getScaleX()F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleY(F)V

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mTextRefreshing:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    const v1, 0x7f09014f

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/transsion/widgetslib/view/LoadingView;

    iput-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLoadingView:Lcom/transsion/widgetslib/view/LoadingView;

    const v2, 0x3e4ccccd    # 0.2f

    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleX(F)V

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLoadingView:Lcom/transsion/widgetslib/view/LoadingView;

    invoke-virtual {v1}, Landroid/view/View;->getScaleX()F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleY(F)V

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLoadingView:Lcom/transsion/widgetslib/view/LoadingView;

    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLoadingView:Lcom/transsion/widgetslib/view/LoadingView;

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/view/LoadingView;->setAutoAnim(Z)V

    :cond_1
    return-void
.end method

.method public final onScrollChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->onScrollChanged(IIII)V

    invoke-virtual {p0, p2}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->translateScrollBar(I)V

    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mRunnableFade:Lcom/transsion/widgetslib/view/damping/DampingLayout$1;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    const-wide/16 p2, 0x64

    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method public final onVisibilityAggregated(Z)V
    .locals 4

    invoke-super {p0, p1}, Landroid/view/View;->onVisibilityAggregated(Z)V

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    if-nez p1, :cond_0

    const/4 p1, 0x2

    new-array v0, p1, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/view/View;->getScrollBarFadeDuration()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/transsion/widgetslib/view/damping/DampingLayout$5;

    invoke-direct {v1, p0, p1}, Lcom/transsion/widgetslib/view/damping/DampingLayout$5;-><init>(Lcom/transsion/widgetslib/view/damping/DampingLayout;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    :cond_0
    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    if-eqz p1, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_1
    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/view/View;->getScrollBarDefaultDelayBeforeFade()I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0x4

    mul-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_0

    :cond_2
    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-static {p0}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->cancelAnim(Landroid/animation/ValueAnimator;)V

    :goto_0
    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method public final playAnimatorUnfold()V
    .locals 5

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimatorUnfold:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-array v0, v1, [F

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimatorUnfold:Landroid/animation/ValueAnimator;

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimatorUnfold:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimatorUnfold:Landroid/animation/ValueAnimator;

    const/4 v2, 0x2

    new-array v2, v2, [F

    iget-object v3, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLayoutContent:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getTranslationY()F

    move-result v3

    aput v3, v2, v1

    iget v3, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mHeightRefreshLayout:I

    int-to-float v3, v3

    const/4 v4, 0x1

    aput v3, v2, v4

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimatorUnfold:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimatorUnfold:Landroid/animation/ValueAnimator;

    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimatorUnfold:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/transsion/widgetslib/view/damping/DampingLayout$5;

    invoke-direct {v2, p0, v1}, Lcom/transsion/widgetslib/view/damping/DampingLayout$5;-><init>(Lcom/transsion/widgetslib/view/damping/DampingLayout;I)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimatorUnfold:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public final refreshFinishAnim()V
    .locals 7

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLayoutContent:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v2, v0, v1

    if-gez v2, :cond_0

    return-void

    :cond_0
    iget-object v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimRefreshFinish:Landroid/animation/ValueAnimator;

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-nez v2, :cond_1

    new-array v2, v4, [F

    fill-array-data v2, :array_0

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimRefreshFinish:Landroid/animation/ValueAnimator;

    const-wide/16 v5, 0x12c

    invoke-virtual {v2, v5, v6}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimRefreshFinish:Landroid/animation/ValueAnimator;

    iget-object v5, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mCubicInterpolator:Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;

    invoke-virtual {v2, v5}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimRefreshFinish:Landroid/animation/ValueAnimator;

    new-instance v5, Lcom/transsion/widgetslib/view/damping/DampingLayout$5;

    invoke-direct {v5, p0, v3}, Lcom/transsion/widgetslib/view/damping/DampingLayout$5;-><init>(Lcom/transsion/widgetslib/view/damping/DampingLayout;I)V

    invoke-virtual {v2, v5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iget-object v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimRefreshFinish:Landroid/animation/ValueAnimator;

    new-instance v5, Landroidx/transition/Transition$3;

    const/16 v6, 0x8

    invoke-direct {v5, v6, p0}, Landroidx/transition/Transition$3;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v5}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    :cond_1
    iget-object v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimRefreshFinish:Landroid/animation/ValueAnimator;

    new-array v4, v4, [F

    const/4 v5, 0x0

    aput v0, v4, v5

    aput v1, v4, v3

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimRefreshFinish:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public final refreshTitleLayout(F)V
    .locals 4

    :try_start_0
    iget v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mHeightRefreshLayout:I

    int-to-float v1, v0

    cmpl-float v1, p1, v1

    if-lez v1, :cond_0

    return-void

    :cond_0
    int-to-float v0, v0

    div-float v0, p1, v0

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mTextRefreshing:Landroid/widget/TextView;

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v3, v0, v2

    add-float/2addr v3, v2

    invoke-virtual {v1, v3}, Landroid/view/View;->setScaleX(F)V

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mTextRefreshing:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/view/View;->getScaleX()F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleY(F)V

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mTextRefreshing:Landroid/widget/TextView;

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v2, v0

    const/4 v3, 0x0

    add-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    iget v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mTextRefreshingTransDistance:F

    cmpl-float v3, p1, v1

    if-lez v3, :cond_1

    goto :goto_0

    :cond_1
    move v1, p1

    :goto_0
    iget-object v3, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mTextRefreshing:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/view/View;->setTranslationY(F)V

    iget v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLoadingViewHeight:I

    int-to-float v1, v1

    sub-float/2addr p1, v1

    iget v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLoadingViewTransDistance:F

    cmpl-float v3, p1, v1

    if-lez v3, :cond_2

    move p1, v1

    :cond_2
    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLoadingView:Lcom/transsion/widgetslib/view/LoadingView;

    const v3, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, v3

    const v3, 0x3e4ccccd    # 0.2f

    add-float/2addr v0, v3

    invoke-virtual {v1, v0}, Landroid/view/View;->setScaleX(F)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLoadingView:Lcom/transsion/widgetslib/view/LoadingView;

    invoke-virtual {v0}, Landroid/view/View;->getScaleX()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLoadingView:Lcom/transsion/widgetslib/view/LoadingView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLoadingView:Lcom/transsion/widgetslib/view/LoadingView;

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    const-string p1, "DampingLayout"

    const-string v0, "refreshTitleLayout, error"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    return-void
.end method

.method public setBarWidth(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarWidth:I

    return-void
.end method

.method public setDampingMode(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mDampingMode:I

    return-void
.end method

.method public setLimitDampingEdge(Z)V
    .locals 0

    return-void
.end method

.method public setOnRefreshListener(Lcom/transsion/widgetslib/view/damping/DampingLayout$OnRefreshListener;)V
    .locals 0

    return-void
.end method

.method public setTextColor(I)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mTextRefreshing:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    return-void
.end method

.method public setUseScene(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mUseScene:I

    return-void
.end method

.method public final translateScrollBar(I)V
    .locals 2

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mHasScrollBar:Z

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->cancelAnim(Landroid/animation/ValueAnimator;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    int-to-float p1, p1

    mul-float/2addr p1, v1

    iget v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLayoutContentCanSlideDistance:I

    int-to-float v0, v0

    div-float/2addr p1, v0

    iget v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarMarginTop:I

    int-to-float v0, v0

    iget v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarCanSlideDistance:I

    int-to-float v1, v1

    mul-float/2addr p1, v1

    add-float/2addr p1, v0

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    iget p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mOffsetY:F

    add-float/2addr p0, p1

    invoke-virtual {v0, p0}, Landroid/view/View;->setTranslationY(F)V

    :cond_1
    return-void
.end method
