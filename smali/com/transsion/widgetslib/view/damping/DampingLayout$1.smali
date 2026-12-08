.class public final Lcom/transsion/widgetslib/view/damping/DampingLayout$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Lcom/transsion/widgetslib/view/damping/DampingLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetslib/view/damping/DampingLayout;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout$1;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout$1;->this$0:Lcom/transsion/widgetslib/view/damping/DampingLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout$1;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout$1;->this$0:Lcom/transsion/widgetslib/view/damping/DampingLayout;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->cancelAnim(Landroid/animation/ValueAnimator;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/view/View;->getScrollBarDefaultDelayBeforeFade()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    iget-object v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v2

    iget-object v3, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v3

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {p0}, Landroid/view/View;->getBottom()I

    move-result p0

    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/graphics/Rect;->set(IIII)V

    return-void

    :pswitch_2
    sget v0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->$r8$clinit:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->initUpOverScroll()V

    return-void

    :goto_0
    sget v0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->$r8$clinit:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/damping/DampingLayout;->refreshFinishAnim()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
