.class public Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptDialogFragment;
.super Landroidx/fragment/app/DialogFragment;
.source "SourceFile"


# static fields
.field public static final synthetic $r8$clinit:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCreateDialog()Landroid/app/Dialog;
    .locals 3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c002f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    check-cast v1, Lcom/transsion/dualapp/ui/dialog/fulldialog/DualAppPromptActivity;

    new-instance v2, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;-><init>(Landroid/content/Context;)V

    const p0, 0x7f11001e

    invoke-virtual {v2, p0}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->setTitle(I)V

    iget-object p0, v2, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    iput-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mView:Landroid/view/View;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mCancelOutSide:Z

    new-instance p0, Lcom/transsion/dualapp/ui/dialog/DeleteDualAppProfileDialog$$ExternalSyntheticLambda0;

    const/4 v0, 0x1

    invoke-direct {p0, v0, v1}, Lcom/transsion/dualapp/ui/dialog/DeleteDualAppProfileDialog$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    const v0, 0x7f110037

    invoke-virtual {v2, v0, p0}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)V

    new-instance p0, Lcom/transsion/dualapp/ui/dialog/DeleteDualAppProfileDialog$$ExternalSyntheticLambda0;

    const/4 v0, 0x2

    invoke-direct {p0, v0, v1}, Lcom/transsion/dualapp/ui/dialog/DeleteDualAppProfileDialog$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, p0}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->setNegativeButton(Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v2}, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->create()Lcom/transsion/widgetslib/dialog/PromptDialog;

    move-result-object p0

    return-object p0
.end method

.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method
