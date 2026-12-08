.class public final Lcom/transsion/widgetslib/dialog/PromptController$11;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final this$0:Ljava/lang/Object;

.field public val$hasTitle:Z

.field public final val$parent:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/LifecycleRegistry;Landroidx/lifecycle/Lifecycle$Event;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lcom/transsion/widgetslib/dialog/PromptController$11;->$r8$classId:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/transsion/widgetslib/dialog/PromptController$11;->val$hasTitle:Z

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController$11;->val$parent:Ljava/lang/Object;

    iput-object p2, p0, Lcom/transsion/widgetslib/dialog/PromptController$11;->this$0:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Landroid/view/View;ZI)V
    .locals 0

    .line 2
    iput p4, p0, Lcom/transsion/widgetslib/dialog/PromptController$11;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController$11;->this$0:Ljava/lang/Object;

    iput-object p2, p0, Lcom/transsion/widgetslib/dialog/PromptController$11;->val$parent:Ljava/lang/Object;

    iput-boolean p3, p0, Lcom/transsion/widgetslib/dialog/PromptController$11;->val$hasTitle:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget v0, p0, Lcom/transsion/widgetslib/dialog/PromptController$11;->$r8$classId:I

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/transsion/widgetslib/dialog/PromptController$11;->val$parent:Ljava/lang/Object;

    iget-object v3, p0, Lcom/transsion/widgetslib/dialog/PromptController$11;->this$0:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-boolean v0, p0, Lcom/transsion/widgetslib/dialog/PromptController$11;->val$hasTitle:Z

    if-nez v0, :cond_0

    check-cast v2, Landroidx/lifecycle/LifecycleRegistry;

    check-cast v3, Landroidx/lifecycle/Lifecycle$Event;

    invoke-virtual {v2, v3}, Landroidx/lifecycle/LifecycleRegistry;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V

    iput-boolean v1, p0, Lcom/transsion/widgetslib/dialog/PromptController$11;->val$hasTitle:Z

    :cond_0
    return-void

    :pswitch_1
    check-cast v3, Lcom/transsion/widgetslib/dialog/PromptController;

    iget-object v0, v3, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    const/4 v4, 0x0

    iput v4, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    iget-object v3, v3, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    iput v4, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iput v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->matchConstraintDefaultHeight:I

    iget-boolean p0, p0, Lcom/transsion/widgetslib/dialog/PromptController$11;->val$hasTitle:Z

    if-eqz p0, :cond_1

    const p0, 0x7f0901e2

    iput p0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToBottom:I

    goto :goto_0

    :cond_1
    iput v4, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToTop:I

    :goto_0
    const p0, 0x7f0901e0

    iput p0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToTop:I

    const/4 p0, 0x0

    iput p0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->verticalBias:F

    invoke-virtual {v2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :goto_1
    check-cast v3, Lcom/google/android/material/behavior/SwipeDismissBehavior;

    iget-object v0, v3, Lcom/google/android/material/behavior/SwipeDismissBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroidx/customview/widget/ViewDragHelper;->continueSettling()Z

    move-result v0

    if-eqz v0, :cond_2

    check-cast v2, Landroid/view/View;

    sget-object v0, Landroidx/core/view/ViewCompat;->sAccessibilityPaneVisibilityManager:Landroidx/core/view/ViewCompat$AccessibilityPaneVisibilityManager;

    invoke-static {v2, p0}, Landroidx/core/view/ViewCompat$Api16Impl;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
