.class public final Lcom/transsion/widgetslib/widget/OSPopupWindow;
.super Landroid/widget/PopupWindow;
.source "SourceFile"


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public isDirectionWorked:Z

.field public isRight:Z

.field public isUp:Z

.field public mAdpater:Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;

.field public mAnchor:Landroid/view/View;

.field public mContainer:Landroid/widget/FrameLayout;

.field public final mContext:Landroid/content/Context;

.field public mDisableAnimation:Z

.field public mIsDismissing:Z

.field public mIsShowAnimRunning:Z

.field public mView:Landroid/view/View;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lkotlin/Result$Companion;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lkotlin/Result$Companion;-><init>(II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    const/4 v0, -0x1

    const v1, 0x7f120191

    const/4 v2, 0x0

    invoke-direct {p0, p1, v2, v0, v1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static final synthetic access$dismiss$s-1974161508(Lcom/transsion/widgetslib/widget/OSPopupWindow;)V
    .locals 0

    invoke-super {p0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method


# virtual methods
.method public final applyWrappedContent(Landroid/widget/ListView;)V
    .locals 2

    invoke-static {p1}, Lkotlin/Result$Companion;->access$wrapContainerView(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const v1, 0x7f090141

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    instance-of v1, p1, Landroid/widget/FrameLayout;

    if-eqz v1, :cond_1

    move-object v0, p1

    :cond_1
    iput-object v0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mContainer:Landroid/widget/FrameLayout;

    return-void
.end method

.method public final dismiss()V
    .locals 10

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mIsDismissing:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-super {p0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v2

    iget-boolean v3, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->isRight:Z

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    if-nez v3, :cond_2

    move v1, v4

    goto :goto_0

    :cond_2
    int-to-float v1, v1

    div-float/2addr v1, v5

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotX(F)V

    iget-boolean v1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->isUp:Z

    if-eqz v1, :cond_3

    int-to-float v1, v2

    div-float/2addr v1, v5

    goto :goto_1

    :cond_3
    move v1, v4

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotY(F)V

    new-instance v1, Lcom/transsion/dynamicanimation/SpringAnimation;

    sget-object v2, Lcom/transsion/dynamicanimation/SpringAnimation;->SCALE_X:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    invoke-direct {v1, v0, v2}, Lcom/transsion/dynamicanimation/SpringAnimation;-><init>(Landroid/view/View;Lcom/transsion/dynamicanimation/DynamicAnimation$1;)V

    new-instance v2, Lcom/transsion/dynamicanimation/SpringForce;

    invoke-direct {v2}, Lcom/transsion/dynamicanimation/SpringForce;-><init>()V

    const/high16 v3, 0x43960000    # 300.0f

    invoke-virtual {v2, v3}, Lcom/transsion/dynamicanimation/SpringForce;->setStiffness(F)V

    const/high16 v3, 0x3f400000    # 0.75f

    invoke-virtual {v2, v3}, Lcom/transsion/dynamicanimation/SpringForce;->setDampingRatio(F)V

    float-to-double v6, v4

    iput-wide v6, v2, Lcom/transsion/dynamicanimation/SpringForce;->mFinalPosition:D

    iput-object v2, v1, Lcom/transsion/dynamicanimation/SpringAnimation;->mSpring:Lcom/transsion/dynamicanimation/SpringForce;

    iput v5, v1, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/transsion/dynamicanimation/SpringAnimation;->mStartValueIsSet:Z

    invoke-virtual {v1}, Lcom/transsion/dynamicanimation/SpringAnimation;->setMinimumVisibleChange()V

    invoke-virtual {v1}, Lcom/transsion/dynamicanimation/SpringAnimation;->start()V

    new-instance v1, Lcom/transsion/dynamicanimation/SpringAnimation;

    sget-object v8, Lcom/transsion/dynamicanimation/SpringAnimation;->SCALE_Y:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    invoke-direct {v1, v0, v8}, Lcom/transsion/dynamicanimation/SpringAnimation;-><init>(Landroid/view/View;Lcom/transsion/dynamicanimation/DynamicAnimation$1;)V

    new-instance v8, Lcom/transsion/dynamicanimation/SpringForce;

    invoke-direct {v8}, Lcom/transsion/dynamicanimation/SpringForce;-><init>()V

    const/high16 v9, 0x43480000    # 200.0f

    invoke-virtual {v8, v9}, Lcom/transsion/dynamicanimation/SpringForce;->setStiffness(F)V

    invoke-virtual {v8, v3}, Lcom/transsion/dynamicanimation/SpringForce;->setDampingRatio(F)V

    iput-wide v6, v8, Lcom/transsion/dynamicanimation/SpringForce;->mFinalPosition:D

    iput-object v8, v1, Lcom/transsion/dynamicanimation/SpringAnimation;->mSpring:Lcom/transsion/dynamicanimation/SpringForce;

    iput v5, v1, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    iput-boolean v2, v1, Lcom/transsion/dynamicanimation/SpringAnimation;->mStartValueIsSet:Z

    invoke-virtual {v1}, Lcom/transsion/dynamicanimation/SpringAnimation;->setMinimumVisibleChange()V

    invoke-virtual {v1}, Lcom/transsion/dynamicanimation/SpringAnimation;->start()V

    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v3, 0x2

    new-array v3, v3, [F

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v5

    const/4 v6, 0x0

    aput v5, v3, v6

    aput v4, v3, v2

    invoke-static {v0, v1, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v3, 0x64

    invoke-virtual {v0, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    iput-boolean v2, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mIsDismissing:Z

    new-instance v1, Lcom/transsion/widgetslib/widget/OSPopupWindow$dismiss$1;

    invoke-direct {v1, p0, v6}, Lcom/transsion/widgetslib/widget/OSPopupWindow$dismiss$1;-><init>(Lcom/transsion/widgetslib/widget/OSPopupWindow;I)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/Animator;->start()V

    return-void
.end method

.method public final getAdpater()Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;"
        }
    .end annotation

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAdpater:Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;

    return-object p0
.end method

.method public final getContainer()Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mContainer:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method public final getList()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mView:Landroid/view/View;

    return-object p0
.end method

.method public final popupDirection(Landroid/view/View;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    if-nez v1, :cond_1

    return-void

    :cond_1
    const v3, 0x7f0702cd

    iget-object v4, v0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mContext:Landroid/content/Context;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    :cond_2
    const v5, 0x7f0702cb

    const/4 v6, 0x0

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    if-eqz v7, :cond_3

    invoke-virtual {v7, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    goto :goto_0

    :cond_3
    move v7, v6

    :goto_0
    iput-object v1, v0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAnchor:Landroid/view/View;

    invoke-virtual {v2, v6, v6}, Landroid/view/View;->measure(II)V

    iget-object v8, v0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mView:Landroid/view/View;

    instance-of v9, v8, Landroid/widget/ListView;

    if-eqz v9, :cond_4

    check-cast v8, Landroid/widget/ListView;

    invoke-virtual {v8}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v8

    if-eqz v8, :cond_5

    invoke-interface {v8}, Landroid/widget/Adapter;->getCount()I

    move-result v8

    goto :goto_1

    :cond_4
    instance-of v9, v8, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v9, :cond_5

    check-cast v8, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v8}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v8

    if-eqz v8, :cond_5

    invoke-virtual {v8}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v8

    goto :goto_1

    :cond_5
    const/4 v8, 0x1

    :goto_1
    invoke-virtual/range {p0 .. p0}, Landroid/widget/PopupWindow;->getHeight()I

    iget-object v9, v0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mView:Landroid/view/View;

    instance-of v11, v9, Landroid/widget/ListView;

    const/4 v12, 0x2

    if-nez v11, :cond_7

    instance-of v9, v9, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v9, :cond_6

    goto :goto_2

    :cond_6
    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    mul-int/2addr v7, v12

    add-int/2addr v7, v5

    goto/16 :goto_15

    :cond_7
    :goto_2
    const v7, 0x7f090141

    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    const-string v9, "content.findViewById(R.id.liquid_popview)"

    invoke-static {v7, v9}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v9, v0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mView:Landroid/view/View;

    const/4 v11, 0x0

    if-eqz v9, :cond_8

    goto :goto_3

    :cond_8
    move-object v9, v11

    :goto_3
    instance-of v13, v9, Landroid/widget/ListView;

    const/high16 v14, -0x80000000

    if-eqz v13, :cond_15

    move-object v13, v9

    check-cast v13, Landroid/widget/ListView;

    invoke-virtual {v13}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v15

    if-eqz v15, :cond_15

    invoke-static {v4}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    invoke-virtual {v7}, Landroid/view/View;->getPaddingTop()I

    move-result v8

    invoke-virtual {v7}, Landroid/view/View;->getPaddingBottom()I

    move-result v16

    add-int v16, v16, v8

    invoke-virtual {v13}, Landroid/view/View;->getPaddingTop()I

    move-result v8

    invoke-virtual {v13}, Landroid/view/View;->getPaddingBottom()I

    move-result v13

    add-int/2addr v13, v8

    mul-int/2addr v5, v12

    add-int/2addr v5, v13

    add-int v5, v5, v16

    invoke-virtual/range {p0 .. p0}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v8

    if-lez v8, :cond_9

    invoke-virtual/range {p0 .. p0}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v8

    goto :goto_4

    :cond_9
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredWidth()I

    move-result v8

    :goto_4
    invoke-virtual {v7}, Landroid/view/View;->getPaddingLeft()I

    move-result v13

    sub-int/2addr v8, v13

    invoke-virtual {v7}, Landroid/view/View;->getPaddingRight()I

    move-result v7

    sub-int/2addr v8, v7

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    check-cast v9, Landroid/view/ViewGroup;

    invoke-interface {v15, v6, v11, v9}, Landroid/widget/Adapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v8

    const-string v13, "sample"

    invoke-static {v8, v13}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    const v10, 0x7f0702d0

    invoke-virtual {v13, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v10

    const v13, 0x7f0901d2

    invoke-virtual {v8, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    if-eqz v13, :cond_d

    invoke-virtual {v13}, Landroid/view/View;->getVisibility()I

    move-result v17

    if-nez v17, :cond_a

    const/16 v17, 0x1

    goto :goto_5

    :cond_a
    move/from16 v17, v6

    :goto_5
    if-eqz v17, :cond_d

    invoke-virtual {v13}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    instance-of v3, v13, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v3, :cond_b

    check-cast v13, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_6

    :cond_b
    move-object v13, v11

    :goto_6
    if-eqz v13, :cond_c

    invoke-virtual {v13}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginEnd()I

    move-result v3

    goto :goto_7

    :cond_c
    move v3, v6

    :goto_7
    add-int/2addr v3, v10

    goto :goto_8

    :cond_d
    move v3, v6

    :goto_8
    const v13, 0x7f0901d3

    invoke-virtual {v8, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    if-eqz v13, :cond_11

    invoke-virtual {v13}, Landroid/view/View;->getVisibility()I

    move-result v18

    if-nez v18, :cond_e

    const/16 v18, 0x1

    goto :goto_9

    :cond_e
    move/from16 v18, v6

    :goto_9
    if-eqz v18, :cond_11

    invoke-virtual {v13}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    instance-of v12, v13, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v12, :cond_f

    check-cast v13, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_a

    :cond_f
    move-object v13, v11

    :goto_a
    if-eqz v13, :cond_10

    invoke-virtual {v13}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I

    move-result v12

    goto :goto_b

    :cond_10
    move v12, v6

    :goto_b
    add-int/2addr v10, v12

    goto :goto_c

    :cond_11
    move v10, v6

    :goto_c
    invoke-virtual {v8}, Landroid/view/View;->getPaddingLeft()I

    move-result v12

    invoke-virtual {v8}, Landroid/view/View;->getPaddingRight()I

    move-result v8

    add-int/2addr v8, v12

    sub-int v8, v7, v8

    sub-int/2addr v8, v3

    sub-int/2addr v8, v10

    if-lez v8, :cond_12

    goto :goto_d

    :cond_12
    move v8, v6

    :goto_d
    invoke-static {v7, v14}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    invoke-interface {v15}, Landroid/widget/Adapter;->getCount()I

    move-result v7

    move v10, v6

    :goto_e
    if-ge v10, v7, :cond_18

    invoke-interface {v15, v10, v11, v9}, Landroid/widget/Adapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v12

    const v13, 0x1020014

    invoke-virtual {v12, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    if-nez v13, :cond_13

    goto :goto_f

    :cond_13
    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setMaxWidth(I)V

    :goto_f
    const v13, 0x7f0901d4

    invoke-virtual {v12, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    if-nez v13, :cond_14

    goto :goto_10

    :cond_14
    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setMaxWidth(I)V

    :goto_10
    invoke-static {v6, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v13

    invoke-virtual {v12, v3, v13}, Landroid/view/View;->measure(II)V

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v12

    add-int/2addr v5, v12

    add-int/lit8 v10, v10, 0x1

    goto :goto_e

    :cond_15
    instance-of v3, v9, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v3, :cond_19

    move-object v3, v9

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v10

    if-eqz v10, :cond_19

    if-eqz v4, :cond_16

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    if-eqz v8, :cond_16

    invoke-virtual {v8, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    goto :goto_11

    :cond_16
    move v5, v6

    :goto_11
    invoke-virtual {v7}, Landroid/view/View;->getPaddingTop()I

    move-result v8

    invoke-virtual {v7}, Landroid/view/View;->getPaddingBottom()I

    move-result v7

    add-int/2addr v7, v8

    invoke-virtual {v3}, Landroid/view/View;->getPaddingTop()I

    move-result v8

    invoke-virtual {v3}, Landroid/view/View;->getPaddingBottom()I

    move-result v9

    add-int/2addr v9, v8

    const/4 v8, 0x2

    mul-int/2addr v5, v8

    add-int/2addr v5, v9

    add-int/2addr v5, v7

    invoke-virtual/range {p0 .. p0}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v7

    if-lez v7, :cond_17

    invoke-virtual/range {p0 .. p0}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v7

    goto :goto_12

    :cond_17
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v7

    :goto_12
    invoke-static {v7, v14}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    new-instance v8, Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v8, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v3

    move v9, v6

    :goto_13
    if-ge v9, v3, :cond_18

    invoke-virtual {v10, v9}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I

    move-result v11

    invoke-virtual {v10, v8, v11}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v11

    const-string v12, "adapter.onCreateViewHolder(parent, vt)"

    invoke-static {v11, v12}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10, v11, v9}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V

    const-string v12, "vh.itemView"

    iget-object v11, v11, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-static {v11, v12}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v12

    invoke-virtual {v11, v7, v12}, Landroid/view/View;->measure(II)V

    invoke-virtual {v11}, Landroid/view/View;->getMeasuredHeight()I

    move-result v11

    add-int/2addr v5, v11

    add-int/lit8 v9, v9, 0x1

    goto :goto_13

    :cond_18
    move v7, v5

    goto :goto_15

    :cond_19
    if-nez v9, :cond_1a

    invoke-virtual {v7}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    invoke-virtual {v7}, Landroid/view/View;->getPaddingBottom()I

    move-result v7

    add-int/2addr v7, v3

    invoke-static {v4}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const/4 v5, 0x2

    mul-int/2addr v3, v5

    add-int/2addr v3, v7

    goto :goto_14

    :cond_1a
    invoke-virtual {v9, v6, v6}, Landroid/view/View;->measure(II)V

    invoke-virtual {v9}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    mul-int/2addr v3, v8

    :goto_14
    move v7, v3

    :goto_15
    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    iget-boolean v3, v0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->isDirectionWorked:Z

    if-eqz v3, :cond_1b

    goto/16 :goto_19

    :cond_1b
    invoke-virtual/range {p0 .. p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_1c

    goto/16 :goto_19

    :cond_1c
    if-eqz v4, :cond_1d

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    if-eqz v4, :cond_1d

    const v5, 0x7f0702cd

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    goto :goto_16

    :cond_1d
    move v4, v6

    :goto_16
    iput-object v1, v0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAnchor:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    sget-object v8, Lcom/transsion/widgetslib/util/Utils;->mOsType:[Ljava/lang/String;

    new-instance v8, Landroid/util/DisplayMetrics;

    invoke-direct {v8}, Landroid/util/DisplayMetrics;-><init>()V

    const-string v9, "window"

    invoke-virtual {v5, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/WindowManager;

    invoke-interface {v5}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v5

    invoke-virtual {v5, v8}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    iget v5, v8, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/transsion/widgetslib/util/Utils;->getRealScreenHeight(Landroid/content/Context;)I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v8

    if-lez v8, :cond_1e

    invoke-virtual/range {p0 .. p0}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v2

    const/4 v8, 0x2

    goto :goto_17

    :cond_1e
    const/4 v8, 0x2

    mul-int/2addr v4, v8

    add-int/2addr v2, v4

    :goto_17
    new-array v4, v8, [I

    iget-object v8, v0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAnchor:Landroid/view/View;

    if-eqz v8, :cond_1f

    invoke-virtual {v8, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    :cond_1f
    const/4 v8, 0x1

    aget v9, v4, v8

    add-int/2addr v9, v7

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v1

    add-int/2addr v1, v9

    if-le v1, v3, :cond_20

    const/4 v8, 0x1

    goto :goto_18

    :cond_20
    move v8, v6

    :goto_18
    iput-boolean v8, v0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->isUp:Z

    aget v1, v4, v6

    add-int v3, v1, v2

    if-le v3, v5, :cond_21

    iget-object v3, v0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAnchor:Landroid/view/View;

    invoke-static {v3}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    add-int/2addr v3, v1

    sub-int/2addr v3, v2

    if-lez v3, :cond_21

    const/4 v6, 0x1

    :cond_21
    iput-boolean v6, v0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->isRight:Z

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->isDirectionWorked:Z

    :goto_19
    return-void
.end method

.method public final preShow()V
    .locals 4

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mView:Landroid/view/View;

    instance-of v1, v0, Landroid/widget/ListView;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const-string v1, "null cannot be cast to non-null type android.widget.ListView"

    invoke-static {v0, v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ListView;

    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v3}, Landroid/widget/AbsListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mView:Landroid/view/View;

    invoke-static {v0, v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    :cond_0
    invoke-virtual {p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    goto :goto_0

    :cond_1
    move-object p0, v0

    :goto_0
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_2

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    :cond_3
    return-void
.end method

.method public final setAdapter(Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAdpater:Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;

    return-void
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final setBlackMode(Z)V
    .locals 2

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.transsion.widgetslib.view.liquid.effect.OSLiquidContainerRootLayoutInner"

    invoke-static {v0, v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setNightMode(Z)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    const p1, 0x7f06012a

    goto :goto_0

    :cond_0
    const p1, 0x7f060180

    :goto_0
    invoke-virtual {v0, p1}, Landroid/content/Context;->getColor(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setDefaultBgColor(I)V

    return-void
.end method

.method public setContentView(Landroid/view/View;)V
    .locals 2

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mView:Landroid/view/View;

    invoke-static {p1}, Lkotlin/Result$Companion;->access$wrapContainerView(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const v1, 0x7f090141

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    instance-of v1, p1, Landroid/widget/FrameLayout;

    if-eqz v1, :cond_1

    move-object v0, p1

    :cond_1
    iput-object v0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mContainer:Landroid/widget/FrameLayout;

    return-void
.end method

.method public final setData(Ljava/util/ArrayList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    const-string v0, "data"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mContext:Landroid/content/Context;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    new-instance v1, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;

    invoke-direct {v1, v0, p1}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    new-instance p1, Landroid/widget/ListView;

    invoke-direct {p1, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/widget/AbsListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v2}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mView:Landroid/view/View;

    iput-object v1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAdpater:Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->applyWrappedContent(Landroid/widget/ListView;)V

    return-void
.end method

.method public final setDisableAnimation(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mDisableAnimation:Z

    return-void
.end method

.method public final setIcons(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    const-string v0, "icons"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAdpater:Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->setLeftTextIcon(Ljava/util/List;)V

    return-void
.end method

.method public final setList(Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mView:Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method public final setMenu(Landroid/view/Menu;)V
    .locals 8

    const-string v0, "menu"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mContext:Landroid/content/Context;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {p1}, Landroid/view/Menu;->size()I

    move-result v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const-string v5, ""

    if-ge v4, v1, :cond_1

    invoke-interface {p1, v4}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v6

    invoke-interface {v6}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v6

    if-nez v6, :cond_0

    goto :goto_1

    :cond_0
    move-object v5, v6

    :goto_1
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    invoke-interface {p1}, Landroid/view/Menu;->size()I

    move-result v1

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(I)V

    move v6, v3

    :goto_2
    if-ge v6, v1, :cond_4

    invoke-interface {p1, v6}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v7

    invoke-interface {v7}, Landroid/view/MenuItem;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v7

    if-nez v7, :cond_2

    goto :goto_3

    :cond_2
    invoke-interface {p1, v6}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v7

    invoke-interface {v7}, Landroid/view/MenuItem;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v7

    if-nez v7, :cond_3

    :goto_3
    move-object v7, v5

    :cond_3
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_4
    new-instance p1, Landroid/widget/ListView;

    invoke-direct {p1, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/widget/AbsListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v3}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mView:Landroid/view/View;

    new-instance v1, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;

    invoke-direct {v1, v0, v2}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    invoke-virtual {v1, v4}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->setLeftTextIcon(Ljava/util/List;)V

    iput-object v1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAdpater:Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->applyWrappedContent(Landroid/widget/ListView;)V

    return-void
.end method

.method public setWidth(I)V
    .locals 5

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mContext:Landroid/content/Context;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "context.resources"

    invoke-static {v1, v2}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {v0}, Lcom/transsion/widgetslib/util/Utils;->isInUltraSmallMode(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_0

    const v3, 0x7f0703bf

    goto :goto_0

    :cond_0
    const v3, 0x7f0702d5

    :goto_0
    invoke-static {v0, v3}, Lcom/transsion/widgetslib/util/Utils;->getFloatValue(Landroid/content/Context;I)F

    move-result v0

    sget-boolean v3, Lcom/transsion/widgetslib/util/Utils;->IS_PAD_DEVICE:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    const/high16 v0, 0x439b0000    # 310.0f

    invoke-static {v4, v0, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    goto :goto_1

    :cond_1
    int-to-float v2, v2

    mul-float/2addr v0, v2

    :goto_1
    float-to-int v0, v0

    const/high16 v2, 0x43200000    # 160.0f

    invoke-static {v4, v2, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    if-le p1, v0, :cond_2

    move p1, v0

    goto :goto_2

    :cond_2
    if-ge p1, v1, :cond_3

    move p1, v1

    :cond_3
    :goto_2
    invoke-super {p0, p1}, Landroid/widget/PopupWindow;->setWidth(I)V

    return-void
.end method

.method public final showAsDropDown(Landroid/view/View;)V
    .locals 2

    .line 1
    iput-object p1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAnchor:Landroid/view/View;

    invoke-super {p0, p1}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->preShow()V

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance v0, Lcom/transsion/widgetslib/widget/OSPopupWindow$$ExternalSyntheticLambda0;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/transsion/widgetslib/widget/OSPopupWindow$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/widgetslib/widget/OSPopupWindow;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->startShowAnimation()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->isDirectionWorked:Z

    return-void
.end method

.method public final showAsDropDown(Landroid/view/View;II)V
    .locals 0

    .line 2
    iput-object p1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAnchor:Landroid/view/View;

    invoke-super {p0, p1, p2, p3}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->preShow()V

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance p2, Lcom/transsion/widgetslib/widget/OSPopupWindow$$ExternalSyntheticLambda0;

    const/4 p3, 0x2

    invoke-direct {p2, p0, p3}, Lcom/transsion/widgetslib/widget/OSPopupWindow$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/widgetslib/widget/OSPopupWindow;I)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->startShowAnimation()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->isDirectionWorked:Z

    return-void
.end method

.method public final showAsDropDown(Landroid/view/View;III)V
    .locals 0

    .line 3
    iput-object p1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAnchor:Landroid/view/View;

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;III)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->preShow()V

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    new-instance p3, Lcom/transsion/widgetslib/widget/OSPopupWindow$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p2}, Lcom/transsion/widgetslib/widget/OSPopupWindow$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/widgetslib/widget/OSPopupWindow;I)V

    invoke-virtual {p1, p3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->startShowAnimation()V

    iput-boolean p2, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->isDirectionWorked:Z

    return-void
.end method

.method public final showAtLocation(Landroid/view/View;III)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAnchor:Landroid/view/View;

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->preShow()V

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance p2, Lcom/transsion/widgetslib/widget/OSPopupWindow$$ExternalSyntheticLambda0;

    const/4 p3, 0x3

    invoke-direct {p2, p0, p3}, Lcom/transsion/widgetslib/widget/OSPopupWindow$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/widgetslib/widget/OSPopupWindow;I)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->startShowAnimation()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->isDirectionWorked:Z

    return-void
.end method

.method public final startShowAnimation()V
    .locals 3

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mDisableAnimation:Z

    if-eqz v1, :cond_1

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-virtual {v0, p0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setScaleY(F)V

    return-void

    :cond_1
    iget-boolean v1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mIsShowAnimRunning:Z

    if-eqz v1, :cond_2

    return-void

    :cond_2
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mIsShowAnimRunning:Z

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    new-instance v1, Lcom/transsion/dualapp/MainActivityObserver$$ExternalSyntheticLambda0;

    const/4 v2, 0x4

    invoke-direct {v1, p0, v2, v0}, Lcom/transsion/dualapp/MainActivityObserver$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
