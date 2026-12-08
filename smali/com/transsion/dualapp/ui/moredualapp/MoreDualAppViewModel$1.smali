.class public final Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/dualapp/utils/ResolveInstallUtils$InstalledCallBack;


# instance fields
.field public final synthetic this$0:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;


# direct methods
.method public constructor <init>(Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel$1;->this$0:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onSuccess(Ljava/util/Set;)V
    .locals 0

    sput-object p1, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;->mInstalledAppTreeSet:Ljava/util/Set;

    iget-object p0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel$1;->this$0:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;

    iget-object p0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;->mInstalledApps:Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    return-void
.end method
