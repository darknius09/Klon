.class public final synthetic Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda4;->f$0:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    sget p1, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->$r8$clinit:I

    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda4;->f$0:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "FullDialogActivity"

    const-string v0, "mDeleteDualAppProfileDialog onDismiss()..............."

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->dismissFullDialog()V

    return-void
.end method
