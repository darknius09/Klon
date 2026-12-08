.class public Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppActivity;
.super Lcom/transsion/dualapp/BaseActivity;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/transsion/dualapp/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 3

    invoke-super {p0, p1}, Lcom/transsion/dualapp/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f0c003b

    invoke-virtual {p0, v0}, Lcom/transsion/dualapp/BaseActivity;->setContentView(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    :cond_0
    invoke-static {p0}, Loneid/a;->setupEdgeToEdge(Landroid/app/Activity;)V

    if-nez p1, :cond_2

    iget-object p0, p0, Landroidx/fragment/app/FragmentActivity;->mFragments:Loneid/i;

    iget-object p0, p0, Loneid/i;->b:Ljava/lang/Object;

    check-cast p0, Landroidx/fragment/app/FragmentActivity$HostCallbacks;

    iget-object p0, p0, Landroidx/fragment/app/FragmentActivity$HostCallbacks;->mFragmentManager:Landroidx/fragment/app/FragmentManagerImpl;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Landroidx/fragment/app/BackStackRecord;

    invoke-direct {p1, p0}, Landroidx/fragment/app/BackStackRecord;-><init>(Landroidx/fragment/app/FragmentManagerImpl;)V

    new-instance p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;

    invoke-direct {p0}, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;-><init>()V

    const/4 v0, 0x2

    const/4 v1, 0x0

    const v2, 0x7f090170

    invoke-virtual {p1, v2, p0, v1, v0}, Landroidx/fragment/app/BackStackRecord;->doAddOp(ILandroidx/fragment/app/Fragment;Ljava/lang/String;I)V

    iget-boolean p0, p1, Landroidx/fragment/app/BackStackRecord;->mAddToBackStack:Z

    if-nez p0, :cond_1

    iget-object p0, p1, Landroidx/fragment/app/BackStackRecord;->mManager:Landroidx/fragment/app/FragmentManagerImpl;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroidx/fragment/app/FragmentManagerImpl;->execSingleAction(Landroidx/fragment/app/FragmentManager$OpGenerator;Z)V

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This transaction is already being added to the back stack"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_0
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
