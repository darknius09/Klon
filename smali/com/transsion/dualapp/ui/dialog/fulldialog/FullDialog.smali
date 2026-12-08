.class public Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;
.super Lcom/transsion/dualapp/BaseDialogFragment;
.source "SourceFile"


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public dualAppType:Ljava/lang/String;

.field public firstShow:Z

.field public mDialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

.field public mHandler:Landroid/os/Handler;

.field public packageName:Ljava/lang/String;

.field public profileUserId:I

.field public viewModel:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialogViewModel;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/transsion/dualapp/BaseDialogFragment;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->firstShow:Z

    return-void
.end method


# virtual methods
.method public final dismissFullDialog()V
    .locals 1

    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mDialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mDialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mDialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    :cond_2
    return-void
.end method

.method public final initProgressDialogShow(Ljava/lang/String;)V
    .locals 3

    new-instance v0, Landroidx/emoji2/text/EmojiProcessor;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/emoji2/text/EmojiProcessor;-><init>(Landroid/content/Context;)V

    iput-object p1, v0, Landroidx/emoji2/text/EmojiProcessor;->mGlyphChecker:Ljava/lang/Object;

    invoke-static {v1}, Lcom/transsion/widgetslib/util/Utils;->isInUltraSmallMode(Landroid/content/Context;)Z

    move-result p1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    if-eqz p1, :cond_0

    const p1, 0x7f0c009e

    goto :goto_0

    :cond_0
    const p1, 0x7f0c0066

    :goto_0
    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v1, 0x7f09015b

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v2, v0, Landroidx/emoji2/text/EmojiProcessor;->mGlyphChecker:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f09019b

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/transsion/widgetslib/view/OSLoadingView;

    iput-object v1, v0, Landroidx/emoji2/text/EmojiProcessor;->mEmojiAsDefaultStyleExceptions:Ljava/lang/Object;

    iget-object v1, v0, Landroidx/emoji2/text/EmojiProcessor;->mMetadataRepo:Ljava/lang/Object;

    check-cast v1, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;

    iget-object v2, v1, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    iput-object p1, v2, Lcom/transsion/widgetslib/dialog/PromptParams;->mView:Landroid/view/View;

    invoke-virtual {v1}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->create()Lcom/transsion/widgetslib/dialog/PromptDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const v2, 0x7f12018e

    invoke-virtual {v1, v2}, Landroid/view/Window;->setWindowAnimations(I)V

    iget-boolean v2, v0, Landroidx/emoji2/text/EmojiProcessor;->mUseEmojiAsDefaultStyle:Z

    if-nez v2, :cond_1

    new-instance v2, Lcom/transsion/widgetslib/dialog/OSLoadingBottomDialog$1;

    invoke-direct {v2, v0}, Lcom/transsion/widgetslib/dialog/OSLoadingBottomDialog$1;-><init>(Landroidx/emoji2/text/EmojiProcessor;)V

    invoke-virtual {p1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    :cond_1
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    iput-object p1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mDialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    iput-boolean v0, p0, Landroidx/fragment/app/DialogFragment;->mCancelable:Z

    iget-object p0, p0, Landroidx/fragment/app/DialogFragment;->mDialog:Landroid/app/Dialog;

    if-eqz p0, :cond_2

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setCancelable(Z)V

    :cond_2
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/fragment/app/Fragment;->mCalled:Z

    const-string p1, "FullDialogActivity"

    const-string v0, "onConfigurationChanged..."

    invoke-static {p1, v0}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mDialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/dialog/PromptDialog;->onConfigurationChanged()V

    :cond_0
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 5

    invoke-super {p0, p1}, Lcom/transsion/dualapp/BaseDialogFragment;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "FullDialogActivity"

    const-string v0, " onCreate...DialogFragment"

    invoke-static {p1, v0}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroidx/core/view/MenuHostHelper;

    invoke-direct {v0, p0}, Landroidx/core/view/MenuHostHelper;-><init>(Landroidx/lifecycle/ViewModelStoreOwner;)V

    const-class v1, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialogViewModel;

    invoke-virtual {v0, v1}, Landroidx/core/view/MenuHostHelper;->get(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;

    move-result-object v0

    check-cast v0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialogViewModel;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->viewModel:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialogViewModel;

    iget-object v0, p0, Landroidx/fragment/app/Fragment;->mArguments:Landroid/os/Bundle;

    const-string v1, "DUAL_APP_TYPE"

    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->dualAppType:Ljava/lang/String;

    const-string v1, "PROFILE_USER_ID"

    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->profileUserId:I

    const-string v1, "PACKAGE_NAME"

    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->packageName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " onCreate...dualAppType = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->dualAppType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "UNINSTALL_APP"

    iget-object v1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->dualAppType:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->packageName:Ljava/lang/String;

    iget v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->profileUserId:I

    new-instance v3, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;-><init>(Landroid/content/Context;)V

    const v4, 0x7f110035

    invoke-virtual {v3, v4}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->setTitle(I)V

    const v4, 0x7f110034

    invoke-virtual {v3, v4}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->setMessage(I)V

    new-instance v4, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, v0, p1}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda1;-><init>(Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;ILjava/lang/String;)V

    const p1, 0x7f11002b

    invoke-virtual {v3, p1, v4}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)V

    new-instance p1, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0, v2}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda2;-><init>(Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;I)V

    invoke-virtual {v3, p1}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->setNegativeButton(Landroid/content/DialogInterface$OnClickListener;)V

    new-instance p1, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda3;-><init>()V

    iget-object v0, v3, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    iput-object p1, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mOnCancelListener:Landroid/content/DialogInterface$OnCancelListener;

    iput-boolean v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mCancelable:Z

    iput-boolean v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mCancelOutSide:Z

    invoke-virtual {v3}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->create()Lcom/transsion/widgetslib/dialog/PromptDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mDialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda5;-><init>(Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;)V

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    goto/16 :goto_0

    :cond_0
    const-string p1, "INSTALL_APP"

    iget-object v3, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->dualAppType:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const p1, 0x7f110047

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->initProgressDialogShow(Ljava/lang/String;)V

    new-instance p1, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, p0, v0, v1}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;-><init>(Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;Landroid/content/Context;I)V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->packageName:Ljava/lang/String;

    iget v3, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->profileUserId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto/16 :goto_0

    :cond_1
    const-string p1, "DELETE_DUAL_APP_PROFILE"

    iget-object v3, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->dualAppType:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    new-instance p1, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;-><init>(Landroid/content/Context;)V

    const v0, 0x7f110030

    invoke-virtual {p1, v0}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->setTitle(I)V

    const v0, 0x7f110033

    invoke-virtual {p1, v0}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->setMessage(I)V

    new-instance v0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, v1}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda2;-><init>(Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;I)V

    const v3, 0x7f11002f

    invoke-virtual {p1, v3, v0}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)V

    new-instance v0, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda1;

    const/4 v3, 0x2

    invoke-direct {v0, v3}, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-virtual {p1, v0}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->setNegativeButton(Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {p1}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->create()Lcom/transsion/widgetslib/dialog/PromptDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mDialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    new-instance v0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda4;-><init>(Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;)V

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    goto :goto_0

    :cond_2
    const-string p1, "CTREATE_DUAL_APP_PROFILE"

    iget-object v3, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->dualAppType:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "PROVISIONING"

    invoke-virtual {v0, p1, v2}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    const p1, 0x7f1102b7

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->initProgressDialogShow(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const p1, 0x7f1102c1

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->initProgressDialogShow(Ljava/lang/String;)V

    new-instance p1, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, p0, v0, v2}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;-><init>(Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;Landroid/content/Context;I)V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->packageName:Ljava/lang/String;

    iget v3, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->profileUserId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_0
    sget-object p1, Lcom/transsion/dualapp/utils/LiveDataBus$SingletonHolder;->DEFAULT_BUS:Landroidx/lifecycle/MethodCallsLogger;

    const-string v0, "CTREATE_PROFILE_EVENT"

    invoke-virtual {p1, v0}, Landroidx/lifecycle/MethodCallsLogger;->with(Ljava/lang/String;)Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    new-instance v3, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v2}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;I)V

    invoke-virtual {v0, p0, v3}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    const-string v0, "DISMISS_DIALOG_EVENT"

    invoke-virtual {p1, v0}, Landroidx/lifecycle/MethodCallsLogger;->with(Ljava/lang/String;)Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    new-instance v0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, v1}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;I)V

    invoke-virtual {p1, p0, v0}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method

.method public final onCreateDialog()Landroid/app/Dialog;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " onCreateDialog...mDeleteDialog = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mDialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FullDialogActivity"

    invoke-static {v1, v0}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mDialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    return-object p0
.end method

.method public final onDestroy()V
    .locals 2

    const-string v0, "FullDialogActivity"

    const-string v1, " onDestroy..."

    invoke-static {v0, v1}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/transsion/dualapp/utils/LiveDataBus$SingletonHolder;->DEFAULT_BUS:Landroidx/lifecycle/MethodCallsLogger;

    const-string v1, "SHOW_DIALOG_EVENT"

    invoke-virtual {v0, v1}, Landroidx/lifecycle/MethodCallsLogger;->with(Ljava/lang/String;)Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->dismissFullDialog()V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/Fragment;->mCalled:Z

    return-void
.end method

.method public final onResume()V
    .locals 6

    const-string v0, "FullDialogActivity"

    const-string v1, " onResume..."

    invoke-static {v0, v1}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Landroidx/fragment/app/Fragment;->mCalled:Z

    iget-object v2, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mDialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "invalidateDialog  isShowing:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, "    firstShow:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->firstShow:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->firstShow:Z

    if-nez v0, :cond_1

    if-eqz v2, :cond_1

    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mDialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    :cond_1
    iget-boolean v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->firstShow:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/transsion/dualapp/utils/LiveDataBus$SingletonHolder;->DEFAULT_BUS:Landroidx/lifecycle/MethodCallsLogger;

    const-string v2, "SHOW_DIALOG_EVENT"

    invoke-virtual {v0, v2}, Landroidx/lifecycle/MethodCallsLogger;->with(Ljava/lang/String;)Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_2
    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->viewModel:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialogViewModel;

    iget-object v2, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->dualAppType:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "CTREATE_DUAL_APP_PROFILE"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v0, v0, Landroidx/lifecycle/AndroidViewModel;->mApplication:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "provisioning"

    invoke-static {v0, v2}, Loneid/a;->getBoolean(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    move v1, v3

    :goto_1
    if-eqz v1, :cond_4

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->dismissFullDialog()V

    :cond_4
    iput-boolean v3, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->firstShow:Z

    return-void
.end method

.method public final showFullDialog(Landroid/content/Context;Landroid/os/Bundle;)V
    .locals 3

    invoke-virtual {p0, p2}, Landroidx/fragment/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    check-cast p1, Landroidx/fragment/app/FragmentActivity;

    iget-object p1, p1, Landroidx/fragment/app/FragmentActivity;->mFragments:Loneid/i;

    iget-object p1, p1, Loneid/i;->b:Ljava/lang/Object;

    check-cast p1, Landroidx/fragment/app/FragmentActivity$HostCallbacks;

    iget-object p1, p1, Landroidx/fragment/app/FragmentActivity$HostCallbacks;->mFragmentManager:Landroidx/fragment/app/FragmentManagerImpl;

    const-string v0, "DUAL_APP_TYPE"

    invoke-virtual {p2, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/DialogFragment;->mDismissed:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Landroidx/fragment/app/DialogFragment;->mShownByMe:Z

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Landroidx/fragment/app/BackStackRecord;

    invoke-direct {v2, p1}, Landroidx/fragment/app/BackStackRecord;-><init>(Landroidx/fragment/app/FragmentManagerImpl;)V

    invoke-virtual {v2, v0, p0, p2, v1}, Landroidx/fragment/app/BackStackRecord;->doAddOp(ILandroidx/fragment/app/Fragment;Ljava/lang/String;I)V

    invoke-virtual {v2, v0}, Landroidx/fragment/app/BackStackRecord;->commitInternal(Z)I

    return-void
.end method
