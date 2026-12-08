.class public final Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# instance fields
.field public final mForProfileUser:Z

.field public final viewModel:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;


# direct methods
.method public constructor <init>(Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;Z)V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;->viewModel:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    iput-boolean p2, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;->mForProfileUser:Z

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v2, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onReceive : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "  packageName:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "SettingsFragmentViewModel"

    invoke-static {v3, v2}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;->mForProfileUser:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "android.intent.extra.REPLACING"

    invoke-virtual {p2, v1, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    if-nez p2, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "dual_app"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v3}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_1
    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->getSupportApps()Ljava/util/Set;

    move-result-object p1

    check-cast p1, Ljava/util/TreeSet;

    invoke-virtual {p1, v0}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;->viewModel:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    if-eqz p1, :cond_2

    invoke-virtual {p0, v3}, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->recalcInstalledApps(Z)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mResolveInstallUtils:Lcom/transsion/dualapp/utils/ResolveInstallUtils;

    new-instance p2, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lcom/transsion/dualapp/utils/UiOffloadThread;->mUiOffloadThread:Lcom/transsion/dualapp/utils/UiOffloadThread;

    new-instance v1, Lcom/transsion/dualapp/utils/ResolveInstallUtils$$ExternalSyntheticLambda0;

    const-string v2, "MAYBE_SUPPORT"

    iget-object p0, p0, Landroidx/lifecycle/AndroidViewModel;->mApplication:Landroid/app/Application;

    invoke-direct {v1, p1, p2, p0, v2}, Lcom/transsion/dualapp/utils/ResolveInstallUtils$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/utils/ResolveInstallUtils;Lcom/transsion/dualapp/utils/ResolveInstallUtils$InstalledCallBack;Landroid/app/Application;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/transsion/dualapp/utils/UiOffloadThread;->submit(Ljava/lang/Runnable;)V

    :cond_3
    :goto_0
    return-void
.end method
