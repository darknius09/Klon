.class public abstract Lcom/transsion/widgetslib/widget/tablayout/TabLayout$TabView;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# direct methods
.method public static bridge synthetic -$$Nest$mgetContentWidth(Lcom/transsion/widgetslib/widget/tablayout/TabLayout$TabView;)I
    .locals 0

    invoke-direct {p0}, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$TabView;->getContentWidth()I

    move-result p0

    return p0
.end method

.method private getContentWidth()I
    .locals 8

    const/4 p0, 0x3

    new-array v0, p0, [Landroid/view/View;

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const/4 v1, 0x2

    const/4 v4, 0x0

    aput-object v4, v0, v1

    move v1, v2

    move v4, v1

    move v5, v4

    :goto_0
    if-ge v2, p0, :cond_3

    aget-object v6, v0, v2

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-nez v7, :cond_2

    if-eqz v5, :cond_0

    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->min(II)I

    move-result v4

    goto :goto_1

    :cond_0
    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v4

    :goto_1
    if-eqz v5, :cond_1

    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v5

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_2

    :cond_1
    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v1

    :goto_2
    move v5, v3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    sub-int/2addr v1, v4

    return v1
.end method


# virtual methods
.method public abstract setSelected(Z)V
.end method

.method public abstract setTab(Lcom/transsion/widgetslib/widget/tablayout/TabLayout$Tab;)V
.end method

.method public abstract update()V
.end method

.method public abstract updateTextAndIcon(Landroid/widget/TextView;Landroid/widget/ImageView;)V
.end method
