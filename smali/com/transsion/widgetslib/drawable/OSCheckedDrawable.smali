.class public final Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/widgetslib/drawable/ReversibleDrawable;


# instance fields
.field public mBitmapShader:Landroid/graphics/Bitmap;

.field public mChecked:Z

.field public mCheckedBg:Landroid/graphics/Bitmap;

.field public mCheckedFillColor:I

.field public final mContext:Landroid/content/Context;

.field public mCurrentAlpha:I

.field public mCurrentFrameScale:F

.field public mCurrentLeft:I

.field public mCurrentRadius:F

.field public mCurrentScale:F

.field public mCurrentTop:I

.field public final mDeltaPathPointStartLength:F

.field public final mDeltaTickLength:F

.field public mDrawableAlpha:I

.field public mExecFraction:F

.field public mExtractAlphaCheckedBg:Landroid/graphics/Bitmap;

.field public mExtractAlphaNormalBitmap:Landroid/graphics/Bitmap;

.field public mIsShowBorderShadow:Z

.field public final mIsSmallScreen:Z

.field public final mMeasurePathFullTick:Landroid/graphics/PathMeasure;

.field public final mMeasurePathPointStart:Landroid/graphics/PathMeasure;

.field public mNormalBitmap:Landroid/graphics/Bitmap;

.field public final mPadding:F

.field public final mPaddingRadius:F

.field public final mPaint:Landroid/graphics/Paint;

.field public final mPaintTick:Landroid/graphics/Paint;

.field public final mPathBorder:Landroid/graphics/Path;

.field public mPathPointStartLength:F

.field public final mPathTick:Landroid/graphics/Path;

.field public final mPointEnd:[F

.field public final mPointStart:[F

.field public final mRadius:F

.field public final mRectF:Landroid/graphics/RectF;

.field public final mRectFrame:Landroid/graphics/RectF;

.field public final mTanPointEnd:[F

.field public final mTanPointStart:[F

.field public mTickColor:I

.field public mTickLength:F

.field public mUncheckedBorderAlpha:I

.field public mUncheckedBorderColor:I

.field public mUncheckedFillAlpha:I

.field public mUncheckedFillColor:I

.field public final mValueAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/4 v2, 0x2

    new-array v3, v2, [F

    iput-object v3, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPointStart:[F

    new-array v3, v2, [F

    iput-object v3, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mTanPointStart:[F

    new-array v3, v2, [F

    iput-object v3, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPointEnd:[F

    new-array v2, v2, [F

    iput-object v2, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mTanPointEnd:[F

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mExecFraction:F

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    iput-object v3, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mRectF:Landroid/graphics/RectF;

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    iput-object v3, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mRectFrame:Landroid/graphics/RectF;

    const/4 v3, -0x1

    iput v3, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mDrawableAlpha:I

    new-instance v4, Landroid/graphics/Paint;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPaint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    iput v4, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mUncheckedFillColor:I

    invoke-static {v4}, Landroid/graphics/Color;->alpha(I)I

    move-result v6

    iput v6, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mUncheckedFillAlpha:I

    iput v3, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mTickColor:I

    iput-object v1, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mContext:Landroid/content/Context;

    invoke-static/range {p1 .. p1}, Lcom/transsion/widgetslib/util/Utils;->isSecondHome(Landroid/content/Context;)Z

    move-result v6

    iput-boolean v6, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mIsSmallScreen:Z

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    new-instance v7, Landroid/graphics/Paint;

    const/4 v8, 0x3

    invoke-direct {v7, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPaintTick:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v8, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    sget-object v8, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    const/high16 v8, 0x40000000    # 2.0f

    invoke-static {v5, v8, v6}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v9

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v9, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mTickColor:I

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setColor(I)V

    new-array v7, v4, [F

    invoke-static {v7}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v7

    iput-object v7, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v7, Landroid/graphics/Path;

    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    iput-object v7, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPathBorder:Landroid/graphics/Path;

    new-instance v7, Landroid/graphics/Path;

    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    iput-object v7, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPathTick:Landroid/graphics/Path;

    new-instance v7, Landroid/graphics/PathMeasure;

    invoke-direct {v7}, Landroid/graphics/PathMeasure;-><init>()V

    iput-object v7, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mMeasurePathFullTick:Landroid/graphics/PathMeasure;

    new-instance v9, Landroid/graphics/Path;

    invoke-direct {v9}, Landroid/graphics/Path;-><init>()V

    new-instance v10, Landroid/graphics/PathMeasure;

    invoke-direct {v10}, Landroid/graphics/PathMeasure;-><init>()V

    iput-object v10, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mMeasurePathPointStart:Landroid/graphics/PathMeasure;

    const/high16 v11, 0x40800000    # 4.0f

    invoke-static {v5, v11, v6}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v11

    iput v11, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mRadius:F

    const v11, 0x7f0601d6

    invoke-virtual {v1, v11}, Landroid/content/Context;->getColor(I)I

    move-result v11

    iput v11, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mUncheckedBorderColor:I

    invoke-static {v11}, Landroid/graphics/Color;->alpha(I)I

    move-result v11

    iput v11, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mUncheckedBorderAlpha:I

    const v11, 0x7f060273

    invoke-virtual {v1, v11}, Landroid/content/Context;->getColor(I)I

    move-result v11

    const v12, 0x7f0403db

    invoke-static {v12, v11, v1}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result v11

    iput v11, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCheckedFillColor:I

    const/high16 v11, 0x40400000    # 3.0f

    invoke-static {v5, v11, v6}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v11

    iput v11, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPadding:F

    const v12, 0x4089999a    # 4.3f

    invoke-static {v5, v12, v6}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v12

    iput v12, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPaddingRadius:F

    sget-object v13, Landroidx/core/app/ActivityCompat;->sLock:Ljava/lang/Object;

    const v13, 0x7f080168

    invoke-static {v1, v13}, Landroidx/core/content/ContextCompat$Api21Impl;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    if-nez v13, :cond_0

    const/4 v2, 0x0

    goto/16 :goto_0

    :cond_0
    invoke-static {v13}, Loneid/c;->drawable2Bitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v13

    iput-object v13, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mNormalBitmap:Landroid/graphics/Bitmap;

    const v13, 0x7f080163

    invoke-static {v1, v13}, Landroidx/core/content/ContextCompat$Api21Impl;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-static {v13}, Loneid/c;->drawable2Bitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v13

    iput-object v13, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCheckedBg:Landroid/graphics/Bitmap;

    const v13, 0x7f080167

    invoke-static {v1, v13}, Landroidx/core/content/ContextCompat$Api21Impl;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-static {v1}, Loneid/c;->drawable2Bitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->getIntrinsicWidth()I

    move-result v13

    int-to-float v13, v13

    const v14, 0x400ccccd    # 2.2f

    mul-float/2addr v11, v14

    sub-float/2addr v13, v11

    float-to-int v13, v13

    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->getIntrinsicHeight()I

    move-result v14

    int-to-float v14, v14

    sub-float/2addr v14, v11

    float-to-int v11, v14

    sget-object v14, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v13, v11, v14}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v14

    new-instance v15, Landroid/graphics/Canvas;

    invoke-direct {v15, v14}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v3, 0x0

    const/16 v17, 0x0

    int-to-float v13, v13

    int-to-float v11, v11

    move/from16 v18, v13

    move-object v13, v15

    move-object v15, v14

    move v14, v3

    move-object v3, v15

    const/4 v2, 0x0

    move/from16 v15, v17

    move/from16 v16, v18

    move/from16 v17, v11

    move/from16 v18, v12

    move/from16 v19, v12

    move-object/from16 v20, v4

    invoke-virtual/range {v13 .. v20}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->getIntrinsicWidth()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->getIntrinsicHeight()I

    move-result v11

    sget-object v12, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v11, v12}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    iput-object v4, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mBitmapShader:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/Canvas;

    iget-object v11, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mBitmapShader:Landroid/graphics/Bitmap;

    invoke-direct {v4, v11}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v11, Landroid/graphics/Paint;

    invoke-direct {v11, v5}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v4, v1, v2, v2, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v12, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v12}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v11, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    iget-object v1, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mBitmapShader:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    sub-int/2addr v1, v12

    int-to-float v1, v1

    div-float/2addr v1, v8

    iget-object v12, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mBitmapShader:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    sub-int/2addr v12, v13

    int-to-float v12, v12

    div-float/2addr v12, v8

    invoke-virtual {v4, v3, v1, v12, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    const/4 v1, 0x0

    invoke-virtual {v11, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    :goto_0
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v5, v3, v6}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    const v4, 0x40151eb8    # 2.33f

    invoke-static {v5, v4, v6}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v8

    neg-float v3, v3

    neg-float v8, v8

    invoke-virtual {v1, v3, v8}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v5, v3, v6}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v8

    neg-float v3, v8

    const v8, 0x402ae148    # 2.67f

    invoke-static {v5, v8, v6}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v8

    invoke-virtual {v1, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    const v3, 0x40b570a4    # 5.67f

    invoke-static {v5, v3, v6}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    const v8, 0x409570a4    # 4.67f

    invoke-static {v5, v8, v6}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v8

    neg-float v8, v8

    invoke-virtual {v1, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    const/4 v3, 0x0

    invoke-virtual {v7, v1, v3}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    invoke-static {v5, v4, v6}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mDeltaTickLength:F

    invoke-virtual {v9}, Landroid/graphics/Path;->reset()V

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v5, v4, v6}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v4

    add-float/2addr v4, v1

    invoke-virtual {v7, v2, v4, v9, v5}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v5, v1, v6}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mDeltaPathPointStartLength:F

    invoke-virtual {v10, v9, v3}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    move/from16 v1, p2

    invoke-virtual {v0, v1}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->setChecked(Z)V

    return-void
.end method


# virtual methods
.method public final draw(Landroid/graphics/Canvas;)V
    .locals 14

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget-object v1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mNormalBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCheckedBg:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_8

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    iget-boolean v1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mIsSmallScreen:Z

    if-eqz v1, :cond_1

    const v1, 0x3f9c6d3a

    invoke-virtual {p1, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    :cond_1
    iget-object v1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mRectFrame:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentFrameScale:F

    mul-float/2addr v2, v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    iget v5, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentFrameScale:F

    mul-float/2addr v4, v5

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    iget v6, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentFrameScale:F

    mul-float/2addr v5, v6

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v3

    iget v7, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentFrameScale:F

    mul-float/2addr v6, v7

    invoke-virtual {v1, v2, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v2, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mRectF:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    iget v5, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentScale:F

    mul-float/2addr v4, v5

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v5

    neg-int v5, v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    iget v6, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentScale:F

    mul-float/2addr v5, v6

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v3

    iget v7, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentScale:F

    mul-float/2addr v6, v7

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    iget v3, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentScale:F

    mul-float/2addr v0, v3

    invoke-virtual {v2, v4, v5, v6, v0}, Landroid/graphics/RectF;->set(FFFF)V

    iget-boolean v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mIsShowBorderShadow:Z

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mBitmapShader:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, v3, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_2
    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPaint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mUncheckedFillColor:I

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mDrawableAlpha:I

    const/16 v12, 0xff

    const/4 v13, -0x1

    iget v5, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mUncheckedFillAlpha:I

    if-eq v4, v13, :cond_3

    mul-int/2addr v5, v4

    div-int/2addr v5, v12

    :cond_3
    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    iget v4, v1, Landroid/graphics/RectF;->left:F

    iget v5, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPadding:F

    add-float v6, v4, v5

    iget v4, v1, Landroid/graphics/RectF;->top:F

    add-float v7, v4, v5

    iget v4, v1, Landroid/graphics/RectF;->right:F

    sub-float v8, v4, v5

    iget v4, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v9, v4, v5

    iget v10, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPaddingRadius:F

    move-object v4, p1

    move v5, v6

    move v6, v7

    move v7, v8

    move v8, v9

    move v9, v10

    move-object v11, v0

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    iget v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mUncheckedBorderColor:I

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mDrawableAlpha:I

    iget v5, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mUncheckedBorderAlpha:I

    if-eq v4, v13, :cond_4

    mul-int/2addr v5, v4

    div-int/2addr v5, v12

    :cond_4
    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mExtractAlphaNormalBitmap:Landroid/graphics/Bitmap;

    if-nez v4, :cond_5

    iget-object v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mNormalBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object v4

    iput-object v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mExtractAlphaNormalBitmap:Landroid/graphics/Bitmap;

    :cond_5
    iget-object v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mExtractAlphaNormalBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v4, v3, v1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget v1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentAlpha:I

    const/16 v4, 0x1f

    invoke-virtual {p1, v2, v1, v4}, Landroid/graphics/Canvas;->saveLayerAlpha(Landroid/graphics/RectF;II)I

    move-result v1

    iget-object v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPathBorder:Landroid/graphics/Path;

    sget-object v5, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;Landroid/graphics/Region$Op;)Z

    iget v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCheckedFillColor:I

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mDrawableAlpha:I

    if-eq v4, v13, :cond_6

    move v12, v4

    :cond_6
    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mExtractAlphaCheckedBg:Landroid/graphics/Bitmap;

    if-nez v4, :cond_7

    iget-object v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCheckedBg:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object v4

    iput-object v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mExtractAlphaCheckedBg:Landroid/graphics/Bitmap;

    :cond_7
    iget-object v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mExtractAlphaCheckedBg:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v4, v3, v2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    iget v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentScale:F

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPaintTick:Landroid/graphics/Paint;

    iget v1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mTickColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object p0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPathTick:Landroid/graphics/Path;

    invoke-virtual {p1, p0, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_8
    :goto_0
    return-void
.end method

.method public final finalize()V
    .locals 2

    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mExtractAlphaNormalBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mExtractAlphaNormalBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    iput-object v1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mExtractAlphaNormalBitmap:Landroid/graphics/Bitmap;

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mExtractAlphaCheckedBg:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mExtractAlphaCheckedBg:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    iput-object v1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mExtractAlphaCheckedBg:Landroid/graphics/Bitmap;

    :cond_1
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mNormalBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0701a3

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

    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mNormalBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0701a3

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

    iput p1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mDrawableAlpha:I

    return-void
.end method

.method public final setChecked(Z)V
    .locals 10

    iput-boolean p1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mChecked:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->getIntrinsicWidth()I

    move-result v1

    neg-int v1, v1

    div-int/lit8 v1, v1, 0x2

    :goto_0
    iput v1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentLeft:I

    if-eqz p1, :cond_1

    move v1, v0

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->getIntrinsicHeight()I

    move-result v1

    neg-int v1, v1

    div-int/lit8 v1, v1, 0x2

    :goto_1
    iput v1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentTop:I

    if-eqz p1, :cond_2

    const/16 v0, 0xff

    :cond_2
    iput v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentAlpha:I

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    move v2, v0

    goto :goto_2

    :cond_3
    move v2, v1

    :goto_2
    iput v2, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentScale:F

    iput v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentFrameScale:F

    if-eqz p1, :cond_4

    move v0, v1

    goto :goto_3

    :cond_4
    iget v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mRadius:F

    :goto_3
    iput v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentRadius:F

    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPathBorder:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    if-nez p1, :cond_5

    iget-object v2, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPathBorder:Landroid/graphics/Path;

    iget v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentLeft:I

    int-to-float v3, v0

    iget v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentTop:I

    int-to-float v4, v4

    invoke-virtual {p0}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->getIntrinsicWidth()I

    move-result v5

    add-int/2addr v5, v0

    int-to-float v5, v5

    iget v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentTop:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->getIntrinsicHeight()I

    move-result v6

    add-int/2addr v6, v0

    int-to-float v6, v6

    iget v8, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentRadius:F

    sget-object v9, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    move v7, v8

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    :cond_5
    iget v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mDeltaTickLength:F

    iget-object v2, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mMeasurePathFullTick:Landroid/graphics/PathMeasure;

    if-eqz p1, :cond_6

    invoke-virtual {v2}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v3

    sub-float/2addr v3, v0

    goto :goto_4

    :cond_6
    move v3, v1

    :goto_4
    iput v3, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mTickLength:F

    iget-object v3, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPathTick:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    if-eqz p1, :cond_7

    iget v4, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mTickLength:F

    const/4 v5, 0x1

    invoke-virtual {v2, v0, v4, v3, v5}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    :cond_7
    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mMeasurePathPointStart:Landroid/graphics/PathMeasure;

    invoke-virtual {p1}, Landroid/graphics/PathMeasure;->getLength()F

    move-result p1

    iget v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mDeltaPathPointStartLength:F

    sub-float v1, p1, v0

    :cond_8
    iput v1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPathPointStartLength:F

    return-void
.end method

.method public setCheckedFillColor(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCheckedFillColor:I

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method

.method public setPictureMode(Z)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->setPictureMode(ZZ)V

    return-void
.end method

.method public final setPictureMode(ZZ)V
    .locals 2

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mContext:Landroid/content/Context;

    if-eqz p2, :cond_1

    if-eqz p1, :cond_0

    const p1, 0x7f060180

    invoke-virtual {v1, p1}, Landroid/content/Context;->getColor(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->setUncheckedBorderColor(I)V

    const p1, 0x7f060108

    invoke-virtual {v1, p1}, Landroid/content/Context;->getColor(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->setUncheckedFillColor(I)V

    goto :goto_1

    :cond_0
    const p1, 0x7f040381

    const p2, 0x7f0601c6

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    const p1, 0x7f06035e

    invoke-virtual {v1, p1}, Landroid/content/Context;->getColor(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->setUncheckedBorderColor(I)V

    const p1, 0x7f060128

    invoke-virtual {v1, p1}, Landroid/content/Context;->getColor(I)I

    move-result p1

    .line 2
    iput p1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mUncheckedFillColor:I

    const/16 p1, 0x80

    iput p1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mUncheckedFillAlpha:I

    goto :goto_1

    :cond_2
    const p1, 0x7f040386

    const p2, 0x7f0601e4

    .line 3
    :goto_0
    invoke-static {v1, p1, p2}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->setUncheckedBorderColor(I)V

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->setUncheckedFillColor(I)V

    :goto_1
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public setShowBorderShadow(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mIsShowBorderShadow:Z

    return-void
.end method

.method public setTickColor(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mTickColor:I

    return-void
.end method

.method public setUncheckedBorderColor(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mUncheckedBorderColor:I

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mUncheckedBorderAlpha:I

    return-void
.end method

.method public setUncheckedFillColor(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mUncheckedFillColor:I

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mUncheckedFillAlpha:I

    return-void
.end method

.method public final start(Lcom/transsion/widgetslib/drawable/ReversibleDrawable;)V
    .locals 22

    move-object/from16 v8, p0

    move-object/from16 v0, p1

    instance-of v1, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;

    if-eqz v1, :cond_1

    iget-object v9, v8, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v9}, Landroid/animation/ValueAnimator;->cancel()V

    check-cast v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;

    iget v2, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentLeft:I

    iget v4, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentTop:I

    iget v6, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mCurrentRadius:F

    iget v1, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mTickLength:F

    iget v3, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mPathPointStartLength:F

    iget v0, v0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mExecFraction:F

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    iget-object v7, v8, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mRectF:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v10

    neg-int v10, v10

    int-to-float v10, v10

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v10, v11

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v12

    neg-int v12, v12

    int-to-float v12, v12

    div-float/2addr v12, v11

    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v13

    int-to-float v13, v13

    div-float/2addr v13, v11

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v11

    invoke-virtual {v7, v10, v12, v13, v5}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    float-to-int v5, v5

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v10

    float-to-int v10, v10

    sget v11, Lcom/transsion/widgetslib/view/OSCheckBox;->$r8$clinit:I

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "startAnim, centerX: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ", centerY: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ", mRectF: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Landroid/graphics/RectF;->toShortString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ", mChecked: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v12, v8, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mChecked:Z

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, ", execFraction: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v12, ", this:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "OSCheckBox"

    invoke-static {v12, v11}, Loneid/c;->v(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v13, "startAnim, tickLength: "

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", startLength: "

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1}, Loneid/c;->v(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v1, v8, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mChecked:Z

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v11, 0x3

    const/4 v12, 0x2

    const-string v3, "pvh_frame_scale"

    const-string v15, "pvh_border_scale"

    if-eqz v1, :cond_0

    sub-int/2addr v5, v2

    sub-int/2addr v10, v4

    neg-float v1, v6

    new-array v7, v12, [Landroid/animation/PropertyValuesHolder;

    new-array v12, v11, [Landroid/animation/Keyframe;

    invoke-static {v13, v13}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v20

    aput-object v20, v12, v14

    const v11, 0x3eaa7efa    # 0.333f

    invoke-static {v11, v13}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v18

    const/16 v17, 0x1

    aput-object v18, v12, v17

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v11}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v16

    const/16 v19, 0x2

    aput-object v16, v12, v19

    invoke-static {v15, v12}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v12

    aput-object v12, v7, v14

    const/4 v12, 0x3

    new-array v12, v12, [Landroid/animation/Keyframe;

    invoke-static {v13, v11}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v13

    aput-object v13, v12, v14

    const v13, 0x3f99999a    # 1.2f

    const v14, 0x3eaa7efa    # 0.333f

    invoke-static {v14, v13}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v13

    aput-object v13, v12, v17

    invoke-static {v11, v11}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v11

    aput-object v11, v12, v19

    invoke-static {v3, v12}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v3

    aput-object v3, v7, v17

    invoke-virtual {v9, v7}, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V

    move v7, v1

    move v3, v5

    move v5, v10

    goto :goto_0

    :cond_0
    iget v1, v7, Landroid/graphics/RectF;->left:F

    int-to-float v5, v2

    sub-float/2addr v1, v5

    float-to-int v1, v1

    iget v5, v7, Landroid/graphics/RectF;->top:F

    int-to-float v7, v4

    sub-float/2addr v5, v7

    float-to-int v5, v5

    iget v7, v8, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mRadius:F

    sub-float/2addr v7, v6

    const/4 v10, 0x2

    new-array v11, v10, [Landroid/animation/PropertyValuesHolder;

    const/4 v12, 0x3

    new-array v10, v12, [Landroid/animation/Keyframe;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v13, v12}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v16

    aput-object v16, v10, v14

    const v12, 0x3eaa7efa    # 0.333f

    const v14, 0x3f99999a    # 1.2f

    invoke-static {v12, v14}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v21

    const/16 v17, 0x1

    aput-object v21, v10, v17

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v12, v13}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v18

    const/16 v19, 0x2

    aput-object v18, v10, v19

    invoke-static {v15, v10}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v10

    const/4 v15, 0x0

    aput-object v10, v11, v15

    const/4 v10, 0x3

    new-array v10, v10, [Landroid/animation/Keyframe;

    invoke-static {v13, v12}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v13

    aput-object v13, v10, v15

    const v13, 0x3eaa7efa    # 0.333f

    invoke-static {v13, v14}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v13

    aput-object v13, v10, v17

    invoke-static {v12, v12}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v12

    aput-object v12, v10, v19

    invoke-static {v3, v10}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v3

    aput-object v3, v11, v17

    invoke-virtual {v9, v11}, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V

    move v3, v1

    :goto_0
    const/high16 v1, 0x43960000    # 300.0f

    mul-float/2addr v0, v1

    float-to-long v0, v0

    invoke-virtual {v9, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v10, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;

    move-object v0, v10

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v7}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable$1;-><init>(Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;IIIIFF)V

    invoke-virtual {v9, v10}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v0, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;

    invoke-direct {v0}, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V

    invoke-virtual {v9, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v0, Landroidx/transition/Transition$2;

    const/4 v1, 0x2

    invoke-direct {v0, v8, v1, v10}, Landroidx/transition/Transition$2;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v9, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v9}, Landroid/animation/ValueAnimator;->start()V

    :cond_1
    return-void
.end method

.method public final stop()V
    .locals 2

    iget-object v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    iget-boolean v0, p0, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->mChecked:Z

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->setChecked(Z)V

    :cond_0
    return-void
.end method
