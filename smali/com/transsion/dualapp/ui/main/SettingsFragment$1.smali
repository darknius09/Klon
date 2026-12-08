.class public final Lcom/transsion/dualapp/ui/main/SettingsFragment$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Landroid/content/ComponentCallbacks;


# direct methods
.method public synthetic constructor <init>(Landroid/content/ComponentCallbacks;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$1;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$1;->this$0:Landroid/content/ComponentCallbacks;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$1;->$r8$classId:I

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Ljava/lang/Boolean;

    const/4 p0, 0x1

    sput-boolean p0, Lcom/transsion/dualapp/service/CloudEventService;->sCloudRefresh:Z

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "cloud event refresh async, updated = "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CloudEventService"

    invoke-static {p1, p0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :pswitch_1
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/main/SettingsFragment$1;->invoke$1()Lkotlin/Unit;

    return-object v1

    :goto_0
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0}, Lcom/transsion/dualapp/ui/main/SettingsFragment$1;->invoke$1()Lkotlin/Unit;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke$1()Lkotlin/Unit;
    .locals 3

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    const/16 v1, 0x8

    iget v2, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$1;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment$1;->this$0:Landroid/content/ComponentCallbacks;

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;

    sget-object v2, Lcom/transsion/dualapp/ui/main/SettingsFragment;->SERVICE_INTENT:Landroid/content/Intent;

    iget-object v2, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    if-eqz v2, :cond_0

    invoke-virtual {v2, v1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->setMaskVisibility(I)V

    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->onBackPressed()V

    :cond_1
    return-object v0

    :goto_0
    check-cast p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;

    sget-object v2, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->SERVICE_INTENT:Landroid/content/Intent;

    iget-object v2, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    if-eqz v2, :cond_2

    invoke-virtual {v2, v1}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->setMaskVisibility(I)V

    :cond_2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->onBackPressed()V

    :cond_3
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
