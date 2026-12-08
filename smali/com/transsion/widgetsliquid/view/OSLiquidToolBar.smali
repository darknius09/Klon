.class public final Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;
.super Landroidx/appcompat/widget/Toolbar;
.source "SourceFile"


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public currentScaleAnimator:Landroidx/dynamicanimation/animation/SpringAnimation;

.field public iconColor:I

.field public final leftIcon$delegate:Lkotlin/SynchronizedLazyImpl;

.field public leftIconRes:Ljava/lang/String;

.field public final mOSMaskConstraintLayout$delegate:Lkotlin/SynchronizedLazyImpl;

.field public final mPopMenuButton$delegate:Lkotlin/SynchronizedLazyImpl;

.field public mPopupList:Landroid/widget/ListView;

.field public final mRightContainer$delegate:Lkotlin/SynchronizedLazyImpl;

.field public final mTextLinearLayout$delegate:Lkotlin/SynchronizedLazyImpl;

.field public mainIcon:Lcom/transsion/widgetslib/widget/OSIconTextView;

.field public menu:Landroid/view/Menu;

.field public menuItem:Landroid/view/MenuItem;

.field public popupWindow:Lcom/transsion/widgetslib/widget/OSPopupWindow;

.field public stringArray:Ljava/util/ArrayList;

.field public subtitle:Ljava/lang/String;

.field public final subtitleTextView$delegate:Lkotlin/SynchronizedLazyImpl;

.field public textButton:Landroid/widget/TextView;

.field public title:Ljava/lang/String;

.field public final titleTextView$delegate:Lkotlin/SynchronizedLazyImpl;


# direct methods
.method public static $r8$lambda$F59T3qXqZdETDi8DFAVHs5jriAE(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;Landroid/view/MotionEvent;)V
    .locals 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-eqz v2, :cond_1

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p1

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->startPressAnimation(Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;I)V

    goto :goto_3

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-ne v2, v1, :cond_2

    move v2, v1

    goto :goto_1

    :cond_2
    move v2, v0

    :goto_1
    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v2, 0x3

    if-ne p1, v2, :cond_4

    move v0, v1

    :cond_4
    if-eqz v0, :cond_5

    :goto_2
    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->stopPressAnimation(Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;)V

    :cond_5
    :goto_3
    return-void
.end method

.method public static $r8$lambda$HtChb_3REjknAsZPFtrLZWsEG2Q(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;Landroid/view/MotionEvent;)V
    .locals 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-eqz v2, :cond_1

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->startPressAnimation(Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;I)V

    goto :goto_2

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-ne v2, v1, :cond_2

    move v2, v1

    goto :goto_1

    :cond_2
    move v2, v0

    :goto_1
    if-nez v2, :cond_4

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v2, 0x3

    if-ne p1, v2, :cond_3

    move v0, v1

    :cond_3
    if-eqz v0, :cond_5

    :cond_4
    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->stopPressAnimation(Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;)V

    :cond_5
    :goto_2
    return-void
.end method

.method public static $r8$lambda$QJk5FJKl0AhEIlGD2VY3KsaCF6s(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-eqz v2, :cond_1

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p2

    check-cast p1, Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    invoke-virtual {p0, p2, p1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->startPressAnimation(Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;I)V

    goto :goto_3

    :cond_1
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_2

    move p1, v1

    goto :goto_1

    :cond_2
    move p1, v0

    :goto_1
    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    if-eqz p2, :cond_4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x3

    if-ne p1, p2, :cond_4

    move v0, v1

    :cond_4
    if-eqz v0, :cond_5

    :goto_2
    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->stopPressAnimation(Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;)V

    :cond_5
    :goto_3
    return-void
.end method

.method public static $r8$lambda$e2IePjPXolExTAomr3llFNN6bDY(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;)V
    .locals 23

    move-object/from16 v0, p0

    const-string v1, "this$0"

    invoke-static {v0, v1}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->updateMenuList()V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMPopMenuButton()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    iget-object v2, v0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->stringArray:Ljava/util/ArrayList;

    const/4 v3, 0x0

    if-eqz v2, :cond_9

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->dismissPopupWindow()V

    iget-object v5, v0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mPopupList:Landroid/widget/ListView;

    if-nez v5, :cond_0

    const v5, 0x7f0c007c

    invoke-static {v1, v5, v3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v5

    const-string v6, "null cannot be cast to non-null type android.widget.ListView"

    invoke-static {v5, v6}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Landroid/widget/ListView;

    iput-object v5, v0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mPopupList:Landroid/widget/ListView;

    :cond_0
    invoke-static {v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    new-instance v5, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v5, v1, v2}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    const/4 v2, -0x1

    invoke-virtual {v5, v2}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->setSelected(I)V

    iget-object v2, v0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mPopupList:Landroid/widget/ListView;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v2, v5}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    :goto_0
    new-instance v2, Lcom/transsion/widgetslib/widget/OSPopupWindow;

    invoke-direct {v2, v1}, Lcom/transsion/widgetslib/widget/OSPopupWindow;-><init>(Landroid/content/Context;)V

    iget-object v6, v0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mPopupList:Landroid/widget/ListView;

    invoke-virtual {v2, v6}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->setContentView(Landroid/view/View;)V

    sget-object v6, Lcom/transsion/widgetslib/util/Utils;->mOsType:[Ljava/lang/String;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f0702cd

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f070344

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    add-int/2addr v8, v6

    mul-int/lit8 v8, v8, 0x2

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v9, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {v1}, Lcom/transsion/widgetslib/util/Utils;->isRefsPadValue(Landroid/content/Context;)Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-static {v1}, Lcom/transsion/widgetslib/util/Utils;->isScreenLandscape(Landroid/content/Context;)Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-static {v1}, Lcom/transsion/widgetslib/util/Utils;->getRealScreenHeight(Landroid/content/Context;)I

    move-result v9

    :cond_2
    const v10, 0x7f0702d5

    invoke-static {v1, v10}, Lcom/transsion/widgetslib/util/Utils;->getFloatValue(Landroid/content/Context;I)F

    move-result v10

    int-to-float v11, v9

    mul-float/2addr v10, v11

    float-to-int v10, v10

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v12, 0x7f0702d6

    invoke-virtual {v1, v12}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, " maxAllowedWidth = "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, ", minAllowedWidth = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, ", widthPixels = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "widgetslib.Utils"

    invoke-static {v13, v12}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v12, 0x1

    if-lt v10, v9, :cond_3

    const/high16 v9, 0x41800000    # 16.0f

    invoke-static {v12, v9, v6}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v6

    sub-float/2addr v11, v6

    float-to-int v10, v11

    :cond_3
    invoke-static {v4, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    invoke-static {v4, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    invoke-virtual {v5}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v11

    move-object/from16 v16, v3

    move v12, v4

    move v14, v12

    move v15, v14

    :goto_1
    if-ge v14, v11, :cond_7

    invoke-virtual {v5, v14}, Landroid/widget/BaseAdapter;->getItemViewType(I)I

    move-result v7

    if-eq v7, v12, :cond_4

    move v12, v7

    move-object v7, v3

    goto :goto_2

    :cond_4
    move-object/from16 v7, v16

    :goto_2
    invoke-virtual {v5, v14, v7, v3}, Lcom/transsion/widgetslib/adapter/SelectedArrayAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7, v6, v9}, Landroid/view/View;->measure(II)V

    invoke-virtual {v7}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    if-lt v3, v10, :cond_5

    goto :goto_4

    :cond_5
    if-le v3, v15, :cond_6

    move v15, v3

    :cond_6
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v16, v7

    const/4 v3, 0x0

    const v7, 0x7f0702cd

    goto :goto_1

    :cond_7
    if-gt v15, v1, :cond_8

    goto :goto_3

    :cond_8
    move v1, v15

    :goto_3
    move v10, v1

    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "measureAdapterMaxWidth: width = "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v13, v1}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    add-int/2addr v10, v8

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    new-instance v3, Landroid/graphics/drawable/InsetDrawable;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f0702cd

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    float-to-int v5, v5

    const/16 v20, 0x0

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v6

    float-to-int v6, v6

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f0702cb

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v7

    float-to-int v7, v7

    move-object/from16 v17, v3

    move-object/from16 v18, v1

    move/from16 v19, v5

    move/from16 v21, v6

    move/from16 v22, v7

    invoke-direct/range {v17 .. v22}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    invoke-virtual {v2, v3}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v10}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->setWidth(I)V

    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    iput-object v2, v0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->popupWindow:Lcom/transsion/widgetslib/widget/OSPopupWindow;

    invoke-direct/range {p0 .. p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f07039c

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    float-to-int v3, v3

    neg-int v3, v3

    invoke-virtual {v2, v1, v4, v3}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->showAsDropDown(Landroid/view/View;II)V

    new-instance v1, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda5;

    invoke-direct {v1, v0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda5;-><init>(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;)V

    invoke-direct {v0, v1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->setOnMenuClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void

    :cond_9
    const-string v0, "stringArray"

    invoke-static {v0}, Loneid/c;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method

.method public static synthetic $r8$lambda$xaie15YSvBhXJTJ6xsYnIBrVjkk(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;)V
    .locals 0

    invoke-static {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->setRightTextIcon$lambda$13(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 9

    const-string v0, "context"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v1}, Landroidx/appcompat/widget/Toolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance v2, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;

    invoke-direct {v2, p0, v1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;-><init>(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;I)V

    invoke-static {v2}, Loneid/c;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/SynchronizedLazyImpl;

    move-result-object v2

    iput-object v2, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->leftIcon$delegate:Lkotlin/SynchronizedLazyImpl;

    new-instance v2, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;

    const/4 v3, 0x6

    invoke-direct {v2, p0, v3}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;-><init>(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;I)V

    invoke-static {v2}, Loneid/c;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/SynchronizedLazyImpl;

    move-result-object v2

    iput-object v2, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->titleTextView$delegate:Lkotlin/SynchronizedLazyImpl;

    new-instance v2, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;

    const/4 v4, 0x5

    invoke-direct {v2, p0, v4}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;-><init>(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;I)V

    invoke-static {v2}, Loneid/c;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/SynchronizedLazyImpl;

    move-result-object v2

    iput-object v2, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->subtitleTextView$delegate:Lkotlin/SynchronizedLazyImpl;

    new-instance v2, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;

    const/4 v4, 0x3

    invoke-direct {v2, p0, v4}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;-><init>(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;I)V

    invoke-static {v2}, Loneid/c;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/SynchronizedLazyImpl;

    move-result-object v2

    iput-object v2, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mRightContainer$delegate:Lkotlin/SynchronizedLazyImpl;

    new-instance v2, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;

    const/4 v4, 0x2

    invoke-direct {v2, p0, v4}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;-><init>(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;I)V

    invoke-static {v2}, Loneid/c;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/SynchronizedLazyImpl;

    move-result-object v2

    iput-object v2, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mPopMenuButton$delegate:Lkotlin/SynchronizedLazyImpl;

    new-instance v2, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;

    const/4 v5, 0x1

    invoke-direct {v2, p0, v5}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;-><init>(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;I)V

    invoke-static {v2}, Loneid/c;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/SynchronizedLazyImpl;

    move-result-object v2

    iput-object v2, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mOSMaskConstraintLayout$delegate:Lkotlin/SynchronizedLazyImpl;

    new-instance v2, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;

    const/4 v6, 0x4

    invoke-direct {v2, p0, v6}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;-><init>(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;I)V

    invoke-static {v2}, Loneid/c;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/SynchronizedLazyImpl;

    move-result-object v2

    iput-object v2, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mTextLinearLayout$delegate:Lkotlin/SynchronizedLazyImpl;

    sget-object v2, Lcom/transsion/widgetslib/util/Utils;->mOsType:[Ljava/lang/String;

    const v2, 0x7f060211

    invoke-virtual {p1, v2}, Landroid/content/Context;->getColor(I)I

    move-result v6

    const v7, 0x7f040399

    invoke-static {v7, v6, p1}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->iconColor:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v6, Lcom/transsion/widgetsliquid/R$styleable;->OSLiquidToolBar:[I

    invoke-virtual {p1, p2, v6, v1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    const-string v6, "obtainStyledAttributes(s\u2026efStyleAttr, defStyleRes)"

    invoke-static {p1, v6}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    iput-object v8, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->leftIconRes:Ljava/lang/String;

    invoke-virtual {p1, v4}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->title:Ljava/lang/String;

    invoke-virtual {p1, v5}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->subtitle:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v4, 0x7f0c007f

    invoke-virtual {p1, v4, p0, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    iget-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->leftIconRes:Ljava/lang/String;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v7, v2}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result v2

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object v4

    invoke-virtual {v4}, Lcom/transsion/widgetsliquid/view/OSLiquidButton;->getMIconText()Lcom/transsion/widgetslib/widget/OSIconTextView;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/transsion/widgetsliquid/view/OSLiquidButton;->setIcon(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setVisibility(I)V

    :cond_0
    iget-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->title:Ljava/lang/String;

    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->setTitle(Ljava/lang/CharSequence;)V

    :cond_1
    iget-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->subtitle:Ljava/lang/String;

    if-eqz p1, :cond_2

    invoke-virtual {p0, p1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->setSubtitle(Ljava/lang/CharSequence;)V

    :cond_2
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/transsion/widgetslib/R$styleable;->OSLiquidContainer:[I

    invoke-virtual {p1, p2, v0, v1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-static {p1, v6}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p2, 0x7

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-nez p2, :cond_3

    invoke-virtual {p0, v3}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->setMixLevel(I)V

    :cond_3
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method public static final synthetic access$getSubtitleTextView(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;)Landroid/widget/TextView;
    .locals 0

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getSubtitleTextView()Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getTitleTextView(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;)Landroid/widget/TextView;
    .locals 0

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getTitleTextView()Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method private final getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->leftIcon$delegate:Lkotlin/SynchronizedLazyImpl;

    invoke-virtual {p0}, Lkotlin/SynchronizedLazyImpl;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-leftIcon>(...)"

    invoke-static {p0, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    return-object p0
.end method

.method private final getMOSMaskConstraintLayout()Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mOSMaskConstraintLayout$delegate:Lkotlin/SynchronizedLazyImpl;

    invoke-virtual {p0}, Lkotlin/SynchronizedLazyImpl;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-mOSMaskConstraintLayout>(...)"

    invoke-static {p0, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;

    return-object p0
.end method

.method private final getMPopMenuButton()Lcom/transsion/widgetsliquid/view/OSLiquidButton;
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mPopMenuButton$delegate:Lkotlin/SynchronizedLazyImpl;

    invoke-virtual {p0}, Lkotlin/SynchronizedLazyImpl;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-mPopMenuButton>(...)"

    invoke-static {p0, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    return-object p0
.end method

.method private final getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mRightContainer$delegate:Lkotlin/SynchronizedLazyImpl;

    invoke-virtual {p0}, Lkotlin/SynchronizedLazyImpl;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-mRightContainer>(...)"

    invoke-static {p0, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    return-object p0
.end method

.method private final getMTextLinearLayout()Landroid/widget/LinearLayout;
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mTextLinearLayout$delegate:Lkotlin/SynchronizedLazyImpl;

    invoke-virtual {p0}, Lkotlin/SynchronizedLazyImpl;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-mTextLinearLayout>(...)"

    invoke-static {p0, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private final getSubtitleTextView()Landroid/widget/TextView;
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->subtitleTextView$delegate:Lkotlin/SynchronizedLazyImpl;

    invoke-virtual {p0}, Lkotlin/SynchronizedLazyImpl;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-subtitleTextView>(...)"

    invoke-static {p0, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/widget/TextView;

    return-object p0
.end method

.method private final getTitleTextView()Landroid/widget/TextView;
    .locals 1

    iget-object p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->titleTextView$delegate:Lkotlin/SynchronizedLazyImpl;

    invoke-virtual {p0}, Lkotlin/SynchronizedLazyImpl;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-titleTextView>(...)"

    invoke-static {p0, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/widget/TextView;

    return-object p0
.end method

.method private final setIconTouchAnim(Lcom/transsion/widgetslib/widget/OSIconTextView;)V
    .locals 1

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    new-instance v0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda2;-><init>(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_0
    return-void
.end method

.method private final setOnMenuClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mPopupList:Landroid/widget/ListView;

    if-eqz p0, :cond_0

    invoke-static {p0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    :cond_0
    return-void
.end method

.method private static final setRightTextIcon$lambda$13(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->textButton:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setActualWidth(I)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method


# virtual methods
.method public final createOptionsMenuPopupWindow(Landroid/view/Menu;)V
    .locals 5

    const-string v0, "menu"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/view/Menu;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    const/4 v3, 0x0

    const/16 v4, 0x8

    if-eqz v0, :cond_4

    const-string p1, "OSLiquidToolBar"

    const-string v0, "menu is empty"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->popupWindow:Lcom/transsion/widgetslib/widget/OSPopupWindow;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-ne p1, v1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    if-eqz v1, :cond_3

    iget-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->popupWindow:Lcom/transsion/widgetslib/widget/OSPopupWindow;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->dismiss()V

    :cond_2
    iput-object v3, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->popupWindow:Lcom/transsion/widgetslib/widget/OSPopupWindow;

    :cond_3
    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMPopMenuButton()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p0

    invoke-virtual {p0, v4}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setVisibility(I)V

    return-void

    :cond_4
    iput-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->menu:Landroid/view/Menu;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->stringArray:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->updateMenuList()V

    iget-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->stringArray:Ljava/util/ArrayList;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMPopMenuButton()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p1

    invoke-virtual {p1, v4}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setVisibility(I)V

    goto :goto_2

    :cond_5
    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMPopMenuButton()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setVisibility(I)V

    :goto_2
    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMPopMenuButton()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p1

    new-instance v0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda3;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda3;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_6
    const-string p0, "stringArray"

    invoke-static {p0}, Loneid/c;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    throw v3
.end method

.method public final dismissPopupWindow()V
    .locals 2

    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->updateMenuList()V

    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->popupWindow:Lcom/transsion/widgetslib/widget/OSPopupWindow;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/4 v0, 0x0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->popupWindow:Lcom/transsion/widgetslib/widget/OSPopupWindow;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->dismiss()V

    :cond_1
    iput-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->popupWindow:Lcom/transsion/widgetslib/widget/OSPopupWindow;

    :cond_2
    iput-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mPopupList:Landroid/widget/ListView;

    return-void
.end method

.method public final getCheckBox()Lcom/transsion/widgetslib/view/OSCheckBox;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final getLeftIconView()Lcom/transsion/widgetsliquid/view/OSLiquidButton;
    .locals 0

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p0

    return-object p0
.end method

.method public final getMaskConstraintLayout()Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;
    .locals 0

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMOSMaskConstraintLayout()Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;

    move-result-object p0

    return-object p0
.end method

.method public final getPopMenuButton()Lcom/transsion/widgetsliquid/view/OSLiquidButton;
    .locals 0

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMPopMenuButton()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p0

    return-object p0
.end method

.method public final getRightChildCount()I
    .locals 3

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v2, v0, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    return p0

    :cond_0
    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    sub-int/2addr p0, v1

    return p0
.end method

.method public final getRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;
    .locals 0

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p0

    return-object p0
.end method

.method public final getSubTitleView()Landroid/widget/TextView;
    .locals 0

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getSubtitleTextView()Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method public final getTextLinearLayout()Landroid/widget/LinearLayout;
    .locals 0

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMTextLinearLayout()Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method public final getTitleView()Landroid/widget/TextView;
    .locals 0

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getTitleTextView()Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method public final onDetachedFromWindow()V
    .locals 0

    invoke-super {p0}, Landroidx/appcompat/widget/Toolbar;->onDetachedFromWindow()V

    iget-object p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->currentScaleAnimator:Landroidx/dynamicanimation/animation/SpringAnimation;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/dynamicanimation/animation/SpringAnimation;->cancel()V

    :cond_0
    return-void
.end method

.method public final setBlurNightMode(Z)V
    .locals 1

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setBlurNightMode(Z)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setBlurNightMode(Z)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMPopMenuButton()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setBlurNightMode(Z)V

    return-void
.end method

.method public final setForceBCEffect(Z)V
    .locals 1

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setForceBCEffect(Z)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setForceBCEffect(Z)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMPopMenuButton()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setForceBCEffect(Z)V

    return-void
.end method

.method public final setLeftIcon(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setVisibility(I)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/transsion/widgetsliquid/view/OSLiquidButton;->setIcon(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p1

    invoke-virtual {p1}, Lcom/transsion/widgetsliquid/view/OSLiquidButton;->getMIconText()Lcom/transsion/widgetslib/widget/OSIconTextView;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const v0, 0x7f040424

    const v1, 0x7f06034d

    invoke-static {p0, v0, v1}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method public final setLeftIconFillColor(Ljava/lang/Integer;)V
    .locals 2

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object v0

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setVisibility(I)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setFillBasicColor(I)V

    :cond_0
    return-void
.end method

.method public final setMaskVisibility(I)V
    .locals 0

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMOSMaskConstraintLayout()Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;->setMaskVisibility(I)V

    return-void
.end method

.method public final setMixLevel(I)V
    .locals 1

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setMixLevel(I)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setMixLevel(I)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMPopMenuButton()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setMixLevel(I)V

    return-void
.end method

.method public final setMoreIconClickListener(Landroid/view/View$OnClickListener;)V
    .locals 3

    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mainIcon:Lcom/transsion/widgetslib/widget/OSIconTextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    if-eqz v1, :cond_2

    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mainIcon:Lcom/transsion/widgetslib/widget/OSIconTextView;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    iget-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mainIcon:Lcom/transsion/widgetslib/widget/OSIconTextView;

    invoke-direct {p0, p1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->setIconTouchAnim(Lcom/transsion/widgetslib/widget/OSIconTextView;)V

    :cond_2
    return-void
.end method

.method public final setNightMode(Z)V
    .locals 1

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setNightMode(Z)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setNightMode(Z)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMPopMenuButton()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setNightMode(Z)V

    return-void
.end method

.method public final setOnLeftIconClickListener(Lkotlin/jvm/functions/Function1;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1;",
            ")V"
        }
    .end annotation

    const-string v0, "listener"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getLeftIcon()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p0

    invoke-static {p0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    new-instance v0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda3;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda3;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public final setOnRightIconClickListener(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$OnIconClickListener;)V
    .locals 5

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    instance-of v0, p1, Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    move-object v0, p1

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    :goto_0
    if-ge v1, v2, :cond_3

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->isEnabled()Z

    move-result v4

    if-eqz v4, :cond_0

    new-instance v4, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, p1, v1, v3}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;Landroid/view/View;ILandroid/view/View;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    :goto_1
    if-ge v1, p1, :cond_3

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v1, v0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda1;-><init>(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;ILandroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method public final setOnRightMainIconClickListener(Landroid/view/View$OnClickListener;)V
    .locals 3

    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mainIcon:Lcom/transsion/widgetslib/widget/OSIconTextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    if-eqz v1, :cond_2

    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mainIcon:Lcom/transsion/widgetslib/widget/OSIconTextView;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    iget-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mainIcon:Lcom/transsion/widgetslib/widget/OSIconTextView;

    invoke-direct {p0, p1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->setIconTouchAnim(Lcom/transsion/widgetslib/widget/OSIconTextView;)V

    :cond_2
    return-void
.end method

.method public final setRightIconColor(I)V
    .locals 3

    iput p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->iconColor:I

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_1

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Lcom/transsion/widgetslib/widget/OSIconTextView;

    if-eqz v2, :cond_0

    check-cast v1, Lcom/transsion/widgetslib/widget/OSIconTextView;

    iget v2, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->iconColor:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final setRightIconFillColor(Ljava/lang/Integer;)V
    .locals 2

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setVisibility(I)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setFillBasicColor(I)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setBlendColor(I)V

    :cond_0
    return-void
.end method

.method public final varargs setRightIcons([Ljava/lang/String;)V
    .locals 13

    const-string v0, "icons"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setVisibility(I)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    move v3, v2

    :goto_1
    if-ge v3, v0, :cond_1

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v4

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f07039c

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f07039d

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f070398

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/4 v9, -0x1

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    array-length v7, p1

    move v8, v1

    :goto_2
    if-ge v8, v7, :cond_2

    new-instance v9, Lcom/transsion/widgetslib/widget/OSIconTextView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    const-string v11, "context"

    invoke-static {v10, v11}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v11, 0x0

    const/16 v12, 0xe

    invoke-direct {v9, v10, v11, v12}, Lcom/transsion/widgetslib/widget/OSIconTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v10, 0x11

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v10, 0x4

    invoke-virtual {v9, v10}, Landroid/view/View;->setTextAlignment(I)V

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    iget v10, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->iconColor:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v9, v2}, Landroid/view/View;->setClickable(Z)V

    aget-object v10, p1, v8

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v6, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_2
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    if-le p1, v2, :cond_3

    div-int/lit8 v5, v5, 0x2

    invoke-virtual {v6, v5, v1, v5, v1}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_3

    :cond_3
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v6, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    :goto_3
    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p0

    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method public final setRightMainIcon(Ljava/lang/String;)V
    .locals 4

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setVisibility(I)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Lcom/transsion/widgetslib/widget/OSIconTextView;

    if-eqz v3, :cond_0

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/transsion/widgetslib/widget/OSIconTextView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    const/16 v3, 0xe

    invoke-direct {v0, v1, v2, v3}, Lcom/transsion/widgetslib/widget/OSIconTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f07039c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    iget v1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->iconColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iput-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mainIcon:Lcom/transsion/widgetslib/widget/OSIconTextView;

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p1

    iget-object p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->mainIcon:Lcom/transsion/widgetslib/widget/OSIconTextView;

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method public final setRightTextIcon(Ljava/lang/String;)V
    .locals 8

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    const/16 v2, 0x8

    :goto_0
    invoke-virtual {v0, v2}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setVisibility(I)V

    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f07039c

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const/4 v4, -0x2

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f070399

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setMaxWidth(I)V

    const/16 v3, 0x11

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f07039a

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    invoke-virtual {v0, v5, v1, v6, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v2, 0x7f070179

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object v1, Lcom/transsion/widgetslib/util/Utils;->mOsType:[Ljava/lang/String;

    const v1, 0x7f060273

    invoke-virtual {p1, v1}, Landroid/content/Context;->getColor(I)I

    move-result v1

    const v2, 0x7f0403db

    invoke-static {v2, v1, p1}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    iput-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->textButton:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object p1

    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->textButton:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->textButton:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    new-instance v0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    const/16 v1, 0x10

    invoke-direct {v0, v1, p0}, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method public setSubtitle(Ljava/lang/CharSequence;)V
    .locals 4

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getSubtitleTextView()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getSubtitleTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f040425

    const v3, 0x7f060354

    invoke-static {v1, v2, v3}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getSubtitleTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getSubtitleTextView()Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    move p1, v1

    goto :goto_1

    :cond_1
    :goto_0
    move p1, v2

    :goto_1
    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    const/16 v1, 0x8

    :goto_2
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getTitleTextView()Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    :cond_3
    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 4

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getTitleTextView()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getTitleTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f040424

    const v3, 0x7f06034d

    invoke-static {v1, v2, v3}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(Landroid/content/Context;II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getTitleTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getTitleTextView()Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    move p1, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    const/16 v1, 0x8

    :goto_2
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getTitleTextView()Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070179

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    new-instance v3, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1;

    invoke-direct {v3, p1, v1, p0, v0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1;-><init>(Landroid/widget/TextView;Ljava/lang/String;Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;F)V

    invoke-virtual {v2, v3}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_3
    return-void
.end method

.method public final startPressAnimation(Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;I)V
    .locals 4

    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->currentScaleAnimator:Landroidx/dynamicanimation/animation/SpringAnimation;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->cancel()V

    :cond_0
    new-instance v0, Landroidx/dynamicanimation/animation/SpringAnimation;

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v1

    sget-object v2, Landroidx/dynamicanimation/animation/SpringAnimation;->SCALE_X:Landroidx/dynamicanimation/animation/DynamicAnimation$1;

    invoke-direct {v0, v1, v2}, Landroidx/dynamicanimation/animation/SpringAnimation;-><init>(Ljava/lang/Object;Loneid/a;)V

    new-instance v1, Landroidx/dynamicanimation/animation/SpringForce;

    invoke-direct {v1}, Landroidx/dynamicanimation/animation/SpringForce;-><init>()V

    const/high16 v2, 0x437a0000    # 250.0f

    invoke-virtual {v1, v2}, Landroidx/dynamicanimation/animation/SpringForce;->setStiffness(F)V

    const v2, 0x3f7d70a4    # 0.99f

    invoke-virtual {v1, v2}, Landroidx/dynamicanimation/animation/SpringForce;->setDampingRatio(F)V

    const/4 v2, 0x1

    if-eq p2, v2, :cond_3

    const/4 v2, 0x2

    if-eq p2, v2, :cond_2

    const/4 v2, 0x3

    if-eq p2, v2, :cond_1

    const p2, 0x3f866666    # 1.05f

    goto :goto_0

    :cond_1
    const p2, 0x3f8ccccd    # 1.1f

    goto :goto_0

    :cond_2
    const p2, 0x3f99999a    # 1.2f

    goto :goto_0

    :cond_3
    const/high16 p2, 0x3fa00000    # 1.25f

    :goto_0
    float-to-double v2, p2

    iput-wide v2, v1, Landroidx/dynamicanimation/animation/SpringForce;->mFinalPosition:D

    iput-object v1, v0, Landroidx/dynamicanimation/animation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    new-instance p2, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda4;

    const/4 v1, 0x0

    invoke-direct {p2, p1, v1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda4;-><init>(Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;I)V

    invoke-virtual {v0, p2}, Landroidx/dynamicanimation/animation/SpringAnimation;->addUpdateListener(Landroidx/dynamicanimation/animation/DynamicAnimation$OnAnimationUpdateListener;)V

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->start()V

    iput-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->currentScaleAnimator:Landroidx/dynamicanimation/animation/SpringAnimation;

    return-void
.end method

.method public final stopPressAnimation(Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;)V
    .locals 4

    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->currentScaleAnimator:Landroidx/dynamicanimation/animation/SpringAnimation;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->cancel()V

    :cond_0
    new-instance v0, Landroidx/dynamicanimation/animation/SpringAnimation;

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMRightContainer()Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    move-result-object v1

    sget-object v2, Landroidx/dynamicanimation/animation/SpringAnimation;->SCALE_X:Landroidx/dynamicanimation/animation/DynamicAnimation$1;

    invoke-direct {v0, v1, v2}, Landroidx/dynamicanimation/animation/SpringAnimation;-><init>(Ljava/lang/Object;Loneid/a;)V

    new-instance v1, Landroidx/dynamicanimation/animation/SpringForce;

    invoke-direct {v1}, Landroidx/dynamicanimation/animation/SpringForce;-><init>()V

    const/high16 v2, 0x437a0000    # 250.0f

    invoke-virtual {v1, v2}, Landroidx/dynamicanimation/animation/SpringForce;->setStiffness(F)V

    const v2, 0x3ecccccd    # 0.4f

    invoke-virtual {v1, v2}, Landroidx/dynamicanimation/animation/SpringForce;->setDampingRatio(F)V

    const/high16 v2, 0x3f800000    # 1.0f

    float-to-double v2, v2

    iput-wide v2, v1, Landroidx/dynamicanimation/animation/SpringForce;->mFinalPosition:D

    iput-object v1, v0, Landroidx/dynamicanimation/animation/SpringAnimation;->mSpring:Landroidx/dynamicanimation/animation/SpringForce;

    new-instance v1, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda4;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda4;-><init>(Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;I)V

    invoke-virtual {v0, v1}, Landroidx/dynamicanimation/animation/SpringAnimation;->addUpdateListener(Landroidx/dynamicanimation/animation/DynamicAnimation$OnAnimationUpdateListener;)V

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/SpringAnimation;->start()V

    iput-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->currentScaleAnimator:Landroidx/dynamicanimation/animation/SpringAnimation;

    return-void
.end method

.method public final updateMenuList()V
    .locals 7

    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->stringArray:Ljava/util/ArrayList;

    const/4 v1, 0x0

    const-string v2, "stringArray"

    if-eqz v0, :cond_7

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->stringArray:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    goto :goto_0

    :cond_0
    invoke-static {v2}, Loneid/c;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->menu:Landroid/view/Menu;

    const/4 v3, 0x0

    if-eqz v0, :cond_4

    invoke-interface {v0}, Landroid/view/Menu;->size()I

    move-result v0

    move v4, v3

    :goto_1
    if-ge v4, v0, :cond_4

    iget-object v5, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->menu:Landroid/view/Menu;

    invoke-static {v5}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v5, v4}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v5

    iput-object v5, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->menuItem:Landroid/view/MenuItem;

    if-eqz v5, :cond_3

    invoke-interface {v5}, Landroid/view/MenuItem;->isVisible()Z

    move-result v5

    if-eqz v5, :cond_3

    iget-object v5, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->stringArray:Ljava/util/ArrayList;

    if-eqz v5, :cond_2

    iget-object v6, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->menu:Landroid/view/Menu;

    invoke-static {v6}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v6, v4}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v6

    invoke-interface {v6}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    invoke-static {v2}, Loneid/c;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    throw v1

    :cond_3
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->stringArray:Ljava/util/ArrayList;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    invoke-direct {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->getMPopMenuButton()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p0

    if-eqz v0, :cond_5

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setVisibility(I)V

    goto :goto_3

    :cond_5
    invoke-virtual {p0, v3}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;->setVisibility(I)V

    :goto_3
    return-void

    :cond_6
    invoke-static {v2}, Loneid/c;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    throw v1

    :cond_7
    invoke-static {v2}, Loneid/c;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    throw v1
.end method
