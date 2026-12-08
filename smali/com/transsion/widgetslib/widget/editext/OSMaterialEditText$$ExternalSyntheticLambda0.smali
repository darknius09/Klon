.class public final synthetic Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    iget v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$$ExternalSyntheticLambda0;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->updateTextPadding()V

    return-void

    :pswitch_1
    sget v0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->$r8$clinit:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->createSmoothCornerDrawable()V

    iget v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLineMarginLeft:I

    if-nez v0, :cond_1

    iget v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLineMarginRight:I

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftlayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    iget v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLinePadding:I

    add-int/2addr v0, v1

    iget-object v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightlayout:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    add-int/2addr v2, v1

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mDeleteButton:Landroid/widget/ImageView;

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    const/16 v4, 0x8

    if-eq v1, v4, :cond_0

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mDeleteButton:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    neg-int v1, v1

    iget-object v4, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mContext:Landroid/content/Context;

    const/16 v5, 0xa

    invoke-static {v4, v5}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result v4

    sub-int/2addr v1, v4

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    add-int/2addr v2, v1

    iput v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLineMarginLeft:I

    iput v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLineMarginRight:I

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderlineView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLineMarginLeft:I

    iget v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLineMarginRight:I

    invoke-virtual {v0, v1, v3, v2, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderlineView:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return-void

    :goto_1
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->updateTextPadding()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
