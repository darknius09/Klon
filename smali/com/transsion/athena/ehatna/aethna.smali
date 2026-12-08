.class public final Lcom/transsion/athena/ehatna/aethna;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static volatile a:Lcom/transsion/athena/ehatna/aethna;


# instance fields
.field public b:Lcom/transsion/athena/ehatna/athena;

.field public c:Ljava/lang/String;

.field public d:Z

.field public e:J

.field public volatile f:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/transsion/athena/ehatna/aethna;->e:J

    return-void
.end method

.method public static b()Lcom/transsion/athena/ehatna/aethna;
    .locals 2

    sget-object v0, Lcom/transsion/athena/ehatna/aethna;->a:Lcom/transsion/athena/ehatna/aethna;

    if-nez v0, :cond_1

    const-class v0, Lcom/transsion/athena/ehatna/aethna;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/transsion/athena/ehatna/aethna;->a:Lcom/transsion/athena/ehatna/aethna;

    if-nez v1, :cond_0

    new-instance v1, Lcom/transsion/athena/ehatna/aethna;

    invoke-direct {v1}, Lcom/transsion/athena/ehatna/aethna;-><init>()V

    sput-object v1, Lcom/transsion/athena/ehatna/aethna;->a:Lcom/transsion/athena/ehatna/aethna;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/transsion/athena/ehatna/aethna;->a:Lcom/transsion/athena/ehatna/aethna;

    return-object v0
.end method


# virtual methods
.method public final a(Lcom/transsion/athena/data/Track;)V
    .locals 6

    iget-boolean v0, p0, Lcom/transsion/athena/ehatna/aethna;->d:Z

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/transsion/athena/ehatna/aethna;->b:Lcom/transsion/athena/ehatna/athena;

    iget-wide v0, p0, Lcom/transsion/athena/ehatna/athena;->a:J

    .line 1
    iget-wide v2, p1, Lcom/transsion/athena/data/Track;->g:J

    .line 2
    iget-wide v4, p0, Lcom/transsion/athena/ehatna/athena;->b:J

    sub-long/2addr v2, v4

    add-long/2addr v2, v0

    const-wide v0, 0x17c376f1800L

    cmp-long p0, v2, v0

    if-gez p0, :cond_0

    .line 3
    iget-wide v2, p1, Lcom/transsion/athena/data/Track;->f:J

    .line 4
    :cond_0
    iput-wide v2, p1, Lcom/transsion/athena/data/Track;->f:J

    goto :goto_0

    .line 5
    :cond_1
    iget-object v0, p0, Lcom/transsion/athena/ehatna/aethna;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object p0, p0, Lcom/transsion/athena/ehatna/aethna;->c:Ljava/lang/String;

    .line 6
    iput-object p0, p1, Lcom/transsion/athena/data/Track;->h:Ljava/lang/String;

    :cond_2
    :goto_0
    return-void
.end method

.method public final a(J)Z
    .locals 9

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/transsion/athena/ehatna/aethna;->f:Z

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/transsion/athena/ehatna/aethna;->e:J

    const-wide v1, 0x17c376f1800L

    cmp-long v1, p1, v1

    if-lez v1, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    new-instance v8, Lcom/transsion/athena/ehatna/athena;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-object v7, p0, Lcom/transsion/athena/ehatna/aethna;->c:Ljava/lang/String;

    move-object v2, v8

    move-wide v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/transsion/athena/ehatna/athena;-><init>(JJLjava/lang/String;)V

    iput-object v8, p0, Lcom/transsion/athena/ehatna/aethna;->b:Lcom/transsion/athena/ehatna/athena;

    sub-long/2addr v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide p1

    const-wide/32 v0, 0x927c0

    cmp-long p1, p1, v0

    if-lez p1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/transsion/athena/ehatna/aethna;->d:Z

    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/transsion/athena/ehatna/aethna;->c:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 7
    sget-object p1, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    .line 8
    invoke-static {p1}, Lathena/athena/athena/athena/aethna;->a(Landroid/content/Context;)Lathena/athena/athena/athena/aethna;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string p2, "base_time"

    :try_start_1
    iget-object v0, p0, Lcom/transsion/athena/ehatna/aethna;->b:Lcom/transsion/athena/ehatna/athena;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-wide v2, v0, Lcom/transsion/athena/ehatna/athena;->a:J

    const-string v4, "serverTime"

    invoke-virtual {v1, v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    iget-wide v2, v0, Lcom/transsion/athena/ehatna/athena;->b:J

    const-string v4, "elapsedRealtime"

    invoke-virtual {v1, v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    iget-object v0, v0, Lcom/transsion/athena/ehatna/athena;->c:Ljava/lang/String;

    const-string v2, "bootId"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lathena/athena/athena/athena/aethna;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    new-instance p1, Lcom/transsion/athena/ehatna/athena;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-object v6, p0, Lcom/transsion/athena/ehatna/aethna;->c:Ljava/lang/String;

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lcom/transsion/athena/ehatna/athena;-><init>(JJLjava/lang/String;)V

    iput-object p1, p0, Lcom/transsion/athena/ehatna/aethna;->b:Lcom/transsion/athena/ehatna/athena;

    iput-boolean v0, p0, Lcom/transsion/athena/ehatna/aethna;->d:Z

    :cond_2
    :goto_0
    iget-boolean p0, p0, Lcom/transsion/athena/ehatna/aethna;->d:Z

    return p0
.end method
