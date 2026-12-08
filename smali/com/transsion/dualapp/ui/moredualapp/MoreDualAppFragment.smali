.class public Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;
.super Landroidx/fragment/app/Fragment;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$MyLinearLayoutManager;
    }
.end annotation


# static fields
.field public static final SERVICE_INTENT:Landroid/content/Intent;

.field public static clickTime:J

.field public static lastClickTime:J

.field public static mRVIsCanScroll:Z


# instance fields
.field public mContent:Lcom/transsion/widgetslib/view/damping/OSDampingLayout;

.field public mDualAppItemAdapter:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;

.field public mEmptyImageView:Lcom/airbnb/lottie/LottieAnimationView;

.field public mEmptyView:Landroid/view/View;

.field public mFullDialog:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

.field public mLoading:Landroid/view/View;

.field public mLoadingStub:Landroid/view/ViewStub;

.field public mLottieAnimalLayout:Landroid/widget/FrameLayout;

.field public mMoreAppHintTx:Landroid/widget/TextView;

.field public mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

.field public mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

.field public mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field public mUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

.field public viewModel:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lcom/transsion/dualapp/service/ProvisioningService;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.transsion.dualapp"

    invoke-direct {v1, v3, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    sput-object v0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->SERVICE_INTENT:Landroid/content/Intent;

    const-wide/16 v0, 0xc8

    sput-wide v0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->clickTime:J

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public final onActivityCreated()V
    .locals 5

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/Fragment;->mCalled:Z

    new-instance v1, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;

    invoke-direct {v1, p0}, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;-><init>(Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;)V

    iput-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mDualAppItemAdapter:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;

    iget-object v2, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    new-instance v1, Landroidx/core/view/MenuHostHelper;

    invoke-direct {v1, p0}, Landroidx/core/view/MenuHostHelper;-><init>(Landroidx/lifecycle/ViewModelStoreOwner;)V

    const-class v2, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;

    invoke-virtual {v1, v2}, Landroidx/core/view/MenuHostHelper;->get(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;

    move-result-object v1

    check-cast v1, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;

    iput-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->viewModel:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;

    iget-object v1, v1, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;->mInstalledApps:Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Landroidx/fragment/app/FragmentViewLifecycleOwner;

    move-result-object v2

    new-instance v3, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$$ExternalSyntheticLambda0;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;I)V

    invoke-virtual {v1, v2, v3}, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    sget-object v1, Lcom/transsion/dualapp/utils/LiveDataBus$SingletonHolder;->DEFAULT_BUS:Landroidx/lifecycle/MethodCallsLogger;

    const-string v2, "CTREATE_PROFILE_EVENT"

    invoke-virtual {v1, v2}, Landroidx/lifecycle/MethodCallsLogger;->with(Ljava/lang/String;)Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Landroidx/fragment/app/FragmentViewLifecycleOwner;

    move-result-object v3

    new-instance v4, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v0}, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;I)V

    invoke-virtual {v2, v3, v4}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    const-string v0, "DUAL_APP_EVENT"

    invoke-virtual {v1, v0}, Landroidx/lifecycle/MethodCallsLogger;->with(Ljava/lang/String;)Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Landroidx/fragment/app/FragmentViewLifecycleOwner;

    move-result-object v2

    new-instance v3, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$$ExternalSyntheticLambda0;

    const/4 v4, 0x2

    invoke-direct {v3, p0, v4}, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;I)V

    invoke-virtual {v0, v2, v3}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    const-string v0, "MISTAKE_MANAGER_EVENT"

    invoke-virtual {v1, v0}, Landroidx/lifecycle/MethodCallsLogger;->with(Ljava/lang/String;)Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Landroidx/fragment/app/FragmentViewLifecycleOwner;

    move-result-object v1

    new-instance v2, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$$ExternalSyntheticLambda0;

    const/4 v3, 0x3

    invoke-direct {v2, p0, v3}, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;I)V

    invoke-virtual {v0, v1, v2}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method

.method public final onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    const-string p0, "MoreDualAppFragment"

    const-string v0, " MoreDualAppFragment..............."

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const p0, 0x7f0c003c

    const/4 v0, 0x0

    invoke-virtual {p1, p0, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final onDestroy()V
    .locals 3

    const-string v0, "MoreDualAppFragment"

    const-string v1, " onDestroy..."

    invoke-static {v0, v1}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mLoading:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    :cond_0
    iget-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mEmptyImageView:Lcom/airbnb/lottie/LottieAnimationView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->cancelAnimation()V

    :cond_1
    iget-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mContent:Lcom/transsion/widgetslib/view/damping/OSDampingLayout;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    :cond_2
    iget-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mDualAppItemAdapter:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v2, v0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mHandler:Landroid/os/Handler;

    if-eqz v2, :cond_3

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_3
    iget-object v2, v0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mDualApps:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iput-object v1, v0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->context:Landroid/content/Context;

    iput-object v1, v0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->fragment:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;

    :cond_4
    iput-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mLoading:Landroid/view/View;

    iput-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iput-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mEmptyView:Landroid/view/View;

    iput-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mLottieAnimalLayout:Landroid/widget/FrameLayout;

    iput-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mLoadingStub:Landroid/view/ViewStub;

    iput-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mContent:Lcom/transsion/widgetslib/view/damping/OSDampingLayout;

    iput-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    iput-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/Fragment;->mCalled:Z

    return-void
.end method

.method public final onDestroyView()V
    .locals 5

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/Fragment;->mCalled:Z

    iget-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->viewModel:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppViewModel;->mInstalledAppTreeSet:Ljava/util/Set;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "dual_app"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;->mPackageName:Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Loneid/a;->getBoolean(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/transsion/dualapp/utils/Athena;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/Athena;

    move-result-object v3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v1, v1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;->mPackageName:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4, v1, v2}, Lcom/transsion/dualapp/utils/Athena;->trackDualAppStatus(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final onPause()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/Fragment;->mCalled:Z

    iget-object p0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    if-eqz p0, :cond_0

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->setMaskVisibility(I)V

    :cond_0
    return-void
.end method

.method public final onViewCreated(Landroid/view/View;)V
    .locals 3

    const v0, 0x7f090143

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const v0, 0x7f0900d5

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mEmptyView:Landroid/view/View;

    const v0, 0x7f0900d3

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/airbnb/lottie/LottieAnimationView;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mEmptyImageView:Lcom/airbnb/lottie/LottieAnimationView;

    const v0, 0x7f090151

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mLottieAnimalLayout:Landroid/widget/FrameLayout;

    const v0, 0x7f09014e

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mLoadingStub:Landroid/view/ViewStub;

    const v0, 0x7f09016f

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mMoreAppHintTx:Landroid/widget/TextView;

    new-instance v0, Lcom/transsion/hubsdk/api/os/TranUserManager;

    invoke-direct {v0}, Lcom/transsion/hubsdk/api/os/TranUserManager;-><init>()V

    iput-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

    new-instance v0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$MyLinearLayoutManager;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    invoke-direct {v0}, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$MyLinearLayoutManager;-><init>()V

    iget-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    const v0, 0x7f090098

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/transsion/widgetslib/view/damping/OSDampingLayout;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mContent:Lcom/transsion/widgetslib/view/damping/OSDampingLayout;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    sput-boolean v1, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mRVIsCanScroll:Z

    invoke-virtual {v0}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->setUpOverScroll()Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mRVIsCanScroll:Z

    iget-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v0}, Lcom/transsion/effectengine/bounceeffect/OverScrollDecorHelper;->setUpOverScroll(Landroidx/recyclerview/widget/RecyclerView;)Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;

    :goto_0
    const v0, 0x7f090142

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    const v0, 0x7f090155

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    const v0, 0x7f090241

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {p1}, Loneid/a;->setupEdgeToEdge(Ljava/lang/ref/WeakReference;)Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;

    move-result-object p1

    new-instance v0, Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;

    const/4 v1, 0x5

    invoke-direct {v0, v1, p0}, Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    iput-object v0, p1, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->mInsetsChangedListener:Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl$OnInsetsChangedListener;

    iget-object p1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    new-instance v0, Lcom/transsion/dualapp/ui/main/SettingsFragment$1;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lcom/transsion/dualapp/ui/main/SettingsFragment$1;-><init>(Landroid/content/ComponentCallbacks;I)V

    invoke-virtual {p1, v0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->setOnLeftIconClickListener(Lkotlin/jvm/functions/Function1;)V

    iget-object p0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    if-eqz p0, :cond_1

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->setMaskVisibility(I)V

    :cond_1
    return-void
.end method

.method public final showFullDialog(ILjava/lang/String;Ljava/lang/String;Z)Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;
    .locals 2

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "DUAL_APP_TYPE"

    invoke-virtual {v0, v1, p2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "PROFILE_USER_ID"

    invoke-virtual {v0, p2, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "PACKAGE_NAME"

    invoke-virtual {v0, p1, p3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "PROVISIONING"

    invoke-virtual {v0, p1, p4}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    new-instance p1, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    invoke-direct {p1}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p1, p0, v0}, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->showFullDialog(Landroid/content/Context;Landroid/os/Bundle;)V

    return-object p1
.end method
