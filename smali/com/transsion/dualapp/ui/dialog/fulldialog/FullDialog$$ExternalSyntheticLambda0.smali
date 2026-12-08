.class public final synthetic Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/Observer;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChanged(Ljava/lang/Object;)V
    .locals 3

    iget v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda0;->$r8$classId:I

    const-string v1, "FullDialogActivity"

    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Ljava/lang/Boolean;

    sget v0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->$r8$clinit:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, " onCreate...CTREATE_PROFILE_EVENT provisioning = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->dismissFullDialog()V

    :cond_0
    return-void

    :goto_0
    check-cast p1, Ljava/lang/Boolean;

    sget v0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->$r8$clinit:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, " show = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->dismissFullDialog()V

    :cond_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
