.class public final synthetic Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda2;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda2;->f$0:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    iget p1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda2;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda2;->f$0:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    sget p1, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->$r8$clinit:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "FullDialogActivity"

    const-string p2, " Negative..............."

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->dismissFullDialog()V

    return-void

    :goto_0
    sget p1, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->$r8$clinit:I

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object p1, Lcom/transsion/dualapp/utils/Utils;->sSupportAppsCache:Ljava/util/TreeSet;

    new-instance p1, Lcom/transsion/hubsdk/api/os/TranUserManager;

    invoke-direct {p1}, Lcom/transsion/hubsdk/api/os/TranUserManager;-><init>()V

    invoke-static {p0}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string v0, "profile_user_id"

    const/4 v1, -0x1

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    const-string v0, "Utils"

    if-eq p2, v1, :cond_1

    invoke-virtual {p1, p2}, Lcom/transsion/hubsdk/api/os/TranUserManager;->removeUserEvenWhenDisallowed(I)Z

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "delete dual profile, userId "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/transsion/dualapp/ui/main/SettingsFragment;->cleanFpStartData()V

    const-string p1, "power"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    const p2, 0x7f110030

    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V

    goto :goto_2

    :cond_0
    const-string p0, "remove user fail"

    goto :goto_1

    :cond_1
    const-string p0, "can not delete dual profile for "

    invoke-static {p0, p2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-static {v0, p0}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
