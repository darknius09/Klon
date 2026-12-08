.class public final Lcom/transsion/dynamicanimation/AnimationHandler;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final sAnimatorHandler:Ljava/lang/ThreadLocal;


# instance fields
.field public final mAnimationCallbacks:Ljava/util/ArrayList;

.field public final mCallbackDispatcher:Lcom/transsion/dynamicanimation/AnimationHandler$AnimationCallbackDispatcher;

.field public final mDelayedCallbackStartTime:Landroid/util/ArrayMap;

.field public mListDirty:Z

.field public final mRunnable:Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

.field public final mScheduler:Lcom/transsion/dynamicanimation/AnimationHandler$FrameCallbackScheduler;


# direct methods
.method public static bridge synthetic -$$Nest$fgetmRunnable(Lcom/transsion/dynamicanimation/AnimationHandler;)Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;
    .locals 0

    iget-object p0, p0, Lcom/transsion/dynamicanimation/AnimationHandler;->mRunnable:Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetmScheduler(Lcom/transsion/dynamicanimation/AnimationHandler;)Lcom/transsion/dynamicanimation/AnimationHandler$FrameCallbackScheduler;
    .locals 0

    iget-object p0, p0, Lcom/transsion/dynamicanimation/AnimationHandler;->mScheduler:Lcom/transsion/dynamicanimation/AnimationHandler$FrameCallbackScheduler;

    return-object p0
.end method

.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/transsion/dynamicanimation/AnimationHandler;->sAnimatorHandler:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>(Lcom/transsion/athena/aethna/anehat/athena;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/transsion/dynamicanimation/AnimationHandler;->mDelayedCallbackStartTime:Landroid/util/ArrayMap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/transsion/dynamicanimation/AnimationHandler;->mAnimationCallbacks:Ljava/util/ArrayList;

    new-instance v0, Lcom/transsion/dynamicanimation/AnimationHandler$AnimationCallbackDispatcher;

    invoke-direct {v0, p0}, Lcom/transsion/dynamicanimation/AnimationHandler$AnimationCallbackDispatcher;-><init>(Lcom/transsion/dynamicanimation/AnimationHandler;)V

    iput-object v0, p0, Lcom/transsion/dynamicanimation/AnimationHandler;->mCallbackDispatcher:Lcom/transsion/dynamicanimation/AnimationHandler$AnimationCallbackDispatcher;

    new-instance v0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    const/16 v1, 0xc

    invoke-direct {v0, v1, p0}, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lcom/transsion/dynamicanimation/AnimationHandler;->mRunnable:Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/transsion/dynamicanimation/AnimationHandler;->mListDirty:Z

    iput-object p1, p0, Lcom/transsion/dynamicanimation/AnimationHandler;->mScheduler:Lcom/transsion/dynamicanimation/AnimationHandler$FrameCallbackScheduler;

    return-void
.end method


# virtual methods
.method public final doAnimationFrame(J)V
    .locals 10

    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    iget-object v4, p0, Lcom/transsion/dynamicanimation/AnimationHandler;->mAnimationCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v3, v5, :cond_4

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/transsion/dynamicanimation/AnimationHandler$AnimationFrameCallback;

    if-nez v4, :cond_0

    goto :goto_2

    :cond_0
    iget-object v5, p0, Lcom/transsion/dynamicanimation/AnimationHandler;->mDelayedCallbackStartTime:Landroid/util/ArrayMap;

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    const/4 v7, 0x1

    if-nez v6, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    cmp-long v6, v8, v0

    if-gez v6, :cond_2

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    move v7, v2

    :goto_1
    if-eqz v7, :cond_3

    check-cast v4, Lcom/transsion/dynamicanimation/SpringAnimation;

    invoke-virtual {v4, p1, p2}, Lcom/transsion/dynamicanimation/SpringAnimation;->doAnimationFrame(J)Z

    :cond_3
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    iget-boolean p1, p0, Lcom/transsion/dynamicanimation/AnimationHandler;->mListDirty:Z

    if-eqz p1, :cond_7

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result p1

    :cond_5
    :goto_3
    add-int/lit8 p1, p1, -0x1

    if-ltz p1, :cond_6

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_5

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_3

    :cond_6
    iput-boolean v2, p0, Lcom/transsion/dynamicanimation/AnimationHandler;->mListDirty:Z

    :cond_7
    return-void
.end method
