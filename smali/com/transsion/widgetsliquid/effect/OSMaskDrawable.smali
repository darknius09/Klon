.class public final Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "SourceFile"


# instance fields
.field public _TBLfadeShader:Landroid/graphics/LinearGradient;

.field public _TBNfadeShader:Landroid/graphics/LinearGradient;

.field public _fadeShader:Landroid/graphics/LinearGradient;

.field public final context:Landroid/content/Context;

.field public fadeHeight:I

.field public final fadeStrength:F

.field public maskColor:I

.field public maskPosition:I

.field public maskScene:I

.field public maskVisibility:I

.field public final matrix:Landroid/graphics/Matrix;

.field public final paint$delegate:Lkotlin/SynchronizedLazyImpl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->context:Landroid/content/Context;

    const/16 v0, 0x70

    iput v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->fadeHeight:I

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->fadeStrength:F

    const/4 v0, 0x1

    iput v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskPosition:I

    sget-object v0, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;->INSTANCE$4:Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

    new-instance v1, Lkotlin/SynchronizedLazyImpl;

    invoke-direct {v1, v0}, Lkotlin/SynchronizedLazyImpl;-><init>(Lkotlin/jvm/functions/Function0;)V

    iput-object v1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->paint$delegate:Lkotlin/SynchronizedLazyImpl;

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070289

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->fadeHeight:I

    sget-object v0, Lcom/transsion/widgetslib/util/Utils;->mOsType:[Ljava/lang/String;

    const v0, 0x7f0600c8

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result v0

    const v1, 0x7f040347

    invoke-static {v1, v0, p1}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskColor:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_fadeShader:Landroid/graphics/LinearGradient;

    iput-object p1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_TBNfadeShader:Landroid/graphics/LinearGradient;

    iput-object p1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_TBLfadeShader:Landroid/graphics/LinearGradient;

    return-void
.end method


# virtual methods
.method public final draw(Landroid/graphics/Canvas;)V
    .locals 2

    const-string v0, "canvas"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskVisibility:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskPosition:I

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0, p1}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->drawBottomFade(Landroid/graphics/Canvas;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0, p1}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->drawBottomFade(Landroid/graphics/Canvas;)V

    goto :goto_1

    :cond_3
    :goto_0
    invoke-virtual {p0, p1}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->drawTopFade(Landroid/graphics/Canvas;)V

    :goto_1
    return-void
.end method

.method public final drawBottomFade(Landroid/graphics/Canvas;)V
    .locals 9

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v5, v0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v4, v0

    const/4 v0, 0x0

    cmpg-float v1, v5, v0

    if-lez v1, :cond_2

    cmpg-float v1, v4, v0

    if-lez v1, :cond_2

    iget v1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->fadeHeight:I

    if-gtz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->getFadeShader()Landroid/graphics/LinearGradient;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->fadeHeight:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v2}, Landroid/graphics/Matrix;->reset()V

    iget v3, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->fadeStrength:F

    mul-float/2addr v3, v1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v2, v6, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    sub-float v3, v5, v1

    invoke-virtual {v2, v0, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->getFadeShader()Landroid/graphics/LinearGradient;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    iget v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskScene:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->IS_PAD_DEVICE:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0702e8

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v7

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v8

    move-object v1, p1

    move v6, v7

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v6

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final drawTopFade(Landroid/graphics/Canvas;)V
    .locals 8

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v5, v1

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_3

    cmpg-float v0, v5, v1

    if-lez v0, :cond_3

    iget v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->fadeHeight:I

    if-gtz v0, :cond_0

    goto :goto_2

    :cond_0
    int-to-float v6, v0

    iget-object v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    iget v2, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->fadeStrength:F

    mul-float/2addr v2, v6

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    sget-object v1, Lcom/transsion/widgetslib/util/Utils;->mOsType:[Ljava/lang/String;

    iget-object v1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x20

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "isNightMode = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Loneid/c;->v(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->getTBNfadeShader()Landroid/graphics/LinearGradient;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->getTBNfadeShader()Landroid/graphics/LinearGradient;

    move-result-object v1

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->getTBLfadeShader()Landroid/graphics/LinearGradient;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->getTBLfadeShader()Landroid/graphics/LinearGradient;

    move-result-object v1

    :goto_1
    invoke-virtual {v1, v0}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v7

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_3
    :goto_2
    return-void
.end method

.method public final getFadeShader()Landroid/graphics/LinearGradient;
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_fadeShader:Landroid/graphics/LinearGradient;

    if-nez v1, :cond_1

    iget v1, v0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskColor:I

    invoke-static {v1}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    iget v2, v0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskColor:I

    invoke-static {v2}, Landroid/graphics/Color;->red(I)I

    move-result v2

    iget v3, v0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskColor:I

    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v3

    iget v4, v0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskColor:I

    invoke-static {v4}, Landroid/graphics/Color;->blue(I)I

    move-result v4

    iget v5, v0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskScene:I

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    if-nez v5, :cond_0

    new-instance v5, Landroid/graphics/LinearGradient;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v7, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    int-to-float v1, v1

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v8, v1

    float-to-int v8, v8

    invoke-static {v8, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    mul-float/2addr v1, v6

    float-to-int v1, v1

    invoke-static {v1, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    filled-new-array {v7, v8, v1}, [I

    move-result-object v13

    const/4 v1, 0x3

    new-array v14, v1, [F

    fill-array-data v14, :array_0

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v8, v5

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    goto :goto_0

    :cond_0
    const/4 v8, 0x1

    if-ne v5, v8, :cond_1

    new-instance v5, Landroid/graphics/LinearGradient;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v7, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    int-to-float v1, v1

    const v8, 0x3f4ccccd    # 0.8f

    mul-float/2addr v8, v1

    float-to-int v8, v8

    invoke-static {v8, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    const v9, 0x3f666666    # 0.9f

    mul-float/2addr v9, v1

    float-to-int v9, v9

    invoke-static {v9, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v9

    mul-float/2addr v1, v6

    float-to-int v1, v1

    invoke-static {v1, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    filled-new-array {v7, v8, v9, v1}, [I

    move-result-object v14

    const/4 v1, 0x4

    new-array v15, v1, [F

    fill-array-data v15, :array_1

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v9, v5

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    :goto_0
    iput-object v5, v0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_fadeShader:Landroid/graphics/LinearGradient;

    :cond_1
    iget-object v0, v0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_fadeShader:Landroid/graphics/LinearGradient;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    return-object v0

    nop

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final getOpacity()I
    .locals 0

    const/4 p0, -0x3

    return p0
.end method

.method public final getPaint()Landroid/graphics/Paint;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->paint$delegate:Lkotlin/SynchronizedLazyImpl;

    invoke-virtual {p0}, Lkotlin/SynchronizedLazyImpl;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Paint;

    return-object p0
.end method

.method public final getTBLfadeShader()Landroid/graphics/LinearGradient;
    .locals 13

    iget-object v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_TBLfadeShader:Landroid/graphics/LinearGradient;

    if-nez v0, :cond_0

    iget v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskColor:I

    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    iget v1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskColor:I

    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    iget v2, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskColor:I

    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v2

    iget v3, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskColor:I

    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    new-instance v12, Landroid/graphics/LinearGradient;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    int-to-float v0, v0

    const/high16 v4, 0x3f800000    # 1.0f

    mul-float/2addr v4, v0

    float-to-int v4, v4

    invoke-static {v4, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    const v9, 0x3f733333    # 0.95f

    mul-float/2addr v9, v0

    float-to-int v9, v9

    invoke-static {v9, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v9

    const v10, 0x3f666666    # 0.9f

    mul-float/2addr v10, v0

    float-to-int v10, v10

    invoke-static {v10, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v10

    const v11, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, v11

    float-to-int v0, v0

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    const/4 v11, 0x0

    invoke-static {v11, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    filled-new-array {v4, v9, v10, v0, v1}, [I

    move-result-object v9

    const/4 v0, 0x5

    new-array v10, v0, [F

    fill-array-data v10, :array_0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, v12

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v12, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_TBLfadeShader:Landroid/graphics/LinearGradient;

    :cond_0
    iget-object p0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_TBLfadeShader:Landroid/graphics/LinearGradient;

    invoke-static {p0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    return-object p0

    :array_0
    .array-data 4
        0x0
        0x3e800000    # 0.25f
        0x3f0ccccd    # 0.55f
        0x3f266666    # 0.65f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final getTBNfadeShader()Landroid/graphics/LinearGradient;
    .locals 13

    iget-object v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_TBNfadeShader:Landroid/graphics/LinearGradient;

    if-nez v0, :cond_0

    iget v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskColor:I

    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    iget v1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskColor:I

    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    iget v2, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskColor:I

    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v2

    iget v3, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskColor:I

    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    new-instance v12, Landroid/graphics/LinearGradient;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    int-to-float v0, v0

    const v4, 0x3f59999a    # 0.85f

    mul-float/2addr v4, v0

    float-to-int v4, v4

    invoke-static {v4, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    const v9, 0x3f4ccccd    # 0.8f

    mul-float/2addr v9, v0

    float-to-int v9, v9

    invoke-static {v9, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v9

    const/high16 v10, 0x3f400000    # 0.75f

    mul-float/2addr v10, v0

    float-to-int v10, v10

    invoke-static {v10, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v10

    const v11, 0x3f266666    # 0.65f

    mul-float/2addr v0, v11

    float-to-int v0, v0

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    const/4 v11, 0x0

    invoke-static {v11, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    filled-new-array {v4, v9, v10, v0, v1}, [I

    move-result-object v9

    const/4 v0, 0x5

    new-array v10, v0, [F

    fill-array-data v10, :array_0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, v12

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v12, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_TBNfadeShader:Landroid/graphics/LinearGradient;

    :cond_0
    iget-object p0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_TBNfadeShader:Landroid/graphics/LinearGradient;

    invoke-static {p0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    return-object p0

    :array_0
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f0ccccd    # 0.55f
        0x3f266666    # 0.65f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final setAlpha(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public final setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public final setMaskColor(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskColor:I

    if-eq p1, v0, :cond_0

    iput p1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->maskColor:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_fadeShader:Landroid/graphics/LinearGradient;

    iput-object p1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_TBNfadeShader:Landroid/graphics/LinearGradient;

    iput-object p1, p0, Lcom/transsion/widgetsliquid/effect/OSMaskDrawable;->_TBLfadeShader:Landroid/graphics/LinearGradient;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_0
    return-void
.end method
