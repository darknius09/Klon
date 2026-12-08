.class Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/PopupMenu$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;->createPopuMenu(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;


# direct methods
.method public constructor <init>(Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu$3;->this$0:Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/widget/PopupMenu;)V
    .locals 0

    iget-object p1, p0, Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu$3;->this$0:Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;

    invoke-static {p1}, Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;->-$$Nest$fputmIsShowing(Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;)V

    iget-object p0, p0, Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu$3;->this$0:Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;->setSelected(Z)V

    return-void
.end method
