.class public final Lcom/transsion/dualapp/utils/Athena;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static volatile mAthena:Lcom/transsion/dualapp/utils/Athena;


# instance fields
.field public final mAthenaAnalytics:Lcom/transsion/ga/AthenaAnalytics;

.field public final mContext:Landroid/content/Context;

.field public mIsUserExperienceOn:Z

.field public final mUserExperienceObserver:Lcom/transsion/dualapp/utils/Athena$1;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/transsion/dualapp/utils/Athena$1;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/transsion/dualapp/utils/Athena$1;-><init>(Ljava/lang/Object;Landroid/os/Handler;I)V

    iput-object v0, p0, Lcom/transsion/dualapp/utils/Athena;->mUserExperienceObserver:Lcom/transsion/dualapp/utils/Athena$1;

    iput-object p1, p0, Lcom/transsion/dualapp/utils/Athena;->mContext:Landroid/content/Context;

    const-string v0, "DualApp"

    if-eqz p1, :cond_a

    sget-object v1, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    if-nez v1, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    :cond_0
    sput-boolean v2, Lcom/transsion/athena/config/data/model/ehanat;->p:Z

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/transsion/athena/config/data/model/ehanat;->s:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    sput-object v0, Lcom/transsion/athena/config/data/model/ehanat;->s:Ljava/lang/String;

    :goto_0
    sget v0, Lcom/transsion/athena/data/athena;->a:I

    if-eqz v0, :cond_2

    const-string v0, "The host appId has been set 2 times"

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    :cond_2
    const/16 v0, 0x2172

    sput v0, Lcom/transsion/athena/data/athena;->a:I

    int-to-long v0, v0

    sget-object v3, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    if-nez v3, :cond_3

    goto :goto_2

    :cond_3
    sget-wide v3, Lcom/transsion/ga/AthenaAnalytics;->g:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_4

    goto :goto_1

    :cond_4
    sput-wide v0, Lcom/transsion/ga/AthenaAnalytics;->g:J

    :goto_1
    sget-object v3, Lcom/transsion/ga/AthenaAnalytics;->k:Lcom/transsion/ga/athena;

    if-nez v3, :cond_5

    new-instance v3, Lcom/transsion/ga/athena;

    invoke-direct {v3}, Lcom/transsion/ga/athena;-><init>()V

    sput-object v3, Lcom/transsion/ga/AthenaAnalytics;->k:Lcom/transsion/ga/athena;

    sget-wide v4, Lcom/transsion/ga/AthenaAnalytics;->g:J

    iput-wide v4, v3, Lcom/transsion/ga/athena;->k:J

    sget-object v3, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    check-cast v3, Landroid/app/Application;

    sget-object v4, Lcom/transsion/ga/AthenaAnalytics;->k:Lcom/transsion/ga/athena;

    invoke-virtual {v3, v4}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    goto :goto_2

    :cond_5
    sget-wide v4, Lcom/transsion/ga/AthenaAnalytics;->g:J

    iput-wide v4, v3, Lcom/transsion/ga/athena;->k:J

    :goto_2
    sget-object v3, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    sget-object v4, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    if-nez v4, :cond_7

    const-class v4, Lcom/transsion/ga/enatha;

    monitor-enter v4

    :try_start_0
    sget-object v5, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    if-nez v5, :cond_6

    new-instance v5, Lcom/transsion/ga/enatha;

    invoke-direct {v5, v3, v2}, Lcom/transsion/ga/enatha;-><init>(Landroid/content/Context;I)V

    sput-object v5, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    :cond_6
    monitor-exit v4

    goto :goto_3

    :catchall_0
    move-exception p0

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_7
    :goto_3
    sget v3, Lcom/transsion/ga/AthenaAnalytics;->f:I

    const/4 v4, -0x1

    const/4 v5, 0x1

    if-ne v3, v4, :cond_9

    :try_start_1
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->processName:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_4

    :catch_0
    move-exception v3

    :try_start_2
    sget-object v4, Lcom/transsion/athena/taaneh/aethna;->a:Lcom/transsion/core/log/ObjectLogUtils;

    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    const-string v3, ""

    :goto_4
    const/4 v4, 0x0

    :try_start_3
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    if-nez v6, :cond_8

    move-object v3, v4

    :cond_8
    :try_start_4
    invoke-static {}, Landroid/app/Application;->getProcessName()Ljava/lang/String;

    move-result-object v4
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_5

    :catch_1
    move-exception v6

    :try_start_5
    sget-object v7, Lcom/transsion/athena/taaneh/aethna;->a:Lcom/transsion/core/log/ObjectLogUtils;

    invoke-static {v6}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :goto_5
    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_6

    :catch_2
    move v3, v5

    :goto_6
    xor-int/2addr v3, v5

    sput v3, Lcom/transsion/ga/AthenaAnalytics;->f:I

    sget v3, Lcom/transsion/ga/AthenaAnalytics;->f:I

    if-nez v3, :cond_9

    sget-object v3, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    :cond_9
    const/16 v3, 0x270f

    int-to-long v3, v3

    invoke-static {v3, v4}, Lcom/transsion/ga/AthenaAnalytics;->getInstance(J)Lcom/transsion/ga/AthenaAnalytics;

    invoke-static {v0, v1}, Lcom/transsion/ga/AthenaAnalytics;->getInstance(J)Lcom/transsion/ga/AthenaAnalytics;

    :try_start_6
    invoke-static {v2, p1}, Lcom/transsion/sdk/oneid/OneID;->init(ILandroid/content/Context;)V

    sput-boolean v5, Loneid/a;->b:Z
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_7

    :catch_3
    move-exception p1

    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :goto_7
    sget-object p1, Lcom/transsion/athena/taaneh/anehat;->a:Ljava/lang/String;

    :try_start_7
    const-string p1, "com.tencent.mmkv.MMKV"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_7
    .catch Ljava/lang/ClassNotFoundException; {:try_start_7 .. :try_end_7} :catch_4

    :catch_4
    const-string p1, "The CodeTable module is closed"

    invoke-static {p1}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/transsion/ga/AthenaAnalytics;->getInstance(J)Lcom/transsion/ga/AthenaAnalytics;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/dualapp/utils/Athena;->mAthenaAnalytics:Lcom/transsion/ga/AthenaAnalytics;

    iget-object p1, p0, Lcom/transsion/dualapp/utils/Athena;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "user_experience"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/transsion/dualapp/utils/Athena;->mUserExperienceObserver:Lcom/transsion/dualapp/utils/Athena$1;

    invoke-virtual {v0, v1, v5, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "itel_user_analysis_enable"

    invoke-static {v0}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0, v5, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    invoke-virtual {p0}, Lcom/transsion/dualapp/utils/Athena;->toggleAthena()V

    return-void

    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "The parameter is illegal."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/Athena;
    .locals 2

    sget-object v0, Lcom/transsion/dualapp/utils/Athena;->mAthena:Lcom/transsion/dualapp/utils/Athena;

    if-nez v0, :cond_1

    const-class v0, Lcom/transsion/dualapp/utils/Athena;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/transsion/dualapp/utils/Athena;->mAthena:Lcom/transsion/dualapp/utils/Athena;

    if-nez v1, :cond_0

    new-instance v1, Lcom/transsion/dualapp/utils/Athena;

    invoke-direct {v1, p0}, Lcom/transsion/dualapp/utils/Athena;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/transsion/dualapp/utils/Athena;->mAthena:Lcom/transsion/dualapp/utils/Athena;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    sget-object p0, Lcom/transsion/dualapp/utils/Athena;->mAthena:Lcom/transsion/dualapp/utils/Athena;

    return-object p0
.end method

.method public static getOsVersion()Ljava/lang/String;
    .locals 2

    const-string v0, "ro.tranos.version"

    invoke-static {v0}, Loneid/c;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "ro.os_product.version"

    invoke-static {v0}, Loneid/c;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public static trackDualAppStatus(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 3

    invoke-static {}, Landroid/app/ActivityManager;->isUserAMonkey()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :try_start_0
    new-instance v0, Lcom/transsion/athena/data/TrackData;

    invoke-direct {v0}, Lcom/transsion/athena/data/TrackData;-><init>()V

    const-string v1, "app_name"

    invoke-virtual {v0, v1, p1}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "_app_switch"

    iget-object v1, v0, Lcom/transsion/athena/data/TrackData;->a:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_2
    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :goto_0
    invoke-static {p0}, Lcom/transsion/dualapp/utils/Athena;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/Athena;

    move-result-object p0

    iget-object p0, p0, Lcom/transsion/dualapp/utils/Athena;->mAthenaAnalytics:Lcom/transsion/ga/AthenaAnalytics;

    const-string p1, "dualapp_app_status"

    const-wide v1, 0xc75d12b903L

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/transsion/ga/AthenaAnalytics;->track(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception p0

    const-string p1, "Athena"

    const-string p2, "tracePageExposure: "

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method public final toggleAthena()V
    .locals 4

    iget-object v0, p0, Lcom/transsion/dualapp/utils/Athena;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "user_experience"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const/4 v3, 0x1

    if-eq v1, v3, :cond_0

    const-string v1, "itel_user_analysis_enable"

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v3, :cond_1

    :cond_0
    move v2, v3

    :cond_1
    iput-boolean v2, p0, Lcom/transsion/dualapp/utils/Athena;->mIsUserExperienceOn:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "user_experience : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/transsion/dualapp/utils/Athena;->mIsUserExperienceOn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Athena"

    invoke-static {v1, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    iget-boolean p0, p0, Lcom/transsion/dualapp/utils/Athena;->mIsUserExperienceOn:Z

    invoke-static {p0}, Lcom/transsion/ga/AthenaAnalytics;->enable(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ""

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Loneid/c;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public final trackDualAppToggle()V
    .locals 5

    iget-boolean v0, p0, Lcom/transsion/dualapp/utils/Athena;->mIsUserExperienceOn:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->getSupportApps()Ljava/util/Set;

    move-result-object v1

    check-cast v1, Ljava/util/TreeSet;

    invoke-virtual {v1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "dual_app"

    invoke-static {v3, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/transsion/dualapp/utils/Athena;->mContext:Landroid/content/Context;

    invoke-static {v4, v3}, Loneid/a;->getBoolean(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "pkg"

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    const-string v0, "os_v"

    invoke-static {}, Lcom/transsion/dualapp/utils/Athena;->getOsVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "bp_v"

    const-string v1, "1.0"

    invoke-virtual {p0, v0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/transsion/athena/data/TrackData;

    invoke-direct {v0}, Lcom/transsion/athena/data/TrackData;-><init>()V

    const-string v1, "eparam"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p0}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;ILandroid/os/Bundle;)V

    const-wide v1, 0xc75d12b901L

    invoke-static {v1, v2}, Lcom/transsion/ga/AthenaAnalytics;->getInstance(J)Lcom/transsion/ga/AthenaAnalytics;

    move-result-object p0

    const-string v3, "app_db_open_status"

    invoke-virtual {p0, v3, v0, v1, v2}, Lcom/transsion/ga/AthenaAnalytics;->track(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V

    return-void
.end method
