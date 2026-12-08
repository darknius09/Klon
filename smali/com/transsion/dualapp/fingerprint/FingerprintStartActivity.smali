.class public Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity;
.super Landroidx/fragment/app/FragmentActivity;
.source "SourceFile"


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public mDivider:Landroid/view/View;

.field public mEmptyView:Landroid/view/View;

.field public mFpHint:Landroid/view/View;

.field public mFpStartAppAdapter:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;

.field public mList:Landroidx/recyclerview/widget/RecyclerView;

.field public mLoading:Landroid/view/View;

.field public mLoadingStub:Landroid/view/ViewStub;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 3

    const v0, 0x7f1203db

    const v1, 0x7f1203d9

    const v2, 0x7f1203ef

    invoke-static {p0, v1, v2, v0}, Lcom/transsion/widgetslib/util/Utils;->setAppTheme(Landroid/content/Context;III)V

    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c001d

    invoke-virtual {p0, p1}, Landroidx/activity/ComponentActivity;->setContentView(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setHomeButtonEnabled(Z)V

    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x10

    if-ne v1, v2, :cond_0

    or-int/lit16 p1, p1, 0x2000

    or-int/2addr p1, v2

    goto :goto_0

    :cond_0
    and-int/lit16 p1, p1, -0x2001

    and-int/lit8 p1, p1, -0x11

    :goto_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    new-instance p1, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;

    invoke-direct {p1, p0}, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;-><init>(Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity;)V

    iput-object p1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity;->mFpStartAppAdapter:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;

    const p1, 0x7f0900c0

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity;->mDivider:Landroid/view/View;

    const p1, 0x7f0900f4

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity;->mFpHint:Landroid/view/View;

    const p1, 0x7f0900d5

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity;->mEmptyView:Landroid/view/View;

    const p1, 0x7f09014e

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewStub;

    iput-object p1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity;->mLoadingStub:Landroid/view/ViewStub;

    const p1, 0x7f090143

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity;->mList:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/transsion/dualapp/ui/main/SettingsFragment$MyLinearLayoutManager;

    invoke-direct {v1}, Lcom/transsion/dualapp/ui/main/SettingsFragment$MyLinearLayoutManager;-><init>()V

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    iget-object p1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity;->mList:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity;->mFpStartAppAdapter:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    new-instance p1, Landroidx/core/view/MenuHostHelper;

    invoke-direct {p1, p0}, Landroidx/core/view/MenuHostHelper;-><init>(Landroidx/lifecycle/ViewModelStoreOwner;)V

    const-class v1, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;

    invoke-virtual {p1, v1}, Landroidx/core/view/MenuHostHelper;->get(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;

    move-result-object p1

    check-cast p1, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;

    iget-object p1, p1, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;->mFingerprintStartState:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerprintStartState;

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
