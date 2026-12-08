.class public final synthetic Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/dualapp/utils/ResolveInstallUtils$InstalledCallBack;


# instance fields
.field public final synthetic f$0:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    return-void
.end method


# virtual methods
.method public final onSuccess(Ljava/util/Set;)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sput-object p1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mInstalledAppSet:Ljava/util/Set;

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mInstalledApps:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    return-void
.end method
