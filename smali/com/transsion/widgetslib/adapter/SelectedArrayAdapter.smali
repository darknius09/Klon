.class public final Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;
.super Landroid/widget/ArrayAdapter;
.source "SourceFile"


# instance fields
.field public final mDisabledPositions:Ljava/util/HashSet;

.field public mIsDropDownSpinner:Z

.field public mLeftTextIconColor:Ljava/lang/Integer;

.field public mLeftTextIconColorStateList:Landroid/content/res/ColorStateList;

.field public final mLeftTextIconViewResId:I

.field public mLeftTextIcons:Ljava/util/List;

.field public mMainTexts:Ljava/util/List;

.field public mRightTextIconColor:Ljava/lang/Integer;

.field public mRightTextIconColorStateList:Landroid/content/res/ColorStateList;

.field public mRightTextIconString:Ljava/lang/CharSequence;

.field public final mRightTextIconViewResId:I

.field public mSelectedItem:Ljava/lang/Object;

.field public mSubTextColor:Ljava/lang/Integer;

.field public mSubTextColorStateList:Landroid/content/res/ColorStateList;

.field public final mSubTextViewResId:I

.field public mSubTexts:Ljava/util/List;

.field public mTextViewColor:Ljava/lang/Integer;

.field public mTextViewColorStateList:Landroid/content/res/ColorStateList;

.field public final mTextViewResId:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 2

    const v0, 0x7f0c0083

    const v1, 0x1020014

    invoke-direct {p0, p1, v0, v1, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;IILjava/util/List;)V

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mDisabledPositions:Ljava/util/HashSet;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mTextViewColor:Ljava/lang/Integer;

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mTextViewColorStateList:Landroid/content/res/ColorStateList;

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mMainTexts:Ljava/util/List;

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mSubTexts:Ljava/util/List;

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mSubTextColor:Ljava/lang/Integer;

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mSubTextColorStateList:Landroid/content/res/ColorStateList;

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mRightTextIconString:Ljava/lang/CharSequence;

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mLeftTextIcons:Ljava/util/List;

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mLeftTextIconColor:Ljava/lang/Integer;

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mLeftTextIconColorStateList:Landroid/content/res/ColorStateList;

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mRightTextIconColor:Ljava/lang/Integer;

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mRightTextIconColorStateList:Landroid/content/res/ColorStateList;

    iput v1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mTextViewResId:I

    const p1, 0x7f0901d4

    iput p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mSubTextViewResId:I

    const p1, 0x7f0901d2

    iput p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mLeftTextIconViewResId:I

    const p1, 0x7f0901d3

    iput p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mRightTextIconViewResId:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->initMainTexts()V

    return-void
.end method

.method public static setViewEnabled(Landroid/view/View;Z)V
    .locals 2

    invoke-virtual {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->setViewEnabled(Landroid/view/View;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public final areAllItemsEnabled()Z
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mDisabledPositions:Ljava/util/HashSet;

    invoke-virtual {p0}, Ljava/util/HashSet;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public final getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;->getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->isEnabled(I)Z

    move-result p3

    invoke-static {p2, p3}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->setViewEnabled(Landroid/view/View;Z)V

    iget-boolean p3, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mIsDropDownSpinner:Z

    if-eqz p3, :cond_0

    invoke-virtual {p0, p2, p1}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->setSelectedStatus(Landroid/view/View;I)V

    :cond_0
    return-object p2
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->isEnabled(I)Z

    move-result p3

    invoke-static {p2, p3}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->setViewEnabled(Landroid/view/View;Z)V

    invoke-virtual {p0, p2, p1}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->setSelectedStatus(Landroid/view/View;I)V

    :cond_0
    return-object p2
.end method

.method public final initMainTexts()V
    .locals 5

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v0

    if-gtz v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    invoke-virtual {p0, v2}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1

    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_1
    instance-of v4, v3, Ljava/lang/CharSequence;

    if-nez v4, :cond_2

    return-void

    :cond_2
    check-cast v3, Ljava/lang/CharSequence;

    goto :goto_1

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    iput-object v1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mMainTexts:Ljava/util/List;

    return-void
.end method

.method public final isEnabled(I)Z
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mDisabledPositions:Ljava/util/HashSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public final notifyDataSetChanged()V
    .locals 0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->initMainTexts()V

    invoke-super {p0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setDropDownSpinner(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mIsDropDownSpinner:Z

    return-void
.end method

.method public setLeftTextIcon(Ljava/lang/CharSequence;)V
    .locals 3

    .line 1
    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    iput-object v1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mLeftTextIcons:Ljava/util/List;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setLeftTextIcon(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    .line 2
    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mLeftTextIcons:Ljava/util/List;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setLeftTextIconColor(Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mLeftTextIconColor:Ljava/lang/Integer;

    return-void
.end method

.method public setLeftTextIconColorStateList(Landroid/content/res/ColorStateList;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mLeftTextIconColorStateList:Landroid/content/res/ColorStateList;

    return-void
.end method

.method public setLeftTextIconResource(I)V
    .locals 3

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    iput-object v1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mLeftTextIcons:Ljava/util/List;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setLeftTextIconsResource(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    goto :goto_1

    :cond_0
    const-string v1, ""

    :goto_1
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iput-object v0, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mLeftTextIcons:Ljava/util/List;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setMainTextArrayResource(I)V
    .locals 1

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mMainTexts:Ljava/util/List;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setMainTexts(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mMainTexts:Ljava/util/List;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setRightTextIcon(Ljava/lang/CharSequence;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mRightTextIconString:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setRightTextIconColor(Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mRightTextIconColor:Ljava/lang/Integer;

    return-void
.end method

.method public setRightTextIconColorStateList(Landroid/content/res/ColorStateList;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mRightTextIconColorStateList:Landroid/content/res/ColorStateList;

    return-void
.end method

.method public setRightTextIconResource(I)V
    .locals 1

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mRightTextIconString:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setSelected(I)V
    .locals 1

    .line 1
    if-ltz p1, :cond_0

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    invoke-virtual {p0, p1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mSelectedItem:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public setSelected(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1}, Landroid/widget/ArrayAdapter;->getPosition(Ljava/lang/Object;)I

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mSelectedItem:Ljava/lang/Object;

    return-void
.end method

.method public final setSelectedStatus(Landroid/view/View;I)V
    .locals 9

    iget-object v0, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mSelectedItem:Ljava/lang/Object;

    invoke-virtual {p0, p2}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    iget v1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mTextViewResId:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setSelected(Z)V

    instance-of v4, v1, Landroid/widget/TextView;

    const/4 v5, 0x0

    if-eqz v4, :cond_5

    sget-object v4, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f0a000c

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v6

    invoke-static {v4, v6, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v4

    goto :goto_1

    :cond_1
    invoke-static {v4, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v4

    :goto_1
    check-cast v1, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mMainTexts:Ljava/util/List;

    if-eqz v6, :cond_2

    if-ltz p2, :cond_2

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge p2, v6, :cond_2

    iget-object v6, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mMainTexts:Ljava/util/List;

    invoke-interface {v6, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    goto :goto_2

    :cond_2
    move-object v6, v5

    :goto_2
    if-eqz v6, :cond_3

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v4, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mTextViewColorStateList:Landroid/content/res/ColorStateList;

    if-eqz v4, :cond_4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    goto :goto_3

    :cond_4
    iget-object v4, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mTextViewColor:Ljava/lang/Integer;

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_5
    :goto_3
    iget v1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mSubTextViewResId:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    instance-of v4, v1, Landroid/widget/TextView;

    const/16 v6, 0x8

    if-eqz v4, :cond_c

    move-object v4, v1

    check-cast v4, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mSubTexts:Ljava/util/List;

    if-eqz v7, :cond_6

    if-ltz p2, :cond_6

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge p2, v7, :cond_6

    iget-object v7, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mSubTexts:Ljava/util/List;

    invoke-interface {v7, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    goto :goto_4

    :cond_6
    move-object v7, v5

    :goto_4
    if-eqz v7, :cond_b

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-lez v8, :cond_b

    invoke-virtual {v1, v3}, Landroid/view/View;->setSelected(Z)V

    sget-object v8, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    invoke-static {v8, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v7, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mSubTextColorStateList:Landroid/content/res/ColorStateList;

    if-eqz v7, :cond_7

    goto :goto_5

    :cond_7
    iget-object v7, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mSubTextColor:Ljava/lang/Integer;

    if-eqz v7, :cond_8

    goto :goto_6

    :cond_8
    iget-object v7, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mTextViewColorStateList:Landroid/content/res/ColorStateList;

    if-eqz v7, :cond_9

    :goto_5
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    goto :goto_7

    :cond_9
    iget-object v7, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mTextViewColor:Ljava/lang/Integer;

    if-eqz v7, :cond_a

    :goto_6
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_a
    :goto_7
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_8

    :cond_b
    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_c
    :goto_8
    iget v1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mLeftTextIconViewResId:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    instance-of v4, v1, Lcom/transsion/widgetslib/widget/OSIconTextView;

    if-eqz v4, :cond_15

    move-object v4, v1

    check-cast v4, Lcom/transsion/widgetslib/widget/OSIconTextView;

    iget-object v7, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mLeftTextIcons:Ljava/util/List;

    if-eqz v7, :cond_d

    if-ltz p2, :cond_d

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge p2, v7, :cond_d

    iget-object v7, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mLeftTextIcons:Ljava/util/List;

    invoke-interface {v7, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    goto :goto_9

    :cond_d
    move-object p2, v5

    :goto_9
    if-eqz p2, :cond_f

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_e

    goto :goto_a

    :cond_e
    move-object v5, p2

    :cond_f
    :goto_a
    if-eqz v5, :cond_14

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-lez p2, :cond_14

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setSelected(Z)V

    iget-object p2, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mLeftTextIconColorStateList:Landroid/content/res/ColorStateList;

    if-eqz p2, :cond_10

    goto :goto_b

    :cond_10
    iget-object p2, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mLeftTextIconColor:Ljava/lang/Integer;

    if-eqz p2, :cond_11

    goto :goto_c

    :cond_11
    iget-object p2, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mTextViewColorStateList:Landroid/content/res/ColorStateList;

    if-eqz p2, :cond_12

    :goto_b
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    goto :goto_d

    :cond_12
    iget-object p2, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mTextViewColor:Ljava/lang/Integer;

    if-eqz p2, :cond_13

    :goto_c
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_13
    :goto_d
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_e

    :cond_14
    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_15
    :goto_e
    iget p2, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mRightTextIconViewResId:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    instance-of p2, p1, Landroid/widget/TextView;

    if-eqz p2, :cond_1d

    iget-object p2, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mRightTextIconString:Ljava/lang/CharSequence;

    if-eqz p2, :cond_1c

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_16

    goto :goto_13

    :cond_16
    move-object v1, p1

    check-cast v1, Lcom/transsion/widgetslib/widget/OSIconTextView;

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setSelected(Z)V

    iget-object p2, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mRightTextIconColorStateList:Landroid/content/res/ColorStateList;

    if-eqz p2, :cond_17

    goto :goto_f

    :cond_17
    iget-object p2, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mRightTextIconColor:Ljava/lang/Integer;

    if-eqz p2, :cond_18

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_10

    :cond_18
    iget-object p2, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mTextViewColorStateList:Landroid/content/res/ColorStateList;

    if-eqz p2, :cond_19

    :goto_f
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    goto :goto_11

    :cond_19
    iget-object p0, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mTextViewColor:Ljava/lang/Integer;

    if-eqz p0, :cond_1a

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    :goto_10
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_1a
    :goto_11
    const/high16 p0, 0x41800000    # 16.0f

    invoke-virtual {v1, v2, p0}, Landroid/widget/TextView;->setTextSize(IF)V

    if-eqz v0, :cond_1b

    goto :goto_12

    :cond_1b
    const/4 v3, 0x4

    :goto_12
    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_14

    :cond_1c
    :goto_13
    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_1d
    :goto_14
    return-void
.end method

.method public setSubTextArrayResource(I)V
    .locals 1

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mSubTexts:Ljava/util/List;

    return-void
.end method

.method public setSubTextColor(Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mSubTextColor:Ljava/lang/Integer;

    return-void
.end method

.method public setSubTextColorStateList(Landroid/content/res/ColorStateList;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mSubTextColorStateList:Landroid/content/res/ColorStateList;

    return-void
.end method

.method public setSubTexts(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mSubTexts:Ljava/util/List;

    return-void
.end method

.method public setTextViewColor(Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mTextViewColor:Ljava/lang/Integer;

    return-void
.end method

.method public setTextViewColorStateList(Landroid/content/res/ColorStateList;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->mTextViewColorStateList:Landroid/content/res/ColorStateList;

    return-void
.end method
