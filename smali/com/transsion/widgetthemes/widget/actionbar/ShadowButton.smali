.class public Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;
.super Landroid/widget/ImageButton;
.source "SourceFile"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "AppCompatCustomView"
    }
.end annotation


# static fields
.field private static final BG_INSET:I = 0x4

.field private static final DEBUG:Z = false

.field private static final SHADOW_RADIUS:I = 0x3

.field private static final TAG:Ljava/lang/String; = "FloatButton"


# instance fields
.field private mBgInset:F

.field private mBgWidth:I

.field private mHeight:I

.field private mIsMultiWin:Z

.field private mPaint:Landroid/graphics/Paint;

.field private mShadowColor:I

.field private mShadowRadius:F

.field private mWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 2
    invoke-direct {p0, p1, p2}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, v0

    iput v1, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mShadowRadius:F

    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr v1, v0

    iput v1, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mBgInset:F

    sget-object v1, Lcom/transsion/widgetsThemes/R$styleable;->osFloatButton:[I

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v1, v2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    iget p2, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mShadowRadius:F

    const/4 v1, 0x1

    invoke-virtual {p1, v1, p2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    sub-float/2addr p2, v0

    iput p2, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mShadowRadius:F

    const p2, 0x6603a9f4

    invoke-virtual {p1, v2, p2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mShadowColor:I

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mBgWidth:I

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, v1, p1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getBackgroundTintList()Landroid/content/res/ColorStateList;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getBackgroundTintList()Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p1

    iget-object p2, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :goto_0
    iget p1, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mShadowRadius:F

    iget p2, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mShadowColor:I

    invoke-direct {p0, p1, p2}, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->initShadowPaint(FI)V

    return-void
.end method

.method private initShadowPaint(FI)V
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p1, p2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    return-void
.end method


# virtual methods
.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    iget v0, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mWidth:I

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget v1, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mBgWidth:I

    div-int/lit8 v2, v1, 0x2

    int-to-float v2, v2

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget-object v3, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onMeasure(II)V
    .locals 4

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    iget-boolean v0, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mIsMultiWin:Z

    if-eqz v0, :cond_0

    int-to-float p1, p1

    const/high16 v0, 0x3f400000    # 0.75f

    mul-float/2addr p1, v0

    float-to-int p1, p1

    int-to-double v0, p2

    const-wide/high16 v2, 0x3fe8000000000000L    # 0.75

    mul-double/2addr v0, v2

    double-to-int p2, v0

    :cond_0
    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public onSizeChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    if-lez p1, :cond_0

    iput p1, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mWidth:I

    iput p2, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mHeight:I

    int-to-float p1, p1

    iget p2, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mBgInset:F

    const/high16 p3, 0x40000000    # 2.0f

    mul-float/2addr p2, p3

    sub-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mBgWidth:I

    :cond_0
    return-void
.end method

.method public setMultiWindowMode(Z)V
    .locals 2

    iput-boolean p1, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mIsMultiWin:Z

    if-eqz p1, :cond_0

    iget v0, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mShadowRadius:F

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->setShadowRadius(F)V

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FloatButton, setMultiWindowMode() isMultiWin="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "os_fb"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setShadowColor(I)V
    .locals 1

    iput p1, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mShadowColor:I

    iget v0, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mShadowRadius:F

    invoke-direct {p0, v0, p1}, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->initShadowPaint(FI)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setShadowRadius(F)V
    .locals 1

    iput p1, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mShadowRadius:F

    iget v0, p0, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->mShadowColor:I

    invoke-direct {p0, p1, v0}, Lcom/transsion/widgetthemes/widget/actionbar/ShadowButton;->initShadowPaint(FI)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
