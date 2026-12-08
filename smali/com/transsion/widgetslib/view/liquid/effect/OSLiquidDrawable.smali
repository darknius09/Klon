.class public final Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final TAG:Ljava/lang/String;

.field public final actualHeight:I

.field public actualWidth:I

.field public final bgPaint:Landroid/graphics/Paint;

.field public colors:[I

.field public cornerRadius:F

.field public final distanceGap:F

.field public gradientLeftTop:Landroid/graphics/LinearGradient;

.field public mDefaultBgColor:I

.field public mForceBCEffect:Z

.field public mShowOutLine:Z

.field public positionsLT:[F

.field public final rectClip:Landroid/graphics/RectF;

.field public final shadowPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x42b40000    # 90.0f

    iput v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->cornerRadius:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->mShowOutLine:Z

    const-string v1, "OSLiquidDrawable"

    iput-object v1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->TAG:Ljava/lang/String;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->distanceGap:F

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->rectClip:Landroid/graphics/RectF;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->shadowPaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->bgPaint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    iput v3, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->actualWidth:I

    iput v3, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->actualHeight:I

    new-instance v4, Lcom/transsion/hubsdk/api/graphics/TranCanvas;

    const/4 v4, 0x2

    new-array v5, v4, [F

    fill-array-data v5, :array_0

    iput-object v5, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->positionsLT:[F

    const v5, 0x33ffffff

    const v6, 0xdffffff

    filled-new-array {v5, v6}, [I

    move-result-object v5

    iput-object v5, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->colors:[I

    invoke-static {p1, v4}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v1, p0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object p0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p0, Landroid/graphics/BlendMode;->PLUS:Landroid/graphics/BlendMode;

    invoke-virtual {v1, p0}, Landroid/graphics/Paint;->setBlendMode(Landroid/graphics/BlendMode;)V

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object p0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public final getCornerRadius()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->cornerRadius:F

    return p0
.end method

.method public final setActualWidth(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->actualWidth:I

    return-void
.end method

.method public final setBgColor(I)V
    .locals 0

    return-void
.end method

.method public final setCornerRadius(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->cornerRadius:F

    return-void
.end method

.method public final setDefaultBgColor(I)V
    .locals 3

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setDefaultBgColor: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->TAG:Ljava/lang/String;

    invoke-static {v1, v0}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->mDefaultBgColor:I

    return-void
.end method

.method public final setEndsLeftTop(F)V
    .locals 0

    return-void
.end method

.method public final setEndsRightBottom(F)V
    .locals 0

    return-void
.end method

.method public final setForceBCEffect(Z)V
    .locals 2

    iput-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->mForceBCEffect:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setForceBCEffect: mForceBCEffect = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setGradientStrokeColor([I)V
    .locals 0

    invoke-static {p1}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->colors:[I

    return-void
.end method

.method public final setPositionsLT([F)V
    .locals 0

    invoke-static {p1}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->positionsLT:[F

    return-void
.end method

.method public final setRadius(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->cornerRadius:F

    return-void
.end method

.method public final setShowBlendColor2(Z)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setShowBlendColor: mShowBlendColor2 = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setShowOutline(Z)V
    .locals 2

    iput-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->mShowOutLine:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setShowOutline: mShowOutLine = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setShowOutlineMixColor(Z)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setShowOutline: mShowOutLineMixColor = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setStrokeBlendMode(Landroid/graphics/BlendMode;)V
    .locals 1

    const-string v0, "blendMode"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setBlendMode(Landroid/graphics/BlendMode;)V

    return-void
.end method
