.class public final Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public final BOTTOMTOOLBAR_MARGIN:I

.field public final COMMON_MARGIN:I

.field public backgroundPaint:Landroid/graphics/Paint;

.field public final backgroundRect:Landroid/graphics/RectF;

.field public currentBackgroundLeft:F

.field public customCornerRadius:F

.field public enableDefRoundCorner:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1, v1}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->backgroundPaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->backgroundRect:Landroid/graphics/RectF;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->enableDefRoundCorner:Z

    const/4 v2, 0x0

    iput v2, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->customCornerRadius:F

    iput v2, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->currentBackgroundLeft:F

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    iput-object v4, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->backgroundPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object v3, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->backgroundPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v3, Lcom/transsion/widgetslib/util/Utils;->mOsType:[Ljava/lang/String;

    const v3, 0x7f0601e5

    invoke-virtual {p1, v3}, Landroid/content/Context;->getColor(I)I

    move-result v3

    const v4, 0x7f040386

    invoke-static {v4, v3, p1}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result v3

    iget-object v4, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->backgroundPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V

    const/4 v0, 0x4

    invoke-static {p1, v0}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->BOTTOMTOOLBAR_MARGIN:I

    invoke-static {p1, v1}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->COMMON_MARGIN:I

    return-void
.end method


# virtual methods
.method public final draw(Landroid/graphics/Canvas;)V
    .locals 7

    invoke-super {p0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->enableDefRoundCorner:Z

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->backgroundRect:Landroid/graphics/RectF;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    iget v2, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->BOTTOMTOOLBAR_MARGIN:I

    sub-int/2addr v0, v2

    shr-int/lit8 v3, v2, 0x1

    sub-int v3, v0, v3

    iget v4, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->currentBackgroundLeft:F

    int-to-float v2, v2

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    iget v6, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->currentBackgroundLeft:F

    sub-float/2addr v5, v6

    int-to-float v0, v0

    invoke-virtual {v1, v4, v2, v5, v0}, Landroid/graphics/RectF;->set(FFFF)V

    int-to-float v0, v3

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iget v2, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->COMMON_MARGIN:I

    sub-int/2addr v0, v2

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    sub-int/2addr v3, v2

    int-to-float v2, v2

    int-to-float v3, v3

    int-to-float v0, v0

    invoke-virtual {v1, v2, v2, v3, v0}, Landroid/graphics/RectF;->set(FFFF)V

    iget v0, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->customCornerRadius:F

    :goto_0
    iget-object p0, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->backgroundPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, p0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public setBackgroundLeftRightMargin(F)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    move p1, v0

    :cond_0
    iput p1, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->currentBackgroundLeft:F

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setCornerRadius(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->customCornerRadius:F

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->enableDefRoundCorner:Z

    return-void
.end method

.method public setEnableDefRoundCorner(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->enableDefRoundCorner:Z

    return-void
.end method

.method public setFillColor(I)V
    .locals 1

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;->backgroundPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
