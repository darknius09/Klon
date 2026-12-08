.class public final Lcom/transsion/widgetslib/drawable/OSRadioDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/widgetslib/drawable/ReversibleDrawable;


# instance fields
.field public mChecked:Z

.field public mCheckedBitmap:Landroid/graphics/Bitmap;

.field public final mContext:Landroid/content/Context;

.field public final mEndColor:I

.field public mExecFraction:F

.field public mInnerEndRadius:F

.field public mInnerMaxRadius:F

.field public mInnerMinRadius:F

.field public mInnerRadius:F

.field public mNormalBitmap:Landroid/graphics/Bitmap;

.field public mOuterRadius:F

.field public mOuterStartRadius:F

.field public final mPaint:Landroid/graphics/Paint;

.field public final mPathCheckedInner:Landroid/graphics/Path;

.field public final mPathCheckedOuter:Landroid/graphics/Path;

.field public final mRectF:Landroid/graphics/RectF;

.field public final mStartColor:I

.field public mStrokeColor:I

.field public final mValueAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mExecFraction:F

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mRectF:Landroid/graphics/RectF;

    iput-object v1, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mContext:Landroid/content/Context;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Lcom/transsion/widgetslib/util/Utils;->mOsType:[Ljava/lang/String;

    const v3, 0x7f0601c6

    invoke-virtual {v1, v3}, Landroid/content/Context;->getColor(I)I

    move-result v3

    const v4, 0x7f040381

    invoke-static {v4, v3, v1}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result v3

    iput v3, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mStartColor:I

    const v4, 0x7f060273

    invoke-virtual {v1, v4}, Landroid/content/Context;->getColor(I)I

    move-result v4

    const v5, 0x7f0403db

    invoke-static {v5, v4, v1}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result v4

    iput v4, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mEndColor:I

    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    iput-object v5, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mPathCheckedOuter:Landroid/graphics/Path;

    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    iput-object v6, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mPathCheckedInner:Landroid/graphics/Path;

    const/4 v7, 0x0

    new-array v8, v7, [F

    invoke-static {v8}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v8

    iput-object v8, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mValueAnimator:Landroid/animation/ValueAnimator;

    sget-object v8, Landroidx/core/app/ActivityCompat;->sLock:Ljava/lang/Object;

    const v8, 0x7f0801fd

    invoke-static {v1, v8}, Landroidx/core/content/ContextCompat$Api21Impl;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    const/high16 v9, 0x40000000    # 2.0f

    const-string v10, "OSRadioButton"

    if-nez v8, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-virtual {v8, v3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    invoke-static {v8}, Loneid/c;->drawable2Bitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v8

    iput-object v8, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mNormalBitmap:Landroid/graphics/Bitmap;

    sget v8, Lcom/transsion/widgetslib/view/OSRadioButton;->$r8$clinit:I

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v11, "setBitmap, width--height: "

    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v11, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mNormalBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, "--"

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mNormalBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v10, v8}, Loneid/c;->v(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v8, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mNormalBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    iget-object v11, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mNormalBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    int-to-float v12, v8

    div-float/2addr v12, v9

    int-to-float v13, v11

    div-float/2addr v13, v9

    invoke-static {v12, v13}, Ljava/lang/Math;->min(FF)F

    move-result v14

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    const/4 v15, 0x1

    const/high16 v9, 0x40400000    # 3.0f

    invoke-static {v15, v9, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    sub-float/2addr v14, v1

    iput v14, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterStartRadius:F

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v11, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mCheckedBitmap:Landroid/graphics/Bitmap;

    new-instance v1, Landroid/graphics/Canvas;

    iget-object v8, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mCheckedBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v1, v8}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v2}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v2, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterStartRadius:F

    invoke-virtual {v1, v12, v13, v2, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v1, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterStartRadius:F

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v2, v1

    iput v2, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerMaxRadius:F

    const v2, 0x3ee66666    # 0.45f

    mul-float/2addr v2, v1

    iput v2, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerMinRadius:F

    const v2, 0x3f0ccccd    # 0.55f

    mul-float/2addr v1, v2

    iput v1, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerEndRadius:F

    :goto_0
    iput-boolean v7, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mChecked:Z

    iput v3, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mStrokeColor:I

    iget v1, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterStartRadius:F

    iput v1, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterRadius:F

    const/4 v1, 0x0

    iput v1, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerRadius:F

    sget v2, Lcom/transsion/widgetslib/view/OSRadioButton;->$r8$clinit:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v7, "setChecked, mStrokeColor-mStartColor-mEndColor: ("

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mStrokeColor:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ")-("

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "), checked: false, this: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Loneid/c;->v(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setChecked, mOuterRadius-mStartRadius-mEndRadius: ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterRadius:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, ")-(0.1)-("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterStartRadius:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Loneid/c;->v(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setChecked, mInnerRadius-mStartRadius-mEndRadius: ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerRadius:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterStartRadius:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, ")-(0)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Loneid/c;->v(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V

    iget v2, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterRadius:F

    sget-object v3, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v5, v1, v1, v2, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    invoke-virtual {v6}, Landroid/graphics/Path;->reset()V

    iget v0, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerRadius:F

    sget-object v2, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v6, v1, v1, v0, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    return-void
.end method


# virtual methods
.method public final draw(Landroid/graphics/Canvas;)V
    .locals 6

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget-object v1, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mNormalBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mCheckedBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v1, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mRectF:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    invoke-virtual {v1, v2, v4, v5, v0}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mStrokeColor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mNormalBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3, v1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/16 v0, 0x1f

    invoke-virtual {p1, v1, v3, v0}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;I)I

    move-result v0

    iget-object v2, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mPathCheckedOuter:Landroid/graphics/Path;

    sget-object v4, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {p1, v2, v4}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;Landroid/graphics/Region$Op;)Z

    iget-object v2, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mCheckedBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v2, v3, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object p0, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mPathCheckedInner:Landroid/graphics/Path;

    invoke-virtual {p1, p0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    const/4 p0, -0x1

    invoke-virtual {p1, p0}, Landroid/graphics/Canvas;->drawColor(I)V

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mNormalBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0701a4

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    :goto_0
    return p0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mNormalBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0701a4

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    :goto_0
    return p0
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

.method public final start(Lcom/transsion/widgetslib/drawable/ReversibleDrawable;)V
    .locals 36

    move-object/from16 v8, p0

    move-object/from16 v0, p1

    instance-of v1, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;

    if-eqz v1, :cond_11

    invoke-interface/range {p1 .. p1}, Lcom/transsion/widgetslib/drawable/ReversibleDrawable;->stop()V

    check-cast v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;

    iget v1, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mStrokeColor:I

    iget v2, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterRadius:F

    iget v3, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerRadius:F

    iget v0, v0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mExecFraction:F

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->centerX()I

    move-result v5

    invoke-virtual {v4}, Landroid/graphics/Rect;->centerY()I

    move-result v6

    sget v7, Lcom/transsion/widgetslib/view/OSRadioButton;->$r8$clinit:I

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "startAnim, centerX: "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", centerY: "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", bounds: "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", mChecked: "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mChecked:Z

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", execFraction: "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, ", this:"

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "OSRadioButton"

    invoke-static {v5, v4}, Loneid/c;->v(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v4

    invoke-static {v1}, Landroid/graphics/Color;->green(I)I

    move-result v6

    invoke-static {v1}, Landroid/graphics/Color;->blue(I)I

    move-result v7

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    const/4 v10, 0x0

    invoke-static {v10, v10}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v11

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v12, v12}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v13

    iget-boolean v14, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mChecked:Z

    iget-object v15, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mPathCheckedOuter:Landroid/graphics/Path;

    const-string v12, "-"

    const-string v10, "), startOuterRadius-endOuterRadius: ("

    move-object/from16 v22, v13

    const-string v13, ")-("

    move-object/from16 v23, v11

    const-string v11, ", startStrokeColor-endStrokeColor: ("

    move-object/from16 v24, v5

    const-string v5, "pvh_stroke_color"

    move-object/from16 v25, v12

    const-string v12, "pvh_outer_radius"

    move-object/from16 v26, v10

    const-string v10, "pvh_inner_radius"

    const v27, 0x3e4ccccd    # 0.2f

    if-eqz v14, :cond_8

    iget v14, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mEndColor:I

    invoke-static {v14}, Landroid/graphics/Color;->red(I)I

    move-result v22

    sub-int v22, v22, v4

    invoke-static {v14}, Landroid/graphics/Color;->green(I)I

    move-result v23

    sub-int v23, v23, v6

    invoke-static {v14}, Landroid/graphics/Color;->blue(I)I

    move-result v28

    sub-int v28, v28, v7

    const v29, 0x3e6eeeef

    cmpl-float v30, v0, v29

    if-lez v30, :cond_0

    const/16 v30, 0x2

    goto :goto_0

    :cond_0
    const/16 v30, 0x1

    :goto_0
    const v31, 0x3eddddde

    cmpl-float v31, v0, v31

    if-lez v31, :cond_1

    add-int/lit8 v30, v30, 0x1

    :cond_1
    const v31, 0x3f222222

    cmpl-float v31, v0, v31

    if-lez v31, :cond_2

    add-int/lit8 v30, v30, 0x1

    :cond_2
    const v31, 0x3f555555

    cmpl-float v31, v0, v31

    if-lez v31, :cond_3

    add-int/lit8 v30, v30, 0x1

    :cond_3
    move/from16 v31, v7

    move/from16 v7, v30

    invoke-virtual {v15}, Landroid/graphics/Path;->reset()V

    move/from16 v30, v6

    iget v6, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterStartRadius:F

    move/from16 v32, v4

    sget-object v4, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    move/from16 v33, v14

    const/4 v14, 0x0

    invoke-virtual {v15, v14, v14, v6, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    iget-object v4, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mPathCheckedInner:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    const/4 v4, 0x1

    const/4 v6, 0x2

    if-ne v7, v4, :cond_4

    new-array v5, v6, [Landroid/animation/Keyframe;

    invoke-static {v14, v3}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v6

    const/4 v15, 0x0

    aput-object v6, v5, v15

    iget v6, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerEndRadius:F

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v12, v6}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v6

    aput-object v6, v5, v4

    invoke-static {v10, v5}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    goto :goto_1

    :cond_4
    const/4 v15, 0x0

    if-ne v7, v6, :cond_5

    sub-float v5, v0, v29

    div-float/2addr v5, v0

    const/4 v12, 0x3

    new-array v6, v12, [Landroid/animation/Keyframe;

    invoke-static {v14, v3}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v14

    aput-object v14, v6, v15

    iget v14, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerMinRadius:F

    invoke-static {v5, v14}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v5

    aput-object v5, v6, v4

    iget v4, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerEndRadius:F

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v6, v5

    invoke-static {v10, v6}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    goto :goto_1

    :cond_5
    const/4 v4, 0x3

    if-ne v7, v4, :cond_6

    sub-float v4, v0, v29

    sub-float v4, v4, v27

    div-float/2addr v4, v0

    div-float v27, v27, v0

    add-float v5, v27, v4

    const/4 v6, 0x4

    new-array v6, v6, [Landroid/animation/Keyframe;

    const/4 v12, 0x0

    invoke-static {v12, v3}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v12

    const/4 v14, 0x0

    aput-object v12, v6, v14

    iget v12, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerMaxRadius:F

    invoke-static {v4, v12}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const/4 v12, 0x1

    aput-object v4, v6, v12

    iget v4, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerMinRadius:F

    invoke-static {v5, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v6, v5

    iget v4, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerEndRadius:F

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const/4 v5, 0x3

    aput-object v4, v6, v5

    invoke-static {v10, v6}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    move/from16 v29, v0

    move-object/from16 v34, v13

    goto/16 :goto_2

    :cond_6
    const/4 v4, 0x4

    if-ne v7, v4, :cond_7

    sub-float v4, v0, v29

    sub-float v4, v4, v27

    sub-float v4, v4, v27

    div-float/2addr v4, v0

    div-float v27, v27, v0

    add-float v5, v27, v4

    add-float v6, v27, v5

    const/4 v14, 0x3

    new-array v15, v14, [Landroid/animation/Keyframe;

    const/4 v14, 0x0

    invoke-static {v14, v2}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v21

    const/16 v19, 0x0

    aput-object v21, v15, v19

    const v14, 0x3dcccccd    # 0.1f

    invoke-static {v4, v14}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v17

    const/16 v20, 0x1

    aput-object v17, v15, v20

    move-object/from16 v34, v13

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v13, v14}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v14

    const/4 v13, 0x2

    aput-object v14, v15, v13

    invoke-static {v12, v15}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v12

    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v12, 0x5

    new-array v12, v12, [Landroid/animation/Keyframe;

    const/4 v14, 0x0

    invoke-static {v14, v3}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v14

    aput-object v14, v12, v19

    invoke-static {v4, v3}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    aput-object v4, v12, v20

    iget v4, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerMaxRadius:F

    invoke-static {v5, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    aput-object v4, v12, v13

    iget v4, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerMinRadius:F

    invoke-static {v6, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const/4 v5, 0x3

    aput-object v4, v12, v5

    iget v4, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerEndRadius:F

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const/4 v5, 0x4

    aput-object v4, v12, v5

    invoke-static {v10, v12}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    move/from16 v29, v0

    goto/16 :goto_2

    :cond_7
    move-object/from16 v34, v13

    sub-float v4, v0, v29

    sub-float v4, v4, v27

    sub-float v4, v4, v27

    sub-float v4, v4, v27

    div-float/2addr v4, v0

    div-float v27, v27, v0

    add-float v6, v27, v4

    add-float v13, v27, v6

    add-float v14, v27, v13

    move/from16 v29, v0

    const/4 v15, 0x3

    new-array v0, v15, [Landroid/animation/Keyframe;

    const/4 v15, 0x0

    invoke-static {v15, v15}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v21

    const/16 v19, 0x0

    aput-object v21, v0, v19

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v4, v15}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v27

    const/16 v20, 0x1

    aput-object v27, v0, v20

    invoke-static {v15, v15}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v27

    const/16 v18, 0x2

    aput-object v27, v0, v18

    invoke-static {v5, v0}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x4

    new-array v5, v0, [Landroid/animation/Keyframe;

    const/4 v0, 0x0

    invoke-static {v0, v2}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v21

    aput-object v21, v5, v19

    invoke-static {v4, v2}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    aput-object v4, v5, v20

    const v4, 0x3dcccccd    # 0.1f

    invoke-static {v6, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v17

    aput-object v17, v5, v18

    invoke-static {v15, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const/4 v15, 0x3

    aput-object v4, v5, v15

    invoke-static {v12, v5}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x5

    new-array v4, v4, [Landroid/animation/Keyframe;

    invoke-static {v0, v3}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v0

    aput-object v0, v4, v19

    invoke-static {v6, v3}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v0

    aput-object v0, v4, v20

    iget v0, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerMaxRadius:F

    invoke-static {v13, v0}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v0

    const/4 v5, 0x2

    aput-object v0, v4, v5

    iget v0, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerMinRadius:F

    invoke-static {v14, v0}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v0

    const/4 v5, 0x3

    aput-object v0, v4, v5

    iget v0, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerEndRadius:F

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v0}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v0

    const/4 v5, 0x4

    aput-object v0, v4, v5

    invoke-static {v10, v4}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    :goto_2
    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "checked anim, keyframeCount: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v4, v34

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v33

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v6, v26

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "-0.1), startInnerRadius-endInnerRadius: ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-object/from16 v7, v25

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerEndRadius:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v13, v24

    invoke-static {v13, v0}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    move/from16 v3, v22

    move/from16 v5, v23

    move/from16 v7, v28

    goto/16 :goto_5

    :cond_8
    move/from16 v29, v0

    move/from16 v32, v4

    move/from16 v30, v6

    move/from16 v31, v7

    move-object v4, v13

    move-object/from16 v13, v24

    move-object/from16 v7, v25

    move-object/from16 v6, v26

    iput v1, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mStrokeColor:I

    iget v0, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mStartColor:I

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v14

    sub-int v14, v14, v32

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v24

    sub-int v24, v24, v30

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v25

    sub-int v25, v25, v31

    const v26, 0x3e2aaaab

    cmpl-float v28, v29, v26

    if-lez v28, :cond_9

    invoke-virtual {v15}, Landroid/graphics/Path;->reset()V

    move/from16 v28, v14

    sget-object v14, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    move-object/from16 v17, v7

    move-object/from16 v33, v13

    const/4 v7, 0x0

    const v13, 0x3dcccccd    # 0.1f

    invoke-virtual {v15, v7, v7, v13, v14}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    const/4 v7, 0x2

    goto :goto_3

    :cond_9
    move-object/from16 v17, v7

    move-object/from16 v33, v13

    move/from16 v28, v14

    const/4 v7, 0x1

    :goto_3
    const v13, 0x3ebbbbbc

    cmpl-float v13, v29, v13

    if-lez v13, :cond_a

    add-int/lit8 v7, v7, 0x1

    :cond_a
    const v13, 0x3f111111

    cmpl-float v13, v29, v13

    if-lez v13, :cond_b

    add-int/lit8 v7, v7, 0x1

    :cond_b
    const v13, 0x3f444444

    cmpl-float v13, v29, v13

    if-lez v13, :cond_c

    add-int/lit8 v7, v7, 0x1

    :cond_c
    const/4 v13, 0x5

    if-ne v7, v13, :cond_d

    sub-float v14, v29, v26

    sub-float v14, v14, v27

    sub-float v14, v14, v27

    sub-float v14, v14, v27

    div-float v14, v14, v29

    div-float v27, v27, v29

    add-float v15, v27, v14

    move-object/from16 v16, v6

    add-float v6, v27, v15

    move/from16 v34, v0

    add-float v0, v27, v6

    new-array v13, v13, [Landroid/animation/Keyframe;

    move-object/from16 v35, v4

    const/4 v4, 0x0

    invoke-static {v4, v3}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v21

    const/16 v19, 0x0

    aput-object v21, v13, v19

    iget v4, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerMinRadius:F

    invoke-static {v14, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const/4 v14, 0x1

    aput-object v4, v13, v14

    iget v4, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerMaxRadius:F

    invoke-static {v15, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const/4 v14, 0x2

    aput-object v4, v13, v14

    const/4 v4, 0x0

    invoke-static {v6, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v14

    const/4 v15, 0x3

    aput-object v14, v13, v15

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v14, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v15

    const/4 v14, 0x4

    aput-object v15, v13, v14

    invoke-static {v10, v13}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v10, v14, [Landroid/animation/Keyframe;

    invoke-static {v4, v2}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v13

    const/4 v4, 0x0

    aput-object v13, v10, v4

    invoke-static {v6, v2}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const/4 v6, 0x1

    aput-object v4, v10, v6

    iget v4, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterStartRadius:F

    invoke-static {v0, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const/4 v6, 0x2

    aput-object v4, v10, v6

    iget v4, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterStartRadius:F

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v13, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const/4 v13, 0x3

    aput-object v4, v10, v13

    invoke-static {v12, v10}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v4, v13, [Landroid/animation/Keyframe;

    const/4 v10, 0x0

    aput-object v23, v4, v10

    const/4 v10, 0x0

    invoke-static {v0, v10}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v0

    const/4 v10, 0x1

    aput-object v0, v4, v10

    aput-object v22, v4, v6

    invoke-static {v5, v4}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    goto/16 :goto_4

    :cond_d
    move/from16 v34, v0

    move-object/from16 v35, v4

    move-object/from16 v16, v6

    const/4 v0, 0x4

    if-ne v7, v0, :cond_e

    sub-float v4, v29, v26

    sub-float v4, v4, v27

    sub-float v4, v4, v27

    div-float v4, v4, v29

    div-float v27, v27, v29

    add-float v6, v27, v4

    add-float v13, v27, v6

    new-array v14, v0, [Landroid/animation/Keyframe;

    const/4 v0, 0x0

    invoke-static {v0, v3}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v15

    const/16 v19, 0x0

    aput-object v15, v14, v19

    iget v15, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mInnerMaxRadius:F

    invoke-static {v4, v15}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const/4 v15, 0x1

    aput-object v4, v14, v15

    invoke-static {v6, v0}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const/16 v18, 0x2

    aput-object v4, v14, v18

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v0}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v20

    const/4 v4, 0x3

    aput-object v20, v14, v4

    invoke-static {v10, v14}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x4

    new-array v4, v4, [Landroid/animation/Keyframe;

    invoke-static {v0, v2}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v10

    const/4 v0, 0x0

    aput-object v10, v4, v0

    invoke-static {v6, v2}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v0

    aput-object v0, v4, v15

    iget v0, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterStartRadius:F

    invoke-static {v13, v0}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v0

    const/4 v6, 0x2

    aput-object v0, v4, v6

    iget v0, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterStartRadius:F

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v10, v0}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v0

    const/4 v14, 0x3

    aput-object v0, v4, v14

    invoke-static {v12, v4}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v0, v14, [Landroid/animation/Keyframe;

    const/4 v4, 0x0

    aput-object v23, v0, v4

    const/4 v4, 0x0

    invoke-static {v13, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const/4 v10, 0x1

    aput-object v4, v0, v10

    aput-object v22, v0, v6

    invoke-static {v5, v0}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    goto/16 :goto_4

    :cond_e
    const/4 v14, 0x3

    if-ne v7, v14, :cond_f

    sub-float v0, v29, v26

    sub-float v0, v0, v27

    div-float v0, v0, v29

    div-float v27, v27, v29

    add-float v4, v27, v0

    new-array v6, v14, [Landroid/animation/Keyframe;

    const/4 v13, 0x0

    invoke-static {v13, v3}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v14

    const/4 v15, 0x0

    aput-object v14, v6, v15

    invoke-static {v0, v13}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v14

    const/16 v20, 0x1

    aput-object v14, v6, v20

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v14, v13}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v19

    const/4 v14, 0x2

    aput-object v19, v6, v14

    invoke-static {v10, v6}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v6, 0x4

    new-array v6, v6, [Landroid/animation/Keyframe;

    invoke-static {v13, v2}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v10

    aput-object v10, v6, v15

    invoke-static {v0, v2}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v0

    aput-object v0, v6, v20

    iget v0, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterStartRadius:F

    invoke-static {v4, v0}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v0

    aput-object v0, v6, v14

    iget v0, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterStartRadius:F

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v10, v0}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v0

    const/4 v10, 0x3

    aput-object v0, v6, v10

    invoke-static {v12, v6}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v0, v10, [Landroid/animation/Keyframe;

    const/4 v6, 0x0

    aput-object v23, v0, v6

    const/4 v13, 0x0

    invoke-static {v4, v13}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const/4 v12, 0x1

    aput-object v4, v0, v12

    aput-object v22, v0, v14

    invoke-static {v5, v0}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    goto :goto_4

    :cond_f
    move v10, v14

    const/4 v6, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x2

    if-ne v7, v14, :cond_10

    sub-float v0, v29, v26

    div-float v0, v0, v29

    new-array v4, v10, [Landroid/animation/Keyframe;

    invoke-static {v13, v2}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v15

    aput-object v15, v4, v6

    iget v13, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterStartRadius:F

    invoke-static {v0, v13}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v13

    const/4 v15, 0x1

    aput-object v13, v4, v15

    iget v13, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterStartRadius:F

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v15, v13}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v13

    aput-object v13, v4, v14

    invoke-static {v12, v4}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v4, v10, [Landroid/animation/Keyframe;

    aput-object v23, v4, v6

    const/4 v10, 0x0

    invoke-static {v0, v10}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v0

    const/4 v10, 0x1

    aput-object v0, v4, v10

    aput-object v22, v4, v14

    invoke-static {v5, v4}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    goto :goto_4

    :cond_10
    const/4 v10, 0x1

    new-array v0, v14, [Landroid/animation/Keyframe;

    aput-object v23, v0, v6

    aput-object v22, v0, v10

    invoke-static {v5, v0}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    :goto_4
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "unchecked anim, keyframeCount: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v1, v35

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v34

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mOuterStartRadius:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "), startInnerRadius-endInnerRadius: ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "-0)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, v33

    invoke-static {v1, v0}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    move/from16 v5, v24

    move/from16 v7, v25

    move/from16 v3, v28

    :goto_5
    const/4 v0, 0x0

    new-array v0, v0, [Landroid/animation/PropertyValuesHolder;

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/animation/PropertyValuesHolder;

    iget-object v9, v8, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v9, v0}, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V

    const/high16 v0, 0x43960000    # 300.0f

    mul-float v0, v0, v29

    float-to-long v0, v0

    invoke-virtual {v9, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v10, Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;

    move-object v0, v10

    move-object/from16 v1, p0

    move/from16 v2, v32

    move/from16 v4, v30

    move/from16 v6, v31

    invoke-direct/range {v0 .. v7}, Lcom/transsion/widgetslib/drawable/OSRadioDrawable$1;-><init>(Lcom/transsion/widgetslib/drawable/OSRadioDrawable;IIIIII)V

    invoke-virtual {v9, v10}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v0, Landroidx/transition/Transition$2;

    const/4 v1, 0x3

    invoke-direct {v0, v8, v1, v10}, Landroidx/transition/Transition$2;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v9, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v9}, Landroid/animation/ValueAnimator;->start()V

    :cond_11
    return-void
.end method

.method public final stop()V
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    return-void
.end method
