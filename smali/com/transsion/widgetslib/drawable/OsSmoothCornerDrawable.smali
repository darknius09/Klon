.class public final Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "SourceFile"


# instance fields
.field public mCanvas:Lcom/transsion/hubsdk/api/graphics/TranCanvas;

.field public final mPaint:Landroid/graphics/Paint;

.field public mRadius:F

.field public final rectF:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V
    .locals 0

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const-string p1, "#FE945F"

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    iput-object p2, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->rectF:Landroid/graphics/RectF;

    iput-object p4, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->mPaint:Landroid/graphics/Paint;

    iput p3, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->mRadius:F

    .line 1
    iget-object p1, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->mCanvas:Lcom/transsion/hubsdk/api/graphics/TranCanvas;

    if-nez p1, :cond_0

    new-instance p1, Lcom/transsion/hubsdk/api/graphics/TranCanvas;

    invoke-direct {p1}, Lcom/transsion/hubsdk/api/graphics/TranCanvas;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->mCanvas:Lcom/transsion/hubsdk/api/graphics/TranCanvas;

    :cond_0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/graphics/RectF;IF)V
    .locals 0

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const-string p1, "#FE945F"

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    iput-object p2, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->rectF:Landroid/graphics/RectF;

    iput p4, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->mRadius:F

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->mPaint:Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2
    iget-object p1, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->mCanvas:Lcom/transsion/hubsdk/api/graphics/TranCanvas;

    if-nez p1, :cond_0

    new-instance p1, Lcom/transsion/hubsdk/api/graphics/TranCanvas;

    invoke-direct {p1}, Lcom/transsion/hubsdk/api/graphics/TranCanvas;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->mCanvas:Lcom/transsion/hubsdk/api/graphics/TranCanvas;

    :cond_0
    return-void
.end method


# virtual methods
.method public final draw(Landroid/graphics/Canvas;)V
    .locals 10

    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->mPaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->rectF:Landroid/graphics/RectF;

    if-eqz v1, :cond_2

    iget-object v2, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->mCanvas:Lcom/transsion/hubsdk/api/graphics/TranCanvas;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33431:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/transsion/hubsdk/api/graphics/TranCanvas;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/graphics/ITranCanvasAdapter;

    move-result-object v2

    invoke-interface {v2}, Lcom/transsion/hubsdk/interfaces/graphics/ITranCanvasAdapter;->smoothcornerCubicEdgeEnabled()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->mCanvas:Lcom/transsion/hubsdk/api/graphics/TranCanvas;

    iget v4, v1, Landroid/graphics/RectF;->left:F

    iget v5, v1, Landroid/graphics/RectF;->top:F

    iget v6, v1, Landroid/graphics/RectF;->right:F

    iget v7, v1, Landroid/graphics/RectF;->bottom:F

    iget v1, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->mRadius:F

    iget-object v9, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_0

    const p0, 0x3fb33333    # 1.4f

    mul-float v8, v1, p0

    sget-object p0, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33421:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/transsion/hubsdk/api/graphics/TranCanvas;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/graphics/ITranCanvasAdapter;

    move-result-object v2

    move-object v3, p1

    invoke-interface/range {v2 .. v9}, Lcom/transsion/hubsdk/interfaces/graphics/ITranCanvasAdapter;->drawSmoothRoundRect(Landroid/graphics/Canvas;FFFFFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Illegal parameters canvas == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget p0, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->mRadius:F

    invoke-virtual {p1, v1, p0, p0, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public getOpacity()I
    .locals 0

    const/4 p0, -0x3

    return p0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method

.method public setFillColor(I)V
    .locals 1

    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->mPaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    :cond_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public setRadius(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;->mRadius:F

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method
