.class public Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;
.super Landroid/app/AlertDialog;
.source "SourceFile"


# instance fields
.field public mHasStarted:Z

.field public mIncrementBy:I

.field public mIncrementSecondaryBy:I

.field public mIndeterminate:Z

.field public mIndeterminateDrawable:Landroid/graphics/drawable/Drawable;

.field public mMax:I

.field public mMessage:Ljava/lang/CharSequence;

.field public mMessageView:Landroid/widget/TextView;

.field public mProgress:Landroid/widget/ProgressBar;

.field public mProgressDrawable:Landroid/graphics/drawable/Drawable;

.field public mProgressNumber:Landroid/widget/TextView;

.field public mProgressNumberFormat:Ljava/lang/String;

.field public mProgressPercent:Landroid/widget/TextView;

.field public mProgressPercentFormat:Ljava/text/NumberFormat;

.field public mProgressStyle:I

.field public mProgressVal:I

.field public mSecondaryProgressVal:I

.field public mViewUpdateHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const v0, 0x7f1201d7

    invoke-direct {p0, p1, v0}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressStyle:I

    const-string v0, "%1d/%2d"

    iput-object v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressNumberFormat:Ljava/lang/String;

    invoke-static {}, Ljava/text/NumberFormat;->getPercentInstance()Ljava/text/NumberFormat;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressPercentFormat:Ljava/text/NumberFormat;

    invoke-virtual {v0, p1}, Ljava/text/NumberFormat;->setMaximumFractionDigits(I)V

    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 5

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressStyle:I

    const/4 v2, 0x1

    const v3, 0x7f09020e

    const/4 v4, 0x0

    if-ne v1, v2, :cond_0

    new-instance v1, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog$1;

    invoke-direct {v1, p0}, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog$1;-><init>(Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;)V

    iput-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mViewUpdateHandler:Landroid/os/Handler;

    const v1, 0x7f0c001e

    invoke-virtual {v0, v1, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    iput-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgress:Landroid/widget/ProgressBar;

    const v1, 0x7f090211

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressNumber:Landroid/widget/TextView;

    const v1, 0x7f090212

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressPercent:Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    const v1, 0x7f0c00ba

    invoke-virtual {v0, v1, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    iput-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgress:Landroid/widget/ProgressBar;

    const v1, 0x7f09015a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mMessageView:Landroid/widget/TextView;

    :goto_0
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    iget v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mMax:I

    if-lez v0, :cond_2

    iget-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgress:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setMax(I)V

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->onProgressChanged()V

    goto :goto_1

    :cond_1
    iput v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mMax:I

    :cond_2
    :goto_1
    iget v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressVal:I

    if-lez v0, :cond_4

    iget-boolean v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mHasStarted:Z

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgress:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->onProgressChanged()V

    goto :goto_2

    :cond_3
    iput v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressVal:I

    :cond_4
    :goto_2
    iget v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mSecondaryProgressVal:I

    if-lez v0, :cond_6

    iget-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgress:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_5

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setSecondaryProgress(I)V

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->onProgressChanged()V

    goto :goto_3

    :cond_5
    iput v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mSecondaryProgressVal:I

    :cond_6
    :goto_3
    iget v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mIncrementBy:I

    if-lez v0, :cond_8

    iget-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgress:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_7

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->incrementProgressBy(I)V

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->onProgressChanged()V

    goto :goto_4

    :cond_7
    add-int/2addr v0, v0

    iput v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mIncrementBy:I

    :cond_8
    :goto_4
    iget v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mIncrementSecondaryBy:I

    if-lez v0, :cond_a

    iget-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgress:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_9

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->incrementSecondaryProgressBy(I)V

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->onProgressChanged()V

    goto :goto_5

    :cond_9
    add-int/2addr v0, v0

    iput v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mIncrementSecondaryBy:I

    :cond_a
    :goto_5
    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_c

    iget-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgress:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_b

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_6

    :cond_b
    iput-object v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressDrawable:Landroid/graphics/drawable/Drawable;

    :cond_c
    :goto_6
    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mIndeterminateDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_e

    iget-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgress:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_d

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setIndeterminateDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_7

    :cond_d
    iput-object v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mIndeterminateDrawable:Landroid/graphics/drawable/Drawable;

    :cond_e
    :goto_7
    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mMessage:Ljava/lang/CharSequence;

    if-eqz v0, :cond_f

    invoke-virtual {p0, v0}, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    :cond_f
    iget-boolean v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mIndeterminate:Z

    iget-object v1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgress:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_10

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    goto :goto_8

    :cond_10
    iput-boolean v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mIndeterminate:Z

    :goto_8
    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->onProgressChanged()V

    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public final onProgressChanged()V
    .locals 2

    iget v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressStyle:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mViewUpdateHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mViewUpdateHandler:Landroid/os/Handler;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    return-void
.end method

.method public final onStart()V
    .locals 1

    invoke-super {p0}, Landroid/app/Dialog;->onStart()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mHasStarted:Z

    return-void
.end method

.method public final onStop()V
    .locals 1

    invoke-super {p0}, Landroid/app/Dialog;->onStop()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mHasStarted:Z

    return-void
.end method

.method public final setMessage(Ljava/lang/CharSequence;)V
    .locals 2

    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mProgressStyle:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-super {p0, p1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mMessageView:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_1
    iput-object p1, p0, Lcom/transsion/dualapp/ui/dialog/CustomProgressDialog;->mMessage:Ljava/lang/CharSequence;

    :goto_0
    return-void
.end method
