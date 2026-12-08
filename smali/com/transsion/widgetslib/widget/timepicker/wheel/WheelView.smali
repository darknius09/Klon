.class public Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;
.super Landroid/view/View;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/view/View;"
    }
.end annotation


# static fields
.field public static final DEFAULT_DIVIDER_HEIGHT:F

.field public static final DEFAULT_LINE_SPACING:F

.field public static sGlobalKeyboardShowing:Z


# instance fields
.field public isCurved:Z

.field public isCyclic:Z

.field public isResetSelectedPosition:Z

.field public isShowDivider:Z

.field public isSoundEffect:Z

.field public mAmPmMaxDownPull:F

.field public mAmPmMaxUpPull:F

.field public mAnimatorAmpmReset:Landroid/animation/ValueAnimator;

.field public mAudioManager:Landroid/media/AudioManager;

.field public mBgColor:I

.field public mCamera:Landroid/graphics/Camera;

.field public mCenterY:I

.field public mCurrentScrollPosition:I

.field public mCurvedArcDirection:I

.field public mCurvedArcDirectionFactor:F

.field public mCurvedBoldForSelectedItemTypeface:Landroid/graphics/Typeface;

.field public mCurvedNormalItemTypeface:Landroid/graphics/Typeface;

.field public mCustomContentDescription:Ljava/lang/String;

.field public mDataList:Ljava/util/List;

.field public mDayWheel:Z

.field public mDividerCap:Landroid/graphics/Paint$Cap;

.field public mDividerColor:I

.field public mDividerPaddingForWrap:F

.field public mDividerSize:F

.field public mDividerType:I

.field public mDownStartTime:J

.field public mDownTouchMoveY:F

.field public mDownTouchScrollOffsetY:F

.field public mDownTouchY:F

.field public mDrawRect:Landroid/graphics/Rect;

.field public mEditingEnabled:Z

.field public mEditingText:Ljava/lang/String;

.field public mFontMetrics:Landroid/graphics/Paint$FontMetrics;

.field public mFullDeltaRatio:F

.field public mHourWheel:Z

.field public mInputMethodManager:Landroid/view/inputmethod/InputMethodManager;

.field public mIs24Format:Z

.field public mIsAmPmWheel:Z

.field public mIsCurvedBoldForSelectedItem:Z

.field public volatile mIsEditing:Z

.field public mIsFirstInput:Z

.field public mIsNeedMaxPull:Z

.field public mIsTouchStatus:Z

.field public mKeyboardShowing:Z

.field public mLineSpacing:F

.field public mMatrix:Landroid/graphics/Matrix;

.field public mMaxFlingVelocity:I

.field public mMaxScrollY:I

.field public mMinFlingVelocity:I

.field public mMinScrollY:I

.field public mMinuteWheel:Z

.field public mNeedFling:Z

.field public mNeedMaxDownPull:F

.field public mNeedMaxUpPull:F

.field public mOnInputInvalidListener:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnInputInvalidListener;

.field public mOnWheelChangedListener:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnWheelChangedListener;

.field public final mPaint:Landroid/graphics/Paint;

.field public mPreOffsetY:I

.field public mRefractRatio:F

.field public mScrollOffsetY:F

.field public mScrolledY:F

.field public mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

.field public final mScrollerRun:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$1;

.field public final mSecondPaint:Landroid/graphics/Paint;

.field public mSelectedItemPosition:I

.field public final mSelectedPaint:Landroid/graphics/Paint;

.field public mSelectedRectColor:I

.field public mSoundHelper:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;

.field public mSpecialOffsetTop:I

.field public mTextAlign:I

.field public mTextBoundaryMargin:F

.field public mTextSecondColor:I

.field public mTextSelectColor:I

.field public mTextSizeSecond:I

.field public mTextSizeSelect:I

.field public mTotalHeight:I

.field public mVelocityTracker:Landroid/view/VelocityTracker;

.field public mVisibleItems:I

.field public mWheelHeight:I

.field public mWheelWidth:I

.field public mYearWheel:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    sput v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->DEFAULT_LINE_SPACING:F

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x2

    const/high16 v3, 0x41700000    # 15.0f

    invoke-static {v2, v3, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    sput v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->DEFAULT_DIVIDER_HEIGHT:F

    const/4 v0, 0x0

    sput-boolean v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->sGlobalKeyboardShowing:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 10

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSecondPaint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    iput-object v5, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerCap:Landroid/graphics/Paint$Cap;

    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCurved:Z

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v5, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isResetSelectedPosition:Z

    const/4 v5, 0x0

    iput v5, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    iput v5, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrolledY:F

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isSoundEffect:Z

    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsFirstInput:Z

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    new-instance v6, Landroid/text/TextPaint;

    invoke-direct {v6, v2}, Landroid/text/TextPaint;-><init>(I)V

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mNeedFling:Z

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsAmPmWheel:Z

    iput v5, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mFullDeltaRatio:F

    const/16 v6, 0x18

    iput v6, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSpecialOffsetTop:I

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mPreOffsetY:I

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    const-string v6, ""

    iput-object v6, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingEnabled:Z

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mKeyboardShowing:Z

    new-instance v6, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$1;

    invoke-direct {v6, p0, v2}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$1;-><init>(Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;I)V

    iput-object v6, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollerRun:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$1;

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->isRtl()Z

    iput v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextAlign:I

    iput v5, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextBoundaryMargin:F

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    sget-object v7, Landroidx/core/app/ActivityCompat;->sLock:Ljava/lang/Object;

    const v7, 0x7f060369

    invoke-static {p1, v7}, Landroidx/core/content/ContextCompat$Api23Impl;->getColor(Landroid/content/Context;I)I

    move-result v7

    iput v7, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSelectColor:I

    const v7, 0x7f060350

    invoke-static {p1, v7}, Landroidx/core/content/ContextCompat$Api23Impl;->getColor(Landroid/content/Context;I)I

    const v7, 0x7f060348

    invoke-virtual {p1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v8

    const v9, 0x7f040423

    invoke-static {v9, v8, p1}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result v8

    iput v8, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSecondColor:I

    invoke-virtual {p1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v7

    invoke-static {v9, v7, p1}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    const v7, 0x7f0600bf

    invoke-static {p1, v7}, Landroidx/core/content/ContextCompat$Api23Impl;->getColor(Landroid/content/Context;I)I

    move-result v7

    iput v7, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mBgColor:I

    const v7, 0x7f04059c

    filled-new-array {v7}, [I

    move-result-object v7

    invoke-virtual {p1, p2, v7}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    const v7, 0x7f0703ef

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    invoke-virtual {p2, v0, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v7

    iput v7, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelWidth:I

    const v7, 0x7f0703e4

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    iput v8, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    const p2, 0x7f0703e9

    invoke-virtual {v6, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    invoke-virtual {v6, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSizeSecond:I

    const p2, 0x7f0703eb

    invoke-virtual {v6, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSizeSelect:I

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    const p2, 0x7f0703e5

    invoke-virtual {v6, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    iget-boolean p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCurved:Z

    if-eqz p2, :cond_0

    iget p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSizeSecond:I

    int-to-float p2, p2

    const v7, 0x3faf5c29    # 1.37f

    mul-float/2addr p2, v7

    goto :goto_0

    :cond_0
    iget p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSizeSecond:I

    int-to-float p2, p2

    :goto_0
    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSecondColor:I

    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSizeSecond:I

    int-to-float p2, p2

    invoke-virtual {v4, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    sget p2, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->DEFAULT_LINE_SPACING:F

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mLineSpacing:F

    const/4 p2, 0x5

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mVisibleItems:I

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mVisibleItems:I

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurrentScrollPosition:I

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCyclic:Z

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isShowDivider:Z

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerType:I

    sget p2, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->DEFAULT_DIVIDER_HEIGHT:F

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerSize:F

    iget p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSelectColor:I

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerColor:I

    iput v5, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerPaddingForWrap:F

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedRectColor:I

    iput v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurvedArcDirection:I

    const/high16 p2, 0x3f400000    # 0.75f

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurvedArcDirectionFactor:F

    const/high16 p2, 0x3f800000    # 1.0f

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mRefractRatio:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x41000000    # 8.0f

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-static {v2, p2, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSpecialOffsetTop:I

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v3

    iput v3, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMaxFlingVelocity:I

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMinFlingVelocity:I

    new-instance p2, Landroid/view/animation/OvershootInterpolator;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {p2, v3}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    new-instance v3, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    invoke-direct {v3, p1, p2}, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;-><init>(Landroid/content/Context;Landroid/view/animation/OvershootInterpolator;)V

    iput-object v3, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDrawRect:Landroid/graphics/Rect;

    new-instance p2, Landroid/graphics/Camera;

    invoke-direct {p2}, Landroid/graphics/Camera;-><init>()V

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCamera:Landroid/graphics/Camera;

    new-instance p2, Landroid/graphics/Matrix;

    invoke-direct {p2}, Landroid/graphics/Matrix;-><init>()V

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->calculateTextSize()V

    iget p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextAlign:I

    if-eqz p2, :cond_2

    const/4 v3, 0x2

    if-eq p2, v3, :cond_1

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    goto :goto_1

    :cond_1
    sget-object p2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    goto :goto_1

    :cond_2
    sget-object p2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    :goto_1
    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const-string p2, "input_method"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mInputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    new-instance p1, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$1;

    invoke-direct {p1, p0, v0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$1;-><init>(Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p0, v2}, Landroid/view/View;->setFocusable(Z)V

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget-object p1, p1, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mSpring:Landroidx/dynamicanimation/animation/SpringAnimation;

    new-instance p2, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$2;

    invoke-direct {p2, v0, p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$2;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroidx/dynamicanimation/animation/SpringAnimation;->addUpdateListener(Landroidx/dynamicanimation/animation/DynamicAnimation$OnAnimationUpdateListener;)V

    return-void
.end method

.method private getCurrentPosition()I
    .locals 2

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gez v1, :cond_1

    iget v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    sub-float/2addr v0, v1

    goto :goto_0

    :cond_1
    iget v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    add-float/2addr v0, v1

    :goto_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->dividedItemHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    iget-boolean v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCyclic:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v0, v1

    if-gez v0, :cond_4

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    add-int/2addr v0, p0

    goto :goto_1

    :cond_2
    if-gez v0, :cond_3

    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-le v0, v1, :cond_4

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 v0, p0, -0x1

    :cond_4
    :goto_1
    return v0
.end method

.method private getCurrentSelectedValue()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    if-ltz v2, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_0

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_0
    return-object v1
.end method


# virtual methods
.method public final abortFinishScroll()V
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalX:I

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrX:I

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalY:I

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrY:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    :cond_0
    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mSpring:Landroidx/dynamicanimation/animation/SpringAnimation;

    if-eqz p0, :cond_1

    iget-boolean v0, p0, Landroidx/dynamicanimation/animation/SpringAnimation;->mRunning:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroidx/dynamicanimation/animation/SpringAnimation;->cancel()V

    :cond_1
    return-void
.end method

.method public final calculateDrawStart()V
    .locals 2

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextAlign:I

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    div-int/2addr v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    :goto_0
    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mFontMetrics:Landroid/graphics/Paint$FontMetrics;

    iget v0, p0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget p0, p0, Landroid/graphics/Paint$FontMetrics;->descent:F

    return-void
.end method

.method public final calculateLimitY()V
    .locals 2

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCyclic:Z

    if-eqz v0, :cond_0

    const/high16 v1, -0x80000000

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMinScrollY:I

    if-eqz v0, :cond_1

    const v0, 0x7fffffff

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iget v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    mul-int/2addr v0, v1

    :goto_1
    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMaxScrollY:I

    return-void
.end method

.method public final calculateTextSize()V
    .locals 2

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSizeSelect:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mFontMetrics:Landroid/graphics/Paint$FontMetrics;

    return-void
.end method

.method public final dividedItemHeight()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    :goto_0
    return p0
.end method

.method public final doScroll(F)V
    .locals 2

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    iget-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCyclic:Z

    if-nez p1, :cond_1

    iget p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMinScrollY:I

    int-to-float v1, p1

    cmpg-float v1, v0, v1

    if-gez v1, :cond_0

    :goto_0
    int-to-float p1, p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    goto :goto_1

    :cond_0
    iget p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMaxScrollY:I

    int-to-float v1, p1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public final drawItem2(Landroid/graphics/Canvas;Landroid/graphics/Paint;IFFIF)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move/from16 v9, p3

    move/from16 v10, p6

    invoke-virtual {v0, v9}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getDataByIndex(I)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_0

    return-void

    :cond_0
    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    const/16 v12, 0x30

    const/4 v13, 0x2

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/high16 v16, 0x40000000    # 2.0f

    const/high16 v17, 0x3f000000    # 0.5f

    if-eqz v1, :cond_3

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCurved:Z

    if-eqz v1, :cond_3

    if-nez v10, :cond_3

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0403db

    const v3, 0x7f060273

    invoke-static {v1, v2, v3}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result v1

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/transsion/widgetscore/utils/CoreUtils;->mOsType:[Ljava/lang/String;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/2addr v1, v12

    const/16 v2, 0x20

    if-ne v1, v2, :cond_1

    move v1, v14

    goto :goto_0

    :cond_1
    move v1, v15

    :goto_0
    if-eqz v1, :cond_2

    const/16 v1, 0x4c

    goto :goto_1

    :cond_2
    const/16 v1, 0x26

    :goto_1
    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v8, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    sub-float v3, p5, v2

    mul-float v3, v3, v17

    add-float v3, v3, p4

    add-float/2addr v3, v2

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Paint;->ascent()F

    move-result v2

    add-float/2addr v2, v3

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Paint;->descent()F

    move-result v4

    add-float/2addr v4, v3

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v13}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v1

    div-float v5, v5, v16

    sub-float/2addr v5, v3

    add-float/2addr v1, v5

    mul-float v18, v3, v16

    add-float v18, v18, v1

    sub-float v19, v2, v3

    add-float v20, v3, v4

    move-object/from16 v1, p1

    move v2, v5

    move/from16 v3, v19

    move/from16 v4, v18

    move/from16 v5, v20

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_3
    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_9

    if-nez v10, :cond_9

    iget v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    if-ne v9, v1, :cond_9

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    if-nez v1, :cond_4

    const-string v1, ""

    :cond_4
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-static {v3}, Ljava/text/DecimalFormatSymbols;->getInstance(Ljava/util/Locale;)Ljava/text/DecimalFormatSymbols;

    move-result-object v3

    invoke-virtual {v3}, Ljava/text/DecimalFormatSymbols;->getZeroDigit()C

    move-result v3

    if-eq v3, v12, :cond_7

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    :goto_2
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v15, v5, :cond_6

    invoke-virtual {v1, v15}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v12, :cond_5

    const/16 v6, 0x39

    if-gt v5, v6, :cond_5

    add-int/lit8 v5, v5, -0x30

    add-int/2addr v5, v3

    int-to-char v5, v5

    :cond_5
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    :cond_6
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_7
    new-instance v3, Landroid/graphics/Paint;

    iget-object v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedPaint:Landroid/graphics/Paint;

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iget v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSelectColor:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSizeSelect:I

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v3}, Landroid/graphics/Paint;->getTextSize()F

    move-result v4

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    sub-float v6, p5, v4

    mul-float v6, v6, v17

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v5

    cmpl-float v5, v0, v2

    if-lez v5, :cond_8

    mul-float v2, v0, v17

    :cond_8
    add-float v0, p4, v6

    add-float/2addr v0, v4

    invoke-virtual {v7, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    :cond_9
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Paint;->getTextSize()F

    move-result v1

    invoke-virtual {v8, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    sub-float v4, p5, v1

    mul-float v4, v4, v17

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v3

    cmpg-float v6, v5, v2

    if-gez v6, :cond_a

    new-instance v5, Landroid/text/TextPaint;

    invoke-direct {v5, v8}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v6

    int-to-float v6, v6

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v11, v5, v6, v9}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v3

    :cond_a
    cmpl-float v3, v5, v2

    if-lez v3, :cond_b

    mul-float v5, v5, v17

    goto :goto_3

    :cond_b
    move v5, v2

    :goto_3
    add-float v3, p4, v4

    add-float/2addr v3, v1

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCurved:Z

    if-eqz v1, :cond_19

    iget v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mFullDeltaRatio:F

    cmpl-float v4, v1, v2

    if-eqz v4, :cond_19

    const/high16 v4, 0x3f800000    # 1.0f

    div-float v1, p7, v1

    sub-float/2addr v4, v1

    invoke-static/range {p6 .. p6}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget v6, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSpecialOffsetTop:I

    div-int/lit8 v9, v6, 0x2

    if-nez v1, :cond_c

    rsub-int/lit8 v9, v9, 0x0

    int-to-float v6, v6

    mul-float/2addr v6, v4

    float-to-int v6, v6

    add-int/2addr v9, v6

    int-to-float v6, v9

    goto :goto_6

    :cond_c
    if-ne v1, v14, :cond_f

    const/4 v12, -0x1

    if-ne v10, v12, :cond_d

    move v14, v6

    goto :goto_4

    :cond_d
    neg-int v14, v6

    :goto_4
    int-to-float v6, v6

    mul-float/2addr v6, v4

    float-to-int v6, v6

    if-ne v10, v12, :cond_e

    sub-int/2addr v14, v6

    invoke-static {v14, v9}, Ljava/lang/Math;->min(II)I

    move-result v6

    goto :goto_5

    :cond_e
    add-int/2addr v14, v6

    neg-int v6, v9

    invoke-static {v14, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    :goto_5
    int-to-float v6, v6

    goto :goto_6

    :cond_f
    move v6, v2

    :goto_6
    sub-float/2addr v3, v6

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float v6, v6, v16

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Paint;->descent()F

    move-result v9

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Paint;->ascent()F

    move-result v12

    add-float/2addr v12, v9

    div-float v12, v12, v16

    add-float/2addr v12, v3

    int-to-float v9, v1

    const v14, 0x3e4ccccd    # 0.2f

    mul-float/2addr v9, v14

    const v18, 0x3dcccccd    # 0.1f

    if-gtz v10, :cond_10

    sub-float v9, v9, v18

    goto :goto_7

    :cond_10
    add-float v9, v9, v18

    :goto_7
    mul-float/2addr v14, v4

    if-gtz v10, :cond_11

    add-float/2addr v9, v14

    goto :goto_8

    :cond_11
    sub-float/2addr v9, v14

    :goto_8
    const/high16 v14, 0x43d20000    # 420.0f

    mul-float/2addr v14, v9

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v14

    if-gtz v10, :cond_12

    const/high16 v18, 0x430c0000    # 140.0f

    goto :goto_9

    :cond_12
    const/high16 v18, -0x3cf40000    # -140.0f

    :goto_9
    mul-float v9, v9, v18

    iget-object v15, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCamera:Landroid/graphics/Camera;

    invoke-virtual {v15}, Landroid/graphics/Camera;->save()V

    iget-object v15, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCamera:Landroid/graphics/Camera;

    invoke-virtual {v15, v2, v2, v14}, Landroid/graphics/Camera;->translate(FFF)V

    iget-object v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCamera:Landroid/graphics/Camera;

    invoke-virtual {v2, v9}, Landroid/graphics/Camera;->rotateX(F)V

    iget-object v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCamera:Landroid/graphics/Camera;

    iget-object v9, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v9}, Landroid/graphics/Camera;->getMatrix(Landroid/graphics/Matrix;)V

    iget-object v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCamera:Landroid/graphics/Camera;

    invoke-virtual {v2}, Landroid/graphics/Camera;->restore()V

    iget-object v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v9

    neg-int v9, v9

    int-to-float v9, v9

    div-float v9, v9, v16

    neg-float v14, v12

    invoke-virtual {v2, v9, v14}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    iget-object v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v6, v12}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-object v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v7, v2}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    mul-int/lit8 v2, v1, 0x54

    const/16 v6, 0xff

    rsub-int v2, v2, 0xff

    if-gtz v10, :cond_13

    add-int/lit8 v2, v2, 0x2a

    goto :goto_a

    :cond_13
    add-int/lit8 v2, v2, -0x2a

    :goto_a
    const/high16 v9, 0x42a80000    # 84.0f

    mul-float/2addr v4, v9

    float-to-int v4, v4

    if-gtz v10, :cond_14

    sub-int/2addr v2, v4

    goto :goto_b

    :cond_14
    add-int/2addr v2, v4

    :goto_b
    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/16 v4, 0x4b

    if-gt v2, v4, :cond_15

    const/4 v2, 0x0

    :cond_15
    iget v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSelectColor:I

    and-int/2addr v4, v6

    add-int/lit16 v6, v4, -0x99

    div-int/2addr v6, v13

    mul-int/2addr v6, v1

    sub-int/2addr v4, v6

    invoke-static {v2, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Paint;->getColor()I

    move-result v1

    const v2, 0xffffff

    and-int/2addr v1, v2

    if-nez v1, :cond_16

    const/4 v14, 0x1

    goto :goto_c

    :cond_16
    const/4 v14, 0x0

    :goto_c
    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsCurvedBoldForSelectedItem:Z

    if-eqz v1, :cond_17

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSecondPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    :cond_17
    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSecondPaint:Landroid/graphics/Paint;

    if-eqz v14, :cond_18

    iget-object v0, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurvedBoldForSelectedItemTypeface:Landroid/graphics/Typeface;

    goto :goto_d

    :cond_18
    iget-object v0, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurvedNormalItemTypeface:Landroid/graphics/Typeface;

    :goto_d
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {v7, v11, v5, v3, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    :cond_19
    invoke-virtual {v7, v11, v5, v3, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public final findIndexByText(Ljava/lang/String;)I
    .locals 3

    const/4 v0, -0x1

    if-eqz p1, :cond_2

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    iget-object v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getDataText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0
.end method

.method public final finishEditing()V
    .locals 3

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mInputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mKeyboardShowing:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mKeyboardShowing:Z

    sput-boolean v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->sGlobalKeyboardShowing:Z

    invoke-virtual {p0}, Landroid/view/View;->clearFocus()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsFirstInput:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final finishOtherWheelsEditing()V
    .locals 5

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v4, v3, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;

    if-eqz v4, :cond_1

    if-eq v3, p0, :cond_1

    check-cast v3, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;

    iget-boolean v4, v3, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    if-eqz v4, :cond_1

    iget-boolean v4, v3, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    if-nez v4, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v3}, Landroid/view/View;->clearFocus()V

    invoke-virtual {v3, v1}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    iput-boolean v1, v3, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    const-string v4, ""

    iput-object v4, v3, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsFirstInput:Z

    invoke-virtual {v3}, Landroid/view/View;->invalidate()V

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public getContentDescription()Ljava/lang/CharSequence;
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "GetContentDescriptionOverride"
        }
    .end annotation

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCustomContentDescription:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCustomContentDescription:Ljava/lang/String;

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getSelectedItemPosition()I

    move-result v0

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    if-ltz v0, :cond_3

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    if-le v0, v1, :cond_2

    goto :goto_0

    :cond_2
    move v2, v3

    :cond_3
    :goto_0
    if-nez v2, :cond_4

    invoke-super {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    :cond_4
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getSelectedItemPosition()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getDataByIndex(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getCurvedArcDirection()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurvedArcDirection:I

    return p0
.end method

.method public getCurvedArcDirectionFactor()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurvedArcDirectionFactor:F

    return p0
.end method

.method public getCurvedBoldForSelectedItemTypeface()Landroid/graphics/Typeface;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurvedBoldForSelectedItemTypeface:Landroid/graphics/Typeface;

    return-object p0
.end method

.method public getCurvedNormalItemTypeface()Landroid/graphics/Typeface;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurvedNormalItemTypeface:Landroid/graphics/Typeface;

    return-object p0
.end method

.method public getCurvedRefractRatio()F
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mRefractRatio:F

    return p0
.end method

.method public getCustomContentDescription()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCustomContentDescription:Ljava/lang/String;

    return-object p0
.end method

.method public getData()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    return-object p0
.end method

.method public final getDataByIndex(I)Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    iget-boolean v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCyclic:Z

    if-eqz v2, :cond_2

    rem-int/2addr p1, v0

    if-gez p1, :cond_1

    add-int/2addr p1, v0

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getDataText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    if-ltz p1, :cond_3

    if-ge p1, v0, :cond_3

    goto :goto_0

    :cond_3
    :goto_1
    return-object v1
.end method

.method public final getDataText(Ljava/lang/Object;)Ljava/lang/String;
    .locals 4

    const-string v0, ""

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_3

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-boolean v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mHourWheel:Z

    const-string v2, "%02d"

    const-string v3, "%d"

    if-eqz v1, :cond_1

    iget-boolean p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIs24Format:Z

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_1
    iget-boolean p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMinuteWheel:Z

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    move-object v2, v3

    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, v2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    instance-of p0, p1, Ljava/lang/String;

    if-eqz p0, :cond_4

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_4
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getDividerCap()Landroid/graphics/Paint$Cap;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerCap:Landroid/graphics/Paint$Cap;

    return-object p0
.end method

.method public getDividerColor()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerColor:I

    return p0
.end method

.method public getDividerHeight()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerSize:F

    return p0
.end method

.method public getDividerPaddingForWrap()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerPaddingForWrap:F

    return p0
.end method

.method public getDividerType()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerType:I

    return p0
.end method

.method public getLineSpacing()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mLineSpacing:F

    return p0
.end method

.method public getOnItemSelectedListener()Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnItemSelectedListener;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnItemSelectedListener;"
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public getOnWheelChangedListener()Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnWheelChangedListener;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mOnWheelChangedListener:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnWheelChangedListener;

    return-object p0
.end method

.method public getPlayVolume()F
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSoundHelper:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;->mPlayVolume:F

    :goto_0
    return p0
.end method

.method public getRefractRatio()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mRefractRatio:F

    return p0
.end method

.method public getSecondPaint()Landroid/graphics/Paint;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSecondPaint:Landroid/graphics/Paint;

    return-object p0
.end method

.method public getSelectedItemData()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    iget-object v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-eqz v2, :cond_1

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_2

    iget-object v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_2

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_3

    if-gez v0, :cond_3

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    move v0, v1

    :goto_1
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    goto :goto_2

    :cond_3
    const/4 p0, 0x0

    :goto_2
    return-object p0
.end method

.method public getSelectedItemPosition()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    return p0
.end method

.method public getSelectedPaint()Landroid/graphics/Paint;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedPaint:Landroid/graphics/Paint;

    return-object p0
.end method

.method public getSelectedRectColor()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedRectColor:I

    return p0
.end method

.method public getTextAlign()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextAlign:I

    return p0
.end method

.method public getTextBoundaryMargin()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextBoundaryMargin:F

    return p0
.end method

.method public getTextSecondColor()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSecondColor:I

    return p0
.end method

.method public getTextSelectColor()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSelectColor:I

    return p0
.end method

.method public getTextSizeSecond()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSizeSecond:I

    return p0
.end method

.method public getTextSizeSelect()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSizeSelect:I

    return p0
.end method

.method public getTypeface()Landroid/graphics/Typeface;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method public getVisibleItems()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mVisibleItems:I

    return p0
.end method

.method public getWheelHeight()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    return p0
.end method

.method public final handleSmartDigitInput(C)V
    .locals 8

    add-int/lit8 p1, p1, -0x30

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMinuteWheel:Z

    const-string v1, "%02d"

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    rem-int/lit8 v0, v0, 0xa

    mul-int/lit8 v0, v0, 0xa

    add-int/2addr v0, p1

    const/16 v2, 0x3b

    if-gt v0, v2, :cond_1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    goto/16 :goto_b

    :cond_2
    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDayWheel:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string v4, ""

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsFirstInput:Z

    if-eqz v0, :cond_3

    iput-object v4, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsFirstInput:Z

    :cond_3
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    if-lt p1, v3, :cond_1b

    const/16 v0, 0x9

    if-le p1, v0, :cond_4

    goto/16 :goto_b

    :cond_4
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->validateInput(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    :goto_1
    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    goto/16 :goto_b

    :cond_6
    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mYearWheel:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsFirstInput:Z

    if-eqz v0, :cond_7

    iput-object v4, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsFirstInput:Z

    :cond_7
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->validateInput(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_8
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_9

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->notifyInvalidInput()V

    goto/16 :goto_b

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->validateInput(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    :goto_2
    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    goto/16 :goto_b

    :cond_a
    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mHourWheel:Z

    if-eqz v0, :cond_1b

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIs24Format:Z

    const/16 v4, 0x17

    const/16 v5, 0xc

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v6, 0x2

    if-eqz v0, :cond_c

    if-gt p1, v6, :cond_b

    goto :goto_5

    :cond_b
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_6

    :cond_c
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-ne v0, v3, :cond_10

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    mul-int/lit8 v6, v0, 0xa

    add-int/2addr v6, p1

    iget-boolean v7, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIs24Format:Z

    if-eqz v7, :cond_e

    if-ltz v6, :cond_d

    if-gt v6, v4, :cond_d

    :goto_3
    move v4, v3

    goto :goto_4

    :cond_d
    move v4, v2

    goto :goto_4

    :cond_e
    if-lt v6, v3, :cond_d

    if-gt v6, v5, :cond_d

    goto :goto_3

    :goto_4
    if-eqz v4, :cond_f

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_6

    :cond_f
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {p0, p1, v3}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->jumpToMinuteWheel(IZ)V

    goto/16 :goto_b

    :cond_10
    if-gt p1, v6, :cond_11

    :goto_5
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    goto/16 :goto_b

    :cond_11
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_6
    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {p0, v2, v2}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->jumpToMinuteWheel(IZ)V

    goto/16 :goto_b

    :cond_12
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    if-gt p1, v3, :cond_13

    goto :goto_9

    :cond_13
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_a

    :cond_14
    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsFirstInput:Z

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-ne v0, v3, :cond_19

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    mul-int/lit8 v6, v0, 0xa

    add-int/2addr v6, p1

    if-nez v6, :cond_15

    const-string p1, "12"

    goto :goto_a

    :cond_15
    iget-boolean v7, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIs24Format:Z

    if-eqz v7, :cond_17

    if-ltz v6, :cond_16

    if-gt v6, v4, :cond_16

    :goto_7
    move v4, v3

    goto :goto_8

    :cond_16
    move v4, v2

    goto :goto_8

    :cond_17
    if-lt v6, v3, :cond_16

    if-gt v6, v5, :cond_16

    goto :goto_7

    :goto_8
    if-eqz v4, :cond_18

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_a

    :cond_18
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {p0, p1, v3}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->jumpToMinuteWheel(IZ)V

    goto :goto_b

    :cond_19
    if-gt p1, v3, :cond_1a

    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsFirstInput:Z

    :goto_9
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    goto :goto_b

    :cond_1a
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_a
    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {p0, v2, v2}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->jumpToMinuteWheel(IZ)V

    :cond_1b
    :goto_b
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->syncWheelPosition()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final invalidateIfYChanged()V
    .locals 2

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    iget v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrolledY:F

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_1

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrolledY:F

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mOnWheelChangedListener:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnWheelChangedListener;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->observeItemChanged()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_1
    return-void
.end method

.method public final isOtherWheelEditing()Z
    .locals 5

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    move v2, v1

    :goto_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v4, v3, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;

    if-eqz v4, :cond_0

    if-eq v3, p0, :cond_0

    check-cast v3, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;

    iget-boolean v3, v3, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public final jumpToMinuteWheel(IZ)V
    .locals 4

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->syncWheelPosition()V

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_5

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;

    if-eqz v3, :cond_4

    check-cast v2, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;

    iget-boolean v3, v2, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMinuteWheel:Z

    if-eqz v3, :cond_4

    const/4 v0, 0x1

    sput-boolean v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->sGlobalKeyboardShowing:Z

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mKeyboardShowing:Z

    const-string p0, "%02d"

    if-eqz p2, :cond_1

    iget-boolean p2, v2, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    if-eqz p2, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->finishOtherWheelsEditing()V

    iput-boolean v0, v2, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v2, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->showSoftKeyboardOptimized()V

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->syncWheelPosition()V

    invoke-virtual {v2}, Landroid/view/View;->invalidate()V

    goto :goto_2

    :cond_1
    iget-boolean p1, v2, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->finishOtherWheelsEditing()V

    iput-boolean v0, v2, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    invoke-direct {v2}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getCurrentSelectedValue()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_3
    const-string p0, "00"

    :goto_1
    iput-object p0, v2, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v2, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    invoke-virtual {v2}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->showSoftKeyboardOptimized()V

    invoke-virtual {v2}, Landroid/view/View;->invalidate()V

    goto :goto_2

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    :goto_2
    return-void
.end method

.method public final modifyScrollerPosition(FZ)F
    .locals 6

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    add-float/2addr v0, p1

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->dividedItemHeight()I

    move-result v1

    int-to-float v1, v1

    rem-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    div-int/lit8 v3, v2, 0x2

    int-to-float v3, v3

    cmpl-float v1, v1, v3

    const/4 v3, 0x0

    if-lez v1, :cond_1

    iget v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    cmpg-float v1, v1, v3

    if-gez v1, :cond_0

    neg-int v1, v2

    int-to-float v1, v1

    goto :goto_0

    :cond_0
    int-to-float v1, v2

    :goto_0
    sub-float/2addr v1, v0

    goto :goto_1

    :cond_1
    neg-float v1, v0

    :goto_1
    add-float/2addr p1, v1

    cmpg-float v0, p1, v3

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gez v0, :cond_2

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    add-float/2addr v0, p1

    iget v4, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMinScrollY:I

    int-to-float v4, v4

    cmpl-float v0, v0, v4

    if-ltz v0, :cond_2

    move v0, v2

    goto :goto_2

    :cond_2
    move v0, v1

    :goto_2
    cmpl-float v4, p1, v3

    if-lez v4, :cond_3

    iget v4, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    add-float/2addr v4, p1

    iget v5, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMaxScrollY:I

    int-to-float v5, v5

    cmpg-float v4, v4, v5

    if-gtz v4, :cond_3

    goto :goto_3

    :cond_3
    move v2, v1

    :goto_3
    if-nez v0, :cond_5

    if-eqz v2, :cond_4

    goto :goto_4

    :cond_4
    return v3

    :cond_5
    :goto_4
    if-eqz p2, :cond_6

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    float-to-int p0, p0

    float-to-int v0, p1

    iput v1, p2, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMode:I

    iput-boolean v1, p2, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    const/16 v2, 0x15e

    iput v2, p2, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDuration:I

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v4

    iput-wide v4, p2, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartTime:J

    iput v1, p2, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartX:I

    iput p0, p2, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartY:I

    iput v1, p2, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalX:I

    add-int/2addr p0, v0

    iput p0, p2, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalY:I

    int-to-float p0, v1

    iput p0, p2, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDeltaX:F

    int-to-float p0, v0

    iput p0, p2, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDeltaY:F

    iget p0, p2, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDuration:I

    int-to-float p0, p0

    const/high16 v0, 0x3f800000    # 1.0f

    div-float/2addr v0, p0

    iput v0, p2, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDurationReciprocal:F

    iput v3, p2, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFixedFlingValue:F

    :cond_6
    return p1
.end method

.method public final notifyInvalidInput()V
    .locals 5

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mOnInputInvalidListener:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnInputInvalidListener;

    if-eqz p0, :cond_2

    check-cast p0, Loneid/g;

    iget-object p0, p0, Loneid/g;->a:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;

    sget v0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->$r8$clinit:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mLimitType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const v0, 0x7f1101c6

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    const v0, 0x7f1101c8

    goto :goto_0

    :cond_1
    const v0, 0x7f1101c9

    :goto_0
    iget-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    new-instance v2, Landroid/widget/Toast;

    invoke-direct {v2, v1}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f06035d

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v0, 0x8

    invoke-static {v1, v0}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v4, 0x7f07023c

    invoke-virtual {p0, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    invoke-virtual {v1, v0, v0, p0, p0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 p0, 0x0

    invoke-virtual {v3, v1, p0, p0, p0}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const p0, 0x7f08022c

    invoke-virtual {v3, p0}, Landroid/view/View;->setBackgroundResource(I)V

    invoke-virtual {v2, v3}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    invoke-virtual {v2, v0}, Landroid/widget/Toast;->setDuration(I)V

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    :cond_2
    return-void
.end method

.method public final observeItemChanged()V
    .locals 9

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurrentScrollPosition:I

    invoke-direct {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getCurrentPosition()I

    move-result v1

    if-eq v0, v1, :cond_4

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mOnWheelChangedListener:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnWheelChangedListener;

    if-eqz v0, :cond_2

    iget v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrolledY:F

    iget v3, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMinScrollY:I

    int-to-float v3, v3

    cmpl-float v3, v2, v3

    if-ltz v3, :cond_0

    iget v3, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMaxScrollY:I

    int-to-float v3, v3

    cmpg-float v2, v2, v3

    if-lez v2, :cond_1

    :cond_0
    iget-boolean v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCyclic:Z

    if-nez v2, :cond_2

    :cond_1
    check-cast v0, Lcom/transsion/athena/hatnea/hatnea$athena;

    invoke-virtual {v0, v1}, Lcom/transsion/athena/hatnea/hatnea$athena;->onWheelItemChanged(I)V

    :cond_2
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSoundHelper:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isSoundEffect:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->setCurrentVolume()V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSoundHelper:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;

    iget-object v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;->mSoundPool:Landroid/media/SoundPool;

    if-eqz v2, :cond_3

    iget v3, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;->mSoundId:I

    if-eqz v3, :cond_3

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;->mPlayVolume:F

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    move v4, v5

    invoke-virtual/range {v2 .. v8}, Landroid/media/SoundPool;->play(IFFIIF)I

    :cond_3
    iput v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurrentScrollPosition:I

    iput v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsTouchStatus:Z

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :cond_4
    return-void
.end method

.method public final onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 1

    const/4 v0, 0x2

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const v0, 0x10000006

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    new-instance p1, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$5;

    invoke-direct {p1, p0, p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$5;-><init>(Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;Landroid/view/View;)V

    return-object p1
.end method

.method public final onDetachedFromWindow()V
    .locals 3

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSoundHelper:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;->mSoundPool:Landroid/media/SoundPool;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/media/SoundPool;->release()V

    iput-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;->mSoundPool:Landroid/media/SoundPool;

    :cond_0
    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->finishEditing()V

    :cond_1
    iput-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mInputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v8, p0

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget v0, v8, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mBgColor:I

    move-object/from16 v9, p1

    if-eqz v0, :cond_0

    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->dividedItemHeight()I

    move-result v10

    iget v0, v8, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    int-to-float v11, v10

    div-float/2addr v0, v11

    float-to-int v0, v0

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v12, v1, v2

    div-float/2addr v1, v11

    float-to-int v1, v1

    add-int/lit8 v1, v1, 0x4

    shr-int/lit8 v3, v1, 0x1

    sub-int/2addr v0, v3

    add-int/2addr v1, v0

    int-to-float v13, v1

    mul-float v14, v11, v2

    sub-float v1, v12, v14

    iget v2, v8, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    sub-float v15, v1, v2

    iget-boolean v1, v8, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCurved:Z

    iget-object v7, v8, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSecondPaint:Landroid/graphics/Paint;

    if-eqz v1, :cond_7

    move v1, v0

    :goto_0
    int-to-float v2, v1

    cmpg-float v2, v2, v13

    const/4 v3, 0x0

    if-gez v2, :cond_4

    mul-int v2, v1, v10

    int-to-float v2, v2

    add-float/2addr v2, v15

    sub-float v4, v12, v2

    sub-float/2addr v4, v14

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpg-float v4, v4, v14

    if-gez v4, :cond_3

    iget v4, v8, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mPreOffsetY:I

    if-nez v4, :cond_1

    sub-float v4, v2, v14

    float-to-int v4, v4

    iput v4, v8, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mPreOffsetY:I

    :cond_1
    iget v4, v8, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mPreOffsetY:I

    if-eqz v4, :cond_5

    int-to-float v5, v4

    sub-float/2addr v2, v5

    int-to-float v4, v4

    div-float/2addr v2, v4

    iget v4, v8, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mFullDeltaRatio:F

    cmpl-float v3, v4, v3

    if-nez v3, :cond_2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v2

    iput v3, v8, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mFullDeltaRatio:F

    :cond_2
    move v12, v0

    move v14, v1

    move/from16 v16, v2

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    const/4 v1, -0x1

    :cond_5
    move v12, v0

    move v14, v1

    move/from16 v16, v3

    :goto_1
    int-to-float v0, v12

    cmpg-float v0, v0, v13

    if-gez v0, :cond_6

    mul-int v0, v12, v10

    int-to-float v0, v0

    add-float v4, v15, v0

    sub-int v6, v12, v14

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v7

    move v3, v12

    move v5, v11

    move-object/from16 v17, v7

    move/from16 v7, v16

    invoke-virtual/range {v0 .. v7}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->drawItem2(Landroid/graphics/Canvas;Landroid/graphics/Paint;IFFIF)V

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v7, v17

    goto :goto_1

    :cond_6
    return-void

    :cond_7
    move-object/from16 v17, v7

    move v7, v0

    :goto_2
    int-to-float v0, v7

    cmpg-float v0, v0, v13

    if-gez v0, :cond_a

    mul-int v0, v7, v10

    int-to-float v0, v0

    add-float v4, v15, v0

    sub-float v0, v12, v4

    sub-float/2addr v0, v14

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v1, v0, v14

    if-gez v1, :cond_9

    div-float/2addr v0, v14

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v0, v1, v0

    iget v2, v8, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSizeSelect:I

    iget v3, v8, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSizeSecond:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, v1

    int-to-float v5, v3

    div-float/2addr v2, v5

    mul-float/2addr v2, v0

    add-float/2addr v2, v1

    iget-object v5, v8, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedPaint:Landroid/graphics/Paint;

    int-to-float v1, v3

    mul-float/2addr v2, v1

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget v1, v8, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSecondColor:I

    iget v2, v8, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSelectColor:I

    if-ne v1, v2, :cond_8

    goto :goto_3

    :cond_8
    const/high16 v3, -0x1000000

    and-int v6, v1, v3

    ushr-int/lit8 v6, v6, 0x18

    const/high16 v16, 0xff0000

    and-int v18, v1, v16

    ushr-int/lit8 v3, v18, 0x10

    const v18, 0xff00

    and-int v20, v1, v18

    ushr-int/lit8 v8, v20, 0x8

    and-int/lit16 v1, v1, 0xff

    const/high16 v19, -0x1000000

    and-int v19, v2, v19

    ushr-int/lit8 v19, v19, 0x18

    and-int v16, v2, v16

    ushr-int/lit8 v16, v16, 0x10

    and-int v18, v2, v18

    ushr-int/lit8 v18, v18, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-float v9, v6

    sub-int v6, v19, v6

    int-to-float v6, v6

    mul-float/2addr v6, v0

    add-float/2addr v6, v9

    float-to-int v6, v6

    int-to-float v9, v3

    sub-int v3, v16, v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    add-float/2addr v3, v9

    float-to-int v3, v3

    int-to-float v9, v8

    sub-int v8, v18, v8

    int-to-float v8, v8

    mul-float/2addr v8, v0

    add-float/2addr v8, v9

    float-to-int v8, v8

    int-to-float v9, v1

    sub-int/2addr v2, v1

    int-to-float v1, v2

    mul-float/2addr v1, v0

    add-float/2addr v1, v9

    float-to-int v0, v1

    shl-int/lit8 v1, v6, 0x18

    shl-int/lit8 v2, v3, 0x10

    or-int/2addr v1, v2

    shl-int/lit8 v2, v8, 0x8

    or-int/2addr v1, v2

    or-int v2, v0, v1

    :goto_3
    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v5

    move v3, v7

    move v5, v11

    move v9, v7

    move v7, v8

    goto :goto_4

    :cond_9
    move v9, v7

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move v3, v9

    move v5, v11

    :goto_4
    invoke-virtual/range {v0 .. v7}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->drawItem2(Landroid/graphics/Canvas;Landroid/graphics/Paint;IFFIF)V

    add-int/lit8 v7, v9, 0x1

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    goto/16 :goto_2

    :cond_a
    return-void
.end method

.method public final onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    if-eqz v0, :cond_3

    const/16 v0, 0x43

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_2

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    sub-int/2addr p2, v1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x7

    if-lt p1, v0, :cond_1

    const/16 v2, 0x10

    if-gt p1, v2, :cond_1

    sub-int/2addr p1, v0

    add-int/lit8 p1, p1, 0x30

    int-to-char p1, p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->handleSmartDigitInput(C)V

    goto :goto_0

    :cond_1
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v1

    :cond_2
    :goto_0
    return v1

    :cond_3
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public final onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->finishEditing()V

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public final onMeasure(II)V
    .locals 4

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    iget v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mVisibleItems:I

    mul-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v0

    add-int/2addr v0, v1

    iget v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelWidth:I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    add-int/2addr v1, v2

    int-to-float v1, v1

    iget v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextBoundaryMargin:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    add-float/2addr v2, v1

    float-to-int v1, v2

    const/4 v2, 0x0

    invoke-static {v1, p1, v2}, Landroid/view/View;->resolveSizeAndState(III)I

    move-result p1

    invoke-static {v0, p2, v2}, Landroid/view/View;->resolveSizeAndState(III)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public final onSizeChanged(IIII)V
    .locals 2

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDrawRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p3

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v0

    sub-int/2addr p4, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDrawRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDrawRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCenterY:I

    iget p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    div-int/lit8 p1, p1, 0x2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->calculateDrawStart()V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->calculateLimitY()V

    iget p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    iget p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    mul-int/2addr p1, p2

    int-to-float p1, p1

    iget p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    sub-float/2addr p1, p2

    float-to-int p1, p1

    if-lez p1, :cond_0

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->doScroll(F)V

    :cond_0
    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 21

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mAnimatorAmpmReset:Landroid/animation/ValueAnimator;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    if-eqz v1, :cond_1

    return v2

    :cond_1
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_2d

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_e

    :cond_2
    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    if-eqz v1, :cond_3

    return v3

    :cond_3
    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v1, :cond_4

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v1

    iput-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mVelocityTracker:Landroid/view/VelocityTracker;

    :cond_4
    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mVelocityTracker:Landroid/view/VelocityTracker;

    move-object/from16 v4, p1

    invoke-virtual {v1, v4}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v5, 0x0

    if-eqz v1, :cond_27

    const/4 v6, 0x2

    if-eq v1, v3, :cond_e

    if-eq v1, v6, :cond_5

    const/4 v7, 0x3

    if-eq v1, v7, :cond_e

    goto/16 :goto_d

    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isOtherWheelEditing()Z

    move-result v1

    if-eqz v1, :cond_6

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsAmPmWheel:Z

    if-nez v1, :cond_6

    goto/16 :goto_d

    :cond_6
    iput-boolean v3, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsTouchStatus:Z

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchMoveY:F

    iget v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchY:F

    sub-float/2addr v4, v1

    iget v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMinScrollY:I

    int-to-float v5, v5

    cmpl-float v5, v1, v5

    if-ltz v5, :cond_7

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMaxScrollY:I

    int-to-float v5, v5

    cmpg-float v1, v1, v5

    if-gtz v1, :cond_7

    move v2, v3

    :cond_7
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTotalHeight:I

    int-to-float v5, v5

    cmpl-float v1, v1, v5

    if-gez v1, :cond_8

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCyclic:Z

    if-nez v1, :cond_9

    if-eqz v2, :cond_9

    :cond_8
    iput-boolean v3, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mNeedFling:Z

    :cond_9
    iget v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchScrollOffsetY:F

    add-float/2addr v1, v4

    iput v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    iget-boolean v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsNeedMaxPull:Z

    if-eqz v2, :cond_d

    iget-boolean v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCyclic:Z

    if-nez v2, :cond_d

    iget-boolean v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsAmPmWheel:Z

    if-eqz v2, :cond_a

    iget v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mAmPmMaxUpPull:F

    goto :goto_1

    :cond_a
    iget v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mNeedMaxUpPull:F

    :goto_1
    if-eqz v2, :cond_b

    iget v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mAmPmMaxDownPull:F

    goto :goto_2

    :cond_b
    iget v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mNeedMaxDownPull:F

    :goto_2
    cmpl-float v1, v1, v4

    if-lez v1, :cond_c

    iput v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    :cond_c
    iget v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    cmpg-float v1, v1, v2

    if-gez v1, :cond_d

    iput v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    :cond_d
    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->invalidateIfYChanged()V

    goto/16 :goto_d

    :cond_e
    iput-boolean v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsTouchStatus:Z

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mVelocityTracker:Landroid/view/VelocityTracker;

    iget v7, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMaxFlingVelocity:I

    int-to-float v7, v7

    const/16 v8, 0x3e8

    invoke-virtual {v1, v8, v7}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isOtherWheelEditing()Z

    move-result v7

    if-eqz v7, :cond_f

    iget-boolean v7, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsAmPmWheel:Z

    if-nez v7, :cond_f

    move v7, v3

    goto :goto_3

    :cond_f
    move v7, v2

    :goto_3
    if-nez v7, :cond_1a

    cmpl-float v7, v1, v5

    if-eqz v7, :cond_1a

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v7

    iget v9, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMinFlingVelocity:I

    int-to-float v9, v9

    cmpl-float v7, v7, v9

    if-gtz v7, :cond_10

    iget-boolean v7, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mNeedFling:Z

    if-eqz v7, :cond_1a

    :cond_10
    iget-object v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget-boolean v6, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    if-nez v6, :cond_11

    iput-boolean v3, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    :cond_11
    iget-object v4, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mSpring:Landroidx/dynamicanimation/animation/SpringAnimation;

    if-eqz v4, :cond_12

    iget-boolean v6, v4, Landroidx/dynamicanimation/animation/SpringAnimation;->mRunning:Z

    if-eqz v6, :cond_12

    invoke-virtual {v4}, Landroidx/dynamicanimation/animation/SpringAnimation;->cancel()V

    :cond_12
    iget-object v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget v6, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    float-to-int v6, v6

    neg-float v1, v1

    float-to-int v1, v1

    iget v7, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMinScrollY:I

    iget v9, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMaxScrollY:I

    iget v10, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    mul-int/lit8 v10, v10, 0xa

    iget-boolean v11, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFlywheel:Z

    if-eqz v11, :cond_13

    iget-boolean v11, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    if-nez v11, :cond_13

    invoke-virtual {v4}, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->getCurrVelocity()F

    move-result v11

    iget v12, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalX:I

    iget v13, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartX:I

    sub-int/2addr v12, v13

    int-to-float v12, v12

    iget v13, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalY:I

    iget v14, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartY:I

    sub-int/2addr v13, v14

    int-to-float v13, v13

    float-to-double v14, v12

    move/from16 p1, v9

    float-to-double v8, v13

    invoke-static {v14, v15, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    double-to-float v8, v8

    div-float/2addr v12, v8

    div-float/2addr v13, v8

    mul-float/2addr v12, v11

    mul-float/2addr v13, v11

    int-to-float v8, v2

    invoke-static {v8}, Ljava/lang/Math;->signum(F)F

    move-result v9

    invoke-static {v12}, Ljava/lang/Math;->signum(F)F

    move-result v11

    cmpl-float v9, v9, v11

    if-nez v9, :cond_14

    int-to-float v9, v1

    invoke-static {v9}, Ljava/lang/Math;->signum(F)F

    move-result v11

    invoke-static {v13}, Ljava/lang/Math;->signum(F)F

    move-result v14

    cmpl-float v11, v11, v14

    if-nez v11, :cond_14

    add-float/2addr v8, v12

    float-to-int v1, v8

    add-float/2addr v9, v13

    float-to-int v8, v9

    goto :goto_4

    :cond_13
    move/from16 p1, v9

    :cond_14
    move v8, v1

    move v1, v2

    :goto_4
    iput v3, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMode:I

    iput-boolean v2, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    int-to-double v11, v1

    int-to-double v13, v8

    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v11

    double-to-float v9, v11

    iput v9, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mVelocity:F

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const v12, 0x3eb33333    # 0.35f

    mul-float/2addr v11, v12

    iget v13, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFlingFriction:F

    iget v14, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mPhysicalCoeff:F

    mul-float/2addr v13, v14

    div-float/2addr v11, v13

    float-to-double v13, v11

    invoke-static {v13, v14}, Ljava/lang/Math;->log(D)D

    move-result-wide v13

    sget v11, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->DECELERATION_RATE:F

    move/from16 v16, v6

    float-to-double v5, v11

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    sub-double v17, v5, v17

    div-double v13, v13, v17

    invoke-static {v13, v14}, Ljava/lang/Math;->exp(D)D

    move-result-wide v13

    const-wide v19, 0x408f400000000000L    # 1000.0

    mul-double v13, v13, v19

    double-to-int v11, v13

    iput v11, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDuration:I

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v13

    iput-wide v13, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartTime:J

    iput v2, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartX:I

    move/from16 v11, v16

    iput v11, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mStartY:I

    const/4 v13, 0x0

    cmpl-float v14, v9, v13

    if-nez v14, :cond_15

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_5

    :cond_15
    int-to-float v1, v1

    div-float/2addr v1, v9

    :goto_5
    if-nez v14, :cond_16

    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_6

    :cond_16
    int-to-float v8, v8

    div-float/2addr v8, v9

    :goto_6
    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v13

    mul-float/2addr v13, v12

    iget v12, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFlingFriction:F

    iget v14, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mPhysicalCoeff:F

    mul-float/2addr v12, v14

    div-float/2addr v13, v12

    float-to-double v12, v13

    invoke-static {v12, v13}, Ljava/lang/Math;->log(D)D

    move-result-wide v12

    iget v14, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFlingFriction:F

    iget v15, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mPhysicalCoeff:F

    mul-float/2addr v14, v15

    float-to-double v14, v14

    div-double v5, v5, v17

    mul-double/2addr v5, v12

    invoke-static {v5, v6}, Ljava/lang/Math;->exp(D)D

    move-result-wide v5

    mul-double/2addr v5, v14

    invoke-static {v9}, Ljava/lang/Math;->signum(F)F

    move-result v9

    float-to-double v12, v9

    mul-double/2addr v12, v5

    double-to-int v9, v12

    iput v9, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mDistance:I

    iput v2, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMinX:I

    iput v2, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMaxX:I

    iput v7, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMinY:I

    move/from16 v7, p1

    iput v7, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMaxY:I

    float-to-double v12, v1

    mul-double/2addr v12, v5

    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v12

    long-to-int v1, v12

    add-int/2addr v1, v2

    iput v1, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalX:I

    iget v7, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMaxX:I

    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalX:I

    iget v7, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMinX:I

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalX:I

    const/4 v1, 0x0

    cmpg-float v7, v8, v1

    if-gez v7, :cond_17

    sub-int v1, v11, v10

    float-to-double v7, v8

    mul-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v5, v5

    add-int v6, v11, v5

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_7

    :cond_17
    add-int v1, v11, v10

    float-to-double v7, v8

    mul-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v5, v5

    add-int v6, v11, v5

    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v1

    :goto_7
    iput v1, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalY:I

    iget v5, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMaxY:I

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalY:I

    iget v5, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mMinY:I

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinalY:I

    const/4 v1, 0x0

    iput v1, v4, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFixedFlingValue:F

    iget-object v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    invoke-virtual {v4}, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->getFinalY()I

    move-result v4

    int-to-float v4, v4

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    iput v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    invoke-virtual {v0, v1, v2}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->modifyScrollerPosition(FZ)F

    move-result v4

    iput v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    iget-object v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    invoke-virtual {v5, v4}, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->setFixedFlingValue(F)V

    iget-boolean v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsAmPmWheel:Z

    if-eqz v4, :cond_19

    iget-object v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    cmpl-float v5, v4, v1

    if-lez v5, :cond_18

    iget v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    int-to-float v5, v1

    goto :goto_8

    :cond_18
    const/4 v5, 0x0

    :goto_8
    invoke-virtual {v2, v4, v5, v3}, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->startSpring(FFZ)V

    goto/16 :goto_b

    :cond_19
    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    invoke-virtual {v1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->getFinalY()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v1, v4, v5, v2}, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->startSpring(FFZ)V

    goto/16 :goto_b

    :cond_1a
    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget-object v1, v1, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mSpring:Landroidx/dynamicanimation/animation/SpringAnimation;

    if-eqz v1, :cond_1b

    iget-boolean v5, v1, Landroidx/dynamicanimation/animation/SpringAnimation;->mRunning:Z

    if-eqz v5, :cond_1b

    invoke-virtual {v1}, Landroidx/dynamicanimation/animation/SpringAnimation;->cancel()V

    :cond_1b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-wide v9, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownStartTime:J

    sub-long/2addr v7, v9

    const-wide/16 v9, 0x78

    cmp-long v1, v7, v9

    if-gtz v1, :cond_23

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCenterY:I

    int-to-float v4, v4

    sub-float/2addr v1, v4

    float-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v4

    iget v5, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    div-int/2addr v5, v6

    if-gt v4, v5, :cond_21

    iget v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->dividedItemHeight()I

    move-result v5

    int-to-float v5, v5

    rem-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    cmpg-float v7, v4, v5

    if-lez v7, :cond_1c

    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->dividedItemHeight()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v7, v4

    cmpg-float v4, v7, v5

    if-gtz v4, :cond_1d

    :cond_1c
    move v2, v3

    :cond_1d
    if-eqz v2, :cond_21

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingEnabled:Z

    if-eqz v1, :cond_20

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    if-nez v1, :cond_20

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1e

    goto :goto_9

    :cond_1e
    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->finishOtherWheelsEditing()V

    iput-boolean v3, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    iget v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getDataText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1f

    const-string v2, "\\d+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1f

    iput-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    :cond_1f
    invoke-virtual {v0, v3}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->requestFocus()Z

    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->showSoftKeyboardOptimized()V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->invalidate()V

    :cond_20
    :goto_9
    return v3

    :cond_21
    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isOtherWheelEditing()Z

    move-result v2

    if-eqz v2, :cond_22

    iget-boolean v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsAmPmWheel:Z

    if-nez v2, :cond_22

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    iget v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    div-int/2addr v4, v6

    if-le v2, v4, :cond_22

    goto/16 :goto_d

    :cond_22
    move v2, v1

    :cond_23
    int-to-float v1, v2

    invoke-virtual {v0, v1, v3}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->modifyScrollerPosition(FZ)F

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget-boolean v1, v1, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    if-eqz v1, :cond_24

    goto :goto_a

    :cond_24
    sget-object v1, Landroidx/core/view/ViewCompat;->sAccessibilityPaneVisibilityManager:Landroidx/core/view/ViewCompat$AccessibilityPaneVisibilityManager;

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollerRun:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$1;

    invoke-static {v0, v1}, Landroidx/core/view/ViewCompat$Api16Impl;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    :goto_a
    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsAmPmWheel:Z

    if-eqz v1, :cond_26

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    const/4 v5, 0x0

    cmpl-float v4, v2, v5

    if-lez v4, :cond_25

    iget v4, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    int-to-float v5, v4

    :cond_25
    invoke-virtual {v1, v2, v5, v3}, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->startSpring(FFZ)V

    :cond_26
    :goto_b
    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->invalidateIfYChanged()V

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_2c

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mVelocityTracker:Landroid/view/VelocityTracker;

    goto :goto_d

    :cond_27
    iput-boolean v3, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsTouchStatus:Z

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_28

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_28
    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget-boolean v6, v1, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    if-nez v6, :cond_29

    iput-boolean v3, v1, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    :cond_29
    iget-object v1, v1, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mSpring:Landroidx/dynamicanimation/animation/SpringAnimation;

    if-eqz v1, :cond_2a

    iget-boolean v6, v1, Landroidx/dynamicanimation/animation/SpringAnimation;->mRunning:Z

    if-eqz v6, :cond_2a

    invoke-virtual {v1}, Landroidx/dynamicanimation/animation/SpringAnimation;->cancel()V

    :cond_2a
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchY:F

    iget v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    iput v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchScrollOffsetY:F

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iput-wide v6, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownStartTime:J

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSecondPaint:Landroid/graphics/Paint;

    sget-object v4, Lcom/transsion/widgetslib/util/Utils;->mOsType:[Ljava/lang/String;

    sget-object v4, Lcom/transsion/widgetscore/utils/CoreUtils;->mOsType:[Ljava/lang/String;

    if-nez v1, :cond_2b

    goto :goto_c

    :cond_2b
    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    iget v4, v1, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v4, v1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v5, v4, v1

    :goto_c
    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v5, v1

    float-to-int v1, v5

    iput v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTotalHeight:I

    iput-boolean v2, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mNeedFling:Z

    :cond_2c
    :goto_d
    return v3

    :cond_2d
    :goto_e
    move-object/from16 v4, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public final onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    if-nez p2, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object p2, Lcom/transsion/widgetslib/util/Utils;->mOsType:[Ljava/lang/String;

    sget-object p2, Lcom/transsion/widgetscore/utils/CoreUtils;->mOsType:[Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    const/16 p2, 0x12c

    iget p1, p1, Landroid/content/res/Configuration;->fontWeightAdjustment:I

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget-object p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedPaint:Landroid/graphics/Paint;

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSecondPaint:Landroid/graphics/Paint;

    if-eqz p1, :cond_1

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_1

    :cond_1
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_1
    invoke-virtual {p2, p0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    :cond_2
    return-void
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->onWindowFocusChanged(Z)V

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->abortFinishScroll()V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getSelectedItemPosition()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->setSelectedItemPosition(I)V

    :cond_0
    return-void
.end method

.method public final safeResetScrollOffsetY(I)V
    .locals 3

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchScrollOffsetY:F

    iget v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchY:F

    iget v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchMoveY:F

    sub-float/2addr v1, v2

    add-float/2addr v1, v0

    iput v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchScrollOffsetY:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->dividedItemHeight()I

    move-result v0

    int-to-float v0, v0

    rem-float/2addr v1, v0

    iput v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchScrollOffsetY:F

    const/4 v0, 0x0

    cmpl-float v2, v1, v0

    if-lez v2, :cond_0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->dividedItemHeight()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    :cond_0
    add-float/2addr v1, v0

    iput v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchScrollOffsetY:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->dividedItemHeight()I

    move-result v0

    mul-int/2addr v0, p1

    int-to-float p1, v0

    add-float/2addr v1, p1

    iput v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchScrollOffsetY:F

    iput v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    iget p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchMoveY:F

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchY:F

    invoke-direct {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getCurrentPosition()I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurrentScrollPosition:I

    invoke-direct {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getCurrentPosition()I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->observeItemChanged()V

    return-void
.end method

.method public set24HoursFormat(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIs24Format:Z

    return-void
.end method

.method public setAmPmWheel(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsAmPmWheel:Z

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->setNeedMaxPullLimit(Z)V

    return-void
.end method

.method public setAutoFitTextSize(Z)V
    .locals 0

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setCurrentVolume()V
    .locals 3

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mAudioManager:Landroid/media/AudioManager;

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    iget-object v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v2, v1}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v1

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSoundHelper:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;

    int-to-float v0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v0, v2

    int-to-float v1, v1

    div-float/2addr v0, v1

    :goto_0
    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;->mPlayVolume:F

    goto :goto_1

    :cond_0
    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSoundHelper:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;

    const v0, 0x3e99999a    # 0.3f

    goto :goto_0

    :goto_1
    return-void
.end method

.method public setCurved(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCurved:Z

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCurved:Z

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->calculateTextSize()V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setCurvedArcDirection(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurvedArcDirection:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurvedArcDirection:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setCurvedArcDirectionFactor(F)V
    .locals 2

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurvedArcDirectionFactor:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_1

    :goto_0
    move p1, v0

    goto :goto_1

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_2

    goto :goto_0

    :cond_2
    :goto_1
    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurvedArcDirectionFactor:F

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setCurvedBoldForSelectedItem(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsCurvedBoldForSelectedItem:Z

    return-void
.end method

.method public setCurvedBoldForSelectedItemTypeface(Landroid/graphics/Typeface;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurvedBoldForSelectedItemTypeface:Landroid/graphics/Typeface;

    return-void
.end method

.method public setCurvedNormalItemTypeface(Landroid/graphics/Typeface;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurvedNormalItemTypeface:Landroid/graphics/Typeface;

    return-void
.end method

.method public setCurvedRefractRatio(F)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->setRefractRatio(F)V

    return-void
.end method

.method public setCustomContentDescription(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCustomContentDescription:Ljava/lang/String;

    return-void
.end method

.method public setCyclic(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCyclic:Z

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCyclic:Z

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget-boolean v0, p1, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    :cond_1
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->calculateLimitY()V

    iget p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    mul-int/2addr p1, v0

    int-to-float p1, p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setData(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsTouchStatus:Z

    if-nez v0, :cond_3

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isResetSelectedPosition:Z

    if-nez v0, :cond_1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_1

    iget p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_2

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurrentScrollPosition:I

    :cond_2
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->calculateTextSize()V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->calculateLimitY()V

    iget p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    mul-int/2addr p1, v0

    int-to-float p1, p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :cond_3
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchScrollOffsetY:F

    iget v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchY:F

    iget v3, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchMoveY:F

    sub-float/2addr v2, v3

    add-float/2addr v2, v1

    iput v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchScrollOffsetY:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->dividedItemHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    sub-float/2addr v2, v1

    iput v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchScrollOffsetY:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->dividedItemHeight()I

    move-result v1

    mul-int/2addr v1, v0

    int-to-float v1, v1

    rem-float/2addr v2, v1

    iput v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchScrollOffsetY:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->dividedItemHeight()I

    move-result v1

    mul-int/2addr v1, v0

    int-to-float v1, v1

    add-float/2addr v2, v1

    iput v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchScrollOffsetY:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->dividedItemHeight()I

    move-result v1

    mul-int/2addr v1, v0

    int-to-float v0, v1

    rem-float/2addr v2, v0

    iput v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchScrollOffsetY:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->dividedItemHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    add-float/2addr v2, v0

    iput v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchScrollOffsetY:F

    iput v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchMoveY:F

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDownTouchY:F

    invoke-direct {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getCurrentPosition()I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mCurrentScrollPosition:I

    invoke-direct {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getCurrentPosition()I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->observeItemChanged()V

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    add-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->dividedItemHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_4

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->safeResetScrollOffsetY(I)V

    :cond_4
    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->calculateTextSize()V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->calculateLimitY()V

    goto/16 :goto_1
.end method

.method public setDayWheel(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDayWheel:Z

    return-void
.end method

.method public setDividerCap(Landroid/graphics/Paint$Cap;)V
    .locals 1

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerCap:Landroid/graphics/Paint$Cap;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerCap:Landroid/graphics/Paint$Cap;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setDividerColor(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerColor:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerColor:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setDividerColorRes(I)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Landroidx/core/app/ActivityCompat;->sLock:Ljava/lang/Object;

    invoke-static {v0, p1}, Landroidx/core/content/ContextCompat$Api23Impl;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->setDividerColor(I)V

    return-void
.end method

.method public setDividerHeight(F)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerSize:F

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerSize:F

    cmpl-float p1, v0, p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :goto_0
    return-void
.end method

.method public setDividerPaddingForWrap(F)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerPaddingForWrap:F

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerPaddingForWrap:F

    cmpl-float p1, v0, p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :goto_0
    return-void
.end method

.method public setDividerType(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerType:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDividerType:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setDrawSelectedRect(Z)V
    .locals 0

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setEditingEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingEnabled:Z

    return-void
.end method

.method public setHourWheel(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mHourWheel:Z

    return-void
.end method

.method public setLineSpacing(F)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mLineSpacing:F

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mLineSpacing:F

    cmpl-float p1, v0, p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->calculateTextSize()V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :goto_0
    return-void
.end method

.method public setMinuteWheel(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMinuteWheel:Z

    return-void
.end method

.method public setMonthList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public setNeedMaxPullLimit(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsNeedMaxPull:Z

    return-void
.end method

.method public setOnDialogDismissListener(Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnDialogDismissListener;)V
    .locals 0

    return-void
.end method

.method public setOnInputInvalidListener(Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnInputInvalidListener;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mOnInputInvalidListener:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnInputInvalidListener;

    return-void
.end method

.method public setOnItemSelectedListener(Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnItemSelectedListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnItemSelectedListener;",
            ")V"
        }
    .end annotation

    return-void
.end method

.method public setOnWheelChangedListener(Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnWheelChangedListener;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mOnWheelChangedListener:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnWheelChangedListener;

    return-void
.end method

.method public setPlayVolume(F)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSoundHelper:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;

    if-eqz p0, :cond_0

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;->mPlayVolume:F

    :cond_0
    return-void
.end method

.method public setRefractRatio(F)V
    .locals 3

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mRefractRatio:F

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mRefractRatio:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, p1, v1

    if-lez v2, :cond_0

    :goto_0
    iput v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mRefractRatio:F

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    cmpg-float p1, p1, v2

    if-gez p1, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    iget p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mRefractRatio:F

    cmpl-float p1, v0, p1

    if-nez p1, :cond_2

    return-void

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setResetSelectedPosition(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isResetSelectedPosition:Z

    return-void
.end method

.method public setSelectedItemPosition(I)V
    .locals 3

    const/4 v0, 0x1

    if-ltz p1, :cond_0

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    iget v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    mul-int/2addr v1, p1

    int-to-float v1, v1

    iget v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    sub-float/2addr v1, v2

    float-to-int v1, v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    iget-boolean v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsTouchStatus:Z

    if-nez v2, :cond_3

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->abortFinishScroll()V

    :cond_3
    int-to-float v1, v1

    invoke-virtual {p0, v1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->doScroll(F)V

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mOnWheelChangedListener:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnWheelChangedListener;

    if-eqz p1, :cond_4

    check-cast p1, Lcom/transsion/athena/hatnea/hatnea$athena;

    iget-object v1, p1, Lcom/transsion/athena/hatnea/hatnea$athena;->a:Ljava/lang/Object;

    check-cast v1, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;

    iput-boolean v0, v1, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mDeferringUpdates:Z

    iget p1, p1, Lcom/transsion/athena/hatnea/hatnea$athena;->b:I

    iput p1, v1, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mLastChangedWheelType:I

    iget v2, v1, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mChangedWheelFlags:I

    shl-int p1, v0, p1

    or-int/2addr p1, v2

    iput p1, v1, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mChangedWheelFlags:I

    iget-object p1, v1, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mDeferHandler:Landroid/os/Handler;

    iget-object v0, v1, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mDeferRunnable:Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0x96

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mOnWheelChangedListener:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnWheelChangedListener;

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    check-cast p1, Lcom/transsion/athena/hatnea/hatnea$athena;

    invoke-virtual {p1, v0}, Lcom/transsion/athena/hatnea/hatnea$athena;->onWheelItemChanged(I)V

    :cond_4
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->invalidateIfYChanged()V

    :goto_1
    return-void
.end method

.method public setSelectedRectColor(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedRectColor:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setSelectedRectColorRes(I)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Landroidx/core/app/ActivityCompat;->sLock:Ljava/lang/Object;

    invoke-static {v0, p1}, Landroidx/core/content/ContextCompat$Api23Impl;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->setSelectedRectColor(I)V

    return-void
.end method

.method public setShowDivider(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isShowDivider:Z

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isShowDivider:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setSoundEffect(Z)V
    .locals 2

    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isSoundEffect:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSoundHelper:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;

    if-nez v0, :cond_1

    new-instance v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;

    invoke-direct {v0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;-><init>()V

    iput-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSoundHelper:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mAudioManager:Landroid/media/AudioManager;

    if-nez v1, :cond_0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mAudioManager:Landroid/media/AudioManager;

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->setCurrentVolume()V

    :cond_1
    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isSoundEffect:Z

    return-void
.end method

.method public setSoundEffectResource(I)V
    .locals 3

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSoundHelper:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    iget-object v1, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;->mSoundPool:Landroid/media/SoundPool;

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    invoke-virtual {v1, p0, p1, v2}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result p0

    iput p0, v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;->mSoundId:I

    :cond_0
    return-void
.end method

.method public setTextAlign(I)V
    .locals 2

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextAlign:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextAlign:I

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mPaint:Landroid/graphics/Paint;

    if-eqz p1, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    goto :goto_0

    :cond_1
    sget-object p1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    goto :goto_0

    :cond_2
    sget-object p1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->calculateDrawStart()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTextBoundaryMargin(F)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextBoundaryMargin:F

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextBoundaryMargin:F

    cmpl-float p1, v0, p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :goto_0
    return-void
.end method

.method public setTextSecondColor(I)V
    .locals 1

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSecondColor:I

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSecondPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTextSelectColor(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSelectColor:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTextSizeSecond(I)V
    .locals 2

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSizeSecond:I

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->isCurved:Z

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSecondPaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_0

    const v0, 0x3faf5c29    # 1.37f

    int-to-float p1, p1

    mul-float/2addr p1, v0

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    :goto_0
    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTextSizeSelect(I)V
    .locals 1

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mTextSizeSelect:I

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedPaint:Landroid/graphics/Paint;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTypeface(Landroid/graphics/Typeface;)V
    .locals 3

    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    if-ne v1, p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget-boolean v2, v1, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    if-nez v2, :cond_1

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mFinished:Z

    :cond_1
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->calculateTextSize()V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->calculateDrawStart()V

    iget p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    mul-int/2addr p1, v0

    int-to-float p1, p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->calculateLimitY()V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_2
    :goto_0
    return-void
.end method

.method public setVisibleItems(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mVisibleItems:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    div-int/lit8 p1, p1, 0x2

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mVisibleItems:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setWheelBackgroundColor(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mBgColor:I

    return-void
.end method

.method public setWheelHeight(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setWheelWidth(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelWidth:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setYearWheel(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mYearWheel:Z

    return-void
.end method

.method public final showSoftKeyboardOptimized()V
    .locals 3

    sget-boolean v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->sGlobalKeyboardShowing:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mKeyboardShowing:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mKeyboardShowing:Z

    sput-boolean v0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->sGlobalKeyboardShowing:Z

    new-instance v0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    const/16 v1, 0xf

    invoke-direct {v0, v1, p0}, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    const-wide/16 v1, 0x32

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final syncWheelPosition()V
    .locals 5

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    if-eqz v0, :cond_8

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mEditingText:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-boolean v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mHourWheel:Z

    const/4 v2, 0x1

    const-string v3, "%02d"

    if-eqz v1, :cond_1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->findIndexByText(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_7

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->findIndexByText(Ljava/lang/String;)I

    move-result v1

    goto :goto_3

    :cond_1
    iget-boolean v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mMinuteWheel:Z

    if-eqz v1, :cond_2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->findIndexByText(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_7

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->findIndexByText(Ljava/lang/String;)I

    move-result v0

    :goto_0
    move v1, v0

    goto :goto_3

    :cond_2
    iget-boolean v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDayWheel:Z

    if-nez v1, :cond_4

    iget-boolean v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mYearWheel:Z

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    if-lt v0, v2, :cond_6

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-gt v0, v1, :cond_6

    sub-int/2addr v0, v2

    goto :goto_0

    :cond_4
    :goto_1
    const/4 v1, 0x0

    :goto_2
    iget-object v3, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_6

    iget-object v3, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->getDataText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    if-ne v3, v0, :cond_5

    goto :goto_3

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_6
    const/4 v1, -0x1

    :cond_7
    :goto_3
    if-ltz v1, :cond_8

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_8

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    if-eq v1, v0, :cond_8

    iput v1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mWheelHeight:I

    mul-int/2addr v1, v0

    int-to-float v0, v1

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mOnWheelChangedListener:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnWheelChangedListener;

    if-eqz v0, :cond_8

    check-cast v0, Lcom/transsion/athena/hatnea/hatnea$athena;

    iget-object v1, v0, Lcom/transsion/athena/hatnea/hatnea$athena;->a:Ljava/lang/Object;

    check-cast v1, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;

    iput-boolean v2, v1, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mDeferringUpdates:Z

    iget v0, v0, Lcom/transsion/athena/hatnea/hatnea$athena;->b:I

    iput v0, v1, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mLastChangedWheelType:I

    iget v3, v1, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mChangedWheelFlags:I

    shl-int v0, v2, v0

    or-int/2addr v0, v3

    iput v0, v1, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mChangedWheelFlags:I

    iget-object v0, v1, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mDeferHandler:Landroid/os/Handler;

    iget-object v1, v1, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mDeferRunnable:Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mOnWheelChangedListener:Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnWheelChangedListener;

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mSelectedItemPosition:I

    check-cast v0, Lcom/transsion/athena/hatnea/hatnea$athena;

    invoke-virtual {v0, p0}, Lcom/transsion/athena/hatnea/hatnea$athena;->onWheelItemChanged(I)V

    :cond_8
    :goto_4
    return-void
.end method

.method public final validateInput(Ljava/lang/String;)Z
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iget-boolean v2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mYearWheel:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_a

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    if-eq v2, v3, :cond_3

    if-eq v2, v6, :cond_2

    if-eq v2, v5, :cond_1

    if-eq v2, v4, :cond_0

    const/high16 v2, -0x80000000

    goto :goto_0

    :cond_0
    const/16 v2, 0x76c

    goto :goto_0

    :cond_1
    const/16 v2, 0xbe

    goto :goto_0

    :cond_2
    const/16 v2, 0x13

    goto :goto_0

    :cond_3
    move v2, v3

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-eq p1, v3, :cond_7

    if-eq p1, v6, :cond_6

    if-eq p1, v5, :cond_5

    if-eq p1, v4, :cond_4

    const v6, 0x7fffffff

    goto :goto_1

    :cond_4
    const/16 v6, 0x834

    goto :goto_1

    :cond_5
    const/16 v6, 0xd2

    goto :goto_1

    :cond_6
    const/16 v6, 0x15

    :cond_7
    :goto_1
    if-lt v1, v2, :cond_9

    if-le v1, v6, :cond_8

    goto :goto_2

    :cond_8
    move v0, v3

    goto :goto_3

    :cond_9
    :goto_2
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->notifyInvalidInput()V

    :goto_3
    return v0

    :cond_a
    iget-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDayWheel:Z

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_b

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mDataList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le v1, p1, :cond_b

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->notifyInvalidInput()V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :cond_b
    move v0, v3

    :goto_4
    return v0

    :cond_c
    return v3

    :catch_0
    return v0
.end method
