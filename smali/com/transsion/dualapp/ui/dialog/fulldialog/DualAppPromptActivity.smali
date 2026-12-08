.class public Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptActivity;
.super Landroidx/fragment/app/FragmentActivity;
.source "SourceFile"


# instance fields
.field public mDialogShown:Z

.field public mTarget:Landroid/content/IntentSender;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 4

    const v0, 0x7f12027d

    const v1, 0x7f12027c

    const v2, 0x7f12027b

    invoke-static {p0, v2, v0, v1}, Lcom/transsion/widgetslib/util/Utils;->setAppTheme(Landroid/content/Context;III)V

    const v0, 0x7f120144

    const v1, 0x7f120143

    const v2, 0x7f120142

    invoke-static {v2, v0, v1}, Lcom/transsion/widgetslib/util/Utils;->getAppTheme(III)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {p0, v1, v0}, Lcom/transsion/widgetslib/util/Utils;->adaptDyColor(Landroid/content/Context;ZI)V

    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f0c001c

    invoke-virtual {p0, v0}, Landroidx/activity/ComponentActivity;->setContentView(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.extra.PACKAGE_NAME"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.INTENT"

    const-class v3, Landroid/content/IntentSender;

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/IntentSender;

    iput-object v2, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptActivity;->mTarget:Landroid/content/IntentSender;

    if-eqz v1, :cond_0

    if-nez v2, :cond_1

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid intent: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DualAppPromptActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_1
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    const-string v1, "dialog_shown"

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptActivity;->mDialogShown:Z

    goto :goto_0

    :cond_2
    iput-boolean v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptActivity;->mDialogShown:Z

    :goto_0
    return-void
.end method

.method public final onDestroy()V
    .locals 0

    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onDestroy()V

    return-void
.end method

.method public final onMultiWindowModeChanged(ZLandroid/content/res/Configuration;)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptActivity;->mDialogShown:Z

    :cond_0
    return-void
.end method

.method public final onResume()V
    .locals 5

    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptActivity;->mTarget:Landroid/content/IntentSender;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptActivity;->mDialogShown:Z

    if-nez v0, :cond_0

    new-instance v0, Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptDialogFragment;

    invoke-direct {v0}, Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptDialogFragment;-><init>()V

    iget-object v1, p0, Landroidx/fragment/app/FragmentActivity;->mFragments:Loneid/i;

    iget-object v1, v1, Loneid/i;->b:Ljava/lang/Object;

    check-cast v1, Landroidx/fragment/app/FragmentActivity$HostCallbacks;

    iget-object v1, v1, Landroidx/fragment/app/FragmentActivity$HostCallbacks;->mFragmentManager:Landroidx/fragment/app/FragmentManagerImpl;

    const/4 v2, 0x0

    iput-boolean v2, v0, Landroidx/fragment/app/DialogFragment;->mDismissed:Z

    const/4 v3, 0x1

    iput-boolean v3, v0, Landroidx/fragment/app/DialogFragment;->mShownByMe:Z

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Landroidx/fragment/app/BackStackRecord;

    invoke-direct {v4, v1}, Landroidx/fragment/app/BackStackRecord;-><init>(Landroidx/fragment/app/FragmentManagerImpl;)V

    const-string v1, "dual_app_prompt"

    invoke-virtual {v4, v2, v0, v1, v3}, Landroidx/fragment/app/BackStackRecord;->doAddOp(ILandroidx/fragment/app/Fragment;Ljava/lang/String;I)V

    invoke-virtual {v4, v2}, Landroidx/fragment/app/BackStackRecord;->commitInternal(Z)I

    iput-boolean v3, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptActivity;->mDialogShown:Z

    :cond_0
    return-void
.end method

.method public final onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "dialog_shown"

    iget-boolean p0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptActivity;->mDialogShown:Z

    invoke-virtual {p1, v0, p0}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method
