.class public final Lcom/transsion/widgetslib/view/OverBoundNestedScrollView$4;
.super Lcom/transsion/effectengine/bounceeffect/adapters/MiscViewOverScrollDecorAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic this$0:Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;


# direct methods
.method public constructor <init>(Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView$4;->this$0:Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;

    invoke-direct {p0, p2}, Lcom/transsion/effectengine/bounceeffect/adapters/MiscViewOverScrollDecorAdapter;-><init>(Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;)V

    return-void
.end method


# virtual methods
.method public final isInAbsoluteEnd()Z
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView$4;->this$0:Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->canScrollVertically(I)Z

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public final isInAbsoluteStart()Z
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView$4;->this$0:Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->canScrollVertically(I)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method
