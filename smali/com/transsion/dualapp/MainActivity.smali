.class public Lcom/transsion/dualapp/MainActivity;
.super Lcom/transsion/dualapp/BaseActivity;
.source "SourceFile"


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public mViewModel:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/transsion/dualapp/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 5

    invoke-super {p0, p1}, Lcom/transsion/dualapp/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f0c0039

    invoke-virtual {p0, v0}, Lcom/transsion/dualapp/BaseActivity;->setContentView(I)V

    new-instance v0, Landroidx/core/view/MenuHostHelper;

    invoke-direct {v0, p0}, Landroidx/core/view/MenuHostHelper;-><init>(Landroidx/lifecycle/ViewModelStoreOwner;)V

    const-class v1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    invoke-virtual {v0, v1}, Landroidx/core/view/MenuHostHelper;->get(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;

    move-result-object v0

    check-cast v0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    iput-object v0, p0, Lcom/transsion/dualapp/MainActivity;->mViewModel:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    :cond_0
    invoke-static {p0}, Loneid/a;->setupEdgeToEdge(Landroid/app/Activity;)V

    const/4 v0, 0x0

    if-nez p1, :cond_2

    iget-object p1, p0, Landroidx/fragment/app/FragmentActivity;->mFragments:Loneid/i;

    iget-object p1, p1, Loneid/i;->b:Ljava/lang/Object;

    check-cast p1, Landroidx/fragment/app/FragmentActivity$HostCallbacks;

    iget-object p1, p1, Landroidx/fragment/app/FragmentActivity$HostCallbacks;->mFragmentManager:Landroidx/fragment/app/FragmentManagerImpl;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Landroidx/fragment/app/BackStackRecord;

    invoke-direct {v1, p1}, Landroidx/fragment/app/BackStackRecord;-><init>(Landroidx/fragment/app/FragmentManagerImpl;)V

    new-instance p1, Lcom/transsion/dualapp/ui/main/SettingsFragment;

    invoke-direct {p1}, Lcom/transsion/dualapp/ui/main/SettingsFragment;-><init>()V

    const/4 v2, 0x2

    const/4 v3, 0x0

    const v4, 0x7f090097

    invoke-virtual {v1, v4, p1, v3, v2}, Landroidx/fragment/app/BackStackRecord;->doAddOp(ILandroidx/fragment/app/Fragment;Ljava/lang/String;I)V

    iget-boolean p1, v1, Landroidx/fragment/app/BackStackRecord;->mAddToBackStack:Z

    if-nez p1, :cond_1

    iget-object p1, v1, Landroidx/fragment/app/BackStackRecord;->mManager:Landroidx/fragment/app/FragmentManagerImpl;

    invoke-virtual {p1, v1, v0}, Landroidx/fragment/app/FragmentManagerImpl;->execSingleAction(Landroidx/fragment/app/FragmentManager$OpGenerator;Z)V

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This transaction is already being added to the back stack"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_0
    new-instance p1, Lcom/transsion/dualapp/MainActivityObserver;

    invoke-direct {p1, p0}, Lcom/transsion/dualapp/MainActivityObserver;-><init>(Lcom/transsion/dualapp/MainActivity;)V

    iget-object v1, p0, Landroidx/activity/ComponentActivity;->mLifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    invoke-virtual {v1, p1}, Landroidx/lifecycle/LifecycleRegistry;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    const-string p1, "TAG"

    const-string v1, "create profile MainActivity"

    invoke-static {p1, v1}, Loneid/c;->e(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/transsion/dualapp/utils/LiveDataBus$SingletonHolder;->DEFAULT_BUS:Landroidx/lifecycle/MethodCallsLogger;

    const-string v1, "SHOW_DIALOG_EVENT"

    invoke-virtual {p1, v1}, Landroidx/lifecycle/MethodCallsLogger;->with(Ljava/lang/String;)Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    new-instance v1, Lcom/transsion/dualapp/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/transsion/dualapp/MainActivity$$ExternalSyntheticLambda0;-><init>(Landroidx/fragment/app/FragmentActivity;I)V

    invoke-virtual {p1, p0, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-eq v0, v1, :cond_0

    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->onBackPressed()V

    const/4 p0, 0x1

    return p0
.end method

.method public final onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    move-result p0

    return p0
.end method
