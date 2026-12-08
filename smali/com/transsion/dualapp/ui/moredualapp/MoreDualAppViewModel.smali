.class public final Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;
.super Landroidx/lifecycle/AndroidViewModel;
.source "SourceFile"


# static fields
.field public static mInstalledAppTreeSet:Ljava/util/Set;


# instance fields
.field public final mInstalledApps:Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;


# direct methods
.method public constructor <init>(Landroid/app/Application;)V
    .locals 2

    invoke-direct {p0, p1}, Landroidx/lifecycle/AndroidViewModel;-><init>(Landroid/app/Application;)V

    new-instance p1, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;

    invoke-direct {p1, p0}, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;-><init>(Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;)V

    iput-object p1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;->mInstalledApps:Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;

    sget-object p0, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mResolveInstallUtils:Lcom/transsion/dualapp/utils/ResolveInstallUtils;

    iget-object p0, p0, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mutableLiveDataMap:Ljava/util/HashMap;

    const-string v0, "MAYBE_SUPPORT"

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method


# virtual methods
.method public final onCleared()V
    .locals 0

    sget-object p0, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mResolveInstallUtils:Lcom/transsion/dualapp/utils/ResolveInstallUtils;

    iget-object p0, p0, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mutableLiveDataMap:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    sget-object p0, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mInstalledAppTreeSet:Ljava/util/TreeSet;

    if-eqz p0, :cond_0

    sget-object p0, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mInstalledAppTreeSet:Ljava/util/TreeSet;

    invoke-virtual {p0}, Ljava/util/TreeSet;->clear()V

    const/4 p0, 0x0

    sput-object p0, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mInstalledAppTreeSet:Ljava/util/TreeSet;

    :cond_0
    return-void
.end method
