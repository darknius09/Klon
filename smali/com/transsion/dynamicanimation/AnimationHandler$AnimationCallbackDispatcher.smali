.class public final Lcom/transsion/dynamicanimation/AnimationHandler$AnimationCallbackDispatcher;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic this$0:Lcom/transsion/dynamicanimation/AnimationHandler;


# direct methods
.method public constructor <init>(Lcom/transsion/dynamicanimation/AnimationHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/dynamicanimation/AnimationHandler$AnimationCallbackDispatcher;->this$0:Lcom/transsion/dynamicanimation/AnimationHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final dispatchAnimationFrame()V
    .locals 2

    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v0

    iget-object p0, p0, Lcom/transsion/dynamicanimation/AnimationHandler$AnimationCallbackDispatcher;->this$0:Lcom/transsion/dynamicanimation/AnimationHandler;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0, v0, v1}, Lcom/transsion/dynamicanimation/AnimationHandler;->doAnimationFrame(J)V

    iget-object v0, p0, Lcom/transsion/dynamicanimation/AnimationHandler;->mAnimationCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    invoke-static {p0}, Lcom/transsion/dynamicanimation/AnimationHandler;->-$$Nest$fgetmScheduler(Lcom/transsion/dynamicanimation/AnimationHandler;)Lcom/transsion/dynamicanimation/AnimationHandler$FrameCallbackScheduler;

    move-result-object v0

    invoke-static {p0}, Lcom/transsion/dynamicanimation/AnimationHandler;->-$$Nest$fgetmRunnable(Lcom/transsion/dynamicanimation/AnimationHandler;)Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/transsion/dynamicanimation/AnimationHandler$FrameCallbackScheduler;->postFrameCallback(Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;)V

    :cond_0
    return-void
.end method
