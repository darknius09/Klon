.class public final Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Lcom/transsion/widgetslib/view/damping/HeaderHelper;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetslib/view/damping/HeaderHelper;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;->this$0:Lcom/transsion/widgetslib/view/damping/HeaderHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    iget v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper$1;->this$0:Lcom/transsion/widgetslib/view/damping/HeaderHelper;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mHeightRefreshLayout:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mAnimRefreshFinish:Landroid/animation/ValueAnimator;

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-nez v1, :cond_0

    new-array v1, v3, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mAnimRefreshFinish:Landroid/animation/ValueAnimator;

    const-wide/16 v4, 0x12c

    invoke-virtual {v1, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mAnimRefreshFinish:Landroid/animation/ValueAnimator;

    iget-object v4, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mContext:Landroid/content/Context;

    const v5, 0x7f010032

    invoke-static {v4, v5}, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mAnimRefreshFinish:Landroid/animation/ValueAnimator;

    new-instance v4, Lcom/transsion/widgetslib/view/damping/HeaderHelper$5;

    invoke-direct {v4, v2, p0}, Lcom/transsion/widgetslib/view/damping/HeaderHelper$5;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mAnimRefreshFinish:Landroid/animation/ValueAnimator;

    new-instance v4, Landroidx/transition/Transition$3;

    const/16 v5, 0x9

    invoke-direct {v4, v5, p0}, Landroidx/transition/Transition$3;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v4}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    :cond_0
    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mAnimRefreshFinish:Landroid/animation/ValueAnimator;

    new-array v3, v3, [F

    aput v0, v3, v2

    iget v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mMinHeight:I

    int-to-float v0, v0

    const/4 v2, 0x1

    aput v0, v3, v2

    invoke-virtual {v1, v3}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mAnimRefreshFinish:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLoadingView:Lcom/transsion/widgetslib/view/OSLoadingView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/transsion/widgetslib/view/OSLoadingView;->setPullPercent(F)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mLoadingView:Lcom/transsion/widgetslib/view/OSLoadingView;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->startLoadingAnimation()V

    return-void

    :pswitch_2
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mTextRefreshing:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotX(F)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/HeaderHelper;->mTextRefreshing:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setPivotY(F)V

    return-void

    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method
