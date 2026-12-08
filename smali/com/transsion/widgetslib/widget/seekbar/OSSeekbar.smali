.class public Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;
.super Landroid/view/View;
.source "SourceFile"


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public isCenterXAnimation:Z

.field public isEnterActionMove:Z

.field public isNoThumb:Z

.field public isThumbOnDragging:Z

.field public isTouchMove:Z

.field public isTouchOnThumb:Z

.field public mCalculateVibrateProgress:I

.field public mCenterThumbHalfLen:F

.field public final mContext:Landroid/content/Context;

.field public mCurrentScaleFactor:F

.field public mCurrentSourceSecondTTrackWidth:F

.field public mCurrentSourceTrackWidth:F

.field public mCurrentThumbInHalfWidth:F

.field public mCurrentThumbInScal:F

.field public mCurrentThumbOutScal:F

.field public mDelta:F

.field public mDotsColor:I

.field public mDotsSelectedColor:I

.field public mDotsSelectedColorDisable:I

.field public mDotsSize:I

.field public mFromScaleFactor:F

.field public mFromThumbCenterX:F

.field public mFromThumbHalfLen:F

.field public mFromTrackWidth:F

.field public mFromUpEvent:Z

.field public mIsForceStopCalculate:Z

.field public mLeft:F

.field public mLeftIcon:Landroid/widget/ImageView;

.field public mMaxThumbInHalfWidth:F

.field public mMaxThumbInScal:F

.field public mMaxThumbStokeScal:F

.field public mOSSeekBarBuilder:Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;

.field public final mPaint:Landroid/graphics/Paint;

.field public mPreThumbCenterX:F

.field public mProgress:F

.field public mRight:F

.field public mRightIcon:Landroid/widget/ImageView;

.field public mSecondTrackColor:I

.field public mSecondTrackColorDisable:I

.field public mShowMiddlePoint:Z

.field public final mShowMiddlePointPercent:I

.field public mSourceSecondTTrackWidth:F

.field public mSourceThumbInHalfHeight:F

.field public mSourceThumbInHalfWidth:F

.field public mSourceTrackWidth:F

.field public mThumbCenterX:F

.field public final mThumbCenterXTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

.field public mThumbCenterY:F

.field public mThumbHalfWidth:F

.field public mThumbInScalAnimator:Landroid/animation/ValueAnimator;

.field public mThumbInsideColor:I

.field public mThumbInsideColorDisable:I

.field public mThumbInsideUnAbleColorHios:I

.field public mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

.field public mThumbOutColor:I

.field public mThumbOutColorDisable:I

.field public final mThumbPaint:Landroid/graphics/Paint;

.field public mThumbScalType:I

.field public mThumbStokeWidth:F

.field public mThumbWidthAnimator:Landroid/animation/ValueAnimator;

.field public final mThumbWidthTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

.field public mToThumbCenterX:F

.field public mToThumbHalfLen:F

.field public mTouchThumbX:F

.field public mTouchXDown:F

.field public mTouchXMove:F

.field public mTrackColor:I

.field public mTrackLength:F

.field public mTrackWidthMax:F

.field public mVibrateAble:Z

.field public final mVibrateRunnable:Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda1;

.field public max:F

.field public min:F

.field public offset:F

.field public onlyHiOSStyle:Z

.field public thumbDrawable:Landroid/graphics/drawable/Drawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 11

    const-string v0, "mContext"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mContext:Landroid/content/Context;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbInScal:F

    iput v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbOutScal:F

    iput v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentScaleFactor:F

    iput v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mFromScaleFactor:F

    new-instance v1, Lcom/transsion/widgetslib/anim/TrackAnimator;

    invoke-direct {v1}, Lcom/transsion/widgetslib/anim/TrackAnimator;-><init>()V

    iput-object v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbWidthTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    new-instance v1, Lcom/transsion/widgetslib/anim/TrackAnimator;

    invoke-direct {v1}, Lcom/transsion/widgetslib/anim/TrackAnimator;-><init>()V

    iput-object v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterXTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    new-instance v2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda1;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda1;-><init>(Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;I)V

    iput-object v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mVibrateRunnable:Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda1;

    iput-boolean v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mVibrateAble:Z

    const/16 v2, 0x32

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mShowMiddlePointPercent:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->getConfigBuilder()Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->build()V

    sget-object v2, Lcom/transsion/widgetslib/R$styleable;->OSSeekbar:[I

    invoke-virtual {p1, p2, v2, v0, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    const-string p2, "mContext.obtainStyledAtt\u2026Seekbar, defStyleAttr, 0)"

    invoke-static {p1, p2}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p2, 0x4

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->onlyHiOSStyle:Z

    const/high16 v2, 0x42c80000    # 100.0f

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->getConfigBuilder()Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;

    move-result-object p2

    iget-object v6, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->osWideSeekbarNew:Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;

    const/4 v7, 0x3

    if-eqz v6, :cond_0

    new-instance v8, Ljava/lang/ref/WeakReference;

    invoke-direct {v8, v6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v8, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->osSectionSeekbarWeakReference:Ljava/lang/ref/WeakReference;

    iput v5, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->min:F

    iput v2, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->max:F

    iput v5, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->progress:F

    new-instance v8, Landroid/view/ContextThemeWrapper;

    iget-object v6, v6, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mContext:Landroid/content/Context;

    const v9, 0x7f120108

    invoke-direct {v8, v6, v9}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-static {v7}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v6

    const v9, 0x7f040404

    invoke-static {v9, v6, v8}, Lcom/transsion/widgetslib/util/Utils;->getAttrDimen(IILandroid/content/Context;)I

    move-result v6

    iput v6, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->trackWidth:I

    invoke-static {v7}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v6

    const v9, 0x7f0403f4

    invoke-static {v9, v6, v8}, Lcom/transsion/widgetslib/util/Utils;->getAttrDimen(IILandroid/content/Context;)I

    move-result v6

    iput v6, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->secondTrackWidth:I

    invoke-static {v7}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v6

    const v9, 0x7f0403ff

    invoke-static {v9, v6, v8}, Lcom/transsion/widgetslib/util/Utils;->getAttrDimen(IILandroid/content/Context;)I

    move-result v6

    iput v6, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->trackWidthMax:I

    const v6, 0x7f0601e4

    invoke-virtual {v8, v6}, Landroid/content/Context;->getColor(I)I

    move-result v6

    const v9, 0x7f040386

    invoke-static {v9, v6, v8}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result v6

    iput v6, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->trackColor:I

    const v6, 0x7f060273

    invoke-virtual {v8, v6}, Landroid/content/Context;->getColor(I)I

    move-result v9

    const v10, 0x7f0403db

    invoke-static {v10, v9, v8}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result v9

    iput v9, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->secondTrackColor:I

    invoke-virtual {v8, v6}, Landroid/content/Context;->getColor(I)I

    move-result v6

    invoke-static {v10, v6, v8}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result v6

    iput v6, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbOutColor:I

    const v6, 0x7f060180

    invoke-virtual {v8, v6}, Landroid/content/Context;->getColor(I)I

    move-result v6

    const v9, 0x7f0403fa

    invoke-static {v9, v6, v8}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result v6

    iput v6, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInsideColor:I

    invoke-static {v4}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v6

    const v9, 0x7f040402

    invoke-static {v9, v6, v8}, Lcom/transsion/widgetslib/util/Utils;->getAttrDimen(IILandroid/content/Context;)I

    move-result v6

    iput v6, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInWidth:I

    const/16 v6, 0xe

    invoke-static {v6}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v6

    const v9, 0x7f040403

    invoke-static {v9, v6, v8}, Lcom/transsion/widgetslib/util/Utils;->getAttrDimen(IILandroid/content/Context;)I

    move-result v6

    iput v6, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbOutWidth:I

    const/16 v6, 0x14

    invoke-static {v6}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v6

    iput v6, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInMaxWidth:I

    const v6, 0x7f060203

    invoke-virtual {v8, v6}, Landroid/content/Context;->getColor(I)I

    move-result v6

    const v9, 0x7f040389

    invoke-static {v9, v6, v8}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result v6

    iput v6, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->secondTrackColorDisable:I

    iput v6, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbOutColorDisable:I

    const v6, 0x7f060221

    invoke-virtual {v8, v6}, Landroid/content/Context;->getColor(I)I

    move-result v6

    const v9, 0x7f040401

    invoke-static {v9, v6, v8}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result v6

    iput v6, p2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInsideColorDisable:I

    :cond_0
    invoke-virtual {p2}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->build()V

    invoke-virtual {p1, v7, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isNoThumb:Z

    :cond_1
    const/4 p2, 0x2

    invoke-virtual {p1, p2, v5}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->min:F

    invoke-virtual {p1, v3, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->max:F

    const/4 p2, 0x5

    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->min:F

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result p2

    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    invoke-virtual {p0, p2}, Landroid/view/View;->setEnabled(Z)V

    const/4 p2, 0x7

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->thumbDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_2

    iget p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTrackColor:I

    invoke-virtual {p1, v4, p2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->setTrackColor(I)V

    :cond_2
    const/4 p2, 0x6

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    if-eqz v2, :cond_3

    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSecondTrackColor:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->setSecondTrackColor(I)V

    :cond_3
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setDither(Z)V

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 p1, 0x3e800000    # 0.25f

    invoke-virtual {v1, p1}, Lcom/transsion/widgetslib/anim/TrackAnimator;->setMaxSpeedFractor(F)V

    invoke-virtual {v1, p1}, Lcom/transsion/widgetslib/anim/TrackAnimator;->setMinSpeedFractor(F)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->initConfigByPriority()V

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->getRotation()F

    move-result p1

    cmpg-float p1, p1, v5

    if-nez p1, :cond_4

    move v0, v3

    :cond_4
    if-eqz v0, :cond_5

    const/high16 p1, 0x43340000    # 180.0f

    invoke-virtual {p0, p1}, Landroid/view/View;->setRotation(F)V

    :cond_5
    return-void
.end method

.method private final getContentHeight()I
    .locals 4

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isHiOSStyle()Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    int-to-float v0, v1

    mul-float/2addr p0, v0

    float-to-int p0, p0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfHeight:F

    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mMaxThumbInScal:F

    mul-float/2addr v0, v2

    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbStokeWidth:F

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mMaxThumbStokeScal:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v0

    int-to-float v0, v1

    mul-float/2addr v2, v0

    float-to-int v0, v2

    int-to-double v0, v0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceTrackWidth:F

    float-to-double v2, p0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    double-to-int p0, v0

    :goto_0
    return p0
.end method

.method private final getDotColor()I
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mDotsSelectedColor:I

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mDotsSelectedColorDisable:I

    :goto_0
    return p0
.end method

.method private final getSecondTrackColor()I
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSecondTrackColor:I

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSecondTrackColorDisable:I

    :goto_0
    return p0
.end method

.method private final getThumbHalfSizeOnTouchDown()F
    .locals 2

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isHiOSStyle()Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfWidth:F

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfWidth:F

    iget v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mMaxThumbInScal:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbStokeWidth:F

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mMaxThumbStokeScal:F

    mul-float/2addr v1, p0

    add-float p0, v1, v0

    :goto_0
    return p0
.end method

.method private final getThumbInSideColor()I
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbInsideColor:I

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbInsideColorDisable:I

    :goto_0
    return p0
.end method

.method private final getThumbOutColor()I
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbOutColor:I

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbOutColorDisable:I

    :goto_0
    return p0
.end method


# virtual methods
.method public final calThumbCxWhenSeekStepSection(F)F
    .locals 2

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mLeft:F

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_0

    return v0

    :cond_0
    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mRight:F

    cmpl-float v0, p1, p0

    if-ltz v0, :cond_1

    move p1, p0

    :cond_1
    return p1
.end method

.method public final calculateProgress(F)F
    .locals 2

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbIntervalAnimationRun()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mIsForceStopCalculate:Z

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    return p0

    :cond_0
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mLeft:F

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mDelta:F

    mul-float/2addr p1, v0

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTrackLength:F

    div-float/2addr p1, v0

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->min:F

    add-float/2addr p1, v0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_1

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->max:F

    cmpl-float p0, p1, v0

    if-lez p0, :cond_2

    goto :goto_0

    :cond_2
    move v0, p1

    :goto_0
    return v0
.end method

.method public final createThumbInScalAnimator(FF)Landroid/animation/ValueAnimator;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p2

    const-wide/16 v0, 0xfa

    invoke-virtual {p2, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;

    const/4 v1, 0x0

    const/high16 v2, 0x3e800000    # 0.25f

    invoke-direct {v0, v2, v1}, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;-><init>(FF)V

    invoke-virtual {p2, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;I)V

    invoke-virtual {p2, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-object p2
.end method

.method public final createThumbIntervalAnimator()Landroid/animation/ValueAnimator;
    .locals 4

    const/4 v0, 0x3

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;

    const v2, 0x3e4ccccd    # 0.2f

    const v3, 0x3ecccccd    # 0.4f

    invoke-direct {v1, v3, v2}, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;-><init>(FF)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v1, Lcom/transsion/widgetslib/view/damping/HeaderHelper$5;

    const/4 v2, 0x5

    invoke-direct {v1, v2, p0}, Lcom/transsion/widgetslib/view/damping/HeaderHelper$5;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v1, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;-><init>(Landroid/view/View;I)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v0

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final createThumbIntervalAnimatorHios()Landroid/animation/ValueAnimator;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda0;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v1, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;-><init>(Landroid/view/View;I)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v0

    nop

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final generateIconView(I)Landroid/widget/ImageView;
    .locals 2

    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f0701e7

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p0

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, p0, p0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-object v0
.end method

.method public final getConfigBuilder()Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;
    .locals 1

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mOSSeekBarBuilder:Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;

    if-nez v0, :cond_0

    new-instance v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;

    invoke-direct {v0, p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;-><init>(Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;)V

    iput-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mOSSeekBarBuilder:Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;

    :cond_0
    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mOSSeekBarBuilder:Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;

    invoke-static {p0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    return-object p0
.end method

.method public final getLeftIcon()Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mLeftIcon:Landroid/widget/ImageView;

    return-object p0
.end method

.method public final getMax()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->max:F

    return p0
.end method

.method public final getMin()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->min:F

    return p0
.end method

.method public getOnProgressChangedListener()Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OnProgressChangedListener;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final getOnlyHiOSStyle()Z
    .locals 0

    iget-boolean p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->onlyHiOSStyle:Z

    return p0
.end method

.method public final getProgress()I
    .locals 1

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbIntervalAnimationRun()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mToThumbCenterX:F

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->calculateProgress(F)F

    move-result p0

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    :goto_0
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public final getProgressFloat()F
    .locals 1

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbIntervalAnimationRun()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mToThumbCenterX:F

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->calculateProgress(F)F

    move-result p0

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    :goto_0
    return p0
.end method

.method public final getRightIcon()Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mRightIcon:Landroid/widget/ImageView;

    return-object p0
.end method

.method public final getThumb()Landroid/graphics/drawable/Drawable;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->thumbDrawable:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public final getThumbDrawable()Landroid/graphics/drawable/Drawable;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->thumbDrawable:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public final initConfigByPriority()V
    .locals 3

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->min:F

    iget v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->max:F

    cmpg-float v0, v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->min:F

    const/high16 v0, 0x42c80000    # 100.0f

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->max:F

    :cond_1
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->min:F

    iget v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->max:F

    cmpl-float v2, v0, v1

    if-lez v2, :cond_2

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->max:F

    iput v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->min:F

    :cond_2
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    iget v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->min:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    iput v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    :cond_3
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->max:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_4

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    :cond_4
    sub-float/2addr v2, v1

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mDelta:F

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->setProgress(F)V

    return-void
.end method

.method public final isHiOSStyle()Z
    .locals 1

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->IS_HIOS:Z

    if-nez v0, :cond_1

    iget-boolean p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->onlyHiOSStyle:Z

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public final isThumbIntervalAnimationRun()Z
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    if-eqz p0, :cond_0

    invoke-static {p0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    const-string v1, "canvas"

    invoke-static {v9, v1}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isHiOSStyle()Z

    move-result v1

    const/high16 v7, 0x3f000000    # 0.5f

    const/4 v8, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x2

    if-eqz v1, :cond_a

    iget v12, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mLeft:F

    iget v13, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mRight:F

    iget v14, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterY:F

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbOnDragging:Z

    if-nez v1, :cond_3

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isCenterXAnimation:Z

    if-nez v1, :cond_3

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTrackLength:F

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mDelta:F

    div-float/2addr v1, v2

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->min:F

    invoke-static {v2, v3, v1, v12}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(FFFF)F

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isNoThumb:Z

    if-eqz v1, :cond_3

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->max:F

    cmpg-float v1, v2, v1

    if-nez v1, :cond_0

    move v1, v10

    goto :goto_0

    :cond_0
    move v1, v8

    :goto_0
    if-eqz v1, :cond_1

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    int-to-float v2, v11

    div-float/2addr v1, v2

    add-float/2addr v1, v13

    goto :goto_2

    :cond_1
    cmpg-float v1, v2, v3

    if-nez v1, :cond_2

    move v1, v10

    goto :goto_1

    :cond_2
    move v1, v8

    :goto_1
    if-eqz v1, :cond_3

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    int-to-float v2, v11

    div-float/2addr v1, v2

    sub-float v1, v12, v1

    :goto_2
    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    :cond_3
    iget-object v15, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mPaint:Landroid/graphics/Paint;

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTrackColor:I

    invoke-virtual {v15, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentSourceTrackWidth:F

    invoke-virtual {v15, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    sub-float v1, v12, v1

    invoke-virtual {v15}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    int-to-float v11, v11

    div-float/2addr v2, v11

    add-float/2addr v2, v1

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    add-float/2addr v1, v13

    invoke-virtual {v15}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v3

    div-float/2addr v3, v11

    sub-float/2addr v1, v3

    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->offset:F

    div-float/2addr v3, v11

    sub-float v4, v1, v3

    move-object/from16 v1, p1

    move v3, v14

    move v5, v14

    move-object v6, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget v6, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->getSecondTrackColor()I

    move-result v1

    invoke-virtual {v15, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentSourceSecondTTrackWidth:F

    invoke-virtual {v15, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    sub-float/2addr v12, v1

    invoke-virtual {v15}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    div-float/2addr v1, v11

    add-float v2, v1, v12

    move-object/from16 v1, p1

    move v4, v6

    move v12, v6

    move-object v6, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mShowMiddlePoint:Z

    if-eqz v1, :cond_7

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mLeft:F

    sub-float v1, v13, v1

    div-float/2addr v1, v11

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result v2

    if-eqz v2, :cond_4

    sub-float/2addr v13, v1

    goto :goto_3

    :cond_4
    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mLeft:F

    add-float v13, v2, v1

    :goto_3
    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_5

    move v8, v10

    :cond_5
    if-eqz v8, :cond_6

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mDotsColor:I

    goto :goto_4

    :cond_6
    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->getDotColor()I

    move-result v1

    :goto_4
    invoke-virtual {v15, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mDotsSize:I

    int-to-float v1, v1

    mul-float/2addr v1, v7

    invoke-virtual {v9, v13, v14, v1, v15}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_7
    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->thumbDrawable:Landroid/graphics/drawable/Drawable;

    const v2, 0x3dcccccd    # 0.1f

    const v3, 0x3f666666    # 0.9f

    if-eqz v1, :cond_8

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    iget v5, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentScaleFactor:F

    mul-float/2addr v2, v5

    add-float/2addr v2, v3

    mul-float/2addr v2, v4

    mul-float/2addr v2, v5

    float-to-int v2, v2

    int-to-float v2, v2

    sub-float v6, v12, v2

    float-to-int v3, v6

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterY:F

    sub-float v5, v4, v2

    float-to-int v5, v5

    add-float v6, v12, v2

    float-to-int v6, v6

    add-float/2addr v4, v2

    float-to-int v2, v4

    invoke-virtual {v1, v3, v5, v6, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v0, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->thumbDrawable:Landroid/graphics/drawable/Drawable;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, v9}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto/16 :goto_d

    :cond_8
    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->getThumbOutColor()I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v4, 0xff

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    iget v5, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbStokeWidth:F

    sub-float v5, v4, v5

    iget v6, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentScaleFactor:F

    const/4 v7, 0x0

    cmpl-float v7, v6, v7

    if-lez v7, :cond_9

    iget-boolean v7, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isNoThumb:Z

    if-nez v7, :cond_9

    iget v7, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterY:F

    mul-float/2addr v6, v2

    add-float/2addr v6, v3

    mul-float/2addr v6, v4

    invoke-virtual {v9, v12, v7, v6, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_9
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->getThumbInSideColor()I

    move-result v2

    ushr-int/lit8 v3, v2, 0x18

    int-to-float v3, v3

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentScaleFactor:F

    mul-float/2addr v3, v4

    float-to-int v3, v3

    shl-int/lit8 v3, v3, 0x18

    const v4, 0xffffff

    and-int/2addr v2, v4

    or-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-boolean v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isNoThumb:Z

    if-nez v2, :cond_17

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterY:F

    iget v0, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentScaleFactor:F

    mul-float/2addr v5, v0

    invoke-virtual {v9, v12, v2, v5, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_d

    :cond_a
    iget v12, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mLeft:F

    iget v13, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mRight:F

    iget v14, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterY:F

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbOnDragging:Z

    if-nez v1, :cond_b

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isCenterXAnimation:Z

    if-nez v1, :cond_b

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTrackLength:F

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mDelta:F

    div-float/2addr v1, v2

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->min:F

    invoke-static {v2, v3, v1, v12}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(FFFF)F

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    :cond_b
    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mPaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTrackColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mPaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceTrackWidth:F

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    sub-float v2, v12, v1

    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbStokeWidth:F

    add-float/2addr v2, v3

    add-float/2addr v1, v13

    sub-float v4, v1, v3

    iget-object v6, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v14

    move v5, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget v15, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mPaint:Landroid/graphics/Paint;

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->getSecondTrackColor()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mPaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceSecondTTrackWidth:F

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    sub-float/2addr v12, v1

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbStokeWidth:F

    add-float v2, v12, v1

    iget-object v6, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v4, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mShowMiddlePoint:Z

    if-eqz v1, :cond_10

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mLeft:F

    sub-float v1, v13, v1

    int-to-float v2, v11

    div-float/2addr v1, v2

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result v2

    if-eqz v2, :cond_c

    sub-float/2addr v13, v1

    goto :goto_5

    :cond_c
    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mLeft:F

    add-float v13, v2, v1

    :goto_5
    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_d

    move v1, v10

    goto :goto_6

    :cond_d
    move v1, v8

    :goto_6
    iget-object v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mPaint:Landroid/graphics/Paint;

    if-nez v1, :cond_f

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_7

    :cond_e
    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mDotsSelectedColor:I

    goto :goto_8

    :cond_f
    :goto_7
    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mDotsColor:I

    :goto_8
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mDotsSize:I

    int-to-float v1, v1

    mul-float/2addr v1, v7

    invoke-virtual {v9, v13, v14, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_10
    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbPaint:Landroid/graphics/Paint;

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->getThumbOutColor()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbIntervalAnimationRun()Z

    move-result v1

    if-nez v1, :cond_12

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbWidthTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    iget-boolean v1, v1, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAlive:Z

    if-eqz v1, :cond_11

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbWidthTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    const v2, 0x3d83126f    # 0.064f

    invoke-virtual {v1, v2}, Lcom/transsion/widgetslib/anim/TrackAnimator;->update(F)Z

    move-result v1

    or-int/2addr v8, v1

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbWidthTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    invoke-virtual {v1}, Lcom/transsion/widgetslib/anim/TrackAnimator;->getAnimatedValue()F

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbInHalfWidth:F

    :cond_11
    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterXTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    iget-boolean v1, v1, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAlive:Z

    if-eqz v1, :cond_12

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterXTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    const v2, 0x3e83126f    # 0.256f

    invoke-virtual {v1, v2}, Lcom/transsion/widgetslib/anim/TrackAnimator;->update(F)Z

    move-result v1

    or-int/2addr v8, v1

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterXTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    invoke-virtual {v1}, Lcom/transsion/widgetslib/anim/TrackAnimator;->getAnimatedValue()F

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    invoke-virtual {v0, v1}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->calculateProgress(F)F

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    :cond_12
    move v12, v8

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbInScal:F

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbInHalfWidth:F

    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterY:F

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfHeight:F

    mul-float/2addr v4, v1

    sub-float v13, v3, v4

    add-float v14, v4, v3

    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbScalType:I

    if-eqz v3, :cond_15

    if-eq v3, v10, :cond_14

    if-eq v3, v11, :cond_13

    goto :goto_9

    :cond_13
    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfWidth:F

    mul-float v4, v3, v1

    sub-float v4, v15, v4

    sub-float v3, v2, v3

    add-float/2addr v3, v2

    goto :goto_a

    :cond_14
    :goto_9
    mul-float/2addr v2, v1

    sub-float v3, v15, v2

    add-float/2addr v15, v2

    goto :goto_b

    :cond_15
    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfWidth:F

    sub-float v4, v2, v3

    add-float/2addr v4, v2

    mul-float/2addr v4, v1

    sub-float v4, v15, v4

    :goto_a
    mul-float/2addr v3, v1

    add-float/2addr v15, v3

    move v3, v4

    :goto_b
    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbStokeWidth:F

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbOutScal:F

    mul-float/2addr v2, v4

    float-to-double v3, v3

    float-to-double v5, v2

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    double-to-float v10, v3

    float-to-double v3, v15

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v2

    float-to-double v5, v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    double-to-float v11, v3

    sub-float v3, v10, v2

    float-to-double v3, v3

    const-wide/16 v5, 0x0

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    double-to-float v3, v3

    sub-float v4, v13, v2

    add-float v5, v11, v2

    float-to-double v5, v5

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v7

    int-to-double v7, v7

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    double-to-float v5, v5

    add-float v6, v14, v2

    iget v7, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfHeight:F

    mul-float v15, v7, v1

    add-float v7, v15, v2

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->thumbDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_16

    float-to-int v2, v3

    float-to-int v3, v4

    float-to-int v4, v5

    float-to-int v5, v6

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->thumbDrawable:Landroid/graphics/drawable/Drawable;

    invoke-static {v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1, v9}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    if-eqz v12, :cond_17

    goto :goto_c

    :cond_16
    iget-object v8, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbPaint:Landroid/graphics/Paint;

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->getThumbInSideColor()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v8, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v10

    move v3, v13

    move v4, v11

    move v5, v14

    move v6, v15

    move v7, v15

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    if-eqz v12, :cond_17

    :goto_c
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->invalidate()V

    :cond_17
    :goto_d
    return-void
.end method

.method public final onLayout(ZIIII)V
    .locals 0

    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    return-void
.end method

.method public final onMeasure(II)V
    .locals 4

    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    invoke-direct {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->getContentHeight()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    add-int/2addr v0, p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p2

    add-int/2addr p2, v0

    int-to-double v0, p2

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isHiOSStyle()Z

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz p2, :cond_0

    const/16 p2, 0x1e

    goto :goto_0

    :cond_0
    const/16 p2, 0x14

    :goto_0
    invoke-static {v2, p2}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result p2

    int-to-double v2, p2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    double-to-int p2, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "height = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OSSeekbar"

    invoke-static {v1, v0}, Loneid/c;->v(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0xb4

    invoke-static {v0}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v0

    invoke-static {v0, p1}, Landroid/view/View;->resolveSize(II)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfWidth:F

    iget p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbStokeWidth:F

    add-float/2addr p1, p2

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    invoke-virtual {p0}, Landroid/view/View;->getPaddingStart()I

    move-result p1

    int-to-float p1, p1

    iget p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    add-float/2addr p1, p2

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mLeft:F

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingEnd()I

    move-result p2

    sub-int/2addr p1, p2

    int-to-float p1, p1

    iget p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    sub-float/2addr p1, p2

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mRight:F

    iget p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mLeft:F

    sub-float/2addr p1, p2

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTrackLength:F

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x3f000000    # 0.5f

    mul-float/2addr p1, p2

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterY:F

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    const/4 p2, 0x2

    int-to-float p2, p2

    mul-float/2addr p1, p2

    iget p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTrackWidthMax:F

    sub-float/2addr p1, p2

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->offset:F

    return-void
.end method

.method public final onProgressVibrate(F)V
    .locals 4

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mShowMiddlePoint:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->calculateProgress(F)F

    move-result p1

    float-to-int p1, p1

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mShowMiddlePointPercent:I

    if-ne p1, v0, :cond_3

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCalculateVibrateProgress:I

    if-eq p1, v0, :cond_3

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mVibrateAble:Z

    if-nez v0, :cond_1

    const/4 v0, 0x0

    const-string v1, "vibrate Able is false"

    invoke-static {v0, v1}, Loneid/c;->v(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->IS_4D_VIBRATE_OPT_SUPPORT:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->IS_AFTER_1610:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mVibrateRunnable:Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda1;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onProgressVibrate: vibrate calculateProgress = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OSSeekbar"

    invoke-static {v1, v0}, Loneid/c;->v(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCalculateVibrateProgress:I

    return-void
.end method

.method public final onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    const-string v0, "state"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Landroid/os/Bundle;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/os/Bundle;

    const-string v0, "progress"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    const-string v0, "save_instance"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->setProgress(F)V

    return-void

    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void
.end method

.method public final onSaveInstanceState()Landroid/os/Parcelable;
    .locals 3

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "save_instance"

    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v1, "progress"

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    return-object v0
.end method

.method public final onSizeChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    new-instance p1, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda1;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda1;-><init>(Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 13

    const-string v0, "event"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_28

    const/4 v3, 0x2

    const/high16 v4, 0x3f800000    # 1.0f

    if-eq v0, v1, :cond_18

    if-eq v0, v3, :cond_0

    const/4 v5, 0x3

    if-eq v0, v5, :cond_18

    goto/16 :goto_10

    :cond_0
    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mIsForceStopCalculate:Z

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbOnDragging:Z

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isHiOSStyle()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbOnDragging:Z

    if-eqz v0, :cond_17

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->calThumbCxWhenSeekStepSection(F)F

    move-result p1

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTouchXDown:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTouchXMove:F

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mPreThumbCenterX:F

    cmpg-float v3, p1, v3

    if-nez v3, :cond_1

    move v2, v1

    :cond_1
    if-nez v2, :cond_17

    invoke-static {v1}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v2

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_2

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isTouchMove:Z

    if-eqz v0, :cond_17

    :cond_2
    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isTouchMove:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isTouchOnThumb:Z

    if-nez v0, :cond_3

    iget v4, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    const-wide/16 v6, 0xc8

    const/4 v8, 0x0

    move-object v3, p0

    move v5, p1

    invoke-virtual/range {v3 .. v8}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->startThumbIntervalAnimationHios(FFJZ)V

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbIntervalAnimationRun()Z

    move-result v0

    if-eqz v0, :cond_4

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mToThumbCenterX:F

    goto :goto_0

    :cond_4
    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mPreThumbCenterX:F

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->calculateProgress(F)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :goto_0
    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isTouchMove:Z

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->onProgressVibrate(F)V

    goto/16 :goto_5

    :cond_5
    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbOnDragging:Z

    if-eqz v0, :cond_14

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isEnterActionMove:Z

    if-nez v0, :cond_6

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mMaxThumbInScal:F

    invoke-virtual {p0, v4, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->startThumbScalAnimator(FF)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTouchThumbX:F

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mPreThumbCenterX:F

    goto/16 :goto_5

    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->calThumbCxWhenSeekStepSection(F)F

    move-result p1

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTouchXDown:F

    sub-float v0, p1, v0

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    double-to-float v0, v3

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTouchXMove:F

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mPreThumbCenterX:F

    sub-float v0, p1, v0

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    invoke-static {v1}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v0

    int-to-double v5, v0

    cmpl-double v0, v3, v5

    if-ltz v0, :cond_10

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTouchXMove:F

    invoke-static {v1}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v3

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-gtz v0, :cond_7

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isTouchMove:Z

    if-eqz v0, :cond_10

    :cond_7
    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isTouchMove:Z

    if-nez v0, :cond_8

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isTouchOnThumb:Z

    if-nez v0, :cond_8

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    invoke-virtual {p0, v0, p1}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->startThumbIntervalAnimation(FF)V

    goto :goto_1

    :cond_8
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTouchThumbX:F

    sub-float v0, p1, v0

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    double-to-float v0, v3

    invoke-static {v1}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v3

    int-to-float v3, v3

    cmpg-float v3, v0, v3

    if-gez v3, :cond_9

    const/4 v0, 0x0

    :cond_9
    const v3, 0x3fa66666    # 1.3f

    mul-float/2addr v0, v3

    iput v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbScalType:I

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfWidth:F

    add-float/2addr v3, v0

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mMaxThumbInHalfWidth:F

    cmpl-float v4, v3, v0

    if-lez v4, :cond_a

    move v3, v0

    :cond_a
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbIntervalAnimationRun()Z

    move-result v0

    if-eqz v0, :cond_b

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mToThumbCenterX:F

    iput v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mToThumbHalfLen:F

    goto :goto_1

    :cond_b
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterXTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    iget-boolean v0, v0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAlive:Z

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbWidthTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    iget-boolean v0, v0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAlive:Z

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isHiOSStyle()Z

    move-result v0

    if-eqz v0, :cond_d

    :cond_c
    move v2, v1

    :cond_d
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbInHalfWidth:F

    invoke-virtual {p0, v0, v3}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->startThumbWidthTrackAnimator(FF)V

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    iget-object v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterXTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    iget-boolean v3, v3, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAlive:Z

    if-nez v3, :cond_e

    iget-object v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterXTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    invoke-virtual {v3, v0}, Lcom/transsion/widgetslib/anim/TrackAnimator;->set(F)V

    :cond_e
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterXTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/anim/TrackAnimator;->setTargValue(F)V

    if-eqz v2, :cond_f

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_f
    :goto_1
    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mPreThumbCenterX:F

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isTouchMove:Z

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->onProgressVibrate(F)V

    goto :goto_3

    :cond_10
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbIntervalAnimationRun()Z

    move-result v0

    if-nez v0, :cond_13

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbInHalfWidth:F

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfWidth:F

    cmpg-float v0, v0, v3

    if-nez v0, :cond_11

    move v0, v1

    goto :goto_2

    :cond_11
    move v0, v2

    :goto_2
    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterXTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    iget-boolean v0, v0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAlive:Z

    if-nez v0, :cond_12

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbWidthTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    iget-boolean v0, v0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAlive:Z

    if-nez v0, :cond_12

    move v2, v1

    :cond_12
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbInHalfWidth:F

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfWidth:F

    invoke-virtual {p0, v0, v3}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->startThumbWidthTrackAnimator(FF)V

    if-eqz v2, :cond_13

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_13
    :goto_3
    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTouchThumbX:F

    goto :goto_5

    :cond_14
    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbInHalfWidth:F

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfWidth:F

    cmpg-float p1, p1, v0

    if-nez p1, :cond_15

    move p1, v1

    goto :goto_4

    :cond_15
    move p1, v2

    :goto_4
    if-nez p1, :cond_17

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbWidthTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    invoke-virtual {p1}, Lcom/transsion/widgetslib/anim/TrackAnimator;->getTargValue()F

    move-result p1

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfWidth:F

    cmpg-float p1, p1, v0

    if-nez p1, :cond_16

    move v2, v1

    :cond_16
    if-nez v2, :cond_17

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbInHalfWidth:F

    invoke-virtual {p0, p1, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->startThumbWidthTrackAnimator(FF)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_17
    :goto_5
    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isEnterActionMove:Z

    goto/16 :goto_10

    :cond_18
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbOnDragging:Z

    if-eqz v0, :cond_27

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isHiOSStyle()Z

    move-result v0

    const-wide/16 v5, 0xfa

    if-eqz v0, :cond_1e

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->calThumbCxWhenSeekStepSection(F)F

    move-result p1

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isNoThumb:Z

    if-eqz v0, :cond_1a

    iget v4, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mLeft:F

    cmpg-float v4, p1, v4

    if-nez v4, :cond_19

    move v4, v1

    goto :goto_6

    :cond_19
    move v4, v2

    :goto_6
    if-eqz v4, :cond_1a

    iget v4, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    int-to-float v7, v3

    div-float/2addr v4, v7

    sub-float/2addr p1, v4

    :cond_1a
    if-eqz v0, :cond_1c

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mRight:F

    cmpg-float v0, p1, v0

    if-nez v0, :cond_1b

    move v0, v1

    goto :goto_7

    :cond_1b
    move v0, v2

    :goto_7
    if-eqz v0, :cond_1c

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    int-to-float v3, v3

    div-float/2addr v0, v3

    add-float/2addr p1, v0

    :cond_1c
    move v9, p1

    invoke-virtual {p0, v9}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->onProgressVibrate(F)V

    iget v8, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    iget-boolean p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isTouchOnThumb:Z

    if-eqz p1, :cond_1d

    const-wide/16 v5, 0xc8

    :cond_1d
    move-wide v10, v5

    const/4 v12, 0x1

    move-object v7, p0

    invoke-virtual/range {v7 .. v12}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->startThumbIntervalAnimationHios(FFJZ)V

    goto/16 :goto_d

    :cond_1e
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbWidthTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    iput-boolean v2, v0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAlive:Z

    iget v7, v0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mTargValue:F

    iput v7, v0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAniValue:F

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterXTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    iput-boolean v2, v0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAlive:Z

    iget v7, v0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mTargValue:F

    iput v7, v0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAniValue:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->calThumbCxWhenSeekStepSection(F)F

    move-result p1

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isEnterActionMove:Z

    if-eqz v0, :cond_23

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isHiOSStyle()Z

    move-result v0

    if-nez v0, :cond_23

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbInScal:F

    invoke-virtual {p0, v0, v4}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->startThumbScalAnimator(FF)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbIntervalAnimationRun()Z

    move-result v0

    if-eqz v0, :cond_1f

    iget v4, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfWidth:F

    iput v4, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mToThumbHalfLen:F

    :cond_1f
    if-nez v0, :cond_23

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbInHalfWidth:F

    iget v4, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfWidth:F

    cmpg-float v7, v0, v4

    if-nez v7, :cond_20

    move v7, v1

    goto :goto_8

    :cond_20
    move v7, v2

    :goto_8
    if-nez v7, :cond_23

    iget-object v7, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbWidthAnimator:Landroid/animation/ValueAnimator;

    if-nez v7, :cond_21

    goto :goto_9

    :cond_21
    invoke-virtual {v7}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v7

    if-eqz v7, :cond_22

    iget-object v7, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbWidthAnimator:Landroid/animation/ValueAnimator;

    invoke-static {v7}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v7}, Landroid/animation/ValueAnimator;->cancel()V

    :goto_9
    new-array v3, v3, [F

    aput v0, v3, v2

    aput v4, v3, v1

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v3, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;

    const v4, 0x3e4ccccd    # 0.2f

    const v5, 0x3ecccccd    # 0.4f

    invoke-direct {v3, v5, v4}, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;-><init>(FF)V

    invoke-virtual {v0, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v3, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;I)V

    invoke-virtual {v0, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iput-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbWidthAnimator:Landroid/animation/ValueAnimator;

    goto :goto_a

    :cond_22
    iget-object v5, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbWidthAnimator:Landroid/animation/ValueAnimator;

    invoke-static {v5}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    new-array v3, v3, [F

    aput v0, v3, v2

    aput v4, v3, v1

    invoke-virtual {v5, v3}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    :goto_a
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbWidthAnimator:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    :cond_23
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_24

    move v0, v1

    goto :goto_b

    :cond_24
    move v0, v2

    :goto_b
    if-nez v0, :cond_26

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isEnterActionMove:Z

    if-eqz v0, :cond_25

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbIntervalAnimationRun()Z

    move-result v0

    if-eqz v0, :cond_25

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mPreThumbCenterX:F

    sub-float/2addr v0, p1

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    const/4 v0, 0x6

    invoke-static {v0}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v0

    int-to-double v5, v0

    cmpg-double v0, v3, v5

    if-gez v0, :cond_25

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mToThumbCenterX:F

    goto :goto_c

    :cond_25
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    invoke-virtual {p0, v0, p1}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->startThumbIntervalAnimation(FF)V

    :goto_c
    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->onProgressVibrate(F)V

    :cond_26
    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mPreThumbCenterX:F

    :cond_27
    :goto_d
    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbOnDragging:Z

    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isEnterActionMove:Z

    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isTouchMove:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto/16 :goto_10

    :cond_28
    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mIsForceStopCalculate:Z

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->performClick()Z

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbOnDragging:Z

    if-eqz v0, :cond_30

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isNoThumb:Z

    if-eqz v0, :cond_2a

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mLeft:F

    cmpg-float v0, v0, v3

    if-ltz v0, :cond_29

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mRight:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_2b

    :cond_29
    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbOnDragging:Z

    return v2

    :cond_2a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mLeft:F

    iget v4, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    sub-float/2addr v3, v4

    cmpg-float v0, v0, v3

    if-ltz v0, :cond_2f

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mRight:F

    iget v4, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    add-float/2addr v3, v4

    cmpl-float v0, v0, v3

    if-lez v0, :cond_2b

    goto :goto_f

    :cond_2b
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mLeft:F

    float-to-double v3, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-double v5, v0

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mRight:F

    float-to-double v5, v0

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    double-to-float v0, v3

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTouchXDown:F

    invoke-direct {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->getThumbHalfSizeOnTouchDown()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    sub-float/2addr p1, v3

    float-to-double v3, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    float-to-double v5, v0

    cmpg-double p1, v3, v5

    if-gtz p1, :cond_2c

    move v2, v1

    :cond_2c
    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isTouchOnThumb:Z

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isHiOSStyle()Z

    move-result p1

    if-eqz p1, :cond_30

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbHalfWidth:F

    cmpg-float v2, p1, v0

    if-gez v2, :cond_2d

    move p1, v0

    :cond_2d
    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mRight:F

    cmpl-float v2, p1, v0

    if-lez v2, :cond_2e

    move v5, v0

    goto :goto_e

    :cond_2e
    move v5, p1

    :goto_e
    iput v5, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbCenterX:F

    const-wide/16 v6, 0xc8

    const/4 v8, 0x0

    move-object v3, p0

    move v4, v5

    invoke-virtual/range {v3 .. v8}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->startThumbIntervalAnimationHios(FFJZ)V

    goto :goto_10

    :cond_2f
    :goto_f
    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isThumbOnDragging:Z

    return v2

    :cond_30
    :goto_10
    return v1
.end method

.method public final performClick()Z
    .locals 0

    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result p0

    return p0
.end method

.method public final setForceProgress(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mIsForceStopCalculate:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setNoThumb(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isNoThumb:Z

    return-void
.end method

.method public setOnProgressChangedListener(Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OnProgressChangedListener;)V
    .locals 0

    return-void
.end method

.method public final setOnlyHiOSStyle(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->onlyHiOSStyle:Z

    return-void
.end method

.method public final setProgress(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public final setSecondTrackColor(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSecondTrackColor:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSecondTrackColor:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setThumb(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->thumbDrawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public final setThumbDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->thumbDrawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public final setThumbInsideColor(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbInsideColor:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbInsideColor:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setThumbInsideUnAbleColorHios(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbInsideUnAbleColorHios:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbInsideUnAbleColorHios:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setThumbOutColor(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbOutColor:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbOutColor:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setTrackColor(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTrackColor:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTrackColor:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setVibrateAble(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mVibrateAble:Z

    return-void
.end method

.method public final startThumbIntervalAnimation(FF)V
    .locals 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isCenterXAnimation:Z

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    invoke-static {v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    :goto_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->createThumbIntervalAnimator()Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    :cond_1
    iget-object v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    invoke-static {v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    const-wide/16 v2, 0xfa

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbScalType:I

    sub-float v0, p2, p1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    double-to-float v0, v0

    iget v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfWidth:F

    cmpl-float v2, v0, v1

    if-lez v2, :cond_3

    const v2, 0x3e3851ec    # 0.18f

    invoke-static {v0, v1, v2, v1}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(FFFF)F

    move-result v0

    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mMaxThumbInHalfWidth:F

    cmpl-float v3, v0, v2

    if-lez v3, :cond_2

    move v0, v2

    :cond_2
    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbInHalfWidth:F

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mFromThumbHalfLen:F

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCenterThumbHalfLen:F

    goto :goto_1

    :cond_3
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbInHalfWidth:F

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mFromThumbHalfLen:F

    iput v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCenterThumbHalfLen:F

    :goto_1
    iput v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mToThumbHalfLen:F

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mFromThumbCenterX:F

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mToThumbCenterX:F

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    invoke-static {p0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public final startThumbIntervalAnimationHios(FFJZ)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->isCenterXAnimation:Z

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    :goto_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->createThumbIntervalAnimatorHios()Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    goto :goto_1

    :cond_0
    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    goto :goto_0

    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mFromThumbCenterX:F

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mToThumbCenterX:F

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentSourceTrackWidth:F

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mFromTrackWidth:F

    iput-boolean p5, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mFromUpEvent:Z

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentScaleFactor:F

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mFromScaleFactor:F

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    if-eqz p0, :cond_3

    if-eqz p5, :cond_2

    new-instance p1, Landroid/view/animation/PathInterpolator;

    const p2, 0x3e4ccccd    # 0.2f

    const/high16 p3, 0x3f800000    # 1.0f

    const/4 p4, 0x0

    invoke-direct {p1, p4, p4, p2, p3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    goto :goto_2

    :cond_2
    new-instance p1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    :goto_2
    invoke-virtual {p0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    :cond_3
    return-void
.end method

.method public final startThumbScalAnimator(FF)V
    .locals 3

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbInScalAnimator:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->createThumbInScalAnimator(FF)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbInScalAnimator:Landroid/animation/ValueAnimator;

    goto :goto_1

    :cond_0
    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbInScalAnimator:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbInScalAnimator:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput p1, v1, v2

    const/4 p1, 0x1

    aput p2, v1, p1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    :goto_1
    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbInScalAnimator:Landroid/animation/ValueAnimator;

    invoke-static {p0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public final startThumbWidthTrackAnimator(FF)V
    .locals 1

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbWidthTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    iget-boolean v0, v0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAlive:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbWidthTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/anim/TrackAnimator;->set(F)V

    :cond_0
    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbWidthTrackAnimator:Lcom/transsion/widgetslib/anim/TrackAnimator;

    invoke-virtual {p0, p2}, Lcom/transsion/widgetslib/anim/TrackAnimator;->setTargValue(F)V

    return-void
.end method
