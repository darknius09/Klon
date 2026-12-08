.class public final Lcom/transsion/widgetslib/adapter/RecyclerAdapter$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic this$0:Lcom/transsion/widgetslib/adapter/RecyclerAdapter;

.field public final synthetic val$data:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/transsion/widgetslib/adapter/RecyclerAdapter;Landroid/view/View;Ljava/lang/Object;I)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$2;->this$0:Lcom/transsion/widgetslib/adapter/RecyclerAdapter;

    iput-object p3, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$2;->val$data:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$2;->this$0:Lcom/transsion/widgetslib/adapter/RecyclerAdapter;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x0

    return p0
.end method
