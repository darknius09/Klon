.class public final Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# instance fields
.field public animationStartLeft:I

.field public animationStartRight:I

.field public defaultIndicatorRadius:I

.field public final defaultSelectionIndicator:Landroid/graphics/drawable/GradientDrawable;

.field public indicatorAnimator:Landroid/animation/ValueAnimator;

.field public indicatorBottomOffset:I

.field public indicatorLeft:I

.field public indicatorRight:I

.field public selectedIndicatorHeight:I

.field public final selectedIndicatorPaint:Landroid/graphics/Paint;

.field public selectedPosition:I

.field public selectionOffset:F

.field public final synthetic this$0:Lcom/transsion/widgetslib/widget/tablayout/TabLayout;


# direct methods
.method public constructor <init>(Lcom/transsion/widgetslib/widget/tablayout/TabLayout;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->this$0:Lcom/transsion/widgetslib/widget/tablayout/TabLayout;

    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    iput p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->selectedPosition:I

    iput p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorLeft:I

    iput p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorRight:I

    const/4 p2, 0x0

    iput p2, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorBottomOffset:I

    iput p2, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->defaultIndicatorRadius:I

    iput p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->animationStartLeft:I

    iput p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->animationStartRight:I

    invoke-virtual {p0, p2}, Landroid/view/View;->setWillNotDraw(Z)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->selectedIndicatorPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->defaultSelectionIndicator:Landroid/graphics/drawable/GradientDrawable;

    return-void
.end method


# virtual methods
.method public final calculateTabViewContentBounds(Lcom/transsion/widgetslib/widget/tablayout/TabLayout$TabView;Landroid/graphics/RectF;)V
    .locals 2

    invoke-static {p1}, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$TabView;->-$$Nest$mgetContentWidth(Lcom/transsion/widgetslib/widget/tablayout/TabLayout$TabView;)I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const/16 v1, 0x18

    invoke-static {p0, v1}, Loneid/c;->dpToPx(Landroid/content/Context;I)F

    move-result p0

    float-to-int p0, p0

    if-ge v0, p0, :cond_0

    move v0, p0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p0

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result p1

    add-int/2addr p1, p0

    div-int/lit8 p1, p1, 0x2

    div-int/lit8 v0, v0, 0x2

    sub-int p0, p1, v0

    add-int/2addr p1, v0

    int-to-float p0, p0

    int-to-float p1, p1

    const/4 v0, 0x0

    invoke-virtual {p2, p0, v0, p1, v0}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method public final draw(Landroid/graphics/Canvas;)V
    .locals 6

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->this$0:Lcom/transsion/widgetslib/widget/tablayout/TabLayout;

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iget v3, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->selectedIndicatorHeight:I

    if-ltz v3, :cond_1

    move v1, v3

    :cond_1
    iget v3, v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout;->tabIndicatorGravity:I

    if-eqz v3, :cond_3

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-eq v3, v4, :cond_2

    if-eq v3, v5, :cond_5

    const/4 v1, 0x3

    if-eq v3, v1, :cond_4

    move v1, v2

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    sub-int/2addr v2, v1

    div-int/2addr v2, v5

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    add-int/2addr v3, v1

    div-int/lit8 v1, v3, 0x2

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    sub-int/2addr v2, v1

    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    :cond_5
    :goto_1
    iget v3, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorLeft:I

    if-ltz v3, :cond_8

    iget v4, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorRight:I

    if-le v4, v3, :cond_8

    iget-object v0, v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_6

    goto :goto_2

    :cond_6
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->defaultSelectionIndicator:Landroid/graphics/drawable/GradientDrawable;

    :goto_2
    iget v5, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorBottomOffset:I

    sub-int/2addr v2, v5

    sub-int/2addr v1, v5

    invoke-virtual {v0, v3, v2, v4, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->selectedIndicatorPaint:Landroid/graphics/Paint;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Landroid/graphics/Paint;->getColor()I

    move-result v1

    invoke-static {v0, v1}, Landroidx/core/graphics/drawable/DrawableCompat$Api21Impl;->setTint(Landroid/graphics/drawable/Drawable;I)V

    :cond_7
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_8
    invoke-super {p0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public final onLayout(ZIIII)V
    .locals 0

    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorAnimator:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->selectedPosition:I

    const/4 p2, -0x1

    const/4 p3, 0x0

    invoke-virtual {p0, p1, p2, p3}, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->updateOrRecreateIndicatorAnimation(IIZ)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->updateIndicatorPosition()V

    :goto_0
    return-void
.end method

.method public final onMeasure(II)V
    .locals 9

    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->this$0:Lcom/transsion/widgetslib/widget/tablayout/TabLayout;

    iget v1, v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout;->tabGravity:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v1, v3, :cond_1

    iget v1, v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout;->mode:I

    if-ne v1, v2, :cond_9

    :cond_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    :goto_0
    if-ge v5, v1, :cond_3

    invoke-virtual {p0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v8

    if-nez v8, :cond_2

    invoke-virtual {v7}, Landroid/view/View;->getMeasuredWidth()I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    if-gtz v6, :cond_4

    return-void

    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const/16 v7, 0x10

    invoke-static {v5, v7}, Loneid/c;->dpToPx(Landroid/content/Context;I)F

    move-result v5

    float-to-int v5, v5

    mul-int v7, v6, v1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v8

    mul-int/2addr v5, v2

    sub-int/2addr v8, v5

    if-gt v7, v8, :cond_8

    move v0, v4

    :goto_1
    if-ge v4, v1, :cond_7

    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v5, v2, Landroid/widget/LinearLayout$LayoutParams;->width:I

    const/4 v7, 0x0

    if-ne v5, v6, :cond_5

    iget v5, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    cmpl-float v5, v5, v7

    if-eqz v5, :cond_6

    :cond_5
    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    move v0, v3

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_7
    move v3, v0

    goto :goto_2

    :cond_8
    iput v4, v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout;->tabGravity:I

    invoke-virtual {v0, v4}, Lcom/transsion/widgetslib/widget/tablayout/TabLayout;->updateTabViews(Z)V

    :goto_2
    if-eqz v3, :cond_9

    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    :cond_9
    return-void
.end method

.method public final onRtlPropertiesChanged(I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onRtlPropertiesChanged(I)V

    return-void
.end method

.method public final updateIndicatorPosition()V
    .locals 7

    iget v0, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->selectedPosition:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v3

    iget-object v4, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->this$0:Lcom/transsion/widgetslib/widget/tablayout/TabLayout;

    iget-boolean v5, v4, Lcom/transsion/widgetslib/widget/tablayout/TabLayout;->tabIndicatorFullWidth:Z

    iget-object v6, v4, Lcom/transsion/widgetslib/widget/tablayout/TabLayout;->tabViewContentBounds:Landroid/graphics/RectF;

    if-nez v5, :cond_0

    instance-of v5, v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$TabView;

    if-eqz v5, :cond_0

    check-cast v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$TabView;

    invoke-virtual {p0, v0, v6}, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->calculateTabViewContentBounds(Lcom/transsion/widgetslib/widget/tablayout/TabLayout$TabView;Landroid/graphics/RectF;)V

    iget v0, v6, Landroid/graphics/RectF;->left:F

    float-to-int v2, v0

    iget v0, v6, Landroid/graphics/RectF;->right:F

    float-to-int v3, v0

    :cond_0
    iget v0, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->selectionOffset:F

    const/4 v5, 0x0

    cmpl-float v0, v0, v5

    if-lez v0, :cond_2

    iget v0, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->selectedPosition:I

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    add-int/2addr v5, v1

    if-ge v0, v5, :cond_2

    iget v0, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->selectedPosition:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v5

    iget-boolean v4, v4, Lcom/transsion/widgetslib/widget/tablayout/TabLayout;->tabIndicatorFullWidth:Z

    if-nez v4, :cond_1

    instance-of v4, v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$TabView;

    if-eqz v4, :cond_1

    check-cast v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$TabView;

    invoke-virtual {p0, v0, v6}, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->calculateTabViewContentBounds(Lcom/transsion/widgetslib/widget/tablayout/TabLayout$TabView;Landroid/graphics/RectF;)V

    iget v0, v6, Landroid/graphics/RectF;->left:F

    float-to-int v1, v0

    iget v0, v6, Landroid/graphics/RectF;->right:F

    float-to-int v5, v0

    :cond_1
    iget v0, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->selectionOffset:F

    int-to-float v1, v1

    mul-float/2addr v1, v0

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v4, v0

    int-to-float v2, v2

    mul-float/2addr v2, v4

    add-float/2addr v2, v1

    float-to-int v1, v2

    int-to-float v2, v5

    mul-float/2addr v2, v0

    int-to-float v0, v3

    mul-float/2addr v4, v0

    add-float/2addr v4, v2

    float-to-int v0, v4

    goto :goto_0

    :cond_2
    move v1, v2

    move v0, v3

    goto :goto_0

    :cond_3
    move v0, v1

    :goto_0
    iget v2, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorLeft:I

    if-ne v1, v2, :cond_4

    iget v2, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorRight:I

    if-eq v0, v2, :cond_5

    :cond_4
    iput v1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorLeft:I

    iput v0, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorRight:I

    sget-object v0, Landroidx/core/view/ViewCompat;->sAccessibilityPaneVisibilityManager:Landroidx/core/view/ViewCompat$AccessibilityPaneVisibilityManager;

    invoke-static {p0}, Landroidx/core/view/ViewCompat$Api16Impl;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_5
    return-void
.end method

.method public final updateOrRecreateIndicatorAnimation(IIZ)V
    .locals 5

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->updateIndicatorPosition()V

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v2

    iget-object v3, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->this$0:Lcom/transsion/widgetslib/widget/tablayout/TabLayout;

    iget-boolean v4, v3, Lcom/transsion/widgetslib/widget/tablayout/TabLayout;->tabIndicatorFullWidth:Z

    if-nez v4, :cond_1

    instance-of v4, v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$TabView;

    if-eqz v4, :cond_1

    check-cast v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$TabView;

    iget-object v1, v3, Lcom/transsion/widgetslib/widget/tablayout/TabLayout;->tabViewContentBounds:Landroid/graphics/RectF;

    invoke-virtual {p0, v0, v1}, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->calculateTabViewContentBounds(Lcom/transsion/widgetslib/widget/tablayout/TabLayout$TabView;Landroid/graphics/RectF;)V

    iget-object v0, v3, Lcom/transsion/widgetslib/widget/tablayout/TabLayout;->tabViewContentBounds:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    float-to-int v1, v1

    iget v0, v0, Landroid/graphics/RectF;->right:F

    float-to-int v2, v0

    :cond_1
    iget v0, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorLeft:I

    iget v3, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorRight:I

    if-ne v0, v1, :cond_2

    if-ne v3, v2, :cond_2

    return-void

    :cond_2
    if-eqz p3, :cond_3

    iput v0, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->animationStartLeft:I

    iput v3, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->animationStartRight:I

    :cond_3
    new-instance v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$1;

    invoke-direct {v0, p0, v1, v2}, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$1;-><init>(Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;II)V

    if-eqz p3, :cond_4

    new-instance p3, Landroid/animation/ValueAnimator;

    invoke-direct {p3}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object p3, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/transsion/widgetslib/view/interpolators/OSEaseInQuadOutCurve1Interpolator;

    invoke-direct {v1}, Lcom/transsion/widgetslib/view/interpolators/OSEaseInQuadOutCurve1Interpolator;-><init>()V

    invoke-virtual {p3, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-long v1, p2

    invoke-virtual {p3, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    const/4 p2, 0x2

    new-array p2, p2, [F

    fill-array-data p2, :array_0

    invoke-virtual {p3, p2}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    invoke-virtual {p3, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance p2, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$2;

    invoke-direct {p2, p0, p1}, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$2;-><init>(Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;I)V

    invoke-virtual {p3, p2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_0

    :cond_4
    iget-object p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    :goto_0
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
