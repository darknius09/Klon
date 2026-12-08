.class public final Lcom/transsion/widgetslib/dialog/PromptController$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Ljava/lang/Object;

.field public final synthetic val$context:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/dialog/PromptController$2;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController$2;->this$0:Ljava/lang/Object;

    iput-object p3, p0, Lcom/transsion/widgetslib/dialog/PromptController$2;->val$context:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 8

    iget v0, p0, Lcom/transsion/widgetslib/dialog/PromptController$2;->$r8$classId:I

    iget-object v1, p0, Lcom/transsion/widgetslib/dialog/PromptController$2;->val$context:Ljava/lang/Object;

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController$2;->this$0:Ljava/lang/Object;

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    if-ne p2, v2, :cond_3

    check-cast p0, Lcom/google/android/material/textfield/DropdownMenuEndIconDelegate;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/google/android/material/textfield/DropdownMenuEndIconDelegate;->dropdownPopupActivatedAt:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x0

    cmp-long p2, v4, v6

    if-ltz p2, :cond_1

    const-wide/16 v6, 0x12c

    cmp-long p2, v4, v6

    if-lez p2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v3

    :cond_1
    :goto_0
    if-eqz v2, :cond_2

    iput-boolean v3, p0, Lcom/google/android/material/textfield/DropdownMenuEndIconDelegate;->dropdownPopupDirty:Z

    :cond_2
    check-cast v1, Landroid/widget/AutoCompleteTextView;

    invoke-static {p0, v1}, Lcom/google/android/material/textfield/DropdownMenuEndIconDelegate;->access$400(Lcom/google/android/material/textfield/DropdownMenuEndIconDelegate;Landroid/widget/AutoCompleteTextView;)V

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    :cond_3
    return v3

    :pswitch_1
    check-cast p0, Lcom/transsion/widgetslib/dialog/PromptController;

    iget-boolean p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mCancelable:Z

    if-eqz p1, :cond_b

    iget-boolean p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mCancelOutSide:Z

    if-eqz p1, :cond_b

    check-cast v1, Landroid/content/Context;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v2, :cond_4

    move p1, v2

    goto :goto_1

    :cond_4
    move p1, v3

    :goto_1
    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mWindow:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    float-to-int v4, v4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    float-to-int v5, v5

    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledWindowTouchSlop()I

    move-result v1

    neg-int v6, v1

    if-lt v4, v6, :cond_6

    if-lt v5, v6, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v6

    add-int/2addr v6, v1

    if-gt v4, v6, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    add-int/2addr v0, v1

    if-le v5, v0, :cond_5

    goto :goto_2

    :cond_5
    move v0, v3

    goto :goto_3

    :cond_6
    :goto_2
    move v0, v2

    :goto_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 v1, 0x4

    if-ne p2, v1, :cond_7

    move p2, v2

    goto :goto_4

    :cond_7
    move p2, v3

    :goto_4
    if-eqz v0, :cond_8

    if-nez p1, :cond_9

    :cond_8
    if-eqz p2, :cond_a

    :cond_9
    move v3, v2

    :cond_a
    if-eqz v3, :cond_b

    iget-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mHandler:Lcom/transsion/sdk/oneid/c$a;

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mDialogInterface:Landroid/content/DialogInterface;

    invoke-virtual {p1, v2, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    :cond_b
    return v2

    :goto_5
    check-cast p1, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$TabView;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
