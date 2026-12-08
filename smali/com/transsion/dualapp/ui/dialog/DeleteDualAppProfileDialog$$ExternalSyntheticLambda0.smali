.class public final synthetic Lcom/transsion/dualapp/ui/dialog/DeleteDualAppProfileDialog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lcom/transsion/dualapp/ui/dialog/DeleteDualAppProfileDialog$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p2, p0, Lcom/transsion/dualapp/ui/dialog/DeleteDualAppProfileDialog$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    iget p1, p0, Lcom/transsion/dualapp/ui/dialog/DeleteDualAppProfileDialog$$ExternalSyntheticLambda0;->$r8$classId:I

    const/4 p2, 0x1

    const-string v0, "dualapp_guide_done"

    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/DeleteDualAppProfileDialog$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    check-cast p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptActivity;

    sget p1, Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptDialogFragment;->$r8$clinit:I

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, v0, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    new-instance p2, Landroid/content/ComponentName;

    const-string v0, "com.transsion.dualapp"

    const-string v1, "com.transsion.dualapp.MainActivity"

    invoke-direct {p2, v0, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const/high16 p2, 0x10000000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :pswitch_1
    check-cast p0, Lcom/transsion/dualapp/ui/dialog/DeleteDualAppProfileDialog;

    sget p1, Lcom/transsion/dualapp/ui/dialog/DeleteDualAppProfileDialog;->$r8$clinit:I

    new-instance p1, Lcom/transsion/hubsdk/api/os/TranUserManager;

    invoke-direct {p1}, Lcom/transsion/hubsdk/api/os/TranUserManager;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string v0, "profile_user_id"

    const/4 v1, -0x1

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    const-string v0, "DeleteDualAppProfileDialog"

    if-eq p2, v1, :cond_2

    invoke-virtual {p1, p2}, Lcom/transsion/hubsdk/api/os/TranUserManager;->removeUserEvenWhenDisallowed(I)Z

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "delete dual profile, userId "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    invoke-static {}, Lcom/transsion/dualapp/ui/main/SettingsFragment;->cleanFpStartData()V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-string p2, "power"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    const p2, 0x7f110030

    invoke-virtual {p0, p2}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const-string p0, "do not reboot because activity is null"

    goto :goto_0

    :cond_1
    const-string p0, "remove user fail"

    goto :goto_0

    :cond_2
    const-string p0, "can not delete dual profile for "

    invoke-static {p0, p2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-static {v0, p0}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void

    :goto_2
    check-cast p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptActivity;

    sget p1, Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptDialogFragment;->$r8$clinit:I

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, v0, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
