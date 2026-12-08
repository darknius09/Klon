.class public final Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic this$1:Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;

.field public final synthetic val$finalTargetLeft:I

.field public final synthetic val$finalTargetRight:I


# direct methods
.method public constructor <init>(Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;II)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$1;->this$1:Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;

    iput p2, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$1;->val$finalTargetLeft:I

    iput p3, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$1;->val$finalTargetRight:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$1;->this$1:Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;

    iget v1, v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->animationStartLeft:I

    sget-object v2, Lcom/google/android/material/animation/AnimationUtils;->LINEAR_INTERPOLATOR:Landroid/view/animation/LinearInterpolator;

    iget v2, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$1;->val$finalTargetLeft:I

    sub-int/2addr v2, v1

    int-to-float v2, v2

    mul-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v2, v1

    iget v1, v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->animationStartRight:I

    iget p0, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$1;->val$finalTargetRight:I

    sub-int/2addr p0, v1

    int-to-float p0, p0

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    add-int/2addr p0, v1

    iget p1, v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorLeft:I

    if-ne v2, p1, :cond_0

    iget p1, v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorRight:I

    if-eq p0, p1, :cond_1

    :cond_0
    iput v2, v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorLeft:I

    iput p0, v0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->indicatorRight:I

    sget-object p0, Landroidx/core/view/ViewCompat;->sAccessibilityPaneVisibilityManager:Landroidx/core/view/ViewCompat$AccessibilityPaneVisibilityManager;

    invoke-static {v0}, Landroidx/core/view/ViewCompat$Api16Impl;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_1
    return-void
.end method
