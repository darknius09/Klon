.class public final Lcom/transsion/widgetslib/dialog/PromptController;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public buttonsView:Landroid/view/View;

.field public isMessageTooLong:Z

.field public mAutoDismiss:Z

.field public final mBtnLayout:Landroid/widget/LinearLayout;

.field public final mButtonListener:Landroidx/preference/Preference$1;

.field public mButtonNegative:Landroid/widget/Button;

.field public mButtonNegativeMessage:Landroid/os/Message;

.field public mButtonNegativeText:Ljava/lang/CharSequence;

.field public mButtonNeutral:Landroid/widget/Button;

.field public mButtonNeutralMessage:Landroid/os/Message;

.field public mButtonNeutralText:Ljava/lang/CharSequence;

.field public mButtonPositive:Landroid/widget/Button;

.field public mButtonPositiveMessage:Landroid/os/Message;

.field public mButtonPositiveText:Ljava/lang/CharSequence;

.field public mCancelOutSide:Z

.field public mCancelable:Z

.field public mCheckedItem:I

.field public mCheckedView:Landroid/widget/CheckedTextView;

.field public final mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public mContentAdapter:Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;

.field public final mContext:Landroid/content/Context;

.field public final mDialogInterface:Landroid/content/DialogInterface;

.field public mFrameContainer:Landroid/widget/FrameLayout;

.field public final mHandler:Lcom/transsion/sdk/oneid/c$a;

.field public mHasNegativeButton:Z

.field public mHasNeutralButton:Z

.field public mHasPositiveButton:Z

.field public mIcon:Landroid/graphics/drawable/Drawable;

.field public final mInflater:Landroid/view/LayoutInflater;

.field public mInputMessagePosition:I

.field public mIsAlert:Z

.field public mIsAppDialogFragment:Z

.field public mIsButtonChoiceDialog:Z

.field public mIsButtonVertical:Z

.field public mIsInputDialog:Z

.field public mListView:Landroid/view/ViewGroup;

.field public mNoBtnBottomInsets:I

.field public mPositiveButtonEnable:Z

.field public mScrollMessageView:Landroid/widget/FrameLayout;

.field public mTitleView:Landroid/widget/LinearLayout;

.field public final mView:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;

.field public final mWindow:Landroid/view/Window;


# direct methods
.method public static -$$Nest$msetListPositiveButtonStatus(Lcom/transsion/widgetslib/dialog/PromptController;)V
    .locals 2

    iget-boolean v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mPositiveButtonEnable:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonPositive:Landroid/widget/Button;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mListView:Landroid/view/ViewGroup;

    if-eqz v1, :cond_2

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mContentAdapter:Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->getCheckedItemCount()I

    move-result p0

    if-lez p0, :cond_1

    goto :goto_0

    :cond_0
    instance-of p0, v1, Landroid/widget/ListView;

    if-eqz p0, :cond_2

    check-cast v1, Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/AbsListView;->getCheckedItemCount()I

    move-result p0

    if-lez p0, :cond_1

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    invoke-virtual {v0, p0}, Landroid/view/View;->setEnabled(Z)V

    :cond_2
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/DialogInterface;Landroid/view/Window;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mCheckedItem:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mIsButtonVertical:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mPositiveButtonEnable:Z

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonPositiveText:Ljava/lang/CharSequence;

    iput-object v2, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNegativeText:Ljava/lang/CharSequence;

    iput-object v2, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNeutralText:Ljava/lang/CharSequence;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mAutoDismiss:Z

    iput-boolean v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mIsInputDialog:Z

    iput-boolean v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mIsButtonChoiceDialog:Z

    iput-boolean v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mIsAppDialogFragment:Z

    iput-boolean v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->isMessageTooLong:Z

    new-instance v3, Landroidx/preference/Preference$1;

    const/4 v4, 0x6

    invoke-direct {v3, v4, p0}, Landroidx/preference/Preference$1;-><init>(ILjava/lang/Object;)V

    iput-object v3, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonListener:Landroidx/preference/Preference$1;

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mDialogInterface:Landroid/content/DialogInterface;

    iput-object p3, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mWindow:Landroid/view/Window;

    new-instance v3, Lcom/transsion/sdk/oneid/c$a;

    invoke-direct {v3, p2}, Lcom/transsion/sdk/oneid/c$a;-><init>(Landroid/content/DialogInterface;)V

    iput-object v3, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mHandler:Lcom/transsion/sdk/oneid/c$a;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iput-object p2, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mInflater:Landroid/view/LayoutInflater;

    invoke-virtual {p3, v1}, Landroid/view/Window;->requestFeature(I)Z

    const/16 v1, 0x50

    invoke-virtual {p3, v1}, Landroid/view/Window;->setGravity(I)V

    const p3, 0x7f0c0089

    invoke-virtual {p2, p3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;

    iput-object p2, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mView:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;

    invoke-virtual {p2, v0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setShowShadow(Z)V

    new-instance p3, Lcom/transsion/widgetslib/dialog/PromptController$2;

    invoke-direct {p3, p0, v0, p1}, Lcom/transsion/widgetslib/dialog/PromptController$2;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const p1, 0x7f090154

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/constraintlayout/widget/ConstraintLayout;

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    const p1, 0x7f09006f

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mBtnLayout:Landroid/widget/LinearLayout;

    return-void
.end method

.method public static canTextInput(Landroid/view/View;)Z
    .locals 5

    invoke-virtual {p0}, Landroid/view/View;->onCheckIsTextEditor()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    return v2

    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    :cond_2
    if-lez v0, :cond_3

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_2

    invoke-static {v3}, Lcom/transsion/widgetslib/dialog/PromptController;->canTextInput(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_2

    return v1

    :cond_3
    return v2
.end method


# virtual methods
.method public final generateListView(Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;Lcom/transsion/widgetslib/dialog/PromptController$4;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 5

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c008a

    iget-object v2, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0901a3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v4, 0x1

    invoke-direct {v2, v4}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    new-instance v2, Landroidx/recyclerview/widget/DefaultItemAnimator;

    invoke-direct {v2}, Landroidx/recyclerview/widget/DefaultItemAnimator;-><init>()V

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    invoke-virtual {p1, p2}, Lcom/transsion/widgetslib/adapter/RecyclerAdapter;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mContentAdapter:Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;

    invoke-virtual {p1, p0}, Lcom/transsion/widgetslib/dialog/PromptController$ContentAdapter;->setWeakReference(Lcom/transsion/widgetslib/dialog/PromptController;)V

    invoke-virtual {v1, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    sget-boolean p1, Lcom/transsion/widgetslib/util/Utils;->VERSION_T_GO:Z

    if-nez p1, :cond_1

    invoke-static {v1}, Lcom/transsion/effectengine/bounceeffect/OverScrollDecorHelper;->setUpOverScroll(Landroidx/recyclerview/widget/RecyclerView;)Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;

    move-result-object p1

    const p2, 0x7f0901a5

    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    if-eqz p1, :cond_0

    iput-boolean v3, p1, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOvolatile:Z

    :cond_0
    instance-of v0, p2, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    check-cast p2, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;

    invoke-virtual {p2, v1}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->setOverScrollView(Landroid/view/View;)V

    new-instance v0, Lcom/transsion/sdk/oneid/OneID;

    invoke-direct {v0, p0, p2}, Lcom/transsion/sdk/oneid/OneID;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p1, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOimport:Lcom/transsion/effectengine/bounceeffect/IOverScrollListener;

    :cond_1
    return-object v1
.end method

.method public getCheckedView()Landroid/widget/CheckedTextView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mCheckedView:Landroid/widget/CheckedTextView;

    return-object p0
.end method

.method public getIsAppDialogFragment()Z
    .locals 0

    iget-boolean p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mIsAppDialogFragment:Z

    return p0
.end method

.method public getListView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mListView:Landroid/view/ViewGroup;

    return-object p0
.end method

.method public getMessageTextView()Landroid/widget/TextView;
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const v0, 0x7f09029b

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    return-object p0
.end method

.method public getNoBtnBottomInsets()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mNoBtnBottomInsets:I

    return p0
.end method

.method public getTitleView()Landroid/widget/TextView;
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mTitleView:Landroid/widget/LinearLayout;

    if-eqz p0, :cond_0

    const v0, 0x7f09029f

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final haveInputAbility()Z
    .locals 1

    iget-boolean v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mIsInputDialog:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/transsion/widgetslib/dialog/PromptController;->canTextInput(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_0
    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    if-eqz p0, :cond_1

    invoke-static {p0}, Lcom/transsion/widgetslib/dialog/PromptController;->canTextInput(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public setAutoDismiss(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mAutoDismiss:Z

    return-void
.end method

.method public final setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p3, :cond_1

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mHandler:Lcom/transsion/sdk/oneid/c$a;

    invoke-virtual {v0, p1, p3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p3

    goto :goto_0

    :cond_1
    const/4 p3, 0x0

    :goto_0
    const/4 v0, -0x3

    const/4 v1, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, -0x2

    if-eq p1, v0, :cond_3

    const/4 v0, -0x1

    if-ne p1, v0, :cond_2

    iput-object p2, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonPositiveText:Ljava/lang/CharSequence;

    iput-object p3, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonPositiveMessage:Landroid/os/Message;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mHasPositiveButton:Z

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Button does not exist"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    iput-object p2, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNegativeText:Ljava/lang/CharSequence;

    iput-object p3, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNegativeMessage:Landroid/os/Message;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mHasNegativeButton:Z

    goto :goto_1

    :cond_4
    iput-object p2, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNeutralText:Ljava/lang/CharSequence;

    iput-object p3, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNeutralMessage:Landroid/os/Message;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mHasNeutralButton:Z

    :goto_1
    return-void
.end method

.method public setButtonChoiceDialog(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mIsButtonChoiceDialog:Z

    return-void
.end method

.method public setButtonVertical(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mIsButtonVertical:Z

    return-void
.end method

.method public setCancelable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mCancelable:Z

    return-void
.end method

.method public setCanceledOnTouchOutside(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mCancelOutSide:Z

    return-void
.end method

.method public setCheckedItem(I)V
    .locals 1

    iput p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mCheckedItem:I

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mListView:Landroid/view/ViewGroup;

    instance-of v0, p0, Landroid/widget/ListView;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/ListView;

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    invoke-virtual {p0, p1}, Landroid/widget/ListView;->setSelection(I)V

    :cond_0
    return-void
.end method

.method public setElegantTextHeight(Z)V
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    if-eqz p0, :cond_0

    const v0, 0x7f09029b

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Paint;->isElegantTextHeight()Z

    move-result v0

    if-eq p1, v0, :cond_0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setElegantTextHeight(Z)V

    :cond_0
    return-void
.end method

.method public setFillColor(I)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mView:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setDefaultBgColor(I)V

    :cond_0
    return-void
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 9

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mIcon:Landroid/graphics/drawable/Drawable;

    if-ne v0, p1, :cond_0

    if-eqz p1, :cond_5

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mTitleView:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const v0, 0x7f0c0093

    iget-object v2, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    iget-object v3, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mInflater:Landroid/view/LayoutInflater;

    invoke-virtual {v3, v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mTitleView:Landroid/widget/LinearLayout;

    :cond_1
    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mTitleView:Landroid/widget/LinearLayout;

    const v2, 0x7f090109

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mTitleView:Landroid/widget/LinearLayout;

    const v3, 0x7f09029f

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/transsion/widgetslib/util/Utils;->isInUltraSmallMode(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0703cd

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    iget v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget v7, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget v8, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v5, v6, v7, v8, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_3
    if-eqz v2, :cond_4

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f0701da

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0701dc

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {v2, v0, v1, v3, v1}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    :cond_4
    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mIcon:Landroid/graphics/drawable/Drawable;

    :cond_5
    return-void
.end method

.method public setInputMessagePosition(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mInputMessagePosition:I

    return-void
.end method

.method public setIsAlert(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mIsAlert:Z

    return-void
.end method

.method public setIsAppDialogFragment(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mIsAppDialogFragment:Z

    return-void
.end method

.method public setIsInputDialog(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mIsInputDialog:Z

    return-void
.end method

.method public setMessage(Ljava/lang/CharSequence;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/dialog/PromptController;->setMessageView(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setMessageView(Ljava/lang/CharSequence;)V
    .locals 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iget-object v1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070178

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0701cf

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    sget-object v3, Lcom/transsion/widgetslib/util/Utils;->mOsType:[Ljava/lang/String;

    new-instance v3, Landroid/util/DisplayMetrics;

    invoke-direct {v3}, Landroid/util/DisplayMetrics;-><init>()V

    const-string v4, "window"

    invoke-virtual {v1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/WindowManager;

    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v4, 0x10

    invoke-static {v1, v4}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result v4

    mul-int/lit8 v4, v4, 0x2

    sub-int/2addr v3, v4

    sub-int/2addr v3, v2

    int-to-float v2, v3

    cmpl-float v0, v0, v2

    const/4 v2, 0x0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iput-boolean v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->isMessageTooLong:Z

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    iget-object v3, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mInflater:Landroid/view/LayoutInflater;

    const v4, 0x7f0c0091

    invoke-virtual {v3, v4, v0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    const v3, 0x7f0901a6

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/transsion/widgetslib/view/damping/DampingLayout;

    invoke-virtual {v0, v2}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->setVibrateEnable(Z)V

    :cond_1
    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    const v2, 0x7f09029b

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {v1}, Lcom/transsion/widgetslib/util/Utils;->isInUltraSmallMode(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0703b0

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v5

    invoke-virtual {v0, v2, v4, v3, v5}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    const/16 v2, 0x18

    invoke-static {v1, v2}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinHeight(I)V

    :cond_2
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->isMessageTooLong:Z

    if-nez p0, :cond_3

    const/16 p0, 0x11

    goto :goto_1

    :cond_3
    const p0, 0x800003

    :goto_1
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    :cond_4
    return-void
.end method

.method public setNoBtnBottomInsets(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mNoBtnBottomInsets:I

    return-void
.end method

.method public setPositiveButtonEnable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mPositiveButtonEnable:Z

    return-void
.end method

.method public setPromptDialogPaddingTop(I)V
    .locals 3

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mView:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;

    if-eqz p0, :cond_0

    const v0, 0x7f0901e7

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p0

    invoke-virtual {v0, v1, p1, v2, p0}, Landroid/view/View;->setPadding(IIII)V

    :cond_0
    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 1

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mTitleView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    const p0, 0x7f09029f

    invoke-virtual {v0, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/dialog/PromptController;->setTitleView(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method public setTitleView(Ljava/lang/CharSequence;)V
    .locals 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mTitleView:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mInflater:Landroid/view/LayoutInflater;

    const v3, 0x7f0c0093

    invoke-virtual {v2, v3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mTitleView:Landroid/widget/LinearLayout;

    :cond_0
    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mTitleView:Landroid/widget/LinearLayout;

    const v0, 0x7f09029f

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method public setTitleViewBg(I)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mTitleView:Landroid/widget/LinearLayout;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_0
    return-void
.end method

.method public setTopTitle(Ljava/lang/CharSequence;)V
    .locals 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mTitleView:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const v0, 0x7f0c0093

    iget-object v2, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    iget-object v3, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mInflater:Landroid/view/LayoutInflater;

    invoke-virtual {v3, v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mTitleView:Landroid/widget/LinearLayout;

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mTitleView:Landroid/widget/LinearLayout;

    const v2, 0x7f0902a0

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/transsion/widgetslib/util/Utils;->isInUltraSmallMode(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0703b0

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0703b1

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0703cd

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    const/4 v3, 0x2

    invoke-virtual {v0, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_1
    const v2, 0x7f040423

    const v3, 0x7f060348

    invoke-static {p0, v2, v3}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method

.method public final setView(Landroid/view/View;I)V
    .locals 4

    if-nez p2, :cond_0

    if-eqz p1, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0094

    iget-object v2, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    if-eqz p2, :cond_1

    iget-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p2, p1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :goto_0
    iget-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v3, v3}, Landroid/view/View;->measure(II)V

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    :cond_2
    return-void
.end method
