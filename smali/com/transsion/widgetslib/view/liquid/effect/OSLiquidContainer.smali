.class public final Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public final TAG:Ljava/lang/String;

.field public final isDialog:Z

.field public isUseUnionBlur:Z

.field public mBlendColor:I

.field public mBlurNightMode:Z

.field public mBlurRadius:F

.field public mBrandAlpha:F

.field public mBrandColor:I

.field public mDefaultBgColor:I

.field public mForceBCEffect:Z

.field public mHasCustomBgColor:Z

.field public mMaskBlendColor:I

.field public mMixLevel:I

.field public final mOSLiquidDrawable:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;

.field public mShowBlendColor:Z

.field public mShowBlendColor2:Z

.field public mShowBlur:Z

.field public mShowOutLine:Z

.field public final tranView$delegate:Lkotlin/SynchronizedLazyImpl;

.field public final unionEffect$delegate:Lkotlin/SynchronizedLazyImpl;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 10

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string v1, "OSLiquidContainer"

    iput-object v1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->TAG:Ljava/lang/String;

    sget-object v2, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;->INSTANCE$3:Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

    new-instance v3, Lkotlin/SynchronizedLazyImpl;

    invoke-direct {v3, v2}, Lkotlin/SynchronizedLazyImpl;-><init>(Lkotlin/jvm/functions/Function0;)V

    iput-object v3, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->tranView$delegate:Lkotlin/SynchronizedLazyImpl;

    new-instance v2, Lokhttp3/Handshake$peerCertificates$2;

    const/4 v3, 0x3

    invoke-direct {v2, v3, p0}, Lokhttp3/Handshake$peerCertificates$2;-><init>(ILjava/lang/Object;)V

    new-instance v4, Lkotlin/SynchronizedLazyImpl;

    invoke-direct {v4, v2}, Lkotlin/SynchronizedLazyImpl;-><init>(Lkotlin/jvm/functions/Function0;)V

    iput-object v4, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->unionEffect$delegate:Lkotlin/SynchronizedLazyImpl;

    new-instance v2, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;

    invoke-direct {v2, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;-><init>(Landroid/content/Context;)V

    const v4, 0x3f733333    # 0.95f

    invoke-virtual {v2, v4}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->setEndsLeftTop(F)V

    iput-object v2, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mOSLiquidDrawable:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;

    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor:Z

    iput-boolean v4, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor2:Z

    iput-boolean v4, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowOutLine:Z

    iput-boolean v4, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlur:Z

    const-string v5, "#80262626"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMaskBlendColor:I

    sget-object v5, Landroid/graphics/BlendMode;->SRC_OVER:Landroid/graphics/BlendMode;

    const/high16 v5, 0x3f800000    # 1.0f

    iput v5, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandAlpha:F

    new-instance v5, Lcom/transsion/hubsdk/api/graphics/TranOutline;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f06023c

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    iput v5, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    const v5, 0x7f06023b

    invoke-virtual {p1, v5}, Landroid/content/Context;->getColor(I)I

    move-result v5

    const v6, 0x7f0403b3

    invoke-static {v6, v5, p1}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result v5

    invoke-direct {p0, v5}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setMDefaultBgColor(I)V

    sget-object v5, Lcom/transsion/widgetslib/R$styleable;->OSLiquidContainer:[I

    invoke-virtual {p1, p2, v5, v0, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v5

    const-string v6, "obtainStyledAttributes(s\u2026efStyleAttr, defStyleRes)"

    invoke-static {v5, v6}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v7, 0x1e

    invoke-static {p1, v7}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result v7

    const/16 v8, 0x9

    invoke-virtual {v5, v8, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v7

    iget v8, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    invoke-virtual {v5, v4, v8}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v8

    iput v8, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    const/16 v8, 0xb

    iget-boolean v9, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor:Z

    invoke-virtual {v5, v8, v9}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v8

    iput-boolean v8, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor:Z

    const/16 v8, 0xc

    iget-boolean v9, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor2:Z

    invoke-virtual {v5, v8, v9}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v8

    iput-boolean v8, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor2:Z

    const/16 v8, 0xe

    iget-boolean v9, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowOutLine:Z

    invoke-virtual {v5, v8, v9}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v8

    iput-boolean v8, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowOutLine:Z

    const/16 v8, 0xd

    iget-boolean v9, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlur:Z

    invoke-virtual {v5, v8, v9}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v8

    iput-boolean v8, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlur:Z

    const/4 v8, 0x7

    iget v9, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMixLevel:I

    invoke-virtual {v5, v8, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v8

    iput v8, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMixLevel:I

    const/4 v8, 0x6

    iget-boolean v9, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->isDialog:Z

    invoke-virtual {v5, v8, v9}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v8

    iput-boolean v8, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->isDialog:Z

    iget v8, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandAlpha:F

    invoke-virtual {v5, v3, v8}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v8

    iput v8, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandAlpha:F

    iget-boolean v8, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mForceBCEffect:Z

    const/4 v9, 0x5

    invoke-virtual {v5, v9, v8}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v8

    iput-boolean v8, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mForceBCEffect:Z

    invoke-virtual {v2, v8}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->setForceBCEffect(Z)V

    const v8, 0x7f0403db

    filled-new-array {v8}, [I

    move-result-object v8

    invoke-virtual {p1, p2, v8, v0, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-static {p1, v6}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v6, 0x7f060290

    invoke-virtual {p2, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandColor:I

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandColor:I

    const/4 p2, 0x4

    invoke-virtual {v5, p2, p1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandColor:I

    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMixLevel:I

    const/4 v6, 0x2

    if-eq p1, v6, :cond_3

    if-eq p1, v3, :cond_2

    if-eq p1, p2, :cond_1

    if-eq p1, v9, :cond_0

    invoke-virtual {v5}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f07027c

    goto :goto_0

    :cond_0
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f07027a

    goto :goto_0

    :cond_1
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f070279

    goto :goto_0

    :cond_2
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f07027b

    goto :goto_0

    :cond_3
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f07027d

    :goto_0
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurRadius:F

    float-to-int p1, p1

    invoke-virtual {v5, v6, p1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurRadius:F

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 p2, 0x20

    if-ne p1, p2, :cond_4

    move p1, v4

    goto :goto_1

    :cond_4
    move p1, v0

    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v3, "nightMode = "

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p2, 0x8

    invoke-virtual {v5, p2, p1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurNightMode:Z

    int-to-float p1, v7

    invoke-virtual {v2, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->setRadius(F)V

    invoke-virtual {v5, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mHasCustomBgColor:Z

    if-nez p1, :cond_5

    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMixLevel:I

    iget-boolean p2, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurNightMode:Z

    invoke-virtual {p0, p1, p2}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBCDefaultColor(IZ)I

    move-result p1

    goto :goto_2

    :cond_5
    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mDefaultBgColor:I

    invoke-virtual {v5, v0, p1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    :goto_2
    invoke-direct {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setMDefaultBgColor(I)V

    iget-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowOutLine:Z

    invoke-virtual {v2, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->setShowOutline(Z)V

    iget-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor2:Z

    invoke-virtual {v2, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->setShowBlendColor2(Z)V

    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    sget-object p1, Landroid/graphics/BlendMode;->COLOR_DODGE:Landroid/graphics/BlendMode;

    invoke-virtual {p0, v0}, Landroid/view/View;->setWillNotDraw(Z)V

    invoke-virtual {v2}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->getCornerRadius()F

    move-result p1

    new-instance p2, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer$updOutLineRadius$1;

    invoke-direct {p2, p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer$updOutLineRadius$1;-><init>(Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;F)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    invoke-virtual {p0, v4}, Landroid/view/View;->setClipToOutline(Z)V

    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdrop(I)V

    return-void
.end method

.method public static setBackdropRenderEffect(Landroid/view/View;Landroid/graphics/RenderEffect;)V
    .locals 5

    :try_start_0
    const-class v0, Landroid/view/View;

    const-string v1, "setBackdropRenderEffectWrapper"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Landroid/graphics/RenderEffect;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "ddd"

    const-string v0, "reflect call setBackdropRenderEffect fail:"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private final setMDefaultBgColor(I)V
    .locals 1

    iput p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mDefaultBgColor:I

    iget-object v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mOSLiquidDrawable:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->setDefaultBgColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method private final setUnionBackdrop(I)V
    .locals 11

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->getUnionEffect()Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33411:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->getService(Ljava/lang/String;Z)Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;

    move-result-object v0

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-interface {v0, v3}, Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;->enableLocalBlurRadius(F)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->getUnionEffect()Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->getService(Ljava/lang/String;Z)Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;

    move-result-object v0

    invoke-interface {v0}, Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;->enableUnionBlur()V

    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->getUnionEffect()Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;

    move-result-object v0

    sget-object v3, Landroid/graphics/BlendMode;->COLOR_DODGE:Landroid/graphics/BlendMode;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->getService(Ljava/lang/String;Z)Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;

    move-result-object v4

    move v6, p1

    invoke-interface/range {v4 .. v10}, Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;->enableBlendColorLight(IIIIII)V

    :cond_0
    iget-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor:Z

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type android.view.View"

    invoke-static {v3, v4}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v3

    if-eq v3, v2, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    invoke-static {v2, v4}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v1

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setUnionBackdrop:mShowBlendColor:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ",resourceName:"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public final clearBackdropRenderEffect(Landroid/view/View;)V
    .locals 5

    :try_start_0
    const-class v0, Landroid/view/View;

    const-string v1, "setBackdropRenderEffectWrapper"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Landroid/graphics/RenderEffect;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->TAG:Ljava/lang/String;

    const-string v0, "reflect call setBackdropRenderEffect fail:"

    invoke-static {p0, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public final getBrandAlpha()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandAlpha:F

    return p0
.end method

.method public final getMixLevel()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMixLevel:I

    return p0
.end method

.method public final getTranView()Lcom/transsion/hubsdk/api/view/TranView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->tranView$delegate:Lkotlin/SynchronizedLazyImpl;

    invoke-virtual {p0}, Lkotlin/SynchronizedLazyImpl;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/transsion/hubsdk/api/view/TranView;

    return-object p0
.end method

.method public final getUnionEffect()Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->unionEffect$delegate:Lkotlin/SynchronizedLazyImpl;

    invoke-virtual {p0}, Lkotlin/SynchronizedLazyImpl;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;

    return-object p0
.end method

.method public final mixLightColor(II)V
    .locals 3

    new-instance v0, Landroid/graphics/BlendModeColorFilter;

    sget-object v1, Landroid/graphics/BlendMode;->COLOR_DODGE:Landroid/graphics/BlendMode;

    invoke-direct {v0, p1, v1}, Landroid/graphics/BlendModeColorFilter;-><init>(ILandroid/graphics/BlendMode;)V

    invoke-static {v0}, Landroid/graphics/RenderEffect;->createColorFilterEffect(Landroid/graphics/ColorFilter;)Landroid/graphics/RenderEffect;

    move-result-object p1

    const-string v0, "createColorFilterEffect(colorFilter1)"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/graphics/BlendModeColorFilter;

    sget-object v1, Landroid/graphics/BlendMode;->SRC_OVER:Landroid/graphics/BlendMode;

    invoke-direct {v0, p2, v1}, Landroid/graphics/BlendModeColorFilter;-><init>(ILandroid/graphics/BlendMode;)V

    invoke-static {v0}, Landroid/graphics/RenderEffect;->createColorFilterEffect(Landroid/graphics/ColorFilter;)Landroid/graphics/RenderEffect;

    move-result-object p2

    const-string v0, "createColorFilterEffect(colorFilter2)"

    invoke-static {p2, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurRadius:F

    sget-object v1, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v0, v0, v1}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v0

    const-string v1, "createBlurEffect(mBlurRa\u2026s, Shader.TileMode.CLAMP)"

    invoke-static {v0, v1}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, p1}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object p1

    const-string p2, "createChainEffect(renderEffect12, renderEffect1)"

    invoke-static {p1, p2}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v0}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object p1

    const-string p2, "createChainEffect(chainEffect1, blurEffect)"

    invoke-static {p1, p2}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget p2, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurRadius:F

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setBackDropInner: mBlurRadius = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->TAG:Ljava/lang/String;

    invoke-static {v1, p2}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean p2, Lcom/transsion/widgetslib/util/Utils;->glShowBlendColor:Z

    if-eqz p2, :cond_0

    iget-boolean p2, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor:Z

    if-eqz p2, :cond_0

    invoke-static {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdropRenderEffect(Landroid/view/View;Landroid/graphics/RenderEffect;)V

    goto :goto_0

    :cond_0
    invoke-static {p0, v0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdropRenderEffect(Landroid/view/View;Landroid/graphics/RenderEffect;)V

    :goto_0
    return-void
.end method

.method public final onAttachedToWindow()V
    .locals 3

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->OS_LIQUID_SUPPORT:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->isUseUnionBlur:Z

    iget-boolean v1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->isDialog:Z

    if-nez v0, :cond_0

    if-eqz v1, :cond_2

    :cond_0
    if-eqz v1, :cond_1

    invoke-static {}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->getApiLevel()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->getUnionEffect()Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33461:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->getService(Ljava/lang/String;Z)Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;

    move-result-object v0

    invoke-interface {v0}, Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;->setRequestWindowType()V

    :cond_1
    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->getTranView()Lcom/transsion/hubsdk/api/view/TranView;

    move-result-object v0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->getUnionEffect()Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33411:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/transsion/hubsdk/api/view/TranView;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/view/ITranViewAdapter;

    move-result-object v0

    invoke-interface {v0, p0, v1}, Lcom/transsion/hubsdk/interfaces/view/ITranViewAdapter;->setUnionRenderEffect(Landroid/view/View;Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;)V

    :cond_2
    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    const-string v0, "canvas"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mOSLiquidDrawable:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    move v3, v5

    :goto_0
    if-nez v3, :cond_b

    cmpg-float v3, v1, v2

    if-nez v3, :cond_1

    move v3, v4

    goto :goto_1

    :cond_1
    move v3, v5

    :goto_1
    if-eqz v3, :cond_2

    goto :goto_5

    :cond_2
    const-string v3, "GradientBorder"

    invoke-static {v3}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    const/4 v3, -0x1

    iget v6, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->actualHeight:I

    if-eq v6, v3, :cond_3

    int-to-float v1, v6

    :cond_3
    iget v6, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->actualWidth:I

    if-eq v6, v3, :cond_4

    int-to-float v0, v6

    :cond_4
    iget-object v3, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->rectClip:Landroid/graphics/RectF;

    invoke-virtual {v3, v2, v2, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->LIQUID_GLASS_SUPPORT:Z

    iget-object v1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->bgPaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_9

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->OS_LIQUID_SUPPORT:Z

    if-eqz v0, :cond_5

    iget-boolean v2, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->mForceBCEffect:Z

    if-eqz v2, :cond_6

    :cond_5
    iget v2, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->mDefaultBgColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget v2, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->cornerRadius:F

    invoke-virtual {p1, v3, v2, v2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_6
    iget-object v1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->shadowPaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->mForceBCEffect:Z

    if-nez v0, :cond_7

    invoke-virtual {v1}, Landroid/graphics/Paint;->getBlendMode()Landroid/graphics/BlendMode;

    move-result-object v0

    goto :goto_2

    :cond_7
    const/4 v0, 0x0

    :goto_2
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setBlendMode(Landroid/graphics/BlendMode;)V

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->glShowOutLine:Z

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->mShowOutLine:Z

    if-eqz v0, :cond_8

    goto :goto_3

    :cond_8
    move v4, v5

    :goto_3
    if-eqz v4, :cond_a

    iget-object v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->gradientLeftTop:Landroid/graphics/LinearGradient;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->cornerRadius:F

    invoke-virtual {p1, v3, p0, p0, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_4

    :cond_9
    iget v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->mDefaultBgColor:I

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->cornerRadius:F

    invoke-virtual {p1, v3, p0, p0, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_a
    :goto_4
    invoke-static {}, Landroid/os/Trace;->endSection()V

    :cond_b
    :goto_5
    return-void
.end method

.method public final onSizeChanged(IIII)V
    .locals 10

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mOSLiquidDrawable:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    int-to-double p2, p2

    int-to-double v0, p1

    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide p3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "degree: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string p3, " radian:"

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iget-object p4, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->TAG:Ljava/lang/String;

    invoke-static {p4, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1, p2}, Ljava/lang/Math;->sin(D)D

    move-result-wide p3

    invoke-static {p1, p2}, Ljava/lang/Math;->cos(D)D

    move-result-wide p1

    mul-double/2addr v0, p3

    iget v2, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->distanceGap:F

    float-to-double v2, v2

    mul-double/2addr v0, v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    mul-double/2addr p3, v0

    double-to-float v5, p3

    mul-double/2addr v0, p1

    double-to-float v6, v0

    new-instance p1, Landroid/graphics/LinearGradient;

    iget-object v7, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->colors:[I

    iget-object v8, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->positionsLT:[F

    sget-object v9, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    move-object v2, p1

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->gradientLeftTop:Landroid/graphics/LinearGradient;

    return-void
.end method

.method public final setActualWidth(I)V
    .locals 1

    iget-object v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mOSLiquidDrawable:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->setActualWidth(I)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setBCDefaultColor(IZ)I
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setBCBackDropInner = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " blurNightMode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->TAG:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const v0, 0x7f060249

    const v1, 0x7f060248

    const v2, 0x7f0403a9

    const v3, 0x7f060233

    const v4, 0x7f0403a5

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_3

    :pswitch_0
    if-eqz p2, :cond_2

    goto :goto_0

    :pswitch_1
    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandAlpha:F

    const/16 p2, 0xff

    int-to-float p2, p2

    mul-float/2addr p1, p2

    float-to-int p1, p1

    iget p2, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandColor:I

    invoke-static {p2}, Landroid/graphics/Color;->red(I)I

    move-result p2

    iget v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandColor:I

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v0

    iget v1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandColor:I

    invoke-static {v1}, Landroid/graphics/Color;->blue(I)I

    move-result v1

    invoke-static {p1, p2, v0, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandColor:I

    move p0, p1

    goto :goto_4

    :pswitch_2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p2, :cond_0

    const p1, 0x7f060228

    goto :goto_1

    :cond_0
    const p1, 0x7f0403a4

    const p2, 0x7f060227

    goto :goto_2

    :pswitch_3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p2, :cond_1

    const p1, 0x7f060242

    goto :goto_1

    :cond_1
    const p1, 0x7f0403a7

    const p2, 0x7f060241

    goto :goto_2

    :pswitch_4
    if-eqz p2, :cond_2

    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0

    goto :goto_4

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2, v1}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result p0

    goto :goto_4

    :pswitch_5
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p2, :cond_3

    const p1, 0x7f060237

    :goto_1
    invoke-virtual {p0, p1}, Landroid/content/Context;->getColor(I)I

    move-result p0

    goto :goto_4

    :cond_3
    const p1, 0x7f0403a6

    const p2, 0x7f060236

    :goto_2
    invoke-static {p0, p1, p2}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result p0

    goto :goto_4

    :goto_3
    :pswitch_6
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v4, v3}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result p0

    :goto_4
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final setBackdrop(I)V
    .locals 22

    move-object/from16 v0, p0

    move/from16 v1, p1

    iput v1, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    sget-boolean v2, Lcom/transsion/widgetslib/util/Utils;->OS_LIQUID_SUPPORT:Z

    if-nez v2, :cond_0

    return-void

    :cond_0
    sget-boolean v2, Lcom/transsion/widgetslib/util/Utils;->glShowBlur:Z

    if-eqz v2, :cond_18

    iget-boolean v2, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlur:Z

    if-eqz v2, :cond_18

    iget-boolean v2, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mForceBCEffect:Z

    if-eqz v2, :cond_1

    goto/16 :goto_a

    :cond_1
    iget-boolean v2, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->isUseUnionBlur:Z

    if-eqz v2, :cond_2

    invoke-virtual {v0, v0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->clearBackdropRenderEffect(Landroid/view/View;)V

    invoke-direct/range {p0 .. p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setUnionBackdrop(I)V

    return-void

    :cond_2
    iget-object v13, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->TAG:Ljava/lang/String;

    iget-boolean v14, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->isDialog:Z

    const v15, 0x7f06022b

    const v3, 0x7f06022c

    const v5, 0x7f060229

    const v9, 0x7f060245

    const v7, 0x7f060246

    const v4, 0x7f060243

    const v2, 0x7f06024c

    const v19, 0x7f06024b

    const v20, 0x7f060235

    if-eqz v14, :cond_10

    invoke-virtual {v0, v0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->clearBackdropRenderEffect(Landroid/view/View;)V

    iget-boolean v1, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurNightMode:Z

    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->getUnionEffect()Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;

    move-result-object v14

    iget v12, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurRadius:F

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33411:Ljava/lang/String;

    const/4 v11, 0x1

    invoke-virtual {v14, v10, v11}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->getService(Ljava/lang/String;Z)Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;

    move-result-object v14

    invoke-interface {v14, v12}, Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;->enableLocalBlurRadius(F)V

    sget-boolean v12, Lcom/transsion/widgetslib/util/Utils;->glShowBlendColor:Z

    if-nez v12, :cond_3

    goto/16 :goto_6

    :cond_3
    iget-boolean v12, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor:Z

    if-nez v12, :cond_4

    goto/16 :goto_6

    :cond_4
    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->getUnionEffect()Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v12, v10, v11}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->getService(Ljava/lang/String;Z)Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;

    move-result-object v12

    invoke-interface {v12}, Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;->enableCrossWindowBlur()V

    iget v12, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMixLevel:I

    iget v14, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurRadius:F

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v6, "liquidLevel = "

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " mBlurRadius = "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v6, " blurNightMode = "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v13, v6}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    iget v6, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMixLevel:I

    const/4 v8, 0x0

    if-eqz v6, :cond_f

    if-eq v6, v11, :cond_d

    const/4 v12, 0x2

    if-eq v6, v12, :cond_b

    const/4 v2, 0x3

    if-eq v6, v2, :cond_9

    const/4 v2, 0x4

    if-eq v6, v2, :cond_7

    const/4 v2, 0x5

    if-eq v6, v2, :cond_5

    move v1, v8

    move v4, v1

    goto/16 :goto_2

    :cond_5
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v1, :cond_6

    const v1, 0x7f060232

    invoke-virtual {v2, v1}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f060231

    invoke-virtual {v2, v3}, Landroid/content/Context;->getColor(I)I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f060230

    invoke-virtual {v3, v4}, Landroid/content/Context;->getColor(I)I

    move-result v3

    sget-object v4, Landroid/graphics/BlendMode;->DARKEN:Landroid/graphics/BlendMode;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    sget-object v5, Landroid/graphics/BlendMode;->LIGHTEN:Landroid/graphics/BlendMode;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    sget-object v6, Landroid/graphics/BlendMode;->SRC_OVER:Landroid/graphics/BlendMode;

    move v8, v5

    move/from16 v21, v3

    move v3, v2

    move/from16 v2, v21

    goto/16 :goto_1

    :cond_6
    const v1, 0x7f06022e

    invoke-virtual {v2, v1}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f06022f

    invoke-virtual {v2, v3}, Landroid/content/Context;->getColor(I)I

    move-result v2

    sget-object v3, Landroid/graphics/BlendMode;->LUMINOSITY:Landroid/graphics/BlendMode;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    sget-object v4, Landroid/graphics/BlendMode;->DARKEN:Landroid/graphics/BlendMode;

    goto/16 :goto_4

    :cond_7
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v1, :cond_8

    invoke-virtual {v2, v15}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/Context;->getColor(I)I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    move-object v4, v3

    move v3, v2

    const v2, 0x7f06022d

    goto :goto_0

    :cond_8
    invoke-virtual {v2, v5}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f06022a

    goto/16 :goto_3

    :cond_9
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v1, :cond_a

    invoke-virtual {v2, v9}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v7}, Landroid/content/Context;->getColor(I)I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    move-object v4, v3

    move v3, v2

    const v2, 0x7f060247

    goto :goto_0

    :cond_a
    invoke-virtual {v2, v4}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f060244

    goto/16 :goto_3

    :cond_b
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v1, :cond_c

    invoke-virtual {v3, v2}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f06024d

    invoke-virtual {v2, v3}, Landroid/content/Context;->getColor(I)I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    move-object v4, v3

    move v3, v2

    const v2, 0x7f06024e

    :goto_0
    invoke-virtual {v4, v2}, Landroid/content/Context;->getColor(I)I

    move-result v2

    sget-object v4, Landroid/graphics/BlendMode;->SRC_OVER:Landroid/graphics/BlendMode;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    sget-object v5, Landroid/graphics/BlendMode;->LUMINOSITY:Landroid/graphics/BlendMode;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    sget-object v6, Landroid/graphics/BlendMode;->COLOR_BURN:Landroid/graphics/BlendMode;

    move v8, v5

    :goto_1
    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    move/from16 v21, v3

    move v3, v2

    move/from16 v2, v21

    goto :goto_5

    :cond_c
    const v1, 0x7f06024a

    invoke-virtual {v3, v1}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    move/from16 v3, v19

    goto :goto_3

    :cond_d
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v1, :cond_e

    const v1, 0x7f06023a

    invoke-virtual {v2, v1}, Landroid/content/Context;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/BlendMode;->COLOR_DODGE:Landroid/graphics/BlendMode;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    move v4, v2

    :goto_2
    move v2, v8

    move v3, v2

    move v5, v3

    goto :goto_5

    :cond_e
    const v1, 0x7f060238

    invoke-virtual {v2, v1}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f060239

    goto :goto_3

    :cond_f
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f060234

    invoke-virtual {v1, v2}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    move/from16 v3, v20

    :goto_3
    invoke-virtual {v2, v3}, Landroid/content/Context;->getColor(I)I

    move-result v2

    sget-object v3, Landroid/graphics/BlendMode;->COLOR_DODGE:Landroid/graphics/BlendMode;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    sget-object v4, Landroid/graphics/BlendMode;->SRC_OVER:Landroid/graphics/BlendMode;

    :goto_4
    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    move v5, v8

    move v8, v4

    move v4, v3

    move v3, v5

    :goto_5
    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->getUnionEffect()Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6, v10, v11}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->getService(Ljava/lang/String;Z)Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;

    move-result-object v12

    move v13, v4

    move v14, v1

    move v15, v8

    move/from16 v16, v2

    move/from16 v17, v5

    move/from16 v18, v3

    invoke-interface/range {v12 .. v18}, Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;->enableBlendColorLight(IIIIII)V

    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->getUnionEffect()Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v10, v11}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;->getService(Ljava/lang/String;Z)Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;

    move-result-object v12

    move v13, v4

    move v14, v1

    move v15, v8

    move/from16 v16, v2

    move/from16 v17, v5

    move/from16 v18, v3

    invoke-interface/range {v12 .. v18}, Lcom/transsion/hubsdk/interfaces/view/ITranUnionRenderEffectAdapter;->enableBlendColorDark(IIIIII)V

    :goto_6
    return-void

    :cond_10
    iget-boolean v6, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurNightMode:Z

    iget v8, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMixLevel:I

    const-string v10, "createChainEffect(renderEffect1, blurEffect)"

    const-string v11, "setBackDropInner: mBlurRadius = "

    const-string v12, "createBlurEffect(mBlurRa\u2026s, Shader.TileMode.CLAMP)"

    const-string v14, "createColorFilterEffect(colorFilter1)"

    packed-switch v8, :pswitch_data_0

    iget v2, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMaskBlendColor:I

    invoke-virtual {v0, v2, v1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mixLightColor(II)V

    goto/16 :goto_a

    :pswitch_0
    if-eqz v6, :cond_17

    goto/16 :goto_8

    :pswitch_1
    iget v1, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandAlpha:F

    const/16 v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    iget v2, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandColor:I

    invoke-static {v2}, Landroid/graphics/Color;->red(I)I

    move-result v2

    iget v3, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandColor:I

    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v3

    iget v4, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandColor:I

    invoke-static {v4}, Landroid/graphics/Color;->blue(I)I

    move-result v4

    invoke-static {v1, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    new-instance v2, Landroid/graphics/BlendModeColorFilter;

    sget-object v3, Landroid/graphics/BlendMode;->SRC_OVER:Landroid/graphics/BlendMode;

    invoke-direct {v2, v1, v3}, Landroid/graphics/BlendModeColorFilter;-><init>(ILandroid/graphics/BlendMode;)V

    invoke-static {v2}, Landroid/graphics/RenderEffect;->createColorFilterEffect(Landroid/graphics/ColorFilter;)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-static {v1, v14}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget v2, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurRadius:F

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v2, v2, v3}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v2

    invoke-static {v2, v12}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v2}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-static {v1, v10}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget v3, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurRadius:F

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v13, v3}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v3, Lcom/transsion/widgetslib/util/Utils;->glShowBlendColor:Z

    if-eqz v3, :cond_11

    iget-boolean v3, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor:Z

    if-eqz v3, :cond_11

    invoke-static {v0, v1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdropRenderEffect(Landroid/view/View;Landroid/graphics/RenderEffect;)V

    goto/16 :goto_a

    :cond_11
    invoke-static {v0, v2}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdropRenderEffect(Landroid/view/View;Landroid/graphics/RenderEffect;)V

    goto/16 :goto_a

    :pswitch_2
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v6, :cond_12

    const v2, 0x7f06022d

    invoke-virtual {v1, v2}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/Context;->getColor(I)I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    goto :goto_7

    :cond_12
    invoke-virtual {v1, v5}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f06022a

    goto/16 :goto_9

    :pswitch_3
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v6, :cond_13

    const v2, 0x7f060247

    invoke-virtual {v1, v2}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v7}, Landroid/content/Context;->getColor(I)I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    move v15, v9

    goto :goto_7

    :cond_13
    invoke-virtual {v1, v4}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f060244

    goto/16 :goto_9

    :pswitch_4
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v6, :cond_15

    const v3, 0x7f06024e

    invoke-virtual {v1, v3}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f06024d

    invoke-virtual {v3, v4}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    move v15, v2

    move v2, v3

    move-object v3, v4

    :goto_7
    invoke-virtual {v3, v15}, Landroid/content/Context;->getColor(I)I

    move-result v3

    new-instance v4, Landroid/graphics/BlendModeColorFilter;

    sget-object v5, Landroid/graphics/BlendMode;->COLOR_BURN:Landroid/graphics/BlendMode;

    invoke-direct {v4, v1, v5}, Landroid/graphics/BlendModeColorFilter;-><init>(ILandroid/graphics/BlendMode;)V

    invoke-static {v4}, Landroid/graphics/RenderEffect;->createColorFilterEffect(Landroid/graphics/ColorFilter;)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-static {v1, v14}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Landroid/graphics/BlendModeColorFilter;

    sget-object v5, Landroid/graphics/BlendMode;->LUMINOSITY:Landroid/graphics/BlendMode;

    invoke-direct {v4, v2, v5}, Landroid/graphics/BlendModeColorFilter;-><init>(ILandroid/graphics/BlendMode;)V

    invoke-static {v4}, Landroid/graphics/RenderEffect;->createColorFilterEffect(Landroid/graphics/ColorFilter;)Landroid/graphics/RenderEffect;

    move-result-object v2

    const-string v4, "createColorFilterEffect(colorFilter2)"

    invoke-static {v2, v4}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Landroid/graphics/BlendModeColorFilter;

    sget-object v5, Landroid/graphics/BlendMode;->SRC_OVER:Landroid/graphics/BlendMode;

    invoke-direct {v4, v3, v5}, Landroid/graphics/BlendModeColorFilter;-><init>(ILandroid/graphics/BlendMode;)V

    invoke-static {v4}, Landroid/graphics/RenderEffect;->createColorFilterEffect(Landroid/graphics/ColorFilter;)Landroid/graphics/RenderEffect;

    move-result-object v3

    const-string v4, "createColorFilterEffect(colorFilter3)"

    invoke-static {v3, v4}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget v4, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurRadius:F

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v4, v4, v5}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v4

    invoke-static {v4, v12}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v2}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object v1

    const-string v2, "createChainEffect(renderEffect1, renderEffect12)"

    invoke-static {v1, v2}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v3}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object v1

    const-string v2, "createChainEffect(chainEffect1, renderEffect13)"

    invoke-static {v1, v2}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v4}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object v1

    const-string v2, "createChainEffect(chainEffect2, blurEffect)"

    invoke-static {v1, v2}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget v2, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurRadius:F

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v13, v2}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v2, Lcom/transsion/widgetslib/util/Utils;->glShowBlendColor:Z

    if-eqz v2, :cond_14

    iget-boolean v2, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor:Z

    if-eqz v2, :cond_14

    invoke-static {v0, v1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdropRenderEffect(Landroid/view/View;Landroid/graphics/RenderEffect;)V

    goto/16 :goto_a

    :cond_14
    invoke-static {v0, v4}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdropRenderEffect(Landroid/view/View;Landroid/graphics/RenderEffect;)V

    goto/16 :goto_a

    :cond_15
    const v2, 0x7f06024a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    move/from16 v3, v19

    goto :goto_9

    :pswitch_5
    if-eqz v6, :cond_17

    :goto_8
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f06023a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getColor(I)I

    move-result v1

    new-instance v2, Landroid/graphics/BlendModeColorFilter;

    sget-object v3, Landroid/graphics/BlendMode;->LUMINOSITY:Landroid/graphics/BlendMode;

    invoke-direct {v2, v1, v3}, Landroid/graphics/BlendModeColorFilter;-><init>(ILandroid/graphics/BlendMode;)V

    invoke-static {v2}, Landroid/graphics/RenderEffect;->createColorFilterEffect(Landroid/graphics/ColorFilter;)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-static {v1, v14}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget v2, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurRadius:F

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v2, v2, v3}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v2

    invoke-static {v2, v12}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v2}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-static {v1, v10}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget v3, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurRadius:F

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v13, v3}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v3, Lcom/transsion/widgetslib/util/Utils;->glShowBlendColor:Z

    if-eqz v3, :cond_16

    iget-boolean v3, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor:Z

    if-eqz v3, :cond_16

    invoke-static {v0, v1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdropRenderEffect(Landroid/view/View;Landroid/graphics/RenderEffect;)V

    goto :goto_a

    :cond_16
    invoke-static {v0, v2}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdropRenderEffect(Landroid/view/View;Landroid/graphics/RenderEffect;)V

    goto :goto_a

    :cond_17
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f060238

    invoke-virtual {v1, v2}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f060239

    goto :goto_9

    :pswitch_6
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f060234

    invoke-virtual {v1, v2}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    move/from16 v3, v20

    :goto_9
    invoke-virtual {v2, v3}, Landroid/content/Context;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mixLightColor(II)V

    :cond_18
    :goto_a
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final setBlurNightMode(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurNightMode:Z

    if-eq v0, p1, :cond_0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurNightMode:Z

    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdrop(I)V

    :cond_0
    return-void
.end method

.method public final setBlurRadius(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurRadius:F

    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdrop(I)V

    return-void
.end method

.method public final setBrandAlpha(F)V
    .locals 2

    iget v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMixLevel:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    iget v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandAlpha:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    iput p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandAlpha:F

    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdrop(I)V

    :cond_1
    return-void
.end method

.method public final setBrandColor(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandColor:I

    if-eq v0, p1, :cond_1

    iput p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBrandColor:I

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->OS_LIQUID_SUPPORT:Z

    if-eqz v0, :cond_0

    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdrop(I)V

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mHasCustomBgColor:Z

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setMDefaultBgColor(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final setDefaultBgColor(I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setMDefaultBgColor(I)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mHasCustomBgColor:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setFillColor(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMaskBlendColor:I

    const/4 p1, -0x1

    iput p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMixLevel:I

    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdrop(I)V

    return-void
.end method

.method public final setForceBCEffect(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mForceBCEffect:Z

    iget-object v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mOSLiquidDrawable:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->setForceBCEffect(Z)V

    if-eqz p1, :cond_0

    invoke-virtual {p0, p0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->clearBackdropRenderEffect(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdrop(I)V

    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setGradientStrokeColor([I)V
    .locals 1

    const-string v0, "color"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mOSLiquidDrawable:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->setGradientStrokeColor([I)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setLiquidLevel(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMixLevel:I

    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdrop(I)V

    return-void
.end method

.method public final setMixLevel(I)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMixLevel:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMixLevel:I

    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdrop(I)V

    iget-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mHasCustomBgColor:Z

    if-nez p1, :cond_0

    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mMixLevel:I

    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurNightMode:Z

    invoke-virtual {p0, p1, v0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBCDefaultColor(IZ)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setMDefaultBgColor(I)V

    :cond_0
    return-void
.end method

.method public final setNightMode(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurNightMode:Z

    if-eq p1, v0, :cond_0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlurNightMode:Z

    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdrop(I)V

    :cond_0
    return-void
.end method

.method public final setPositionsLT([F)V
    .locals 1

    const-string v0, "floatArray"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mOSLiquidDrawable:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->setPositionsLT([F)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setRadius(F)V
    .locals 1

    iget-object v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mOSLiquidDrawable:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->setRadius(F)V

    invoke-virtual {v0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->getCornerRadius()F

    move-result p1

    new-instance v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer$updOutLineRadius$1;

    invoke-direct {v0, p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer$updOutLineRadius$1;-><init>(Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setShowBlenderColor(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor:Z

    if-eq v0, p1, :cond_0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor:Z

    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdrop(I)V

    :cond_0
    return-void
.end method

.method public final setShowBlenderColor2(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlendColor2:Z

    iget-object v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mOSLiquidDrawable:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->setShowBlendColor2(Z)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setShowBlur(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlur:Z

    if-eq v0, p1, :cond_0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowBlur:Z

    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdrop(I)V

    :cond_0
    return-void
.end method

.method public final setShowOutline(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mShowOutLine:Z

    iget-object v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mOSLiquidDrawable:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->setShowOutline(Z)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setStrokeBlendMode(Landroid/graphics/BlendMode;)V
    .locals 1

    const-string v0, "blendMode"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mOSLiquidDrawable:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidDrawable;->setStrokeBlendMode(Landroid/graphics/BlendMode;)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setUseUnionBlur(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->isUseUnionBlur:Z

    iget p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->mBlendColor:I

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->setBackdrop(I)V

    return-void
.end method
