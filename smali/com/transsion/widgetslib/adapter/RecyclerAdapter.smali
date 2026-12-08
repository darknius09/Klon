.class public abstract Lcom/transsion/widgetslib/adapter/RecyclerAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "SourceFile"


# instance fields
.field public final mDataList:Ljava/util/List;

.field public mOnItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter;->mDataList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getDataList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter;->mDataList:Ljava/util/List;

    return-object p0
.end method

.method public getItemCount()I
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter;->mDataList:Ljava/util/List;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    :goto_0
    return p0
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 9

    check-cast p1, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$Holder;

    iget-object v0, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter;->mDataList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    move-object v1, p0

    check-cast v1, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;

    move-object v2, p1

    check-cast v2, Lcom/transsion/widgetslib/dialog/PromptController$ContentHolder;

    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    iget-object v3, v1, Lcom/transsion/widgetslib/adapter/RecyclerAdapter;->mDataList:Ljava/util/List;

    invoke-interface {v3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    iget-object v5, v2, Lcom/transsion/widgetslib/dialog/PromptController$ContentHolder;->mCheckedTextView:Landroid/widget/CheckedTextView;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mWeakReference:Ljava/lang/ref/WeakReference;

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    const/4 v6, 0x1

    iget v7, v1, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mChoiceMode:I

    if-ne v7, v6, :cond_2

    iget-object v1, v1, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/widgetslib/dialog/PromptController;

    iget v1, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mCheckedItem:I

    if-ne v1, p2, :cond_3

    move v4, v6

    goto :goto_0

    :cond_2
    const/4 v8, 0x2

    if-ne v7, v8, :cond_4

    iget-object v1, v1, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/widgetslib/dialog/PromptController;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_3
    :goto_0
    invoke-virtual {v5, v4}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    goto :goto_1

    :cond_4
    const/4 v1, 0x6

    if-ne v7, v1, :cond_6

    iget-object v1, v2, Lcom/transsion/widgetslib/dialog/PromptController$ContentHolder;->mDividerView:Landroid/view/View;

    if-eqz v1, :cond_6

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v6

    if-ne p2, v2, :cond_5

    const/16 v4, 0x8

    :cond_5
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_6
    :goto_1
    iget-boolean v1, p1, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$Holder;->mIsSetOnClickListener:Z

    iget-object v2, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-eqz v1, :cond_7

    new-instance v1, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$1;

    invoke-direct {v1, p0, v2, v0, p2}, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$1;-><init>(Lcom/transsion/widgetslib/adapter/RecyclerAdapter;Landroid/view/View;Ljava/lang/Object;I)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_7
    iget-boolean p1, p1, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$Holder;->mIsSetOnLongClickListener:Z

    if-eqz p1, :cond_8

    new-instance p1, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$2;

    invoke-direct {p1, p0, v2, v0, p2}, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$2;-><init>(Lcom/transsion/widgetslib/adapter/RecyclerAdapter;Landroid/view/View;Ljava/lang/Object;I)V

    invoke-virtual {v2, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_8
    :goto_2
    return-void
.end method

.method public setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter;->mOnItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    return-void
.end method
