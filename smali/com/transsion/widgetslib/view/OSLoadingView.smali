.class public final Lcom/transsion/widgetslib/view/OSLoadingView;
.super Landroid/view/View;
.source "SourceFile"


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public final mAnimAppeal$delegate:Lkotlin/SynchronizedLazyImpl;

.field public final mAnimCircle$delegate:Lkotlin/SynchronizedLazyImpl;

.field public final mAnimRepel$delegate:Lkotlin/SynchronizedLazyImpl;

.field public mCenterLeftX:F

.field public mCenterLeftY:F

.field public mCenterRightX:F

.field public mCenterRightY:F

.field public mCenterX:F

.field public mCenterY:F

.field public mCircleRadius:F

.field public final mCubicRatio:F

.field public mCurrentAngle:F

.field public mDotColor:I

.field public final mIsSecondHome:Z

.field public mMeasuredSize:I

.field public mOutCircleRadiusStatic:F

.field public mOuterCircleRadius:F

.field public final mPaint$delegate:Lkotlin/SynchronizedLazyImpl;

.field public final mPath$delegate:Lkotlin/SynchronizedLazyImpl;

.field public mPullPercent:F

.field public mRunningType:I

.field public mType:I

.field public mVisibilityChangedReStartAnim:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    sget-object v1, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;->INSTANCE$2:Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

    invoke-static {v1}, Loneid/c;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/SynchronizedLazyImpl;

    move-result-object v1

    iput-object v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mPaint$delegate:Lkotlin/SynchronizedLazyImpl;

    sget-object v1, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;->INSTANCE:Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

    invoke-static {v1}, Loneid/c;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/SynchronizedLazyImpl;

    move-result-object v1

    iput-object v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mPath$delegate:Lkotlin/SynchronizedLazyImpl;

    new-instance v1, Lcom/transsion/widgetslib/view/OSLoadingView$mAnimRepel$2;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/transsion/widgetslib/view/OSLoadingView$mAnimRepel$2;-><init>(Lcom/transsion/widgetslib/view/OSLoadingView;I)V

    invoke-static {v1}, Loneid/c;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/SynchronizedLazyImpl;

    move-result-object v1

    iput-object v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mAnimAppeal$delegate:Lkotlin/SynchronizedLazyImpl;

    sget-object v1, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;->INSTANCE$1:Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

    invoke-static {v1}, Loneid/c;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/SynchronizedLazyImpl;

    move-result-object v1

    iput-object v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mAnimCircle$delegate:Lkotlin/SynchronizedLazyImpl;

    new-instance v1, Lcom/transsion/widgetslib/view/OSLoadingView$mAnimRepel$2;

    invoke-direct {v1, p0, v0}, Lcom/transsion/widgetslib/view/OSLoadingView$mAnimRepel$2;-><init>(Lcom/transsion/widgetslib/view/OSLoadingView;I)V

    invoke-static {v1}, Loneid/c;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/SynchronizedLazyImpl;

    move-result-object v1

    iput-object v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mAnimRepel$delegate:Lkotlin/SynchronizedLazyImpl;

    const v1, 0x3f19999a    # 0.6f

    iput v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCubicRatio:F

    const v1, 0x40c90fdb

    iput v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCurrentAngle:F

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/transsion/widgetslib/util/Utils;->isSecondHome(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mIsSecondHome:Z

    sget-object v1, Lcom/transsion/widgetslib/R$styleable;->OSLoadingView:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    const-string v1, "context.obtainStyledAttr\u2026.styleable.OSLoadingView)"

    invoke-static {p2, v1}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f0a0003

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/4 v3, 0x2

    invoke-virtual {p2, v3, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v1

    iput v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mType:I

    const v1, 0x7f06019c

    invoke-virtual {p1, v1}, Landroid/content/Context;->getColor(I)I

    move-result p1

    invoke-virtual {p2, v0, p1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mDotColor:I

    invoke-virtual {p2, v2, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mRunningType:I

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMPaint()Landroid/graphics/Paint;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setDither(Z)V

    iget p2, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mDotColor:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->initParams()V

    return-void
.end method

.method public static final synthetic access$getMAnimAppeal(Lcom/transsion/widgetslib/view/OSLoadingView;)Landroid/animation/ValueAnimator;
    .locals 0

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMAnimAppeal()Landroid/animation/ValueAnimator;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getMAnimCircle(Lcom/transsion/widgetslib/view/OSLoadingView;)Landroid/animation/ValueAnimator;
    .locals 0

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMAnimCircle()Landroid/animation/ValueAnimator;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getMAnimRepel(Lcom/transsion/widgetslib/view/OSLoadingView;)Landroid/animation/ValueAnimator;
    .locals 0

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMAnimRepel()Landroid/animation/ValueAnimator;

    move-result-object p0

    return-object p0
.end method

.method private final getDistance()D
    .locals 6

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterX:F

    iget v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterLeftX:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    iget v4, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterY:F

    iget p0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterLeftY:F

    sub-float/2addr v4, p0

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result p0

    float-to-double v4, p0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    add-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    return-wide v0
.end method

.method private final getMAnimAppeal()Landroid/animation/ValueAnimator;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mAnimAppeal$delegate:Lkotlin/SynchronizedLazyImpl;

    invoke-virtual {p0}, Lkotlin/SynchronizedLazyImpl;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method private final getMAnimCircle()Landroid/animation/ValueAnimator;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mAnimCircle$delegate:Lkotlin/SynchronizedLazyImpl;

    invoke-virtual {p0}, Lkotlin/SynchronizedLazyImpl;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method private final getMAnimRepel()Landroid/animation/ValueAnimator;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mAnimRepel$delegate:Lkotlin/SynchronizedLazyImpl;

    invoke-virtual {p0}, Lkotlin/SynchronizedLazyImpl;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method private final getMPaint()Landroid/graphics/Paint;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mPaint$delegate:Lkotlin/SynchronizedLazyImpl;

    invoke-virtual {p0}, Lkotlin/SynchronizedLazyImpl;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Paint;

    return-object p0
.end method

.method private final getMPath()Landroid/graphics/Path;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mPath$delegate:Lkotlin/SynchronizedLazyImpl;

    invoke-virtual {p0}, Lkotlin/SynchronizedLazyImpl;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Path;

    return-object p0
.end method


# virtual methods
.method public final doCirculateAnimation()V
    .locals 5

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMAnimCircle()Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x352

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;

    invoke-direct {v1}, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    new-instance v1, Lcom/transsion/widgetslib/view/OSLoadingView$$ExternalSyntheticLambda0;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/transsion/widgetslib/view/OSLoadingView$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/widgetslib/view/OSLoadingView;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMAnimAppeal()Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    new-instance v3, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;

    invoke-direct {v3}, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;-><init>()V

    invoke-virtual {v0, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    new-instance v3, Lcom/transsion/widgetslib/view/OSLoadingView$$ExternalSyntheticLambda0;

    const/4 v4, 0x1

    invoke-direct {v3, p0, v4}, Lcom/transsion/widgetslib/view/OSLoadingView$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/widgetslib/view/OSLoadingView;I)V

    invoke-virtual {v0, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMAnimRepel()Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    new-instance v1, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;

    invoke-direct {v1}, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    new-instance v1, Lcom/transsion/widgetslib/view/OSLoadingView$$ExternalSyntheticLambda0;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lcom/transsion/widgetslib/view/OSLoadingView$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/widgetslib/view/OSLoadingView;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v0}, Landroid/animation/Animator;->removeAllListeners()V

    new-instance v1, Landroidx/transition/Transition$3;

    const/4 v2, 0x7

    invoke-direct {v1, v2, p0}, Landroidx/transition/Transition$3;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public final drawCubic(Landroid/graphics/Canvas;)V
    .locals 23

    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getDistance()D

    move-result-wide v1

    iget v3, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOutCircleRadiusStatic:F

    iget v4, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCubicRatio:F

    mul-float/2addr v3, v4

    float-to-double v3, v3

    div-double/2addr v1, v3

    const-wide v3, 0x3feccccccccccccdL    # 0.9

    cmpl-double v3, v1, v3

    if-lez v3, :cond_0

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    :cond_0
    iget v3, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCircleRadius:F

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v3

    float-to-double v4, v4

    const/high16 v6, 0x40100000    # 2.25f

    mul-float/2addr v6, v3

    float-to-double v6, v6

    mul-double/2addr v6, v1

    sub-double/2addr v4, v6

    const/4 v6, 0x3

    int-to-float v6, v6

    mul-float/2addr v6, v3

    const/4 v7, 0x4

    int-to-float v7, v7

    div-float/2addr v6, v7

    float-to-double v6, v6

    cmpl-double v6, v4, v6

    if-lez v6, :cond_1

    float-to-double v4, v3

    :cond_1
    neg-float v6, v3

    float-to-double v6, v6

    cmpg-double v6, v4, v6

    if-gez v6, :cond_2

    neg-float v4, v3

    float-to-double v4, v4

    :cond_2
    const-wide v6, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v6

    const/4 v6, 0x6

    int-to-double v6, v6

    div-double/2addr v1, v6

    const-wide v6, 0x3ff921fb54442d18L    # 1.5707963267948966

    sub-double v1, v6, v1

    iget v8, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCurrentAngle:F

    float-to-double v8, v8

    const-wide v10, 0x401921fb54442d18L    # 6.283185307179586

    sub-double/2addr v10, v8

    const-wide/16 v8, 0x0

    cmpg-double v12, v10, v8

    if-gez v12, :cond_3

    move-wide v10, v8

    :cond_3
    iget v8, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterLeftX:F

    float-to-double v8, v8

    float-to-double v12, v3

    add-double v14, v1, v10

    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    mul-double v16, v16, v12

    add-double v8, v16, v8

    double-to-float v3, v8

    iget v8, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterLeftY:F

    float-to-double v8, v8

    iget v12, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCircleRadius:F

    float-to-double v12, v12

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    mul-double v16, v16, v12

    sub-double v8, v8, v16

    double-to-float v8, v8

    iget v9, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterRightX:F

    iget v12, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterLeftX:F

    sub-float/2addr v9, v12

    const/4 v13, 0x2

    int-to-float v13, v13

    div-float/2addr v9, v13

    add-float/2addr v9, v12

    move v12, v8

    float-to-double v8, v9

    sub-double/2addr v6, v10

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    mul-double v16, v16, v4

    sub-double v8, v8, v16

    double-to-float v8, v8

    iget v9, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterRightY:F

    move/from16 v16, v8

    iget v8, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterLeftY:F

    sub-float/2addr v9, v8

    div-float/2addr v9, v13

    add-float/2addr v9, v8

    float-to-double v8, v9

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v17

    mul-double v17, v17, v4

    sub-double v8, v8, v17

    double-to-float v8, v8

    iget v9, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterRightX:F

    move/from16 v17, v8

    float-to-double v8, v9

    move/from16 v18, v3

    iget v3, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCircleRadius:F

    move-wide/from16 v19, v14

    float-to-double v14, v3

    sub-double/2addr v10, v1

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    mul-double/2addr v1, v14

    sub-double/2addr v8, v1

    double-to-float v1, v8

    iget v2, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterRightY:F

    float-to-double v2, v2

    iget v8, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCircleRadius:F

    float-to-double v8, v8

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    mul-double/2addr v14, v8

    add-double/2addr v14, v2

    double-to-float v2, v14

    iget v3, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterLeftX:F

    float-to-double v8, v3

    iget v3, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCircleRadius:F

    float-to-double v14, v3

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v21

    mul-double v21, v21, v14

    add-double v8, v21, v8

    double-to-float v3, v8

    iget v8, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterLeftY:F

    float-to-double v8, v8

    iget v14, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCircleRadius:F

    float-to-double v14, v14

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    mul-double/2addr v10, v14

    sub-double/2addr v8, v10

    double-to-float v8, v8

    iget v9, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterRightX:F

    iget v10, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterLeftX:F

    sub-float/2addr v9, v10

    div-float/2addr v9, v13

    add-float/2addr v9, v10

    float-to-double v9, v9

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    mul-double/2addr v14, v4

    add-double/2addr v14, v9

    double-to-float v9, v14

    iget v10, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterRightY:F

    iget v11, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterLeftY:F

    sub-float/2addr v10, v11

    div-float/2addr v10, v13

    add-float/2addr v10, v11

    float-to-double v10, v10

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    mul-double/2addr v6, v4

    add-double/2addr v6, v10

    double-to-float v4, v6

    iget v5, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterRightX:F

    float-to-double v5, v5

    iget v7, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCircleRadius:F

    float-to-double v10, v7

    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    mul-double/2addr v13, v10

    sub-double/2addr v5, v13

    double-to-float v5, v5

    iget v6, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterRightY:F

    float-to-double v6, v6

    iget v10, v0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCircleRadius:F

    float-to-double v10, v10

    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    mul-double/2addr v13, v10

    add-double/2addr v13, v6

    double-to-float v6, v13

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMPath()Landroid/graphics/Path;

    move-result-object v7

    move/from16 v10, v18

    invoke-virtual {v7, v10, v12}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMPath()Landroid/graphics/Path;

    move-result-object v7

    move/from16 v10, v16

    move/from16 v11, v17

    invoke-virtual {v7, v10, v11, v1, v2}, Landroid/graphics/Path;->quadTo(FFFF)V

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMPath()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMPath()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1, v9, v4, v3, v8}, Landroid/graphics/Path;->quadTo(FFFF)V

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMPath()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMPath()Landroid/graphics/Path;

    move-result-object v1

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMPaint()Landroid/graphics/Paint;

    move-result-object v0

    move-object/from16 v2, p1

    invoke-virtual {v2, v1, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method public final getMVisibilityChangedReStartAnim()Z
    .locals 0

    iget-boolean p0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mVisibilityChangedReStartAnim:Z

    return p0
.end method

.method public final initParams()V
    .locals 6

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mType:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0004

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const v3, 0x7f0a0002

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0701ed

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0701eb

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0701ec

    :goto_0
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOutCircleRadiusStatic:F

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mType:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    if-ne v0, v1, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0701ea

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    if-ne v0, v1, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0701e8

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0701e9

    :goto_1
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOutCircleRadiusStatic:F

    const/4 v2, 0x2

    int-to-float v3, v2

    div-float/2addr v1, v3

    iput v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOutCircleRadiusStatic:F

    div-float/2addr v0, v3

    iput v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCircleRadius:F

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mRunningType:I

    const/4 v3, 0x0

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    move v1, v3

    :goto_2
    iput v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOuterCircleRadius:F

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMAnimAppeal()Landroid/animation/ValueAnimator;

    move-result-object v0

    new-array v1, v2, [F

    iget v4, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOutCircleRadiusStatic:F

    const/4 v5, 0x0

    aput v4, v1, v5

    const/4 v4, 0x1

    aput v3, v1, v4

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMAnimRepel()Landroid/animation/ValueAnimator;

    move-result-object v0

    new-array v1, v2, [F

    aput v3, v1, v5

    iget p0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOutCircleRadiusStatic:F

    aput p0, v1, v4

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 0

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->release()V

    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    const-string v0, "canvas"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mIsSecondHome:Z

    if-eqz v0, :cond_0

    const v0, 0x3f666666    # 0.9f

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3dccccd0    # 0.100000024f

    mul-float/2addr v0, v1

    const/4 v2, 0x2

    int-to-float v2, v2

    div-float/2addr v0, v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    div-float/2addr v3, v2

    invoke-virtual {p1, v0, v3}, Landroid/graphics/Canvas;->translate(FF)V

    :cond_0
    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMPath()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mRunningType:I

    const/4 v1, 0x1

    iget v2, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCubicRatio:F

    if-ne v0, v1, :cond_2

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterX:F

    iget v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOutCircleRadiusStatic:F

    iget v3, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mPullPercent:F

    mul-float v4, v1, v3

    sub-float v4, v0, v4

    iput v4, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterLeftX:F

    iget v5, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mMeasuredSize:I

    int-to-float v6, v5

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    iput v6, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterLeftY:F

    mul-float/2addr v1, v3

    add-float/2addr v1, v0

    iput v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterRightX:F

    int-to-float v0, v5

    div-float/2addr v0, v7

    iput v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterRightY:F

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCircleRadius:F

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMPaint()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p1, v4, v6, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterRightX:F

    iget v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterRightY:F

    iget v3, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCircleRadius:F

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMPaint()Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getDistance()D

    move-result-wide v0

    iget v3, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOutCircleRadiusStatic:F

    mul-float/2addr v3, v2

    float-to-double v2, v3

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_4

    :cond_1
    :goto_0
    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/OSLoadingView;->drawCubic(Landroid/graphics/Canvas;)V

    goto/16 :goto_1

    :cond_2
    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterX:F

    iget v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOuterCircleRadius:F

    iget v3, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCurrentAngle:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v1, v3

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterLeftX:F

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterY:F

    iget v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOuterCircleRadius:F

    iget v3, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCurrentAngle:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v1, v3

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterLeftY:F

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterX:F

    iget v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOuterCircleRadius:F

    iget v3, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCurrentAngle:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v1, v3

    add-float/2addr v1, v0

    iput v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterRightX:F

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterY:F

    iget v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOuterCircleRadius:F

    iget v3, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCurrentAngle:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v1, v3

    add-float/2addr v1, v0

    iput v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterRightY:F

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterLeftX:F

    iget v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterLeftY:F

    iget v3, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCircleRadius:F

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMPaint()Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterRightX:F

    iget v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterRightY:F

    iget v3, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCircleRadius:F

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMPaint()Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getDistance()D

    move-result-wide v0

    iget v3, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOutCircleRadiusStatic:F

    mul-float/2addr v3, v2

    float-to-double v2, v3

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_4

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCurrentAngle:F

    float-to-double v1, v0

    const-wide v3, 0x3fe0c152382d7365L    # 0.5235987755982988

    cmpl-double v1, v1, v3

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    if-lez v1, :cond_3

    float-to-double v4, v0

    cmpg-double v1, v4, v2

    if-ltz v1, :cond_1

    :cond_3
    float-to-double v0, v0

    sub-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_4

    goto/16 :goto_0

    :cond_4
    :goto_1
    return-void
.end method

.method public final onLayout(ZIIII)V
    .locals 0

    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    iget p1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mRunningType:I

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMAnimAppeal()Landroid/animation/ValueAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->doCirculateAnimation()V

    :cond_0
    return-void
.end method

.method public final onMeasure(II)V
    .locals 2

    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    const/high16 p2, 0x40000000    # 2.0f

    if-ne p1, p2, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0702b7

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    if-ge p1, p2, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0a0004

    :goto_0
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0702b6

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    if-ge p1, p2, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0a0003

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0a0002

    goto :goto_0

    :goto_1
    iput p1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mType:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->initParams()V

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    goto :goto_2

    :cond_2
    iget p1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOutCircleRadiusStatic:F

    const/4 p2, 0x2

    int-to-float v0, p2

    mul-float/2addr p1, v0

    iget v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCircleRadius:F

    mul-float/2addr v1, v0

    add-float/2addr v1, p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result p1

    int-to-float p1, p1

    add-float/2addr v1, p1

    float-to-int p1, v1

    invoke-virtual {p0, p1, p1}, Landroid/view/View;->setMeasuredDimension(II)V

    :goto_2
    iput p1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mMeasuredSize:I

    int-to-float p2, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    iput p2, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterX:F

    int-to-float p1, p1

    div-float/2addr p1, v0

    iput p1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCenterY:F

    return-void
.end method

.method public final onVisibilityChanged(Landroid/view/View;I)V
    .locals 1

    const-string v0, "changedView"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->release()V

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mRunningType:I

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->startLoadingAnimation()V

    :cond_1
    :goto_0
    return-void
.end method

.method public final release()V
    .locals 2

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMAnimRepel()Landroid/animation/ValueAnimator;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/Animator;->removeAllListeners()V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMAnimCircle()Landroid/animation/ValueAnimator;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_1
    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMAnimAppeal()Landroid/animation/ValueAnimator;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_2
    const v0, 0x40c90fdb

    iput v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCurrentAngle:F

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOutCircleRadiusStatic:F

    iput v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOuterCircleRadius:F

    return-void
.end method

.method public final setDotColor(I)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mDotColor:I

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMPaint()Landroid/graphics/Paint;

    move-result-object p1

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mDotColor:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public final setMVisibilityChangedReStartAnim(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mVisibilityChangedReStartAnim:Z

    return-void
.end method

.method public final setPullPercent(F)V
    .locals 2

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mRunningType:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    iput v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mRunningType:I

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->release()V

    iput p1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mPullPercent:F

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public setRunningType(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mRunningType:I

    if-nez p1, :cond_0

    iget p1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOutCircleRadiusStatic:F

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput p1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOuterCircleRadius:F

    return-void
.end method

.method public final startLoadingAnimation()V
    .locals 2

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMAnimAppeal()Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMAnimRepel()Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->getMAnimCircle()Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_2

    return-void

    :cond_2
    const v0, 0x40c90fdb

    iput v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mCurrentAngle:F

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOutCircleRadiusStatic:F

    iput v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOuterCircleRadius:F

    iput v1, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mRunningType:I

    iput v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOuterCircleRadius:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->doCirculateAnimation()V

    return-void
.end method
