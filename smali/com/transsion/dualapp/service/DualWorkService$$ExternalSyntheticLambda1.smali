.class public final synthetic Lcom/transsion/dualapp/service/DualWorkService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/dualapp/service/DualWorkService$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iput p2, p0, Lcom/transsion/dualapp/service/DualWorkService$$ExternalSyntheticLambda1;->f$1:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 7

    check-cast p1, Ljava/lang/String;

    sget v0, Lcom/transsion/dualapp/service/DualWorkService;->sDataVersion:I

    iget-object v0, p0, Lcom/transsion/dualapp/service/DualWorkService$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    invoke-static {v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v1

    new-instance v2, Lcom/transsion/dualapp/utils/CloudConfigManager$getDisableIconPkgBlocking$1;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v3}, Lcom/transsion/dualapp/utils/CloudConfigManager$getDisableIconPkgBlocking$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2}, Loneid/c;->runBlocking$default(Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    iget p0, p0, Lcom/transsion/dualapp/service/DualWorkService$$ExternalSyntheticLambda1;->f$1:I

    if-eqz v1, :cond_4

    sget-object v1, Lcom/transsion/dualapp/utils/Utils;->sSupportAppsCache:Ljava/util/TreeSet;

    const-string v1, "com.android.settings"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x2

    if-eqz v2, :cond_0

    new-instance v2, Landroid/content/ComponentName;

    const-string v5, "com.android.settings.Settings"

    invoke-direct {v2, v1, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2, v4, p0}, Lcom/transsion/dualapp/utils/Utils;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    new-instance v2, Landroid/content/ComponentName;

    const-string v5, "com.android.settings.Settings$CreateShortcutActivity"

    invoke-direct {v2, v1, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2, v4, p0}, Lcom/transsion/dualapp/utils/Utils;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    :cond_0
    const-string v1, "com.google.android.apps.maps"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v5, "Utils"

    if-eqz v2, :cond_1

    invoke-static {v0, v1}, Lcom/transsion/dualapp/utils/Utils;->checkInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Landroid/content/ComponentName;

    const-string v6, "com.google.android.maps.MapsActivity"

    invoke-direct {v2, v1, v6}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2, v4, p0}, Lcom/transsion/dualapp/utils/Utils;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "disableComponent ... maps mProfileUserId = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v1, "com.android.chrome"

    invoke-static {v0, v1}, Lcom/transsion/dualapp/utils/Utils;->checkInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {p0, v1}, Lcom/transsion/dualapp/utils/Utils;->appInstalled(ILjava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Landroid/content/ComponentName;

    const-string v6, "com.google.android.apps.chrome.Main"

    invoke-direct {v2, v1, v6}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2, v4, p0}, Lcom/transsion/dualapp/utils/Utils;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "disableComponent com.android.chrome mProfileUserId = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const-string v1, "com.transsion.camera"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Landroid/content/ComponentName;

    const-string v6, "com.android.camera.CameraLauncher"

    invoke-direct {v2, v1, v6}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2, v4, p0}, Lcom/transsion/dualapp/utils/Utils;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "disableReceiversU ... end: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    invoke-static {v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getDualNotSupportedListBlocking()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-static {v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v1

    new-instance v2, Lcom/transsion/dualapp/utils/CloudConfigManager$getDisableIconPkgBlocking$1;

    invoke-direct {v2, v1, v3}, Lcom/transsion/dualapp/utils/CloudConfigManager$getDisableIconPkgBlocking$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2}, Loneid/c;->runBlocking$default(Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-static {p0, v0, p1}, Lcom/transsion/dualapp/service/DualWorkService;->installExistingPackageAsUser(ILandroid/content/Context;Ljava/lang/String;)V

    :cond_5
    return-void
.end method
