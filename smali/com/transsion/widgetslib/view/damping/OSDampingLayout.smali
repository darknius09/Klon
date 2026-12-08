.class public Lcom/transsion/widgetslib/view/damping/OSDampingLayout;
.super Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/widgetslib/view/damping/OSRefreshLayout;


# instance fields
.field public mHeaderHelper:Lcom/transsion/widgetslib/view/damping/HeaderHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Lcom/transsion/widgetslib/view/damping/HeaderHelper;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/transsion/widgetslib/view/damping/HeaderHelper;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSDampingLayout;->mHeaderHelper:Lcom/transsion/widgetslib/view/damping/HeaderHelper;

    return-void
.end method


# virtual methods
.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSDampingLayout;->mHeaderHelper:Lcom/transsion/widgetslib/view/damping/HeaderHelper;

    iget-boolean v1, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mIsRefreshEnabled:Z

    if-eqz v1, :cond_4

    iget-boolean v1, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mIsRefreshing:Z

    if-nez v1, :cond_4

    iget-object v1, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLayoutHeader:Landroid/view/View;

    if-eqz v1, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v1, v4, :cond_0

    if-eq v1, v3, :cond_4

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    iget v1, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mHeightRefreshLayout:I

    int-to-float v1, v1

    const/4 v5, 0x0

    cmpl-float v1, v5, v1

    if-ltz v1, :cond_2

    iput-boolean v4, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mIsRefreshing:Z

    iget-object v1, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mTextRefreshing:Landroid/widget/TextView;

    const v2, 0x7f1101c4

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    iget-object v1, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLayoutHeader:Landroid/view/View;

    new-instance v2, Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;

    invoke-direct {v2, v0, v4}, Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;-><init>(Lcom/transsion/widgetslib/view/damping/HeaderHelper;I)V

    const-wide/16 v4, 0x3c

    invoke-virtual {v1, v2, v4, v5}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    iget v1, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mHeightRefreshLayout:I

    invoke-virtual {v0, v1}, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->updateHeaderLayoutParams(I)V

    iget v1, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mHeightRefreshLayout:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->refreshTitleLayout(F)V

    iget-object v1, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mRunnable:Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;

    if-nez v1, :cond_1

    new-instance v1, Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;

    invoke-direct {v1, v0, v3}, Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;-><init>(Lcom/transsion/widgetslib/view/damping/HeaderHelper;I)V

    iput-object v1, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mRunnable:Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;

    :cond_1
    iget-object v1, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLayoutHeader:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v1, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLayoutHeader:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v1

    iget-object v0, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mRunnable:Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_2
    iget-object v1, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mRunnable:Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;

    if-nez v1, :cond_3

    new-instance v1, Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;

    invoke-direct {v1, v0, v2}, Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;-><init>(Lcom/transsion/widgetslib/view/damping/HeaderHelper;I)V

    iput-object v1, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mRunnable:Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;

    :cond_3
    iget-object v1, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLayoutHeader:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v1, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLayoutHeader:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v1

    iget-object v0, v0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mRunnable:Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public getHeaderHelper()Lcom/transsion/widgetslib/view/damping/HeaderHelper;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/OSDampingLayout;->mHeaderHelper:Lcom/transsion/widgetslib/view/damping/HeaderHelper;

    return-object p0
.end method

.method public getLoadingView()Lcom/transsion/widgetslib/view/OSLoadingView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/OSDampingLayout;->mHeaderHelper:Lcom/transsion/widgetslib/view/damping/HeaderHelper;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->getLoadingView()Lcom/transsion/widgetslib/view/OSLoadingView;

    move-result-object p0

    return-object p0
.end method

.method public final onDetachedFromWindow()V
    .locals 2

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/OSDampingLayout;->mHeaderHelper:Lcom/transsion/widgetslib/view/damping/HeaderHelper;

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mAnimRefreshFinish:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/Animator;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLoadingView:Lcom/transsion/widgetslib/view/OSLoadingView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/transsion/widgetslib/view/OSLoadingView;->release()V

    :cond_1
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLayoutHeader:Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mRunnable:Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLayoutHeader:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mRunnable:Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;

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

    invoke-virtual {v2, v0}, Landroid/view/View;->setNestedScrollingEnabled(Z)V

    invoke-virtual {v2, v0}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    invoke-virtual {p0, v1}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->setFillViewport(Z)V

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f0c0062

    const/4 v6, 0x0

    invoke-static {v4, v5, v6}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v5, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v1, -0x1

    invoke-virtual {v5, v2, v1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    invoke-virtual {p0, v5, v3}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/OSDampingLayout;->mHeaderHelper:Lcom/transsion/widgetslib/view/damping/HeaderHelper;

    if-nez v4, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_0

    :cond_1
    iput-object v4, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLayoutHeader:Landroid/view/View;

    const v1, 0x7f0900a2

    invoke-virtual {v4, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mTextRefreshing:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleX(F)V

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mTextRefreshing:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/view/View;->getScaleX()F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setScaleY(F)V

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mTextRefreshing:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mTextRefreshing:Landroid/widget/TextView;

    new-instance v3, Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;

    invoke-direct {v3, p0, v0}, Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;-><init>(Lcom/transsion/widgetslib/view/damping/HeaderHelper;I)V

    invoke-virtual {v1, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    const v0, 0x7f0901d6

    invoke-virtual {v4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/transsion/widgetslib/view/OSLoadingView;

    iput-object v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLoadingView:Lcom/transsion/widgetslib/view/OSLoadingView;

    iget v1, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLoadingViewHeight:I

    int-to-float v1, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotX(F)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLoadingView:Lcom/transsion/widgetslib/view/OSLoadingView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setPivotY(F)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLoadingView:Lcom/transsion/widgetslib/view/OSLoadingView;

    const v1, 0x3e4ccccd    # 0.2f

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLoadingView:Lcom/transsion/widgetslib/view/OSLoadingView;

    invoke-virtual {v0}, Landroid/view/View;->getScaleX()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLoadingView:Lcom/transsion/widgetslib/view/OSLoadingView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLoadingView:Lcom/transsion/widgetslib/view/OSLoadingView;

    invoke-virtual {v0, v2}, Lcom/transsion/widgetslib/view/OSLoadingView;->setPullPercent(F)V

    iget v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mMinHeight:I

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->updateHeaderLayoutParams(I)V

    :goto_0
    return-void
.end method

.method public setOnRefreshListener(Lcom/transsion/widgetslib/view/damping/OSDampingLayout$OnRefreshListener;)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/OSDampingLayout;->mHeaderHelper:Lcom/transsion/widgetslib/view/damping/HeaderHelper;

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->setOnRefreshListener(Lcom/transsion/widgetslib/view/damping/OSDampingLayout$OnRefreshListener;)V

    return-void
.end method

.method public setRefreshEnabled(Z)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/OSDampingLayout;->mHeaderHelper:Lcom/transsion/widgetslib/view/damping/HeaderHelper;

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->setRefreshEnabled(Z)V

    return-void
.end method

.method public setTextColor(I)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/OSDampingLayout;->mHeaderHelper:Lcom/transsion/widgetslib/view/damping/HeaderHelper;

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->setTextColor(I)V

    return-void
.end method
