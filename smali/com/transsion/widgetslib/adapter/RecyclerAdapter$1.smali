.class public final Lcom/transsion/widgetslib/adapter/RecyclerAdapter$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic this$0:Lcom/transsion/widgetslib/adapter/RecyclerAdapter;

.field public final synthetic val$data:Ljava/lang/Object;

.field public final synthetic val$pst:I

.field public final synthetic val$view:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/transsion/widgetslib/adapter/RecyclerAdapter;Landroid/view/View;Ljava/lang/Object;I)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$1;->this$0:Lcom/transsion/widgetslib/adapter/RecyclerAdapter;

    iput-object p2, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$1;->val$view:Landroid/view/View;

    iput-object p3, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$1;->val$data:Ljava/lang/Object;

    iput p4, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$1;->val$pst:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    iget-object p1, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$1;->this$0:Lcom/transsion/widgetslib/adapter/RecyclerAdapter;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p1, Lcom/transsion/widgetslib/adapter/RecyclerAdapter;->mOnItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$1;->val$view:Landroid/view/View;

    iget v3, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$1;->val$pst:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide/16 v4, -0x1

    invoke-interface/range {v0 .. v5}, Landroid/widget/AdapterView$OnItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    :cond_0
    return-void
.end method
