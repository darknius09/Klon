.class public final synthetic Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;

    packed-switch p1, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;->fragment:Lcom/transsion/dualapp/ui/main/SettingsFragment;

    sget-object p1, Lcom/transsion/dualapp/ui/main/SettingsFragment;->SERVICE_INTENT:Landroid/content/Intent;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/main/SettingsFragment;->haveAppInDualApp()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "transsion.intent.action.SET_APP_FP"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.settings"

    const-string v2, "com.transsion.fpmanager.TranFpPwdGuide"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const/high16 v0, 0x14000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    goto :goto_0

    :cond_0
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :goto_0
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string p0, "SettingsFragment"

    const-string p1, "fingerprintAreaClick: TranFpPwdGuide not found"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void

    :goto_2
    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;->fragment:Lcom/transsion/dualapp/ui/main/SettingsFragment;

    sget-object p1, Lcom/transsion/dualapp/ui/main/SettingsFragment;->SERVICE_INTENT:Landroid/content/Intent;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->startActivity(Landroid/content/Intent;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
