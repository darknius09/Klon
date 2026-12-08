.class public final Lcom/airbnb/lottie/model/animatable/AnimatableFloatValue;
.super Landroidx/lifecycle/Lifecycle;
.source "SourceFile"


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;)V
    .locals 1

    const/4 v0, 0x5

    invoke-direct {p0, v0, p1}, Landroidx/lifecycle/Lifecycle;-><init>(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic createAnimation()Lcom/airbnb/lottie/animation/keyframe/BaseKeyframeAnimation;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/airbnb/lottie/model/animatable/AnimatableFloatValue;->createAnimation()Lcom/airbnb/lottie/animation/keyframe/FloatKeyframeAnimation;

    move-result-object p0

    return-object p0
.end method

.method public final createAnimation()Lcom/airbnb/lottie/animation/keyframe/FloatKeyframeAnimation;
    .locals 1

    .line 2
    new-instance v0, Lcom/airbnb/lottie/animation/keyframe/FloatKeyframeAnimation;

    iget-object p0, p0, Landroidx/lifecycle/Lifecycle;->mInternalScopeRef:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    invoke-direct {v0, p0}, Lcom/airbnb/lottie/animation/keyframe/FloatKeyframeAnimation;-><init>(Ljava/util/List;)V

    return-object v0
.end method
