.class public final Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;
.super Landroidx/lifecycle/MutableLiveData;
.source "SourceFile"


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;


# direct methods
.method public constructor <init>(Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;I)V
    .locals 1

    iput p2, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;->$r8$classId:I

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    const/4 v0, 0x2

    if-eq p2, v0, :cond_0

    iput-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;->this$0:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    invoke-direct {p0}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    sget-object p1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mInstalledAppSet:Ljava/util/Set;

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void

    :cond_0
    iput-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;->this$0:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    invoke-direct {p0}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    iget-object p1, p1, Landroidx/lifecycle/AndroidViewModel;->mApplication:Landroid/app/Application;

    const-string p2, "provisioning"

    invoke-static {p1, p2}, Loneid/a;->getBoolean(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void

    :cond_1
    iput-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;->this$0:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    invoke-direct {p0}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    iget-object p1, p1, Landroidx/lifecycle/AndroidViewModel;->mApplication:Landroid/app/Application;

    const-string p2, "mistake_manager"

    invoke-static {p1, p2}, Loneid/a;->getInt(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final onActive()V
    .locals 3

    iget v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;->$r8$classId:I

    iget-object v1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;->this$0:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    packed-switch v0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    iget-object v0, v1, Landroidx/lifecycle/AndroidViewModel;->mApplication:Landroid/app/Application;

    const-string v1, "mistake_manager"

    invoke-static {v0, v1}, Loneid/a;->getInt(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void

    :pswitch_1
    const-string v0, "SettingsFragmentViewModel"

    const-string v2, "InstallAppsLiveData onActive..."

    invoke-static {v0, v2}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, p0, Landroidx/lifecycle/LiveData;->mData:Ljava/lang/Object;

    sget-object v0, Landroidx/lifecycle/LiveData;->NOT_SET:Ljava/lang/Object;

    if-eq p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    invoke-virtual {v1, p0}, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->recalcInstalledApps(Z)V

    return-void

    :goto_2
    iget-object v0, v1, Landroidx/lifecycle/AndroidViewModel;->mApplication:Landroid/app/Application;

    const-string v1, "provisioning"

    invoke-static {v0, v1}, Loneid/a;->getBoolean(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onInactive()V
    .locals 1

    iget p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;->$r8$classId:I

    packed-switch p0, :pswitch_data_0

    return-void

    :pswitch_0
    const-string p0, "SettingsFragmentViewModel"

    const-string v0, "InstallAppsLiveData onInactive..."

    invoke-static {p0, v0}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
