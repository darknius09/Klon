.class public final Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;->this$0:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 3

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;->$r8$classId:I

    const/4 v1, 0x0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;->this$0:Landroid/view/View;

    const-string v2, "animation"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isCenterXAnimation:Z

    return-void

    :pswitch_1
    invoke-static {p1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isCenterXAnimation:Z

    return-void

    :goto_0
    invoke-static {p1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isCenterXAnimation:Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;->$r8$classId:I

    const/4 v1, 0x0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;->this$0:Landroid/view/View;

    const-string v2, "animation"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isCenterXAnimation:Z

    return-void

    :pswitch_1
    invoke-static {p1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isCenterXAnimation:Z

    return-void

    :goto_0
    invoke-static {p1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isCenterXAnimation:Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 3

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;->$r8$classId:I

    const/4 v1, 0x1

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;->this$0:Landroid/view/View;

    const-string v2, "animation"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isCenterXAnimation:Z

    return-void

    :pswitch_1
    invoke-static {p1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isCenterXAnimation:Z

    return-void

    :goto_0
    invoke-static {p1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isCenterXAnimation:Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 3

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;->$r8$classId:I

    const/4 v1, 0x1

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;->this$0:Landroid/view/View;

    const-string v2, "animation"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isCenterXAnimation:Z

    return-void

    :pswitch_1
    invoke-static {p1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isCenterXAnimation:Z

    return-void

    :goto_0
    invoke-static {p1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isCenterXAnimation:Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
