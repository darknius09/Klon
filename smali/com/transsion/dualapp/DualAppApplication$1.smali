.class public final Lcom/transsion/dualapp/DualAppApplication$1;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# instance fields
.field public final synthetic $r8$classId:I

.field public final this$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/transsion/dualapp/DualAppApplication$1;->$r8$classId:I

    iput-object p2, p0, Lcom/transsion/dualapp/DualAppApplication$1;->this$0:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lcom/transsion/dualapp/DualAppApplication$1;->$r8$classId:I

    .line 2
    invoke-direct {p0, v0, p1}, Lcom/transsion/dualapp/DualAppApplication$1;-><init>(ILjava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lcom/transsion/dualapp/DualAppApplication$1;->$r8$classId:I

    .line 3
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-object p1, p0, Lcom/transsion/dualapp/DualAppApplication$1;->this$0:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    iget v0, p0, Lcom/transsion/dualapp/DualAppApplication$1;->$r8$classId:I

    iget-object v1, p0, Lcom/transsion/dualapp/DualAppApplication$1;->this$0:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->getSupportApps()Ljava/util/Set;

    move-result-object p2

    check-cast p2, Ljava/util/TreeSet;

    invoke-virtual {p2, p1}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    check-cast v1, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;

    iget-object p1, v1, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;->mMainHandler:Landroid/os/Handler;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object p1, v1, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;->mMainHandler:Landroid/os/Handler;

    new-instance p2, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    const/4 v0, 0x6

    invoke-direct {p2, v0, p0}, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void

    :pswitch_1
    const-string p0, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {p1}, Loneid/a;->createAll(Landroid/content/Context;)V

    :cond_2
    return-void

    :goto_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    const-string v0, "android.intent.action.USER_REMOVED"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    const-string p0, "android.intent.extra.user_handle"

    const/16 v0, -0x2710

    invoke-virtual {p2, p0, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    if-lez p0, :cond_4

    invoke-static {p1}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string p2, "profile_user_id"

    const/4 v0, -0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-ne p0, p1, :cond_4

    check-cast v1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    iget-object p0, v1, Landroidx/lifecycle/AndroidViewModel;->mApplication:Landroid/app/Application;

    invoke-static {v0, p0, p2}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    const-string p1, "mistake_manager"

    invoke-static {v0, p0, p1}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    const-string p1, "provisioning"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->getSupportApps()Ljava/util/Set;

    move-result-object p1

    check-cast p1, Ljava/util/TreeSet;

    invoke-virtual {p1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dual_app"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p2}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_1

    :cond_3
    iget-object p0, v1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mUserLiveData:Landroidx/lifecycle/MutableLiveData;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
