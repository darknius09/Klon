.class public final Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo$z1OoOfor;


# static fields
.field public static final ALPHA:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

.field public static final ROTATION:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

.field public static final ROTATION_X:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

.field public static final ROTATION_Y:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

.field public static final SCALE_X:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

.field public static final SCALE_Y:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

.field public static final TRANSLATION_X:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

.field public static final TRANSLATION_Y:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;


# instance fields
.field public mAnimationHandler:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;

.field public final mEndListeners:Ljava/util/ArrayList;

.field public mLastFrameTime:J

.field public final mMinVisibleChange:F

.field public mPendingPosition:F

.field public final mProperty:Loneid/a;

.field public mRunning:Z

.field public mSpring:Landroidx/dynamicanimation/animation/SpringForce;

.field public final mTarget:Ljava/lang/Object;

.field public final mUpdateListeners:Ljava/util/ArrayList;

.field public mValue:F

.field public mVelocity:F


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;-><init>(I)V

    sput-object v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->TRANSLATION_X:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    new-instance v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;-><init>(I)V

    sput-object v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->TRANSLATION_Y:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    new-instance v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;-><init>(I)V

    sput-object v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->SCALE_X:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    new-instance v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;-><init>(I)V

    sput-object v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->SCALE_Y:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    new-instance v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;-><init>(I)V

    sput-object v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->ROTATION:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    new-instance v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    const/16 v1, 0xc

    invoke-direct {v0, v1}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;-><init>(I)V

    sput-object v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->ROTATION_X:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    new-instance v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    const/16 v1, 0xd

    invoke-direct {v0, v1}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;-><init>(I)V

    sput-object v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->ROTATION_Y:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    new-instance v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;-><init>(I)V

    sput-object v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->ALPHA:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mVelocity:F

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    iput v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mValue:F

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mRunning:Z

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mLastFrameTime:J

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mEndListeners:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mUpdateListeners:Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mTarget:Ljava/lang/Object;

    iput-object p2, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mProperty:Loneid/a;

    sget-object p1, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->ROTATION:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    if-eq p2, p1, :cond_4

    sget-object p1, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->ROTATION_X:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    if-eq p2, p1, :cond_4

    sget-object p1, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->ROTATION_Y:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    if-ne p2, p1, :cond_0

    goto :goto_1

    :cond_0
    sget-object p1, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->ALPHA:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    if-ne p2, p1, :cond_1

    const/high16 p1, 0x3b800000    # 0.00390625f

    goto :goto_2

    :cond_1
    sget-object p1, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->SCALE_X:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    if-eq p2, p1, :cond_3

    sget-object p1, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->SCALE_Y:Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOdo;

    if-ne p2, p1, :cond_2

    goto :goto_0

    :cond_2
    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_3
    :goto_0
    const p1, 0x3b03126f    # 0.002f

    goto :goto_2

    :cond_4
    :goto_1
    const p1, 0x3dcccccd    # 0.1f

    :goto_2
    iput p1, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mMinVisibleChange:F

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    iput v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mPendingPosition:F

    return-void
.end method


# virtual methods
.method public final addUpdateListener(Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOconst;)V
    .locals 1

    iget-boolean v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mRunning:Z

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mUpdateListeners:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Error: Update listeners must be added beforethe animation."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final cancel()V
    .locals 4

    invoke-virtual {p0}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->getAnimationHandler()Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;

    move-result-object v0

    iget-object v0, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo$z1OoOtry;

    invoke-interface {v0}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo$z1OoOtry;->z1OoOdo()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mRunning:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->endAnimationInternal(Z)V

    :cond_0
    iget v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mPendingPosition:F

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    cmpl-float v3, v0, v2

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    if-nez v3, :cond_1

    new-instance v3, Landroidx/dynamicanimation/animation/SpringForce;

    invoke-direct {v3, v0, v1}, Landroidx/dynamicanimation/animation/SpringForce;-><init>(FI)V

    iput-object v3, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    goto :goto_0

    :cond_1
    float-to-double v0, v0

    iput-wide v0, v3, Landroidx/dynamicanimation/animation/SpringForce;->mFinalPosition:D

    :goto_0
    iput v2, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mPendingPosition:F

    :cond_2
    return-void

    :cond_3
    new-instance p0, Landroid/util/AndroidRuntimeException;

    const-string v0, "Animations may only be canceled from the same thread as the animation handler"

    invoke-direct {p0, v0}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final endAnimationInternal(Z)V
    .locals 4

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mRunning:Z

    invoke-virtual {p0}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->getAnimationHandler()Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;

    move-result-object v0

    iget-object v1, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoOdo:Landroid/util/ArrayMap;

    invoke-virtual {v1, p0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoOif:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v2

    if-ltz v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoObyte:Z

    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mLastFrameTime:J

    :goto_0
    iget-object v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mEndListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_2

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOclass;

    invoke-interface {v0}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOclass;->z1OoOdo()V

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    :cond_3
    :goto_1
    add-int/lit8 p0, p0, -0x1

    if-ltz p0, :cond_4

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_3

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_1

    :cond_4
    return-void
.end method

.method public final getAnimationHandler()Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;
    .locals 4

    iget-object v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mAnimationHandler:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;

    if-nez v0, :cond_1

    sget-object v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoOcase:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;

    new-instance v2, Lathena/athena/athena/athena/aethna;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, Lathena/athena/athena/athena/aethna;-><init>(I)V

    invoke-direct {v1, v2}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;-><init>(Lathena/athena/athena/athena/aethna;)V

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_0
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;

    iput-object v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mAnimationHandler:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;

    :cond_1
    iget-object p0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mAnimationHandler:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;

    return-object p0
.end method

.method public final setPropertyValue(F)V
    .locals 2

    iget-object v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mProperty:Loneid/a;

    iget-object v1, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mTarget:Ljava/lang/Object;

    invoke-virtual {v0, v1, p1}, Loneid/a;->z1OoOdo(Ljava/lang/Object;F)V

    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mUpdateListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOconst;

    iget v1, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mValue:F

    invoke-interface {v0, v1}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOconst;->z1OoOdo(F)V

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    :cond_2
    :goto_1
    add-int/lit8 p0, p0, -0x1

    if-ltz p0, :cond_3

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_2

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    return-void
.end method

.method public final start()V
    .locals 8

    iget-object v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    new-instance v0, Landroidx/dynamicanimation/animation/SpringForce;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Landroidx/dynamicanimation/animation/SpringForce;-><init>(FI)V

    const/high16 v2, 0x43480000    # 200.0f

    invoke-virtual {v0, v2}, Landroidx/dynamicanimation/animation/SpringForce;->z1OoOif(F)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroidx/dynamicanimation/animation/SpringForce;->z1OoOdo(F)V

    iput-object v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    const-string v0, "SpringAnimation"

    const-string v2, "Incomplete SpringAnimation: Either final\"\n                    + \" position or a spring force needs to be set."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    iget-wide v2, v0, Landroidx/dynamicanimation/animation/SpringForce;->mFinalPosition:D

    double-to-float v2, v2

    float-to-double v2, v2

    const v4, 0x7f7fffff    # Float.MAX_VALUE

    float-to-double v5, v4

    cmpl-double v5, v2, v5

    if-gtz v5, :cond_6

    const v5, -0x800001

    float-to-double v6, v5

    cmpg-double v2, v2, v6

    if-ltz v2, :cond_5

    iget v2, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mMinVisibleChange:F

    const/high16 v3, 0x3f400000    # 0.75f

    mul-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    iput-wide v2, v0, Landroidx/dynamicanimation/animation/SpringForce;->mValueThreshold:D

    const-wide v6, 0x404f400000000000L    # 62.5

    mul-double/2addr v2, v6

    iput-wide v2, v0, Landroidx/dynamicanimation/animation/SpringForce;->mVelocityThreshold:D

    invoke-virtual {p0}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->getAnimationHandler()Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;

    move-result-object v0

    iget-object v0, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo$z1OoOtry;

    invoke-interface {v0}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo$z1OoOtry;->z1OoOdo()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mRunning:Z

    if-nez v0, :cond_3

    if-nez v0, :cond_3

    iput-boolean v1, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mRunning:Z

    iget-object v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mProperty:Loneid/a;

    iget-object v1, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mTarget:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Loneid/a;->z1OoOdo(Ljava/lang/Object;)F

    move-result v0

    iput v0, p0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mValue:F

    cmpl-float v1, v0, v4

    if-gtz v1, :cond_2

    cmpg-float v0, v0, v5

    if-ltz v0, :cond_2

    invoke-virtual {p0}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->getAnimationHandler()Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;

    move-result-object v0

    iget-object v1, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoOif:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoOint:Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    iget-object v2, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo$z1OoOtry;

    invoke-interface {v2, v1}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo$z1OoOtry;->z1OoOdo(Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;)V

    :cond_1
    iget-object v0, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoOif:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Starting value need to be in between min value and max value"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_0
    return-void

    :cond_4
    new-instance p0, Landroid/util/AndroidRuntimeException;

    const-string v0, "Animations may only be started on the same thread as the animation handler"

    invoke-direct {p0, v0}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Final position of the spring cannot be less than the min value."

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Final position of the spring cannot be greater than the max value."

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final updateValueAndVelocity(J)Z
    .locals 15

    move-object v0, p0

    iget v1, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mPendingPosition:F

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    cmpl-float v1, v1, v2

    iget-object v3, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    if-eqz v1, :cond_0

    iget v1, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mValue:F

    float-to-double v4, v1

    iget v1, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mVelocity:F

    float-to-double v6, v1

    const-wide/16 v8, 0x2

    div-long v10, p1, v8

    move-wide v8, v10

    invoke-virtual/range {v3 .. v9}, Landroidx/dynamicanimation/animation/SpringForce;->z1OoOdo(DDJ)Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;

    move-result-object v1

    iget-object v3, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    iget v4, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mPendingPosition:F

    float-to-double v4, v4

    iput-wide v4, v3, Landroidx/dynamicanimation/animation/SpringForce;->mFinalPosition:D

    iput v2, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mPendingPosition:F

    iget v4, v1, Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;->mValue:F

    float-to-double v4, v4

    iget v1, v1, Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;->mVelocity:F

    float-to-double v6, v1

    move-object v8, v3

    move-wide v13, v10

    goto :goto_0

    :cond_0
    iget v1, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mValue:F

    float-to-double v4, v1

    iget v1, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mVelocity:F

    float-to-double v6, v1

    move-wide/from16 v13, p1

    move-object v8, v3

    :goto_0
    move-wide v9, v4

    move-wide v11, v6

    invoke-virtual/range {v8 .. v14}, Landroidx/dynamicanimation/animation/SpringForce;->z1OoOdo(DDJ)Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;

    move-result-object v1

    iget v3, v1, Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;->mValue:F

    iput v3, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mValue:F

    iget v1, v1, Lcom/transsion/dynamicanimation/DynamicAnimation$MassState;->mVelocity:F

    iput v1, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mVelocity:F

    const v1, -0x800001

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mValue:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iput v1, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mValue:F

    iget v2, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mVelocity:F

    iget-object v3, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    float-to-double v4, v2

    iget-wide v6, v3, Landroidx/dynamicanimation/animation/SpringForce;->mVelocityThreshold:D

    cmpg-double v2, v4, v6

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-gez v2, :cond_1

    iget-wide v6, v3, Landroidx/dynamicanimation/animation/SpringForce;->mFinalPosition:D

    double-to-float v2, v6

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-double v1, v1

    iget-wide v6, v3, Landroidx/dynamicanimation/animation/SpringForce;->mValueThreshold:D

    cmpg-double v1, v1, v6

    if-gez v1, :cond_1

    move v1, v4

    goto :goto_1

    :cond_1
    move v1, v5

    :goto_1
    if-eqz v1, :cond_2

    iget-object v1, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    iget-wide v1, v1, Landroidx/dynamicanimation/animation/SpringForce;->mFinalPosition:D

    double-to-float v1, v1

    iput v1, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mValue:F

    const/4 v1, 0x0

    iput v1, v0, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mVelocity:F

    return v4

    :cond_2
    return v5
.end method
