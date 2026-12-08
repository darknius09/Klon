.class public final synthetic Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;ILcom/transsion/dualapp/ui/viewholder/DualViewHolder;I)V
    .locals 0

    iput p4, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;

    iput p2, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;->f$2:Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    iget p1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;->$r8$classId:I

    iget-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;->f$2:Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;

    iget v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;->f$1:I

    iget-object p0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mDualApps:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->dualSwitchClicked(Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;Z)V

    return-void

    :goto_0
    iget-object p1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->mDualApps:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;->dualSwitchClicked(Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;Lcom/transsion/dualapp/ui/viewholder/DualViewHolder;Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
