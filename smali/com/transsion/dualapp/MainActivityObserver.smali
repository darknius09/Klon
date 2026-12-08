.class public Lcom/transsion/dualapp/MainActivityObserver;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/DefaultLifecycleObserver;


# instance fields
.field public mInited:Z

.field public final mMainActivity:Lcom/transsion/dualapp/MainActivity;

.field public mUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;


# direct methods
.method public constructor <init>(Lcom/transsion/dualapp/MainActivity;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/transsion/dualapp/MainActivityObserver;->mInited:Z

    iput-object p1, p0, Lcom/transsion/dualapp/MainActivityObserver;->mMainActivity:Lcom/transsion/dualapp/MainActivity;

    return-void
.end method

.method public static resetDualStatus(Lcom/transsion/dualapp/MainActivity;Ljava/util/Set;)V
    .locals 4

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "dual_app"

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/transsion/dualapp/utils/Utils;->sSupportAppsCache:Ljava/util/TreeSet;

    invoke-static {p0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getDualMaybeSupportListBlocking()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_1

    :cond_1
    return-void
.end method


# virtual methods
.method public final onCreate()V
    .locals 2

    new-instance v0, Lcom/transsion/hubsdk/api/os/TranUserManager;

    invoke-direct {v0}, Lcom/transsion/hubsdk/api/os/TranUserManager;-><init>()V

    iput-object v0, p0, Lcom/transsion/dualapp/MainActivityObserver;->mUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

    sget-object p0, Lcom/transsion/dualapp/utils/UiOffloadThread;->mUiOffloadThread:Lcom/transsion/dualapp/utils/UiOffloadThread;

    new-instance v0, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda0;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/transsion/dualapp/utils/UiOffloadThread;->submit(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final onDestroy$1()V
    .locals 0

    return-void
.end method

.method public final onPause()V
    .locals 0

    return-void
.end method

.method public final onResume(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 3

    sget-object v0, Lcom/transsion/dualapp/utils/UiOffloadThread;->mUiOffloadThread:Lcom/transsion/dualapp/utils/UiOffloadThread;

    new-instance v1, Lcom/transsion/dualapp/MainActivityObserver$$ExternalSyntheticLambda0;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2, p1}, Lcom/transsion/dualapp/MainActivityObserver$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/transsion/dualapp/utils/UiOffloadThread;->submit(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final onStart()V
    .locals 0

    return-void
.end method

.method public final onStop()V
    .locals 0

    return-void
.end method
