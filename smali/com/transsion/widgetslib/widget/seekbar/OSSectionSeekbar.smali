.class public Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;
.super Landroid/view/View;
.source "SourceFile"


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public final TAG:Ljava/lang/String;

.field public isCenterXAnimation:Z

.field public isFloatType:Z

.field public isThumbOnDragging:Z

.field public isTouchMove:Z

.field public final mCirclePaint:Landroid/graphics/Paint;

.field public final mContext:Landroid/content/Context;

.field public mCurrentPointerPosition:F

.field public mCurrentScaleFactor:F

.field public mCurrentSection:I

.field public mCurrentSourceTrackWidth:F

.field public mDelta:F

.field public mDisplayCharacters:Z

.field public mDotsColor:I

.field public mDotsSelectedColor:I

.field public mDotsSelectedColorDisable:I

.field public mDotsSize:I

.field public mFinalProgress:I

.field public mFromScaleFactor:F

.field public mFromThumbCenterX:F

.field public mFromTrackWidth:F

.field public mFromUpEvent:Z

.field public mLastPointerPosition:F

.field public mLeft:F

.field public mOSSectionSeekBarBuilder:Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;

.field public final mPaint:Landroid/graphics/Paint;

.field public mPreThumbCenterX:F

.field public mProcessMarginTopBottow:I

.field public final mRectHeightText:Landroid/graphics/Rect;

.field public final mRectText:Landroid/graphics/Rect;

.field public mRight:F

.field public mSecondTrackColor:I

.field public mSecondTrackColorDisable:I

.field public mSecondTrackSize:I

.field public mSectionCount:I

.field public mSectionOffset:F

.field public mSectionTextArray:Landroid/util/SparseArray;

.field public mSectionTextColor:I

.field public mSectionTextInterval:I

.field public mSectionTextSize:I

.field public mSectionValue:F

.field public mTextBottomMargin:I

.field public mTextTopMargin:I

.field public mThumbCenterX:F

.field public mThumbInWidth:I

.field public mThumbInsideColor:I

.field public mThumbInsideColorDisable:I

.field public mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

.field public mThumbOutColor:I

.field public mThumbOutColorDisable:I

.field public mThumbOutWidth:I

.field public mToThumbCenterX:F

.field public mTouchDownPosition:F

.field public mTrackColor:I

.field public mTrackLength:F

.field public mTrackSize:I

.field public mTrackWidthMax:F

.field public mVibrateAble:Z

.field public final mVibrateRunnable:Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$$ExternalSyntheticLambda0;

.field public max:F

.field public min:F

.field public progressFloat:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5

    const-string v0, "mContext"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mContext:Landroid/content/Context;

    const-string v1, "OSSectionSeekbar"

    iput-object v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->TAG:Ljava/lang/String;

    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentScaleFactor:F

    iput v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mFromScaleFactor:F

    new-instance v1, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;I)V

    iput-object v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mVibrateRunnable:Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$$ExternalSyntheticLambda0;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mVibrateAble:Z

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->getConfigBuilder()Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;

    move-result-object v2

    iget-object v3, v2, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->osSectionSeekbarWeakReference:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getMin()F

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getMax()F

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->max:F

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getProgress()F

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getFloatType()Z

    move-result v4

    iput-boolean v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isFloatType:Z

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getTrackSize()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackSize:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getTrackSize()I

    move-result v4

    int-to-float v4, v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSourceTrackWidth:F

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getTrackSizeMax()I

    move-result v4

    int-to-float v4, v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackWidthMax:F

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getSecondTrackSize()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSecondTrackSize:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getThumbInWidth()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbInWidth:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getThumbOutWidth()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutWidth:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getDotsSize()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDotsSize:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getTextTopMargin()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTextTopMargin:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getTextBottomMargin()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTextBottomMargin:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getProcessMarginTopBottow()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mProcessMarginTopBottow:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getTrackColor()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackColor:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getSecondTrackColor()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSecondTrackColor:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getThumbOutColor()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutColor:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getThumbInsideColor()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbInsideColor:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getDotsColor()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDotsColor:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getDotsSelectedColor()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDotsSelectedColor:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getSectionCount()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getSectionTextSize()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextSize:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getSectionTextColor()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextColor:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getSectionTextInterval()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextInterval:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getDisplayCharacters()Z

    move-result v4

    iput-boolean v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDisplayCharacters:Z

    invoke-virtual {v3}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->initConfigByPriority()V

    const/4 v4, 0x0

    iput-object v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mOSSectionSeekBarBuilder:Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getSecondTrackColorDisable()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSecondTrackColorDisable:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getThumbOutColorDisable()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutColorDisable:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getThumbInsideColorDisable()I

    move-result v4

    iput v4, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbInsideColorDisable:I

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;->getDotsSelectedColorDisable()I

    move-result v2

    iput v2, v3, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDotsSelectedColorDisable:I

    invoke-virtual {v3}, Landroid/view/View;->requestLayout()V

    :cond_0
    sget-object v2, Lcom/transsion/widgetslib/R$styleable;->OSSectionSeekbar:[I

    invoke-virtual {p1, p2, v2, v0, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    const-string p2, "mContext.obtainStyledAtt\u2026Seekbar, defStyleAttr, 0)"

    invoke-static {p1, p2}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p2, 0x3

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    const/high16 p2, 0x42c80000    # 100.0f

    const/4 v2, 0x2

    invoke-virtual {p1, v2, p2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->max:F

    iget p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    const/4 v3, 0x4

    invoke-virtual {p1, v3, p2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    invoke-static {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calculateCurrentSection$default(Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;)I

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSection:I

    const/4 p2, 0x5

    invoke-virtual {p1, p2, p2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    invoke-virtual {p1, v1, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDisplayCharacters:Z

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result p2

    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    invoke-virtual {p0, p2}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCirclePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRectText:Landroid/graphics/Rect;

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRectHeightText:Landroid/graphics/Rect;

    invoke-static {v2}, Lokhttp3/Cookie$Companion;->dp2px(I)I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->initConfigByPriority()V

    return-void
.end method

.method public static calculateCurrentSection$default(Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;)I
    .locals 2

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    iget v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDelta:F

    div-float/2addr v0, v1

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    int-to-float p0, p0

    mul-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private final getDotColor()I
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDotsSelectedColor:I

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDotsSelectedColorDisable:I

    :goto_0
    return p0
.end method

.method private final getSecondTrackColor()I
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSecondTrackColor:I

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSecondTrackColorDisable:I

    :goto_0
    return p0
.end method

.method private final getThumbInsideColor()I
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbInsideColor:I

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbInsideColorDisable:I

    :goto_0
    return p0
.end method

.method private final getThumbOutColor()I
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutColor:I

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutColorDisable:I

    :goto_0
    return p0
.end method


# virtual methods
.method public final calThumbCxWhenSeekStepSection(F)F
    .locals 4

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLeft:F

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_0

    return v0

    :cond_0
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRight:F

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_1

    return v0

    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    if-gt v1, v2, :cond_3

    int-to-float v0, v1

    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionOffset:F

    mul-float/2addr v0, v2

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLeft:F

    add-float/2addr v0, v3

    cmpg-float v3, v0, p1

    if-gtz v3, :cond_2

    sub-float v3, p1, v0

    cmpg-float v2, v3, v2

    if-gtz v2, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    sub-float/2addr p1, v0

    iget v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionOffset:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v2, v3

    cmpg-float p1, p1, v3

    if-gtz p1, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v1, v1, 0x1

    int-to-float p1, v1

    mul-float/2addr p1, v2

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLeft:F

    add-float v0, p1, p0

    :goto_2
    return v0
.end method

.method public final calculateProgress(F)F
    .locals 1

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRight:F

    sub-float/2addr v0, p1

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDelta:F

    mul-float/2addr v0, p1

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackLength:F

    div-float/2addr v0, p1

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    add-float/2addr v0, p0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLeft:F

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDelta:F

    mul-float/2addr p1, v0

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackLength:F

    div-float/2addr p1, v0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    add-float v0, p1, p0

    :goto_0
    return v0
.end method

.method public final createThumbIntervalAnimatorHios()Landroid/animation/ValueAnimator;
    .locals 4

    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    new-instance v2, Lcom/airbnb/lottie/LottieDrawable$$ExternalSyntheticLambda0;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Lcom/airbnb/lottie/LottieDrawable$$ExternalSyntheticLambda0;-><init>(Landroid/graphics/drawable/Drawable$Callback;I)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v2, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;

    invoke-direct {v2, p0, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$createThumbIntervalAnimator$2;-><init>(Landroid/view/View;I)V

    invoke-virtual {v1, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v1

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getConfigBuilder()Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;
    .locals 1

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mOSSectionSeekBarBuilder:Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;

    if-nez v0, :cond_0

    new-instance v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;

    invoke-direct {v0, p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;-><init>(Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;)V

    iput-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mOSSectionSeekBarBuilder:Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;

    :cond_0
    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mOSSectionSeekBarBuilder:Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OSSectionSeekBarBuilder;

    invoke-static {p0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    return-object p0
.end method

.method public final getMFinalProgress()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mFinalProgress:I

    return p0
.end method

.method public final getMax()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->max:F

    return p0
.end method

.method public final getMin()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    return p0
.end method

.method public final getOnProgressChangedListener()Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OnProgressChangedListener;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final getProgress()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public final getProgressFloat()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    return p0
.end method

.method public final initConfigByPriority()V
    .locals 8

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    iget v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->max:F

    cmpg-float v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    const/high16 v0, 0x42c80000    # 100.0f

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->max:F

    :cond_1
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->max:F

    cmpl-float v4, v0, v3

    if-lez v4, :cond_2

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->max:F

    iput v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    :cond_2
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    cmpg-float v0, v0, v3

    if-gez v0, :cond_3

    iput v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    :cond_3
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->max:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_4

    iput v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    :cond_4
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSecondTrackSize:I

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackSize:I

    const/4 v4, 0x2

    if-ge v0, v3, :cond_5

    invoke-static {v4}, Lokhttp3/Cookie$Companion;->dp2px(I)I

    move-result v0

    add-int/2addr v0, v3

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSecondTrackSize:I

    :cond_5
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbInWidth:I

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSecondTrackSize:I

    const/4 v5, 0x4

    if-gt v0, v3, :cond_6

    invoke-static {v5}, Lokhttp3/Cookie$Companion;->dp2px(I)I

    move-result v0

    add-int/2addr v0, v3

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbInWidth:I

    :cond_6
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutWidth:I

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbInWidth:I

    if-ge v0, v3, :cond_7

    const/4 v0, 0x6

    invoke-static {v0}, Lokhttp3/Cookie$Companion;->dp2px(I)I

    move-result v0

    add-int/2addr v0, v3

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutWidth:I

    :cond_7
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    if-gtz v0, :cond_8

    const/16 v0, 0xa

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    :cond_8
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->max:F

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    sub-float/2addr v0, v3

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDelta:F

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    int-to-float v6, v3

    div-float/2addr v0, v6

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionValue:F

    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v6

    if-gez v0, :cond_9

    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isFloatType:Z

    :cond_9
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextInterval:I

    if-ge v0, v2, :cond_a

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextInterval:I

    :cond_a
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextInterval:I

    if-le v0, v2, :cond_b

    rem-int/2addr v3, v4

    if-nez v3, :cond_b

    move v0, v2

    goto :goto_1

    :cond_b
    move v0, v1

    :goto_1
    iget-boolean v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDisplayCharacters:Z

    if-eqz v3, :cond_10

    iget-object v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-nez v3, :cond_c

    move v3, v2

    goto :goto_2

    :cond_c
    move v3, v1

    :goto_2
    if-eqz v3, :cond_10

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    if-ltz v3, :cond_10

    :goto_3
    iget v4, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    iget v6, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionValue:F

    int-to-float v7, v1

    mul-float/2addr v6, v7

    add-float/2addr v6, v4

    if-eqz v0, :cond_d

    iget v4, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextInterval:I

    rem-int v4, v1, v4

    if-nez v4, :cond_f

    :cond_d
    iget-object v4, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    iget-boolean v7, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isFloatType:Z

    if-eqz v7, :cond_e

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/math/BigDecimal;->valueOf(D)Ljava/math/BigDecimal;

    move-result-object v6

    invoke-virtual {v6, v2, v5}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v6

    invoke-virtual {v6}, Ljava/math/BigDecimal;->floatValue()F

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v6

    goto :goto_4

    :cond_e
    float-to-int v6, v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    :goto_4
    invoke-virtual {v4, v1, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_f
    if-eq v1, v3, :cond_10

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_10
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->setProgress(F)V

    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 2

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mVibrateRunnable:Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$$ExternalSyntheticLambda0;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    const-string v1, "canvas"

    invoke-static {v7, v1}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    sget-boolean v1, Lcom/transsion/widgetslib/util/Utils;->IS_HIOS:Z

    const/4 v8, 0x0

    iget-object v9, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCirclePaint:Landroid/graphics/Paint;

    iget-object v10, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mPaint:Landroid/graphics/Paint;

    const/high16 v11, 0x3f000000    # 0.5f

    if-eqz v1, :cond_b

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mProcessMarginTopBottow:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutWidth:I

    int-to-float v2, v2

    mul-float/2addr v2, v11

    add-float v12, v2, v1

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextColor:I

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextSize:I

    int-to-float v1, v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLeft:F

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutWidth:I

    div-int/lit8 v3, v2, 0x2

    int-to-float v3, v3

    sub-float/2addr v1, v3

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSourceTrackWidth:F

    const/4 v13, 0x2

    int-to-float v5, v13

    div-float/2addr v4, v5

    add-float v14, v4, v1

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRight:F

    add-float/2addr v1, v3

    sub-float v15, v1, v4

    int-to-float v1, v2

    mul-float/2addr v1, v11

    add-float/2addr v1, v12

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mProcessMarginTopBottow:I

    int-to-float v2, v2

    add-float/2addr v1, v2

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTextTopMargin:I

    int-to-float v2, v2

    add-float/2addr v1, v2

    invoke-virtual {v10}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    add-float v6, v2, v1

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isThumbOnDragging:Z

    if-nez v1, :cond_1

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isCenterXAnimation:Z

    if-nez v1, :cond_1

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRight:F

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackLength:F

    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDelta:F

    div-float/2addr v2, v3

    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, v2

    sub-float/2addr v1, v3

    goto :goto_0

    :cond_0
    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLeft:F

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackLength:F

    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDelta:F

    div-float/2addr v2, v3

    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    invoke-static {v3, v4, v2, v1}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(FFFF)F

    move-result v1

    :goto_0
    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    :cond_1
    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackColor:I

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSourceTrackWidth:F

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    move-object/from16 v1, p1

    move v2, v14

    move v3, v12

    move v4, v15

    move v5, v12

    move/from16 v16, v6

    move-object v6, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->getSecondTrackColor()I

    move-result v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSourceTrackWidth:F

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result v1

    if-eqz v1, :cond_2

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    move v2, v1

    move v4, v15

    goto :goto_1

    :cond_2
    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    move v4, v1

    move v2, v14

    :goto_1
    move-object/from16 v1, p1

    move v3, v12

    move v5, v12

    move-object v6, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    if-ltz v1, :cond_9

    const/4 v2, 0x0

    :goto_2
    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result v3

    if-eqz v3, :cond_3

    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRight:F

    int-to-float v4, v2

    iget v5, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionOffset:F

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    goto :goto_3

    :cond_3
    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLeft:F

    int-to-float v4, v2

    iget v5, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionOffset:F

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    :goto_3
    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result v4

    if-eqz v4, :cond_4

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    iget v5, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutWidth:I

    div-int/2addr v5, v13

    int-to-float v5, v5

    sub-float/2addr v4, v5

    cmpg-float v4, v3, v4

    if-gtz v4, :cond_5

    goto :goto_4

    :cond_4
    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    iget v5, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutWidth:I

    div-int/2addr v5, v13

    int-to-float v5, v5

    add-float/2addr v4, v5

    cmpl-float v4, v3, v4

    if-ltz v4, :cond_5

    :goto_4
    const/4 v4, 0x1

    goto :goto_5

    :cond_5
    const/4 v4, 0x0

    :goto_5
    if-eqz v4, :cond_6

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDotsColor:I

    goto :goto_6

    :cond_6
    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->getDotColor()I

    move-result v4

    :goto_6
    invoke-virtual {v10, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDotsSize:I

    int-to-float v4, v4

    mul-float/2addr v4, v11

    invoke-virtual {v7, v3, v12, v4, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextColor:I

    invoke-virtual {v10, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result v5

    if-eqz v5, :cond_7

    iget v5, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    sub-int/2addr v5, v2

    goto :goto_7

    :cond_7
    move v5, v2

    :goto_7
    invoke-virtual {v4, v5, v8}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_8

    iget-boolean v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDisplayCharacters:Z

    if-eqz v4, :cond_8

    iget-object v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    move/from16 v5, v16

    invoke-virtual {v7, v4, v3, v5, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_8

    :cond_8
    move/from16 v5, v16

    :goto_8
    if-eq v2, v1, :cond_9

    add-int/lit8 v2, v2, 0x1

    move/from16 v16, v5

    goto :goto_2

    :cond_9
    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->getThumbOutColor()I

    move-result v1

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentScaleFactor:F

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-lez v2, :cond_a

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutWidth:I

    div-int/2addr v3, v13

    int-to-float v3, v3

    const v4, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, v4

    const v4, 0x3f666666    # 0.9f

    add-float/2addr v1, v4

    mul-float/2addr v1, v3

    invoke-virtual {v7, v2, v12, v1, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_a
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->getThumbInsideColor()I

    move-result v1

    ushr-int/lit8 v2, v1, 0x18

    int-to-float v2, v2

    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentScaleFactor:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    shl-int/lit8 v2, v2, 0x18

    const v3, 0xffffff

    and-int/2addr v1, v3

    or-int/2addr v1, v2

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbInWidth:I

    div-int/2addr v2, v13

    int-to-float v2, v2

    iget v0, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentScaleFactor:F

    mul-float/2addr v2, v0

    invoke-virtual {v7, v1, v12, v2, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_11

    :cond_b
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mProcessMarginTopBottow:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutWidth:I

    int-to-float v2, v2

    mul-float/2addr v2, v11

    add-float v12, v2, v1

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextColor:I

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextSize:I

    int-to-float v1, v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget v13, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLeft:F

    iget v14, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRight:F

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutWidth:I

    int-to-float v1, v1

    mul-float/2addr v1, v11

    add-float/2addr v1, v12

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mProcessMarginTopBottow:I

    int-to-float v2, v2

    add-float/2addr v1, v2

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTextTopMargin:I

    int-to-float v2, v2

    add-float/2addr v1, v2

    iget-object v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRectText:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    add-float v15, v1, v2

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isThumbOnDragging:Z

    if-nez v1, :cond_d

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result v1

    if-eqz v1, :cond_c

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackLength:F

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDelta:F

    div-float/2addr v1, v2

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    sub-float/2addr v2, v3

    mul-float/2addr v2, v1

    sub-float v1, v14, v2

    goto :goto_9

    :cond_c
    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackLength:F

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDelta:F

    div-float/2addr v1, v2

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    iget v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    invoke-static {v2, v3, v1, v13}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(FFFF)F

    move-result v1

    :goto_9
    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    :cond_d
    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->getSecondTrackColor()I

    move-result v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSecondTrackSize:I

    int-to-float v1, v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result v1

    if-eqz v1, :cond_e

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    move v2, v1

    move v4, v14

    goto :goto_a

    :cond_e
    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    move v4, v1

    move v2, v13

    :goto_a
    move-object/from16 v1, p1

    move v3, v12

    move v5, v12

    move-object v6, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackColor:I

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackSize:I

    int-to-float v1, v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result v1

    if-eqz v1, :cond_f

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    move v4, v1

    move v2, v13

    goto :goto_b

    :cond_f
    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    move v2, v1

    move v4, v14

    :goto_b
    move-object/from16 v1, p1

    move v3, v12

    move v5, v12

    move-object v6, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    if-ltz v1, :cond_15

    const/4 v2, 0x0

    :goto_c
    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result v3

    if-eqz v3, :cond_10

    int-to-float v3, v2

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionOffset:F

    mul-float/2addr v3, v4

    sub-float v3, v14, v3

    goto :goto_d

    :cond_10
    int-to-float v3, v2

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionOffset:F

    mul-float/2addr v3, v4

    add-float/2addr v3, v13

    :goto_d
    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSection:I

    if-gt v2, v4, :cond_12

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->isEnabled()Z

    move-result v4

    if-nez v4, :cond_11

    goto :goto_e

    :cond_11
    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDotsSelectedColor:I

    goto :goto_f

    :cond_12
    :goto_e
    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDotsColor:I

    :goto_f
    invoke-virtual {v10, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDotsSize:I

    int-to-float v4, v4

    mul-float/2addr v4, v11

    invoke-virtual {v7, v3, v12, v4, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextColor:I

    invoke-virtual {v10, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result v5

    if-eqz v5, :cond_13

    iget v5, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    sub-int/2addr v5, v2

    goto :goto_10

    :cond_13
    move v5, v2

    :goto_10
    invoke-virtual {v4, v5, v8}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_14

    iget-boolean v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDisplayCharacters:Z

    if-eqz v4, :cond_14

    iget-object v4, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v7, v4, v3, v15, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_14
    if-eq v2, v1, :cond_15

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_15
    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->getThumbOutColor()I

    move-result v1

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutWidth:I

    iget v2, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbInWidth:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, v11

    shr-int/lit8 v2, v2, 0x1

    int-to-float v2, v2

    mul-float/2addr v11, v1

    add-float/2addr v11, v2

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    invoke-virtual {v7, v1, v12, v11, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->getThumbInsideColor()I

    move-result v1

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v0, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    invoke-virtual {v7, v0, v12, v2, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_11
    return-void
.end method

.method public final onMeasure(II)V
    .locals 8

    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p2

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutWidth:I

    add-int/2addr p2, v0

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mProcessMarginTopBottow:I

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr v0, p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p2

    add-int/2addr p2, v0

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :cond_0
    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontSpacing()F

    move-result v0

    iget-object v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_1

    iget-object v5, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    iget-object v7, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRectHeightText:Landroid/graphics/Rect;

    invoke-virtual {v1, v5, v2, v6, v7}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    invoke-static {v0, v5}, Ljava/lang/Math;->max(FF)F

    move-result v0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    iget-boolean v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDisplayCharacters:Z

    if-eqz v3, :cond_2

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTextTopMargin:I

    float-to-int v0, v0

    add-int/2addr v3, v0

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTextBottomMargin:I

    add-int/2addr v3, v0

    add-int/2addr p2, v3

    :cond_2
    const/16 v0, 0xb4

    invoke-static {v0}, Lokhttp3/Cookie$Companion;->dp2px(I)I

    move-result v0

    invoke-static {v0, p1}, Landroid/view/View;->resolveSize(II)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutWidth:I

    div-int/lit8 p1, p1, 0x2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p2

    add-int/2addr p2, p1

    int-to-float p2, p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLeft:F

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v0

    sub-int/2addr p2, v0

    sub-int/2addr p2, p1

    int-to-float p2, p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRight:F

    iget p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextSize:I

    int-to-float p2, p2

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    invoke-virtual {p2}, Landroid/util/SparseArray;->size()I

    move-result p2

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRectText:Landroid/graphics/Rect;

    if-lez p2, :cond_3

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/graphics/Rect;->set(IIII)V

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    invoke-virtual {p2, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v1, p2, v2, v3, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    :cond_3
    int-to-double p1, p1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    float-to-double v5, v3

    invoke-static {p1, p2, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    double-to-float v3, v5

    iput v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLeft:F

    iget-object v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    iget v5, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    add-int/lit8 v5, v5, 0x1

    if-eq v3, v5, :cond_4

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/graphics/Rect;->set(IIII)V

    iget-object v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    iget v5, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    invoke-virtual {v3, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v1, v3, v2, v5, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    :cond_4
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v4

    float-to-double v0, v0

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    double-to-float p1, p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    int-to-float p2, p2

    sub-float/2addr p2, p1

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRight:F

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLeft:F

    sub-float/2addr p2, p1

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackLength:F

    const/high16 p1, 0x3f800000    # 1.0f

    mul-float/2addr p2, p1

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    int-to-float p1, p1

    div-float/2addr p2, p1

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionOffset:F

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

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    invoke-static {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calculateCurrentSection$default(Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSection:I

    const-string v0, "save_instance"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->setProgress(F)V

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

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    return-object v0
.end method

.method public final onSizeChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    new-instance p1, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$$ExternalSyntheticLambda0;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 13

    const-string v0, "event"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1a

    if-eq v0, v2, :cond_17

    const/4 v3, 0x3

    const/4 v4, 0x2

    if-eq v0, v4, :cond_0

    if-eq v0, v3, :cond_17

    goto/16 :goto_11

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isThumbOnDragging:Z

    if-eqz v0, :cond_1c

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->IS_HIOS:Z

    if-eqz v0, :cond_14

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v5, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTouchDownPosition:F

    sub-float/2addr v0, v5

    float-to-double v5, v0

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    double-to-float v0, v5

    invoke-static {v2}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v5

    int-to-float v5, v5

    cmpl-float v0, v0, v5

    if-lez v0, :cond_1c

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentPointerPosition:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calThumbCxWhenSeekStepSection(F)F

    move-result v0

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    sub-float/2addr v5, v0

    iget v7, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutWidth:I

    neg-int v7, v7

    div-int/2addr v7, v4

    int-to-float v7, v7

    cmpl-float v5, v5, v7

    if-ltz v5, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    sub-float/2addr v5, v0

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_2

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    sub-float/2addr v5, v0

    iget v7, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutWidth:I

    div-int/2addr v7, v4

    int-to-float v7, v7

    cmpg-float v5, v5, v7

    if-gtz v5, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    sub-float/2addr v5, v0

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_2

    :goto_0
    move v5, v2

    goto :goto_1

    :cond_2
    move v5, v1

    :goto_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    invoke-virtual {p0, v6}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calculateProgress(F)F

    move-result v6

    iget v7, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    sub-float/2addr v6, v7

    iget v7, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDelta:F

    div-float/2addr v6, v7

    iget v7, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    int-to-float v7, v7

    mul-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iget v7, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSection:I

    if-eq v6, v7, :cond_a

    iget-boolean v7, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isTouchMove:Z

    if-eqz v7, :cond_3

    if-nez v5, :cond_4

    :cond_3
    if-nez v7, :cond_a

    :cond_4
    if-eqz v7, :cond_5

    move v9, v0

    goto :goto_4

    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget v4, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLeft:F

    cmpg-float v5, v3, v4

    if-gez v5, :cond_6

    :goto_2
    move v3, v4

    goto :goto_3

    :cond_6
    iget v4, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRight:F

    cmpl-float v5, v3, v4

    if-lez v5, :cond_7

    goto :goto_2

    :cond_7
    :goto_3
    move v9, v3

    :goto_4
    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calculateProgress(F)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    iput v6, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSection:I

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_5

    :cond_8
    iput v9, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mToThumbCenterX:F

    goto :goto_6

    :cond_9
    :goto_5
    iget v8, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    const-wide/16 v10, 0xc8

    const/4 v12, 0x0

    move-object v7, p0

    invoke-virtual/range {v7 .. v12}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->startThumbIntervalAnimationHios(FFJZ)V

    :goto_6
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->onVibrate()V

    goto/16 :goto_e

    :cond_a
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_9

    :cond_b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLeft:F

    cmpg-float v4, v0, v3

    if-gez v4, :cond_c

    :goto_7
    move v0, v3

    goto :goto_8

    :cond_c
    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRight:F

    cmpl-float v4, v0, v3

    if-lez v4, :cond_d

    goto :goto_7

    :cond_d
    :goto_8
    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mToThumbCenterX:F

    goto :goto_e

    :cond_e
    :goto_9
    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isTouchMove:Z

    if-nez v0, :cond_11

    iget v6, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLeft:F

    cmpg-float v4, v0, v3

    if-gez v4, :cond_f

    :goto_a
    move v7, v3

    goto :goto_b

    :cond_f
    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRight:F

    cmpl-float v4, v0, v3

    if-lez v4, :cond_10

    goto :goto_a

    :cond_10
    move v7, v0

    :goto_b
    const-wide/16 v8, 0xc8

    const/4 v10, 0x0

    move-object v5, p0

    invoke-virtual/range {v5 .. v10}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->startThumbIntervalAnimationHios(FFJZ)V

    goto :goto_e

    :cond_11
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentPointerPosition:F

    iget v5, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLastPointerPosition:F

    sub-float/2addr v0, v5

    int-to-float v4, v4

    mul-float/2addr v0, v4

    int-to-float v3, v3

    div-float/2addr v0, v3

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    add-float/2addr v3, v0

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLeft:F

    cmpg-float v4, v3, v0

    if-gez v4, :cond_12

    :goto_c
    move v3, v0

    goto :goto_d

    :cond_12
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mRight:F

    cmpl-float v4, v3, v0

    if-lez v4, :cond_13

    goto :goto_c

    :cond_13
    :goto_d
    iput v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    invoke-virtual {p0, v3}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calculateProgress(F)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :goto_e
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentPointerPosition:F

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLastPointerPosition:F

    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isTouchMove:Z

    goto/16 :goto_11

    :cond_14
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calThumbCxWhenSeekStepSection(F)F

    move-result v0

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mPreThumbCenterX:F

    cmpg-float v3, v0, v3

    if-nez v3, :cond_15

    move v3, v2

    goto :goto_f

    :cond_15
    move v3, v1

    :goto_f
    if-nez v3, :cond_16

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mPreThumbCenterX:F

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    move v0, v2

    goto :goto_10

    :cond_16
    move v0, v1

    :goto_10
    if-eqz v0, :cond_1c

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calculateProgress(F)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    invoke-static {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calculateCurrentSection$default(Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSection:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->onVibrate()V

    goto/16 :goto_11

    :cond_17
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isThumbOnDragging:Z

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->IS_HIOS:Z

    if-eqz v0, :cond_19

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calculateProgress(F)F

    move-result v0

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->min:F

    sub-float/2addr v0, v3

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDelta:F

    div-float/2addr v0, v3

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    int-to-float v3, v3

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p0, v3}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calThumbCxWhenSeekStepSection(F)F

    move-result v6

    invoke-virtual {p0, v6}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calculateProgress(F)F

    move-result v3

    iput v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mFinalProgress:I

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSection:I

    if-eq v3, v0, :cond_18

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSection:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->onVibrate()V

    :cond_18
    iget v5, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    const-wide/16 v7, 0xfa

    const/4 v9, 0x1

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->startThumbIntervalAnimationHios(FFJZ)V

    goto :goto_11

    :cond_19
    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mFinalProgress:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->onVibrate()V

    goto :goto_11

    :cond_1a
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isThumbOnDragging:Z

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isTouchMove:Z

    if-eqz v0, :cond_1c

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->IS_HIOS:Z

    if-eqz v0, :cond_1b

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mLastPointerPosition:F

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTouchDownPosition:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    sub-float/2addr v0, v3

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    iget v7, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    const-wide/16 v8, 0xc8

    const/4 v10, 0x0

    move-object v5, p0

    move v6, v7

    invoke-virtual/range {v5 .. v10}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->startThumbIntervalAnimationHios(FFJZ)V

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calculateProgress(F)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    invoke-static {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calculateCurrentSection$default(Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSection:I

    goto :goto_11

    :cond_1b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calThumbCxWhenSeekStepSection(F)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mPreThumbCenterX:F

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbCenterX:F

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calculateProgress(F)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    invoke-static {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calculateCurrentSection$default(Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSection:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_1c
    :goto_11
    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isThumbOnDragging:Z

    if-nez v0, :cond_1d

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_1e

    :cond_1d
    move v1, v2

    :cond_1e
    return v1
.end method

.method public final onVibrate()V
    .locals 4

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mVibrateAble:Z

    if-nez v0, :cond_0

    const/4 p0, 0x0

    const-string v0, "vibrate Able is false"

    invoke-static {p0, v0}, Loneid/c;->v(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->IS_4D_VIBRATE_OPT_SUPPORT:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->IS_AFTER_1610:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mVibrateRunnable:Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$$ExternalSyntheticLambda0;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object p0

    const-wide/16 v2, 0x32

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method public final setCustomSectionTextArray(Lkotlin/jvm/functions/Function2;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function2;",
            ")V"
        }
    .end annotation

    const-string v0, "onCustomize"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    invoke-interface {p1, v0, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/SparseArray;

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    if-ltz p1, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionTextArray:Landroid/util/SparseArray;

    const-string v2, ""

    invoke-virtual {v1, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_0
    if-eq v0, p1, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setMFinalProgress(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mFinalProgress:I

    return-void
.end method

.method public final setOnProgressChangedListener(Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$OnProgressChangedListener;)V
    .locals 0

    return-void
.end method

.method public final setProgress(F)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDelta:F

    div-float/2addr p1, v0

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    int-to-float v0, v0

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-float p1, p1

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mDelta:F

    mul-float/2addr p1, v0

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSectionCount:I

    int-to-float v0, v0

    div-float/2addr p1, v0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->progressFloat:F

    invoke-static {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->calculateCurrentSection$default(Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSection:I

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public final setSecondTrackColor(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSecondTrackColor:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mSecondTrackColor:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setThumbInsideColor(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbInsideColor:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbInsideColor:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setThumbInsideUnAbleColorHios(I)V
    .locals 0

    return-void
.end method

.method public final setThumbOutColor(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutColor:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbOutColor:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setTrackColor(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackColor:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mTrackColor:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setVibrateAble(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mVibrateAble:Z

    return-void
.end method

.method public final startThumbIntervalAnimationHios(FFJZ)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->isCenterXAnimation:Z

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    :goto_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->createThumbIntervalAnimatorHios()Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    goto :goto_1

    :cond_0
    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    goto :goto_0

    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mFromThumbCenterX:F

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mToThumbCenterX:F

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentSourceTrackWidth:F

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mFromTrackWidth:F

    iput-boolean p5, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mFromUpEvent:Z

    iget p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mCurrentScaleFactor:F

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mFromScaleFactor:F

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mThumbIntervalAnimator:Landroid/animation/ValueAnimator;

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
