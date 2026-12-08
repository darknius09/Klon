.class public final Lcom/transsion/dynamicanimation/SpringForce;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public mBlendDuration:J

.field public mBlendStartTime:J

.field public mDampedFreq:D

.field public mDampingRatio:D

.field public mFinalPosition:D

.field public mGammaMinus:D

.field public mGammaPlus:D

.field public mInitialized:Z

.field public mIsBlending:Z

.field public final mMassState:Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;

.field public mNaturalFreq:D

.field public mOriginalDamping:D

.field public mOriginalStiffness:D

.field public mTargetDamping:D

.field public mTargetStiffness:D

.field public mValueThreshold:D

.field public mVelocityThreshold:D


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0x4097700000000000L    # 1500.0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/transsion/dynamicanimation/SpringForce;->mNaturalFreq:D

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    iput-wide v0, p0, Lcom/transsion/dynamicanimation/SpringForce;->mDampingRatio:D

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/transsion/dynamicanimation/SpringForce;->mInitialized:Z

    const-wide v1, 0x7fefffffffffffffL    # Double.MAX_VALUE

    iput-wide v1, p0, Lcom/transsion/dynamicanimation/SpringForce;->mFinalPosition:D

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/transsion/dynamicanimation/SpringForce;->mBlendDuration:J

    iput-boolean v0, p0, Lcom/transsion/dynamicanimation/SpringForce;->mIsBlending:Z

    iput-wide v1, p0, Lcom/transsion/dynamicanimation/SpringForce;->mBlendStartTime:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/transsion/dynamicanimation/SpringForce;->mOriginalStiffness:D

    iput-wide v0, p0, Lcom/transsion/dynamicanimation/SpringForce;->mOriginalDamping:D

    iput-wide v0, p0, Lcom/transsion/dynamicanimation/SpringForce;->mTargetStiffness:D

    iput-wide v0, p0, Lcom/transsion/dynamicanimation/SpringForce;->mTargetDamping:D

    new-instance v0, Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;

    invoke-direct {v0}, Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;-><init>()V

    iput-object v0, p0, Lcom/transsion/dynamicanimation/SpringForce;->mMassState:Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;

    return-void
.end method


# virtual methods
.method public final setDampingRatio(F)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_0

    float-to-double v0, p1

    iput-wide v0, p0, Lcom/transsion/dynamicanimation/SpringForce;->mDampingRatio:D

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/transsion/dynamicanimation/SpringForce;->mInitialized:Z

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Damping ratio must be non-negative"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final setStiffness(F)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-lez v0, :cond_0

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/transsion/dynamicanimation/SpringForce;->mNaturalFreq:D

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/transsion/dynamicanimation/SpringForce;->mInitialized:Z

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Spring stiffness constant must be positive."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final updateValues(DDJ)Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;
    .locals 16

    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/transsion/dynamicanimation/SpringForce;->mIsBlending:Z

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/transsion/dynamicanimation/SpringForce;->mBlendStartTime:J

    sub-long/2addr v1, v3

    long-to-float v1, v1

    iget-wide v2, v0, Lcom/transsion/dynamicanimation/SpringForce;->mBlendDuration:J

    long-to-float v2, v2

    cmpl-float v3, v1, v2

    if-ltz v3, :cond_1

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/transsion/dynamicanimation/SpringForce;->mIsBlending:Z

    iget-wide v1, v0, Lcom/transsion/dynamicanimation/SpringForce;->mTargetStiffness:D

    double-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/transsion/dynamicanimation/SpringForce;->setStiffness(F)V

    iget-wide v1, v0, Lcom/transsion/dynamicanimation/SpringForce;->mTargetDamping:D

    double-to-float v1, v1

    goto :goto_0

    :cond_1
    div-float/2addr v1, v2

    mul-float v2, v1, v1

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v1, v3

    const/high16 v3, 0x40400000    # 3.0f

    sub-float/2addr v3, v1

    mul-float/2addr v3, v2

    iget-wide v1, v0, Lcom/transsion/dynamicanimation/SpringForce;->mOriginalStiffness:D

    iget-wide v4, v0, Lcom/transsion/dynamicanimation/SpringForce;->mTargetStiffness:D

    sub-double/2addr v4, v1

    float-to-double v6, v3

    mul-double/2addr v4, v6

    add-double/2addr v4, v1

    iget-wide v1, v0, Lcom/transsion/dynamicanimation/SpringForce;->mOriginalDamping:D

    iget-wide v8, v0, Lcom/transsion/dynamicanimation/SpringForce;->mTargetDamping:D

    sub-double/2addr v8, v1

    mul-double/2addr v8, v6

    add-double/2addr v8, v1

    double-to-float v1, v4

    invoke-virtual {v0, v1}, Lcom/transsion/dynamicanimation/SpringForce;->setStiffness(F)V

    double-to-float v1, v8

    :goto_0
    invoke-virtual {v0, v1}, Lcom/transsion/dynamicanimation/SpringForce;->setDampingRatio(F)V

    :goto_1
    iget-boolean v1, v0, Lcom/transsion/dynamicanimation/SpringForce;->mInitialized:Z

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    if-eqz v1, :cond_2

    :goto_2
    move-wide/from16 v4, p5

    goto :goto_4

    :cond_2
    iget-wide v4, v0, Lcom/transsion/dynamicanimation/SpringForce;->mFinalPosition:D

    const-wide v6, 0x7fefffffffffffffL    # Double.MAX_VALUE

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_7

    iget-wide v4, v0, Lcom/transsion/dynamicanimation/SpringForce;->mDampingRatio:D

    cmpl-double v1, v4, v2

    if-lez v1, :cond_3

    neg-double v6, v4

    iget-wide v8, v0, Lcom/transsion/dynamicanimation/SpringForce;->mNaturalFreq:D

    mul-double/2addr v6, v8

    mul-double/2addr v4, v4

    sub-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double/2addr v4, v8

    add-double/2addr v4, v6

    iput-wide v4, v0, Lcom/transsion/dynamicanimation/SpringForce;->mGammaPlus:D

    iget-wide v4, v0, Lcom/transsion/dynamicanimation/SpringForce;->mDampingRatio:D

    neg-double v6, v4

    iget-wide v8, v0, Lcom/transsion/dynamicanimation/SpringForce;->mNaturalFreq:D

    mul-double/2addr v6, v8

    mul-double/2addr v4, v4

    sub-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double/2addr v4, v8

    sub-double/2addr v6, v4

    iput-wide v6, v0, Lcom/transsion/dynamicanimation/SpringForce;->mGammaMinus:D

    goto :goto_3

    :cond_3
    const-wide/16 v6, 0x0

    cmpl-double v1, v4, v6

    if-ltz v1, :cond_4

    cmpg-double v1, v4, v2

    if-gez v1, :cond_4

    iget-wide v6, v0, Lcom/transsion/dynamicanimation/SpringForce;->mNaturalFreq:D

    mul-double/2addr v4, v4

    sub-double v4, v2, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double/2addr v4, v6

    iput-wide v4, v0, Lcom/transsion/dynamicanimation/SpringForce;->mDampedFreq:D

    :cond_4
    :goto_3
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/transsion/dynamicanimation/SpringForce;->mInitialized:Z

    goto :goto_2

    :goto_4
    long-to-double v4, v4

    const-wide v6, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr v4, v6

    iget-wide v6, v0, Lcom/transsion/dynamicanimation/SpringForce;->mFinalPosition:D

    sub-double v6, p1, v6

    iget-wide v8, v0, Lcom/transsion/dynamicanimation/SpringForce;->mDampingRatio:D

    cmpl-double v1, v8, v2

    const-wide v10, 0x4005bf0a8b145769L    # Math.E

    if-lez v1, :cond_5

    iget-wide v1, v0, Lcom/transsion/dynamicanimation/SpringForce;->mGammaMinus:D

    mul-double v8, v1, v6

    sub-double v8, v8, p3

    iget-wide v12, v0, Lcom/transsion/dynamicanimation/SpringForce;->mGammaPlus:D

    sub-double v12, v1, v12

    div-double/2addr v8, v12

    sub-double/2addr v6, v8

    mul-double/2addr v1, v4

    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    mul-double/2addr v1, v6

    iget-wide v12, v0, Lcom/transsion/dynamicanimation/SpringForce;->mGammaPlus:D

    mul-double/2addr v12, v4

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v12

    mul-double/2addr v12, v8

    add-double/2addr v12, v1

    iget-wide v1, v0, Lcom/transsion/dynamicanimation/SpringForce;->mGammaMinus:D

    mul-double/2addr v6, v1

    mul-double/2addr v1, v4

    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    mul-double/2addr v1, v6

    iget-wide v6, v0, Lcom/transsion/dynamicanimation/SpringForce;->mGammaPlus:D

    mul-double/2addr v8, v6

    mul-double/2addr v6, v4

    invoke-static {v10, v11, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    mul-double/2addr v3, v8

    add-double/2addr v3, v1

    goto/16 :goto_5

    :cond_5
    if-nez v1, :cond_6

    iget-wide v1, v0, Lcom/transsion/dynamicanimation/SpringForce;->mNaturalFreq:D

    mul-double v8, v1, v6

    add-double v8, v8, p3

    mul-double v12, v8, v4

    add-double/2addr v12, v6

    neg-double v1, v1

    mul-double/2addr v1, v4

    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    mul-double/2addr v1, v12

    iget-wide v6, v0, Lcom/transsion/dynamicanimation/SpringForce;->mNaturalFreq:D

    neg-double v6, v6

    mul-double/2addr v6, v4

    invoke-static {v10, v11, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    mul-double/2addr v6, v12

    iget-wide v12, v0, Lcom/transsion/dynamicanimation/SpringForce;->mNaturalFreq:D

    neg-double v12, v12

    mul-double/2addr v6, v12

    mul-double/2addr v12, v4

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    mul-double/2addr v3, v8

    add-double/2addr v3, v6

    move-wide v12, v1

    goto :goto_5

    :cond_6
    iget-wide v12, v0, Lcom/transsion/dynamicanimation/SpringForce;->mDampedFreq:D

    div-double/2addr v2, v12

    iget-wide v12, v0, Lcom/transsion/dynamicanimation/SpringForce;->mNaturalFreq:D

    mul-double v14, v8, v12

    mul-double/2addr v14, v6

    add-double v14, v14, p3

    mul-double/2addr v14, v2

    neg-double v1, v8

    mul-double/2addr v1, v12

    mul-double/2addr v1, v4

    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    iget-wide v8, v0, Lcom/transsion/dynamicanimation/SpringForce;->mDampedFreq:D

    mul-double/2addr v8, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    mul-double/2addr v8, v6

    iget-wide v12, v0, Lcom/transsion/dynamicanimation/SpringForce;->mDampedFreq:D

    mul-double/2addr v12, v4

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    mul-double/2addr v12, v14

    add-double/2addr v12, v8

    mul-double/2addr v12, v1

    iget-wide v1, v0, Lcom/transsion/dynamicanimation/SpringForce;->mNaturalFreq:D

    neg-double v8, v1

    mul-double/2addr v8, v12

    iget-wide v10, v0, Lcom/transsion/dynamicanimation/SpringForce;->mDampingRatio:D

    mul-double/2addr v8, v10

    neg-double v10, v10

    mul-double/2addr v10, v1

    mul-double/2addr v10, v4

    const-wide v1, 0x4005bf0a8b145769L    # Math.E

    invoke-static {v1, v2, v10, v11}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    iget-wide v10, v0, Lcom/transsion/dynamicanimation/SpringForce;->mDampedFreq:D

    move-wide/from16 p1, v12

    neg-double v12, v10

    mul-double/2addr v12, v6

    mul-double/2addr v10, v4

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    mul-double/2addr v6, v12

    iget-wide v10, v0, Lcom/transsion/dynamicanimation/SpringForce;->mDampedFreq:D

    mul-double/2addr v14, v10

    mul-double/2addr v10, v4

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    mul-double/2addr v3, v14

    add-double/2addr v3, v6

    mul-double/2addr v3, v1

    add-double/2addr v3, v8

    move-wide/from16 v12, p1

    :goto_5
    iget-wide v1, v0, Lcom/transsion/dynamicanimation/SpringForce;->mFinalPosition:D

    add-double/2addr v12, v1

    double-to-float v1, v12

    iget-object v0, v0, Lcom/transsion/dynamicanimation/SpringForce;->mMassState:Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;

    iput v1, v0, Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;->mValue:F

    double-to-float v1, v3

    iput v1, v0, Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;->mVelocity:F

    return-object v0

    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Error: Final position of the spring must be set before the animation starts"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
