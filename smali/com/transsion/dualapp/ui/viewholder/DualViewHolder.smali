.class public final Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "SourceFile"


# instance fields
.field public final mAppIcon:Landroid/widget/ImageView;

.field public final mAppName:Landroid/widget/TextView;

.field public final mAppState:Landroid/widget/TextView;

.field public final mDualSwitch:Landroid/widget/Switch;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    instance-of v0, p1, Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_0

    const v0, 0x7f090108

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;->mAppIcon:Landroid/widget/ImageView;

    const v0, 0x7f090057

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;->mAppName:Landroid/widget/TextView;

    const v0, 0x7f090058

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;->mAppState:Landroid/widget/TextView;

    const v0, 0x7f0900ca

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Switch;

    iput-object p1, p0, Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;->mDualSwitch:Landroid/widget/Switch;

    :cond_0
    return-void
.end method
