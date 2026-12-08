.class public final Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;
.super Landroidx/lifecycle/MutableLiveData;
.source "SourceFile"


# instance fields
.field public final synthetic $r8$classId:I

.field public final observerMap:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;->$r8$classId:I

    .line 1
    invoke-direct {p0}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;->observerMap:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    const/4 p1, 0x0

    iput p1, p0, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;->$r8$classId:I

    .line 2
    invoke-direct {p0}, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;->$r8$classId:I

    .line 3
    iput-object p1, p0, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;->observerMap:Ljava/lang/Object;

    invoke-direct {p0}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    return-void
.end method


# virtual methods
.method public final hook(Landroidx/lifecycle/Observer;)V
    .locals 7

    const-class v0, Landroidx/lifecycle/LiveData;

    const-string v1, "mObservers"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Ljava/lang/Object;

    aput-object v6, v4, v5

    const-string v5, "get"

    invoke-virtual {v3, v5, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v3, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of v1, p1, Ljava/util/Map$Entry;

    if-eqz v1, :cond_0

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "mLastVersion"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    const-string v3, "mVersion"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p1, p0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Wrapper can not be bull!"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V
    .locals 1

    iget v0, p0, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1, p2}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void

    :pswitch_0
    invoke-super {p0, p1, p2}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    :try_start_0
    invoke-virtual {p0, p2}, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;->hook(Landroidx/lifecycle/Observer;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final observeForever(Landroidx/lifecycle/Observer;)V
    .locals 0

    const/4 p0, 0x0

    throw p0
.end method

.method public final onActive()V
    .locals 5

    iget v0, p0, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    return-void

    :pswitch_0
    iget-object p0, p0, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;->observerMap:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mResolveInstallUtils:Lcom/transsion/dualapp/utils/ResolveInstallUtils;

    new-instance v1, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel$1;

    invoke-direct {v1, p0}, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel$1;-><init>(Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lcom/transsion/dualapp/utils/UiOffloadThread;->mUiOffloadThread:Lcom/transsion/dualapp/utils/UiOffloadThread;

    new-instance v3, Lcom/transsion/dualapp/utils/ResolveInstallUtils$$ExternalSyntheticLambda0;

    const-string v4, "MAYBE_SUPPORT"

    iget-object p0, p0, Landroidx/lifecycle/AndroidViewModel;->mApplication:Landroid/app/Application;

    invoke-direct {v3, v0, v1, p0, v4}, Lcom/transsion/dualapp/utils/ResolveInstallUtils$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/utils/ResolveInstallUtils;Lcom/transsion/dualapp/utils/ResolveInstallUtils$InstalledCallBack;Landroid/app/Application;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/transsion/dualapp/utils/UiOffloadThread;->submit(Ljava/lang/Runnable;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public final onInactive()V
    .locals 0

    return-void
.end method

.method public final removeObserver(Landroidx/lifecycle/Observer;)V
    .locals 2

    iget v0, p0, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroidx/lifecycle/LiveData;->removeObserver(Landroidx/lifecycle/Observer;)V

    return-void

    :pswitch_0
    iget-object v0, p0, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;->observerMap:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/lifecycle/Observer;

    :cond_0
    invoke-super {p0, p1}, Landroidx/lifecycle/LiveData;->removeObserver(Landroidx/lifecycle/Observer;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
