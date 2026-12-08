.class public final synthetic Lcom/airbnb/lottie/LottieDrawable$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Landroid/graphics/drawable/Drawable$Callback;


# direct methods
.method public synthetic constructor <init>(Landroid/graphics/drawable/Drawable$Callback;I)V
    .locals 0

    iput p2, p0, Lcom/airbnb/lottie/LottieDrawable$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/airbnb/lottie/LottieDrawable$$ExternalSyntheticLambda0;->f$0:Landroid/graphics/drawable/Drawable$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 6

    const/4 v0, 0x1

    iget v1, p0, Lcom/airbnb/lottie/LottieDrawable$$ExternalSyntheticLambda0;->$r8$classId:I

    iget-object p0, p0, Lcom/airbnb/lottie/LottieDrawable$$ExternalSyntheticLambda0;->f$0:Landroid/graphics/drawable/Drawable$Callback;

    packed-switch v1, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    check-cast p0, Lcom/airbnb/lottie/LottieDrawable;

    iget-object p1, p0, Lcom/airbnb/lottie/LottieDrawable;->asyncUpdates:Lcom/airbnb/lottie/AsyncUpdates;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/airbnb/lottie/AsyncUpdates;->AUTOMATIC:Lcom/airbnb/lottie/AsyncUpdates;

    :goto_0
    sget-object v1, Lcom/airbnb/lottie/AsyncUpdates;->ENABLED:Lcom/airbnb/lottie/AsyncUpdates;

    if-ne p1, v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieDrawable;->invalidateSelf()V

    goto :goto_2

    :cond_2
    iget-object p1, p0, Lcom/airbnb/lottie/LottieDrawable;->compositionLayer:Lcom/airbnb/lottie/model/layer/CompositionLayer;

    if-eqz p1, :cond_3

    iget-object p0, p0, Lcom/airbnb/lottie/LottieDrawable;->animator:Lcom/airbnb/lottie/utils/LottieValueAnimator;

    invoke-virtual {p0}, Lcom/airbnb/lottie/utils/LottieValueAnimator;->getAnimatedValueAbsolute()F

    move-result p0

    invoke-virtual {p1, p0}, Lcom/airbnb/lottie/model/layer/CompositionLayer;->setProgress(F)V

    :cond_3
    :goto_2
    return-void

    :goto_3
    check-cast p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;

    sget v1, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->$r8$clinit:I

    const-string v1, "this$0"

    invoke-static {p0, v1}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "animation"

    invoke-static {p1, v1}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    const-string v1, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p1, v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mFromThumbCenterX:F

    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mToThumbCenterX:F

    invoke-static {v2, v1, p1, v1}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(FFFF)F

    move-result v1

    iput v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    iget-boolean v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mFromUpEvent:Z

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mFromScaleFactor:F

    if-eqz v2, :cond_4

    int-to-float v0, v0

    invoke-static {v0, v3, p1, v3}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(FFFF)F

    move-result v0

    goto :goto_4

    :cond_4
    mul-float v0, p1, v3

    sub-float v0, v3, v0

    :goto_4
    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentScaleFactor:F

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mFromTrackWidth:F

    if-eqz v2, :cond_5

    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackSize:I

    int-to-float v2, v2

    sub-float v2, v0, v2

    mul-float/2addr v2, p1

    sub-float/2addr v0, v2

    goto :goto_5

    :cond_5
    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackWidthMax:F

    invoke-static {v2, v0, p1, v0}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(FFFF)F

    move-result v0

    :goto_5
    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSourceTrackWidth:F

    invoke-virtual {p0, v1}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calculateProgress(F)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSourceTrackWidth:F

    iget v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mFromTrackWidth:F

    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackWidthMax:F

    iget-boolean v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mFromUpEvent:Z

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "mCurrentSourceTrackWidth = "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, " mFromTrackWidth = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, " mTrackWidthMax = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, " mFromUpEvent = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " curValue = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->TAG:Ljava/lang/String;

    invoke-static {v0, p1}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
