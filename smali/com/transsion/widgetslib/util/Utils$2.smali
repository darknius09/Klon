.class public final Lcom/transsion/widgetslib/util/Utils$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic val$cancelOutSide:Z

.field public final synthetic val$cancelable:Z

.field public final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>(ZZLcom/transsion/widgetslib/dialog/PromptDialog;)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/util/Utils$2;->val$cancelable:Z

    iput-boolean p2, p0, Lcom/transsion/widgetslib/util/Utils$2;->val$cancelOutSide:Z

    iput-object p3, p0, Lcom/transsion/widgetslib/util/Utils$2;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    iget-boolean p1, p0, Lcom/transsion/widgetslib/util/Utils$2;->val$cancelable:Z

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/transsion/widgetslib/util/Utils$2;->val$cancelOutSide:Z

    if-eqz p1, :cond_1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    iget-object p0, p0, Lcom/transsion/widgetslib/util/Utils$2;->val$dialog:Landroid/app/Dialog;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/app/Dialog;->cancel()V

    :cond_0
    return p2

    :cond_1
    const/4 p0, 0x0

    return p0
.end method
