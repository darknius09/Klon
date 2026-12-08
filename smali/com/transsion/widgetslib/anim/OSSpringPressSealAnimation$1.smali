.class public final Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/dynamicanimation/animation/DynamicAnimation$OnAnimationUpdateListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$1;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$1;->this$0:Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroidx/dynamicanimation/animation/SpringAnimation;FF)V
    .locals 0

    iget p3, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$1;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$1;->this$0:Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;

    packed-switch p3, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    iget-object p3, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mViewHolder:Ljava/lang/ref/WeakReference;

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p3

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mViewHolder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, p2}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setScaleY(F)V

    goto :goto_1

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    iget-boolean p0, p1, Landroidx/dynamicanimation/animation/SpringAnimation;->mRunning:Z

    if-eqz p0, :cond_2

    invoke-virtual {p1}, Landroidx/dynamicanimation/animation/SpringAnimation;->cancel()V

    :cond_2
    :goto_1
    return-void

    :goto_2
    iget-object p3, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mViewHolder:Ljava/lang/ref/WeakReference;

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p3

    if-nez p3, :cond_3

    goto :goto_3

    :cond_3
    iget-object p0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mViewHolder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, p2}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setScaleY(F)V

    goto :goto_4

    :cond_4
    :goto_3
    if-eqz p1, :cond_5

    iget-boolean p0, p1, Landroidx/dynamicanimation/animation/SpringAnimation;->mRunning:Z

    if-eqz p0, :cond_5

    invoke-virtual {p1}, Landroidx/dynamicanimation/animation/SpringAnimation;->cancel()V

    :cond_5
    :goto_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
