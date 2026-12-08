.class public final Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic this$0:Lcom/transsion/widgetslib/drawable/OSRadioDrawable;

.field public final synthetic val$scBlueDelta:I

.field public final synthetic val$scBlueStart:I

.field public final synthetic val$scGreenDelta:I

.field public final synthetic val$scGreenStart:I

.field public final synthetic val$scRedDelta:I

.field public final synthetic val$scRedStart:I


# direct methods
.method public constructor <init>(Lcom/transsion/widgetslib/drawable/OSRadioDrawable;IIIIII)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;->this$0:Lcom/transsion/widgetslib/drawable/OSRadioDrawable;

    iput p2, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;->val$scRedStart:I

    iput p3, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;->val$scRedDelta:I

    iput p4, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;->val$scGreenStart:I

    iput p5, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;->val$scGreenDelta:I

    iput p6, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;->val$scBlueStart:I

    iput p7, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;->val$scBlueDelta:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 5

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    iget-object v1, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;->this$0:Lcom/transsion/widgetslib/drawable/OSRadioDrawable;

    iput v0, v1, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mExecFraction:F

    const-string v0, "pvh_stroke_color"

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->getAnimatedValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Ljava/lang/Float;

    if-eqz v2, :cond_0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iget v2, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;->val$scRedStart:I

    int-to-float v2, v2

    iget v3, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;->val$scRedDelta:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    add-float/2addr v3, v2

    float-to-int v2, v3

    iget v3, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;->val$scGreenStart:I

    int-to-float v3, v3

    iget v4, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;->val$scGreenDelta:I

    int-to-float v4, v4

    mul-float/2addr v4, v0

    add-float/2addr v4, v3

    float-to-int v3, v4

    iget v4, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;->val$scBlueStart:I

    int-to-float v4, v4

    iget p0, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;->val$scBlueDelta:I

    int-to-float p0, p0

    mul-float/2addr p0, v0

    add-float/2addr p0, v4

    float-to-int p0, p0

    const/16 v0, 0xff

    invoke-static {v0, v2, v3, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    iput p0, v1, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mStrokeColor:I

    :cond_0
    const-string p0, "pvh_outer_radius"

    invoke-virtual {p1, p0}, Landroid/animation/ValueAnimator;->getAnimatedValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ljava/lang/Float;

    if-eqz v0, :cond_1

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    iput p0, v1, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterRadius:F

    :cond_1
    const-string p0, "pvh_inner_radius"

    invoke-virtual {p1, p0}, Landroid/animation/ValueAnimator;->getAnimatedValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/lang/Float;

    if-eqz p1, :cond_2

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    iput p0, v1, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerRadius:F

    :cond_2
    iget-object p0, v1, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mPathCheckedOuter:Landroid/graphics/Path;

    invoke-virtual {p0}, Landroid/graphics/Path;->reset()V

    iget-object p0, v1, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mPathCheckedOuter:Landroid/graphics/Path;

    iget p1, v1, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterRadius:F

    sget-object v0, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v2, p1, v0}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    iget-object p0, v1, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mPathCheckedInner:Landroid/graphics/Path;

    invoke-virtual {p0}, Landroid/graphics/Path;->reset()V

    iget-object p0, v1, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mPathCheckedInner:Landroid/graphics/Path;

    iget p1, v1, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerRadius:F

    sget-object v0, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {p0, v2, v2, p1, v0}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method
