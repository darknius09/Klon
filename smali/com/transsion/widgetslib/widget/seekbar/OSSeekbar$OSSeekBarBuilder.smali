.class public final Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public dotsColor:I

.field public dotsSelectedColor:I

.field public dotsSelectedColorDisable:I

.field public dotsSize:I

.field public leftIcon:I

.field public max:F

.field public min:F

.field public osSectionSeekbarWeakReference:Ljava/lang/ref/WeakReference;

.field public final osWideSeekbarNew:Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;

.field public progress:F

.field public rightIcon:I

.field public secondTrackColor:I

.field public secondTrackColorDisable:I

.field public secondTrackWidth:I

.field public showMiddlePoint:Z

.field public thumbHeightHios:F

.field public thumbInMaxScal:F

.field public thumbInMaxWidth:I

.field public thumbInWidth:I

.field public thumbInsideColor:I

.field public thumbInsideColorDisable:I

.field public thumbInsideUnAbleColorHios:I

.field public thumbOutColor:I

.field public thumbOutColorDisable:I

.field public thumbOutMaxScal:F

.field public thumbOutWidth:I

.field public trackColor:I

.field public trackWidth:I

.field public trackWidthMax:I


# direct methods
.method public constructor <init>(Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->osWideSeekbarNew:Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;

    if-eqz p1, :cond_2

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->osSectionSeekbarWeakReference:Ljava/lang/ref/WeakReference;

    const/4 v0, 0x0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->min:F

    const/high16 v1, 0x42c80000    # 100.0f

    iput v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->max:F

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->progress:F

    sget v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->$r8$clinit:I

    const/4 v0, 0x3

    invoke-static {v0}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v1

    const v2, 0x7f040404

    iget-object v3, p1, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mContext:Landroid/content/Context;

    invoke-static {v2, v1, v3}, Lcom/transsion/widgetslib/util/Utils;->getAttrDimen(IILandroid/content/Context;)I

    move-result v1

    iput v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->trackWidth:I

    invoke-static {v0}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v1

    const v2, 0x7f0403f4

    invoke-static {v2, v1, v3}, Lcom/transsion/widgetslib/util/Utils;->getAttrDimen(IILandroid/content/Context;)I

    move-result v1

    iput v1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->secondTrackWidth:I

    invoke-static {v0}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v0

    const v1, 0x7f0403ff

    invoke-static {v1, v0, v3}, Lcom/transsion/widgetslib/util/Utils;->getAttrDimen(IILandroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->trackWidthMax:I

    const v0, 0x7f040386

    const v1, 0x7f0601e4

    invoke-static {v3, v0, v1}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->trackColor:I

    const v0, 0x7f0403db

    const v1, 0x7f060273

    invoke-static {v3, v0, v1}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result v2

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->secondTrackColor:I

    invoke-static {v3, v0, v1}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result v2

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbOutColor:I

    const v2, 0x7f0403fa

    const v4, 0x7f060180

    invoke-static {v3, v2, v4}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result v2

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInsideColor:I

    const/16 v2, 0x8

    invoke-static {v2}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v2

    const v4, 0x7f040402

    invoke-static {v4, v2, v3}, Lcom/transsion/widgetslib/util/Utils;->getAttrDimen(IILandroid/content/Context;)I

    move-result v2

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInWidth:I

    const/16 v2, 0xe

    invoke-static {v2}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v2

    const v4, 0x7f040403

    invoke-static {v4, v2, v3}, Lcom/transsion/widgetslib/util/Utils;->getAttrDimen(IILandroid/content/Context;)I

    move-result v2

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbOutWidth:I

    const/16 v2, 0x14

    invoke-static {v2}, Lkotlin/Result$Companion;->dp2px(I)I

    move-result v2

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInMaxWidth:I

    const/high16 v2, 0x3fa00000    # 1.25f

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInMaxScal:F

    const v2, 0x3f924923

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbOutMaxScal:F

    const v2, 0x7f040389

    const v4, 0x7f060203

    invoke-static {v3, v2, v4}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result v2

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->secondTrackColorDisable:I

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbOutColorDisable:I

    const v2, 0x7f040401

    const v4, 0x7f060221

    invoke-static {v3, v2, v4}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result v2

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInsideColorDisable:I

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f070201

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    int-to-float v2, v2

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbHeightHios:F

    sget v2, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->$r8$clinit:I

    const/4 v2, 0x6

    invoke-static {v2}, Lokhttp3/Cookie$Companion;->dp2px(I)I

    move-result v2

    const v4, 0x7f0403f6

    invoke-static {v4, v2, v3}, Lcom/transsion/widgetslib/util/Utils;->getAttrDimen(IILandroid/content/Context;)I

    move-result v2

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->dotsSize:I

    const v2, 0x7f04038a

    const v4, 0x7f060205

    invoke-static {v3, v2, v4}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result v2

    iput v2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->dotsColor:I

    sget-boolean v2, Lcom/transsion/widgetslib/util/Utils;->IS_HIOS:Z

    if-eqz v2, :cond_0

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {v3}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    const v1, 0x7f060183

    invoke-virtual {p1, v1, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    goto :goto_0

    :cond_0
    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    const/4 v5, 0x1

    invoke-virtual {p1, v0, v2, v5}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v2, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v3}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {v3}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    :goto_0
    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->dotsSelectedColor:I

    const p1, 0x7f0403f5

    invoke-static {v3, p1, v4}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->dotsSelectedColorDisable:I

    :cond_2
    return-void
.end method


# virtual methods
.method public final build()V
    .locals 7

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->osSectionSeekbarWeakReference:Ljava/lang/ref/WeakReference;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->osSectionSeekbarWeakReference:Ljava/lang/ref/WeakReference;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getMin()F

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->min:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getMax()F

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->max:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getProgress()F

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mProgress:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getTrackColor()I

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTrackColor:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getSecondTrackColor()I

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSecondTrackColor:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getTrackWidth()I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceTrackWidth:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getTrackWidth()I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentSourceTrackWidth:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbOutColor()I

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbOutColor:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbInsideColor()I

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbInsideColor:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getSecondTrackColorDisable()I

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSecondTrackColorDisable:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbOutColorDisable()I

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbOutColorDisable:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbInsideColorDisable()I

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbInsideColorDisable:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getSecondTrackWidth()I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceSecondTTrackWidth:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getSecondTrackWidth()I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentSourceSecondTTrackWidth:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getTrackWidthMax()I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mTrackWidthMax:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbOutWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbInWidth()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbStokeWidth:F

    const/4 v3, 0x0

    cmpg-float v1, v1, v3

    if-gez v1, :cond_0

    iput v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbStokeWidth:F

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbInWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v2

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfWidth:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbInMaxWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbInWidth()I

    move-result v4

    if-ge v1, v4, :cond_1

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbInWidth()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->setThumbInMaxWidth(I)V

    :cond_1
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbInMaxWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v2

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mMaxThumbInHalfWidth:F

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfWidth:F

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mSourceThumbInHalfHeight:F

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mCurrentThumbInHalfWidth:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbInMaxScal()F

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mMaxThumbInScal:F

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbStokeWidth:F

    cmpg-float v1, v1, v3

    const/4 v2, 0x0

    if-nez v1, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    move v1, v2

    :goto_0
    if-nez v1, :cond_3

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbOutWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbOutMaxScal()F

    move-result v3

    mul-float/2addr v3, v1

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbInWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbInMaxScal()F

    move-result v4

    mul-float/2addr v4, v1

    sub-float/2addr v3, v4

    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbStokeWidth:F

    const/4 v4, 0x2

    int-to-float v4, v4

    mul-float/2addr v1, v4

    div-float/2addr v3, v1

    iput v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mMaxThumbStokeScal:F

    :cond_3
    iget v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mMaxThumbStokeScal:F

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v1, v1, v3

    if-gez v1, :cond_4

    iput v3, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mMaxThumbStokeScal:F

    :cond_4
    invoke-virtual {v0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->initConfigByPriority()V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getThumbInsideUnAbleColorHios()I

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mThumbInsideUnAbleColorHios:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getDotsSize()I

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mDotsSize:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getDotsSelectedColor()I

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mDotsSelectedColor:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getDotsSelectedColorDisable()I

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mDotsSelectedColorDisable:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getDotsColor()I

    move-result v1

    iput v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mDotsColor:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getShowMiddlePoint()Z

    move-result v1

    iput-boolean v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mShowMiddlePoint:Z

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mOSSeekBarBuilder:Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getLeftIcon()I

    move-result v1

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getRightIcon()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "leftIcon = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rightIcon = "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "OSSeekbar"

    invoke-static {v4, v1}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getRightIcon()I

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getLeftIcon()I

    move-result v1

    if-nez v1, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_8

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v2, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v1, v2}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v2

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeViewInLayout(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    if-eqz v5, :cond_6

    invoke-virtual {v1, v4, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    :cond_6
    invoke-virtual {v1, v4, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    :goto_1
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getLeftIcon()I

    move-result v1

    if-lez v1, :cond_7

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getLeftIcon()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->generateIconView(I)Landroid/widget/ImageView;

    move-result-object v1

    iput-object v1, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mLeftIcon:Landroid/widget/ImageView;

    invoke-virtual {v4, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_7
    invoke-virtual {v4, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getRightIcon()I

    move-result v1

    if-lez v1, :cond_8

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->getRightIcon()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->generateIconView(I)Landroid/widget/ImageView;

    move-result-object p0

    iput-object p0, v0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;->mRightIcon:Landroid/widget/ImageView;

    invoke-virtual {v4, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_8
    :goto_2
    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    :cond_9
    return-void
.end method

.method public final getDotsColor()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->dotsColor:I

    return p0
.end method

.method public final getDotsSelectedColor()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->dotsSelectedColor:I

    return p0
.end method

.method public final getDotsSelectedColorDisable()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->dotsSelectedColorDisable:I

    return p0
.end method

.method public final getDotsSize()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->dotsSize:I

    return p0
.end method

.method public final getLeftIcon()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->leftIcon:I

    return p0
.end method

.method public final getMax()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->max:F

    return p0
.end method

.method public final getMin()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->min:F

    return p0
.end method

.method public final getOsWideSeekbarNew()Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->osWideSeekbarNew:Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar;

    return-object p0
.end method

.method public final getProgress()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->progress:F

    return p0
.end method

.method public final getRightIcon()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->rightIcon:I

    return p0
.end method

.method public final getSecondTrackColor()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->secondTrackColor:I

    return p0
.end method

.method public final getSecondTrackColorDisable()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->secondTrackColorDisable:I

    return p0
.end method

.method public final getSecondTrackWidth()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->secondTrackWidth:I

    return p0
.end method

.method public final getShowMiddlePoint()Z
    .locals 0

    iget-boolean p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->showMiddlePoint:Z

    return p0
.end method

.method public final getThumbHeightHios()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbHeightHios:F

    return p0
.end method

.method public final getThumbInMaxScal()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInMaxScal:F

    return p0
.end method

.method public final getThumbInMaxWidth()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInMaxWidth:I

    return p0
.end method

.method public final getThumbInWidth()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInWidth:I

    return p0
.end method

.method public final getThumbInsideColor()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInsideColor:I

    return p0
.end method

.method public final getThumbInsideColorDisable()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInsideColorDisable:I

    return p0
.end method

.method public final getThumbInsideUnAbleColorHios()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInsideUnAbleColorHios:I

    return p0
.end method

.method public final getThumbOutColor()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbOutColor:I

    return p0
.end method

.method public final getThumbOutColorDisable()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbOutColorDisable:I

    return p0
.end method

.method public final getThumbOutMaxScal()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbOutMaxScal:F

    return p0
.end method

.method public final getThumbOutWidth()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbOutWidth:I

    return p0
.end method

.method public final getTrackColor()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->trackColor:I

    return p0
.end method

.method public final getTrackWidth()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->trackWidth:I

    return p0
.end method

.method public final getTrackWidthMax()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->trackWidthMax:I

    return p0
.end method

.method public final setDotsColor(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->dotsColor:I

    return-void
.end method

.method public final setDotsSelectedColor(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->dotsSelectedColor:I

    return-void
.end method

.method public final setDotsSelectedColorDisable(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->dotsSelectedColorDisable:I

    return-void
.end method

.method public final setDotsSize(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->dotsSize:I

    return-void
.end method

.method public final setLeftIcon(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->leftIcon:I

    return-void
.end method

.method public final setMax(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->max:F

    return-void
.end method

.method public final setMin(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->min:F

    return-void
.end method

.method public final setProgress(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->progress:F

    return-void
.end method

.method public final setRightIcon(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->rightIcon:I

    return-void
.end method

.method public final setSecondTrackColor(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->secondTrackColor:I

    return-void
.end method

.method public final setSecondTrackColorDisable(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->secondTrackColorDisable:I

    return-void
.end method

.method public final setSecondTrackWidth(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->secondTrackWidth:I

    return-void
.end method

.method public final setShowMiddlePoint(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->showMiddlePoint:Z

    return-void
.end method

.method public final setThumbHeightHios(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbHeightHios:F

    return-void
.end method

.method public final setThumbInMaxScal(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInMaxScal:F

    return-void
.end method

.method public final setThumbInMaxWidth(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInMaxWidth:I

    return-void
.end method

.method public final setThumbInWidth(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInWidth:I

    return-void
.end method

.method public final setThumbInsideColor(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInsideColor:I

    return-void
.end method

.method public final setThumbInsideColorDisable(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInsideColorDisable:I

    return-void
.end method

.method public final setThumbInsideUnAbleColorHios(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbInsideUnAbleColorHios:I

    return-void
.end method

.method public final setThumbOutColor(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbOutColor:I

    return-void
.end method

.method public final setThumbOutColorDisable(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbOutColorDisable:I

    return-void
.end method

.method public final setThumbOutMaxScal(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbOutMaxScal:F

    return-void
.end method

.method public final setThumbOutWidth(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->thumbOutWidth:I

    return-void
.end method

.method public final setTrackColor(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->trackColor:I

    return-void
.end method

.method public final setTrackWidth(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->trackWidth:I

    return-void
.end method

.method public final setTrackWidthMax(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSeekbar$OSSeekBarBuilder;->trackWidthMax:I

    return-void
.end method
