.class public final synthetic Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic f$0:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda5;->f$0:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .locals 3

    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$$ExternalSyntheticLambda5;->f$0:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    iget-object p1, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    const/4 v1, 0x7

    invoke-direct {v0, v1, p0}, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
