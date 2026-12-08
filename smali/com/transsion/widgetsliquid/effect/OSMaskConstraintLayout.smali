.class public Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;
.super Landroidx/constraintlayout/widget/ConstraintLayout;
.source "SourceFile"


# instance fields
.field public final maskDrawable:Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;

.field public maskLayerPosition:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v1, 0x1

    iput v1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;->maskLayerPosition:I

    new-instance v2, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;

    invoke-direct {v2, p1}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;->maskDrawable:Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;

    invoke-virtual {p0, v0}, Landroid/view/View;->setWillNotDraw(Z)V

    sget-object v3, Lcom/transsion/widgetsliquid/R$styleable;->OSMaskFrameLayout:[I

    invoke-virtual {p1, p2, v3, v0, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    const-string v3, "obtainStyledAttributes(s\u2026efStyleAttr, defStyleRes)"

    invoke-static {p2, v3}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const v3, 0x7f0600c8

    invoke-virtual {p1, v3}, Landroid/content/Context;->getColor(I)I

    move-result v3

    const v4, 0x7f040347

    invoke-static {v4, v3, p1}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result v3

    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v3

    const/4 v4, 0x3

    invoke-virtual {p2, v4, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v4

    invoke-virtual {p2, v1, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    iput v1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;->maskLayerPosition:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f070289

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    const/4 p1, 0x2

    invoke-virtual {p2, p1, p0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p0

    const/4 p1, 0x4

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    invoke-virtual {v2, v3}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->setMaskColor(I)V

    iget v0, v2, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskPosition:I

    if-eq v4, v0, :cond_0

    iput v4, v2, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskPosition:I

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_0
    iget v0, v2, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->fadeHeight:I

    if-eq p0, v0, :cond_1

    iput p0, v2, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->fadeHeight:I

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_1
    iget p0, v2, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskScene:I

    if-eq p1, p0, :cond_2

    iput p1, v2, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskScene:I

    const/4 p0, 0x0

    iput-object p0, v2, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_fadeShader:Landroid/graphics/LinearGradient;

    iput-object p0, v2, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_TBNfadeShader:Landroid/graphics/LinearGradient;

    iput-object p0, v2, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_TBLfadeShader:Landroid/graphics/LinearGradient;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_2
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method public final dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 4

    const-string v0, "canvas"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;->maskLayerPosition:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;->maskDrawable:Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {v3, v2, v2, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v3, p1}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->draw(Landroid/graphics/Canvas;)V

    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    invoke-virtual {v3, v2, v2, v0, p0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v3, p1}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->draw(Landroid/graphics/Canvas;)V

    :goto_0
    return-void
.end method

.method public final setMaskColor(I)V
    .locals 1

    iget-object v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;->maskDrawable:Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;

    invoke-virtual {v0, p1}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->setMaskColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setMaskHeight(I)V
    .locals 2

    iget-object v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;->maskDrawable:Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;

    iget v1, v0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->fadeHeight:I

    if-eq p1, v1, :cond_0

    iput p1, v0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->fadeHeight:I

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setMaskLayerPosition(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;->maskLayerPosition:I

    if-eq p1, v0, :cond_0

    iput p1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;->maskLayerPosition:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setMaskPosition(I)V
    .locals 2

    iget-object v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;->maskDrawable:Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;

    iget v1, v0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskPosition:I

    if-eq p1, v1, :cond_0

    iput p1, v0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskPosition:I

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setMaskVisibility(I)V
    .locals 2

    iget-object v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;->maskDrawable:Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;

    iget v1, v0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskVisibility:I

    if-eq p1, v1, :cond_0

    iput p1, v0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskVisibility:I

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
