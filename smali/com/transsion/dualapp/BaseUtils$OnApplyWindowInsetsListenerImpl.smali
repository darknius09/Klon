.class public final Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/core/view/OnApplyWindowInsetsListener;


# instance fields
.field public final activityWeakReference:Ljava/lang/ref/WeakReference;

.field public isGestureNavigationMode:Z

.field public final mAdapterBottomOffsetDp:I

.field public final mAdapterViewGroup:Landroid/view/ViewGroup;

.field public mInsetsChangedListener:Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl$OnInsetsChangedListener;

.field public final mIsShowStatusBar:Z

.field public mNavigationBarColor:I

.field public mNavigationBarHeight:I


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->activityWeakReference:Ljava/lang/ref/WeakReference;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->mAdapterViewGroup:Landroid/view/ViewGroup;

    const/16 p1, 0x1e

    iput p1, p0, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->mAdapterBottomOffsetDp:I

    iput-boolean p2, p0, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->mIsShowStatusBar:Z

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 10

    iget-object v0, p0, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->activityWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    sget-object p0, Landroidx/core/view/WindowInsetsCompat;->CONSUMED:Landroidx/core/view/WindowInsetsCompat;

    return-object p0

    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "navigation_mode"

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-ne v3, v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v4

    :goto_0
    iput-boolean v1, p0, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->isGestureNavigationMode:Z

    if-eqz v1, :cond_2

    invoke-virtual {v2}, Landroid/view/Window;->getNavigationBarColor()I

    move-result v1

    iput v1, p0, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->mNavigationBarColor:I

    invoke-virtual {v2, v4}, Landroid/view/Window;->setNavigationBarColor(I)V

    goto :goto_1

    :cond_2
    iget v1, p0, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->mNavigationBarColor:I

    if-eqz v1, :cond_3

    invoke-virtual {v2, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    :cond_3
    :goto_1
    iget-object v1, p2, Landroidx/core/view/WindowInsetsCompat;->mImpl:Landroidx/core/view/WindowInsetsCompat$Impl;

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Landroidx/core/view/WindowInsetsCompat$Impl;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object v1

    iget v2, v1, Landroidx/core/graphics/Insets;->bottom:I

    if-nez v2, :cond_4

    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    :cond_4
    iget-object v3, p0, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->mInsetsChangedListener:Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl$OnInsetsChangedListener;

    iget v5, v1, Landroidx/core/graphics/Insets;->top:I

    if-eqz v3, :cond_9

    check-cast v3, Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;

    iget v6, v3, Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;->$r8$classId:I

    const-string v7, "onInsetsChanged: mOSLiquidToolBar is null"

    const-string v8, "onInsetsChanged: mOSMaskFrameLayout is null"

    const-string v9, "onInsetsChanged: Top Insets: "

    iget-object v3, v3, Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    packed-switch v6, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    check-cast v3, Lcom/transsion/dualapp/ui/main/SettingsFragment;

    sget-object v6, Lcom/transsion/dualapp/ui/main/SettingsFragment;->SERVICE_INTENT:Landroid/content/Intent;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v9, "SettingsFragment"

    invoke-static {v9, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v6, v3, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    if-nez v6, :cond_5

    move-object v7, v8

    goto :goto_2

    :cond_5
    iget-object v6, v3, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    if-nez v6, :cond_6

    :goto_2
    invoke-static {v9, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    :cond_6
    invoke-virtual {v6, v4, v5, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    iget-object v6, v3, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    new-instance v7, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    const/16 v8, 0xa

    invoke-direct {v7, v8, v3}, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v6, v7}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_5

    :goto_3
    check-cast v3, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;

    sget-object v6, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->SERVICE_INTENT:Landroid/content/Intent;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v9, "MoreDualAppFragment"

    invoke-static {v9, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v6, v3, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    if-nez v6, :cond_7

    move-object v7, v8

    goto :goto_4

    :cond_7
    iget-object v6, v3, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    if-nez v6, :cond_8

    :goto_4
    invoke-static {v9, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    :cond_8
    invoke-virtual {v6, v4, v5, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    iget-object v6, v3, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    new-instance v7, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    const/16 v8, 0xb

    invoke-direct {v7, v8, v3}, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v6, v7}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_9
    :goto_5
    iget-boolean v3, p0, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->isGestureNavigationMode:Z

    if-eqz v3, :cond_a

    move v2, v4

    :cond_a
    if-nez v3, :cond_b

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v6, 0x7f050005

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-eqz v3, :cond_b

    move v2, v4

    :cond_b
    iget-boolean v3, p0, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->mIsShowStatusBar:Z

    if-eqz v3, :cond_c

    move v5, v4

    :cond_c
    iget v3, v1, Landroidx/core/graphics/Insets;->right:I

    iget v6, v1, Landroidx/core/graphics/Insets;->left:I

    invoke-virtual {p1, v6, v5, v3, v2}, Landroid/view/View;->setPadding(IIII)V

    iget p1, v1, Landroidx/core/graphics/Insets;->bottom:I

    iput p1, p0, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->mNavigationBarHeight:I

    iget-object p1, p0, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->mAdapterViewGroup:Landroid/view/ViewGroup;

    if-eqz p1, :cond_e

    invoke-virtual {p1, v4}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    iget v1, p0, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->mAdapterBottomOffsetDp:I

    int-to-float v1, v1

    sget-object v2, Lcom/transsion/dualapp/utils/Utils;->sSupportAppsCache:Ljava/util/TreeSet;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr v1, v0

    float-to-int v0, v1

    iget-boolean v1, p0, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->isGestureNavigationMode:Z

    if-eqz v1, :cond_d

    iget p0, p0, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->mNavigationBarHeight:I

    goto :goto_6

    :cond_d
    move p0, v4

    :goto_6
    add-int/2addr v0, p0

    invoke-virtual {p1, v4, v4, v4, v0}, Landroid/view/View;->setPadding(IIII)V

    :cond_e
    return-object p2

    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method
