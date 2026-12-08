.class public final Lcom/transsion/widgetslib/anim/TrackAnimator;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public volatile mAlive:Z

.field public volatile mAniValue:F

.field public mMaxSpeedFractor:F

.field public mMinSpeedFractor:F

.field public mTargValue:F

.field public minSpeed:F


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x3e4ccccd    # 0.2f

    iput v0, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mMaxSpeedFractor:F

    const/high16 v0, 0x3e000000    # 0.125f

    iput v0, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mMinSpeedFractor:F

    return-void
.end method


# virtual methods
.method public final getAnimatedValue()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAniValue:F

    return p0
.end method

.method public final getTargValue()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mTargValue:F

    return p0
.end method

.method public final set(F)V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAlive:Z

    iput p1, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAniValue:F

    iput p1, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mTargValue:F

    return-void
.end method

.method public final setMaxSpeedFractor(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mMaxSpeedFractor:F

    return-void
.end method

.method public final setMinSpeedFractor(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mMinSpeedFractor:F

    return-void
.end method

.method public final setTargValue(F)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mTargValue:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_1

    iput p1, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mTargValue:F

    iget v0, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAniValue:F

    sub-float/2addr p1, v0

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mMinSpeedFractor:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iput p1, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->minSpeed:F

    const v0, 0x38d1b717    # 1.0E-4f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    iput v0, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->minSpeed:F

    :cond_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAlive:Z

    :cond_1
    return-void
.end method

.method public final update(F)Z
    .locals 7

    iget-boolean v0, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAlive:Z

    if-eqz v0, :cond_8

    iget v0, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAniValue:F

    iget v1, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mTargValue:F

    iget v2, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mMaxSpeedFractor:F

    iget v3, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->minSpeed:F

    sub-float v4, v1, v0

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpg-float v5, v5, v3

    if-gtz v5, :cond_0

    goto :goto_2

    :cond_0
    mul-float/2addr v2, v4

    add-float/2addr v2, v0

    cmpl-float v1, v0, v2

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {v2, v0, p1, v0}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(FFFF)F

    move-result p1

    sub-float v5, p1, v0

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v6, 0x38d1b717    # 1.0E-4f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_2

    goto :goto_0

    :cond_2
    cmpl-float v5, p1, v0

    if-nez v5, :cond_3

    goto :goto_0

    :cond_3
    if-lez v1, :cond_4

    cmpg-float v1, p1, v2

    if-gez v1, :cond_4

    goto :goto_0

    :cond_4
    cmpg-float v1, v0, v2

    if-gez v1, :cond_5

    cmpl-float v1, p1, v2

    if-lez v1, :cond_5

    :goto_0
    move v1, v2

    goto :goto_1

    :cond_5
    move v1, p1

    :goto_1
    sub-float p1, v1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, p1, v3

    if-gez p1, :cond_6

    invoke-static {v4}, Ljava/lang/Math;->signum(F)F

    move-result p1

    mul-float/2addr p1, v3

    add-float v1, p1, v0

    :cond_6
    :goto_2
    iput v1, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAniValue:F

    iget p1, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAniValue:F

    iget v0, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mTargValue:F

    cmpl-float p1, p1, v0

    if-eqz p1, :cond_7

    const/4 p1, 0x1

    goto :goto_3

    :cond_7
    const/4 p1, 0x0

    :goto_3
    iput-boolean p1, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAlive:Z

    :cond_8
    iget-boolean p0, p0, Lcom/transsion/widgetslib/anim/TrackAnimator;->mAlive:Z

    return p0
.end method
