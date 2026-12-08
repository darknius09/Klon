.class public final synthetic Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda1;->$r8$classId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    iget p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda1;->$r8$classId:I

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    sget p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->$r8$clinit:I

    return-void

    :pswitch_1
    sget p0, Lcom/transsion/dualapp/ui/dialog/DeleteDualAppProfileDialog;->$r8$clinit:I

    return-void

    :pswitch_2
    sget-object p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->SERVICE_INTENT:Landroid/content/Intent;

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void

    :goto_0
    sget-object p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->SERVICE_INTENT:Landroid/content/Intent;

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
