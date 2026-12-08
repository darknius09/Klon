.class public final Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "SourceFile"


# instance fields
.field public context:Landroid/content/Context;

.field public fragment:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;

.field public final mDualApps:Ljava/util/ArrayList;

.field public mHandler:Landroid/os/Handler;

.field public mPosition:I

.field public mProvisioning:Z

.field public selectHolder:Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;


# direct methods
.method public constructor <init>(Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;)V
    .locals 1

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mDualApps:Ljava/util/ArrayList;

    const/4 v0, -0x1

    iput v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mPosition:I

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->context:Landroid/content/Context;

    iput-object p1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->fragment:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;

    return-void
.end method


# virtual methods
.method public final dualSwitchClicked(Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;Z)V
    .locals 11

    iget-object p0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->fragment:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p2, Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;->mDualSwitch:Landroid/widget/Switch;

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p3, v0, :cond_0

    move p3, v1

    goto :goto_0

    :cond_0
    move p3, v2

    :goto_0
    xor-int/lit8 v3, p3, 0x1

    iget-object v4, p2, Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;->mDualSwitch:Landroid/widget/Switch;

    invoke-virtual {v4, v3}, Landroid/widget/Switch;->setChecked(Z)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onDualCheckedClicked: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;->mPackageName:Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " , "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "MoreDualAppFragment"

    invoke-static {v3, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    sget-object v4, Lcom/transsion/dualapp/utils/Utils;->sSupportAppsCache:Ljava/util/TreeSet;

    const-string v4, "Utils"

    const-string v5, "Memory usage: "

    :try_start_0
    const-string v6, "activity"

    invoke-virtual {v0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    if-eqz v0, :cond_2

    new-instance v6, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v6}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    invoke-virtual {v0, v6}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    iget-wide v7, v6, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    iget-wide v9, v6, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    sub-long v7, v9, v7

    long-to-float v0, v7

    long-to-float v7, v9

    div-float/2addr v0, v7

    const/high16 v7, 0x42c80000    # 100.0f

    mul-float/2addr v0, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, "%, lowMemory: "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, v6, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/high16 v5, 0x42aa0000    # 85.0f

    cmpl-float v0, v0, v5

    if-gtz v0, :cond_1

    iget-boolean v0, v6, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_2

    :cond_1
    move v0, v1

    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Failed to get memory info: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    move v0, v2

    :goto_1
    if-eqz v0, :cond_3

    const-string v0, "High memory pressure detected, deferring dual app installation"

    invoke-static {v3, v0}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    new-instance v0, Lcom/transsion/athena/hatnea/hatnea$athena;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    invoke-direct {v0, v2}, Lcom/transsion/athena/hatnea/hatnea$athena;-><init>(I)V

    invoke-virtual {v0}, Lcom/transsion/athena/hatnea/hatnea$athena;->isMemoryLow()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "Low storage space detected, deferring dual app installation"

    invoke-static {v3, v0}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v4, "profile_user_id"

    const/4 v5, -0x1

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "begin profileUserId = "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mDualAppItemAdapter:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;

    iput-object p2, v4, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->selectHolder:Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getLayoutPosition()I

    move-result p2

    iput p2, v4, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mPosition:I

    iget-object p1, p1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;->mPackageName:Ljava/lang/CharSequence;

    if-eq v0, v5, :cond_9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->lastClickTime:J

    sub-long/2addr v3, v5

    sget-wide v5, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->clickTime:J

    cmp-long p2, v3, v5

    const-wide/16 v3, 0xc8

    sput-wide v3, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->clickTime:J

    if-gez p2, :cond_5

    goto :goto_2

    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sput-wide v3, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->lastClickTime:J

    move v1, v2

    :goto_2
    if-eqz v1, :cond_6

    goto :goto_4

    :cond_6
    if-eqz p3, :cond_8

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/transsion/dualapp/utils/Utils;->isAppInstalled(ILjava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_7

    goto :goto_4

    :cond_7
    const-string p2, "INSTALL_APP"

    goto :goto_3

    :cond_8
    check-cast p1, Ljava/lang/String;

    const-string p2, "UNINSTALL_APP"

    :goto_3
    invoke-virtual {p0, v0, p2, p1, v2}, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->showFullDialog(ILjava/lang/String;Ljava/lang/String;Z)Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    goto :goto_4

    :cond_9
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string v0, "provisioning"

    invoke-interface {p2, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_a

    const-string p0, "on checked changed but in provisioning."

    invoke-static {v3, p0}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :cond_a
    if-eqz p3, :cond_b

    const-string p2, "begin create Profile!"

    invoke-static {v3, p2}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p2, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->SERVICE_INTENT:Landroid/content/Intent;

    const-string p3, "key_need_install_package"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :cond_b
    :goto_4
    return-void
.end method

.method public final getItemCount()I
    .locals 0

    iget-object p0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mDualApps:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public final notifyItem()V
    .locals 5

    iget-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mDualApps:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->selectHolder:Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget v3, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mPosition:I

    if-gt v1, v3, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mHandler:Landroid/os/Handler;

    if-nez v1, :cond_1

    new-instance v1, Landroid/os/Handler;

    new-instance v3, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter$$ExternalSyntheticLambda2;

    const/4 v4, 0x1

    invoke-direct {v3, p0, v4}, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter$$ExternalSyntheticLambda2;-><init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;I)V

    invoke-direct {v1, v3}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mHandler:Landroid/os/Handler;

    :cond_1
    iget v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mPosition:I

    if-eq v1, v2, :cond_2

    iget-object v2, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mHandler:Landroid/os/Handler;

    if-eqz v2, :cond_2

    invoke-virtual {v2, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mHandler:Landroid/os/Handler;

    iget v2, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mPosition:I

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    :cond_2
    iget-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->selectHolder:Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getLayoutPosition()I

    move-result v1

    iput v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mPosition:I

    iget-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dual_app"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mPosition:I

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;

    iget-object v0, v0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;->mPackageName:Ljava/lang/CharSequence;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Loneid/a;->getBoolean(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    iget-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->selectHolder:Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;

    iget-object v1, v1, Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;->mDualSwitch:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mHandler:Landroid/os/Handler;

    iget p0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mPosition:I

    const-wide/16 v1, 0xfa

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void

    :cond_3
    :goto_0
    iget v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mPosition:I

    if-eq v0, v2, :cond_4

    iget-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mHandler:Landroid/os/Handler;

    if-eqz v1, :cond_4

    invoke-virtual {v1, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mHandler:Landroid/os/Handler;

    iget v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mPosition:I

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_4
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->selectHolder:Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;

    iput v2, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mPosition:I

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$Adapter;->mObservable:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObservable;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$AdapterDataObservable;->notifyChanged()V

    return-void
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 9

    check-cast p1, Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;

    iget-object v0, p1, Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;->mDualSwitch:Landroid/widget/Switch;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    const/16 v3, 0x8

    iget-object v4, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-nez p2, :cond_0

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->getItemCount()I

    move-result v5

    if-ne v5, v2, :cond_0

    const v5, 0x7f080109

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    const v5, 0x7f08010c

    goto :goto_1

    :cond_1
    add-int/lit8 v5, p2, 0x1

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->getItemCount()I

    move-result v6

    if-ne v5, v6, :cond_2

    const v5, 0x7f080103

    :goto_0
    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundResource(I)V

    const v5, 0x7f090146

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    :cond_2
    const v5, 0x7f080106

    :goto_1
    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundResource(I)V

    :goto_2
    new-instance v5, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;

    const/4 v6, 0x0

    invoke-direct {v5, p0, p2, p1, v6}, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;ILcom/transsion/dualapp/ui/viewholder/DualViewHolder;I)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0, p2, p1, v2}, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;ILcom/transsion/dualapp/ui/viewholder/DualViewHolder;I)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    iget-object v7, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mDualApps:Ljava/util/ArrayList;

    invoke-virtual {v7, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;

    iget-object v8, v8, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;->mPackageName:Ljava/lang/CharSequence;

    check-cast v8, Ljava/lang/String;

    invoke-static {v5, v8}, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->getBadgedIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_3

    goto :goto_3

    :cond_3
    const/4 v5, 0x0

    :goto_3
    iget-object v8, p1, Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;->mAppIcon:Landroid/widget/ImageView;

    invoke-virtual {v8, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v7, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;

    iget-object v5, v5, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;->mAppName:Ljava/lang/CharSequence;

    iget-object v8, p1, Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;->mAppName:Landroid/widget/TextView;

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "dual_app"

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;

    iget-object v8, v8, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;->mPackageName:Ljava/lang/CharSequence;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Loneid/a;->getBoolean(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    sget-boolean v0, Lcom/transsion/dualapp/Constants;->IS_FPSTART_SUPPORT:Z

    iget-object p1, p1, Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;->mAppState:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v7, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;

    iget v0, v0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;->mAppState:I

    if-ne v0, v2, :cond_4

    const p2, 0x7f110073

    goto :goto_4

    :cond_4
    invoke-virtual {v7, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;

    iget p2, p2, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;->mAppState:I

    const/4 v0, 0x2

    if-ne p2, v0, :cond_5

    const p2, 0x7f110075

    goto :goto_4

    :cond_5
    const p2, 0x7f1102bd

    :goto_4
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_5

    :cond_6
    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_5
    iget-boolean p0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mProvisioning:Z

    xor-int/2addr p0, v2

    invoke-virtual {v4, p0}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    new-instance p2, Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;

    const v0, 0x7f0c0032

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    invoke-direct {p2, p0}, Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method
