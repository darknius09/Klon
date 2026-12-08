.class public final Lcom/transsion/json/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/gson/internal/ObjectConstructor;


# static fields
.field public static INSTANCE:Lcom/transsion/json/j;


# instance fields
.field public a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/transsion/json/j;->a:Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/transsion/json/j;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/json/j;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/google/gson/internal/ConstructorConstructor;Ljava/lang/String;)V
    .locals 0

    .line 3
    iput-object p1, p0, Lcom/transsion/json/j;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcom/transsion/json/j;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Loneid/i;)V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/json/j;->a:Ljava/lang/Object;

    new-instance p1, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;

    invoke-direct {p1}, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;-><init>()V

    iput-object p1, p0, Lcom/transsion/json/j;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;
    .locals 5

    new-instance v0, Lcom/transsion/json/o;

    invoke-direct {v0}, Lcom/transsion/json/o;-><init>()V

    iget-object v1, p0, Lcom/transsion/json/j;->a:Ljava/lang/Object;

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    iget-object v3, p0, Lcom/transsion/json/j;->a:Ljava/lang/Object;

    check-cast v3, Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/json/p;

    iget-object v4, v0, Lcom/transsion/json/o;->d:Ljava/lang/Object;

    check-cast v4, Ljava/util/Map;

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/transsion/json/j;->b:Ljava/lang/Object;

    check-cast p0, Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/json/r;

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/json/p;

    iget-object v4, v0, Lcom/transsion/json/o;->e:Ljava/lang/Object;

    check-cast v4, Ljava/util/Map;

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    new-instance p0, Lcom/transsion/json/m;

    invoke-direct {p0, p2}, Lcom/transsion/json/m;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/transsion/json/m;->d()Ljava/io/Serializable;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/transsion/json/o;->a(Ljava/lang/Object;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final construct()Ljava/lang/Object;
    .locals 1

    new-instance v0, Lcom/google/gson/JsonIOException;

    iget-object p0, p0, Lcom/transsion/json/j;->a:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-direct {v0, p0}, Lcom/google/gson/JsonIOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final findOneViewWithinBoundFlags(IIII)Landroid/view/View;
    .locals 8

    iget-object v0, p0, Lcom/transsion/json/j;->a:Ljava/lang/Object;

    check-cast v0, Landroidx/recyclerview/widget/ViewBoundsCheck$Callback;

    check-cast v0, Loneid/i;

    iget v1, v0, Loneid/i;->a:I

    iget-object v0, v0, Loneid/i;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getPaddingLeft()I

    move-result v0

    goto :goto_1

    :goto_0
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getPaddingTop()I

    move-result v0

    :goto_1
    iget-object v1, p0, Lcom/transsion/json/j;->a:Ljava/lang/Object;

    check-cast v1, Landroidx/recyclerview/widget/ViewBoundsCheck$Callback;

    check-cast v1, Loneid/i;

    invoke-virtual {v1}, Loneid/i;->getParentEnd()I

    move-result v1

    if-le p2, p1, :cond_0

    const/4 v2, 0x1

    goto :goto_2

    :cond_0
    const/4 v2, -0x1

    :goto_2
    const/4 v3, 0x0

    :goto_3
    if-eq p1, p2, :cond_3

    iget-object v4, p0, Lcom/transsion/json/j;->a:Ljava/lang/Object;

    check-cast v4, Landroidx/recyclerview/widget/ViewBoundsCheck$Callback;

    check-cast v4, Loneid/i;

    iget v5, v4, Loneid/i;->a:I

    iget-object v4, v4, Loneid/i;->b:Ljava/lang/Object;

    packed-switch v5, :pswitch_data_1

    goto :goto_4

    :pswitch_1
    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v4, p1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    goto :goto_5

    :goto_4
    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v4, p1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    :goto_5
    iget-object v5, p0, Lcom/transsion/json/j;->a:Ljava/lang/Object;

    check-cast v5, Landroidx/recyclerview/widget/ViewBoundsCheck$Callback;

    check-cast v5, Loneid/i;

    invoke-virtual {v5, v4}, Loneid/i;->getChildStart(Landroid/view/View;)I

    move-result v5

    iget-object v6, p0, Lcom/transsion/json/j;->a:Ljava/lang/Object;

    check-cast v6, Landroidx/recyclerview/widget/ViewBoundsCheck$Callback;

    check-cast v6, Loneid/i;

    invoke-virtual {v6, v4}, Loneid/i;->getChildEnd(Landroid/view/View;)I

    move-result v6

    iget-object v7, p0, Lcom/transsion/json/j;->b:Ljava/lang/Object;

    check-cast v7, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;

    iput v0, v7, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mRvStart:I

    iput v1, v7, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mRvEnd:I

    iput v5, v7, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mChildStart:I

    iput v6, v7, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mChildEnd:I

    if-eqz p3, :cond_1

    or-int/lit8 v5, p3, 0x0

    iput v5, v7, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mBoundFlags:I

    invoke-virtual {v7}, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->boundsMatch()Z

    move-result v5

    if-eqz v5, :cond_1

    return-object v4

    :cond_1
    if-eqz p4, :cond_2

    or-int/lit8 v5, p4, 0x0

    iput v5, v7, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mBoundFlags:I

    invoke-virtual {v7}, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->boundsMatch()Z

    move-result v5

    if-eqz v5, :cond_2

    move-object v3, v4

    :cond_2
    add-int/2addr p1, v2

    goto :goto_3

    :cond_3
    return-object v3

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_1
    .end packed-switch
.end method

.method public final isViewWithinBoundFlags(Landroid/view/View;)Z
    .locals 4

    iget-object v0, p0, Lcom/transsion/json/j;->b:Ljava/lang/Object;

    check-cast v0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;

    iget-object v1, p0, Lcom/transsion/json/j;->a:Ljava/lang/Object;

    check-cast v1, Landroidx/recyclerview/widget/ViewBoundsCheck$Callback;

    check-cast v1, Loneid/i;

    iget v2, v1, Loneid/i;->a:I

    iget-object v1, v1, Loneid/i;->b:Ljava/lang/Object;

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getPaddingLeft()I

    move-result v1

    goto :goto_1

    :goto_0
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getPaddingTop()I

    move-result v1

    :goto_1
    iget-object v2, p0, Lcom/transsion/json/j;->a:Ljava/lang/Object;

    check-cast v2, Landroidx/recyclerview/widget/ViewBoundsCheck$Callback;

    check-cast v2, Loneid/i;

    invoke-virtual {v2}, Loneid/i;->getParentEnd()I

    move-result v2

    iget-object v3, p0, Lcom/transsion/json/j;->a:Ljava/lang/Object;

    check-cast v3, Landroidx/recyclerview/widget/ViewBoundsCheck$Callback;

    check-cast v3, Loneid/i;

    invoke-virtual {v3, p1}, Loneid/i;->getChildStart(Landroid/view/View;)I

    move-result v3

    iget-object p0, p0, Lcom/transsion/json/j;->a:Ljava/lang/Object;

    check-cast p0, Landroidx/recyclerview/widget/ViewBoundsCheck$Callback;

    check-cast p0, Loneid/i;

    invoke-virtual {p0, p1}, Loneid/i;->getChildEnd(Landroid/view/View;)I

    move-result p0

    iput v1, v0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mRvStart:I

    iput v2, v0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mRvEnd:I

    iput v3, v0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mChildStart:I

    iput p0, v0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mChildEnd:I

    const/16 p0, 0x6003

    or-int/lit8 p0, p0, 0x0

    iput p0, v0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mBoundFlags:I

    invoke-virtual {v0}, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->boundsMatch()Z

    move-result p0

    return p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
