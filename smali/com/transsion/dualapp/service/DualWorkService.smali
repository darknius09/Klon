.class public Lcom/transsion/dualapp/service/DualWorkService;
.super Landroid/app/IntentService;
.source "SourceFile"


# static fields
.field public static sDataVersion:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const-class v0, Lcom/transsion/dualapp/service/DualWorkService;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/app/IntentService;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getDualNotSupportedListBlocking()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    sput p0, Lcom/transsion/dualapp/service/DualWorkService;->sDataVersion:I

    return-void
.end method

.method public static deletePackageAsUser(ILjava/lang/String;)V
    .locals 4

    invoke-static {p0, p1}, Lcom/transsion/dualapp/utils/Utils;->appInstalled(ILjava/lang/CharSequence;)Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "deletePackageAsUser package: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " for user: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "   isInstalled = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BootReceiver  DualWorkService"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1, p0}, Lcom/transsion/dualapp/utils/Utils;->deletePackageAsUser(Ljava/lang/CharSequence;I)Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "delete "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " success: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " in user: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object p0, Lcom/transsion/dualapp/utils/Utils;->installedList:Landroid/util/ArraySet;

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method public static deleteUnnecessaryApp(Landroid/content/Context;I)V
    .locals 2

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getDualNotSupportedListBlocking()Ljava/util/ArrayList;

    move-result-object p0

    const-string v0, "com.smartlife.nebula"

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/transsion/dualapp/service/DualWorkService;->deletePackageAsUser(ILjava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const-string p0, "BootReceiver  DualWorkService"

    const-string p1, "finish delete unnecessary app"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static installExistingPackageAsUser(ILandroid/content/Context;Ljava/lang/String;)V
    .locals 3

    invoke-static {p1, p2}, Lcom/transsion/dualapp/utils/Utils;->checkInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    invoke-static {p0, p2}, Lcom/transsion/dualapp/utils/Utils;->appInstalled(ILjava/lang/CharSequence;)Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "installExistingPackageAsUser package: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " for user: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "   isInstalled = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "   dualIsInstalled = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BootReceiver  DualWorkService"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_2

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p2, p0}, Lcom/transsion/dualapp/utils/Utils;->installExistingPackageAsUser(Ljava/lang/CharSequence;I)Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/transsion/dualapp/utils/Utils;->installedList:Landroid/util/ArraySet;

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public final onHandleIntent(Landroid/content/Intent;)V
    .locals 10

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onHandleIntent: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BootReceiver  DualWorkService"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    new-instance v1, Lcom/transsion/hubsdk/api/os/TranUserManager;

    invoke-direct {v1}, Lcom/transsion/hubsdk/api/os/TranUserManager;-><init>()V

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->alreadyHasDualProfile()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "locledBootCommpleted profileId: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "provisioning"

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const/4 v6, -0x1

    const/4 v7, 0x1

    if-eqz v3, :cond_1

    const-class v3, Lcom/transsion/dualapp/service/ProvisioningService;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/transsion/dualapp/utils/Utils;->isServiceWorked(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v1, "It is creating Profile, do nothing"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_4

    :cond_0
    const-string v3, "creating profile stop by exception"

    goto :goto_1

    :cond_1
    if-eq v2, v6, :cond_6

    const v3, 0x7fffffff

    if-ge v2, v3, :cond_5

    sget-object v3, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33171:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/transsion/hubsdk/api/os/TranUserManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;

    move-result-object v3

    invoke-interface {v3, v2}, Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;->getUserInfo(I)Lcom/transsion/hubsdk/api/os/TranUserInfo;

    move-result-object v3

    if-eqz v3, :cond_6

    iget v3, v3, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mFlags:I

    const/16 v8, 0x10

    and-int/2addr v3, v8

    if-ne v3, v8, :cond_2

    move v3, v7

    goto :goto_0

    :cond_2
    move v3, v5

    :goto_0
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "dual profile is not init: isInitialized = "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v3, :cond_6

    const-string v3, "dual profile is not init: "

    invoke-static {v3, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->alreadyHasDualProfile()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/transsion/hubsdk/api/os/TranUserManager;->removeUserEvenWhenDisallowed(I)Z

    const-string v1, "profile_user_id"

    invoke-static {v6, p1, v1}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    const-string v1, "mistake_manager"

    invoke-static {v6, p1, v1}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->getSupportApps()Ljava/util/Set;

    move-result-object v1

    check-cast v1, Ljava/util/TreeSet;

    invoke-virtual {v1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v8, "dual_app"

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3, v5}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_2

    :cond_3
    invoke-static {p1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getDualMaybeSupportListBlocking()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3, v5}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_3

    :cond_4
    invoke-static {p1, v4, v5}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_4

    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "userId is wrong"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    :goto_4
    invoke-static {p1}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "version"

    invoke-interface {v1, v3, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sget v4, Lcom/transsion/dualapp/service/DualWorkService;->sDataVersion:I

    if-eq v1, v4, :cond_9

    invoke-static {p1, v2}, Lcom/transsion/dualapp/service/DualWorkService;->deleteUnnecessaryApp(Landroid/content/Context;I)V

    if-ne v2, v6, :cond_7

    goto :goto_5

    :cond_7
    const-string v1, "com.android.phone"

    invoke-static {v2, p1, v1}, Lcom/transsion/dualapp/service/DualWorkService;->installExistingPackageAsUser(ILandroid/content/Context;Ljava/lang/String;)V

    const-string v1, "com.android.managedprovisioning"

    invoke-static {v2, p1, v1}, Lcom/transsion/dualapp/service/DualWorkService;->installExistingPackageAsUser(ILandroid/content/Context;Ljava/lang/String;)V

    const-string v1, "com.android.soundpicker"

    invoke-static {v2, p1, v1}, Lcom/transsion/dualapp/service/DualWorkService;->installExistingPackageAsUser(ILandroid/content/Context;Ljava/lang/String;)V

    const-string v1, "com.android.providers.downloads"

    invoke-static {v2, p1, v1}, Lcom/transsion/dualapp/service/DualWorkService;->installExistingPackageAsUser(ILandroid/content/Context;Ljava/lang/String;)V

    const-string v1, "com.android.providers.settings"

    invoke-static {v2, p1, v1}, Lcom/transsion/dualapp/service/DualWorkService;->installExistingPackageAsUser(ILandroid/content/Context;Ljava/lang/String;)V

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isAtLeastU()Z

    move-result v1

    if-eqz v1, :cond_8

    new-instance v1, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;

    invoke-direct {v1}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;-><init>()V

    invoke-static {v1}, Lcom/transsion/dualapp/utils/Utils;->getSystemAppsToRestore(Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;)Ljava/util/HashSet;

    move-result-object v1

    invoke-static {p1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getDualMaybeSupportListBlocking()Ljava/util/Set;

    move-result-object v4

    new-instance v5, Lcom/transsion/dualapp/utils/Utils$$ExternalSyntheticLambda0;

    invoke-direct {v5, v1, v7}, Lcom/transsion/dualapp/utils/Utils$$ExternalSyntheticLambda0;-><init>(Ljava/util/HashSet;I)V

    invoke-interface {v4, v5}, Ljava/lang/Iterable;->forEach(Ljava/util/function/Consumer;)V

    invoke-interface {v1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v4, Lcom/transsion/dualapp/service/DualWorkService$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcom/transsion/dualapp/service/DualWorkService$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v1, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v4, Lcom/transsion/dualapp/service/DualWorkService$$ExternalSyntheticLambda1;

    invoke-direct {v4, p1, v2}, Lcom/transsion/dualapp/service/DualWorkService$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;I)V

    invoke-interface {v1, v4}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    :cond_8
    const-string v1, "finish install necessary app"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_5
    sget v1, Lcom/transsion/dualapp/service/DualWorkService;->sDataVersion:I

    invoke-static {v1, p1, v3}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    :cond_9
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->alreadyHasDualProfile()I

    move-result v1

    if-eq v1, v6, :cond_b

    invoke-static {p1, v1}, Lcom/transsion/dualapp/service/DualWorkService;->deleteUnnecessaryApp(Landroid/content/Context;I)V

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->getSupportApps()Ljava/util/Set;

    move-result-object v2

    new-instance v3, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;

    invoke-direct {v3}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;-><init>()V

    const/high16 v4, 0xc0000

    invoke-static {v3, v1, v4}, Lcom/transsion/dualapp/utils/Utils;->getLaunchableApps(Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;II)Ljava/util/HashSet;

    move-result-object v3

    invoke-static {p1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getDualMaybeSupportListBlocking()Ljava/util/Set;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "supportApps: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "launchableApps\uff1a "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "moreOtherApps\uff1a "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    move-object v5, v2

    check-cast v5, Ljava/util/TreeSet;

    invoke-virtual {v5, v3}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    invoke-static {p1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v5

    new-instance v6, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppListBlocking$1;

    const/4 v7, 0x0

    invoke-direct {v6, v5, v7}, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppListBlocking$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {v6}, Loneid/c;->runBlocking$default(Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    invoke-static {v1, v3}, Lcom/transsion/dualapp/service/DualWorkService;->deletePackageAsUser(ILjava/lang/String;)V

    goto :goto_6

    :cond_b
    return-void
.end method
