.class public final Lcom/transsion/sdk/oneid/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Handler$Callback;


# static fields
.field public static volatile a:Lcom/transsion/sdk/oneid/e;


# instance fields
.field public b:Landroid/os/Handler;

.field public c:Landroid/os/HandlerThread;

.field public d:Lcom/transsion/sdk/oneid/data/GroupFpInfo;

.field public e:Lcom/transsion/sdk/oneid/data/GroupHashInfo;

.field public f:J

.field public g:J

.field public h:Lcom/transsion/ga/anehat;

.field public final i:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public final j:Ljava/util/concurrent/locks/ReentrantLock;

.field public final k:Landroid/content/Context;

.field public l:Lcom/transsion/sdk/oneid/data/OdIdInfo;

.field public m:Ljava/util/concurrent/ConcurrentHashMap;

.field public final n:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/transsion/sdk/oneid/e;->c:Landroid/os/HandlerThread;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/transsion/sdk/oneid/e;->f:J

    iput-wide v0, p0, Lcom/transsion/sdk/oneid/e;->g:J

    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/transsion/sdk/oneid/e;->j:Ljava/util/concurrent/locks/ReentrantLock;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/transsion/sdk/oneid/e;->n:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p1, p0, Lcom/transsion/sdk/oneid/e;->k:Landroid/content/Context;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/transsion/sdk/oneid/e;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Lcom/transsion/sdk/oneid/e;->c()V

    iget-object v0, p0, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f110078

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    :cond_0
    invoke-static {p1}, Loneid/b;->a(Landroid/content/Context;)Loneid/b;

    move-result-object v1

    const-string v2, "one_id_first_launch"

    invoke-virtual {v1, v2}, Loneid/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/16 v3, 0xc8

    if-eqz v1, :cond_1

    sget v1, Lcom/transsion/sdk/oneid/OneID;->b:I

    if-lez v1, :cond_1

    invoke-static {p1}, Lcom/transsion/sdk/oneid/d;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "First launch delay "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v4, Lcom/transsion/sdk/oneid/OneID;->b:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " sec init"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    sget v0, Lcom/transsion/sdk/oneid/OneID;->b:I

    int-to-long v0, v0

    const-wide/16 v4, 0x3e8

    mul-long/2addr v0, v4

    invoke-virtual {p0, v3, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    invoke-static {p1}, Loneid/b;->a(Landroid/content/Context;)Loneid/b;

    move-result-object p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Loneid/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    invoke-virtual {p0, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/transsion/sdk/oneid/e;
    .locals 2

    .line 1
    sget-object v0, Lcom/transsion/sdk/oneid/e;->a:Lcom/transsion/sdk/oneid/e;

    if-nez v0, :cond_1

    const-class v0, Lcom/transsion/sdk/oneid/e;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/transsion/sdk/oneid/e;->a:Lcom/transsion/sdk/oneid/e;

    if-nez v1, :cond_0

    new-instance v1, Lcom/transsion/sdk/oneid/e;

    invoke-direct {v1, p0}, Lcom/transsion/sdk/oneid/e;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/transsion/sdk/oneid/e;->a:Lcom/transsion/sdk/oneid/e;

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
    sget-object p0, Lcom/transsion/sdk/oneid/e;->a:Lcom/transsion/sdk/oneid/e;

    return-object p0
.end method


# virtual methods
.method public final a(ILcom/transsion/sdk/oneid/data/AppIdInfo;)V
    .locals 4

    .line 2
    iget-object v0, p0, Lcom/transsion/sdk/oneid/e;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/transsion/sdk/oneid/d;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    const-string v1, "onOdidRequestRetry"

    invoke-virtual {v0, v1}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    iget v0, p2, Lcom/transsion/sdk/oneid/data/AppIdInfo;->retryTimes:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p2, Lcom/transsion/sdk/oneid/data/AppIdInfo;->retryTimes:I

    iget-wide v0, p2, Lcom/transsion/sdk/oneid/data/AppIdInfo;->retryRequestDelay:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const-wide/16 v0, 0xbb8

    goto :goto_0

    :cond_0
    const-wide/16 v2, 0x2

    mul-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    add-long/2addr v0, v2

    const-wide/32 v2, 0x927c0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    :goto_0
    iput-wide v0, p2, Lcom/transsion/sdk/oneid/data/AppIdInfo;->retryRequestDelay:J

    iget-object v0, p0, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    const/16 v1, 0x12f

    invoke-static {v0, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    iput-object p2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iput p1, v0, Landroid/os/Message;->arg1:I

    iget-object p0, p0, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    iget-wide p1, p2, Lcom/transsion/sdk/oneid/data/AppIdInfo;->retryRequestDelay:J

    invoke-virtual {p0, v0, p1, p2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_1
    return-void
.end method

.method public final a(Landroid/os/Message;)V
    .locals 4

    .line 3
    iget-object v0, p0, Lcom/transsion/sdk/oneid/e;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/transsion/sdk/oneid/d;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lcom/transsion/sdk/oneid/e;->f:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const-wide/16 v0, 0xbb8

    goto :goto_0

    :cond_0
    const-wide/16 v2, 0x2

    mul-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    add-long/2addr v0, v2

    const-wide/32 v2, 0x927c0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    :goto_0
    iput-wide v0, p0, Lcom/transsion/sdk/oneid/e;->f:J

    iget-object v0, p0, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    iget-wide v1, p0, Lcom/transsion/sdk/oneid/e;->f:J

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_1
    return-void
.end method

.method public final a(Lcom/transsion/sdk/oneid/data/IdChangeInfo;)V
    .locals 4

    .line 4
    sget-object v0, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onFpIdChanged type = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lcom/transsion/sdk/oneid/data/IdChangeInfo;->id_type:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/sdk/oneid/e;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/sdk/oneid/data/IdChangeInfo;

    iget-object v2, v1, Lcom/transsion/sdk/oneid/data/IdChangeInfo;->id_type:Ljava/lang/String;

    iget-object v3, p1, Lcom/transsion/sdk/oneid/data/IdChangeInfo;->id_type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    invoke-virtual {p0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    :cond_2
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 6

    .line 5
    sget-object v0, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    const-string v1, "onFpPostComplete"

    invoke-virtual {v0, v1}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/transsion/sdk/oneid/e;->g:J

    :try_start_0
    iget-object v0, p0, Lcom/transsion/sdk/oneid/e;->k:Landroid/content/Context;

    invoke-static {v0}, Loneid/b;->a(Landroid/content/Context;)Loneid/b;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "last_post_time"

    :try_start_1
    iget-wide v2, p0, Lcom/transsion/sdk/oneid/e;->g:J

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Long;->intValue()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Loneid/b;->a(Ljava/lang/String;I)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "fp_hash"

    invoke-virtual {v0, p0, p1}, Loneid/b;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    sget-object p1, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/transsion/core/log/ObjectLogUtils;->e(Ljava/io/Serializable;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public final a(Ljava/lang/String;ILcom/transsion/sdk/oneid/data/AppIdInfo;)V
    .locals 10

    const-string v0, ""

    const-string v1, "appIdInfoListJson : "

    sget-object v2, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onOdidRequestComplete appId : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "code"

    const/4 v4, 0x0

    invoke-virtual {v3, p1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    const-string p1, "msg"

    invoke-virtual {v3, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v5, "time"

    const-wide/16 v6, 0x0

    invoke-virtual {v3, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    const-string v5, "odid"

    invoke-virtual {v3, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p3, Lcom/transsion/sdk/oneid/data/AppIdInfo;->odid:Ljava/lang/String;

    iput v4, p3, Lcom/transsion/sdk/oneid/data/AppIdInfo;->retryTimes:I

    iput-wide v6, p3, Lcom/transsion/sdk/oneid/data/AppIdInfo;->retryRequestDelay:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p3, Lcom/transsion/sdk/oneid/data/AppIdInfo;->lastRequestTime:J

    const-wide/16 v3, 0x3e8

    mul-long/2addr v8, v3

    iput-wide v8, p3, Lcom/transsion/sdk/oneid/data/AppIdInfo;->waitTime:J

    iput-object p1, p3, Lcom/transsion/sdk/oneid/data/AppIdInfo;->msg:Ljava/lang/String;

    iget-object p1, p0, Lcom/transsion/sdk/oneid/e;->k:Landroid/content/Context;

    invoke-static {p1}, Loneid/b;->a(Landroid/content/Context;)Loneid/b;

    move-result-object p1

    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iget-object v3, p0, Lcom/transsion/sdk/oneid/e;->m:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v4, Lcom/transsion/sdk/oneid/e$a;

    invoke-direct {v4}, Lcom/transsion/sdk/oneid/e$a;-><init>()V

    .line 6
    iget-object v4, v4, Lcom/google/gson/reflect/TypeToken;->type:Ljava/lang/reflect/Type;

    .line 7
    new-instance v5, Ljava/io/StringWriter;

    invoke-direct {v5}, Ljava/io/StringWriter;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 8
    :try_start_1
    invoke-virtual {v0, v5}, Lcom/google/gson/Gson;->newJsonWriter(Ljava/io/Writer;)Lcom/google/gson/stream/JsonWriter;

    move-result-object v6

    invoke-virtual {v0, v3, v4, v6}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;Ljava/lang/reflect/Type;Lcom/google/gson/stream/JsonWriter;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 9
    :try_start_2
    invoke-virtual {v5}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    .line 10
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    const-string v1, "appid_info_list"

    invoke-virtual {p1, v1, v0}, Loneid/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    const/16 v0, 0x12f

    invoke-static {p1, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p1

    iput-object p3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iput p2, p1, Landroid/os/Message;->arg1:I

    iget-object p0, p0, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    invoke-virtual {p0, p1, v8, v9}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_0

    :catch_0
    move-exception p0

    .line 11
    new-instance p1, Lcom/google/gson/JsonIOException;

    invoke-direct {p1, p0}, Lcom/google/gson/JsonIOException;-><init>(Ljava/lang/Exception;)V

    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-exception p0

    .line 12
    sget-object p1, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/transsion/core/log/ObjectLogUtils;->e(Ljava/io/Serializable;)V

    :goto_0
    return-void
.end method

.method public final c()V
    .locals 4

    iget-object v0, p0, Lcom/transsion/sdk/oneid/e;->j:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v1

    if-eqz v1, :cond_3

    :try_start_0
    iget-object v1, p0, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    if-eqz v1, :cond_1

    iget-object v2, p0, Lcom/transsion/sdk/oneid/e;->c:Landroid/os/HandlerThread;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const/16 v2, 0xc9

    invoke-virtual {v1, v2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object p0, p0, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    invoke-virtual {p0, v2}, Landroid/os/Handler;->removeMessages(I)V

    goto :goto_1

    :cond_1
    :goto_0
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "OneID Worker"

    const/16 v3, 0xa

    invoke-direct {v1, v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v1, p0, Lcom/transsion/sdk/oneid/e;->c:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    new-instance v1, Landroid/os/Handler;

    iget-object v2, p0, Lcom/transsion/sdk/oneid/e;->c:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v1, p0, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catch_0
    move-exception p0

    :try_start_1
    sget-object v1, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/transsion/core/log/ObjectLogUtils;->e(Ljava/io/Serializable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_2
    :goto_1
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_2

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0

    :cond_3
    :goto_2
    return-void
.end method

.method public final d()V
    .locals 4

    iget-object v0, p0, Lcom/transsion/sdk/oneid/e;->m:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/transsion/sdk/oneid/e;->k:Landroid/content/Context;

    invoke-static {v0}, Loneid/b;->a(Landroid/content/Context;)Loneid/b;

    move-result-object v0

    const-string v1, "appid_info_list"

    invoke-virtual {v0, v1}, Loneid/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "AppId Records : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    :try_start_0
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    new-instance v2, Lcom/transsion/sdk/oneid/e$a;

    invoke-direct {v2}, Lcom/transsion/sdk/oneid/e$a;-><init>()V

    iget-object v2, v2, Lcom/google/gson/reflect/TypeToken;->type:Ljava/lang/reflect/Type;

    invoke-virtual {v1, v0, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ConcurrentHashMap;

    iput-object v0, p0, Lcom/transsion/sdk/oneid/e;->m:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/transsion/core/log/ObjectLogUtils;->e(Ljava/io/Serializable;)V

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/transsion/sdk/oneid/e;->m:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v0, :cond_2

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/transsion/sdk/oneid/e;->m:Ljava/util/concurrent/ConcurrentHashMap;

    :cond_2
    return-void
.end method

.method public final e()V
    .locals 6

    iget-object v0, p0, Lcom/transsion/sdk/oneid/e;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/transsion/sdk/oneid/d;->e(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    const-string v1, "retry"

    invoke-virtual {v0, v1}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/transsion/sdk/oneid/e;->g:J

    cmp-long v5, v1, v3

    if-ltz v5, :cond_2

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x5265c00

    cmp-long v1, v1, v3

    if-ltz v1, :cond_1

    goto :goto_0

    :cond_1
    const-string p0, "Post time not yet reached"

    invoke-virtual {v0, p0}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/transsion/sdk/oneid/e;->j:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v1

    if-eqz v1, :cond_4

    :try_start_0
    iget-object v1, p0, Lcom/transsion/sdk/oneid/e;->c:Landroid/os/HandlerThread;

    if-nez v1, :cond_3

    invoke-virtual {p0}, Lcom/transsion/sdk/oneid/e;->c()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0

    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    if-eqz v0, :cond_5

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    const/16 v0, 0xc8

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_5
    :goto_2
    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "oneid"

    const-string v3, "Appid : "

    const-string v4, "--> new OdidInfo "

    const-string v5, "--> mOdidInfo set appID :"

    const/4 v6, 0x0

    :try_start_0
    iget v7, v0, Landroid/os/Message;->what:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6

    const/16 v10, 0x64

    iget-object v11, v1, Lcom/transsion/sdk/oneid/e;->k:Landroid/content/Context;

    if-eq v7, v10, :cond_1e

    const/16 v14, 0xc8

    const/4 v15, 0x1

    const-string v2, "https://ire-oneid.shalltry.com"

    const/16 v10, 0xc9

    if-eq v7, v14, :cond_15

    if-eq v7, v10, :cond_13

    iget-object v4, v1, Lcom/transsion/sdk/oneid/e;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v14, "code"

    const-string v13, " data = "

    const/16 v12, 0x12f

    const-string v8, "OneID disable or network unavailable"

    const-string v9, "code = "

    packed-switch v7, :pswitch_data_0

    move v1, v6

    goto/16 :goto_c

    :pswitch_0
    :try_start_1
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v4, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v7, 0x130

    invoke-virtual {v4, v7, v5}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    invoke-static {v11}, Lcom/transsion/sdk/oneid/d;->d(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_0

    sget-object v0, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    invoke-virtual {v0, v8}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    invoke-virtual {v0, v10}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return v6

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/transsion/sdk/oneid/e;->d()V

    iget-object v4, v1, Lcom/transsion/sdk/oneid/e;->m:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/transsion/sdk/oneid/data/AppIdInfo;

    if-nez v4, :cond_1

    new-instance v4, Lcom/transsion/sdk/oneid/data/AppIdInfo;

    invoke-direct {v4}, Lcom/transsion/sdk/oneid/data/AppIdInfo;-><init>()V

    iget-object v5, v1, Lcom/transsion/sdk/oneid/e;->m:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v7, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v5, v1, Lcom/transsion/sdk/oneid/e;->l:Lcom/transsion/sdk/oneid/data/OdIdInfo;

    if-eqz v5, :cond_1

    iput v0, v5, Lcom/transsion/sdk/oneid/data/OdIdInfo;->appid:I

    :cond_1
    iget-object v5, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    invoke-static {v5, v12}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v5

    iput v0, v5, Landroid/os/Message;->arg1:I

    iput-object v4, v5, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {v2}, Loneid/a;->isInitSuccess(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-wide/16 v9, 0xbb8

    goto :goto_0

    :cond_2
    const-wide/16 v9, 0x1770

    :goto_0
    iget-wide v13, v4, Lcom/transsion/sdk/oneid/data/AppIdInfo;->lastRequestTime:J

    cmp-long v2, v7, v13

    if-ltz v2, :cond_4

    sub-long v15, v7, v13

    move-wide/from16 v17, v7

    iget-wide v6, v4, Lcom/transsion/sdk/oneid/data/AppIdInfo;->waitTime:J

    cmp-long v2, v15, v6

    if-ltz v2, :cond_3

    goto :goto_1

    :cond_3
    add-long/2addr v13, v6

    sub-long v13, v13, v17

    invoke-static {v13, v14, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    :cond_4
    :goto_1
    iget-object v2, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    invoke-virtual {v2, v12, v4}, Landroid/os/Handler;->hasMessages(ILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_20

    iget-object v1, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    invoke-virtual {v1, v5, v9, v10}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    sget-object v1, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " delay "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ms refresh odid "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    goto/16 :goto_b

    :pswitch_1
    sget-object v3, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    const-string v4, "-->WHAT_REQUEST_ODID"

    invoke-virtual {v3, v4}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    iget v4, v0, Landroid/os/Message;->arg1:I

    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/transsion/sdk/oneid/data/AppIdInfo;

    iget-object v6, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    invoke-virtual {v6, v12, v0}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    invoke-static {v11}, Lcom/transsion/sdk/oneid/d;->d(Landroid/content/Context;)Z

    move-result v6

    if-nez v6, :cond_5

    invoke-virtual {v3, v8}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    invoke-virtual {v0, v10}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    const/4 v1, 0x0

    return v1

    :cond_5
    iget-object v6, v1, Lcom/transsion/sdk/oneid/e;->l:Lcom/transsion/sdk/oneid/data/OdIdInfo;

    if-eqz v6, :cond_20

    iput v4, v6, Lcom/transsion/sdk/oneid/data/OdIdInfo;->appid:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v1, Lcom/transsion/sdk/oneid/e;->l:Lcom/transsion/sdk/oneid/data/OdIdInfo;

    invoke-virtual {v5}, Lcom/transsion/sdk/oneid/data/OneBaseInfo;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    iget-object v5, v1, Lcom/transsion/sdk/oneid/e;->l:Lcom/transsion/sdk/oneid/data/OdIdInfo;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2, v15}, Loneid/a;->getDomain(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/one/v1/odid"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5}, Lcom/transsion/sdk/oneid/data/OneBaseInfo;->toString()Ljava/lang/String;

    move-result-object v6

    iget v5, v5, Lcom/transsion/sdk/oneid/data/OdIdInfo;->appid:I

    invoke-static {v5, v2, v6}, Loneid/f;->a(ILjava/lang/String;Ljava/lang/String;)Loneid/i;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_6

    iget-object v5, v2, Loneid/i;->b:Ljava/lang/Object;

    iget v2, v2, Loneid/i;->a:I

    :try_start_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v7, v5

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    if-nez v2, :cond_6

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v1, v5, v4, v0}, Lcom/transsion/sdk/oneid/e;->a(Ljava/lang/String;ILcom/transsion/sdk/oneid/data/AppIdInfo;)V

    goto/16 :goto_b

    :cond_6
    const/4 v5, 0x3

    if-ne v2, v5, :cond_7

    const-string v2, "onOdidRequestGatewayError"

    invoke-virtual {v3, v2}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    invoke-static {v2, v12}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v2

    iput-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    iput v4, v2, Landroid/os/Message;->arg1:I

    iget-object v0, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    const-wide/16 v3, 0x3e8

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto/16 :goto_b

    :cond_7
    const/4 v3, 0x4

    if-eq v2, v3, :cond_20

    invoke-virtual {v1, v4, v0}, Lcom/transsion/sdk/oneid/e;->a(ILcom/transsion/sdk/oneid/data/AppIdInfo;)V

    goto/16 :goto_b

    :pswitch_2
    sget-object v3, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    const-string v5, "-->WHAT_POST_ID_CHANGE"

    invoke-virtual {v3, v5}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    const/16 v5, 0x12e

    invoke-virtual {v3, v5}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_8
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/transsion/sdk/oneid/data/IdChangeInfo;

    iget-object v7, v6, Lcom/transsion/sdk/oneid/data/IdChangeInfo;->pre_id:Ljava/lang/String;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_8

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_9
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_6

    if-lez v5, :cond_b

    :try_start_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2, v15}, Loneid/a;->getDomain(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/one/v1/change"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/google/gson/Gson;

    invoke-direct {v5}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v5, v3}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    invoke-static {v5, v2, v3}, Loneid/f;->a(ILjava/lang/String;Ljava/lang/String;)Loneid/i;

    move-result-object v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    iget-object v3, v2, Loneid/i;->b:Ljava/lang/Object;

    iget v2, v2, Loneid/i;->a:I

    :try_start_4
    sget-object v5, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v7, v3

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    if-nez v2, :cond_a

    const-wide/16 v5, 0x0

    iput-wide v5, v1, Lcom/transsion/sdk/oneid/e;->f:J
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    :try_start_5
    new-instance v2, Lorg/json/JSONObject;

    check-cast v3, Ljava/lang/String;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v14, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-nez v2, :cond_20

    invoke-static {v11, v4}, Lcom/transsion/sdk/oneid/d;->a(Landroid/content/Context;Ljava/util/concurrent/CopyOnWriteArrayList;)V

    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    invoke-virtual {v1, v0}, Lcom/transsion/sdk/oneid/e;->a(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    goto/16 :goto_b

    :catch_0
    move-exception v0

    :try_start_6
    sget-object v1, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/transsion/core/log/ObjectLogUtils;->e(Ljava/io/Serializable;)V

    goto/16 :goto_b

    :catch_1
    move-exception v0

    goto :goto_3

    :cond_a
    const/4 v3, 0x4

    if-eq v2, v3, :cond_20

    iget-object v2, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    const/16 v3, 0x12e

    invoke-static {v2, v3, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/transsion/sdk/oneid/e;->a(Landroid/os/Message;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    goto/16 :goto_b

    :goto_3
    :try_start_7
    sget-object v1, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    :goto_4
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_a

    :cond_b
    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v2

    if-lez v2, :cond_c

    invoke-static {v11, v4}, Lcom/transsion/sdk/oneid/d;->a(Landroid/content/Context;Ljava/util/concurrent/CopyOnWriteArrayList;)V

    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    :cond_c
    invoke-virtual {v1, v0}, Lcom/transsion/sdk/oneid/e;->a(Ljava/lang/String;)V

    goto/16 :goto_b

    :pswitch_3
    sget-object v3, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    const-string v5, "-->WHAT_POST_FP_DATA"

    invoke-virtual {v3, v5}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    iget-object v5, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    const/16 v6, 0x12d

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeMessages(I)V

    invoke-static {v11}, Lcom/transsion/sdk/oneid/d;->d(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_d

    invoke-virtual {v3, v8}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lcom/transsion/sdk/oneid/e;->f:J

    iget-object v0, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    invoke-virtual {v0, v10}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    const/4 v1, 0x0

    return v1

    :cond_d
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v5, v1, Lcom/transsion/sdk/oneid/e;->d:Lcom/transsion/sdk/oneid/data/GroupFpInfo;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2, v15}, Loneid/a;->getDomain(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/one/v1/log"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5}, Lcom/transsion/sdk/oneid/data/OneBaseInfo;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v6, v2, v5}, Loneid/f;->a(ILjava/lang/String;Ljava/lang/String;)Loneid/i;

    move-result-object v2
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6

    iget-object v5, v2, Loneid/i;->b:Ljava/lang/Object;

    iget v2, v2, Loneid/i;->a:I

    :try_start_8
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v7, v5

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    if-nez v2, :cond_f

    const-wide/16 v6, 0x0

    iput-wide v6, v1, Lcom/transsion/sdk/oneid/e;->f:J
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6

    :try_start_9
    new-instance v2, Lorg/json/JSONObject;

    check-cast v5, Ljava/lang/String;

    invoke-direct {v2, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v14, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-nez v2, :cond_20

    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-virtual {v1, v0}, Lcom/transsion/sdk/oneid/e;->a(Ljava/lang/String;)V

    goto/16 :goto_b

    :cond_e
    iget-object v1, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    const/16 v2, 0x12e

    invoke-static {v1, v2, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2

    goto/16 :goto_b

    :catch_2
    move-exception v0

    :try_start_a
    sget-object v1, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    goto/16 :goto_4

    :cond_f
    const/4 v3, 0x4

    if-eq v2, v3, :cond_20

    iget-object v2, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    const/16 v3, 0x12d

    invoke-static {v2, v3, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/transsion/sdk/oneid/e;->a(Landroid/os/Message;)V

    goto/16 :goto_b

    :pswitch_4
    sget-object v0, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    const-string v3, "-->WHAT_POST_FP_HASH"

    invoke-virtual {v0, v3}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    const/16 v4, 0x12c

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeMessages(I)V

    invoke-static {v11}, Lcom/transsion/sdk/oneid/d;->d(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_10

    invoke-virtual {v0, v8}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lcom/transsion/sdk/oneid/e;->f:J

    iget-object v0, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    invoke-virtual {v0, v10}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    const/4 v1, 0x0

    return v1

    :cond_10
    invoke-static {v2}, Loneid/a;->isInitSuccess(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_11

    const-string v2, "GslbSdk new domain is not ready"

    invoke-virtual {v0, v2}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    const/16 v2, 0x12c

    invoke-static {v0, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/transsion/sdk/oneid/e;->a(Landroid/os/Message;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_6

    const/4 v1, 0x0

    return v1

    :cond_11
    :try_start_b
    invoke-static {v11}, Loneid/b;->a(Landroid/content/Context;)Loneid/b;

    move-result-object v0

    const-string v2, "fp_hash"

    invoke-virtual {v0, v2}, Loneid/b;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_3

    goto :goto_5

    :catch_3
    const-string v0, ""

    :goto_5
    :try_start_c
    iget-object v2, v1, Lcom/transsion/sdk/oneid/e;->e:Lcom/transsion/sdk/oneid/data/GroupHashInfo;

    invoke-virtual {v2}, Lcom/transsion/sdk/oneid/data/OneBaseInfo;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/transsion/sdk/oneid/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " vs "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    iget-object v0, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    const/16 v1, 0x12d

    invoke-static {v0, v1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto/16 :goto_b

    :cond_12
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/transsion/sdk/oneid/e;->a(Ljava/lang/String;)V

    goto/16 :goto_b

    :cond_13
    sget-object v0, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    const-string v2, "-->WHAT_QUIT"

    invoke-virtual {v0, v2}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_6

    iget-object v2, v1, Lcom/transsion/sdk/oneid/e;->j:Ljava/util/concurrent/locks/ReentrantLock;

    :try_start_d
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_6

    if-eqz v0, :cond_20

    :try_start_e
    iget-object v0, v1, Lcom/transsion/sdk/oneid/e;->c:Landroid/os/HandlerThread;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    const/4 v3, 0x0

    iput-object v3, v1, Lcom/transsion/sdk/oneid/e;->c:Landroid/os/HandlerThread;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    :cond_14
    :try_start_f
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto/16 :goto_b

    :catchall_0
    move-exception v0

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    :cond_15
    sget-object v0, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    const-string v3, "-->WHAT_INIT 2.0.1.8"

    invoke-virtual {v0, v3}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    invoke-virtual {v11}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f110078

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_16

    invoke-virtual {v11}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    :cond_16
    invoke-static {v11}, Lcom/transsion/sdk/oneid/d;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_17

    const-string v2, "Only works in the main process"

    invoke-virtual {v0, v2}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v10, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_6

    const/4 v1, 0x0

    return v1

    :cond_17
    :try_start_10
    iget-object v0, v1, Lcom/transsion/sdk/oneid/e;->h:Lcom/transsion/ga/anehat;

    if-nez v0, :cond_18

    new-instance v0, Lcom/transsion/ga/anehat;

    invoke-direct {v0, v15}, Lcom/transsion/ga/anehat;-><init>(I)V

    iput-object v0, v1, Lcom/transsion/sdk/oneid/e;->h:Lcom/transsion/ga/anehat;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v3, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-direct {v0, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/transsion/sdk/oneid/e;->h:Lcom/transsion/ga/anehat;

    iget-object v5, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    const/4 v6, 0x0

    invoke-virtual {v11, v3, v0, v6, v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_4

    goto :goto_6

    :catch_4
    move-exception v0

    :try_start_11
    sget-object v3, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/transsion/core/log/ObjectLogUtils;->e(Ljava/io/Serializable;)V

    :cond_18
    :goto_6
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const-string v3, "ire-oneid.shalltry.com"

    const/4 v5, 0x0

    aput-object v3, v0, v5

    const-string v3, "oneid-dev-sg.shalltry.com"

    aput-object v3, v0, v15

    const/4 v3, 0x0

    invoke-static {v11, v0, v3}, Loneid/a;->init(Landroid/content/Context;[Ljava/lang/String;Lcom/transsion/gslb/GslbSdk$InitListener;)V

    new-instance v0, Lcom/transsion/sdk/oneid/data/GroupFpInfo;

    invoke-direct {v0, v11, v1}, Lcom/transsion/sdk/oneid/data/GroupFpInfo;-><init>(Landroid/content/Context;Landroid/os/Handler$Callback;)V

    iput-object v0, v1, Lcom/transsion/sdk/oneid/e;->d:Lcom/transsion/sdk/oneid/data/GroupFpInfo;

    new-instance v3, Lcom/transsion/sdk/oneid/data/GroupHashInfo;

    invoke-direct {v3, v0}, Lcom/transsion/sdk/oneid/data/GroupHashInfo;-><init>(Lcom/transsion/sdk/oneid/data/GroupFpInfo;)V

    iput-object v3, v1, Lcom/transsion/sdk/oneid/e;->e:Lcom/transsion/sdk/oneid/data/GroupHashInfo;

    new-instance v0, Lcom/transsion/sdk/oneid/data/OdIdInfo;

    iget-object v3, v1, Lcom/transsion/sdk/oneid/e;->d:Lcom/transsion/sdk/oneid/data/GroupFpInfo;

    invoke-direct {v0, v3}, Lcom/transsion/sdk/oneid/data/OdIdInfo;-><init>(Lcom/transsion/sdk/oneid/data/GroupFpInfo;)V

    iput-object v0, v1, Lcom/transsion/sdk/oneid/e;->l:Lcom/transsion/sdk/oneid/data/OdIdInfo;

    sget-object v0, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v1, Lcom/transsion/sdk/oneid/e;->l:Lcom/transsion/sdk/oneid/data/OdIdInfo;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    iget-wide v3, v1, Lcom/transsion/sdk/oneid/e;->g:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-nez v3, :cond_19

    invoke-static {v11}, Loneid/b;->a(Landroid/content/Context;)Loneid/b;

    move-result-object v3

    const-string v4, "last_post_time"

    invoke-virtual {v3, v4}, Loneid/b;->a(Ljava/lang/String;)I

    move-result v3

    int-to-long v3, v3

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    iput-wide v3, v1, Lcom/transsion/sdk/oneid/e;->g:J

    :cond_19
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, v1, Lcom/transsion/sdk/oneid/e;->g:J

    cmp-long v7, v3, v5

    if-ltz v7, :cond_1b

    sub-long/2addr v3, v5

    const-wide/32 v5, 0x5265c00

    cmp-long v3, v3, v5

    if-ltz v3, :cond_1a

    goto :goto_7

    :cond_1a
    const-string v2, "Post time not yet reached"

    invoke-virtual {v0, v2}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    goto :goto_9

    :cond_1b
    :goto_7
    iget-object v0, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    const/16 v3, 0x12c

    invoke-virtual {v0, v3}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_1d

    iget-object v0, v1, Lcom/transsion/sdk/oneid/e;->b:Landroid/os/Handler;

    invoke-static {v2}, Loneid/a;->isInitSuccess(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c

    const/16 v2, 0x12c

    const-wide/16 v12, 0xbb8

    goto :goto_8

    :cond_1c
    const/16 v2, 0x12c

    const-wide/16 v12, 0x1770

    :goto_8
    invoke-virtual {v0, v2, v12, v13}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_1d
    :goto_9
    iget-object v0, v1, Lcom/transsion/sdk/oneid/e;->n:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v15}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto/16 :goto_b

    :cond_1e
    sget-object v3, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    const-string v4, "-->WHAT_GET_PROP_RET"

    invoke-virtual {v3, v4}, Lcom/transsion/core/log/ObjectLogUtils;->d(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_20

    const-string v3, "UNKNOWN"

    invoke-static {v0, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_20

    iget-object v3, v1, Lcom/transsion/sdk/oneid/e;->d:Lcom/transsion/sdk/oneid/data/GroupFpInfo;

    if-eqz v3, :cond_20

    iget-object v3, v3, Lcom/transsion/sdk/oneid/data/GroupFpInfo;->dids:Lcom/transsion/sdk/oneid/data/UniqueIdInfo;

    iget-object v3, v3, Lcom/transsion/sdk/oneid/data/UniqueIdInfo;->tsid:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1f

    iget-object v3, v1, Lcom/transsion/sdk/oneid/e;->d:Lcom/transsion/sdk/oneid/data/GroupFpInfo;

    iget-object v3, v3, Lcom/transsion/sdk/oneid/data/GroupFpInfo;->dids:Lcom/transsion/sdk/oneid/data/UniqueIdInfo;

    iput-object v0, v3, Lcom/transsion/sdk/oneid/data/UniqueIdInfo;->tsid:Ljava/lang/String;

    iget-object v4, v1, Lcom/transsion/sdk/oneid/e;->e:Lcom/transsion/sdk/oneid/data/GroupHashInfo;

    invoke-virtual {v4, v3}, Lcom/transsion/sdk/oneid/data/GroupHashInfo;->updateDidsHash(Lcom/transsion/sdk/oneid/data/UniqueIdInfo;)V

    iget-object v1, v1, Lcom/transsion/sdk/oneid/e;->l:Lcom/transsion/sdk/oneid/data/OdIdInfo;

    iput-object v0, v1, Lcom/transsion/sdk/oneid/data/OdIdInfo;->tsid:Ljava/lang/String;

    invoke-static {v11}, Loneid/b;->a(Landroid/content/Context;)Loneid/b;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->intValue()I

    move-result v3
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_6

    :try_start_12
    invoke-virtual {v1, v2, v0}, Loneid/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "oneid_time"

    invoke-virtual {v1, v0, v3}, Loneid/b;->a(Ljava/lang/String;I)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_5

    goto :goto_b

    :catch_5
    move-exception v0

    :try_start_13
    sget-object v1, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    goto/16 :goto_4

    :goto_a
    invoke-virtual {v1, v0}, Lcom/transsion/core/log/ObjectLogUtils;->e(Ljava/io/Serializable;)V

    goto :goto_b

    :cond_1f
    iget-object v2, v1, Lcom/transsion/sdk/oneid/e;->d:Lcom/transsion/sdk/oneid/data/GroupFpInfo;

    iget-object v2, v2, Lcom/transsion/sdk/oneid/data/GroupFpInfo;->dids:Lcom/transsion/sdk/oneid/data/UniqueIdInfo;

    iget-object v2, v2, Lcom/transsion/sdk/oneid/data/UniqueIdInfo;->tsid:Ljava/lang/String;

    invoke-static {v2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_20

    new-instance v2, Lcom/transsion/sdk/oneid/data/IdChangeInfo;
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_6

    const-string v3, "tsid"

    :try_start_14
    iget-object v4, v1, Lcom/transsion/sdk/oneid/e;->d:Lcom/transsion/sdk/oneid/data/GroupFpInfo;

    iget-object v4, v4, Lcom/transsion/sdk/oneid/data/GroupFpInfo;->dids:Lcom/transsion/sdk/oneid/data/UniqueIdInfo;

    iget-object v4, v4, Lcom/transsion/sdk/oneid/data/UniqueIdInfo;->tsid:Ljava/lang/String;

    invoke-direct {v2, v3, v4, v0}, Lcom/transsion/sdk/oneid/data/IdChangeInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/transsion/sdk/oneid/e;->a(Lcom/transsion/sdk/oneid/data/IdChangeInfo;)V

    iget-object v2, v1, Lcom/transsion/sdk/oneid/e;->d:Lcom/transsion/sdk/oneid/data/GroupFpInfo;

    iget-object v2, v2, Lcom/transsion/sdk/oneid/data/GroupFpInfo;->dids:Lcom/transsion/sdk/oneid/data/UniqueIdInfo;

    iput-object v0, v2, Lcom/transsion/sdk/oneid/data/UniqueIdInfo;->tsid:Ljava/lang/String;

    iget-object v3, v1, Lcom/transsion/sdk/oneid/e;->e:Lcom/transsion/sdk/oneid/data/GroupHashInfo;

    invoke-virtual {v3, v2}, Lcom/transsion/sdk/oneid/data/GroupHashInfo;->updateDidsHash(Lcom/transsion/sdk/oneid/data/UniqueIdInfo;)V

    iget-object v1, v1, Lcom/transsion/sdk/oneid/e;->l:Lcom/transsion/sdk/oneid/data/OdIdInfo;

    iput-object v0, v1, Lcom/transsion/sdk/oneid/data/OdIdInfo;->tsid:Ljava/lang/String;
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_6

    goto :goto_b

    :catch_6
    move-exception v0

    sget-object v1, Lcom/transsion/sdk/oneid/d;->a:Lcom/transsion/core/log/ObjectLogUtils;

    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/transsion/core/log/ObjectLogUtils;->e(Ljava/io/Serializable;)V

    :cond_20
    :goto_b
    const/4 v1, 0x0

    :goto_c
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x12c
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
