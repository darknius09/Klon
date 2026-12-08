.class public final Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;
.super Lcom/transsion/widgetslib/adapter/RecyclerAdapter;
.source "SourceFile"


# instance fields
.field public final mChoiceMode:I

.field public mWeakReference:Ljava/lang/ref/WeakReference;


# direct methods
.method public constructor <init>(ILjava/util/List;)V
    .locals 0

    invoke-direct {p0, p2}, Lcom/transsion/widgetslib/adapter/RecyclerAdapter;-><init>(Ljava/util/List;)V

    iput p1, p0, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mChoiceMode:I

    return-void
.end method


# virtual methods
.method public getCheckedItemCount()I
    .locals 1

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mWeakReference:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/transsion/widgetslib/dialog/PromptController;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 2

    const/4 p2, 0x6

    iget v0, p0, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mChoiceMode:I

    if-ne v0, p2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/transsion/widgetslib/util/Utils;->isInUltraSmallMode(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_0

    new-instance p2, Lcom/transsion/widgetslib/dialog/PromptController$ContentHolder;

    const v1, 0x7f0c00a2

    invoke-direct {p2, p1, v1}, Lcom/transsion/widgetslib/dialog/PromptController$ContentHolder;-><init>(Landroid/view/ViewGroup;I)V

    goto :goto_0

    :cond_0
    new-instance p2, Lcom/transsion/widgetslib/dialog/PromptController$ContentHolder;

    const v1, 0x7f0c008b

    invoke-direct {p2, p1, v1}, Lcom/transsion/widgetslib/dialog/PromptController$ContentHolder;-><init>(Landroid/view/ViewGroup;I)V

    goto :goto_0

    :cond_1
    new-instance p2, Lcom/transsion/widgetslib/dialog/PromptController$ContentHolder;

    const v1, 0x7f0c008e

    invoke-direct {p2, p1, v1}, Lcom/transsion/widgetslib/dialog/PromptController$ContentHolder;-><init>(Landroid/view/ViewGroup;I)V

    :goto_0
    iget-object p0, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter;->mOnItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    invoke-virtual {p2, p0}, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$Holder;->setSetOnClickListener(Z)V

    invoke-virtual {p2, v0}, Lcom/transsion/widgetslib/dialog/PromptController$ContentHolder;->setChoiceMode(I)V

    return-object p2
.end method

.method public setSelectedPst(I)V
    .locals 6

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mWeakReference:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5

    if-gez p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/adapter/RecyclerAdapter;->getItemCount()I

    move-result v0

    const/4 v1, 0x1

    iget v2, p0, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mChoiceMode:I

    if-ne v2, v1, :cond_4

    iget-object v1, p0, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/widgetslib/dialog/PromptController;

    iget v1, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mCheckedItem:I

    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView$Adapter;->mObservable:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObservable;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/transsion/widgetslib/adapter/RecyclerAdapter;->mDataList:Ljava/util/List;

    if-ltz v1, :cond_2

    if-ge v1, v0, :cond_2

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-ge p1, v5, :cond_1

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    goto :goto_0

    :cond_1
    move-object v5, v3

    :goto_0
    invoke-virtual {v2, v1, v5}, Landroidx/recyclerview/widget/RecyclerView$AdapterDataObservable;->notifyItemRangeChanged(ILjava/lang/Object;)V

    :cond_2
    if-ge p1, v0, :cond_5

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/widgetslib/dialog/PromptController;

    iput p1, v0, Lcom/transsion/widgetslib/dialog/PromptController;->mCheckedItem:I

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/transsion/widgetslib/dialog/PromptController;

    iget p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mCheckedItem:I

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_3

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    :cond_3
    invoke-virtual {v2, p0, v3}, Landroidx/recyclerview/widget/RecyclerView$AdapterDataObservable;->notifyItemRangeChanged(ILjava/lang/Object;)V

    goto :goto_1

    :cond_4
    const/4 p1, 0x2

    if-ne v2, p1, :cond_5

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/transsion/widgetslib/dialog/PromptController;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_5
    :goto_1
    return-void
.end method

.method public setWeakReference(Lcom/transsion/widgetslib/dialog/PromptController;)V
    .locals 1

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mWeakReference:Ljava/lang/ref/WeakReference;

    return-void
.end method
