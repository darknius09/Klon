.class public final Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final this$0:Ljava/lang/Object;

.field public val$runnable:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->$r8$classId:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->val$runnable:Ljava/lang/Object;

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->this$0:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 2
    iput p2, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->$r8$classId:I

    iput-object p1, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->this$0:Ljava/lang/Object;

    iput-object p3, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->val$runnable:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    iget v0, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->$r8$classId:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->this$0:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    iget-object v0, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->val$runnable:Ljava/lang/Object;

    check-cast v0, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;

    invoke-virtual {v0}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->computeVerticalScrollRange()I

    move-result v0

    check-cast v3, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;

    iget v1, v3, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mScrollRange:I

    if-ne v1, v0, :cond_0

    goto :goto_0

    :cond_0
    iput v0, v3, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mScrollRange:I

    iput v2, v3, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mHeight:I

    iget-object p0, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->val$runnable:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->computeVerticalScrollOffset()I

    move-result v1

    invoke-virtual {v3, p0, v0, v1}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->updateScrollBar(Landroid/view/View;II)V

    invoke-virtual {v3}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->playAnimScrollBarFade()V

    :goto_0
    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->val$runnable:Ljava/lang/Object;

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollRange()I

    move-result v0

    check-cast v3, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;

    iget v1, v3, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mScrollRange:I

    if-ne v1, v0, :cond_1

    goto :goto_1

    :cond_1
    iput v0, v3, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mScrollRange:I

    iget-object v0, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->val$runnable:Ljava/lang/Object;

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollOffset()I

    move-result v0

    iput v2, v3, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mHeight:I

    iget-object p0, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->val$runnable:Ljava/lang/Object;

    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;

    iget v1, v3, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mScrollRange:I

    invoke-virtual {v3, p0, v1, v0}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->updateScrollBar(Landroid/view/View;II)V

    invoke-virtual {v3}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->playAnimScrollBarFade()V

    :goto_1
    return-void

    :pswitch_2
    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;

    iget-object v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->endAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;

    if-eqz v0, :cond_2

    iget-boolean v1, v0, Landroidx/dynamicanimation/animation/SpringAnimation;->mRunning:Z

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->cancel()V

    :cond_2
    iget v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mCurrentStartValue:F

    iget v1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mCurrentEndValue:F

    cmpl-float v1, v0, v1

    if-nez v1, :cond_3

    iget v1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mEndValue:F

    iput v1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mCurrentEndValue:F

    :cond_3
    iget v1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mCurrentEndValue:F

    invoke-virtual {p0, v0, v1}, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->createStartAnimation(FF)Landroidx/dynamicanimation/animation/SpringAnimation;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->startAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->start()V

    :cond_4
    return-void

    :pswitch_3
    iget-object p0, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->val$runnable:Ljava/lang/Object;

    check-cast p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$Callback;

    invoke-interface {p0}, Lcom/hoffnung/tpms_sdk/TPMSDelegator$Callback;->onFail()V

    return-void

    :pswitch_4
    iget-object p0, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->val$runnable:Ljava/lang/Object;

    check-cast p0, Landroid/widget/AutoCompleteTextView;

    invoke-virtual {p0}, Landroid/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result p0

    check-cast v3, Landroidx/appcompat/widget/SearchView$10;

    iget-object v0, v3, Landroidx/appcompat/widget/SearchView$10;->this$0:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/material/textfield/DropdownMenuEndIconDelegate;

    invoke-virtual {v0, p0}, Lcom/google/android/material/textfield/DropdownMenuEndIconDelegate;->setEndIconChecked(Z)V

    iget-object v0, v3, Landroidx/appcompat/widget/SearchView$10;->this$0:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/material/textfield/DropdownMenuEndIconDelegate;

    iput-boolean p0, v0, Lcom/google/android/material/textfield/DropdownMenuEndIconDelegate;->dropdownPopupDirty:Z

    return-void

    :pswitch_5
    check-cast v3, Landroidx/appcompat/widget/ActionMenuPresenter;

    iget-object v0, v3, Landroidx/appcompat/widget/ActionMenuPresenter;->mMenu:Landroidx/appcompat/view/menu/MenuBuilder;

    if-eqz v0, :cond_5

    iget-object v4, v0, Landroidx/appcompat/view/menu/MenuBuilder;->mCallback:Landroidx/appcompat/view/menu/MenuBuilder$Callback;

    if-eqz v4, :cond_5

    invoke-interface {v4, v0}, Landroidx/appcompat/view/menu/MenuBuilder$Callback;->onMenuModeChange(Landroidx/appcompat/view/menu/MenuBuilder;)V

    :cond_5
    iget-object v0, v3, Landroidx/appcompat/widget/ActionMenuPresenter;->mMenuView:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->val$runnable:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/widget/ActionMenuPresenter$OverflowPopup;

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/MenuPopupHelper;->isShowing()Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_2

    :cond_6
    iget-object v4, v0, Landroidx/appcompat/view/menu/MenuPopupHelper;->mAnchorView:Landroid/view/View;

    if-nez v4, :cond_7

    move v1, v2

    goto :goto_2

    :cond_7
    invoke-virtual {v0, v2, v2, v2, v2}, Landroidx/appcompat/view/menu/MenuPopupHelper;->showPopup(IIZZ)V

    :goto_2
    if-eqz v1, :cond_8

    iget-object p0, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->val$runnable:Ljava/lang/Object;

    check-cast p0, Landroidx/appcompat/widget/ActionMenuPresenter$OverflowPopup;

    iput-object p0, v3, Landroidx/appcompat/widget/ActionMenuPresenter;->mOverflowPopup:Landroidx/appcompat/widget/ActionMenuPresenter$OverflowPopup;

    :cond_8
    const/4 p0, 0x0

    iput-object p0, v3, Landroidx/appcompat/widget/ActionMenuPresenter;->mPostedOpenRunnable:Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;

    return-void

    :pswitch_6
    check-cast v3, Lcom/hoffnung/tpms_sdk/TPMSDelegator;

    iget-object v0, v3, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mPendingRunnable:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object p0, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->val$runnable:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p0, v3, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->iTpmsProxy:Ljava/lang/Object;

    check-cast p0, Lcom/hoffnung/external/ITpmsProxy;

    if-nez p0, :cond_9

    iget-object p0, v3, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mBindIntent:Landroid/os/Parcelable;

    check-cast p0, Landroid/content/Intent;

    iget-object v0, v3, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mServiceConnection:Ljava/lang/Object;

    check-cast v0, Landroid/content/ServiceConnection;

    iget-object v4, v3, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mContext:Landroid/content/Context;

    invoke-virtual {v4, p0, v0, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p0

    if-nez p0, :cond_9

    :goto_3
    iget-object p0, v3, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mPendingRunnable:Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_9

    move-object v0, p0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    check-cast p0, Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_9
    return-void

    :cond_a
    :goto_4
    :try_start_0
    iget-object v0, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->val$runnable:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    sget-object v4, Lkotlin/coroutines/EmptyCoroutineContext;->INSTANCE:Lkotlin/coroutines/EmptyCoroutineContext;

    invoke-static {v4, v0}, Loneid/c;->handleCoroutineException(Lkotlin/coroutines/CoroutineContext;Ljava/lang/Throwable;)V

    :goto_5
    move-object v0, v3

    check-cast v0, Lkotlinx/coroutines/internal/LimitedDispatcher;

    sget-object v4, Lkotlinx/coroutines/internal/LimitedDispatcher;->runningWorkers$volatile$FU:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v0}, Lkotlinx/coroutines/internal/LimitedDispatcher;->obtainTaskOrDeallocateWorker()Ljava/lang/Runnable;

    move-result-object v4

    if-nez v4, :cond_b

    goto :goto_6

    :cond_b
    iput-object v4, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator$2;->val$runnable:Ljava/lang/Object;

    add-int/2addr v2, v1

    const/16 v4, 0x10

    if-lt v2, v4, :cond_a

    iget-object v4, v0, Lkotlinx/coroutines/internal/LimitedDispatcher;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-virtual {v4}, Lkotlinx/coroutines/CoroutineDispatcher;->isDispatchNeeded()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-virtual {v4, v0, p0}, Lkotlinx/coroutines/CoroutineDispatcher;->dispatch(Lkotlin/coroutines/CoroutineContext;Ljava/lang/Runnable;)V

    :goto_6
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
