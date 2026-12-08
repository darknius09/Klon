.class public Lcom/transsion/widgetslib/view/BadgeView;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public corner:I

.field public mBackgroundColor:I

.field public mContext:Landroid/content/Context;

.field public mCurrentRedPointType:I

.field public mHaveOuterCircle:Z

.field public mHeight:I

.field public final mNumColor:I

.field public mNumText:Ljava/lang/String;

.field public mOutCircleWidth:I

.field public mOuterCircleBgColor:I

.field public mOuterRectf:Landroid/graphics/RectF;

.field public mPadding:I

.field public mPaintBg:Landroid/graphics/Paint;

.field public mPaintText:Landroid/graphics/Paint;

.field public mPlusWidth:F

.field public mRectf:Landroid/graphics/RectF;

.field public mTextSize:I

.field public mTextWidth:F

.field public mWidth:I

.field public plusTextSize:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string v0, "#FFFFFF"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumColor:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mCurrentRedPointType:I

    iput-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mContext:Landroid/content/Context;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mRectf:Landroid/graphics/RectF;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mOuterRectf:Landroid/graphics/RectF;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintBg:Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object v1, Lcom/transsion/widgetslib/R$styleable;->OSRedPointTextView:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x4

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/view/BadgeView;->mCurrentRedPointType:I

    const/4 p2, 0x2

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    const/16 v1, 0x63

    if-le p2, v1, :cond_0

    const-string p2, "99+"

    iput-object p2, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    :cond_0
    iget p2, p0, Lcom/transsion/widgetslib/view/BadgeView;->mCurrentRedPointType:I

    invoke-virtual {p0, p2}, Lcom/transsion/widgetslib/view/BadgeView;->setRedPointType(I)V

    iget-object p2, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    iput-object p2, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHaveOuterCircle:Z

    const p2, 0x7f040003

    filled-new-array {p2}, [I

    move-result-object p2

    iget-object v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p2}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p2

    iget-object v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mContext:Landroid/content/Context;

    const v3, 0x7f040429

    const v4, 0x7f060365

    invoke-static {v1, v3, v4}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    iput v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mBackgroundColor:I

    iget-object v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mContext:Landroid/content/Context;

    const v3, 0x7f0600c4

    invoke-virtual {v1, v3}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    const/4 v1, 0x3

    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mOuterCircleBgColor:I

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mContext:Landroid/content/Context;

    invoke-static {p1, v2}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mOutCircleWidth:I

    iget p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mCurrentRedPointType:I

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/BadgeView;->setRedPointType(I)V

    return-void
.end method

.method public static dp2px(I)I
    .locals 2

    int-to-float p0, p0

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p0, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method


# virtual methods
.method public getBackgroundColor()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mBackgroundColor:I

    return p0
.end method

.method public getRedPointType()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mCurrentRedPointType:I

    return p0
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHaveOuterCircle:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintBg:Landroid/graphics/Paint;

    iget v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mOuterCircleBgColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mOuterRectf:Landroid/graphics/RectF;

    iget v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->corner:I

    int-to-float v2, v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintBg:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintBg:Landroid/graphics/Paint;

    iget v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mBackgroundColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mRectf:Landroid/graphics/RectF;

    iget v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->corner:I

    iget v2, p0, Lcom/transsion/widgetslib/view/BadgeView;->mOutCircleWidth:I

    sub-int v3, v1, v2

    int-to-float v3, v3

    sub-int/2addr v1, v2

    int-to-float v1, v1

    iget-object v2, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintBg:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintBg:Landroid/graphics/Paint;

    iget v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mBackgroundColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mOuterRectf:Landroid/graphics/RectF;

    iget v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->corner:I

    int-to-float v2, v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintBg:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :goto_0
    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Paint$FontMetrics;->bottom:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float v0, v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHeight:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    add-float/2addr v1, v0

    float-to-int v0, v1

    iget v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mWidth:I

    int-to-float v1, v1

    iget v3, p0, Lcom/transsion/widgetslib/view/BadgeView;->mTextWidth:F

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    float-to-int v1, v1

    iget-object v3, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    const-string v4, "+"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    int-to-float v1, v1

    int-to-float v0, v0

    iget-object v5, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v0, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    iget v3, p0, Lcom/transsion/widgetslib/view/BadgeView;->plusTextSize:I

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    iget v3, v0, Landroid/graphics/Paint$FontMetrics;->bottom:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float v0, v3, v0

    div-float/2addr v0, v2

    sub-float/2addr v0, v3

    iget v2, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHeight:I

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    add-float/2addr v2, v0

    float-to-int v0, v2

    iget v2, p0, Lcom/transsion/widgetslib/view/BadgeView;->mTextWidth:F

    iget v3, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPlusWidth:F

    sub-float/2addr v2, v3

    add-float/2addr v2, v1

    int-to-float v0, v0

    iget-object v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v2, v0, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    iget p0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mTextSize:I

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setTextSize(F)V

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    int-to-float v1, v1

    int-to-float v0, v0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v0, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public final onMeasure(II)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    iget p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mWidth:I

    iget p2, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHeight:I

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public setBackgroundColor(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mBackgroundColor:I

    iget p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mCurrentRedPointType:I

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/BadgeView;->setRedPointType(I)V

    return-void
.end method

.method public setRedPointType(I)V
    .locals 9

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintBg:Landroid/graphics/Paint;

    iget v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mBackgroundColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    iget v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mCurrentRedPointType:I

    const/4 v0, 0x6

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eqz p1, :cond_b

    const/16 v3, 0x8

    const/4 v4, 0x1

    if-eq p1, v4, :cond_a

    const/16 v5, 0xc

    if-eq p1, v1, :cond_9

    const/4 v6, 0x3

    const/4 v7, 0x4

    const-string v8, "+"

    if-eq p1, v6, :cond_6

    if-eq p1, v7, :cond_3

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    goto/16 :goto_3

    :cond_0
    const/16 p1, 0x14

    invoke-static {p1}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHeight:I

    invoke-static {v7}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPadding:I

    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHaveOuterCircle:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mOutCircleWidth:I

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPadding:I

    :cond_1
    invoke-static {v5}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mTextSize:I

    invoke-static {v3}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->plusTextSize:I

    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    iget v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mTextSize:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    invoke-virtual {p1, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    iget v2, p0, Lcom/transsion/widgetslib/view/BadgeView;->plusTextSize:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPlusWidth:F

    add-float/2addr p1, v0

    goto/16 :goto_0

    :cond_2
    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    goto/16 :goto_0

    :cond_3
    const/16 p1, 0x10

    invoke-static {p1}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHeight:I

    invoke-static {v7}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    iget v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mOutCircleWidth:I

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPadding:I

    iget-boolean v5, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHaveOuterCircle:Z

    if-eqz v5, :cond_4

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPadding:I

    :cond_4
    const/16 p1, 0xa

    invoke-static {p1}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mTextSize:I

    invoke-static {v3}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->plusTextSize:I

    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    iget v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mTextSize:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    invoke-virtual {p1, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    iget v2, p0, Lcom/transsion/widgetslib/view/BadgeView;->plusTextSize:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPlusWidth:F

    add-float/2addr p1, v0

    goto :goto_0

    :cond_5
    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    goto :goto_0

    :cond_6
    const/16 p1, 0xe

    invoke-static {p1}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHeight:I

    invoke-static {v7}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPadding:I

    iget-boolean v3, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHaveOuterCircle:Z

    if-eqz v3, :cond_7

    iget v3, p0, Lcom/transsion/widgetslib/view/BadgeView;->mOutCircleWidth:I

    sub-int/2addr p1, v3

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPadding:I

    :cond_7
    const/16 p1, 0x9

    invoke-static {p1}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mTextSize:I

    invoke-static {v0}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->plusTextSize:I

    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    iget v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mTextSize:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    invoke-virtual {p1, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    iget v2, p0, Lcom/transsion/widgetslib/view/BadgeView;->plusTextSize:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPlusWidth:F

    add-float/2addr p1, v0

    goto :goto_0

    :cond_8
    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mNumText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    :goto_0
    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mTextWidth:F

    iget p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mTextWidth:F

    iget v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPadding:I

    mul-int/2addr v0, v1

    int-to-float v0, v0

    add-float/2addr p1, v0

    float-to-int p1, p1

    goto :goto_2

    :cond_9
    invoke-static {v5}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    goto :goto_1

    :cond_a
    invoke-static {v3}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    goto :goto_1

    :cond_b
    invoke-static {v0}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    :goto_1
    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHeight:I

    invoke-static {v2}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPadding:I

    invoke-static {v2}, Lcom/transsion/widgetslib/view/BadgeView;->dp2px(I)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mTextSize:I

    :cond_c
    iget p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHeight:I

    :goto_2
    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mWidth:I

    :goto_3
    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mPaintText:Landroid/graphics/Paint;

    iget v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mTextSize:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-boolean p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHaveOuterCircle:Z

    if-eqz p1, :cond_d

    iget p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mWidth:I

    iget v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mOutCircleWidth:I

    mul-int/lit8 v2, v0, 0x2

    add-int/2addr v2, p1

    iput v2, p0, Lcom/transsion/widgetslib/view/BadgeView;->mWidth:I

    iget p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHeight:I

    mul-int/2addr v0, v1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHeight:I

    :cond_d
    iget p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHeight:I

    div-int/lit8 v0, p1, 0x2

    iput v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->corner:I

    iget v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mWidth:I

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mWidth:I

    iget-object v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mOuterRectf:Landroid/graphics/RectF;

    int-to-float p1, p1

    iget v1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHeight:I

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, p1, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget-boolean p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHaveOuterCircle:Z

    if-eqz p1, :cond_e

    iget-object p1, p0, Lcom/transsion/widgetslib/view/BadgeView;->mRectf:Landroid/graphics/RectF;

    iget v0, p0, Lcom/transsion/widgetslib/view/BadgeView;->mOutCircleWidth:I

    int-to-float v1, v0

    int-to-float v2, v0

    iget v3, p0, Lcom/transsion/widgetslib/view/BadgeView;->mWidth:I

    sub-int/2addr v3, v0

    int-to-float v3, v3

    iget v4, p0, Lcom/transsion/widgetslib/view/BadgeView;->mHeight:I

    sub-int/2addr v4, v0

    int-to-float v0, v4

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/RectF;->set(FFFF)V

    :cond_e
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method
