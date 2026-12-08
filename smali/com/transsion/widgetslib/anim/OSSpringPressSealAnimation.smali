.class public final Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public endAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;

.field public mActionByUpEvent:Z

.field public mClickListener:Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$OnSpringClickListner;

.field public mCurrentEndValue:F

.field public mCurrentStartValue:F

.field public final mDampingRatio:F

.field public mDownX:F

.field public mDownY:F

.field public final mEndDampingRatio:F

.field public final mEndStiffness:F

.field public mEndValue:F

.field public final mFloatValueHolder:Landroidx/dynamicanimation/animation/FloatValueHolder;

.field public mInterruptAnimation:Z

.field public final mRegretEnable:Z

.field public final mStartStiffness:F

.field public final mTouchSlop:F

.field public final mViewHolder:Ljava/lang/ref/WeakReference;

.field public regret:Z

.field public startAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;


# direct methods
.method public constructor <init>(Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$Builder;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->regret:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mRegretEnable:Z

    iput-boolean v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mInterruptAnimation:Z

    iput-boolean v1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mActionByUpEvent:Z

    iget v2, p1, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$Builder;->finalValue:F

    iput v2, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mEndValue:F

    const/high16 v2, 0x43c80000    # 400.0f

    iput v2, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mEndStiffness:F

    iput v2, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mStartStiffness:F

    const v2, 0x3f63d70a    # 0.89f

    iput v2, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mDampingRatio:F

    iput v2, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mEndDampingRatio:F

    iget-object v2, p1, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$Builder;->floatValueHolder:Landroidx/dynamicanimation/animation/FloatValueHolder;

    iput-object v2, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mFloatValueHolder:Landroidx/dynamicanimation/animation/FloatValueHolder;

    iget-object v2, p1, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$Builder;->viewHolder:Ljava/lang/ref/WeakReference;

    iput-object v2, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mViewHolder:Ljava/lang/ref/WeakReference;

    const/4 v3, 0x0

    iput-object v3, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mClickListener:Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$OnSpringClickListner;

    iput-boolean v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mRegretEnable:Z

    iget-boolean p1, p1, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$Builder;->liquidEffect:Z

    if-eqz v2, :cond_0

    const/16 v3, 0x14

    int-to-float v3, v3

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    invoke-static {v1, v3, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    float-to-int v3, v3

    int-to-float v3, v3

    iput v3, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mTouchSlop:F

    :cond_0
    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mCurrentStartValue:F

    iget v3, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mEndValue:F

    iput v3, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mCurrentEndValue:F

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    sget-boolean v3, Lcom/transsion/widgetslib/util/Utils;->VERSION_T_GO:Z

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "accessibility"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    move-result v3

    if-eqz v3, :cond_2

    move v0, v1

    :cond_2
    if-nez v0, :cond_3

    invoke-virtual {v2, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    goto :goto_1

    :cond_3
    :goto_0
    new-instance v0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda3;

    invoke-direct {v0, v1, p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda3;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_1
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;

    invoke-direct {v0, v2, p0}, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;-><init>(Landroid/view/View;Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;)V

    :cond_4
    if-eqz p1, :cond_5

    const p1, 0x3f7d70a4    # 0.99f

    iput p1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mDampingRatio:F

    const p1, 0x3ecccccd    # 0.4f

    iput p1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mEndDampingRatio:F

    const/high16 p1, 0x437a0000    # 250.0f

    iput p1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mStartStiffness:F

    iput p1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mEndStiffness:F

    :cond_5
    return-void
.end method


# virtual methods
.method public final createEndAnimation(FF)Landroidx/dynamicanimation/animation/SpringAnimation;
    .locals 3

    new-instance v0, Landroidx/dynamicanimation/animation/SpringForce;

    invoke-direct {v0}, Landroidx/dynamicanimation/animation/SpringForce;-><init>()V

    iget v1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mEndStiffness:F

    invoke-virtual {v0, v1}, Landroidx/dynamicanimation/animation/SpringForce;->setStiffness(F)V

    iget v1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mEndDampingRatio:F

    invoke-virtual {v0, v1}, Landroidx/dynamicanimation/animation/SpringForce;->setDampingRatio(F)V

    float-to-double v1, p2

    iput-wide v1, v0, Landroidx/dynamicanimation/animation/SpringForce;->mFinalPosition:D

    new-instance p2, Landroidx/dynamicanimation/animation/SpringAnimation;

    iget-object v1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mFloatValueHolder:Landroidx/dynamicanimation/animation/FloatValueHolder;

    invoke-direct {p2, v1}, Landroidx/dynamicanimation/animation/SpringAnimation;-><init>(Landroidx/dynamicanimation/animation/FloatValueHolder;)V

    iput-object v0, p2, Landroidx/dynamicanimation/animation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    iput p1, p2, Landroidx/dynamicanimation/animation/SpringAnimation;->mValue:F

    const/4 p1, 0x1

    iput-boolean p1, p2, Landroidx/dynamicanimation/animation/SpringAnimation;->mStartValueIsSet:Z

    const/4 v0, 0x0

    iput v0, p2, Landroidx/dynamicanimation/animation/SpringAnimation;->mVelocity:F

    const v0, 0x3b03126f    # 0.002f

    iput v0, p2, Landroidx/dynamicanimation/animation/SpringAnimation;->mMinVisibleChange:F

    new-instance v0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$1;

    invoke-direct {v0, p0, p1}, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$1;-><init>(Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;I)V

    invoke-virtual {p2, v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->addUpdateListener(Landroidx/dynamicanimation/animation/DynamicAnimation$OnAnimationUpdateListener;)V

    new-instance v0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$2;

    invoke-direct {v0, p1, p0}, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$2;-><init>(ILjava/lang/Object;)V

    iget-object p0, p2, Landroidx/dynamicanimation/animation/SpringAnimation;->mEndListeners:Ljava/util/ArrayList;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object p2
.end method

.method public final createStartAnimation(FF)Landroidx/dynamicanimation/animation/SpringAnimation;
    .locals 3

    new-instance v0, Landroidx/dynamicanimation/animation/SpringForce;

    invoke-direct {v0}, Landroidx/dynamicanimation/animation/SpringForce;-><init>()V

    iget v1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mStartStiffness:F

    invoke-virtual {v0, v1}, Landroidx/dynamicanimation/animation/SpringForce;->setStiffness(F)V

    iget v1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mDampingRatio:F

    invoke-virtual {v0, v1}, Landroidx/dynamicanimation/animation/SpringForce;->setDampingRatio(F)V

    float-to-double v1, p2

    iput-wide v1, v0, Landroidx/dynamicanimation/animation/SpringForce;->mFinalPosition:D

    new-instance p2, Landroidx/dynamicanimation/animation/SpringAnimation;

    iget-object v1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mFloatValueHolder:Landroidx/dynamicanimation/animation/FloatValueHolder;

    invoke-direct {p2, v1}, Landroidx/dynamicanimation/animation/SpringAnimation;-><init>(Landroidx/dynamicanimation/animation/FloatValueHolder;)V

    iput-object v0, p2, Landroidx/dynamicanimation/animation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    iput p1, p2, Landroidx/dynamicanimation/animation/SpringAnimation;->mValue:F

    const/4 p1, 0x1

    iput-boolean p1, p2, Landroidx/dynamicanimation/animation/SpringAnimation;->mStartValueIsSet:Z

    const/4 p1, 0x0

    iput p1, p2, Landroidx/dynamicanimation/animation/SpringAnimation;->mVelocity:F

    const p1, 0x3b03126f    # 0.002f

    iput p1, p2, Landroidx/dynamicanimation/animation/SpringAnimation;->mMinVisibleChange:F

    new-instance p1, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$1;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$1;-><init>(Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;I)V

    invoke-virtual {p2, p1}, Landroidx/dynamicanimation/animation/SpringAnimation;->addUpdateListener(Landroidx/dynamicanimation/animation/DynamicAnimation$OnAnimationUpdateListener;)V

    new-instance p1, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$2;

    invoke-direct {p1, v0, p0}, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$2;-><init>(ILjava/lang/Object;)V

    iget-object p0, p2, Landroidx/dynamicanimation/animation/SpringAnimation;->mEndListeners:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object p2
.end method

.method public getEndValue()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mEndValue:F

    return p0
.end method

.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 10

    iget-boolean v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mInterruptAnimation:Z

    if-nez v0, :cond_c

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mDownX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mDownY:F

    iget-object v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->endAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;

    if-eqz v0, :cond_0

    iget-boolean v2, v0, Landroidx/dynamicanimation/animation/SpringAnimation;->mRunning:Z

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->cancel()V

    :cond_0
    iget v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mCurrentStartValue:F

    iget v2, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mCurrentEndValue:F

    invoke-virtual {p0, v0, v2}, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->createStartAnimation(FF)Landroidx/dynamicanimation/animation/SpringAnimation;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->startAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->start()V

    iget-object v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mClickListener:Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$OnSpringClickListner;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->regret:Z

    goto/16 :goto_1

    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x3

    if-eq v0, v2, :cond_7

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v4, :cond_2

    goto/16 :goto_0

    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v4, 0x2

    if-ne v0, v4, :cond_c

    iget-boolean v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mRegretEnable:Z

    if-nez v0, :cond_3

    invoke-virtual {p1, p2}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v4, 0x0

    cmpg-float v0, v0, v4

    if-ltz v0, :cond_5

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    cmpg-float v0, v0, v4

    if-ltz v0, :cond_5

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v0, v0, v4

    if-gtz v0, :cond_5

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v0, v0, v4

    if-gtz v0, :cond_5

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v4, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mDownX:F

    sub-float/2addr v0, v4

    float-to-double v4, v0

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v8, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mDownY:F

    sub-float/2addr v0, v8

    float-to-double v8, v0

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    add-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    iget v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mTouchSlop:F

    float-to-double v6, v0

    cmpl-double v0, v4, v6

    if-lez v0, :cond_4

    move v1, v2

    :cond_4
    if-eqz v1, :cond_c

    :cond_5
    iget-boolean v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->regret:Z

    if-nez v0, :cond_c

    iput-boolean v2, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->regret:Z

    iget-object v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->startAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;

    if-eqz v0, :cond_6

    iget-boolean v1, v0, Landroidx/dynamicanimation/animation/SpringAnimation;->mRunning:Z

    if-eqz v1, :cond_6

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->cancel()V

    :cond_6
    iget v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mCurrentStartValue:F

    cmpl-float v1, v0, v3

    if-eqz v1, :cond_c

    iget v1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mCurrentEndValue:F

    invoke-virtual {p0, v0, v1}, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->createEndAnimation(FF)Landroidx/dynamicanimation/animation/SpringAnimation;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->endAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->start()V

    goto :goto_1

    :cond_7
    :goto_0
    iget-boolean v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mActionByUpEvent:Z

    if-nez v0, :cond_8

    iput-boolean v2, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mActionByUpEvent:Z

    goto :goto_1

    :cond_8
    iget-boolean v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->regret:Z

    if-nez v0, :cond_b

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v4, :cond_9

    iput-boolean v2, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->regret:Z

    :cond_9
    iget-object v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->startAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;

    if-eqz v0, :cond_a

    iget-boolean v1, v0, Landroidx/dynamicanimation/animation/SpringAnimation;->mRunning:Z

    if-eqz v1, :cond_a

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->cancel()V

    :cond_a
    iget v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mCurrentStartValue:F

    cmpl-float v1, v0, v3

    if-eqz v1, :cond_b

    iget v1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mCurrentEndValue:F

    invoke-virtual {p0, v0, v1}, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->createEndAnimation(FF)Landroidx/dynamicanimation/animation/SpringAnimation;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->endAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->start()V

    :cond_b
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v2, :cond_c

    iget-object v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mClickListener:Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$OnSpringClickListner;

    if-eqz v0, :cond_c

    if-eqz p1, :cond_c

    iget-boolean p0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->regret:Z

    if-nez p0, :cond_c

    check-cast v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner$LiquidOnSpringClickListener;

    iget-object p0, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner$LiquidOnSpringClickListener;->mListenerWR:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlin/jvm/functions/Function0;

    if-eqz p0, :cond_c

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke$1()Ljava/lang/Object;

    :cond_c
    :goto_1
    invoke-virtual {p1, p2}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public setEndValue(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mEndValue:F

    iput p1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mCurrentEndValue:F

    return-void
.end method

.method public setOnSpringClickListener(Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$OnSpringClickListner;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mClickListener:Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$OnSpringClickListner;

    return-void
.end method
