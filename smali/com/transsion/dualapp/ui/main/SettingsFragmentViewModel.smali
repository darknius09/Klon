.class public final Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;
.super Landroidx/lifecycle/AndroidViewModel;
.source "SourceFile"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# static fields
.field public static mInstalledAppSet:Ljava/util/Set;


# instance fields
.field public mDualAppInstallLiveData:Landroidx/lifecycle/MutableLiveData;

.field public mInstalledApps:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;

.field public mPackageBroadcastReceiver:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;

.field public mPackageBroadcastReceiverProfile:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;

.field public mProfileMistakeLiveData:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;

.field public mProvisioningLiveData:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;

.field public mUserBroadcastReceiver:Lcom/transsion/dualapp/DualAppApplication$1;

.field public mUserLiveData:Landroidx/lifecycle/MutableLiveData;


# direct methods
.method public constructor <init>(Landroid/app/Application;)V
    .locals 6

    invoke-direct {p0, p1}, Landroidx/lifecycle/AndroidViewModel;-><init>(Landroid/app/Application;)V

    const-string p1, "SettingsFragmentViewModel"

    const-string v0, "init..."

    invoke-static {p1, v0}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;-><init>(Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;I)V

    iput-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mInstalledApps:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;

    new-instance v0, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {v0}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    iput-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mUserLiveData:Landroidx/lifecycle/MutableLiveData;

    new-instance v0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;

    const/4 v2, 0x2

    invoke-direct {v0, p0, v2}, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;-><init>(Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;I)V

    iput-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mProvisioningLiveData:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;

    new-instance v0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;

    const/4 v2, 0x1

    invoke-direct {v0, p0, v2}, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;-><init>(Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;I)V

    iput-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mProfileMistakeLiveData:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;

    new-instance v0, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {v0}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    iput-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mDualAppInstallLiveData:Landroidx/lifecycle/MutableLiveData;

    const-string v0, "inintBroadcastReceiver..."

    invoke-static {p1, v0}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;

    invoke-direct {p1, p0, v1}, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;-><init>(Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;Z)V

    iput-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mPackageBroadcastReceiver:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;

    new-instance p1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;

    invoke-direct {p1, p0, v2}, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;-><init>(Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;Z)V

    iput-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mPackageBroadcastReceiverProfile:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;

    new-instance p1, Lcom/transsion/dualapp/DualAppApplication$1;

    invoke-direct {p1, p0}, Lcom/transsion/dualapp/DualAppApplication$1;-><init>(Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;)V

    iput-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mUserBroadcastReceiver:Lcom/transsion/dualapp/DualAppApplication$1;

    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "package"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    const/16 v0, 0x3e8

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->setPriority(I)V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mPackageBroadcastReceiver:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;

    iget-object v1, p0, Landroidx/lifecycle/AndroidViewModel;->mApplication:Landroid/app/Application;

    invoke-virtual {v1, v0, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/16 v0, 0x3e7

    invoke-static {v0}, Lcom/transsion/hubsdk/api/os/TranUserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    iget-object v2, p0, Landroidx/lifecycle/AndroidViewModel;->mApplication:Landroid/app/Application;

    iget-object v3, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mPackageBroadcastReceiverProfile:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;

    sget-object v4, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33141:Ljava/lang/String;

    invoke-static {v4}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    new-instance v4, Lcom/transsion/hubsdk/core/content/TranThubContext;

    invoke-direct {v4}, Lcom/transsion/hubsdk/core/content/TranThubContext;-><init>()V

    goto :goto_0

    :cond_0
    new-instance v4, Lokio/Segment$Companion;

    const/16 v5, 0x1d

    invoke-direct {v4, v5}, Lokio/Segment$Companion;-><init>(I)V

    :goto_0
    invoke-interface {v4, v2, v3, v0, p1}, Lcom/transsion/hubsdk/interfaces/content/ITranContextAdapter;->registerReceiverAsUser(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;)Landroid/content/Intent;

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "android.intent.action.USER_REMOVED"

    invoke-virtual {p1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mUserBroadcastReceiver:Lcom/transsion/dualapp/DualAppApplication$1;

    invoke-virtual {v1, p0, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final onCleared()V
    .locals 2

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mPackageBroadcastReceiver:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;

    iget-object v1, p0, Landroidx/lifecycle/AndroidViewModel;->mApplication:Landroid/app/Application;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mPackageBroadcastReceiverProfile:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$PackageBroadcastReceiver;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mUserBroadcastReceiver:Lcom/transsion/dualapp/DualAppApplication$1;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    invoke-static {v1}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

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

.method public final onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 4

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onSharedPreferenceChanged key = "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SettingsFragmentViewModel"

    invoke-static {v0, p1}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "dual_app"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    sget-object p2, Lcom/transsion/dualapp/utils/LiveDataBus$SingletonHolder;->DEFAULT_BUS:Landroidx/lifecycle/MethodCallsLogger;

    const-string v0, "DUAL_APP_EVENT"

    invoke-virtual {p2, v0}, Landroidx/lifecycle/MethodCallsLogger;->with(Ljava/lang/String;)Landroidx/lifecycle/MutableLiveData;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0, v2}, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->recalcInstalledApps(Z)V

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mDualAppInstallLiveData:Landroidx/lifecycle/MutableLiveData;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    const-string p1, "provisioning"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    iget-object v3, p0, Landroidx/lifecycle/AndroidViewModel;->mApplication:Landroid/app/Application;

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mProvisioningLiveData:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;

    invoke-static {v3, p1}, Loneid/a;->getBoolean(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    sget-object p0, Lcom/transsion/dualapp/utils/LiveDataBus$SingletonHolder;->DEFAULT_BUS:Landroidx/lifecycle/MethodCallsLogger;

    const-string p2, "CTREATE_PROFILE_EVENT"

    invoke-virtual {p0, p2}, Landroidx/lifecycle/MethodCallsLogger;->with(Ljava/lang/String;)Landroidx/lifecycle/MutableLiveData;

    move-result-object p0

    invoke-static {v3}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2, p1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-string p1, "mistake_manager"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mProfileMistakeLiveData:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;

    invoke-static {v3, p1}, Loneid/a;->getInt(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    sget-object p0, Lcom/transsion/dualapp/utils/LiveDataBus$SingletonHolder;->DEFAULT_BUS:Landroidx/lifecycle/MethodCallsLogger;

    const-string p2, "MISTAKE_MANAGER_EVENT"

    invoke-virtual {p0, p2}, Landroidx/lifecycle/MethodCallsLogger;->with(Ljava/lang/String;)Landroidx/lifecycle/MutableLiveData;

    move-result-object p0

    const/4 p2, -0x1

    invoke-static {v3}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_0
    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    const-string p0, "onSharedPreferenceChanged No Same key..."

    invoke-static {v0, p0}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public final recalcInstalledApps(Z)V
    .locals 4

    sget-object p1, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mResolveInstallUtils:Lcom/transsion/dualapp/utils/ResolveInstallUtils;

    new-instance v0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lcom/transsion/dualapp/utils/UiOffloadThread;->mUiOffloadThread:Lcom/transsion/dualapp/utils/UiOffloadThread;

    new-instance v2, Lcom/transsion/dualapp/utils/ResolveInstallUtils$$ExternalSyntheticLambda0;

    iget-object p0, p0, Landroidx/lifecycle/AndroidViewModel;->mApplication:Landroid/app/Application;

    const-string v3, "REQUIRED_SUPPORT"

    invoke-direct {v2, p1, v0, p0, v3}, Lcom/transsion/dualapp/utils/ResolveInstallUtils$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/utils/ResolveInstallUtils;Lcom/transsion/dualapp/utils/ResolveInstallUtils$InstalledCallBack;Landroid/app/Application;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/transsion/dualapp/utils/UiOffloadThread;->submit(Ljava/lang/Runnable;)V

    return-void
.end method
