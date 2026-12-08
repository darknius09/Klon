.class public final synthetic Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 5

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda0;->$r8$classId:I

    const/4 v1, 0x1

    const-string v2, "null cannot be cast to non-null type kotlin.Float"

    const-string v3, "animation"

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;

    const-string v4, "this$0"

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    sget v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->$r8$clinit:I

    invoke-static {p0, v4}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v3}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v2}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbInScal:F

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mMaxThumbInScal:F

    const/4 v2, 0x0

    cmpg-float v2, v0, v2

    if-nez v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_1

    int-to-float v1, v1

    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mMaxThumbStokeScal:F

    sub-float v2, v1, v2

    mul-float/2addr v2, p1

    div-float/2addr v2, v0

    add-float/2addr v2, v1

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbOutScal:F

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :pswitch_1
    sget v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->$r8$clinit:I

    invoke-static {p0, v4}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v3}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v2}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbInHalfWidth:F

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :goto_1
    sget v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->$r8$clinit:I

    invoke-static {p0, v4}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v3}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v2}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mFromThumbCenterX:F

    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mToThumbCenterX:F

    invoke-static {v2, v0, p1, v0}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(FFFF)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    iget-boolean v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mFromUpEvent:Z

    if-eqz v2, :cond_2

    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mFromScaleFactor:F

    int-to-float v1, v1

    invoke-static {v1, v2, p1, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(FFFF)F

    move-result v1

    goto :goto_2

    :cond_2
    iget v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mFromScaleFactor:F

    mul-float v2, p1, v1

    sub-float/2addr v1, v2

    :goto_2
    iput v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentScaleFactor:F

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->calculateProgress(F)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mFromUpEvent:Z

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mFromTrackWidth:F

    iget v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceTrackWidth:F

    sub-float v1, v0, v1

    mul-float/2addr v1, p1

    sub-float/2addr v0, v1

    goto :goto_3

    :cond_3
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mFromTrackWidth:F

    iget v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTrackWidthMax:F

    invoke-static {v1, v0, p1, v0}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(FFFF)F

    move-result v0

    :goto_3
    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentSourceTrackWidth:F

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentSourceSecondTTrackWidth:F

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
