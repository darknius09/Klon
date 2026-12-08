.class public final Lcom/transsion/widgetslib/dialog/PromptController$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Lcom/transsion/widgetslib/dialog/PromptController;

.field public final synthetic val$listener:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetslib/dialog/PromptController;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/dialog/PromptController$4;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController$4;->this$0:Lcom/transsion/widgetslib/dialog/PromptController;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController$4;->val$listener:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    iget p1, p0, Lcom/transsion/widgetslib/dialog/PromptController$4;->$r8$classId:I

    iget-object p2, p0, Lcom/transsion/widgetslib/dialog/PromptController$4;->this$0:Lcom/transsion/widgetslib/dialog/PromptController;

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController$4;->val$listener:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Landroid/content/DialogInterface$OnClickListener;

    if-eqz p0, :cond_0

    iget-object p1, p2, Lcom/transsion/widgetslib/dialog/PromptController;->mDialogInterface:Landroid/content/DialogInterface;

    invoke-interface {p0, p1, p3}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_0
    invoke-static {p2}, Lcom/transsion/widgetslib/dialog/PromptController;->-$$Nest$msetListPositiveButtonStatus(Lcom/transsion/widgetslib/dialog/PromptController;)V

    return-void

    :pswitch_1
    check-cast p0, Landroid/content/DialogInterface$OnClickListener;

    if-eqz p0, :cond_1

    iget-object p1, p2, Lcom/transsion/widgetslib/dialog/PromptController;->mDialogInterface:Landroid/content/DialogInterface;

    invoke-interface {p0, p1, p3}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_1
    iget-object p0, p2, Lcom/transsion/widgetslib/dialog/PromptController;->mContentAdapter:Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;

    if-eqz p0, :cond_2

    invoke-virtual {p0, p3}, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->setSelectedPst(I)V

    :cond_2
    invoke-static {p2}, Lcom/transsion/widgetslib/dialog/PromptController;->-$$Nest$msetListPositiveButtonStatus(Lcom/transsion/widgetslib/dialog/PromptController;)V

    return-void

    :pswitch_2
    check-cast p0, Landroid/content/DialogInterface$OnClickListener;

    if-eqz p0, :cond_3

    iget-object p1, p2, Lcom/transsion/widgetslib/dialog/PromptController;->mDialogInterface:Landroid/content/DialogInterface;

    invoke-interface {p0, p1, p3}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    iget-object p0, p2, Lcom/transsion/widgetslib/dialog/PromptController;->mDialogInterface:Landroid/content/DialogInterface;

    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    :cond_3
    return-void

    :pswitch_3
    check-cast p0, Landroid/content/DialogInterface$OnClickListener;

    if-eqz p0, :cond_4

    iget-object p1, p2, Lcom/transsion/widgetslib/dialog/PromptController;->mDialogInterface:Landroid/content/DialogInterface;

    invoke-interface {p0, p1, p3}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    iget-object p0, p2, Lcom/transsion/widgetslib/dialog/PromptController;->mDialogInterface:Landroid/content/DialogInterface;

    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    :cond_4
    return-void

    :pswitch_4
    check-cast p0, Landroid/content/DialogInterface$OnClickListener;

    if-eqz p0, :cond_5

    iget-object p1, p2, Lcom/transsion/widgetslib/dialog/PromptController;->mDialogInterface:Landroid/content/DialogInterface;

    invoke-interface {p0, p1, p3}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    iget-object p0, p2, Lcom/transsion/widgetslib/dialog/PromptController;->mDialogInterface:Landroid/content/DialogInterface;

    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    :cond_5
    return-void

    :goto_0
    check-cast p0, Landroid/content/DialogInterface$OnMultiChoiceClickListener;

    if-eqz p0, :cond_7

    iget-object p1, p2, Lcom/transsion/widgetslib/dialog/PromptController;->mListView:Landroid/view/ViewGroup;

    if-eqz p1, :cond_7

    iget-object p1, p2, Lcom/transsion/widgetslib/dialog/PromptController;->mContentAdapter:Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;

    if-eqz p1, :cond_7

    invoke-static {p2}, Lcom/transsion/widgetslib/dialog/PromptController;->-$$Nest$msetListPositiveButtonStatus(Lcom/transsion/widgetslib/dialog/PromptController;)V

    iget-object p1, p2, Lcom/transsion/widgetslib/dialog/PromptController;->mContentAdapter:Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;

    iget-object p4, p1, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mWeakReference:Ljava/lang/ref/WeakReference;

    if-eqz p4, :cond_6

    invoke-virtual {p4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p4

    if-eqz p4, :cond_6

    iget-object p1, p1, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->mWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/transsion/widgetslib/dialog/PromptController;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_6
    const/4 p1, 0x0

    iget-object p2, p2, Lcom/transsion/widgetslib/dialog/PromptController;->mDialogInterface:Landroid/content/DialogInterface;

    invoke-interface {p0, p2, p3, p1}, Landroid/content/DialogInterface$OnMultiChoiceClickListener;->onClick(Landroid/content/DialogInterface;IZ)V

    :cond_7
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
