.class public final Lcom/transsion/widgetslib/dialog/PromptController$ContentHolder;
.super Lcom/transsion/widgetslib/adapter/RecyclerAdapter$Holder;
.source "SourceFile"


# instance fields
.field public final mCheckedTextView:Landroid/widget/CheckedTextView;

.field public final mContext:Landroid/content/Context;

.field public final mDividerView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;I)V
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/transsion/widgetslib/adapter/RecyclerAdapter$Holder;-><init>(Landroid/view/View;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController$ContentHolder;->mContext:Landroid/content/Context;

    const p1, 0x7f09029a

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckedTextView;

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController$ContentHolder;->mCheckedTextView:Landroid/widget/CheckedTextView;

    const p1, 0x7f0902cf

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController$ContentHolder;->mDividerView:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public setChoiceMode(I)V
    .locals 3

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/transsion/widgetslib/dialog/PromptController$ContentHolder;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    if-ne p1, v0, :cond_0

    new-instance p1, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;

    invoke-direct {p1, v1}, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    new-instance p1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;

    const/4 v0, 0x0

    invoke-direct {p1, v1, v0}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;-><init>(Landroid/content/Context;Z)V

    goto :goto_0

    :cond_1
    move-object p1, v2

    :goto_0
    if-eqz p1, :cond_2

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController$ContentHolder;->mCheckedTextView:Landroid/widget/CheckedTextView;

    invoke-virtual {p0, v2, v2, p1, v2}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    :cond_2
    return-void
.end method
