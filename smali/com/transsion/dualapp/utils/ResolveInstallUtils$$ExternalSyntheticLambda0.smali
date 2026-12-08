.class public final synthetic Lcom/transsion/dualapp/utils/ResolveInstallUtils$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/transsion/dualapp/utils/ResolveInstallUtils;

.field public final synthetic f$1:Lcom/transsion/dualapp/utils/ResolveInstallUtils$InstalledCallBack;

.field public final synthetic f$2:Landroid/content/Context;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/dualapp/utils/ResolveInstallUtils;Lcom/transsion/dualapp/utils/ResolveInstallUtils$InstalledCallBack;Landroid/app/Application;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/dualapp/utils/ResolveInstallUtils$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/dualapp/utils/ResolveInstallUtils;

    iput-object p2, p0, Lcom/transsion/dualapp/utils/ResolveInstallUtils$$ExternalSyntheticLambda0;->f$1:Lcom/transsion/dualapp/utils/ResolveInstallUtils$InstalledCallBack;

    iput-object p3, p0, Lcom/transsion/dualapp/utils/ResolveInstallUtils$$ExternalSyntheticLambda0;->f$2:Landroid/content/Context;

    iput-object p4, p0, Lcom/transsion/dualapp/utils/ResolveInstallUtils$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 22

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/transsion/dualapp/utils/ResolveInstallUtils$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/dualapp/utils/ResolveInstallUtils;

    iget-object v2, v0, Lcom/transsion/dualapp/utils/ResolveInstallUtils$$ExternalSyntheticLambda0;->f$1:Lcom/transsion/dualapp/utils/ResolveInstallUtils$InstalledCallBack;

    iget-object v3, v0, Lcom/transsion/dualapp/utils/ResolveInstallUtils$$ExternalSyntheticLambda0;->f$2:Landroid/content/Context;

    iget-object v0, v0, Lcom/transsion/dualapp/utils/ResolveInstallUtils$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/ThreadLocal;

    invoke-direct {v1}, Ljava/lang/ThreadLocal;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v4, "profile_user_id"

    invoke-static {v2, v4}, Loneid/a;->getInt(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "recalcInstalledApps for profile: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " begin"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "ResolveInstallUtils"

    invoke-static {v6, v4}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v4, Ljava/util/TreeSet;

    invoke-direct {v4}, Ljava/util/TreeSet;-><init>()V

    sput-object v4, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mInstalledAppTreeSet:Ljava/util/TreeSet;

    sget v4, Lcom/transsion/hubsdk/api/os/TranUserHandle;->$r8$clinit:I

    sget-object v4, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33171:Ljava/lang/String;

    invoke-static {v4}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result v4

    const/4 v8, 0x0

    const/4 v9, 0x0

    if-eqz v4, :cond_0

    invoke-static {}, Lcom/transsion/hubsdk/core/os/TranThubUserHandle;->isSystem()Z

    move-result v4

    goto :goto_1

    :cond_0
    new-array v4, v9, [Ljava/lang/Class;

    sget-object v10, Lcom/transsion/hubsdk/aosp/os/TranAospUserHandle;->sClassName:Ljava/lang/Class;

    const-string v11, "isSystem"

    invoke-static {v10, v11, v4}, Loneid/c;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v10, v9, [Ljava/lang/Object;

    invoke-static {v8, v4, v10}, Loneid/c;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    instance-of v10, v4, Ljava/lang/Boolean;

    if-eqz v10, :cond_1

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    goto :goto_0

    :cond_1
    move v4, v9

    :goto_0
    if-nez v4, :cond_2

    invoke-static {}, Lcom/transsion/hubsdk/aosp/os/TranAospUserHandle;->myUserId()I

    move-result v10

    if-nez v10, :cond_2

    const/4 v4, 0x1

    :cond_2
    :goto_1
    if-nez v4, :cond_3

    const-string v0, "dualapp only suppory in system user."

    invoke-static {v6, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mInstalledAppTreeSet:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->clear()V

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/dualapp/utils/ResolveInstallUtils$InstalledCallBack;

    sget-object v1, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mInstalledAppTreeSet:Ljava/util/TreeSet;

    invoke-interface {v0, v1}, Lcom/transsion/dualapp/utils/ResolveInstallUtils$InstalledCallBack;->onSuccess(Ljava/util/Set;)V

    goto/16 :goto_16

    :cond_3
    const-string v4, "MAYBE_SUPPORT"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v4, -0x1

    const-string v10, "dual_app"

    if-eqz v0, :cond_4

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget-object v11, Lcom/transsion/dualapp/utils/Utils;->sSupportAppsCache:Ljava/util/TreeSet;

    invoke-static {v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getDualMaybeSupportListBlocking()Ljava/util/Set;

    move-result-object v0

    goto/16 :goto_9

    :cond_4
    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->getSupportApps()Ljava/util/Set;

    move-result-object v0

    new-instance v11, Ljava/util/TreeSet;

    invoke-direct {v11, v0}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v12, Ljava/util/HashSet;

    invoke-direct {v12}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v13, "last_support_set"

    invoke-interface {v0, v13, v12}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Loneid/a;->getBoolean(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_7

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    invoke-static {v2, v12}, Lcom/transsion/dualapp/utils/Utils;->isAppInstalled(ILjava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_6

    goto :goto_3

    :cond_6
    move v13, v9

    goto :goto_4

    :cond_7
    :goto_3
    const/4 v13, 0x1

    :goto_4
    if-eqz v13, :cond_5

    invoke-virtual {v11, v12}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_8
    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v12

    invoke-interface {v12}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v12

    new-instance v13, Ljava/util/TreeSet;

    invoke-direct {v13}, Ljava/util/TreeSet;-><init>()V

    if-eqz v12, :cond_f

    invoke-interface {v12}, Ljava/util/Map;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_9

    goto :goto_8

    :cond_9
    invoke-interface {v12}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_a
    :goto_5
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_e

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/Map$Entry;

    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    if-eqz v15, :cond_a

    invoke-virtual {v15, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_a

    instance-of v8, v14, Ljava/lang/Boolean;

    if-eqz v8, :cond_d

    check-cast v14, Ljava/lang/Boolean;

    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_d

    const/16 v8, 0x8

    invoke-virtual {v15, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_b

    goto :goto_7

    :cond_b
    invoke-static {v0, v8}, Lcom/transsion/dualapp/utils/Utils;->checkInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v14

    if-ne v2, v4, :cond_c

    if-eqz v14, :cond_d

    goto :goto_6

    :cond_c
    invoke-static {v2, v8}, Lcom/transsion/dualapp/utils/Utils;->isAppInstalled(ILjava/lang/String;)Z

    move-result v15

    if-eqz v14, :cond_d

    if-eqz v15, :cond_d

    :goto_6
    invoke-virtual {v13, v8}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_d
    :goto_7
    const/4 v8, 0x0

    goto :goto_5

    :cond_e
    invoke-static {v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getDualMaybeSupportListBlocking()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v13, v0}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    :cond_f
    :goto_8
    invoke-virtual {v11, v13}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    move-object v0, v11

    :goto_9
    new-instance v8, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;

    invoke-direct {v8}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;-><init>()V

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v11

    sget-boolean v12, Lcom/transsion/dualapp/Constants;->IS_FPSTART_SUPPORT:Z

    if-eqz v12, :cond_10

    invoke-virtual {v8}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;->getEnrolledFingerprints()Ljava/util/List;

    move-result-object v11

    :cond_10
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v12

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_a
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v15, "apps packageName = "

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v12, v14, v9}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    invoke-virtual {v12, v14, v9}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v15
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v4, v15

    move-object v15, v0

    goto :goto_b

    :catch_0
    const/4 v4, 0x0

    const/4 v15, 0x0

    :goto_b
    if-eqz v15, :cond_1a

    const/16 v17, 0x2

    const/4 v7, 0x3

    :try_start_1
    const-class v0, Landroid/content/pm/PackageManager;

    const-string v9, "getApplicationInfoAsUser"
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_2

    move-object/from16 v20, v13

    :try_start_2
    new-array v13, v7, [Ljava/lang/Class;

    const-class v21, Ljava/lang/String;

    const/16 v19, 0x0

    aput-object v21, v13, v19

    sget-object v21, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v18, 0x1

    aput-object v21, v13, v18

    aput-object v21, v13, v17

    invoke-virtual {v0, v9, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v9, v7, [Ljava/lang/Object;

    const/4 v13, 0x0

    aput-object v14, v9, v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const/4 v13, 0x1

    aput-object v21, v9, v13

    const/16 v13, 0x3e7

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v9, v17

    invoke-virtual {v0, v12, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ApplicationInfo;
    :try_end_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/ClassCastException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_d

    :catch_1
    move-exception v0

    goto :goto_c

    :catch_2
    move-exception v0

    move-object/from16 v20, v13

    :goto_c
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v13, "getApplicationInfoAsUser: "

    invoke-direct {v9, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_d
    iget-boolean v4, v4, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v0, :cond_12

    iget-boolean v0, v0, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v0, :cond_11

    goto :goto_e

    :cond_11
    const/4 v0, 0x0

    goto :goto_f

    :cond_12
    :goto_e
    const/4 v0, 0x1

    :goto_f
    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    invoke-static {v2, v14}, Lcom/transsion/dualapp/utils/Utils;->isAppInstalled(ILjava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_13

    if-nez v4, :cond_13

    goto :goto_10

    :cond_13
    if-eqz v9, :cond_14

    if-nez v4, :cond_14

    if-nez v0, :cond_14

    :goto_10
    move-object/from16 v13, v20

    const/4 v4, -0x1

    const/4 v9, 0x0

    goto/16 :goto_a

    :cond_14
    sget-boolean v0, Lcom/transsion/dualapp/Constants;->IS_FPSTART_SUPPORT:Z

    if-eqz v0, :cond_18

    if-nez v9, :cond_15

    sget-object v0, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mInstalledAppTreeSet:Ljava/util/TreeSet;

    new-instance v4, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;

    iget-object v7, v15, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v7, v12}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v7

    iget-object v13, v15, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const/4 v15, 0x1

    invoke-direct {v4, v7, v13, v15}, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;I)V

    goto :goto_13

    :cond_15
    const/4 v4, 0x1

    const/4 v0, 0x0

    :goto_11
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    if-ge v0, v13, :cond_17

    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;

    iget v13, v13, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;->mBiometricId:I

    sget-object v4, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33161:Ljava/lang/String;

    invoke-virtual {v8, v4}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;

    move-result-object v7

    invoke-interface {v7, v13}, Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;->getAppPackagename(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v4}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;

    move-result-object v4

    invoke-interface {v4, v13}, Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;->getAppUserId(I)I

    move-result v4

    if-ne v4, v2, :cond_16

    iget-object v4, v15, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    const/4 v0, 0x3

    goto :goto_12

    :cond_16
    add-int/lit8 v0, v0, 0x1

    const/4 v4, 0x1

    const/4 v7, 0x3

    goto :goto_11

    :cond_17
    move/from16 v0, v17

    :goto_12
    sget-object v4, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mInstalledAppTreeSet:Ljava/util/TreeSet;

    new-instance v7, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;

    iget-object v13, v15, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v13, v12}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v13

    iget-object v15, v15, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-direct {v7, v13, v15, v0}, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;I)V

    invoke-virtual {v4, v7}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_18
    sget-object v0, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mInstalledAppTreeSet:Ljava/util/TreeSet;

    new-instance v4, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;

    iget-object v7, v15, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v7, v12}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v7

    iget-object v13, v15, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const/4 v15, 0x4

    invoke-direct {v4, v7, v13, v15}, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;I)V

    :goto_13
    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_14
    const/4 v4, -0x1

    if-eq v2, v4, :cond_19

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7, v9}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_19
    const/4 v9, 0x0

    goto :goto_15

    :cond_1a
    move-object/from16 v20, v13

    const/4 v4, -0x1

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x0

    invoke-static {v0, v7, v9}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    :goto_15
    move-object/from16 v13, v20

    goto/16 :goto_a

    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " end , result:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mInstalledAppTreeSet:Ljava/util/TreeSet;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/dualapp/utils/ResolveInstallUtils$InstalledCallBack;

    sget-object v2, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mInstalledAppTreeSet:Ljava/util/TreeSet;

    invoke-interface {v0, v2}, Lcom/transsion/dualapp/utils/ResolveInstallUtils$InstalledCallBack;->onSuccess(Ljava/util/Set;)V

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    :goto_16
    return-void
.end method
