.class public Lcom/transsion/dualapp/ui/main/SettingsFragment;
.super Landroidx/fragment/app/Fragment;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/transsion/dualapp/ui/main/SettingsFragment$MyLinearLayoutManager;
    }
.end annotation


# static fields
.field public static final SERVICE_INTENT:Landroid/content/Intent;

.field public static clickTime:J

.field public static lastClickTime:J


# instance fields
.field public mContent:Lcom/transsion/widgetslib/view/damping/OSDampingLayout;

.field public mDualAppItemAdapter:Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;

.field public mEmptyImageView:Lcom/airbnb/lottie/LottieAnimationView;

.field public mEmptyView:Landroid/view/View;

.field public mFullDialog:Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

.field public mHasReportedExposure:Z

.field public mLoading:Landroid/view/View;

.field public mLoadingStub:Landroid/view/ViewStub;

.field public mLottieAnimalLayout:Landroid/widget/FrameLayout;

.field public mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

.field public mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

.field public mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field public mUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

.field public viewModel:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;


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

    sput-object v0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->SERVICE_INTENT:Landroid/content/Intent;

    const-wide/16 v0, 0xc8

    sput-wide v0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->clickTime:J

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mHasReportedExposure:Z

    return-void
.end method

.method public static cleanFpStartData()V
    .locals 7

    sget-boolean v0, Lcom/transsion/dualapp/Constants;->IS_FPSTART_SUPPORT:Z

    if-eqz v0, :cond_1

    new-instance v0, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;

    invoke-direct {v0}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;-><init>()V

    invoke-virtual {v0}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;->getEnrolledFingerprints()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;

    iget v3, v3, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;->mBiometricId:I

    sget-object v4, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33161:Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;

    move-result-object v5

    invoke-interface {v5, v3}, Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;->getAppPackagename(I)Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;

    move-result-object v5

    invoke-interface {v5, v3}, Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;->getAppUserId(I)I

    move-result v5

    const/16 v6, 0x3e7

    if-ne v5, v6, :cond_0

    invoke-virtual {v0, v4}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;

    move-result-object v4

    invoke-interface {v4, v3}, Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;->setAppAndUserIdForBiometrics(I)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public final haveAppInDualApp()Z
    .locals 6

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->getSupportApps()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    const-string v3, "dual_app"

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Loneid/a;->getBoolean(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v2

    :cond_1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getDualMaybeSupportListBlocking()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Loneid/a;->getBoolean(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public final onActivityCreated()V
    .locals 5

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/Fragment;->mCalled:Z

    new-instance v1, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;

    invoke-direct {v1, p0}, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;-><init>(Lcom/transsion/dualapp/ui/main/SettingsFragment;)V

    iput-object v1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mDualAppItemAdapter:Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;

    iget-object v2, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    new-instance v1, Landroidx/core/view/MenuHostHelper;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/core/view/MenuHostHelper;-><init>(Landroidx/lifecycle/ViewModelStoreOwner;)V

    const-class v2, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    invoke-virtual {v1, v2}, Landroidx/core/view/MenuHostHelper;->get(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;

    move-result-object v1

    check-cast v1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    iput-object v1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->viewModel:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    iget-object v1, v1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mInstalledApps:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Landroidx/fragment/app/FragmentViewLifecycleOwner;

    move-result-object v2

    new-instance v3, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda0;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/ui/main/SettingsFragment;I)V

    invoke-virtual {v1, v2, v3}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    iget-object v1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->viewModel:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    iget-object v1, v1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mProvisioningLiveData:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Landroidx/fragment/app/FragmentViewLifecycleOwner;

    move-result-object v2

    new-instance v3, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v0}, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/ui/main/SettingsFragment;I)V

    invoke-virtual {v1, v2, v3}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->viewModel:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    iget-object v0, v0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mUserLiveData:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Landroidx/fragment/app/FragmentViewLifecycleOwner;

    move-result-object v1

    new-instance v2, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda0;

    const/4 v3, 0x2

    invoke-direct {v2, p0, v3}, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/ui/main/SettingsFragment;I)V

    invoke-virtual {v0, v1, v2}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->viewModel:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    iget-object v0, v0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mDualAppInstallLiveData:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Landroidx/fragment/app/FragmentViewLifecycleOwner;

    move-result-object v1

    new-instance v2, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda0;

    const/4 v3, 0x3

    invoke-direct {v2, p0, v3}, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/ui/main/SettingsFragment;I)V

    invoke-virtual {v0, v1, v2}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->viewModel:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    iget-object v0, v0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mProfileMistakeLiveData:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstallAppsLiveData;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Landroidx/fragment/app/FragmentViewLifecycleOwner;

    move-result-object v1

    new-instance v2, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda0;

    const/4 v3, 0x4

    invoke-direct {v2, p0, v3}, Lcom/transsion/dualapp/ui/main/SettingsFragment$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/ui/main/SettingsFragment;I)V

    invoke-virtual {v0, v1, v2}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->setCustomDensity(Landroid/content/Context;Landroid/app/Application;)V

    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public final onCreateOptionsMenu(Landroid/view/Menu;)V
    .locals 3

    const v0, 0x7f110030

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-interface {p1, v1, v2, v1, v0}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    invoke-virtual {p0, p1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->createOptionsMenuPopupWindow(Landroid/view/Menu;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    const p0, 0x7f0c00be

    const/4 v0, 0x0

    invoke-virtual {p1, p0, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final onDestroy()V
    .locals 3

    const-string v0, "SettingsFragment"

    const-string v1, " onDestroy..."

    invoke-static {v0, v1}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mLoading:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    :cond_0
    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mEmptyImageView:Lcom/airbnb/lottie/LottieAnimationView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->cancelAnimation()V

    :cond_1
    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mContent:Lcom/transsion/widgetslib/view/damping/OSDampingLayout;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    :cond_2
    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mDualAppItemAdapter:Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v2, v0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;->mHandler:Landroid/os/Handler;

    if-eqz v2, :cond_3

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_3
    iget-object v2, v0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;->mDualApps:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iput-object v1, v0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;->context:Landroid/content/Context;

    iput-object v1, v0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;->fragment:Lcom/transsion/dualapp/ui/main/SettingsFragment;

    :cond_4
    iput-object v1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    iput-object v1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    iput-object v1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mLottieAnimalLayout:Landroid/widget/FrameLayout;

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/Fragment;->mCalled:Z

    return-void
.end method

.method public final onDestroyView()V
    .locals 5

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/Fragment;->mCalled:Z

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->viewModel:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;->mInstalledAppSet:Ljava/util/Set;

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
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mHasReportedExposure:Z

    return-void
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 6

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v2, "provisioning"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const p1, 0x7f1102b7

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v2, "profile_user_id"

    const/4 v3, -0x1

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v3, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const p1, 0x7f110038

    :goto_0
    invoke-static {p1, p0}, Loneid/a;->makeText(ILandroid/content/Context;)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    :cond_1
    invoke-static {}, Landroid/app/ActivityManager;->isUserAMonkey()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/transsion/dualapp/ui/main/SettingsFragment;->lastClickTime:J

    sget-wide v2, Lcom/transsion/dualapp/ui/main/SettingsFragment;->clickTime:J

    const-wide/16 v4, 0x2

    mul-long/2addr v2, v4

    sput-wide v2, Lcom/transsion/dualapp/ui/main/SettingsFragment;->clickTime:J

    const-string p1, "DELETE_DUAL_APP_PROFILE"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, p1, v2, v0}, Lcom/transsion/dualapp/ui/main/SettingsFragment;->showFullDialog(ILjava/lang/String;Ljava/lang/String;Z)Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    goto :goto_1

    :cond_2
    const-string p0, "SettingsFragment"

    const-string p1, "can not delete dual profile in monkey."

    invoke-static {p0, p1}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return v1

    :cond_3
    return v0
.end method

.method public final onPause()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/Fragment;->mCalled:Z

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    if-eqz p0, :cond_0

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->setMaskVisibility(I)V

    :cond_0
    return-void
.end method

.method public final onResume()V
    .locals 6

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/Fragment;->mCalled:Z

    iget-boolean v1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mHasReportedExposure:Z

    if-nez v1, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/transsion/dualapp/utils/Athena;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/Athena;

    move-result-object v1

    iget-boolean v1, v1, Lcom/transsion/dualapp/utils/Athena;->mIsUserExperienceOn:Z

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "os_v"

    invoke-static {}, Lcom/transsion/dualapp/utils/Athena;->getOsVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/transsion/athena/data/TrackData;

    invoke-direct {v2}, Lcom/transsion/athena/data/TrackData;-><init>()V

    const/4 v3, 0x0

    const-string v4, "eparam"

    invoke-virtual {v2, v4, v3, v1}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;ILandroid/os/Bundle;)V

    const-wide v3, 0xc75d12b904L

    invoke-static {v3, v4}, Lcom/transsion/ga/AthenaAnalytics;->getInstance(J)Lcom/transsion/ga/AthenaAnalytics;

    move-result-object v1

    const-string v5, "app_clone_homepage_view"

    invoke-virtual {v1, v5, v2, v3, v4}, Lcom/transsion/ga/AthenaAnalytics;->track(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V

    :goto_0
    iput-boolean v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mHasReportedExposure:Z

    const-string p0, "SettingsFragment"

    const-string v0, "DualApp home page exposure reported"

    invoke-static {p0, v0}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final onViewCreated(Landroid/view/View;)V
    .locals 3

    const v0, 0x7f090143

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const v0, 0x7f0900d5

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mEmptyView:Landroid/view/View;

    const v0, 0x7f0900d3

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/airbnb/lottie/LottieAnimationView;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mEmptyImageView:Lcom/airbnb/lottie/LottieAnimationView;

    const v0, 0x7f090151

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mLottieAnimalLayout:Landroid/widget/FrameLayout;

    const v0, 0x7f09014e

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mLoadingStub:Landroid/view/ViewStub;

    new-instance v0, Lcom/transsion/hubsdk/api/os/TranUserManager;

    invoke-direct {v0}, Lcom/transsion/hubsdk/api/os/TranUserManager;-><init>()V

    iput-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

    new-instance v0, Lcom/transsion/dualapp/ui/main/SettingsFragment$MyLinearLayoutManager;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    invoke-direct {v0}, Lcom/transsion/dualapp/ui/main/SettingsFragment$MyLinearLayoutManager;-><init>()V

    iget-object v1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    const v0, 0x7f090098

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/transsion/widgetslib/view/damping/OSDampingLayout;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mContent:Lcom/transsion/widgetslib/view/damping/OSDampingLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/transsion/widgetslib/view/OverBoundNestedScrollView;->setUpOverScroll()Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;

    :cond_0
    const v0, 0x7f090142

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    const v0, 0x7f090155

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    iput-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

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

    const/4 v1, 0x4

    invoke-direct {v0, v1, p0}, Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    iput-object v0, p1, Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl;->mInsetsChangedListener:Lcom/transsion/dualapp/BaseUtils$OnApplyWindowInsetsListenerImpl$OnInsetsChangedListener;

    iget-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    new-instance v0, Lcom/transsion/dualapp/ui/main/SettingsFragment$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/transsion/dualapp/ui/main/SettingsFragment$1;-><init>(Landroid/content/ComponentCallbacks;I)V

    invoke-virtual {p1, v0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->setOnLeftIconClickListener(Lkotlin/jvm/functions/Function1;)V

    iget-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    if-eqz p1, :cond_1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->setMaskVisibility(I)V

    :cond_1
    iget-boolean p1, p0, Landroidx/fragment/app/Fragment;->mHasMenu:Z

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    iput-boolean v0, p0, Landroidx/fragment/app/Fragment;->mHasMenu:Z

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Landroidx/fragment/app/Fragment;->mHidden:Z

    if-nez p1, :cond_2

    iget-object p0, p0, Landroidx/fragment/app/Fragment;->mHost:Landroidx/fragment/app/FragmentActivity$HostCallbacks;

    iget-object p0, p0, Landroidx/fragment/app/FragmentActivity$HostCallbacks;->this$0:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->invalidateOptionsMenu()V

    :cond_2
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
