.class public final synthetic Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;


# direct methods
.method public synthetic constructor <init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter$$ExternalSyntheticLambda2;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter$$ExternalSyntheticLambda2;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)Z
    .locals 1

    iget p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter$$ExternalSyntheticLambda2;->$r8$classId:I

    const/4 v0, 0x0

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter$$ExternalSyntheticLambda2;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$DualAppItemAdapter;

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$Adapter;->mObservable:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObservable;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$AdapterDataObservable;->notifyChanged()V

    return v0

    :goto_0
    check-cast p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment$DualAppItemAdapter;

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$Adapter;->mObservable:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObservable;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$AdapterDataObservable;->notifyChanged()V

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
