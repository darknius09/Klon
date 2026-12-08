.class public final Lcom/transsion/widgetslib/widget/OSPopupWindow$dismiss$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Lcom/transsion/widgetslib/widget/OSPopupWindow;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetslib/widget/OSPopupWindow;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow$dismiss$1;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow$dismiss$1;->this$0:Lcom/transsion/widgetslib/widget/OSPopupWindow;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 3

    iget v0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow$dismiss$1;->$r8$classId:I

    const/4 v1, 0x0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow$dismiss$1;->this$0:Lcom/transsion/widgetslib/widget/OSPopupWindow;

    const-string v2, "animation"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mIsDismissing:Z

    invoke-virtual {p0, v1}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    invoke-static {p0}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->access$dismiss$s-1974161508(Lcom/transsion/widgetslib/widget/OSPopupWindow;)V

    return-void

    :goto_0
    invoke-static {p1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mIsShowAnimRunning:Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3

    iget v0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow$dismiss$1;->$r8$classId:I

    const/4 v1, 0x0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow$dismiss$1;->this$0:Lcom/transsion/widgetslib/widget/OSPopupWindow;

    const-string v2, "animation"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mIsDismissing:Z

    invoke-virtual {p0, v1}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    invoke-static {p0}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->access$dismiss$s-1974161508(Lcom/transsion/widgetslib/widget/OSPopupWindow;)V

    return-void

    :goto_0
    invoke-static {p1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mIsShowAnimRunning:Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
