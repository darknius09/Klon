.class public final Lcom/transsion/widgetslib/view/damping/DampingLayout$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Lcom/transsion/widgetslib/view/damping/DampingLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetslib/view/damping/DampingLayout;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout$5;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout$5;->this$0:Lcom/transsion/widgetslib/view/damping/DampingLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout$5;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout$5;->this$0:Lcom/transsion/widgetslib/view/damping/DampingLayout;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_0

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLayoutContent:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->refreshTitleLayout(F)V

    :cond_0
    return-void

    :pswitch_1
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mLayoutContent:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->refreshTitleLayout(F)V

    :cond_1
    return-void

    :goto_0
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_3

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    :cond_3
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
