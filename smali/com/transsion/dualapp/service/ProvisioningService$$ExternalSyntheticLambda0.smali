.class public final synthetic Lcom/transsion/dualapp/service/ProvisioningService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:Ljava/lang/Object;

.field public final synthetic f$2:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p4, p0, Lcom/transsion/dualapp/service/ProvisioningService$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/dualapp/service/ProvisioningService$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    iput-object p2, p0, Lcom/transsion/dualapp/service/ProvisioningService$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    iput-object p3, p0, Lcom/transsion/dualapp/service/ProvisioningService$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 17

    move-object/from16 v0, p0

    iget v1, v0, Lcom/transsion/dualapp/service/ProvisioningService$$ExternalSyntheticLambda0;->$r8$classId:I

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1d

    :pswitch_0
    iget-object v1, v0, Lcom/transsion/dualapp/service/ProvisioningService$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast v1, Lcom/transsion/ga/enatha;

    iget-object v2, v0, Lcom/transsion/dualapp/service/ProvisioningService$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    check-cast v2, Loneid/c;

    iget-object v0, v0, Lcom/transsion/dualapp/service/ProvisioningService$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    iget-object v0, v1, Lcom/transsion/ga/enatha;->b:Landroid/content/Context;

    invoke-static {v0}, Loneid/a;->create(Landroid/content/Context;)Landroidx/emoji2/text/FontRequestEmojiCompatConfig;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, v0, Landroidx/emoji2/text/EmojiCompat$Config;->mMetadataLoader:Landroidx/emoji2/text/EmojiCompat$MetadataRepoLoader;

    check-cast v1, Landroidx/emoji2/text/FontRequestEmojiCompatConfig$FontRequestMetadataLoader;

    iget-object v4, v1, Landroidx/emoji2/text/FontRequestEmojiCompatConfig$FontRequestMetadataLoader;->mLock:Ljava/lang/Object;

    monitor-enter v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iput-object v3, v1, Landroidx/emoji2/text/FontRequestEmojiCompatConfig$FontRequestMetadataLoader;->mExecutor:Ljava/util/concurrent/Executor;

    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-object v0, v0, Landroidx/emoji2/text/EmojiCompat$Config;->mMetadataLoader:Landroidx/emoji2/text/EmojiCompat$MetadataRepoLoader;

    new-instance v1, Landroidx/emoji2/text/EmojiCompatInitializer$BackgroundDefaultLoader$1;

    invoke-direct {v1, v2, v3}, Landroidx/emoji2/text/EmojiCompatInitializer$BackgroundDefaultLoader$1;-><init>(Loneid/c;Ljava/util/concurrent/ThreadPoolExecutor;)V

    invoke-interface {v0, v1}, Landroidx/emoji2/text/EmojiCompat$MetadataRepoLoader;->load(Loneid/c;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0

    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "EmojiCompat font provider not available on this device."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    invoke-virtual {v2, v0}, Loneid/c;->onFailed(Ljava/lang/Throwable;)V

    invoke-virtual {v3}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    :goto_0
    return-void

    :pswitch_1
    iget-object v1, v0, Lcom/transsion/dualapp/service/ProvisioningService$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast v1, Lcom/transsion/dualapp/service/ProvisioningService;

    iget-object v0, v0, Lcom/transsion/dualapp/service/ProvisioningService$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    sget-object v0, Lcom/transsion/dualapp/service/ProvisioningService;->UNLOCK_FILTER:Landroid/content/IntentFilter;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "no_add_clone_profile"

    const-string v3, "into createDualProfile"

    const-string v4, "ProvisioningService"

    invoke-static {v4, v3}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lcom/transsion/hubsdk/api/os/TranUserManager;

    invoke-direct {v3}, Lcom/transsion/hubsdk/api/os/TranUserManager;-><init>()V

    iput-object v3, v1, Lcom/transsion/dualapp/service/ProvisioningService;->tranUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

    sget v3, Lcom/transsion/hubsdk/api/os/TranUserHandle;->$r8$clinit:I

    sget-object v3, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33111:Ljava/lang/String;

    invoke-static {v3}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {}, Lcom/transsion/hubsdk/core/os/TranThubUserHandle;->myUserId()I

    move-result v3

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/transsion/hubsdk/aosp/os/TranAospUserHandle;->myUserId()I

    move-result v3

    :goto_1
    const-string v5, "nonRequiredApps: Statr..."

    invoke-static {v4, v5}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;

    invoke-direct {v5}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;-><init>()V

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isAtLeastU()Z

    move-result v6

    const/4 v7, 0x1

    invoke-static {v5, v3, v7}, Lcom/transsion/dualapp/utils/Utils;->getCurrentSystemApps(Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;IZ)Ljava/util/HashSet;

    move-result-object v8

    if-eqz v6, :cond_2

    invoke-static {v5}, Lcom/transsion/dualapp/utils/Utils;->getSystemAppsToRestore(Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;)Ljava/util/HashSet;

    move-result-object v5

    invoke-interface {v8, v5}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    :cond_2
    sget-object v5, Lcom/transsion/dualapp/DualAppApplication;->sContext:Lcom/transsion/dualapp/DualAppApplication;

    invoke-static {v5}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v5

    new-instance v6, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppListBlocking$1;

    const/4 v9, 0x0

    invoke-direct {v6, v5, v9}, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppListBlocking$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {v6}, Loneid/c;->runBlocking$default(Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/ArrayList;

    const/4 v10, 0x0

    move v11, v10

    :goto_2
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v12

    if-ge v11, v12, :cond_3

    invoke-interface {v6, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_3
    invoke-interface {v6, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    new-instance v6, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportListBlocking$1;

    invoke-direct {v6, v5, v9}, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportListBlocking$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {v6}, Loneid/c;->runBlocking$default(Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Set;

    invoke-interface {v6, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    :cond_4
    move v6, v10

    :goto_3
    new-instance v11, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedAppsBlocking$1;

    invoke-direct {v11, v5, v9}, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedAppsBlocking$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {v11}, Loneid/c;->runBlocking$default(Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v6, v11, :cond_5

    new-instance v11, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedAppsBlocking$1;

    invoke-direct {v11, v5, v9}, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedAppsBlocking$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {v11}, Loneid/c;->runBlocking$default(Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/ArrayList;

    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_5
    const-string v5, "nonRequiredApps: end..."

    invoke-static {v4, v5}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "start create profile for user: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/high16 v5, -0x80000000

    const v6, 0x7fffffff

    :try_start_5
    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isAtLeastU()Z

    move-result v11

    if-eqz v11, :cond_7

    const-string v11, "user"

    invoke-virtual {v1, v11}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/os/UserManager;

    invoke-virtual {v11}, Landroid/os/UserManager;->getUserRestrictions()Landroid/os/Bundle;

    move-result-object v11

    invoke-virtual {v11, v0}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_6

    iget-object v11, v1, Lcom/transsion/dualapp/service/ProvisioningService;->tranUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

    invoke-static {v3}, Lcom/transsion/hubsdk/api/os/TranUserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v12

    invoke-virtual {v11, v0, v10, v12}, Lcom/transsion/hubsdk/api/os/TranUserManager;->setUserRestriction(Ljava/lang/String;ZLandroid/os/UserHandle;)V

    :cond_6
    iget-object v0, v1, Lcom/transsion/dualapp/service/ProvisioningService;->tranUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v8}, Ljava/util/HashSet;->size()I

    move-result v12

    new-array v12, v12, [Ljava/lang/String;

    invoke-virtual {v8, v12}, Ljava/util/HashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    sget-object v12, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33201:Ljava/lang/String;

    invoke-virtual {v0, v12}, Lcom/transsion/hubsdk/api/os/TranUserManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;

    move-result-object v0

    invoke-interface {v0, v11, v8}, Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;->createProfile(Ljava/lang/String;[Ljava/lang/String;)Landroid/os/UserHandle;

    move-result-object v0

    move-object/from16 v16, v9

    move-object v9, v0

    move-object/from16 v0, v16

    goto :goto_4

    :cond_7
    iget-object v0, v1, Lcom/transsion/dualapp/service/ProvisioningService;->tranUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v11

    const v12, 0x7f1102b3

    invoke-virtual {v11, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8}, Ljava/util/HashSet;->size()I

    move-result v12

    new-array v12, v12, [Ljava/lang/String;

    invoke-virtual {v8, v12}, Ljava/util/HashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v12, "android.os.usertype.profile.DUAL"

    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_e

    if-le v3, v5, :cond_d

    if-ge v3, v6, :cond_d

    sget-object v12, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33161:Ljava/lang/String;

    invoke-virtual {v0, v12}, Lcom/transsion/hubsdk/api/os/TranUserManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;

    move-result-object v0

    invoke-interface {v0, v11, v3, v8}, Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;->createProfileForUserEvenWhenDisallowed(Ljava/lang/String;I[Ljava/lang/String;)Lcom/transsion/hubsdk/api/os/TranUserInfo;

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :goto_4
    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isAtLeastU()Z

    move-result v8

    if-eqz v8, :cond_8

    if-nez v9, :cond_8

    const-string v0, "U create profile faile (mabey user limit)"

    goto :goto_5

    :cond_8
    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isAtLeastU()Z

    move-result v8

    if-nez v8, :cond_9

    if-nez v0, :cond_9

    const-string v0, "create profile faile (mabey user limit)"

    :goto_5
    invoke-static {v4, v0}, Loneid/c;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    :cond_9
    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isAtLeastU()Z

    move-result v8

    if-eqz v8, :cond_c

    if-eqz v9, :cond_b

    sget-object v0, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33141:Ljava/lang/String;

    invoke-static {v0}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result v0

    const-string v8, "TranUserHandleManager"

    if-eqz v0, :cond_a

    const-string v0, "TranThubUserHandleManager"

    invoke-static {v8, v0}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/transsion/hubsdk/core/os/TranThubUserHandleManager;

    invoke-direct {v0}, Lcom/transsion/hubsdk/core/os/TranThubUserHandleManager;-><init>()V

    goto :goto_6

    :cond_a
    const-string v0, "TranAospUserHandleManager"

    invoke-static {v8, v0}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lokhttp3/Cookie$Companion;

    invoke-direct {v0}, Lokhttp3/Cookie$Companion;-><init>()V

    :goto_6
    invoke-interface {v0, v9}, Lcom/transsion/hubsdk/interfaces/os/ITranUserHandleManagerAdapter;->getUserIdentifier(Landroid/os/UserHandle;)I

    move-result v0

    goto :goto_7

    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "handle can not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    iget v0, v0, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mId:I

    :goto_7
    iput v0, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v8, "end create profile: "

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v8, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " for user: "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    move v0, v7

    goto :goto_9

    :cond_d
    :try_start_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "userId is wrong"

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "userType is null"

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    move-exception v0

    const-string v3, "create profile faile, unknown error"

    invoke-static {v4, v3, v0}, Loneid/c;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    :goto_8
    move v0, v10

    :goto_9
    const-string v3, "userId is wrong"

    const/4 v8, 0x2

    if-eqz v0, :cond_24

    const-string v0, "into dualProfileSettings"

    invoke-static {v4, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget v9, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isAtLeastU()Z

    move-result v11

    if-eqz v11, :cond_12

    new-instance v11, Landroid/content/ComponentName;

    const-string v12, "com.android.settings.Settings"

    const-string v13, "com.android.settings"

    invoke-direct {v11, v13, v12}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v11, v8, v9}, Lcom/transsion/dualapp/utils/Utils;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    new-instance v11, Landroid/content/ComponentName;

    const-string v12, "com.android.settings.Settings$CreateShortcutActivity"

    invoke-direct {v11, v13, v12}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v11, v8, v9}, Lcom/transsion/dualapp/utils/Utils;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    const-string v11, "com.google.android.apps.maps"

    invoke-static {v0, v11}, Lcom/transsion/dualapp/utils/Utils;->checkInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v12

    const-string v13, "Utils"

    if-eqz v12, :cond_f

    invoke-static {v9, v11}, Lcom/transsion/dualapp/utils/Utils;->appInstalled(ILjava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_f

    new-instance v12, Landroid/content/ComponentName;

    const-string v14, "com.google.android.maps.MapsActivity"

    invoke-direct {v12, v11, v14}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v12, v8, v9}, Lcom/transsion/dualapp/utils/Utils;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "disableComponent ... maps mProfileUserId = "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v13, v11}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    const-string v11, "com.android.chrome"

    invoke-static {v0, v11}, Lcom/transsion/dualapp/utils/Utils;->checkInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {v9, v11}, Lcom/transsion/dualapp/utils/Utils;->appInstalled(ILjava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    new-instance v0, Landroid/content/ComponentName;

    const-string v12, "com.google.android.apps.chrome.Main"

    invoke-direct {v0, v11, v12}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v8, v9}, Lcom/transsion/dualapp/utils/Utils;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v11, "disableComponent com.android.chrome mProfileUserId = "

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    const-string v0, "com.transsion.camera"

    invoke-static {v9, v0}, Lcom/transsion/dualapp/utils/Utils;->appInstalled(ILjava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_11

    new-instance v11, Landroid/content/ComponentName;

    const-string v12, "com.android.camera.CameraLauncher"

    invoke-direct {v11, v0, v12}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v11, v8, v9}, Lcom/transsion/dualapp/utils/Utils;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    :cond_11
    const-string v0, "disableReceiversU ... end"

    invoke-static {v13, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    const-string v0, "into dualProfileSettings disableReceiversU"

    invoke-static {v4, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v9, "dualProfileSettings mProfileUserId = "

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v11, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v11, "managed_profile_contact_remote_search"

    iget v12, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-static {v0, v11, v12}, Loneid/c;->putSecureIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)V

    const-string v11, "cross_profile_calendar_enabled"

    iget v12, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-static {v0, v11, v12}, Loneid/c;->putSecureIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)V

    const-string v11, "user_setup_complete"

    iget v12, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-static {v0, v11, v12}, Loneid/c;->putSecureIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)V

    const-string v0, "dualProfileSettings putSecureIntForUser Success ... "

    invoke-static {v4, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget v0, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-static {v0}, Lcom/transsion/hubsdk/api/os/TranUserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v9, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "    userHandle = "

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/UserHandle;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v9, v1, Lcom/transsion/dualapp/service/ProvisioningService;->tranUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

    const-string v11, "no_debugging_features"

    invoke-virtual {v9, v11, v7, v0}, Lcom/transsion/hubsdk/api/os/TranUserManager;->setUserRestriction(Ljava/lang/String;ZLandroid/os/UserHandle;)V

    iget-object v9, v1, Lcom/transsion/dualapp/service/ProvisioningService;->tranUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

    const-string v11, "no_sms"

    invoke-virtual {v9, v11, v7, v0}, Lcom/transsion/hubsdk/api/os/TranUserManager;->setUserRestriction(Ljava/lang/String;ZLandroid/os/UserHandle;)V

    iget-object v9, v1, Lcom/transsion/dualapp/service/ProvisioningService;->tranUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

    const-string v11, "no_config_vpn"

    invoke-virtual {v9, v11, v7, v0}, Lcom/transsion/hubsdk/api/os/TranUserManager;->setUserRestriction(Ljava/lang/String;ZLandroid/os/UserHandle;)V

    const-string v0, "into dualProfileSettings end "

    invoke-static {v4, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "into disableInstallShortcutListeners"

    invoke-static {v4, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_d

    :cond_13
    new-instance v0, Landroid/content/Intent;

    const-string v9, "com.android.launcher.action.INSTALL_SHORTCUT"

    invoke-direct {v0, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v9, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;

    invoke-direct {v9}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;-><init>()V

    iget v11, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-static {v9, v11, v7}, Lcom/transsion/dualapp/utils/Utils;->getCurrentSystemApps(Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;IZ)Ljava/util/HashSet;

    move-result-object v11

    invoke-virtual {v11}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_14
    :goto_a
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_18

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_15

    goto :goto_a

    :cond_15
    invoke-virtual {v0, v12}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    iget v12, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    const/high16 v13, 0xc0000

    invoke-virtual {v9, v13, v12, v0}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;->queryIntentActivitiesAsUser(IILandroid/content/Intent;)Ljava/util/List;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_b
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_14

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/content/pm/ResolveInfo;

    iget-object v15, v14, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v15, :cond_16

    goto :goto_c

    :cond_16
    iget-object v15, v14, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    if-eqz v15, :cond_17

    goto :goto_c

    :cond_17
    iget-object v15, v14, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    :goto_c
    new-instance v14, Landroid/content/ComponentName;

    iget-object v5, v15, Landroid/content/pm/ComponentInfo;->packageName:Ljava/lang/String;

    iget-object v15, v15, Landroid/content/pm/ComponentInfo;->name:Ljava/lang/String;

    invoke-direct {v14, v5, v15}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v14, v8, v12}, Lcom/transsion/dualapp/utils/Utils;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    const/high16 v5, -0x80000000

    goto :goto_b

    :cond_18
    const-string v0, "into disableInstallShortcutListeners...end"

    invoke-static {v4, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_d
    const-string v0, "Timeout whilst waiting for unlock of user: "

    const-string v5, "Unable to start user in background: "

    const-string v9, "Exception when starting user in background: "

    iget v11, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-static {v11}, Lcom/transsion/hubsdk/api/os/TranUserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v11

    const-string v12, "into startDualProfile"

    invoke-static {v4, v12}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v12, Lcom/transsion/dualapp/service/ProvisioningService$UserUnlockedReceiver;

    iget v13, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-direct {v12, v13}, Lcom/transsion/dualapp/service/ProvisioningService$UserUnlockedReceiver;-><init>(I)V

    sget-object v13, Lcom/transsion/dualapp/service/ProvisioningService;->UNLOCK_FILTER:Landroid/content/IntentFilter;

    const/16 v14, 0x3e8

    invoke-virtual {v13, v14}, Landroid/content/IntentFilter;->setPriority(I)V

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v14

    sget-object v15, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33141:Ljava/lang/String;

    invoke-static {v15}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_19

    new-instance v15, Lcom/transsion/hubsdk/core/content/TranThubContext;

    invoke-direct {v15}, Lcom/transsion/hubsdk/core/content/TranThubContext;-><init>()V

    goto :goto_e

    :cond_19
    new-instance v15, Lokio/Segment$Companion;

    const/16 v8, 0x1d

    invoke-direct {v15, v8}, Lokio/Segment$Companion;-><init>(I)V

    :goto_e
    invoke-interface {v15, v14, v12, v11, v13}, Lcom/transsion/hubsdk/interfaces/content/ITranContextAdapter;->registerReceiverAsUser(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :try_start_7
    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isAtLeastU()Z

    move-result v8
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    const-string v11, "TranThubActivityManager"

    const-string v13, "TranAospActivityManager"

    const-string v14, "TranActivityManager"

    if-eqz v8, :cond_1c

    :try_start_8
    iget v8, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-static {v8}, Lcom/transsion/hubsdk/api/os/TranUserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v8

    if-eqz v8, :cond_1b

    sget-object v15, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33201:Ljava/lang/String;

    invoke-static {v15}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_1a

    invoke-static {v14, v11}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v11, Lcom/transsion/hubsdk/core/app/TranThubActivityManager;

    invoke-direct {v11}, Lcom/transsion/hubsdk/core/app/TranThubActivityManager;-><init>()V

    goto :goto_f

    :cond_1a
    invoke-static {v14, v13}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v11, Lcom/transsion/hubsdk/aosp/app/TranAospActivityManager;

    invoke-direct {v11}, Lcom/transsion/hubsdk/aosp/app/TranAospActivityManager;-><init>()V

    :goto_f
    invoke-interface {v11, v8}, Lcom/transsion/hubsdk/interfaces/app/ITranActivityManagerAdapter;->startProfile(Landroid/os/UserHandle;)Z

    move-result v8

    goto :goto_11

    :cond_1b
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v5, "startProfile param should not be null"

    invoke-direct {v0, v5}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1c
    iget v8, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    sget-object v15, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33161:Ljava/lang/String;

    invoke-static {v15}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_1d

    invoke-static {v14, v11}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v11, Lcom/transsion/hubsdk/core/app/TranThubActivityManager;

    invoke-direct {v11}, Lcom/transsion/hubsdk/core/app/TranThubActivityManager;-><init>()V

    goto :goto_10

    :cond_1d
    invoke-static {v14, v13}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v11, Lcom/transsion/hubsdk/aosp/app/TranAospActivityManager;

    invoke-direct {v11}, Lcom/transsion/hubsdk/aosp/app/TranAospActivityManager;-><init>()V

    :goto_10
    invoke-interface {v11, v8}, Lcom/transsion/hubsdk/interfaces/app/ITranActivityManagerAdapter;->startUserInBackground(I)Z

    move-result v8

    :goto_11
    if-nez v8, :cond_1e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_12

    :cond_1e
    invoke-virtual {v12}, Lcom/transsion/dualapp/service/ProvisioningService$UserUnlockedReceiver;->waitForUserUnlocked()Z

    move-result v5

    if-nez v5, :cond_1f

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_12
    invoke-static {v4, v0}, Loneid/c;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    goto :goto_13

    :cond_1f
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v12}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const-string v0, "into startDualProfile...end"

    invoke-static {v4, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    move v0, v7

    goto :goto_14

    :catchall_2
    move-exception v0

    goto/16 :goto_1a

    :catch_1
    move-exception v0

    :try_start_9
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v8, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v0}, Loneid/c;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :goto_13
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v12}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    move v0, v10

    :goto_14
    if-eqz v0, :cond_24

    const-string v5, "profile_user_id"

    const-string v0, "into profileProvisioningComplete"

    invoke-static {v4, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isAtLeastU()Z

    move-result v0

    if-nez v0, :cond_22

    :try_start_a
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget v8, Lcom/transsion/dualapp/profileowner/DualAppDeviceAdminReceiver;->$r8$clinit:I

    new-instance v8, Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v9, Lcom/transsion/dualapp/profileowner/DualAppDeviceAdminReceiver;

    invoke-direct {v8, v0, v9}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget v0, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    if-ltz v0, :cond_21

    if-ge v0, v6, :cond_21

    sget-object v9, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33161:Ljava/lang/String;

    invoke-static {v9}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result v9

    const-string v11, "TranDevicePolicyManager"

    if-eqz v9, :cond_20

    const-string v9, "TranThubDevicePolicyManager"

    invoke-static {v11, v9}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v9, Lcom/transsion/hubsdk/core/devicepolicy/TranThubDevicePolicyManager;

    invoke-direct {v9}, Lcom/transsion/hubsdk/core/devicepolicy/TranThubDevicePolicyManager;-><init>()V

    goto :goto_15

    :cond_20
    const-string v9, "TranAospDevicePolicyManager"

    invoke-static {v11, v9}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v9, Lcom/transsion/hubsdk/aosp/devicepolicy/TranAospDevicePolicyManager;

    invoke-direct {v9}, Lcom/transsion/hubsdk/aosp/devicepolicy/TranAospDevicePolicyManager;-><init>()V

    :goto_15
    invoke-interface {v9, v8, v0}, Lcom/transsion/hubsdk/interfaces/devicepolicy/ITranDevicePolicyManagerAdapter;->setDualProfileEnabled(Landroid/content/ComponentName;I)V

    goto :goto_16

    :cond_21
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2

    :catch_2
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Loneid/c;->e(Ljava/lang/String;Ljava/lang/String;)V

    move v0, v10

    goto :goto_18

    :cond_22
    :goto_16
    :try_start_b
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    iget v0, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-static {v2, v0}, Lcom/transsion/dualapp/utils/Utils;->installExistingPackageAsUser(Ljava/lang/CharSequence;I)Z

    move-result v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_3
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_17

    :catchall_3
    move-exception v0

    goto :goto_19

    :catch_3
    move-exception v0

    :try_start_c
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Loneid/c;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    move v0, v10

    :goto_17
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    iget v9, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-static {v9, v8, v5}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    const-string v5, "into installExistingAsUser 1"

    invoke-static {v4, v5}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_23

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "dual_app"

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v7}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_23
    const-string v0, "into profileProvisioningComplete...end "

    invoke-static {v4, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    move v0, v7

    :goto_18
    if-eqz v0, :cond_24

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "profile provisioning success for user "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "provisioning"

    invoke-static {v0, v2, v10}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_1c

    :goto_19
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget v1, v1, Lcom/transsion/dualapp/service/ProvisioningService;->mProfileUserId:I

    invoke-static {v1, v2, v5}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    throw v0

    :goto_1a
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v12}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    throw v0

    :cond_24
    new-instance v0, Lcom/transsion/athena/hatnea/hatnea$athena;

    invoke-direct {v0, v10}, Lcom/transsion/athena/hatnea/hatnea$athena;-><init>(I)V

    iget-object v2, v0, Lcom/transsion/athena/hatnea/hatnea$athena;->a:Ljava/lang/Object;

    check-cast v2, Lcom/transsion/hubsdk/api/os/TranUserManager;

    iget v4, v0, Lcom/transsion/athena/hatnea/hatnea$athena;->b:I

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v5, "android.os.usertype.profile.DUAL"

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_28

    const/high16 v5, -0x80000000

    if-le v4, v5, :cond_27

    if-ge v4, v6, :cond_27

    sget-object v3, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33161:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/transsion/hubsdk/api/os/TranUserManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;

    move-result-object v2

    invoke-interface {v2, v4}, Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;->canAddMoreProfilesToUser(I)Z

    move-result v2

    invoke-virtual {v0}, Lcom/transsion/athena/hatnea/hatnea$athena;->isMemoryLow()Z

    move-result v0

    if-eqz v0, :cond_25

    goto :goto_1b

    :cond_25
    if-nez v2, :cond_26

    const/4 v7, 0x2

    goto :goto_1b

    :cond_26
    move v7, v10

    :goto_1b
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "mistake_manager"

    invoke-static {v7, v0, v2}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    :goto_1c
    invoke-virtual {v1}, Landroid/app/Service;->stopSelf()V

    return-void

    :cond_27
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_28
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "userType is null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_1d
    iget-object v1, v0, Lcom/transsion/dualapp/service/ProvisioningService$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast v1, Lcom/transsion/settings/SameHorizontalTitleSummaryLayout;

    iget-object v2, v0, Lcom/transsion/dualapp/service/ProvisioningService$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    iget-object v0, v0, Lcom/transsion/dualapp/service/ProvisioningService$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    iget-object v3, v1, Lcom/transsion/settings/SameHorizontalTitleSummaryLayout;->mTvTitle:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, v1, Lcom/transsion/settings/SameHorizontalTitleSummaryLayout;->mTvSummary:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
