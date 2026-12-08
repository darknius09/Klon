.class public final Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton$1;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton$1;->this$0:Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    iget v0, p0, Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton$1;->$r8$classId:I

    const-string v1, "FloatingOvalButton"

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton$1;->this$0:Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton;->mCurrentScale:F

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "mCurrentScale: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton;->mCurrentScale:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget p1, p0, Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton;->mCurrentScale:F

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton;->mShadowLayout:Lcom/transsion/widgetslib/widget/shadow/ShadowLayout;

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleX(F)V

    iget p0, p0, Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton;->mCurrentScale:F

    invoke-virtual {v0, p0}, Landroid/view/View;->setScaleY(F)V

    return-void

    :goto_0
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton;->mCurrentScale:F

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "mCurrentScale1: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton;->mCurrentScale:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget p1, p0, Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton;->mCurrentScale:F

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton;->mShadowLayout:Lcom/transsion/widgetslib/widget/shadow/ShadowLayout;

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleX(F)V

    iget p0, p0, Lcom/transsion/widgetslib/widget/shadow/FloatingOvalButton;->mCurrentScale:F

    invoke-virtual {v0, p0}, Landroid/view/View;->setScaleY(F)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
