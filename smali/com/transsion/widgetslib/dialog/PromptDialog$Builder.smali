.class public final Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final P:Lcom/transsion/widgetslib/dialog/PromptParams;

.field public final dialog:Lcom/transsion/widgetslib/dialog/PromptDialog;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/transsion/widgetslib/dialog/PromptParams;

    new-instance v1, Landroid/view/ContextThemeWrapper;

    const/4 v2, 0x0

    .line 2
    invoke-static {p1, v2}, Lcom/transsion/widgetslib/dialog/PromptDialog;->resolveDialogTheme(Landroid/content/Context;I)I

    move-result v3

    .line 3
    invoke-direct {v1, p1, v3}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {v0, v1}, Lcom/transsion/widgetslib/dialog/PromptParams;-><init>(Landroid/view/ContextThemeWrapper;)V

    iput-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    new-instance v0, Lcom/transsion/widgetslib/dialog/PromptDialog;

    .line 4
    invoke-static {p1, v2}, Lcom/transsion/widgetslib/dialog/PromptDialog;->resolveDialogTheme(Landroid/content/Context;I)I

    move-result p1

    .line 5
    invoke-direct {v0, v1, p1}, Lcom/transsion/widgetslib/dialog/PromptDialog;-><init>(Landroid/view/ContextThemeWrapper;I)V

    iput-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->dialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p2, Lcom/transsion/widgetslib/dialog/PromptParams;

    new-instance v0, Landroid/view/ContextThemeWrapper;

    const/4 v1, 0x0

    .line 6
    invoke-static {p1, v1}, Lcom/transsion/widgetslib/dialog/PromptDialog;->resolveDialogTheme(Landroid/content/Context;I)I

    move-result v2

    .line 7
    invoke-direct {v0, p1, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {p2, v0}, Lcom/transsion/widgetslib/dialog/PromptParams;-><init>(Landroid/view/ContextThemeWrapper;)V

    iput-object p2, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    new-instance p2, Lcom/transsion/widgetslib/dialog/PromptDialog;

    .line 8
    invoke-static {p1, v1}, Lcom/transsion/widgetslib/dialog/PromptDialog;->resolveDialogTheme(Landroid/content/Context;I)I

    move-result p1

    .line 9
    invoke-direct {p2, v0, p1}, Lcom/transsion/widgetslib/dialog/PromptDialog;-><init>(Landroid/view/ContextThemeWrapper;I)V

    iput-object p2, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->dialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    return-void
.end method


# virtual methods
.method public final create()Lcom/transsion/widgetslib/dialog/PromptDialog;
    .locals 9

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    iget-object v1, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->dialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    iget-object v1, v1, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    iget-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mTitle:Ljava/lang/CharSequence;

    if-eqz v2, :cond_0

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/transsion/widgetslib/util/Utils;->removeEndPunctuation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mTitle:Ljava/lang/CharSequence;

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/transsion/widgetslib/util/Utils;->addSpaceBetweenChineseAndOthers(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mTitle:Ljava/lang/CharSequence;

    :cond_0
    iget-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mMessage:Ljava/lang/CharSequence;

    if-eqz v2, :cond_1

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/transsion/widgetslib/util/Utils;->addSpaceBetweenChineseAndOthers(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mMessage:Ljava/lang/CharSequence;

    :cond_1
    iget-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mPositiveButtonText:Ljava/lang/CharSequence;

    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/transsion/widgetslib/util/Utils;->removeEndPunctuation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mPositiveButtonText:Ljava/lang/CharSequence;

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/transsion/widgetslib/util/Utils;->addSpaceBetweenChineseAndOthers(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mPositiveButtonText:Ljava/lang/CharSequence;

    :cond_2
    iget-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mNegativeButtonText:Ljava/lang/CharSequence;

    if-eqz v2, :cond_3

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/transsion/widgetslib/util/Utils;->removeEndPunctuation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mNegativeButtonText:Ljava/lang/CharSequence;

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/transsion/widgetslib/util/Utils;->addSpaceBetweenChineseAndOthers(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mNegativeButtonText:Ljava/lang/CharSequence;

    :cond_3
    iget-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mNeutralButtonText:Ljava/lang/String;

    if-eqz v2, :cond_4

    invoke-static {v2}, Lcom/transsion/widgetslib/util/Utils;->removeEndPunctuation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mNeutralButtonText:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/transsion/widgetslib/util/Utils;->addSpaceBetweenChineseAndOthers(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mNeutralButtonText:Ljava/lang/String;

    :cond_4
    iget-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mSingleCheckedText:Ljava/lang/String;

    if-eqz v2, :cond_5

    invoke-static {v2}, Lcom/transsion/widgetslib/util/Utils;->removeEndPunctuation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mSingleCheckedText:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/transsion/widgetslib/util/Utils;->addSpaceBetweenChineseAndOthers(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mSingleCheckedText:Ljava/lang/String;

    :cond_5
    iget-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mItems:[Ljava/lang/CharSequence;

    const/4 v3, 0x0

    if-eqz v2, :cond_7

    sget-object v4, Lcom/transsion/widgetslib/util/Utils;->mOsType:[Ljava/lang/String;

    invoke-virtual {v2}, [Ljava/lang/CharSequence;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/CharSequence;

    monitor-enter v2

    move v4, v3

    :goto_0
    :try_start_0
    array-length v5, v2

    if-ge v4, v5, :cond_6

    aget-object v5, v2, v4

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/transsion/widgetslib/util/Utils;->removeEndPunctuation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/transsion/widgetslib/util/Utils;->addSpaceBetweenChineseAndOthers(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_6
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-object v2, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mItems:[Ljava/lang/CharSequence;

    goto :goto_1

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_7
    :goto_1
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/transsion/widgetslib/dialog/PromptController;->setTopTitle(Ljava/lang/CharSequence;)V

    iget-object v4, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mTitle:Ljava/lang/CharSequence;

    invoke-virtual {v1, v4}, Lcom/transsion/widgetslib/dialog/PromptController;->setTitleView(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v2}, Lcom/transsion/widgetslib/dialog/PromptController;->setIcon(Landroid/graphics/drawable/Drawable;)V

    iget-object v4, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mMessage:Ljava/lang/CharSequence;

    invoke-virtual {v1, v4}, Lcom/transsion/widgetslib/dialog/PromptController;->setMessageView(Ljava/lang/CharSequence;)V

    iget-object v4, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mView:Landroid/view/View;

    invoke-virtual {v1, v4, v3}, Lcom/transsion/widgetslib/dialog/PromptController;->setView(Landroid/view/View;I)V

    invoke-virtual {v1, v3}, Lcom/transsion/widgetslib/dialog/PromptController;->setIsAlert(Z)V

    iget-object v4, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mPositiveButtonText:Ljava/lang/CharSequence;

    iget-object v5, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v6, -0x1

    invoke-virtual {v1, v6, v4, v5}, Lcom/transsion/widgetslib/dialog/PromptController;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Lcom/transsion/widgetslib/dialog/PromptController;->setPositiveButtonEnable(Z)V

    iget-object v5, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mNegativeButtonText:Ljava/lang/CharSequence;

    iget-object v6, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v7, -0x2

    invoke-virtual {v1, v7, v5, v6}, Lcom/transsion/widgetslib/dialog/PromptController;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    iget-object v5, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mNeutralButtonText:Ljava/lang/String;

    const/4 v6, -0x3

    invoke-virtual {v1, v6, v5, v2}, Lcom/transsion/widgetslib/dialog/PromptController;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v1, v3}, Lcom/transsion/widgetslib/dialog/PromptController;->setButtonVertical(Z)V

    invoke-virtual {v1, v3}, Lcom/transsion/widgetslib/dialog/PromptController;->setNoBtnBottomInsets(I)V

    invoke-virtual {v1, v3}, Lcom/transsion/widgetslib/dialog/PromptController;->setInputMessagePosition(I)V

    iget-object v5, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mItems:[Ljava/lang/CharSequence;

    if-eqz v5, :cond_8

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    new-instance v6, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;

    invoke-direct {v6, v3, v5}, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;-><init>(ILjava/util/List;)V

    new-instance v5, Lcom/transsion/widgetslib/dialog/PromptController$4;

    invoke-direct {v5, v1, v3}, Lcom/transsion/widgetslib/dialog/PromptController$4;-><init>(Lcom/transsion/widgetslib/dialog/PromptController;I)V

    invoke-virtual {v1, v6, v5}, Lcom/transsion/widgetslib/dialog/PromptController;->generateListView(Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;Lcom/transsion/widgetslib/dialog/PromptController$4;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v5

    iput-object v5, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mListView:Landroid/view/ViewGroup;

    :cond_8
    iget-object v5, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mSingleCheckedText:Ljava/lang/String;

    if-eqz v5, :cond_a

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a

    iget-object v6, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mContext:Landroid/content/Context;

    invoke-static {v6}, Lcom/transsion/widgetslib/util/Utils;->isInUltraSmallMode(Landroid/content/Context;)Z

    move-result v7

    if-eqz v7, :cond_9

    const v7, 0x7f0c00a3

    goto :goto_2

    :cond_9
    const v7, 0x7f0c0092

    :goto_2
    invoke-virtual {v1, v2, v7}, Lcom/transsion/widgetslib/dialog/PromptController;->setView(Landroid/view/View;I)V

    iget-object v7, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    if-eqz v7, :cond_a

    const v8, 0x7f090295

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/CheckedTextView;

    iput-object v7, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mCheckedView:Landroid/widget/CheckedTextView;

    new-instance v8, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;

    invoke-direct {v8, v6, v3}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;-><init>(Landroid/content/Context;Z)V

    invoke-virtual {v7, v8, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget-object v6, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mCheckedView:Landroid/widget/CheckedTextView;

    if-eqz v6, :cond_a

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v5, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mCheckedView:Landroid/widget/CheckedTextView;

    invoke-virtual {v5, v3}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    iget-object v5, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mCheckedView:Landroid/widget/CheckedTextView;

    new-instance v6, Landroidx/appcompat/widget/ToolbarWidgetWrapper$1;

    invoke-direct {v6, v1}, Landroidx/appcompat/widget/ToolbarWidgetWrapper$1;-><init>(Lcom/transsion/widgetslib/dialog/PromptController;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_a
    invoke-virtual {v1, v4}, Lcom/transsion/widgetslib/dialog/PromptController;->setAutoDismiss(Z)V

    iget-boolean v4, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mIsInputDialog:Z

    invoke-virtual {v1, v4}, Lcom/transsion/widgetslib/dialog/PromptController;->setIsInputDialog(Z)V

    invoke-virtual {v1, v3}, Lcom/transsion/widgetslib/dialog/PromptController;->setButtonChoiceDialog(Z)V

    invoke-virtual {v1, v3}, Lcom/transsion/widgetslib/dialog/PromptController;->setIsAppDialogFragment(Z)V

    iget-boolean v3, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mCancelable:Z

    invoke-virtual {v1, v3}, Lcom/transsion/widgetslib/dialog/PromptController;->setCancelable(Z)V

    iget-boolean v0, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mCancelOutSide:Z

    invoke-virtual {v1, v0}, Lcom/transsion/widgetslib/dialog/PromptController;->setCanceledOnTouchOutside(Z)V

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->dialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    iget-object v1, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    iget-boolean v1, v1, Lcom/transsion/widgetslib/dialog/PromptParams;->mCancelable:Z

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->dialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    iget-object v1, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    iget-boolean v1, v1, Lcom/transsion/widgetslib/dialog/PromptParams;->mCancelOutSide:Z

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->dialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    iget-object v1, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    iget-object v1, v1, Lcom/transsion/widgetslib/dialog/PromptParams;->mOnCancelListener:Landroid/content/DialogInterface$OnCancelListener;

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->dialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    iget-object v1, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    iget-object v0, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/transsion/widgetslib/util/Utils;->isInUltraSmallMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    iget-object v1, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->dialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    iget-boolean v3, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mCancelable:Z

    iget-boolean v0, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mCancelOutSide:Z

    iget-object v4, v2, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    invoke-virtual {v4}, Lcom/transsion/widgetslib/dialog/PromptController;->haveInputAbility()Z

    invoke-static {v1, v2, v3, v0}, Lcom/transsion/widgetslib/util/Utils;->setUltraSmallModeDialogWindowBackGround(Landroid/content/Context;Lcom/transsion/widgetslib/dialog/PromptDialog;ZZ)V

    goto :goto_3

    :cond_b
    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    iget-object v1, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mContext:Landroid/content/Context;

    sget-boolean v2, Lcom/transsion/widgetslib/util/Utils;->IS_PAD_DEVICE:Z

    if-eqz v2, :cond_c

    iget-object v2, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->dialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    iget-boolean v3, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mCancelable:Z

    iget-boolean v0, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mCancelOutSide:Z

    iget-object v4, v2, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    invoke-virtual {v4}, Lcom/transsion/widgetslib/dialog/PromptController;->haveInputAbility()Z

    move-result v4

    invoke-static {v1, v2, v3, v0, v4}, Lcom/transsion/widgetslib/util/Utils;->setPadDialogWindowBackGround(Landroid/content/Context;Lcom/transsion/widgetslib/dialog/PromptDialog;ZZZ)V

    goto :goto_3

    :cond_c
    iget-object v2, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->dialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    iget-boolean v3, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mCancelable:Z

    iget-boolean v0, v0, Lcom/transsion/widgetslib/dialog/PromptParams;->mCancelOutSide:Z

    iget-object v4, v2, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    invoke-virtual {v4}, Lcom/transsion/widgetslib/dialog/PromptController;->haveInputAbility()Z

    move-result v4

    invoke-static {v1, v2, v3, v0, v4}, Lcom/transsion/widgetslib/util/Utils;->setDialogWindowBackGround(Landroid/content/Context;Lcom/transsion/widgetslib/dialog/PromptDialog;ZZZ)V

    :goto_3
    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->dialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    return-object p0
.end method

.method public getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public setInputDialog(Z)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    iput-boolean p1, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mIsInputDialog:Z

    return-void
.end method

.method public final setMessage(I)V
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mMessage:Ljava/lang/CharSequence;

    return-void
.end method

.method public final setNegativeButton(Landroid/content/DialogInterface$OnClickListener;)V
    .locals 2

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mContext:Landroid/content/Context;

    const v1, 0x7f110025

    invoke-virtual {v0, v1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mNegativeButtonText:Ljava/lang/CharSequence;

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

    return-void
.end method

.method public final setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)V
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mPositiveButtonText:Ljava/lang/CharSequence;

    iput-object p2, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

    return-void
.end method

.method public final setTitle(I)V
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog$Builder;->P:Lcom/transsion/widgetslib/dialog/PromptParams;

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mTitle:Ljava/lang/CharSequence;

    return-void
.end method
