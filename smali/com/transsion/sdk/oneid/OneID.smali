.class public final Lcom/transsion/sdk/oneid/OneID;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/core/os/CancellationSignal$OnCancelListener;
.implements Lcom/google/gson/internal/ObjectConstructor;
.implements Lcom/transsion/effectengine/bounceeffect/IOverScrollListener;


# static fields
.field public static b:I

.field public static volatile c:Lcom/transsion/sdk/oneid/OneID;


# instance fields
.field public final d:Ljava/lang/Object;

.field public final e:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/sdk/oneid/OneID;->e:Ljava/lang/Object;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/sdk/oneid/e;->a(Landroid/content/Context;)Lcom/transsion/sdk/oneid/e;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/sdk/oneid/OneID;->d:Ljava/lang/Object;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 1
    sget-object p1, Loneid/a;->context$1$1:Landroid/content/Context;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Loneid/a;->context$1$1:Landroid/content/Context;

    :goto_0
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 2
    iput-object p1, p0, Lcom/transsion/sdk/oneid/OneID;->e:Ljava/lang/Object;

    iput-object p2, p0, Lcom/transsion/sdk/oneid/OneID;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init(ILandroid/content/Context;)V
    .locals 4

    sget v0, Lcom/transsion/sdk/oneid/OneID;->b:I

    if-nez v0, :cond_0

    sput p0, Lcom/transsion/sdk/oneid/OneID;->b:I

    :cond_0
    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/transsion/sdk/oneid/OneID;->c:Lcom/transsion/sdk/oneid/OneID;

    if-nez p0, :cond_3

    const-class p0, Lcom/transsion/sdk/oneid/OneID;

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/transsion/sdk/oneid/OneID;->c:Lcom/transsion/sdk/oneid/OneID;

    if-nez v0, :cond_2

    new-instance v0, Lcom/transsion/sdk/oneid/OneID;

    invoke-direct {v0, p1}, Lcom/transsion/sdk/oneid/OneID;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/transsion/sdk/oneid/OneID;->c:Lcom/transsion/sdk/oneid/OneID;

    :cond_2
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_3
    :goto_0
    sget-object p0, Lcom/transsion/sdk/oneid/OneID;->c:Lcom/transsion/sdk/oneid/OneID;

    iget-object p1, p0, Lcom/transsion/sdk/oneid/OneID;->e:Ljava/lang/Object;

    check-cast p1, Landroid/content/Context;

    if-eqz p1, :cond_6

    iget-object p0, p0, Lcom/transsion/sdk/oneid/OneID;->d:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/sdk/oneid/e;

    if-nez p0, :cond_4

    goto :goto_1

    :cond_4
    sget-object p1, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    const-string v0, "Check appId record : 8562"

    invoke-virtual {p1, v0}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/transsion/sdk/oneid/e;->c:Landroid/os/HandlerThread;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/Thread;->isAlive()Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    const/16 v0, 0x130

    invoke-static {p1, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p1

    const/16 v0, 0x2172

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v0, p0, Lcom/transsion/sdk/oneid/e;->n:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    iget-object p0, p0, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    if-eqz v0, :cond_5

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_1

    :cond_5
    sget v0, Lcom/transsion/sdk/oneid/OneID;->b:I

    int-to-long v0, v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_6
    :goto_1
    return-void
.end method


# virtual methods
.method public final construct()Ljava/lang/Object;
    .locals 1

    new-instance v0, Lcom/google/gson/JsonIOException;

    iget-object p0, p0, Lcom/transsion/sdk/oneid/OneID;->d:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-direct {v0, p0}, Lcom/google/gson/JsonIOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final onCancel()V
    .locals 0

    iget-object p0, p0, Lcom/transsion/sdk/oneid/OneID;->d:Ljava/lang/Object;

    check-cast p0, Landroidx/transition/Transition;

    invoke-virtual {p0}, Landroidx/transition/Transition;->cancel()V

    return-void
.end method

.method public final onOverScrollUpdated(F)V
    .locals 4

    iget-object p0, p0, Lcom/transsion/sdk/oneid/OneID;->d:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mHasScrollBar:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mAnimScrollBarFade:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->cancelAnim(Landroid/animation/ValueAnimator;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_1
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v2, p1, v1

    iget-object v3, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mRect:Landroid/graphics/Rect;

    if-lez v2, :cond_2

    iget p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarBottom:I

    int-to-float p1, p1

    sub-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, v3, Landroid/graphics/Rect;->bottom:I

    iget v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarPullMinLen:I

    iget v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarTop:I

    add-int/2addr v0, v1

    if-gt p1, v0, :cond_4

    iput v0, v3, Landroid/graphics/Rect;->bottom:I

    goto :goto_0

    :cond_2
    cmpg-float p1, p1, v1

    if-gez p1, :cond_3

    float-to-int p1, v0

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->updateScrollBarTop(I)V

    goto :goto_0

    :cond_3
    iget p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarTop:I

    iput p1, v3, Landroid/graphics/Rect;->top:I

    iget p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarBottom:I

    iput p1, v3, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->sendScrollBarFadeMsg()V

    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    invoke-virtual {p0, v0, p1}, Landroid/view/ViewGroup;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    :goto_1
    return-void
.end method
