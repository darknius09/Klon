.class public final Lcom/transsion/widgetslib/dialog/PromptDialog;
.super Landroid/app/Dialog;
.source "SourceFile"


# instance fields
.field public final mController:Lcom/transsion/widgetslib/dialog/PromptController;


# direct methods
.method public constructor <init>(Landroid/view/ContextThemeWrapper;I)V
    .locals 1

    invoke-static {p1, p2}, Lcom/transsion/widgetslib/dialog/PromptDialog;->resolveDialogTheme(Landroid/content/Context;I)I

    move-result p2

    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    new-instance p1, Lcom/transsion/widgetslib/dialog/PromptController;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-direct {p1, p2, p0, v0}, Lcom/transsion/widgetslib/dialog/PromptController;-><init>(Landroid/content/Context;Landroid/content/DialogInterface;Landroid/view/Window;)V

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    return-void
.end method

.method public static resolveDialogTheme(Landroid/content/Context;I)I
    .locals 0

    const/high16 p0, 0x1000000

    if-lt p1, p0, :cond_0

    return p1

    :cond_0
    const p0, 0x7f120168

    return p0
.end method


# virtual methods
.method public getListView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/dialog/PromptController;->getListView()Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public getMessageTextView()Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/dialog/PromptController;->getMessageTextView()Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method public final hide()V
    .locals 0

    invoke-super {p0}, Landroid/app/Dialog;->hide()V

    return-void
.end method

.method public final measureAndLimitHeight()V
    .locals 5

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/transsion/widgetslib/util/Utils;->getDialogWidth(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "window"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/WindowManager;

    if-nez v3, :cond_2

    return-void

    :cond_2
    new-instance v4, Landroid/util/DisplayMetrics;

    invoke-direct {v4}, Landroid/util/DisplayMetrics;-><init>()V

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    iget v3, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v2, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    const/high16 v4, -0x80000000

    invoke-static {v3, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/view/View;->measure(II)V

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getRotation()I

    move-result v2

    rem-int/lit8 v2, v2, 0x2

    if-nez v2, :cond_3

    const/4 v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p0

    if-eqz v2, :cond_4

    invoke-static {p0}, Lcom/transsion/widgetslib/util/Utils;->getRealScreenWidth(Landroid/content/Context;)I

    move-result p0

    goto :goto_1

    :cond_4
    invoke-static {p0}, Lcom/transsion/widgetslib/util/Utils;->getRealScreenHeight(Landroid/content/Context;)I

    move-result p0

    :goto_1
    int-to-float p0, p0

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr p0, v2

    float-to-int p0, p0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    if-le v1, p0, :cond_5

    iput p0, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    invoke-virtual {v0, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_5
    return-void
.end method

.method public final onConfigurationChanged()V
    .locals 4

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/widgetslib/util/Utils;->isInUltraSmallMode(Landroid/content/Context;)Z

    move-result v0

    iget-object v1, p0, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-boolean v2, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mCancelable:Z

    iget-boolean v3, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mCancelOutSide:Z

    invoke-virtual {v1}, Lcom/transsion/widgetslib/dialog/PromptController;->haveInputAbility()Z

    invoke-static {v0, p0, v2, v3}, Lcom/transsion/widgetslib/util/Utils;->setUltraSmallModeDialogWindowBackGround(Landroid/content/Context;Lcom/transsion/widgetslib/dialog/PromptDialog;ZZ)V

    invoke-static {p0}, Lcom/transsion/widgetslib/util/Utils;->setUltraSmallModeDialogWidth(Landroid/app/Dialog;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->IS_PAD_DEVICE:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-boolean v2, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mCancelable:Z

    iget-boolean v3, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mCancelOutSide:Z

    invoke-virtual {v1}, Lcom/transsion/widgetslib/dialog/PromptController;->haveInputAbility()Z

    move-result v1

    invoke-static {v0, p0, v2, v3, v1}, Lcom/transsion/widgetslib/util/Utils;->setPadDialogWindowBackGround(Landroid/content/Context;Lcom/transsion/widgetslib/dialog/PromptDialog;ZZZ)V

    invoke-static {p0}, Lcom/transsion/widgetslib/util/Utils;->setPadDialogWidth(Landroid/app/Dialog;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-boolean v2, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mCancelable:Z

    iget-boolean v3, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mCancelOutSide:Z

    invoke-virtual {v1}, Lcom/transsion/widgetslib/dialog/PromptController;->haveInputAbility()Z

    move-result v1

    invoke-static {v0, p0, v2, v3, v1}, Lcom/transsion/widgetslib/util/Utils;->setDialogWindowBackGround(Landroid/content/Context;Lcom/transsion/widgetslib/dialog/PromptDialog;ZZZ)V

    invoke-static {p0}, Lcom/transsion/widgetslib/util/Utils;->setDialogWidth(Landroid/app/Dialog;)V

    :goto_0
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->IS_PAD_DEVICE:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/transsion/widgetslib/dialog/PromptDialog;->measureAndLimitHeight()V

    :cond_2
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 16

    invoke-super/range {p0 .. p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    iget-object v2, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mWindow:Landroid/view/Window;

    iget-object v3, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mView:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;

    invoke-virtual {v2, v3}, Landroid/view/Window;->setContentView(Landroid/view/View;)V

    iget-object v2, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v3, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mBtnLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mTitleView:Landroid/widget/LinearLayout;

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_0

    move v7, v5

    goto :goto_0

    :cond_0
    move v7, v6

    :goto_0
    iget-object v8, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    if-eqz v8, :cond_1

    move v8, v5

    goto :goto_1

    :cond_1
    move v8, v6

    :goto_1
    iget-object v9, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    if-eqz v9, :cond_2

    move v9, v5

    goto :goto_2

    :cond_2
    move v9, v6

    :goto_2
    iget-object v10, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mListView:Landroid/view/ViewGroup;

    if-eqz v10, :cond_3

    move v10, v5

    goto :goto_3

    :cond_3
    move v10, v6

    :goto_3
    const v11, 0x7f0901e2

    if-eqz v7, :cond_4

    invoke-virtual {v4, v11}, Landroid/view/View;->setId(I)V

    :cond_4
    const v4, 0x7f0901e1

    iget-object v13, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mContext:Landroid/content/Context;

    const/4 v14, -0x1

    if-eqz v8, :cond_9

    iget-boolean v15, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mIsInputDialog:Z

    if-eqz v15, :cond_5

    iget v15, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mInputMessagePosition:I

    if-ne v15, v5, :cond_5

    move v15, v5

    goto :goto_4

    :cond_5
    move v15, v6

    :goto_4
    if-nez v15, :cond_9

    if-eqz v7, :cond_6

    iget-object v15, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    const v5, 0x7f0701cd

    invoke-virtual {v12, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    float-to-int v5, v5

    invoke-virtual {v15, v6, v5, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_5

    :cond_6
    iget-object v5, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    if-eqz v9, :cond_7

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    const v15, 0x7f0701cc

    invoke-virtual {v12, v15}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v12

    float-to-int v12, v12

    invoke-virtual {v5, v6, v6, v6, v12}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_5

    :cond_7
    invoke-virtual {v5, v6, v6, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    :goto_5
    iget-object v5, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v4}, Landroid/view/View;->setId(I)V

    if-eqz v7, :cond_8

    new-instance v5, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    invoke-direct {v5, v14, v6}, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;-><init>(II)V

    iput v11, v5, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToBottom:I

    iput v6, v5, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    const/4 v12, 0x1

    iput v12, v5, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->matchConstraintDefaultHeight:I

    const/4 v15, 0x0

    iput v15, v5, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->verticalBias:F

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_6

    :cond_8
    const/4 v12, 0x1

    const/4 v15, 0x0

    new-instance v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    invoke-direct {v4, v14, v6}, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;-><init>(II)V

    iput v6, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToTop:I

    iput v6, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    iput v12, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->matchConstraintDefaultHeight:I

    iput v15, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->verticalBias:F

    iget-object v5, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v5, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_9
    :goto_6
    if-eqz v10, :cond_b

    if-nez v8, :cond_b

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mListView:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    new-instance v5, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    invoke-direct {v5, v14, v6}, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;-><init>(II)V

    if-eqz v7, :cond_a

    iput v11, v5, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToBottom:I

    goto :goto_7

    :cond_a
    iput v6, v5, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToTop:I

    :goto_7
    iput v6, v5, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    const/4 v12, 0x1

    iput v12, v5, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->matchConstraintDefaultHeight:I

    const/4 v12, 0x0

    iput v12, v5, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->verticalBias:F

    invoke-virtual {v2, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_b
    if-eqz v10, :cond_c

    if-eqz v7, :cond_c

    invoke-virtual {v1}, Lcom/transsion/widgetslib/dialog/PromptController;->getTitleView()Landroid/widget/TextView;

    move-result-object v4

    if-eqz v4, :cond_c

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v12, 0x7f0701da

    invoke-virtual {v5, v12}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    float-to-int v5, v5

    invoke-virtual {v4, v6, v6, v6, v5}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    iget-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasPositiveButton:Z

    if-nez v4, :cond_c

    iget-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasNegativeButton:Z

    if-nez v4, :cond_c

    iget-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasNeutralButton:Z

    if-nez v4, :cond_c

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f07028f

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    float-to-int v4, v4

    invoke-virtual {v2, v6, v6, v6, v4}, Landroid/view/View;->setPadding(IIII)V

    :cond_c
    if-eqz v10, :cond_d

    if-nez v7, :cond_d

    invoke-virtual {v2, v6, v6, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    :cond_d
    const/4 v4, -0x2

    if-eqz v9, :cond_17

    const v5, 0x7f0901e0

    if-eqz v8, :cond_e

    iget-object v9, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    instance-of v12, v9, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    if-eqz v12, :cond_11

    check-cast v9, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    iget v12, v9, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    if-eq v12, v4, :cond_11

    iput v4, v9, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iget-object v12, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    invoke-virtual {v12, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_9

    :cond_e
    if-eqz v10, :cond_11

    iget-object v9, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mListView:Landroid/view/ViewGroup;

    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    check-cast v9, Landroid/view/ViewGroup;

    invoke-virtual {v2, v9}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v9

    if-eq v9, v14, :cond_11

    iget-object v9, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mListView:Landroid/view/ViewGroup;

    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    check-cast v9, Landroid/view/ViewGroup;

    iget-object v12, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    check-cast v12, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    iput v4, v12, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iput v6, v12, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    iget-object v15, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v15, v12}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v15, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v15, v5}, Landroid/view/View;->setId(I)V

    iget-object v15, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v15}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v15

    if-eqz v15, :cond_f

    iget-object v15, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v15}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v15

    check-cast v15, Landroid/view/ViewGroup;

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v15, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_f
    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v4, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    iput v6, v4, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    const/4 v12, 0x1

    iput v12, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->matchConstraintDefaultHeight:I

    if-eqz v7, :cond_10

    iput v11, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToBottom:I

    goto :goto_8

    :cond_10
    iput v6, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToTop:I

    :goto_8
    iput v5, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToTop:I

    const/4 v12, 0x0

    iput v12, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->verticalBias:F

    invoke-virtual {v9, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_11
    :goto_9
    if-eqz v8, :cond_14

    iget-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mIsInputDialog:Z

    if-eqz v4, :cond_12

    iget v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mInputMessagePosition:I

    const/4 v8, 0x1

    if-ne v4, v8, :cond_12

    const/4 v4, 0x1

    goto :goto_a

    :cond_12
    move v4, v6

    :goto_a
    if-eqz v4, :cond_13

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v5}, Landroid/view/View;->setId(I)V

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    new-instance v8, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v14, v9}, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;-><init>(II)V

    iput v11, v8, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToBottom:I

    invoke-virtual {v2, v4, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    const v8, 0x7f0901e1

    invoke-virtual {v4, v8}, Landroid/view/View;->setId(I)V

    new-instance v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    invoke-direct {v4, v14, v6}, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;-><init>(II)V

    iput v5, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToBottom:I

    iput v6, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v8, 0x7f0701c1

    invoke-virtual {v5, v8}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v5

    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v8, 0x7f0701c0

    invoke-virtual {v5, v8}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v5

    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    const/4 v5, 0x1

    iput v5, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->matchConstraintDefaultHeight:I

    const/4 v5, 0x0

    iput v5, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->verticalBias:F

    iget-object v5, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v5, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_b

    :cond_13
    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v5}, Landroid/view/View;->setId(I)V

    new-instance v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v4, v14, v8}, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;-><init>(II)V

    const v8, 0x7f0901e1

    iput v8, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToBottom:I

    iput v6, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    iget-object v8, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v8, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    iput v6, v4, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iput v5, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToTop:I

    const/4 v5, 0x1

    iput v5, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->matchConstraintDefaultHeight:I

    const/4 v5, 0x0

    iput v5, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->verticalBias:F

    iget-object v5, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_b
    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mScrollMessageView:Landroid/widget/FrameLayout;

    const/high16 v5, -0x40800000    # -1.0f

    invoke-virtual {v4, v5}, Landroid/view/View;->setElevation(F)V

    goto :goto_d

    :cond_14
    if-eqz v10, :cond_15

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mListView:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    new-instance v5, Lcom/transsion/widgetslib/dialog/PromptController$11;

    invoke-direct {v5, v1, v4, v7, v6}, Lcom/transsion/widgetslib/dialog/PromptController$11;-><init>(Ljava/lang/Object;Landroid/view/View;ZI)V

    invoke-virtual {v4, v5}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_d

    :cond_15
    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v5}, Landroid/view/View;->setId(I)V

    new-instance v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    invoke-direct {v4, v14, v6}, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;-><init>(II)V

    if-eqz v7, :cond_16

    iput v11, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToBottom:I

    goto :goto_c

    :cond_16
    iput v6, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToTop:I

    :goto_c
    iput v6, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    const/4 v5, 0x1

    iput v5, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->matchConstraintDefaultHeight:I

    const/4 v5, 0x0

    iput v5, v4, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->verticalBias:F

    iget-object v5, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mFrameContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v5, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_17
    :goto_d
    if-eqz v7, :cond_18

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mTitleView:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v4

    if-ne v4, v14, :cond_18

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mTitleView:Landroid/widget/LinearLayout;

    new-instance v5, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v5, v14, v7}, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;-><init>(II)V

    const v7, 0x7f090154

    iput v7, v5, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToTop:I

    invoke-virtual {v2, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_18
    iget-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasPositiveButton:Z

    if-nez v4, :cond_19

    iget-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasNegativeButton:Z

    if-nez v4, :cond_19

    iget-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasNeutralButton:Z

    if-nez v4, :cond_19

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mNoBtnBottomInsets:I

    invoke-virtual {v2, v6, v6, v6, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto/16 :goto_19

    :cond_19
    invoke-static {v13}, Lcom/transsion/widgetslib/util/Utils;->isSecondHome(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_1a

    const/4 v4, 0x1

    iput-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mIsButtonVertical:Z

    :cond_1a
    const/4 v4, 0x3

    new-array v5, v4, [Ljava/lang/String;

    iget-object v7, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonPositiveText:Ljava/lang/CharSequence;

    const-string v8, ""

    if-eqz v7, :cond_1b

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_e

    :cond_1b
    move-object v7, v8

    :goto_e
    aput-object v7, v5, v6

    iget-object v7, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNegativeText:Ljava/lang/CharSequence;

    if-eqz v7, :cond_1c

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_f

    :cond_1c
    move-object v7, v8

    :goto_f
    const/4 v9, 0x1

    aput-object v7, v5, v9

    iget-object v7, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNeutralText:Ljava/lang/CharSequence;

    if-eqz v7, :cond_1d

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_10

    :cond_1d
    move-object v7, v8

    :goto_10
    const/4 v10, 0x2

    aput-object v7, v5, v10

    move v7, v6

    move v11, v7

    move-object v12, v8

    :goto_11
    if-ge v7, v4, :cond_1f

    aget-object v14, v5, v7

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v15

    if-lt v15, v11, :cond_1e

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v11

    move-object v12, v14

    :cond_1e
    add-int/lit8 v7, v7, 0x1

    goto :goto_11

    :cond_1f
    new-instance v4, Landroid/text/TextPaint;

    invoke-direct {v4}, Landroid/text/TextPaint;-><init>()V

    const-string v5, "sans-serif-medium"

    invoke-static {v5, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f0701b5

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-boolean v5, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasPositiveButton:Z

    iget-boolean v7, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasNegativeButton:Z

    if-eqz v7, :cond_20

    add-int/lit8 v5, v5, 0x1

    :cond_20
    iget-boolean v7, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasNeutralButton:Z

    if-eqz v7, :cond_21

    add-int/lit8 v5, v5, 0x1

    :cond_21
    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v11

    iget v11, v11, Landroid/util/DisplayMetrics;->density:F

    const/high16 v14, 0x40400000    # 3.0f

    cmpl-float v11, v11, v14

    if-lez v11, :cond_22

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v11

    const-string v14, " "

    invoke-virtual {v12, v14, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    sub-float/2addr v11, v4

    add-float/2addr v7, v11

    :cond_22
    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v8, 0x7f0701cb

    invoke-virtual {v4, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    mul-int/2addr v4, v10

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v11, 0x7f070343

    invoke-virtual {v8, v11}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    mul-int/2addr v8, v10

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v12, 0x7f070196

    invoke-virtual {v11, v12}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v11

    mul-int/2addr v11, v10

    if-lez v5, :cond_23

    invoke-static {v13}, Lcom/transsion/widgetslib/util/Utils;->getDialogWidth(Landroid/content/Context;)I

    move-result v10

    int-to-float v10, v10

    int-to-float v4, v4

    sub-float/2addr v10, v4

    int-to-float v4, v5

    div-float/2addr v10, v4

    int-to-float v4, v8

    sub-float/2addr v10, v4

    int-to-float v4, v11

    sub-float/2addr v10, v4

    cmpl-float v4, v7, v10

    if-lez v4, :cond_23

    move v5, v9

    goto :goto_12

    :cond_23
    move v5, v6

    :goto_12
    iget-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mIsButtonVertical:Z

    if-eqz v4, :cond_24

    invoke-static {v13}, Lcom/transsion/widgetslib/util/Utils;->isInUltraSmallMode(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_25

    const v4, 0x7f0c00a1

    goto :goto_13

    :cond_24
    iput-boolean v5, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mIsButtonVertical:Z

    if-eqz v5, :cond_26

    :cond_25
    const v4, 0x7f0c0088

    goto :goto_13

    :cond_26
    const v4, 0x7f0c0087

    :goto_13
    iget-object v5, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mInflater:Landroid/view/LayoutInflater;

    invoke-virtual {v5, v4, v3, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    iput-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->buttonsView:Landroid/view/View;

    const v5, 0x7f0902cf

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->buttonsView:Landroid/view/View;

    const v5, 0x7f090072

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonPositive:Landroid/widget/Button;

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->buttonsView:Landroid/view/View;

    const v5, 0x7f090070

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNegative:Landroid/widget/Button;

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->buttonsView:Landroid/view/View;

    const v5, 0x7f090071

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNeutral:Landroid/widget/Button;

    invoke-static {v13}, Lcom/transsion/widgetslib/util/Utils;->isInUltraSmallMode(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_27

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonPositive:Landroid/widget/Button;

    const v5, 0x7f08022d

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundResource(I)V

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNegative:Landroid/widget/Button;

    const v5, 0x7f08022e

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundResource(I)V

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNeutral:Landroid/widget/Button;

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_27
    sget-boolean v4, Lcom/transsion/widgetslib/util/Utils;->IS_PAD_DEVICE:Z

    if-eqz v4, :cond_28

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonPositive:Landroid/widget/Button;

    const v5, 0x7f0801da

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundResource(I)V

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNegative:Landroid/widget/Button;

    const v5, 0x7f0801db

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundResource(I)V

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNeutral:Landroid/widget/Button;

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_28
    iget-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasPositiveButton:Z

    iget-object v5, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonListener:Landroidx/preference/Preference$1;

    const/16 v7, 0x8

    if-eqz v4, :cond_29

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonPositive:Landroid/widget/Button;

    iget-object v8, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonPositiveText:Ljava/lang/CharSequence;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonPositive:Landroid/widget/Button;

    invoke-virtual {v4}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v8

    new-instance v9, Lcom/transsion/widgetslib/dialog/PromptController$12;

    invoke-direct {v9, v1, v4}, Lcom/transsion/widgetslib/dialog/PromptController$12;-><init>(Lcom/transsion/widgetslib/dialog/PromptController;Landroid/widget/Button;)V

    invoke-virtual {v8, v9}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonPositive:Landroid/widget/Button;

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonPositive:Landroid/widget/Button;

    iget-boolean v8, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mPositiveButtonEnable:Z

    invoke-virtual {v4, v8}, Landroid/view/View;->setEnabled(Z)V

    iget-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mIsAlert:Z

    if-eqz v4, :cond_2a

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonPositive:Landroid/widget/Button;

    sget-object v8, Landroidx/core/app/ActivityCompat;->sLock:Ljava/lang/Object;

    const v8, 0x7f0601b7

    invoke-static {v13, v8}, Landroidx/core/content/ContextCompat$Api23Impl;->getColor(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_14

    :cond_29
    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonPositive:Landroid/widget/Button;

    invoke-virtual {v4, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_2a
    :goto_14
    iget-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasNegativeButton:Z

    if-eqz v4, :cond_2b

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNegative:Landroid/widget/Button;

    iget-object v8, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNegativeText:Ljava/lang/CharSequence;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNegative:Landroid/widget/Button;

    invoke-virtual {v4}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v8

    new-instance v9, Lcom/transsion/widgetslib/dialog/PromptController$12;

    invoke-direct {v9, v1, v4}, Lcom/transsion/widgetslib/dialog/PromptController$12;-><init>(Lcom/transsion/widgetslib/dialog/PromptController;Landroid/widget/Button;)V

    invoke-virtual {v8, v9}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNegative:Landroid/widget/Button;

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_15

    :cond_2b
    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNegative:Landroid/widget/Button;

    invoke-virtual {v4, v7}, Landroid/view/View;->setVisibility(I)V

    :goto_15
    iget-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasNeutralButton:Z

    if-eqz v4, :cond_2c

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNeutral:Landroid/widget/Button;

    iget-object v7, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNeutralText:Ljava/lang/CharSequence;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNeutral:Landroid/widget/Button;

    invoke-virtual {v4}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v7

    new-instance v8, Lcom/transsion/widgetslib/dialog/PromptController$12;

    invoke-direct {v8, v1, v4}, Lcom/transsion/widgetslib/dialog/PromptController$12;-><init>(Lcom/transsion/widgetslib/dialog/PromptController;Landroid/widget/Button;)V

    invoke-virtual {v7, v8}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNeutral:Landroid/widget/Button;

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_16

    :cond_2c
    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNeutral:Landroid/widget/Button;

    invoke-virtual {v4, v7}, Landroid/view/View;->setVisibility(I)V

    :goto_16
    iget-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mIsButtonVertical:Z

    if-eqz v4, :cond_2d

    iget-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasPositiveButton:Z

    if-eqz v4, :cond_2d

    iget-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasNegativeButton:Z

    if-eqz v4, :cond_2d

    iget-boolean v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasNeutralButton:Z

    if-eqz v4, :cond_2d

    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mButtonNegative:Landroid/widget/Button;

    const v5, 0x7f0601b4

    invoke-static {v13, v5}, Landroidx/core/app/ActivityCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    :cond_2d
    iget-object v4, v1, Lcom/transsion/widgetslib/dialog/PromptController;->buttonsView:Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0701b4

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    invoke-static {v13}, Lcom/transsion/widgetslib/util/Utils;->isInUltraSmallMode(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_2e

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f0703aa

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    float-to-int v5, v5

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f0703cc

    goto :goto_17

    :cond_2e
    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f0701b1

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    float-to-int v5, v5

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f070346

    :goto_17
    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v7

    float-to-int v7, v7

    iget-boolean v8, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mIsButtonVertical:Z

    if-eqz v8, :cond_2f

    iget-boolean v8, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasPositiveButton:Z

    mul-int/2addr v8, v5

    add-int/2addr v5, v7

    iget-boolean v7, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasNegativeButton:Z

    mul-int/2addr v7, v5

    add-int/2addr v7, v8

    iget-boolean v8, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mHasNeutralButton:Z

    mul-int/2addr v5, v8

    add-int/2addr v5, v7

    :cond_2f
    add-int/2addr v3, v4

    iget-boolean v1, v1, Lcom/transsion/widgetslib/dialog/PromptController;->mIsButtonChoiceDialog:Z

    if-eqz v1, :cond_30

    goto :goto_18

    :cond_30
    move v4, v3

    :goto_18
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    add-int/2addr v5, v4

    invoke-virtual {v1, v6, v6, v6, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    :goto_19
    invoke-virtual/range {p0 .. p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/transsion/widgetslib/util/Utils;->isInUltraSmallMode(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-static/range {p0 .. p0}, Lcom/transsion/widgetslib/util/Utils;->setUltraSmallModeDialogWidth(Landroid/app/Dialog;)V

    goto :goto_1a

    :cond_31
    invoke-virtual/range {p0 .. p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    sget-boolean v1, Lcom/transsion/widgetslib/util/Utils;->IS_PAD_DEVICE:Z

    if-eqz v1, :cond_32

    invoke-static/range {p0 .. p0}, Lcom/transsion/widgetslib/util/Utils;->setPadDialogWidth(Landroid/app/Dialog;)V

    goto :goto_1a

    :cond_32
    invoke-static/range {p0 .. p0}, Lcom/transsion/widgetslib/util/Utils;->setDialogWidth(Landroid/app/Dialog;)V

    :goto_1a
    invoke-virtual/range {p0 .. p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    sget-boolean v1, Lcom/transsion/widgetslib/util/Utils;->IS_PAD_DEVICE:Z

    if-eqz v1, :cond_33

    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetslib/dialog/PromptDialog;->measureAndLimitHeight()V

    :cond_33
    return-void
.end method

.method public setDimAmount(F)V
    .locals 1

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public setMessage(Ljava/lang/CharSequence;)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/dialog/PromptController;->setMessage(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setOnPromptDialogStatusChangedListener(Lcom/transsion/widgetslib/dialog/PromptDialog$CallBack;)V
    .locals 0

    return-void
.end method

.method public setPromptDialogPaddingTop(I)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/dialog/PromptController;->setPromptDialogPaddingTop(I)V

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/dialog/PromptController;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTitleTextAlignment(I)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/dialog/PromptController;->getTitleView()Landroid/widget/TextView;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/view/View;->setTextAlignment(I)V

    :cond_0
    return-void
.end method

.method public setTitleTextAppearance(I)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/dialog/PromptController;->getTitleView()Landroid/widget/TextView;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextAppearance(I)V

    :cond_0
    return-void
.end method

.method public setTitleTextDirection(I)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/dialog/PromptController;->getTitleView()Landroid/widget/TextView;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/view/View;->setTextDirection(I)V

    :cond_0
    return-void
.end method

.method public setTitleViewBg(I)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/dialog/PromptController;->setTitleViewBg(I)V

    return-void
.end method

.method public setTopTitle(I)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/dialog/PromptController;->setTopTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTopTitle(Ljava/lang/CharSequence;)V
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/dialog/PromptController;->setTopTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setView(Landroid/view/View;)V
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/PromptDialog;->mController:Lcom/transsion/widgetslib/dialog/PromptController;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/transsion/widgetslib/dialog/PromptController;->setView(Landroid/view/View;I)V

    return-void
.end method

.method public final show()V
    .locals 0

    invoke-super {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method
