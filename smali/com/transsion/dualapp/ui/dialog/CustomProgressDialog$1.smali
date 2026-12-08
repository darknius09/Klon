.class Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog$1;
.super Landroid/os/Handler;
.source "SourceFile"


# instance fields
.field public final synthetic this$0:Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;


# direct methods
.method public constructor <init>(Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog$1;->this$0:Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 6

    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog$1;->this$0:Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;

    iget-object p1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgress:Landroid/widget/ProgressBar;

    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getProgress()I

    move-result p1

    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgress:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getMax()I

    move-result v0

    iget-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressNumberFormat:Ljava/lang/String;

    const-string v2, ""

    if-eqz v1, :cond_0

    iget-object v3, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressNumber:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressNumber:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    iget-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressPercentFormat:Ljava/text/NumberFormat;

    if-eqz v1, :cond_1

    int-to-double v1, p1

    int-to-double v3, v0

    div-double/2addr v1, v3

    new-instance p1, Landroid/text/SpannableString;

    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressPercentFormat:Ljava/text/NumberFormat;

    invoke-virtual {v0, v1, v2}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    new-instance v0, Landroid/text/style/StyleSpan;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p1}, Landroid/text/SpannableString;->length()I

    move-result v1

    const/16 v2, 0x21

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressPercent:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressPercent:Landroid/widget/TextView;

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method
