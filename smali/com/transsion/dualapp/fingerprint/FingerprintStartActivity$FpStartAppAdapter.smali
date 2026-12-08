.class public final Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "SourceFile"


# instance fields
.field public final mFingerStartApps:Ljava/util/ArrayList;

.field public final synthetic this$0:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity;


# direct methods
.method public constructor <init>(Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;->this$0:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;->mFingerStartApps:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final getItemCount()I
    .locals 0

    iget-object p0, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;->mFingerStartApps:Ljava/util/ArrayList;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    :goto_0
    return p0
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 10

    check-cast p1, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$Holder;

    iget-object v0, p1, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$Holder;->mAppIcon:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;->mFingerStartApps:Ljava/util/ArrayList;

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;

    iget-object v3, v3, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;->mInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v3, v1}, Landroid/content/pm/PackageItemInfo;->loadUnbadgedIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;

    iget-object v0, v0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;->mInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    iget-object v1, p1, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$Holder;->mAppName:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;

    iget-object v0, v0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;->mFingerprints:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object v1, p1, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$Holder;->mfp:Landroid/widget/TextView;

    if-nez v0, :cond_0

    const v0, 0x7f110074

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(I)V

    goto :goto_2

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;

    iget-object v3, v3, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;->mFingerprints:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v3, :cond_2

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;

    iget-object v7, v7, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;->mFingerprints:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;

    iget-object v7, v7, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;->mName:Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    if-eqz v4, :cond_1

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v4, v5

    goto :goto_1

    :cond_1
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, ","

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    new-instance v0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$FpStartAppAdapter;I)V

    iget-object p0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    new-instance p2, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$Holder;

    const v0, 0x7f0c0034

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    invoke-direct {p2, p0}, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivity$Holder;-><init>(Landroid/view/View;)V

    return-object p2
.end method
