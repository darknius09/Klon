.class public final Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;
.super Landroid/os/AsyncTask;
.source "SourceFile"


# instance fields
.field public final synthetic $r8$classId:I

.field public final mContext:Landroid/content/Context;

.field public mPackageName:Ljava/lang/String;

.field public final synthetic this$0:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;Landroid/content/Context;I)V
    .locals 0

    iput p3, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->this$0:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iput-object p2, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 9

    iget v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->$r8$classId:I

    const-string v1, "FullDialogActivity"

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 1
    :pswitch_0
    aget-object v0, p1, v2

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->mPackageName:Ljava/lang/String;

    aget-object p1, p1, v3

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->mPackageName:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/transsion/dualapp/utils/Utils;->deletePackageAsUser(Ljava/lang/CharSequence;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    const-wide/16 v2, 0x5dc

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "DeletePackageTask  InterruptedException\uff1a"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-object p0

    .line 2
    :goto_1
    aget-object v0, p1, v2

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->mPackageName:Ljava/lang/String;

    aget-object p1, p1, v3

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {}, Lcom/transsion/dualapp/ui/main/SettingsFragment;->cleanFpStartData()V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->mPackageName:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/transsion/dualapp/utils/Utils;->installExistingPackageAsUser(Ljava/lang/CharSequence;I)Z

    move-result v0

    iget-object v3, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v3

    .line 3
    new-instance v4, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequireGmsAppsBlocking$1;

    const/4 v5, 0x0

    invoke-direct {v4, v3, v5}, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequireGmsAppsBlocking$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {v4}, Loneid/c;->runBlocking$default(Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    .line 4
    iget-object v6, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->this$0:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    iget-object v6, v6, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->packageName:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    const-string v6, " install fail."

    const-string v7, " does not exist "

    if-nez v4, :cond_0

    .line 5
    new-instance v4, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportListBlocking$1;

    invoke-direct {v4, v3, v5}, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportListBlocking$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {v4}, Loneid/c;->runBlocking$default(Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    .line 6
    iget-object v8, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->mPackageName:Ljava/lang/String;

    invoke-interface {v4, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 7
    :cond_0
    new-instance v4, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedAppsBlocking$1;

    invoke-direct {v4, v3, v5}, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedAppsBlocking$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {v4}, Loneid/c;->runBlocking$default(Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    move v4, v2

    .line 8
    :goto_2
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_4

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {p1, v5}, Lcom/transsion/dualapp/utils/Utils;->isAppInstalled(ILjava/lang/String;)Z

    move-result v5

    const-string v8, "gms "

    if-nez v5, :cond_2

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v2, v5}, Lcom/transsion/dualapp/utils/Utils;->isAppInstalled(ILjava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_3

    :cond_1
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5, p1}, Lcom/transsion/dualapp/utils/Utils;->installExistingPackageAsUser(Ljava/lang/CharSequence;I)Z

    move-result v5

    if-nez v5, :cond_3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    :cond_2
    :goto_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_4
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_4
    const-string v3, "com.facebook.katana"

    iget-object v4, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->mPackageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "com.facebook.orca"

    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->mPackageName:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    :cond_5
    const-string p0, "com.facebook.appmanager"

    const-string v3, "com.facebook.services"

    const-string v4, "com.facebook.system"

    filled-new-array {p0, v3, v4}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    move v3, v2

    :goto_5
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_9

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {p1, v4}, Lcom/transsion/dualapp/utils/Utils;->isAppInstalled(ILjava/lang/String;)Z

    move-result v4

    const-string v5, "oxygen "

    if-nez v4, :cond_7

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/transsion/dualapp/utils/Utils;->isAppInstalled(ILjava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    goto :goto_6

    :cond_6
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4, p1}, Lcom/transsion/dualapp/utils/Utils;->installExistingPackageAsUser(Ljava/lang/CharSequence;I)Z

    move-result v4

    if-nez v4, :cond_8

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7

    :cond_7
    :goto_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_7
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_9
    const-wide/16 p0, 0x7d0

    :try_start_1
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_8

    :catch_1
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "InstallExistingPackageTask  InterruptedException\uff1a"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_8
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 9
    :pswitch_0
    invoke-virtual {p0, p1}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 10
    :goto_0
    invoke-virtual {p0, p1}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onPostExecute(Ljava/lang/Boolean;)V
    .locals 6

    iget v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->$r8$classId:I

    iget-object v1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->this$0:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    const-string v2, "FullDialogActivity"

    const-string v3, "dual_app"

    iget-object v4, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->mContext:Landroid/content/Context;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v5, 0x7f110036

    invoke-static {v5, v0}, Loneid/a;->makeText(ILandroid/content/Context;)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {v4, v0, v3}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 2
    sget-object v0, Lcom/transsion/dualapp/utils/UiOffloadThread;->mUiOffloadThread:Lcom/transsion/dualapp/utils/UiOffloadThread;

    .line 3
    new-instance v3, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    const/16 v4, 0x8

    invoke-direct {v3, v4, p0}, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v3}, Lcom/transsion/dualapp/utils/UiOffloadThread;->submit(Ljava/lang/Runnable;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "mProgressDialog.show()..............."

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->$r8$clinit:I

    .line 4
    invoke-virtual {v1}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->dismissFullDialog()V

    return-void

    .line 5
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f110031

    goto :goto_1

    :cond_1
    const v0, 0x7f110032

    :goto_1
    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v0, v5}, Loneid/a;->makeText(ILandroid/content/Context;)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-static {v4, v0, v3}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 6
    sget-object v0, Lcom/transsion/dualapp/utils/UiOffloadThread;->mUiOffloadThread:Lcom/transsion/dualapp/utils/UiOffloadThread;

    .line 7
    new-instance v3, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    const/16 v4, 0x9

    invoke-direct {v3, v4, p0}, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v3}, Lcom/transsion/dualapp/utils/UiOffloadThread;->submit(Ljava/lang/Runnable;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "onPostExecute  mCustomProgressDialog:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "install success "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    sget p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->$r8$clinit:I

    .line 8
    invoke-virtual {v1}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->dismissFullDialog()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 9
    :pswitch_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->onPostExecute(Ljava/lang/Boolean;)V

    return-void

    .line 10
    :goto_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->onPostExecute(Ljava/lang/Boolean;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onPreExecute()V
    .locals 1

    iget v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    const-string p0, "FullDialogActivity"

    const-string v0, "mProgressDialog.show()..............."

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :goto_0
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
