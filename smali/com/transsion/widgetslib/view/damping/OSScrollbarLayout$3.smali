.class public final Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnScrollChangeListener;


# instance fields
.field public final synthetic this$0:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;

.field public final synthetic val$view:Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;


# direct methods
.method public constructor <init>(Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$3;->this$0:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;

    iput-object p2, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$3;->val$view:Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onScrollChange(Landroid/view/View;IIII)V
    .locals 0

    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$3;->val$view:Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;

    invoke-virtual {p1}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->computeVerticalScrollRange()I

    move-result p2

    invoke-virtual {p1}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->computeVerticalScrollOffset()I

    move-result p3

    sget p4, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->$r8$clinit:I

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$3;->this$0:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;

    invoke-virtual {p0, p1, p2, p3}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->updateScrollBar(Landroid/view/View;II)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->sendScrollBarFadeMsg()V

    return-void
.end method
