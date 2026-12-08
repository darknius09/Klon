.class public Lcom/transsion/widgetslib/view/OSBigButton;
.super Landroidx/appcompat/widget/AppCompatButton;
.source "SourceFile"


# instance fields
.field public mMaxButtonHeightDp:I

.field public mMaxLetterSpacing:F

.field public mMaxTextLine:I

.field public mMaxTextSizeSp:I

.field public mMinButtonHeightDp:I

.field public mMinLetterSpacing:F

.field public mMinTextSizeSp:I

.field public mPaddingCorrection:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const v0, 0x7f0400a0

    invoke-direct {p0, p1, p2, v0}, Landroidx/appcompat/widget/AppCompatButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p1, 0xf

    iput p1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxTextSizeSp:I

    const/16 p1, 0xd

    iput p1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMinTextSizeSp:I

    const/16 p1, 0x48

    iput p1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxButtonHeightDp:I

    const/16 p1, 0x2c

    iput p1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMinButtonHeightDp:I

    const/4 p1, 0x2

    iput p1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxTextLine:I

    const/16 p2, 0x8

    iput p2, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mPaddingCorrection:I

    const/4 p2, 0x0

    iput p2, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxLetterSpacing:F

    const p2, -0x42b33333    # -0.05f

    iput p2, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMinLetterSpacing:F

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setMaxLines(I)V

    iget p1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxTextSizeSp:I

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/OSBigButton;->setTextSize(F)V

    iget p1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxLetterSpacing:F

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    return-void
.end method


# virtual methods
.method public final adjustButtonLayout()V
    .locals 3

    invoke-virtual {p0}, Landroid/widget/TextView;->getLineCount()I

    move-result v0

    iget v1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxTextLine:I

    if-ne v0, v1, :cond_2

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    iget v1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxTextSizeSp:I

    int-to-float v1, v1

    iget v2, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxLetterSpacing:F

    invoke-virtual {p0, v0, v1, v2}, Lcom/transsion/widgetslib/view/OSBigButton;->isTextFullyVisibleInButton(Ljava/lang/CharSequence;FF)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxLetterSpacing:F

    :goto_0
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    iget v0, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxTextSizeSp:I

    :goto_1
    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/view/OSBigButton;->setTextSize(F)V

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    iget v1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxTextSizeSp:I

    int-to-float v1, v1

    iget v2, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMinLetterSpacing:F

    invoke-virtual {p0, v0, v1, v2}, Lcom/transsion/widgetslib/view/OSBigButton;->isTextFullyVisibleInButton(Ljava/lang/CharSequence;FF)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMinLetterSpacing:F

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxLetterSpacing:F

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    iget v0, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMinTextSizeSp:I

    goto :goto_1

    :goto_2
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxButtonHeightDp:I

    goto :goto_3

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMinButtonHeightDp:I

    :goto_3
    invoke-static {v1, v2}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setMeasuredDimension(II)V

    iget v0, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxTextLine:I

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    return-void
.end method

.method public getMaxButtonHeightDp()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxButtonHeightDp:I

    return p0
.end method

.method public getMaxLetterSpacing()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxLetterSpacing:F

    return p0
.end method

.method public getMaxTextLine()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxTextLine:I

    return p0
.end method

.method public getMaxTextSizeSp()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxTextSizeSp:I

    return p0
.end method

.method public getMinButtonHeightDp()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMinButtonHeightDp:I

    return p0
.end method

.method public getMinLetterSpacing()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMinLetterSpacing:F

    return p0
.end method

.method public getMinTextSizeSp()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMinTextSizeSp:I

    return p0
.end method

.method public getPaddingCorrection()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mPaddingCorrection:I

    return p0
.end method

.method public final isTextFullyVisibleInButton(Ljava/lang/CharSequence;FF)Z
    .locals 12

    iget v0, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxTextLine:I

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    add-int/2addr v3, v2

    sub-int v7, v1, v3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/widgetslib/util/Utils;->isSecondHome(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr p2, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v2, p2, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p2

    :goto_0
    if-lez v7, :cond_3

    if-nez p0, :cond_1

    goto :goto_2

    :cond_1
    new-instance v6, Landroid/text/TextPaint;

    invoke-direct {v6}, Landroid/text/TextPaint;-><init>()V

    invoke-virtual {v6, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v6, p3}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    if-eqz p1, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "a"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    move-object v5, p0

    new-instance p0, Landroid/text/StaticLayout;

    sget-object v8, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v4, p0

    invoke-direct/range {v4 .. v11}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    invoke-virtual {p0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result p0

    if-gt p0, v0, :cond_3

    const/4 p0, 0x1

    goto :goto_3

    :cond_3
    :goto_2
    const/4 p0, 0x0

    :goto_3
    return p0
.end method

.method public final onMeasure(II)V
    .locals 0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OSBigButton;->adjustButtonLayout()V

    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OSBigButton;->adjustButtonLayout()V

    return-void
.end method

.method public setMaxButtonHeightDp(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxButtonHeightDp:I

    return-void
.end method

.method public setMaxLetterSpacing(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxLetterSpacing:F

    return-void
.end method

.method public setMaxTextLine(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxTextLine:I

    return-void
.end method

.method public setMaxTextSizeSp(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMaxTextSizeSp:I

    return-void
.end method

.method public setMinButtonHeightDp(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMinButtonHeightDp:I

    return-void
.end method

.method public setMinLetterSpacing(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMinLetterSpacing:F

    return-void
.end method

.method public setMinTextSizeSp(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mMinTextSizeSp:I

    return-void
.end method

.method public setPaddingCorrection(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/OSBigButton;->mPaddingCorrection:I

    return-void
.end method

.method public setTextSize(F)V
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/widgetslib/util/Utils;->isSecondHome(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr p1, v0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    invoke-virtual {p0, v0, p1}, Landroidx/appcompat/widget/AppCompatButton;->setTextSize(IF)V

    return-void
.end method
