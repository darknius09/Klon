.class public final Lcom/transsion/ga/AthenaAnalytics;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static volatile b:I

.field public static volatile c:Lcom/transsion/ga/AthenaAnalytics;

.field public static volatile f:I

.field public static volatile g:J

.field public static i:Landroid/content/Context;

.field public static k:Lcom/transsion/ga/athena;


# instance fields
.field public n:Lcom/transsion/athena/enatha/athena;

.field public o:Lcom/transsion/athena/athena;

.field public p:Z

.field public final q:Ljava/util/concurrent/CopyOnWriteArrayList;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x1

    sput v0, Lcom/transsion/ga/AthenaAnalytics;->b:I

    const/4 v0, -0x1

    sput v0, Lcom/transsion/ga/AthenaAnalytics;->f:I

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/transsion/ga/AthenaAnalytics;->g:J

    const/4 v0, 0x0

    sput-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/transsion/ga/AthenaAnalytics;->q:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method

.method public static enable(Z)V
    .locals 2

    sget-object v0, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setEnable isEnable = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;)V

    sput-boolean p0, Lcom/transsion/athena/config/data/model/ehanat;->u:Z

    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    if-nez v0, :cond_0

    const-string p0, "Init method not called."

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    return-void

    :cond_0
    sget v0, Lcom/transsion/ga/AthenaAnalytics;->f:I

    if-nez v0, :cond_1

    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    invoke-virtual {v0}, Lcom/transsion/ga/AthenaAnalytics;->e()Lcom/transsion/athena/enatha/athena;

    move-result-object v0

    if-eqz v0, :cond_1

    if-nez p0, :cond_1

    invoke-virtual {v0}, Lcom/transsion/athena/enatha/athena;->a$1()V

    :cond_1
    return-void
.end method

.method public static f()V
    .locals 3

    sget v0, Lcom/transsion/ga/AthenaAnalytics;->b:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/transsion/ga/AthenaAnalytics;->g()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget v0, Lcom/transsion/ga/AthenaAnalytics;->f:I

    if-nez v0, :cond_2

    invoke-static {}, Lcom/transsion/athena/hatnea/athena;->a()Lcom/transsion/athena/hatnea/athena;

    move-result-object v0

    iget-object v0, v0, Lcom/transsion/athena/hatnea/athena;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/athena/hatnea/anateh;

    instance-of v2, v1, Lcom/transsion/athena/hatnea/hatnea;

    if-eqz v2, :cond_1

    check-cast v1, Lcom/transsion/athena/hatnea/hatnea;

    iget-object v2, v1, Lcom/transsion/athena/hatnea/anateh;->b:Ljava/lang/Thread;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v1, v1, Lcom/transsion/athena/hatnea/anateh;->b:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static g()Z
    .locals 1

    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/transsion/athena/config/data/model/ehanat;->u:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static getInstance(J)Lcom/transsion/ga/AthenaAnalytics;
    .locals 8

    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_2

    const-class v0, Lcom/transsion/ga/AthenaAnalytics;

    monitor-enter v0

    :try_start_0
    sget-object v3, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    if-nez v3, :cond_1

    new-instance v3, Lcom/transsion/ga/AthenaAnalytics;

    invoke-direct {v3}, Lcom/transsion/ga/AthenaAnalytics;-><init>()V

    sput-object v3, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    sget v3, Lcom/transsion/ga/AthenaAnalytics;->f:I

    if-nez v3, :cond_0

    sget-object v3, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    invoke-virtual {v3}, Lcom/transsion/ga/AthenaAnalytics;->e()Lcom/transsion/athena/enatha/athena;

    move-result-object v3

    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v5, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    const/16 v6, 0xd

    invoke-direct {v5, v6, v3}, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v3, v5}, Lcom/transsion/athena/enatha/athena;->a(Ljava/lang/Runnable;)V

    new-instance v5, Landroidx/lifecycle/LiveData$1;

    invoke-direct {v5, v3}, Landroidx/lifecycle/LiveData$1;-><init>(Lcom/transsion/athena/enatha/athena;)V

    const-wide/16 v6, 0xbb8

    invoke-virtual {v3, v5, v6, v7}, Lcom/transsion/athena/enatha/athena;->a(Ljava/lang/Runnable;J)V

    new-instance v5, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda0;

    const/4 v6, 0x2

    invoke-direct {v5, v6}, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda0;-><init>(I)V

    const-wide/16 v6, 0x1770

    invoke-virtual {v3, v5, v6, v7}, Lcom/transsion/athena/enatha/athena;->a(Ljava/lang/Runnable;J)V

    new-instance v5, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda0;

    invoke-direct {v5, v1}, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    new-instance v5, Lcom/transsion/core/log/LogUtils$1;

    invoke-direct {v5, v4, v1}, Lcom/transsion/core/log/LogUtils$1;-><init>(Landroid/os/Handler;I)V

    const-wide/32 v6, 0x36ee80

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    new-instance v4, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda0;

    const/4 v5, 0x3

    invoke-direct {v4, v5}, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-virtual {v3, v4}, Lcom/transsion/athena/enatha/athena;->a(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    sget-object v3, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    sget-object v4, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    const-string v5, "AthenaAnalytics bindTrackService"

    invoke-static {v5}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;)V

    new-instance v5, Landroid/content/Intent;

    const-class v6, Lcom/transsion/athena/aidl/AthenaTrackService;

    invoke-direct {v5, v4, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    new-instance v6, Lcom/transsion/ga/aethna;

    invoke-direct {v6, v1, v3}, Lcom/transsion/ga/aethna;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v4, v5, v6, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v3

    :try_start_2
    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :cond_1
    :goto_0
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :cond_2
    :goto_1
    sget-object v0, Lcom/transsion/athena/taaneh/anehat;->a:Ljava/lang/String;

    const-wide/16 v3, 0x3e7

    cmp-long v0, p0, v3

    if-lez v0, :cond_3

    const-wide/16 v3, 0x270f

    cmp-long v0, p0, v3

    if-gtz v0, :cond_3

    move v0, v2

    goto :goto_2

    :cond_3
    move v0, v1

    :goto_2
    if-eqz v0, :cond_7

    long-to-int p0, p0

    sget p1, Lcom/transsion/ga/AthenaAnalytics;->f:I

    if-nez p1, :cond_5

    sget-object p1, Lcom/transsion/athena/data/athena;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_3

    :cond_4
    move p1, v1

    :goto_3
    if-eqz p1, :cond_5

    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    const/16 v0, 0x190

    iput v0, p1, Landroid/os/Message;->what:I

    iput p0, p1, Landroid/os/Message;->arg1:I

    sget-object p0, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    invoke-virtual {p0}, Lcom/transsion/ga/AthenaAnalytics;->e()Lcom/transsion/athena/enatha/athena;

    move-result-object p0

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/transsion/athena/enatha/athena;->a(Landroid/os/Message;J)V

    goto :goto_4

    :cond_5
    sget p1, Lcom/transsion/ga/AthenaAnalytics;->f:I

    if-ne p1, v2, :cond_7

    sget-object p1, Lcom/transsion/athena/data/athena;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    move-result v1

    :cond_6
    if-eqz v1, :cond_7

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "multi process appid "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " register successful"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    :cond_7
    :goto_4
    sget-object p0, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    return-object p0
.end method


# virtual methods
.method public final a(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V
    .locals 3

    sget v0, Lcom/transsion/ga/AthenaAnalytics;->f:I

    if-eqz v0, :cond_2

    sget v0, Lcom/transsion/ga/AthenaAnalytics;->b:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    if-eqz v0, :cond_3

    sget-object v0, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    const-string v0, ""

    :try_start_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p2, Lcom/transsion/athena/data/TrackData;->a:Lorg/json/JSONObject;

    const-string v2, "scode"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/transsion/ga/AthenaAnalytics;->c(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_1

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/transsion/ga/AthenaAnalytics;->e()Lcom/transsion/athena/enatha/athena;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/transsion/athena/enatha/athena;->a(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V

    :cond_3
    :goto_1
    return-void
.end method

.method public final c(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/transsion/ga/AthenaAnalytics;->o:Lcom/transsion/athena/athena;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/transsion/ga/AthenaAnalytics;->p:Z

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lcom/transsion/athena/data/TrackData;->c()I

    move-result v0

    const/high16 v1, 0x80000

    if-ge v0, v1, :cond_0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "TrackByAidl tid : %d, eventName : %s"

    const/4 v2, 0x2

    :try_start_1
    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object p1, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/ga/AthenaAnalytics;->o:Lcom/transsion/athena/athena;

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/transsion/athena/athena;->a(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V

    goto :goto_0

    :cond_0
    const-string p0, "TrackByAidl trackData size is too large, ignored !!"

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/transsion/ga/AthenaAnalytics;->q:Ljava/util/concurrent/CopyOnWriteArrayList;

    :try_start_2
    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    const/16 v1, 0x64

    if-ge v0, v1, :cond_2

    new-instance v0, Lcom/transsion/athena/data/TrackDataWrapper;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/transsion/athena/data/TrackDataWrapper;-><init>(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final e()Lcom/transsion/athena/enatha/athena;
    .locals 4

    iget-object v0, p0, Lcom/transsion/ga/AthenaAnalytics;->n:Lcom/transsion/athena/enatha/athena;

    if-nez v0, :cond_7

    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    if-eqz v0, :cond_7

    sget v0, Lcom/transsion/ga/AthenaAnalytics;->b:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-static {v0}, Lcom/transsion/athena/taaneh/anehat;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    sput v1, Lcom/transsion/ga/AthenaAnalytics;->b:I

    :cond_0
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    sget v3, Lcom/transsion/ga/AthenaAnalytics;->b:I

    if-eq v3, v1, :cond_4

    if-eq v3, v2, :cond_1

    const/4 v1, 0x3

    if-eq v3, v1, :cond_4

    const/4 v0, 0x0

    goto :goto_2

    :cond_1
    sget-object v1, Lcom/transsion/athena/enatha/aethna;->c:Lcom/transsion/athena/enatha/aethna;

    if-nez v1, :cond_3

    const-class v1, Lcom/transsion/athena/enatha/aethna;

    monitor-enter v1

    :try_start_0
    sget-object v2, Lcom/transsion/athena/enatha/aethna;->c:Lcom/transsion/athena/enatha/aethna;

    if-nez v2, :cond_2

    new-instance v2, Lcom/transsion/athena/enatha/aethna;

    invoke-direct {v2, v0}, Lcom/transsion/athena/enatha/aethna;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/transsion/athena/enatha/aethna;->c:Lcom/transsion/athena/enatha/aethna;

    :cond_2
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_3
    :goto_0
    sget-object v0, Lcom/transsion/athena/enatha/aethna;->c:Lcom/transsion/athena/enatha/aethna;

    goto :goto_2

    :cond_4
    sget-object v1, Lcom/transsion/athena/enatha/enatha;->c:Lcom/transsion/athena/enatha/enatha;

    if-nez v1, :cond_6

    const-class v1, Lcom/transsion/athena/enatha/enatha;

    monitor-enter v1

    :try_start_1
    sget-object v2, Lcom/transsion/athena/enatha/enatha;->c:Lcom/transsion/athena/enatha/enatha;

    if-nez v2, :cond_5

    new-instance v2, Lcom/transsion/athena/enatha/enatha;

    invoke-direct {v2, v0}, Lcom/transsion/athena/enatha/enatha;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/transsion/athena/enatha/enatha;->c:Lcom/transsion/athena/enatha/enatha;

    :cond_5
    monitor-exit v1

    goto :goto_1

    :catchall_1
    move-exception p0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0

    :cond_6
    :goto_1
    sget-object v0, Lcom/transsion/athena/enatha/enatha;->c:Lcom/transsion/athena/enatha/enatha;

    :goto_2
    iput-object v0, p0, Lcom/transsion/ga/AthenaAnalytics;->n:Lcom/transsion/athena/enatha/athena;

    :cond_7
    iget-object p0, p0, Lcom/transsion/ga/AthenaAnalytics;->n:Lcom/transsion/athena/enatha/athena;

    return-object p0
.end method

.method public final track(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V
    .locals 2

    sget-object v0, Lcom/transsion/athena/taaneh/anehat;->a:Ljava/lang/String;

    invoke-static {p3, p4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_1

    const/16 v1, 0xc

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_5

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_5

    :cond_2
    sget-object v0, Lcom/transsion/athena/data/athena;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {p3, p4}, Lcom/transsion/athena/taaneh/anehat;->a(J)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "The tid "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " is not belong the app"

    :goto_2
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    return-void

    :cond_3
    if-eqz p2, :cond_4

    :goto_3
    :try_start_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/transsion/ga/AthenaAnalytics;->a(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V

    goto :goto_4

    :cond_4
    new-instance p2, Lcom/transsion/athena/data/TrackData;

    invoke-direct {p2}, Lcom/transsion/athena/data/TrackData;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception p0

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :goto_4
    return-void

    :cond_5
    :goto_5
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "The parameter tid : "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " or event name : "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is illegal."

    goto :goto_2
.end method
