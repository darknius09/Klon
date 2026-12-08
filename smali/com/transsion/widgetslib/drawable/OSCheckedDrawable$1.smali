.class public final Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic this$0:Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;

.field public final synthetic val$currentLeft:I

.field public final synthetic val$currentRadius:F

.field public final synthetic val$currentTop:I

.field public final synthetic val$leftDelta:I

.field public final synthetic val$radiusDelta:F

.field public final synthetic val$topDelta:I


# direct methods
.method public constructor <init>(Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;IIIIFF)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;->this$0:Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;

    iput p2, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;->val$currentLeft:I

    iput p3, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;->val$leftDelta:I

    iput p4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;->val$currentTop:I

    iput p5, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;->val$topDelta:I

    iput p6, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;->val$currentRadius:F

    iput p7, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;->val$radiusDelta:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    iget-object v1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;->this$0:Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;

    iput v0, v1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mExecFraction:F

    const-string v0, "pvh_border_scale"

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->getAnimatedValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "pvh_frame_scale"

    invoke-virtual {p1, v2}, Landroid/animation/ValueAnimator;->getAnimatedValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    instance-of v2, v0, Ljava/lang/Float;

    if-eqz v2, :cond_0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iget v2, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;->val$currentLeft:I

    int-to-float v2, v2

    iget v3, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;->val$leftDelta:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    add-float/2addr v3, v2

    float-to-int v2, v3

    iput v2, v1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentLeft:I

    iget v2, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;->val$currentTop:I

    int-to-float v2, v2

    iget v3, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;->val$topDelta:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    add-float/2addr v3, v2

    float-to-int v2, v3

    iput v2, v1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentTop:I

    const/16 v2, 0xff

    iput v2, v1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentAlpha:I

    iget v2, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;->val$radiusDelta:F

    mul-float/2addr v2, v0

    iget p0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;->val$currentRadius:F

    add-float/2addr v2, p0

    float-to-int p0, v2

    int-to-float p0, p0

    iput p0, v1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentRadius:F

    iput v0, v1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentScale:F

    :cond_0
    instance-of p0, p1, Ljava/lang/Float;

    if-eqz p0, :cond_1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p0

    iput p0, v1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentFrameScale:F

    :cond_1
    iget-object p0, v1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPathTick:Landroid/graphics/Path;

    invoke-virtual {p0}, Landroid/graphics/Path;->reset()V

    iget-object p0, v1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mMeasurePathFullTick:Landroid/graphics/PathMeasure;

    iget p1, v1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mDeltaTickLength:F

    invoke-virtual {p0}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v0

    iget v2, v1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mDeltaTickLength:F

    sub-float/2addr v0, v2

    iget-object v2, v1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPathTick:Landroid/graphics/Path;

    const/4 v3, 0x1

    invoke-virtual {p0, p1, v0, v2, v3}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    iget-object p0, v1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPathBorder:Landroid/graphics/Path;

    invoke-virtual {p0}, Landroid/graphics/Path;->reset()V

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method
