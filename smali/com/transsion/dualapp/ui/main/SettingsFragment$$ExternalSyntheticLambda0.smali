.class public final synthetic Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/Observer;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Lcom/transsion/dualapp/ui/main/SettingsFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/dualapp/ui/main/SettingsFragment;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/dualapp/ui/main/SettingsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChanged(Ljava/lang/Object;)V
    .locals 7

    iget v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda0;->$r8$classId:I

    const/4 v1, 0x1

    const-string v2, "SettingsFragment"

    const/4 v3, 0x0

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/dualapp/ui/main/SettingsFragment;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_b

    :pswitch_0
    check-cast p1, Ljava/lang/Boolean;

    sget-object p1, Lcom/transsion/dualapp/ui/main/SettingsFragment;->SERVICE_INTENT:Landroid/content/Intent;

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mDualAppItemAdapter:Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;->notifyItem()V

    :cond_0
    return-void

    :pswitch_1
    check-cast p1, Ljava/lang/Boolean;

    sget-object p1, Lcom/transsion/dualapp/ui/main/SettingsFragment;->SERVICE_INTENT:Landroid/content/Intent;

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mDualAppItemAdapter:Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;->notifyItem()V

    :cond_1
    return-void

    :pswitch_2
    check-cast p1, Ljava/lang/Boolean;

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mDualAppItemAdapter:Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    invoke-virtual {v0}, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;->notifyItem()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " getProvisioningLiveData...............provisioning = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " ----mFullDialog->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mFullDialog:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mFullDialog:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0, v3, v3}, Landroidx/fragment/app/DialogFragment;->dismissInternal(ZZ)V

    iput-object v1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mFullDialog:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    :cond_2
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const-string v0, "CTREATE_DUAL_APP_PROFILE"

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, v3, v0, v1, p1}, Lcom/transsion/dualapp/ui/main/SettingsFragment;->showFullDialog(ILjava/lang/String;Ljava/lang/String;Z)Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mFullDialog:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    :goto_0
    return-void

    :pswitch_3
    check-cast p1, Ljava/util/Set;

    sget-object v0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->SERVICE_INTENT:Landroid/content/Intent;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez p1, :cond_4

    move v0, v1

    goto :goto_1

    :cond_4
    move v0, v3

    :goto_1
    if-nez v0, :cond_5

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    move v4, v1

    goto :goto_2

    :cond_5
    move v4, v3

    :goto_2
    iget-object v5, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mLoading:Landroid/view/View;

    const/16 v6, 0x8

    if-eqz v0, :cond_7

    if-nez v5, :cond_6

    iget-object v2, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mLoadingStub:Landroid/view/ViewStub;

    invoke-virtual {v2}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mLoading:Landroid/view/View;

    :cond_6
    iget-object v5, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mLoading:Landroid/view/View;

    move v2, v3

    goto :goto_3

    :cond_7
    if-eqz v5, :cond_8

    move v2, v6

    :goto_3
    invoke-virtual {v5, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    :cond_8
    const-string v5, "Not Shown..."

    invoke-static {v2, v5}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_4
    if-nez v0, :cond_e

    if-eqz v4, :cond_e

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mEmptyView:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mEmptyImageView:Lcom/airbnb/lottie/LottieAnimationView;

    const-string v2, "xos-empty"

    const-string v4, "hios-empty"

    invoke-static {v4, v2, v4}, Lcom/transsion/dualapp/utils/Utils;->choiceByOSType(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/airbnb/lottie/LottieAnimationView;->setImageAssetsFolder(Ljava/lang/String;)V

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->getOsType()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9

    const-string v2, "xos"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_5

    :cond_9
    move v1, v3

    :goto_5
    if-eqz v1, :cond_b

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Loneid/a;->isNightMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mLottieAnimalLayout:Landroid/widget/FrameLayout;

    const v1, 0x3e75c28f    # 0.24f

    goto :goto_6

    :cond_a
    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mLottieAnimalLayout:Landroid/widget/FrameLayout;

    const v1, 0x3df5c28f    # 0.12f

    :goto_6
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_b
    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mEmptyImageView:Lcom/airbnb/lottie/LottieAnimationView;

    const v1, 0x7f100006

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f100008

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2, v3, v1}, Lcom/transsion/dualapp/utils/Utils;->choiceByOSType(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setAnimation(I)V

    sget-boolean v0, Lcom/transsion/dualapp/Constants;->IS_ITEL:Z

    if-nez v0, :cond_d

    sget-boolean v0, Lcom/transsion/dualapp/Constants;->IS_LITE:Z

    if-eqz v0, :cond_c

    goto :goto_7

    :cond_c
    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mEmptyImageView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->playAnimation()V

    goto :goto_8

    :cond_d
    :goto_7
    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mEmptyImageView:Lcom/airbnb/lottie/LottieAnimationView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setProgress(F)V

    goto :goto_8

    :cond_e
    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mEmptyView:Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    :goto_8
    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mDualAppItemAdapter:Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;

    if-eqz p1, :cond_f

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;->mDualApps:Ljava/util/ArrayList;

    :goto_9
    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;->notifyItem()V

    goto :goto_a

    :cond_f
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;->mDualApps:Ljava/util/ArrayList;

    goto :goto_9

    :goto_a
    return-void

    :goto_b
    check-cast p1, Ljava/lang/Integer;

    sget-object p1, Lcom/transsion/dualapp/ui/main/SettingsFragment;->SERVICE_INTENT:Landroid/content/Intent;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "MISTAKE_MANAGER: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v4, "mistake_manager"

    const/4 v5, -0x1

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-eq p1, v5, :cond_14

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->alreadyHasDualProfile()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "profileId: "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

    invoke-virtual {v0, p1}, Lcom/transsion/hubsdk/api/os/TranUserManager;->removeUserEvenWhenDisallowed(I)Z

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_12

    if-eq v0, v1, :cond_11

    const/4 p1, 0x2

    if-eq v0, p1, :cond_10

    goto :goto_c

    :cond_10
    const-string p1, "There is more than one Profile, pls remove one!"

    invoke-static {v2, p1}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_c

    :cond_11
    const-string p1, "Lack of space causes creating Profile failure!"

    invoke-static {v2, p1}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;-><init>(Landroid/content/Context;)V

    const v0, 0x7f1102b4

    invoke-virtual {p1, v0}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->setTitle(I)V

    const v0, 0x7f1102b6

    invoke-virtual {p1, v0}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->setMessage(I)V

    new-instance v0, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda1;

    invoke-direct {v0, v3}, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda1;-><init>(I)V

    const v1, 0x104000a

    invoke-virtual {p1, v1, v0}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {p1}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->create()Lcom/transsion/widgetslib/dialog/PromptDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/transsion/widgetslib/dialog/PromptDialog;->show()V

    goto :goto_c

    :cond_12
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Some mistakes happened which we had not expected for profile "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Loneid/c;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_c
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "provisioning"

    invoke-static {p1, v0, v3}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "profile_user_id"

    invoke-static {v5, p1, v0}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "onResume end profileUserId: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1, v0, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->getSupportApps()Ljava/util/Set;

    move-result-object p1

    check-cast p1, Ljava/util/TreeSet;

    invoke-virtual {p1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "dual_app"

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v3}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_d

    :cond_13
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {v5, p0, v4}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    :cond_14
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
