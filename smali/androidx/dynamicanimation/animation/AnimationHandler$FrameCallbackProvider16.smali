.class public final Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16;
.super Landroidx/lifecycle/Lifecycle;
.source "SourceFile"


# instance fields
.field public final mChoreographer:Landroid/view/Choreographer;

.field public final mChoreographerCallback:Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16$1;


# direct methods
.method public constructor <init>(Lcom/transsion/athena/anateh/aethna;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0, p1}, Landroidx/lifecycle/Lifecycle;-><init>(ILjava/lang/Object;)V

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    iput-object p1, p0, Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16;->mChoreographer:Landroid/view/Choreographer;

    new-instance p1, Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16$1;

    invoke-direct {p1, p0}, Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16$1;-><init>(Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16;)V

    iput-object p1, p0, Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16;->mChoreographerCallback:Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16$1;

    return-void
.end method


# virtual methods
.method public final postFrameCallback()V
    .locals 1

    iget-object v0, p0, Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16;->mChoreographerCallback:Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16$1;

    iget-object p0, p0, Landroidx/dynamicanimation/animation/AnimationHandler$FrameCallbackProvider16;->mChoreographer:Landroid/view/Choreographer;

    invoke-virtual {p0, v0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method
