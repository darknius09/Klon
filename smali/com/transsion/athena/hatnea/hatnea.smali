.class public final Lcom/transsion/athena/hatnea/hatnea;
.super Lcom/transsion/athena/hatnea/anateh;
.source "SourceFile"


# instance fields
.field public final c:Z

.field public final d:Ljava/lang/String;

.field public final e:Ljava/util/List;

.field public final f:Landroid/util/SparseArray;

.field public g:Z


# direct methods
.method public constructor <init>(Landroid/os/Handler;Ljava/lang/String;Ljava/util/ArrayList;ZLandroid/util/SparseArray;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/transsion/athena/hatnea/anateh;-><init>(Landroid/os/Handler;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/transsion/athena/hatnea/hatnea;->g:Z

    iput-object p2, p0, Lcom/transsion/athena/hatnea/hatnea;->d:Ljava/lang/String;

    iput-object p3, p0, Lcom/transsion/athena/hatnea/hatnea;->e:Ljava/util/List;

    iput-boolean p4, p0, Lcom/transsion/athena/hatnea/hatnea;->c:Z

    iput-object p5, p0, Lcom/transsion/athena/hatnea/hatnea;->f:Landroid/util/SparseArray;

    return-void
.end method

.method public static a(Lcom/transsion/athena/config/data/model/athena;Ljava/lang/String;Z)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    :try_start_0
    invoke-static {}, Lcom/transsion/athena/taaneh/anehat;->a()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 60
    sget-object p2, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 61
    invoke-static {p2}, Loneid/a;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    :cond_0
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    rem-int/lit8 p2, p2, 0x1e

    mul-int/lit8 p2, p2, 0x3c

    mul-int/lit16 p2, p2, 0x3e8

    goto :goto_0

    :cond_1
    const p2, 0x1b7740

    goto :goto_0

    :catch_0
    move-exception p0

    goto :goto_1

    :cond_2
    move p2, v0

    .line 62
    :goto_0
    iput-object p1, p0, Lcom/transsion/athena/config/data/model/athena;->g:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 63
    iput-wide v1, p0, Lcom/transsion/athena/config/data/model/athena;->d:J

    .line 64
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    int-to-long p1, p2

    add-long/2addr v1, p1

    invoke-virtual {p0, v1, v2}, Lcom/transsion/athena/config/data/model/athena;->b(J)V

    .line 65
    sget-object p1, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 66
    invoke-static {p1}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object p1

    invoke-virtual {p1, p0, v0}, Landroidx/core/view/MenuHostHelper;->a(Lcom/transsion/athena/config/data/model/athena;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :goto_1
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Handle pull config exception after upload : %s"

    invoke-static {p2, p1}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p1, "handlePullConfig"

    invoke-static {p1, p0}, Lcom/transsion/ga/anateh;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    :goto_2
    return-void
.end method

.method public static a(Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 6

    .line 168
    const-string v0, "_ext"

    if-eqz p0, :cond_5

    if-eqz p2, :cond_4

    :try_start_0
    invoke-virtual {p2}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-lez v1, :cond_4

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    :cond_0
    invoke-virtual {p2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    array-length p2, p2

    const/16 v2, 0x7d0

    if-le p2, v2, :cond_3

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "custom param is too long,limit is 2000 bytes(now is %d bytes)"

    const/4 v3, 0x1

    :try_start_1
    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v4, 0x0

    aput-object p2, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "errorMsg"

    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_2

    :cond_4
    :goto_1
    const-string p2, "eparam"

    :try_start_2
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    :goto_2
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Insert common params exception : %s"

    invoke-static {p1, p0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5
    :goto_3
    return-void
.end method


# virtual methods
.method public final a(JLjava/lang/String;)Landroid/util/Pair;
    .locals 24

    move-object/from16 v1, p0

    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    iget-object v0, v1, Lcom/transsion/athena/hatnea/hatnea;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    move v0, v4

    move v5, v0

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_16

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/transsion/athena/data/AppIdData;

    iget-object v7, v6, Lcom/transsion/athena/data/AppIdData;->f:Ljava/lang/String;

    iget-object v8, v1, Lcom/transsion/athena/hatnea/hatnea;->d:Ljava/lang/String;

    invoke-static {v7, v8}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v7

    iget v8, v6, Lcom/transsion/athena/data/AppIdData;->a:I

    invoke-virtual {v7, v8}, Lcom/transsion/athena/aethna/athena;->b(I)Lcom/transsion/athena/config/data/model/athena;

    move-result-object v7

    const/4 v8, 0x0

    if-eqz v7, :cond_1

    .line 1
    iget-object v7, v7, Lcom/transsion/athena/config/data/model/athena;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    goto :goto_1

    :cond_1
    move-object v7, v8

    .line 2
    :goto_1
    invoke-static {v7}, Loneid/c;->b(Ljava/util/List;)Z

    move-result v9

    if-eqz v9, :cond_13

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move v9, v5

    move v5, v0

    :cond_2
    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/transsion/athena/config/data/model/TidConfigBean;

    .line 3
    iget-object v0, v10, Lcom/transsion/athena/config/data/model/TidConfigBean;->c:Lcom/transsion/athena/config/data/model/aatnhe;

    .line 4
    iget-wide v11, v0, Lcom/transsion/athena/config/data/model/aatnhe;->i:J

    .line 5
    invoke-virtual {v0}, Lcom/transsion/athena/config/data/model/aatnhe;->i()J

    move-result-wide v13

    const-wide/16 v15, -0x1

    cmp-long v17, v11, v15

    if-eqz v17, :cond_d

    cmp-long v15, v13, v15

    if-nez v15, :cond_3

    goto/16 :goto_b

    :cond_3
    sub-long v11, p1, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->abs(J)J

    move-result-wide v11

    cmp-long v11, v11, v13

    const/4 v12, 0x1

    if-ltz v11, :cond_4

    move v11, v12

    goto :goto_3

    :cond_4
    move v11, v4

    .line 6
    :goto_3
    iget v13, v0, Lcom/transsion/athena/config/data/model/aatnhe;->j:I

    if-lez v13, :cond_5

    .line 7
    iget v14, v0, Lcom/transsion/athena/config/data/model/aatnhe;->k:I

    if-gt v13, v14, :cond_5

    move v13, v12

    goto :goto_4

    :cond_5
    move v13, v4

    .line 8
    :goto_4
    iget v0, v0, Lcom/transsion/athena/config/data/model/aatnhe;->e:I

    if-eqz v0, :cond_c

    if-ne v0, v12, :cond_b

    .line 9
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 10
    :try_start_0
    invoke-static {v0}, Loneid/a;->c(Landroid/content/Context;)Z

    move-result v14

    if-nez v14, :cond_6

    goto :goto_7

    :cond_6
    const-string v14, "connectivity"

    invoke-virtual {v0, v14}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 11
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v14

    if-eqz v14, :cond_7

    invoke-virtual {v0, v14}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v14

    if-eqz v14, :cond_7

    invoke-virtual {v14, v12}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v14

    goto :goto_5

    :cond_7
    move v14, v4

    :goto_5
    if-nez v14, :cond_9

    .line 12
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v14

    if-eqz v14, :cond_8

    invoke-virtual {v0, v14}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v14, 0x3

    invoke-virtual {v0, v14}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    :cond_8
    move v0, v4

    :goto_6
    if-eqz v0, :cond_a

    :cond_9
    move v0, v12

    goto :goto_8

    :catch_0
    :cond_a
    :goto_7
    move v0, v4

    :goto_8
    if-eqz v0, :cond_b

    goto :goto_9

    :cond_b
    move v0, v4

    goto :goto_a

    :cond_c
    :goto_9
    move v0, v12

    :goto_a
    if-eqz v0, :cond_d

    if-nez v11, :cond_e

    if-eqz v13, :cond_d

    goto :goto_c

    :cond_d
    :goto_b
    move v12, v4

    :cond_e
    :goto_c
    if-nez v12, :cond_f

    goto/16 :goto_2

    .line 13
    :cond_f
    iget-boolean v0, v1, Lcom/transsion/athena/hatnea/hatnea;->c:Z

    if-eqz v0, :cond_10

    .line 14
    :try_start_1
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 15
    invoke-static {v0}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v0

    .line 16
    iget-wide v11, v10, Lcom/transsion/athena/config/data/model/TidConfigBean;->a:J

    .line 17
    new-instance v13, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;

    const/4 v14, 0x5

    invoke-direct {v13, v14}, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-virtual {v0, v11, v12, v13}, Landroidx/core/view/MenuHostHelper;->a(JLcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_d

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    const-string v12, "Upload 1.x events exception : %s"

    invoke-static {v12, v11}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v11, "checkUploadFile"

    invoke-static {v11, v0}, Lcom/transsion/ga/anateh;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 18
    :cond_10
    :goto_d
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 19
    invoke-static {v0}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v11

    .line 20
    iget-wide v12, v10, Lcom/transsion/athena/config/data/model/TidConfigBean;->a:J

    const v10, 0xe1000

    sub-int v22, v10, v5

    rsub-int v0, v9, 0x7d0

    .line 21
    monitor-enter v11

    .line 22
    :try_start_2
    iget-object v14, v11, Landroidx/core/view/MenuHostHelper;->mMenuProviders:Ljava/lang/Object;

    move-object/from16 v16, v14

    check-cast v16, Lcom/transsion/athena/data/anateh/anehat;

    move-wide/from16 v17, v12

    move-wide/from16 v19, p1

    move-object/from16 v21, p3

    move/from16 v23, v0

    invoke-virtual/range {v16 .. v23}, Lcom/transsion/athena/data/anateh/anehat;->a(JJLjava/lang/String;II)Lcom/transsion/athena/data/anehat;

    move-result-object v0
    :try_end_2
    .catch Lcom/transsion/ga/anateh; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v11

    goto :goto_e

    :catchall_0
    move-exception v0

    goto :goto_f

    :catch_2
    move-exception v0

    :try_start_3
    sget v12, Lcom/transsion/ga/anateh;->$r8$clinit:I

    .line 23
    sget-object v12, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    .line 24
    invoke-virtual {v12, v0}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v11

    move-object v0, v8

    :goto_e
    if-eqz v0, :cond_2

    .line 25
    invoke-virtual {v2, v6}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_11

    invoke-virtual {v2, v6}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    :cond_11
    iget-object v11, v6, Lcom/transsion/athena/data/AppIdData;->e:Ljava/util/ArrayList;

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v11, v0, Lcom/transsion/athena/data/anehat;->f:I

    add-int/2addr v9, v11

    iget v0, v0, Lcom/transsion/athena/data/anehat;->g:I

    add-int/2addr v5, v0

    const/16 v0, 0x7d0

    if-ge v9, v0, :cond_12

    if-lt v5, v10, :cond_2

    :cond_12
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Packet size out of limit, packetSize [%d], eventCount [%d]"

    invoke-static {v1, v0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_13

    .line 26
    :goto_f
    monitor-exit v11

    throw v0

    .line 27
    :cond_13
    iget v7, v6, Lcom/transsion/athena/data/AppIdData;->a:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "Appid [%d] checkUpload tid config is null."

    invoke-static {v8, v7}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    move v9, v5

    move v5, v0

    :cond_14
    iget-object v0, v6, Lcom/transsion/athena/data/AppIdData;->e:Ljava/util/ArrayList;

    invoke-static {v0}, Loneid/c;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 28
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 29
    invoke-static {v0}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v7

    invoke-static {v6}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 30
    monitor-enter v7

    .line 31
    :try_start_4
    iget-object v6, v7, Landroidx/core/view/MenuHostHelper;->mMenuProviders:Ljava/lang/Object;

    check-cast v6, Lcom/transsion/athena/data/anateh/anehat;

    invoke-virtual {v6, v0}, Lcom/transsion/athena/data/anateh/anehat;->a(Ljava/util/List;)V
    :try_end_4
    .catch Lcom/transsion/ga/anateh; {:try_start_4 .. :try_end_4} :catch_3
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_10

    :catchall_1
    move-exception v0

    goto :goto_11

    :catch_3
    move-exception v0

    :try_start_5
    sget v6, Lcom/transsion/ga/anateh;->$r8$clinit:I

    .line 32
    sget-object v6, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    .line 33
    invoke-virtual {v6, v0}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :goto_10
    monitor-exit v7

    goto :goto_12

    :goto_11
    monitor-exit v7

    throw v0

    :cond_15
    :goto_12
    move v0, v5

    move v5, v9

    goto/16 :goto_0

    .line 34
    :cond_16
    :goto_13
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_18

    const-string v0, "0123456789abcdefghijklmnopqrstuvwxyz"

    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    :goto_14
    const/16 v5, 0x8

    if-ge v4, v5, :cond_17

    const/16 v5, 0x24

    invoke-virtual {v1, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    :cond_17
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 35
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 36
    invoke-static {v0}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v3

    .line 37
    monitor-enter v3

    .line 38
    :try_start_6
    iget-object v0, v3, Landroidx/core/view/MenuHostHelper;->mMenuProviders:Ljava/lang/Object;

    check-cast v0, Lcom/transsion/athena/data/anateh/anehat;

    invoke-virtual {v0, v2, v1}, Lcom/transsion/athena/data/anateh/anehat;->a(Ljava/util/LinkedList;Ljava/lang/String;)V
    :try_end_6
    .catch Lcom/transsion/ga/anateh; {:try_start_6 .. :try_end_6} :catch_4
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_15

    :catchall_2
    move-exception v0

    goto :goto_16

    :catch_4
    move-exception v0

    :try_start_7
    sget v4, Lcom/transsion/ga/anateh;->$r8$clinit:I

    .line 39
    sget-object v4, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    .line 40
    invoke-virtual {v4, v0}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :goto_15
    monitor-exit v3

    goto :goto_17

    :goto_16
    monitor-exit v3

    throw v0

    :cond_18
    move-object/from16 v1, p3

    .line 41
    :goto_17
    new-instance v0, Landroid/util/Pair;

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public final a()V
    .locals 11

    invoke-static {}, Lcom/transsion/athena/ehatna/aethna;->b()Lcom/transsion/athena/ehatna/aethna;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 42
    iget-boolean v5, v0, Lcom/transsion/athena/ehatna/aethna;->d:Z

    if-eqz v5, :cond_0

    .line 43
    iget-object v0, v0, Lcom/transsion/athena/ehatna/aethna;->b:Lcom/transsion/athena/ehatna/athena;

    iget-wide v1, v0, Lcom/transsion/athena/ehatna/athena;->a:J

    add-long/2addr v1, v3

    iget-wide v3, v0, Lcom/transsion/athena/ehatna/athena;->b:J

    sub-long/2addr v1, v3

    :cond_0
    move-wide v6, v1

    .line 44
    iget-object v0, p0, Lcom/transsion/athena/hatnea/hatnea;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v5, v2

    move-object v4, v3

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    iget-object v9, p0, Lcom/transsion/athena/hatnea/hatnea;->d:Ljava/lang/String;

    if-eqz v8, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/transsion/athena/data/AppIdData;

    iget-object v10, v8, Lcom/transsion/athena/data/AppIdData;->c:Ljava/lang/String;

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_1

    iget-object v10, v8, Lcom/transsion/athena/data/AppIdData;->f:Ljava/lang/String;

    invoke-static {v10, v9}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_2

    goto :goto_0

    :cond_2
    if-nez v4, :cond_3

    add-int/lit8 v5, v5, 0x1

    move-object v4, v8

    goto :goto_0

    :cond_3
    iget-object v10, v4, Lcom/transsion/athena/data/AppIdData;->c:Ljava/lang/String;

    iget-object v8, v8, Lcom/transsion/athena/data/AppIdData;->c:Ljava/lang/String;

    invoke-static {v10, v8}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_1

    add-int/lit8 v5, v5, 0x1

    :cond_4
    const/4 v1, 0x1

    if-ne v5, v1, :cond_5

    goto :goto_5

    :cond_5
    if-le v5, v1, :cond_8

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/transsion/athena/data/AppIdData;

    iget-object v8, v5, Lcom/transsion/athena/data/AppIdData;->c:Ljava/lang/String;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_6

    iget-object v8, v5, Lcom/transsion/athena/data/AppIdData;->f:Ljava/lang/String;

    invoke-static {v8, v9}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 45
    :cond_7
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 46
    invoke-static {v0}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v0

    .line 47
    monitor-enter v0

    .line 48
    :try_start_0
    iget-object v5, v0, Landroidx/core/view/MenuHostHelper;->mMenuProviders:Ljava/lang/Object;

    check-cast v5, Lcom/transsion/athena/data/anateh/anehat;

    invoke-virtual {v5, v4}, Lcom/transsion/athena/data/anateh/anehat;->a(Ljava/util/List;)V
    :try_end_0
    .catch Lcom/transsion/ga/anateh; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    goto :goto_3

    :catch_0
    move-exception v4

    :try_start_1
    sget v5, Lcom/transsion/ga/anateh;->$r8$clinit:I

    .line 49
    sget-object v5, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    .line 50
    invoke-virtual {v5, v4}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_2
    monitor-exit v0

    goto :goto_4

    :goto_3
    monitor-exit v0

    throw p0

    :cond_8
    :goto_4
    move-object v4, v3

    .line 51
    :goto_5
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v0

    .line 52
    iget-object v0, v0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    .line 53
    iget-object v0, v0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    .line 54
    check-cast v0, Lathena/athena/athena/athena/athena;

    .line 55
    iget-object v0, v0, Lathena/athena/athena/athena/athena;->b:Ljava/lang/Object;

    .line 56
    check-cast v0, Lcom/transsion/athena/config/data/model/enatha;

    .line 57
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 58
    :try_start_2
    iget-object v5, v0, Lcom/transsion/athena/config/data/model/enatha;->m:Landroid/util/Pair;

    iget-object v5, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget-object v0, v0, Lcom/transsion/athena/config/data/model/enatha;->m:Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget-object v8, Lcom/transsion/athena/taaneh/anehat;->a:Ljava/lang/String;

    new-instance v8, Ljava/util/Random;

    invoke-direct {v8}, Ljava/util/Random;-><init>()V

    sub-int/2addr v0, v5

    add-int/2addr v0, v1

    invoke-virtual {v8, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    add-int/2addr v0, v5

    goto :goto_6

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x6

    :goto_6
    int-to-long v0, v0

    const-wide/16 v8, 0x3e8

    mul-long/2addr v8, v0

    if-eqz v4, :cond_9

    .line 59
    iget-object v0, v4, Lcom/transsion/athena/data/AppIdData;->c:Ljava/lang/String;

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v1, v2, v0}, Lcom/transsion/athena/hatnea/hatnea;->a(JLjava/lang/String;)Landroid/util/Pair;

    move-result-object v0

    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    move-object v2, v1

    check-cast v2, Ljava/util/List;

    invoke-static {v2}, Loneid/c;->b(Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_a

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget v2, v4, Lcom/transsion/athena/data/AppIdData;->d:I

    move-object v5, v0

    move-object v4, v1

    goto :goto_7

    :cond_9
    invoke-virtual {p0, v6, v7, v3}, Lcom/transsion/athena/hatnea/hatnea;->a(JLjava/lang/String;)Landroid/util/Pair;

    move-result-object v0

    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    move-object v3, v0

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Loneid/c;->b(Ljava/util/List;)Z

    move-result v3

    if-eqz v3, :cond_a

    move-object v4, v0

    move-object v5, v1

    :goto_7
    move v10, v2

    move-object v3, p0

    invoke-virtual/range {v3 .. v10}, Lcom/transsion/athena/hatnea/hatnea;->a(Ljava/util/List;Ljava/lang/String;JJI)V

    :cond_a
    return-void
.end method

.method public final a(Lcom/transsion/athena/hatnea/aatnhe;Ljava/util/List;JI)V
    .locals 14

    move-object v1, p0

    move-object v2, p1

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v0

    .line 67
    iget-object v0, v0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    .line 68
    iget-object v0, v0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    .line 69
    check-cast v0, Lathena/athena/athena/athena/athena;

    .line 70
    iget-object v0, v0, Lathena/athena/athena/athena/athena;->b:Ljava/lang/Object;

    .line 71
    check-cast v0, Lcom/transsion/athena/config/data/model/enatha;

    .line 72
    iget-object v3, v0, Lcom/transsion/athena/config/data/model/enatha;->n:Ljava/lang/String;

    .line 73
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v0, "Asia/Shanghai"

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lcom/transsion/athena/config/data/model/enatha;->n:Ljava/lang/String;

    .line 74
    :goto_0
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "-"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x2

    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v6

    add-int/2addr v6, v4

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "-"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x5

    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 75
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 76
    invoke-static {v0}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v3

    new-instance v11, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;

    const/4 v0, 0x6

    invoke-direct {v11, v0}, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;-><init>(I)V

    .line 77
    monitor-enter v3

    .line 78
    :try_start_0
    iget-object v0, v3, Landroidx/core/view/MenuHostHelper;->mMenuProviders:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Lcom/transsion/athena/data/anateh/anehat;

    move-object/from16 v7, p2

    move-wide/from16 v8, p3

    invoke-virtual/range {v6 .. v11}, Lcom/transsion/athena/data/anateh/anehat;->a(Ljava/util/List;JLjava/lang/String;Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;)V
    :try_end_0
    .catch Lcom/transsion/ga/anateh; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    goto/16 :goto_a

    :catch_0
    move-exception v0

    :try_start_1
    sget v6, Lcom/transsion/ga/anateh;->$r8$clinit:I

    .line 79
    sget-object v6, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    .line 80
    invoke-virtual {v6, v0}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    monitor-exit v3

    .line 81
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 82
    invoke-static {v0}, Lcom/transsion/athena/taaneh/anehat;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 83
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 84
    invoke-static {v0}, Lathena/athena/athena/athena/aethna;->a(Landroid/content/Context;)Lathena/athena/athena/athena/aethna;

    move-result-object v0

    const-string v3, "first_launch"

    const-string v6, "false"

    invoke-virtual {v0, v3, v6}, Lathena/athena/athena/athena/aethna;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 v3, 0x0

    :try_start_2
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "requestId"

    move/from16 v7, p5

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    const-string v6, "code"

    :try_start_3
    iget v7, v2, Lcom/transsion/athena/hatnea/aatnhe;->a:I

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    const-string v6, "message"

    :try_start_4
    iget-object v7, v2, Lcom/transsion/athena/hatnea/aatnhe;->b:Ljava/lang/String;

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    const-string v6, "app"

    :try_start_5
    iget-object v7, v2, Lcom/transsion/athena/hatnea/aatnhe;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/transsion/athena/data/AppIdData;

    iget-object v8, v8, Lcom/transsion/athena/data/AppIdData;->e:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/transsion/athena/data/anehat;

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    const-string v11, "tid"

    :try_start_6
    iget-wide v12, v9, Lcom/transsion/athena/data/anehat;->a:J

    invoke-virtual {v10, v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    const-string v11, "event"

    :try_start_7
    iget-object v12, v9, Lcom/transsion/athena/data/anehat;->b:Ljava/lang/String;

    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    const-string v11, "count"

    :try_start_8
    iget v9, v9, Lcom/transsion/athena/data/anehat;->f:I

    invoke-virtual {v10, v11, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v6, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_2

    :cond_3
    const-string v7, "events"

    invoke-virtual {v0, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    const-string v6, "<-- upload success:%s"

    :try_start_9
    new-array v7, v4, [Ljava/lang/Object;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v7, v3

    invoke-static {v6, v7}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v6, "exception when print upload events success: "

    invoke-static {v6, v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_3
    iget-boolean v0, v1, Lcom/transsion/athena/hatnea/hatnea;->g:Z

    if-eqz v0, :cond_5

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/transsion/athena/data/AppIdData;

    iget v6, v6, Lcom/transsion/athena/data/AppIdData;->a:I

    iget-object v7, v1, Lcom/transsion/athena/hatnea/hatnea;->f:Landroid/util/SparseArray;

    invoke-virtual {v7, v6}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v7

    if-ltz v7, :cond_4

    iget-object v7, v1, Lcom/transsion/athena/hatnea/hatnea;->f:Landroid/util/SparseArray;

    const-string v8, ""

    invoke-virtual {v7, v6, v8}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "first_page_enter_"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 85
    sget-object v7, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 86
    invoke-static {v7}, Lathena/athena/athena/athena/aethna;->a(Landroid/content/Context;)Lathena/athena/athena/athena/aethna;

    move-result-object v7

    const-string v8, ""

    invoke-virtual {v7, v6, v8}, Lathena/athena/athena/athena/aethna;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :cond_5
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/athena/data/AppIdData;

    iget-object v1, v1, Lcom/transsion/athena/data/AppIdData;->e:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/transsion/athena/data/anehat;

    iget-boolean v7, v6, Lcom/transsion/athena/data/anehat;->h:Z

    if-eqz v7, :cond_6

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v7

    iget-wide v8, v6, Lcom/transsion/athena/data/anehat;->a:J

    invoke-virtual {v7, v8, v9}, Lcom/transsion/athena/aethna/athena;->b(J)Lcom/transsion/athena/config/data/model/TidConfigBean;

    move-result-object v6

    if-eqz v6, :cond_6

    .line 87
    iget-object v6, v6, Lcom/transsion/athena/config/data/model/TidConfigBean;->c:Lcom/transsion/athena/config/data/model/aatnhe;

    move-wide/from16 v7, p3

    .line 88
    iput-wide v7, v6, Lcom/transsion/athena/config/data/model/aatnhe;->i:J

    .line 89
    iput v3, v6, Lcom/transsion/athena/config/data/model/aatnhe;->k:I

    goto :goto_6

    :cond_6
    move-wide/from16 v7, p3

    goto :goto_6

    :cond_7
    move-wide/from16 v7, p3

    goto :goto_5

    .line 90
    :cond_8
    iget-object v0, v2, Lcom/transsion/athena/hatnea/aatnhe;->c:Ljava/util/ArrayList;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_9
    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/athena/hatnea/aatnhe$athena;

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v2

    iget v6, v0, Lcom/transsion/athena/hatnea/aatnhe$athena;->a:I

    invoke-virtual {v2, v6}, Lcom/transsion/athena/aethna/athena;->b(I)Lcom/transsion/athena/config/data/model/athena;

    move-result-object v2

    if-eqz v2, :cond_9

    .line 91
    iget-object v6, v2, Lcom/transsion/athena/config/data/model/athena;->g:Ljava/lang/String;

    .line 92
    invoke-virtual {v0}, Lcom/transsion/athena/hatnea/aatnhe$athena;->a()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_9

    iget v6, v0, Lcom/transsion/athena/hatnea/aatnhe$athena;->b:I

    if-ne v6, v4, :cond_a

    invoke-virtual {v0}, Lcom/transsion/athena/hatnea/aatnhe$athena;->a()Ljava/lang/String;

    move-result-object v6

    .line 93
    :try_start_a
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 94
    invoke-static {v0}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v7

    .line 95
    iget v0, v2, Lcom/transsion/athena/config/data/model/athena;->a:I

    .line 96
    monitor-enter v7
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_3

    .line 97
    :try_start_b
    iget-object v8, v7, Landroidx/core/view/MenuHostHelper;->mMenuProviders:Ljava/lang/Object;

    check-cast v8, Lcom/transsion/athena/data/anateh/anehat;

    invoke-virtual {v8, v0}, Lcom/transsion/athena/data/anateh/anehat;->a(I)Z

    move-result v0
    :try_end_b
    .catch Lcom/transsion/ga/anateh; {:try_start_b .. :try_end_b} :catch_2
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    :try_start_c
    monitor-exit v7
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_3

    goto :goto_8

    :catchall_1
    move-exception v0

    goto :goto_9

    :catch_2
    move-exception v0

    :try_start_d
    sget v8, Lcom/transsion/ga/anateh;->$r8$clinit:I

    .line 98
    sget-object v8, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    .line 99
    invoke-virtual {v8, v0}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    :try_start_e
    monitor-exit v7

    move v0, v3

    :goto_8
    if-eqz v0, :cond_9

    .line 100
    iput-object v6, v2, Lcom/transsion/athena/config/data/model/athena;->g:Ljava/lang/String;

    const-wide/16 v6, 0x0

    .line 101
    iput-wide v6, v2, Lcom/transsion/athena/config/data/model/athena;->d:J

    const-wide/16 v6, -0x1

    .line 102
    invoke-virtual {v2, v6, v7}, Lcom/transsion/athena/config/data/model/athena;->b(J)V

    .line 103
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 104
    invoke-static {v0}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Landroidx/core/view/MenuHostHelper;->a(Lcom/transsion/athena/config/data/model/athena;Z)V

    goto :goto_7

    .line 105
    :goto_9
    monitor-exit v7

    throw v0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_3

    :catch_3
    move-exception v0

    .line 106
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v6, "Handle cleanup data exception : %s"

    invoke-static {v6, v2}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v2, "handleCleanupData"

    invoke-static {v2, v0}, Lcom/transsion/ga/anateh;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_7

    :cond_a
    if-ne v6, v5, :cond_b

    invoke-virtual {v0}, Lcom/transsion/athena/hatnea/aatnhe$athena;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0, v4}, Lcom/transsion/athena/hatnea/hatnea;->a(Lcom/transsion/athena/config/data/model/athena;Ljava/lang/String;Z)V

    goto/16 :goto_7

    :cond_b
    const/4 v7, 0x3

    if-ne v6, v7, :cond_9

    invoke-virtual {v0}, Lcom/transsion/athena/hatnea/aatnhe$athena;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0, v3}, Lcom/transsion/athena/hatnea/hatnea;->a(Lcom/transsion/athena/config/data/model/athena;Ljava/lang/String;Z)V

    goto/16 :goto_7

    :cond_c
    return-void

    .line 107
    :goto_a
    monitor-exit v3

    throw v0
.end method

.method public final a(Ljava/util/List;Ljava/lang/String;JJI)V
    .locals 23

    move-object/from16 v1, p0

    move-wide/from16 v2, p3

    move-wide/from16 v4, p5

    move/from16 v6, p7

    .line 108
    :goto_0
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 109
    invoke-static {v0}, Loneid/a;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "network unavailable"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "tryUploadEvents interrupted : %s"

    invoke-static {v1, v0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_20

    .line 110
    :cond_0
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 111
    invoke-static {v0}, Lcom/transsion/athena/taaneh/anehat;->b(Landroid/content/Context;)Z

    move-result v7

    new-instance v8, Ljava/util/LinkedList;

    invoke-direct {v8}, Ljava/util/LinkedList;-><init>()V

    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const/4 v12, 0x0

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/transsion/athena/data/AppIdData;

    new-instance v11, Lorg/json/JSONArray;

    invoke-direct {v11}, Lorg/json/JSONArray;-><init>()V

    iget-object v0, v13, Lcom/transsion/athena/data/AppIdData;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    const/16 v17, 0x0

    :goto_2
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lcom/transsion/athena/data/anehat;

    iget-object v0, v14, Lcom/transsion/athena/data/anehat;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_3
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/athena/data/anehat$athena;

    :try_start_0
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move-object/from16 p7, v10

    const-string v10, "tid"

    move-wide/from16 v19, v4

    :try_start_1
    iget-wide v4, v14, Lcom/transsion/athena/data/anehat;->a:J

    invoke-virtual {v15, v10, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const-string v5, "event"

    :try_start_2
    iget-object v10, v0, Lcom/transsion/athena/data/anehat$athena;->a:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    if-nez v10, :cond_1

    const-string v10, ""

    :cond_1
    :try_start_3
    invoke-virtual {v4, v5, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    const-string v5, "ts"

    move-wide/from16 v21, v2

    :try_start_4
    iget-wide v2, v0, Lcom/transsion/athena/data/anehat$athena;->b:J

    invoke-virtual {v4, v5, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    const-string v3, "net"

    :try_start_5
    iget v4, v0, Lcom/transsion/athena/data/anehat$athena;->d:I

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    iget-object v3, v0, Lcom/transsion/athena/data/anehat$athena;->c:Ljava/lang/String;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    if-nez v3, :cond_2

    const-string v3, ""

    :cond_2
    :try_start_6
    iget-object v4, v0, Lcom/transsion/athena/data/anehat$athena;->a:Ljava/lang/String;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    if-nez v4, :cond_3

    const-string v4, ""

    :cond_3
    :try_start_7
    const-string v5, "app_active"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    iget-object v4, v0, Lcom/transsion/athena/data/anehat$athena;->a:Ljava/lang/String;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    if-nez v4, :cond_4

    const-string v4, ""

    :cond_4
    :try_start_8
    const-string v5, "page_enter"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    iget-object v4, v0, Lcom/transsion/athena/data/anehat$athena;->a:Ljava/lang/String;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    if-nez v4, :cond_5

    const-string v4, ""

    :cond_5
    :try_start_9
    const-string v5, "app_launch"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    iget-object v4, v0, Lcom/transsion/athena/data/anehat$athena;->a:Ljava/lang/String;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    if-nez v4, :cond_6

    const-string v4, ""

    :cond_6
    :try_start_a
    const-string v5, "app_heartbeat"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_4

    :cond_7
    const-string v0, "eparam"

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_9

    :cond_8
    :goto_4
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_9

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    goto :goto_5

    :cond_9
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v3, v4

    :goto_5
    iget-object v0, v0, Lcom/transsion/athena/data/anehat$athena;->a:Ljava/lang/String;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    if-nez v0, :cond_a

    const-string v0, ""

    :cond_a
    :try_start_b
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v4

    const v5, -0x6b598fa2

    const/4 v10, 0x3

    if-eq v4, v5, :cond_e

    const v5, 0x2ce78ae4

    if-eq v4, v5, :cond_d

    const v5, 0x3f912f91

    if-eq v4, v5, :cond_c

    const v5, 0x605d6528

    if-eq v4, v5, :cond_b

    goto :goto_6

    :cond_b
    const-string v4, "page_enter"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    goto :goto_7

    :cond_c
    const-string v4, "app_launch"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x2

    goto :goto_7

    :cond_d
    const-string v4, "app_active"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x0

    goto :goto_7

    :cond_e
    const-string v4, "app_heartbeat"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    move v0, v10

    goto :goto_7

    :cond_f
    :goto_6
    const/4 v0, -0x1

    :goto_7
    if-eqz v0, :cond_13

    const/4 v4, 0x1

    if-eq v0, v4, :cond_12

    const/4 v4, 0x2

    if-eq v0, v4, :cond_11

    if-eq v0, v10, :cond_10

    goto :goto_9

    .line 112
    :cond_10
    sget-object v0, Lcom/transsion/athena/config/data/model/ehanat;->P:Lorg/json/JSONObject;

    goto :goto_8

    .line 113
    :cond_11
    sget-object v0, Lcom/transsion/athena/config/data/model/ehanat;->O:Lorg/json/JSONObject;

    goto :goto_8

    .line 114
    :cond_12
    sget-object v0, Lcom/transsion/athena/config/data/model/ehanat;->N:Lorg/json/JSONObject;

    goto :goto_8

    .line 115
    :cond_13
    sget-object v0, Lcom/transsion/athena/config/data/model/ehanat;->M:Lorg/json/JSONObject;

    .line 116
    :goto_8
    invoke-static {v2, v3, v0}, Lcom/transsion/athena/hatnea/hatnea;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    :goto_9
    invoke-virtual {v11, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0

    goto :goto_b

    :catch_0
    move-exception v0

    goto :goto_a

    :catch_1
    move-exception v0

    move-wide/from16 v21, v2

    goto :goto_a

    :catch_2
    move-exception v0

    move-wide/from16 v21, v2

    move-wide/from16 v19, v4

    move-object/from16 p7, v10

    :goto_a
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "Assemble events packet exception : %s"

    invoke-static {v2, v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_b
    move-object/from16 v10, p7

    move-wide/from16 v4, v19

    move-wide/from16 v2, v21

    goto/16 :goto_3

    :cond_14
    move-wide/from16 v21, v2

    move-wide/from16 v19, v4

    move-object/from16 p7, v10

    iget v0, v14, Lcom/transsion/athena/data/anehat;->f:I

    add-int v17, v17, v0

    goto/16 :goto_2

    :cond_15
    move-wide/from16 v21, v2

    move-wide/from16 v19, v4

    move-object/from16 p7, v10

    iget-object v0, v1, Lcom/transsion/athena/hatnea/hatnea;->f:Landroid/util/SparseArray;

    iget v2, v13, Lcom/transsion/athena/data/AppIdData;->a:I

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1a

    :try_start_c
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_3

    const-string v0, ""

    :try_start_d
    const-string v3, "eparam"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_16

    const-string v0, "eparam"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_16
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_17

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    goto :goto_c

    :cond_17
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v0, v3

    .line 117
    :goto_c
    sget-object v3, Lcom/transsion/athena/config/data/model/ehanat;->N:Lorg/json/JSONObject;

    .line 118
    invoke-static {v2, v0, v3}, Lcom/transsion/athena/hatnea/hatnea;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    const-string v0, "tid"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    const-wide/16 v14, 0x270f

    cmp-long v0, v3, v14

    if-gez v0, :cond_19

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v0

    iget v3, v13, Lcom/transsion/athena/data/AppIdData;->a:I

    const-string v4, "event"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v3}, Lcom/transsion/athena/aethna/athena;->a(Ljava/lang/String;I)Lcom/transsion/athena/config/data/model/TidConfigBean;

    move-result-object v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_3

    if-eqz v0, :cond_18

    const-string v3, "tid"

    .line 119
    :try_start_e
    iget-wide v4, v0, Lcom/transsion/athena/config/data/model/TidConfigBean;->a:J

    .line 120
    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    goto :goto_d

    :cond_18
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_3

    const-string v3, "appid"

    :try_start_f
    iget v4, v13, Lcom/transsion/athena/data/AppIdData;->a:I

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_3

    const-string v3, "event"

    :try_start_10
    const-string v4, "event"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_3

    const-string v2, "invalid or not registered:%s"

    const/4 v3, 0x1

    :try_start_11
    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    aput-object v0, v4, v3

    invoke-static {v2, v4}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_e

    :cond_19
    :goto_d
    invoke-virtual {v11, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_3

    add-int/lit8 v17, v17, 0x1

    goto :goto_e

    :catch_3
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "Insert FPE event exception : %s"

    invoke-static {v2, v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_e
    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/transsion/athena/hatnea/hatnea;->g:Z

    :cond_1a
    move/from16 v2, v17

    :try_start_12
    iget-object v0, v13, Lcom/transsion/athena/data/AppIdData;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1b

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    goto :goto_f

    :cond_1b
    new-instance v0, Lorg/json/JSONObject;

    iget-object v3, v13, Lcom/transsion/athena/data/AppIdData;->b:Ljava/lang/String;

    invoke-direct {v0, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    :goto_f
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_4

    const-string v4, "appid"

    :try_start_13
    iget v5, v13, Lcom/transsion/athena/data/AppIdData;->a:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_4

    const-string v4, "hostid"

    .line 121
    :try_start_14
    sget v5, Lcom/transsion/athena/data/athena;->a:I

    .line 122
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_4

    const-string v4, "pkg"

    :try_start_15
    const-string v5, "pkgName"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_4

    if-nez v5, :cond_1c

    const-string v5, ""

    :cond_1c
    :try_start_16
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_4

    const-string v4, "vn"

    :try_start_17
    const-string v5, "versionName"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_4

    if-nez v5, :cond_1d

    const-string v5, ""

    :cond_1d
    :try_start_18
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_4

    const-string v4, "vc"

    :try_start_19
    const-string v5, "versionCode"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_4

    if-nez v5, :cond_1e

    const-string v5, ""

    :cond_1e
    :try_start_1a
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_4

    const-string v4, "sdkv"

    const-string v5, "3.1.0.7"

    :try_start_1b
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_4

    const-string v4, "ins"

    :try_start_1c
    const-string v5, "installer"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_4

    if-nez v0, :cond_1f

    const-string v0, ""

    :cond_1f
    :try_start_1d
    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "isfl"

    invoke-virtual {v0, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "cnt"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "events"

    invoke-virtual {v0, v3, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v9, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_4

    goto :goto_10

    :catch_4
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "Assemble events packet exception : %s"

    invoke-static {v3, v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_10
    add-int/2addr v12, v2

    iget v0, v13, Lcom/transsion/athena/data/AppIdData;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    move-object/from16 v10, p7

    move-wide/from16 v4, v19

    move-wide/from16 v2, v21

    goto/16 :goto_1

    :cond_20
    move-wide/from16 v21, v2

    move-wide/from16 v19, v4

    .line 123
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    const/4 v2, 0x0

    .line 124
    invoke-static {v0, v2}, Loneid/a;->a(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    :try_start_1e
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_6

    const-string v2, "channel"

    .line 125
    :try_start_1f
    sget-object v4, Lcom/transsion/athena/config/data/model/ehanat;->s:Ljava/lang/String;
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_6

    if-nez v4, :cond_21

    const-string v4, ""

    .line 126
    :cond_21
    :try_start_20
    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_6

    const-string v2, "opid"

    .line 127
    :try_start_21
    sget-object v4, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    const-string v5, "opid"

    .line 128
    invoke-static {v4, v5}, Lcom/transsion/athena/taaneh/anehat;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_21} :catch_6

    if-nez v4, :cond_22

    const-string v4, ""

    :cond_22
    :try_start_22
    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_22} :catch_6

    const-string v2, "tsid"

    .line 129
    :try_start_23
    sget-object v4, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    const-string v5, "oneid"

    .line 130
    invoke-static {v4, v5}, Lcom/transsion/athena/taaneh/anehat;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_6

    if-nez v4, :cond_23

    const-string v4, ""

    :cond_23
    :try_start_24
    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_24} :catch_6

    const-string v2, "vaid"

    :try_start_25
    invoke-static {}, Loneid/a;->a()Ljava/lang/String;

    move-result-object v4
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_25} :catch_6

    if-nez v4, :cond_24

    const-string v4, ""

    :cond_24
    :try_start_26
    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    .line 131
    const-class v4, Lcom/transsion/athena/config/data/model/ehanat;

    monitor-enter v4
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_26} :catch_6

    :try_start_27
    sget-object v5, Lcom/transsion/athena/config/data/model/ehanat;->L:Lorg/json/JSONObject;
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_0

    :try_start_28
    monitor-exit v4
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_28} :catch_6

    const-string v4, "ossv"

    .line 132
    :try_start_29
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 133
    sget-object v7, Loneid/a;->b:Ljava/lang/String;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_25

    sget-object v0, Loneid/a;->b:Ljava/lang/String;
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_29} :catch_6

    goto :goto_11

    :cond_25
    :try_start_2a
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v7, "os_small_version"

    invoke-static {v0, v7}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Loneid/a;->b:Ljava/lang/String;
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2a} :catch_5

    goto :goto_11

    :catch_5
    move-exception v0

    :try_start_2b
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    const-string v0, ""

    .line 134
    :goto_11
    invoke-virtual {v5, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v5}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-lez v0, :cond_27

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    array-length v0, v0

    const/16 v4, 0x7d0

    if-le v0, v4, :cond_26

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2b} :catch_6

    const-string v5, "custom param is too long, limit is 2000 bytes(now is %d bytes)"

    const/4 v7, 0x1

    :try_start_2c
    new-array v10, v7, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v7, 0x0

    aput-object v0, v10, v7

    invoke-static {v4, v5, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_2c} :catch_6

    const-string v4, "%s"

    :try_start_2d
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "errorMsg"

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_2d} :catch_6

    const-string v0, "cparam"

    :try_start_2e
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_2e} :catch_6

    goto :goto_12

    :cond_26
    const-string v0, "cparam"

    :try_start_2f
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_12
    invoke-virtual {v2, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_27
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_2f} :catch_6

    const-string v4, "actype"

    :try_start_30
    sget-object v5, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_30} :catch_6

    const-string v4, "aver"

    :try_start_31
    sget-object v5, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_31} :catch_6

    if-nez v5, :cond_28

    const-string v5, ""

    :cond_28
    :try_start_32
    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "appids"

    invoke-virtual {v0, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_32} :catch_6

    const-string v4, "brand"

    :try_start_33
    sget-object v5, Landroid/os/Build;->BRAND:Ljava/lang/String;
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_33} :catch_6

    if-nez v5, :cond_29

    const-string v5, ""

    :cond_29
    :try_start_34
    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_34} :catch_6

    const-string v4, "build"

    :try_start_35
    sget-object v5, Landroid/os/Build;->DISPLAY:Ljava/lang/String;
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_35} :catch_6

    if-nez v5, :cond_2a

    const-string v5, ""

    :cond_2a
    :try_start_36
    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_36} :catch_6

    const-string v4, "ekey"

    :try_start_37
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_37} :catch_6

    const-string v2, "gaid"

    .line 135
    :try_start_38
    sget-object v4, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 136
    invoke-static {v4}, Lcom/transsion/athena/taaneh/anehat;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_38} :catch_6

    if-nez v4, :cond_2b

    const-string v4, ""

    :cond_2b
    :try_start_39
    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_39} :catch_6

    const-string v2, "lang"

    :try_start_3a
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v4
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_3a} :catch_6

    if-nez v4, :cond_2c

    const-string v4, ""

    :cond_2c
    :try_start_3b
    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_3b} :catch_6

    const-string v2, "mcc"

    .line 137
    :try_start_3c
    sget-object v4, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 138
    invoke-static {v4}, Loneid/a;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_3c} :catch_6

    if-nez v4, :cond_2d

    const-string v4, ""

    :cond_2d
    :try_start_3d
    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_3d} :catch_6

    const-string v2, "mnc"

    .line 139
    :try_start_3e
    sget-object v4, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 140
    invoke-static {v4}, Loneid/a;->g(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_3e} :catch_6

    if-nez v4, :cond_2e

    const-string v4, ""

    :cond_2e
    :try_start_3f
    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_3f} :catch_6

    const-string v2, "model"

    :try_start_40
    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_40} :catch_6

    if-nez v4, :cond_2f

    const-string v4, ""

    :cond_2f
    :try_start_41
    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_41 .. :try_end_41} :catch_6

    const-string v2, "net"

    .line 141
    :try_start_42
    sget-object v4, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 142
    invoke-static {v4}, Loneid/a;->b(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_42} :catch_6

    const-string v2, "osver"

    :try_start_43
    invoke-static {}, Loneid/a;->a$1()Ljava/lang/String;

    move-result-object v4
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_43} :catch_6

    if-nez v4, :cond_30

    const-string v4, ""

    :cond_30
    :try_start_44
    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_44} :catch_6

    const-string v2, "tuid"

    :try_start_45
    const-string v4, ""

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "try"

    invoke-virtual {v0, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_45} :catch_6

    const-string v2, "tz"

    :try_start_46
    invoke-static {}, Loneid/a;->b()Ljava/lang/String;

    move-result-object v4
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_46} :catch_6

    if-nez v4, :cond_31

    const-string v4, ""

    :cond_31
    :try_start_47
    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_47} :catch_6

    const-string v2, "uts"

    :try_start_48
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    .line 143
    sget-object v2, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    const-string v4, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    invoke-virtual {v2, v4}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v2
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_48 .. :try_end_48} :catch_6

    if-nez v2, :cond_32

    const/4 v2, 0x1

    goto :goto_13

    :cond_32
    const/4 v2, 0x0

    :goto_13
    if-eqz v2, :cond_34

    const-string v2, "iid"

    if-nez v3, :cond_33

    const-string v3, ""

    .line 144
    :cond_33
    :try_start_49
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_34
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 145
    new-instance v2, Lcom/transsion/athena/hatnea/hatnea$athena;

    invoke-direct {v2, v0, v12, v8}, Lcom/transsion/athena/hatnea/hatnea$athena;-><init>([BILjava/util/LinkedList;)V

    goto :goto_14

    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 146
    monitor-exit v4

    throw v2
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_49} :catch_6

    :catch_6
    move-exception v0

    .line 147
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "Assemble events packet exception : %s"

    invoke-static {v2, v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v2, 0x0

    :goto_14
    iget-object v8, v1, Lcom/transsion/athena/hatnea/hatnea;->d:Ljava/lang/String;

    iget-object v0, v2, Lcom/transsion/athena/hatnea/hatnea$athena;->a:Ljava/lang/Object;

    move-object v9, v0

    check-cast v9, [B

    iget v10, v2, Lcom/transsion/athena/hatnea/hatnea$athena;->b:I

    iget-object v0, v2, Lcom/transsion/athena/hatnea/hatnea$athena;->c:Ljava/lang/Object;

    move-object v11, v0

    check-cast v11, Ljava/util/List;

    .line 148
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    const/4 v2, 0x0

    .line 149
    invoke-static {v0, v2}, Loneid/a;->a(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_35

    invoke-static {}, Lcom/transsion/athena/taaneh/anehat;->a()Ljava/lang/String;

    move-result-object v3

    goto :goto_15

    .line 150
    :cond_35
    sget-object v3, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 151
    invoke-static {v3, v2}, Loneid/a;->a(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    :goto_15
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-static {v0}, Loneid/a;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    :cond_36
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 152
    sget v2, Lcom/transsion/athena/data/athena;->a:I

    .line 153
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%s_%d"

    invoke-static {v0, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    .line 154
    new-instance v2, Landroidx/core/provider/FontRequest;

    move-object v7, v2

    move-object/from16 v12, p2

    invoke-direct/range {v7 .. v13}, Landroidx/core/provider/FontRequest;-><init>(Ljava/lang/String;[BILjava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    :try_start_4a
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_4a} :catch_8

    const-string v3, "host"

    :try_start_4b
    iget-object v4, v1, Lcom/transsion/athena/hatnea/hatnea;->d:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_4b} :catch_8

    const-string v3, "requestId"

    :try_start_4c
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "packetId"
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_4c .. :try_end_4c} :catch_8

    move-object/from16 v4, p2

    :try_start_4d
    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_37
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_38

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/transsion/athena/data/AppIdData;

    iget-object v7, v7, Lcom/transsion/athena/data/AppIdData;->e:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_16
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_37

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/transsion/athena/data/anehat;

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_4d} :catch_7

    const-string v10, "tid"

    :try_start_4e
    iget-wide v11, v8, Lcom/transsion/athena/data/anehat;->a:J

    invoke-virtual {v9, v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_4e} :catch_7

    const-string v10, "event"

    :try_start_4f
    iget-object v11, v8, Lcom/transsion/athena/data/anehat;->b:Ljava/lang/String;

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_4f .. :try_end_4f} :catch_7

    const-string v10, "count"

    :try_start_50
    iget v8, v8, Lcom/transsion/athena/data/anehat;->f:I

    invoke-virtual {v9, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v3, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_16

    :cond_38
    const-string v5, "events"

    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_50} :catch_7

    const-string v3, "%s:%s"

    const/4 v5, 0x2

    :try_start_51
    new-array v5, v5, [Ljava/lang/Object;

    if-lez v6, :cond_39

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_51} :catch_7

    const-string v8, "--> retry [%d] times upload"

    const/4 v9, 0x1

    :try_start_52
    new-array v10, v9, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v11, 0x0

    aput-object v9, v10, v11

    invoke-static {v7, v8, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_52} :catch_7

    goto :goto_17

    :cond_39
    const-string v7, "--> upload"

    :goto_17
    const/4 v8, 0x0

    :try_start_53
    aput-object v7, v5, v8

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x1

    aput-object v0, v5, v7

    invoke-static {v3, v5}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_53} :catch_7

    goto :goto_19

    :catch_7
    move-exception v0

    goto :goto_18

    :catch_8
    move-exception v0

    move-object/from16 v4, p2

    :goto_18
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "exception when print upload events : "

    invoke-static {v3, v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_19
    iget-object v0, v2, Landroidx/core/provider/FontRequest;->mProviderAuthority:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    iget-object v0, v2, Landroidx/core/provider/FontRequest;->mIdentifier:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, [B

    iget v9, v2, Landroidx/core/provider/FontRequest;->mCertificatesArray:I

    iget-object v0, v2, Landroidx/core/provider/FontRequest;->mCertificates:Ljava/lang/Object;

    move-object v10, v0

    check-cast v10, Ljava/util/List;

    iget-object v0, v2, Landroidx/core/provider/FontRequest;->mProviderPackage:Ljava/lang/Object;

    move-object v11, v0

    check-cast v11, Ljava/lang/String;

    iget-object v0, v2, Landroidx/core/provider/FontRequest;->mQuery:Ljava/lang/Object;

    move-object v12, v0

    check-cast v12, Ljava/lang/String;

    invoke-static/range {v7 .. v12}, Loneid/c;->a(Ljava/lang/String;[BILjava/util/List;Ljava/lang/String;Ljava/lang/String;)Loneid/i;

    move-result-object v0

    iget v3, v0, Loneid/i;->a:I

    if-nez v3, :cond_3a

    const/4 v3, 0x1

    goto :goto_1a

    :cond_3a
    const/4 v3, 0x0

    :goto_1a
    if-eqz v3, :cond_3b

    iget-object v0, v0, Loneid/i;->b:Ljava/lang/Object;

    check-cast v0, Lcom/transsion/athena/hatnea/aatnhe;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    move-object/from16 p2, p0

    move-object/from16 p3, v0

    move-object/from16 p4, p1

    move-wide/from16 p5, v21

    move/from16 p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/transsion/athena/hatnea/hatnea;->a(Lcom/transsion/athena/hatnea/aatnhe;Ljava/util/List;JI)V

    iget-object v0, v1, Lcom/transsion/athena/hatnea/anateh;->a:Landroid/os/Handler;

    const/16 v2, 0x12a

    invoke-virtual {v0, v2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_40

    iget-object v0, v1, Lcom/transsion/athena/hatnea/anateh;->a:Landroid/os/Handler;

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto/16 :goto_20

    :cond_3b
    :try_start_54
    iget-object v0, v0, Loneid/i;->b:Ljava/lang/Object;

    check-cast v0, Lcom/transsion/athena/hatnea/aatnhe;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_54} :catch_9

    const-string v5, "requestId"

    :try_start_55
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v3, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_55} :catch_9

    const-string v2, "code"

    :try_start_56
    iget v5, v0, Lcom/transsion/athena/hatnea/aatnhe;->a:I

    if-nez v5, :cond_3c

    const/4 v13, -0x1

    goto :goto_1b

    :cond_3c
    move v13, v5

    :goto_1b
    invoke-virtual {v3, v2, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_56} :catch_9

    const-string v2, "message"

    :try_start_57
    iget-object v5, v0, Lcom/transsion/athena/hatnea/aatnhe;->b:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_57} :catch_9

    if-eqz v5, :cond_3d

    const-string v5, ""

    goto :goto_1c

    :cond_3d
    :try_start_58
    iget-object v5, v0, Lcom/transsion/athena/hatnea/aatnhe;->b:Ljava/lang/String;

    :goto_1c
    invoke-virtual {v3, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_58} :catch_9

    const-string v2, "ex"

    :try_start_59
    iget-object v0, v0, Lcom/transsion/athena/hatnea/aatnhe;->d:Ljava/lang/String;

    invoke-virtual {v3, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_59 .. :try_end_59} :catch_9

    const-string v0, "<-- upload failed:%s"

    const/4 v2, 0x1

    :try_start_5a
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    aput-object v3, v2, v5

    invoke-static {v0, v2}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_5a} :catch_9

    goto :goto_1d

    :catch_9
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "exception when print upload events success: "

    invoke-static {v2, v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_1d
    add-int/lit8 v6, v6, 0x1

    .line 156
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 157
    invoke-static {v0}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v2

    .line 158
    monitor-enter v2

    .line 159
    :try_start_5b
    iget-object v0, v2, Landroidx/core/view/MenuHostHelper;->mMenuProviders:Ljava/lang/Object;

    check-cast v0, Lcom/transsion/athena/data/anateh/anehat;
    :try_end_5b
    .catch Lcom/transsion/ga/anateh; {:try_start_5b .. :try_end_5b} :catch_b
    .catchall {:try_start_5b .. :try_end_5b} :catchall_1

    move-object/from16 v3, p1

    :try_start_5c
    invoke-virtual {v0, v3, v6}, Lcom/transsion/athena/data/anateh/anehat;->a(Ljava/util/List;I)V
    :try_end_5c
    .catch Lcom/transsion/ga/anateh; {:try_start_5c .. :try_end_5c} :catch_a
    .catchall {:try_start_5c .. :try_end_5c} :catchall_1

    goto :goto_1f

    :catch_a
    move-exception v0

    goto :goto_1e

    :catchall_1
    move-exception v0

    goto :goto_21

    :catch_b
    move-exception v0

    move-object/from16 v3, p1

    :goto_1e
    :try_start_5d
    sget v5, Lcom/transsion/ga/anateh;->$r8$clinit:I

    .line 160
    sget-object v5, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    .line 161
    invoke-virtual {v5, v0}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V
    :try_end_5d
    .catchall {:try_start_5d .. :try_end_5d} :catchall_1

    :goto_1f
    monitor-exit v2

    .line 162
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 163
    invoke-static {v0}, Loneid/c;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3e

    goto :goto_20

    :cond_3e
    :try_start_5e
    invoke-static/range {v19 .. v20}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5e
    .catch Ljava/lang/InterruptedException; {:try_start_5e .. :try_end_5e} :catch_c

    const-wide/16 v7, 0x2

    mul-long v7, v7, v19

    const-wide/16 v9, 0x3e8

    add-long/2addr v7, v9

    const-wide/32 v9, 0x1b7740

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    invoke-static {}, Lcom/transsion/athena/ehatna/aethna;->b()Lcom/transsion/athena/ehatna/aethna;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    .line 164
    iget-boolean v2, v0, Lcom/transsion/athena/ehatna/aethna;->d:Z

    if-eqz v2, :cond_3f

    .line 165
    iget-object v0, v0, Lcom/transsion/athena/ehatna/aethna;->b:Lcom/transsion/athena/ehatna/athena;

    iget-wide v9, v0, Lcom/transsion/athena/ehatna/athena;->a:J

    add-long/2addr v9, v11

    iget-wide v11, v0, Lcom/transsion/athena/ehatna/athena;->b:J

    sub-long/2addr v9, v11

    :cond_3f
    move-wide v4, v7

    move-wide v2, v9

    goto/16 :goto_0

    :catch_c
    move-exception v0

    move-object v1, v0

    .line 166
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Retry upload interrupted!! : %s"

    invoke-static {v1, v0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_40
    :goto_20
    return-void

    .line 167
    :goto_21
    monitor-exit v2

    throw v0
.end method

.method public final c()Ljava/lang/String;
    .locals 2

    iget-object p0, p0, Lcom/transsion/athena/hatnea/hatnea;->d:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "Default"

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    const-string v0, "//"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    if-lez v0, :cond_1

    const/4 v0, 0x1

    aget-object p0, p0, v0

    const-string v0, "\\."

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "get domain exception : %s"

    invoke-static {v0, p0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return-object v1
.end method
