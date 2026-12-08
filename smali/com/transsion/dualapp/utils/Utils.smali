.class public abstract Lcom/transsion/dualapp/utils/Utils;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static cacheUserId:I

.field public static installedList:Landroid/util/ArraySet;

.field public static final mPackageManager:Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;

.field public static sSupportAppsCache:Ljava/util/TreeSet;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    sput-object v0, Lcom/transsion/dualapp/utils/Utils;->sSupportAppsCache:Ljava/util/TreeSet;

    new-instance v0, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;

    invoke-direct {v0}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;-><init>()V

    sput-object v0, Lcom/transsion/dualapp/utils/Utils;->mPackageManager:Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;

    const/4 v0, 0x0

    sput-object v0, Lcom/transsion/dualapp/utils/Utils;->installedList:Landroid/util/ArraySet;

    const/16 v0, -0xa

    sput v0, Lcom/transsion/dualapp/utils/Utils;->cacheUserId:I

    return-void
.end method

.method public static alreadyHasDualProfile()I
    .locals 6

    const-string v0, "getCloudConfig isDualProfile "

    const-string v1, "Utils"

    :try_start_0
    sget v2, Lcom/transsion/hubsdk/api/os/TranUserHandle;->$r8$clinit:I

    sget-object v2, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33111:Ljava/lang/String;

    invoke-static {v2}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/transsion/hubsdk/core/os/TranThubUserHandle;->myUserId()I

    move-result v2

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/transsion/hubsdk/aosp/os/TranAospUserHandle;->myUserId()I

    move-result v2

    :goto_0
    const/high16 v3, -0x80000000

    if-le v2, v3, :cond_4

    const v3, 0x7fffffff

    if-ge v2, v3, :cond_4

    sget-object v3, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33161:Ljava/lang/String;

    invoke-static {v3}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "TranUserManager"

    if-eqz v3, :cond_1

    const-string v3, "TranThubUserManager"

    invoke-static {v4, v3}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lcom/transsion/hubsdk/core/os/TranThubUserManager;

    invoke-direct {v3}, Lcom/transsion/hubsdk/core/os/TranThubUserManager;-><init>()V

    goto :goto_1

    :cond_1
    const-string v3, "TranAospUserManager"

    invoke-static {v4, v3}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lcom/transsion/hubsdk/aosp/os/TranAospUserManager;

    invoke-direct {v3}, Lcom/transsion/hubsdk/aosp/os/TranAospUserManager;-><init>()V

    :goto_1
    invoke-interface {v3, v2}, Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;->getProfiles(I)Ljava/util/ArrayList;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/hubsdk/api/os/TranUserInfo;

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isAtLeastU()Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v4, "android.os.usertype.profile.CLONE"

    iget-object v5, v3, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mUserType:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    goto :goto_2

    :cond_3
    iget-boolean v4, v3, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mIsDualProfile:Z

    :goto_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v4, :cond_2

    iget v2, v3, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getCloudConfig profileId "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/transsion/hubsdk/api/os/TranUserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    goto :goto_6

    :cond_4
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "userId is wrong"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v2

    goto :goto_3

    :catch_1
    move-exception v2

    goto :goto_4

    :goto_3
    const-string v3, "getDualProfile: Unexpected exception"

    goto :goto_5

    :goto_4
    const-string v3, "getDualProfile: SecurityException - permission level not satisfied"

    :goto_5
    invoke-static {v1, v3, v2}, Loneid/c;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    :cond_5
    const/4 v2, 0x0

    :goto_6
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getCloudConfig mUserHandle "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v2, :cond_7

    sget-object v3, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33141:Ljava/lang/String;

    invoke-static {v3}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "TranUserHandleManager"

    if-eqz v3, :cond_6

    const-string v3, "TranThubUserHandleManager"

    invoke-static {v4, v3}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lcom/transsion/hubsdk/core/os/TranThubUserHandleManager;

    invoke-direct {v3}, Lcom/transsion/hubsdk/core/os/TranThubUserHandleManager;-><init>()V

    goto :goto_7

    :cond_6
    const-string v3, "TranAospUserHandleManager"

    invoke-static {v4, v3}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lokhttp3/Cookie$Companion;

    invoke-direct {v3}, Lokhttp3/Cookie$Companion;-><init>()V

    :goto_7
    invoke-interface {v3, v2}, Lcom/transsion/hubsdk/interfaces/os/ITranUserHandleManagerAdapter;->getUserIdentifier(Landroid/os/UserHandle;)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_7
    const/4 v0, -0x1

    return v0
.end method

.method public static appInstalled(ILjava/lang/CharSequence;)Z
    .locals 3

    sget-object v0, Lcom/transsion/dualapp/utils/Utils;->installedList:Landroid/util/ArraySet;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/transsion/dualapp/utils/Utils;->cacheUserId:I

    if-ne v0, p0, :cond_0

    sget-object p0, Lcom/transsion/dualapp/utils/Utils;->installedList:Landroid/util/ArraySet;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_0
    sput p0, Lcom/transsion/dualapp/utils/Utils;->cacheUserId:I

    sget-object v0, Lcom/transsion/dualapp/utils/Utils;->mPackageManager:Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33182:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;->getInstalledPackagesAsUser(I)Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    :cond_1
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    sput-object v1, Lcom/transsion/dualapp/utils/Utils;->installedList:Landroid/util/ArraySet;

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    sget-object v1, Lcom/transsion/dualapp/utils/Utils;->installedList:Landroid/util/ArraySet;

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/PackageInfo;

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    sget-object p0, Lcom/transsion/dualapp/utils/Utils;->installedList:Landroid/util/ArraySet;

    :goto_1
    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_3
    :goto_2
    return v0
.end method

.method public static checkInstalled(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    return v1
.end method

.method public static choiceByOSType(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lcom/transsion/widgetslib/util/Utils;->getOsType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p0

    :cond_0
    const-string v1, "itel"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object p2

    :cond_1
    const-string p2, "xos"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    move-object p0, p1

    :cond_2
    return-object p0
.end method

.method public static deletePackageAsUser(Ljava/lang/CharSequence;I)Z
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "deletePackageAsUser package: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " for user: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Utils"

    invoke-static {v1, v0}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    sget-object v0, Lcom/transsion/dualapp/utils/Utils;->mPackageManager:Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p0, :cond_1

    const/high16 v2, -0x80000000

    if-le p1, v2, :cond_0

    const v2, 0x7fffffff

    if-ge p1, v2, :cond_0

    sget-object v2, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33161:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;

    move-result-object v0

    new-instance v2, Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    invoke-interface {v0, p0, v2, p1}, Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;->deletePackageAsUser(Ljava/lang/String;Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;I)V

    const/4 p0, 0x1

    return p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "userId is wrong"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "package name should not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "deletePackageAsUser "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static getCurrentSystemApps(Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;IZ)Ljava/util/HashSet;
    .locals 4

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    if-ltz p1, :cond_3

    const v1, 0x7fffffff

    if-ge p1, v1, :cond_3

    sget-object v1, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33211:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;->getInstalledApplicationsAsUser(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ApplicationInfo;

    iget v3, v2, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_0

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const v1, 0xc2200

    invoke-static {p0, p1, v1}, Lcom/transsion/dualapp/utils/Utils;->getLaunchableApps(Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;II)Ljava/util/HashSet;

    move-result-object p0

    if-eqz p2, :cond_2

    invoke-interface {v0, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    :cond_2
    invoke-interface {v0, p0}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    :goto_1
    return-object v0

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "userId is wrong"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getLaunchableApps(Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;II)Ljava/util/HashSet;
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, p2, p1, v0}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;->queryIntentActivitiesAsUser(IILandroid/content/Intent;)Ljava/util/List;

    move-result-object p0

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/pm/ResolveInfo;

    iget-object p2, p2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p2, p2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public static getSupportApps()Ljava/util/Set;
    .locals 4

    sget-boolean v0, Lcom/transsion/dualapp/service/CloudEventService;->sCloudRefresh:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/transsion/dualapp/utils/Utils;->sSupportAppsCache:Ljava/util/TreeSet;

    return-object v0

    :cond_0
    sget-object v0, Lcom/transsion/dualapp/DualAppApplication;->sContext:Lcom/transsion/dualapp/DualAppApplication;

    invoke-static {v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v0

    new-instance v1, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportListBlocking$1;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportListBlocking$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1}, Loneid/c;->runBlocking$default(Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    sget-object v1, Lcom/transsion/dualapp/DualAppApplication;->sContext:Lcom/transsion/dualapp/DualAppApplication;

    invoke-static {v1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getDualNotSupportedListBlocking()Ljava/util/ArrayList;

    move-result-object v1

    new-instance v2, Ljava/util/TreeSet;

    invoke-direct {v2}, Ljava/util/TreeSet;-><init>()V

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    invoke-interface {v2, v1}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isTabletDevice()Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    const-string v1, "com.viber.voip"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {v2, v1}, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z

    :cond_1
    sget-object v0, Lcom/transsion/dualapp/utils/Utils;->sSupportAppsCache:Ljava/util/TreeSet;

    const-string v1, "last_support_set"

    if-eqz v0, :cond_2

    sget-object v0, Lcom/transsion/dualapp/DualAppApplication;->sContext:Lcom/transsion/dualapp/DualAppApplication;

    sget-object v3, Lcom/transsion/dualapp/utils/Utils;->sSupportAppsCache:Ljava/util/TreeSet;

    invoke-static {v0}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/transsion/dualapp/DualAppApplication;->sContext:Lcom/transsion/dualapp/DualAppApplication;

    invoke-static {v0}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    goto :goto_0

    :goto_1
    const/4 v0, 0x0

    sput-boolean v0, Lcom/transsion/dualapp/service/CloudEventService;->sCloudRefresh:Z

    sput-object v2, Lcom/transsion/dualapp/utils/Utils;->sSupportAppsCache:Ljava/util/TreeSet;

    return-object v2
.end method

.method public static getSystemAppsToRestore(Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;)Ljava/util/HashSet;
    .locals 4

    const/4 v0, 0x0

    invoke-static {p0, v0, v0}, Lcom/transsion/dualapp/utils/Utils;->getCurrentSystemApps(Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;IZ)Ljava/util/HashSet;

    move-result-object p0

    sget-object v1, Lcom/transsion/dualapp/DualAppApplication;->sContext:Lcom/transsion/dualapp/DualAppApplication;

    invoke-static {v1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v1

    new-instance v2, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppListBlocking$1;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v3}, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppListBlocking$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2}, Loneid/c;->runBlocking$default(Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-interface {p0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    sget-object v1, Lcom/transsion/dualapp/DualAppApplication;->sContext:Lcom/transsion/dualapp/DualAppApplication;

    invoke-static {v1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getDualNotSupportedListBlocking()Ljava/util/ArrayList;

    move-result-object v1

    new-instance v2, Lcom/transsion/dualapp/utils/Utils$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/transsion/dualapp/utils/Utils$$ExternalSyntheticLambda0;-><init>(Ljava/util/HashSet;I)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->forEach(Ljava/util/function/Consumer;)V

    return-object p0
.end method

.method public static installExistingPackageAsUser(Ljava/lang/CharSequence;I)Z
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "installExistingPackageAsUser package: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " for user: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Utils"

    invoke-static {v1, v0}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    :try_start_0
    sget-object v2, Lcom/transsion/dualapp/utils/Utils;->mPackageManager:Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p0, :cond_2

    if-ltz p1, :cond_1

    const v3, 0x7fffffff

    if-ge p1, v3, :cond_1

    sget-object v3, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33161:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;

    move-result-object v2

    invoke-interface {v2, p0, p1}, Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;->installExistingPackageAsUser(Ljava/lang/String;I)I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    move v0, p1

    :cond_0
    return v0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "userId is wrong"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "package name should not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "installExistingPackageAsUser "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public static isAppInstalled(ILjava/lang/String;)Z
    .locals 3

    sget-object v0, Lcom/transsion/dualapp/utils/Utils;->mPackageManager:Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33182:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;->getInstalledPackagesAsUser(I)Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/PackageInfo;

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0
.end method

.method public static isAtLeastU()Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isServiceWorked(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    const v0, 0x7fffffff

    invoke-virtual {p0, v0}, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$RunningServiceInfo;

    iget-object v2, v2, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static isTabletDevice()Z
    .locals 2

    const-string v0, "ro.build.characteristics"

    invoke-static {v0}, Loneid/c;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "tablet"

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    .locals 2

    :try_start_0
    sget-object v0, Lcom/transsion/dualapp/utils/Utils;->mPackageManager:Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v1, -0x80000000

    if-le p2, v1, :cond_0

    const v1, 0x7fffffff

    if-ge p2, v1, :cond_0

    sget-object v1, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33161:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;

    move-result-object v0

    invoke-interface {v0, p0, p1, p2}, Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "userId is wrong"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "setComponentEnabledSetting e :"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Utils"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
