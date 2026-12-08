.class public final synthetic Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda0;->$r8$classId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    iget p0, p0, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda0;->$r8$classId:I

    const/16 v0, 0x270f

    const-string v1, "Athena SDK isAthenaEnable = false"

    const/4 v2, 0x0

    packed-switch p0, :pswitch_data_0

    goto/16 :goto_f

    :pswitch_0
    sget-object p0, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/transsion/ga/AthenaAnalytics;->g()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-static {v1}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    goto/16 :goto_c

    :cond_0
    new-instance p0, Lcom/transsion/athena/data/TrackData;

    invoke-direct {p0}, Lcom/transsion/athena/data/TrackData;-><init>()V

    sget-object v1, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    sget-object v1, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    const-string v3, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    invoke-virtual {v1, v3}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v1, :cond_1

    move v1, v4

    goto :goto_0

    :cond_1
    move v1, v5

    :goto_0
    if-eqz v1, :cond_2

    sget-object v1, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-static {v1, v5}, Loneid/a;->a(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    const-string v6, "iid"

    invoke-virtual {p0, v6, v1}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-static {v1, v4}, Loneid/a;->a(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    const-string v6, "iid2"

    invoke-virtual {p0, v6, v1}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    sget-object v1, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-virtual {v1, v3}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_3

    move v1, v4

    goto :goto_1

    :cond_3
    move v1, v5

    :goto_1
    const-string v6, "isd2"

    const-string v7, "isd"

    if-eqz v1, :cond_4

    sget-object v1, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-static {v1, v4}, Loneid/a;->b(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v7, v1}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    const/4 v8, 0x2

    invoke-static {v1, v8}, Loneid/a;->b(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v6, v1}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    sget-object v1, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-virtual {v1, v3}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_5

    move v1, v4

    goto :goto_2

    :cond_5
    move v1, v5

    :goto_2
    if-eqz v1, :cond_6

    sget-object v1, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-static {v1}, Loneid/a;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v8, "aid"

    invoke-virtual {p0, v8, v1}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    :try_start_0
    new-instance v8, Ljava/io/FileInputStream;

    new-instance v9, Ljava/io/File;

    const-string v10, "proc/rid"

    invoke-direct {v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v8, v9}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    new-array v2, v4, [B

    :goto_3
    invoke-virtual {v8, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_8

    invoke-static {v2}, Loneid/c;->c([B)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p0

    move-object v2, v8

    goto :goto_4

    :catch_0
    move-object v2, v8

    goto :goto_6

    :catchall_1
    move-exception p0

    :goto_4
    if-eqz v2, :cond_7

    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_5

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :cond_7
    :goto_5
    throw p0

    :catch_2
    :goto_6
    if-eqz v2, :cond_9

    move-object v8, v2

    :cond_8
    :try_start_3
    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_7

    :catch_3
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :cond_9
    :goto_7
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_a

    const-string v1, ""

    goto :goto_8

    :cond_a
    invoke-static {v1}, Loneid/a;->EncoderByAlgorithm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_8
    const-string v2, "chip"

    invoke-virtual {p0, v2, v1}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Loneid/a;->c()Ljava/lang/String;

    move-result-object v1

    const-string v2, "sn"

    invoke-virtual {p0, v2, v1}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_4
    sget-object v1, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    const-string v2, "telephony_subscription_service"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SubscriptionManager;

    invoke-virtual {v1}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_f

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_f

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/SubscriptionInfo;

    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v8

    if-nez v8, :cond_d

    sget-object v8, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    sget-object v8, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-virtual {v8, v3}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v8

    if-nez v8, :cond_c

    move v8, v4

    goto :goto_a

    :cond_c
    move v8, v5

    :goto_a
    if-eqz v8, :cond_d

    sget-object v8, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v2

    invoke-static {v8, v2}, Loneid/a;->b(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v7, v2}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9

    :cond_d
    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v8

    if-ne v8, v4, :cond_b

    sget-object v8, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    sget-object v8, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-virtual {v8, v3}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v8

    if-nez v8, :cond_e

    move v8, v4

    goto :goto_b

    :cond_e
    move v8, v5

    :goto_b
    if-eqz v8, :cond_b

    sget-object v8, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v2

    invoke-static {v8, v2}, Loneid/a;->b(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v6, v2}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_9

    :catch_4
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :cond_f
    int-to-long v0, v0

    invoke-static {v0, v1}, Lcom/transsion/ga/AthenaAnalytics;->getInstance(J)Lcom/transsion/ga/AthenaAnalytics;

    move-result-object v2

    const-string v3, "device"

    invoke-virtual {v2, v3, p0, v0, v1}, Lcom/transsion/ga/AthenaAnalytics;->track(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V

    :goto_c
    return-void

    :pswitch_1
    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->getSupportApps()Ljava/util/Set;

    return-void

    :pswitch_2
    sget-wide v3, Lcom/transsion/ga/AthenaAnalytics;->g:J

    const-wide/16 v5, 0x0

    cmp-long p0, v3, v5

    if-lez p0, :cond_12

    sget-object p0, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/transsion/ga/AthenaAnalytics;->g()Z

    move-result v3

    if-nez v3, :cond_10

    invoke-static {v1}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    goto :goto_e

    :cond_10
    sget-object v1, Lcom/transsion/athena/data/athena;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_11
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-eq v4, v0, :cond_11

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-long v3, v3

    const-string v5, "app_launch"

    invoke-virtual {p0, v5, v2, v3, v4}, Lcom/transsion/ga/AthenaAnalytics;->track(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V

    goto :goto_d

    :cond_12
    :goto_e
    return-void

    :goto_f
    sget-object p0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    :try_start_5
    sget-object v0, Loneid/a;->b:Lcom/transsion/athena/taaneh/aatnhe$aethna;

    if-nez v0, :cond_13

    new-instance v0, Lcom/transsion/athena/taaneh/aatnhe$aethna;

    invoke-direct {v0}, Lcom/transsion/athena/taaneh/aatnhe$aethna;-><init>()V

    sput-object v0, Loneid/a;->b:Lcom/transsion/athena/taaneh/aatnhe$aethna;

    :cond_13
    new-instance v0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    if-eqz p0, :cond_14

    sget-object v1, Loneid/a;->b:Lcom/transsion/athena/taaneh/aatnhe$aethna;

    invoke-virtual {p0, v0, v1}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_10

    :catch_5
    move-exception p0

    sget-object v0, Lcom/transsion/athena/taaneh/aethna;->a:Lcom/transsion/core/log/ObjectLogUtils;

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :cond_14
    :goto_10
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
