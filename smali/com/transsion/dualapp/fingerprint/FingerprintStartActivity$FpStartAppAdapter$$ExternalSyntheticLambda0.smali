.class public final synthetic Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;

    iput p2, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 5

    iget p1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter$$ExternalSyntheticLambda0;->f$1:I

    iget-object p0, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "transsion.intent.extra.APP_USER_ID"

    :try_start_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "transsion.intent.action.SET_APP_FP"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.android.settings"

    const-string v4, "com.transsion.fpmanager.TranFpPwdGuide"

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const/high16 v2, 0x14000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v2, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;->mFingerStartApps:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;

    iget-object p1, p1, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;->mInfo:Landroid/content/pm/ApplicationInfo;

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 p1, 0x3e7

    invoke-virtual {v1, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object p0, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;->this$0:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity;

    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, "FingerprintStartActivity"

    const-string p1, "fingerprintAreaClick: TranFpPwdGuide not found"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
