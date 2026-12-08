.class public final Lcom/transsion/ga/athena;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# instance fields
.field public final a:Landroid/os/Handler;

.field public b:I

.field public c:Z

.field public d:Landroidx/lifecycle/LiveData$1;

.field public e:J

.field public f:I

.field public g:Ljava/lang/String;

.field public h:J

.field public i:I

.field public final j:Ljava/util/LinkedList;

.field public k:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/transsion/ga/athena;->a:Landroid/os/Handler;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/ga/athena;->c:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/transsion/ga/athena;->e:J

    const/4 v0, 0x0

    iput v0, p0, Lcom/transsion/ga/athena;->f:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/transsion/ga/athena;->g:Ljava/lang/String;

    iput v0, p0, Lcom/transsion/ga/athena;->i:I

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/transsion/ga/athena;->j:Ljava/util/LinkedList;

    return-void
.end method


# virtual methods
.method public final onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Loneid/a;->b:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public final onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    sget-object p0, Loneid/a;->b:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->clear()V

    const/4 p0, 0x0

    sput-object p0, Loneid/a;->b:Ljava/lang/ref/WeakReference;

    :cond_0
    return-void
.end method

.method public final onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public final onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public final onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public final onActivityStarted(Landroid/app/Activity;)V
    .locals 8

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iget v3, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    if-ne v3, v0, :cond_1

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    if-eq v2, v0, :cond_2

    :cond_1
    move v2, v0

    goto :goto_1

    :cond_2
    :goto_0
    move v2, v1

    :goto_1
    if-eqz v2, :cond_b

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    sget-boolean v3, Lcom/transsion/athena/config/data/model/ehanat;->B:Z

    if-eqz v3, :cond_3

    iget v3, p0, Lcom/transsion/ga/athena;->i:I

    add-int/2addr v3, v0

    iput v3, p0, Lcom/transsion/ga/athena;->i:I

    iget-object v4, p0, Lcom/transsion/ga/athena;->j:Ljava/util/LinkedList;

    new-instance v5, Lcom/transsion/ga/athena$aethna;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    invoke-direct {v5, v3, v6, v7, v2}, Lcom/transsion/ga/athena$aethna;-><init>(IJLjava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    :cond_3
    iget v3, p0, Lcom/transsion/ga/athena;->b:I

    add-int/2addr v3, v0

    iput v3, p0, Lcom/transsion/ga/athena;->b:I

    if-gt v3, v0, :cond_a

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/transsion/ga/athena;->h:J

    iget-boolean v3, p0, Lcom/transsion/ga/athena;->c:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v3, :cond_a

    :try_start_1
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    :try_start_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    :goto_2
    sput-object v3, Lcom/transsion/athena/config/data/model/ehanat;->t:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/transsion/ga/athena;->e:J
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :try_start_3
    invoke-virtual {p1}, Landroid/app/Activity;->getReferrer()Landroid/net/Uri;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/transsion/ga/athena;->g:Ljava/lang/String;

    :cond_4
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    iget-object v4, p0, Lcom/transsion/ga/athena;->g:Ljava/lang/String;

    sget-object v5, Lcom/transsion/athena/taaneh/anehat;->a:Ljava/lang/String;

    if-nez v3, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v3}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v5

    invoke-virtual {v3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-string v6, "android.intent.action.MAIN"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    if-eqz v5, :cond_6

    const-string v3, "android.intent.category.LAUNCHER"

    invoke-interface {v5, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_3

    :cond_6
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    move v0, v1

    goto :goto_3

    :cond_7
    const/4 v0, 0x2

    :goto_3
    iput v0, p0, Lcom/transsion/ga/athena;->f:I

    iget-object v0, p0, Lcom/transsion/ga/athena;->g:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x3

    iput p1, p0, Lcom/transsion/ga/athena;->f:I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_4

    :catch_1
    move-exception p1

    :try_start_4
    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :cond_8
    :goto_4
    sget-object p1, Lcom/transsion/athena/data/athena;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/16 v4, 0x270f

    if-eq v3, v4, :cond_9

    new-instance v3, Lcom/transsion/athena/data/TrackData;

    invoke-direct {v3}, Lcom/transsion/athena/data/TrackData;-><init>()V

    const-string v4, "purl"

    invoke-virtual {v3, v4, v2}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v4, v5}, Lcom/transsion/ga/AthenaAnalytics;->getInstance(J)Lcom/transsion/ga/AthenaAnalytics;

    move-result-object v4
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    const-string v5, "page_enter"

    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v6, v0

    invoke-virtual {v4, v5, v3, v6, v7}, Lcom/transsion/ga/AthenaAnalytics;->track(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V

    goto :goto_5

    :cond_a
    iput-boolean v1, p0, Lcom/transsion/ga/athena;->c:Z

    iget-object p1, p0, Lcom/transsion/ga/athena;->d:Landroidx/lifecycle/LiveData$1;

    if-eqz p1, :cond_b

    iget-object v0, p0, Lcom/transsion/ga/athena;->a:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/transsion/ga/athena;->d:Landroidx/lifecycle/LiveData$1;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_6

    :catch_2
    move-exception p0

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :cond_b
    :goto_6
    return-void
.end method

.method public final onActivityStopped(Landroid/app/Activity;)V
    .locals 12

    const-string v0, "ext"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iget v3, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    if-eq v2, v4, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    move v4, v1

    :cond_2
    :goto_1
    if-eqz v4, :cond_c

    :try_start_0
    sget-boolean v2, Lcom/transsion/athena/config/data/model/ehanat;->B:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "t"

    const-string v4, ""

    const-string v5, "s_id"

    if-eqz v2, :cond_6

    :try_start_1
    iget-object v2, p0, Lcom/transsion/ga/athena;->j:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    if-lez v2, :cond_6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    iget-object v6, p0, Lcom/transsion/ga/athena;->j:Ljava/util/LinkedList;

    invoke-virtual {v6}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/transsion/ga/athena$aethna;

    iget-object v8, v7, Lcom/transsion/ga/athena$aethna;->b:Ljava/lang/String;

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    iget-wide v10, v7, Lcom/transsion/ga/athena$aethna;->c:J

    sub-long/2addr v8, v10

    new-instance v2, Lcom/transsion/athena/data/TrackData;

    invoke-direct {v2}, Lcom/transsion/athena/data/TrackData;-><init>()V

    sget-object v6, Lcom/transsion/athena/config/data/model/ehanat;->t:Ljava/lang/String;

    invoke-virtual {v2, v5, v6}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v6, "url"

    :try_start_2
    iget-object v10, v7, Lcom/transsion/ga/athena$aethna;->b:Ljava/lang/String;

    invoke-virtual {v2, v6, v10}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const-string v6, "no"

    :try_start_3
    iget v10, v7, Lcom/transsion/ga/athena$aethna;->a:I

    invoke-virtual {v2, v6, v10, v1}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;II)V

    const-wide/16 v10, 0x0

    cmp-long v6, v8, v10

    if-lez v6, :cond_4

    goto :goto_2

    :cond_4
    move-wide v8, v10

    :goto_2
    invoke-virtual {v2, v8, v9, v3}, Lcom/transsion/athena/data/TrackData;->add(JLjava/lang/String;)V

    invoke-virtual {v2, v0, v4}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    if-eqz v6, :cond_5

    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v6, "athena"

    invoke-virtual {p1, v6}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {v2, v0, v1, p1}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;ILandroid/os/Bundle;)V

    :cond_5
    iget-wide v8, p0, Lcom/transsion/ga/athena;->k:J

    invoke-static {v8, v9}, Lcom/transsion/ga/AthenaAnalytics;->getInstance(J)Lcom/transsion/ga/AthenaAnalytics;

    move-result-object p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    const-string v0, "page_view"

    :try_start_4
    iget-wide v8, p0, Lcom/transsion/ga/athena;->k:J

    invoke-virtual {p1, v0, v2, v8, v9}, Lcom/transsion/ga/AthenaAnalytics;->track(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V

    iget-object p1, p0, Lcom/transsion/ga/athena;->j:Ljava/util/LinkedList;

    invoke-virtual {p1, v7}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    :cond_6
    iget p1, p0, Lcom/transsion/ga/athena;->b:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/transsion/ga/athena;->b:I

    if-nez p1, :cond_c

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/transsion/ga/athena;->h:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x3e8

    cmp-long p1, v6, v8

    if-lez p1, :cond_9

    const-wide/32 v8, 0x5265c00

    cmp-long p1, v6, v8

    if-gez p1, :cond_9

    sget-object p1, Lcom/transsion/athena/data/athena;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_7
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v8, 0x270f

    if-eq v2, v8, :cond_7

    new-instance v2, Lcom/transsion/athena/data/TrackData;

    invoke-direct {v2}, Lcom/transsion/athena/data/TrackData;-><init>()V

    sget-object v8, Lcom/transsion/athena/config/data/model/ehanat;->t:Ljava/lang/String;

    invoke-virtual {v2, v5, v8}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    const-string v8, "s_t"

    :try_start_5
    iget v9, p0, Lcom/transsion/ga/athena;->f:I

    invoke-virtual {v2, v8, v9, v1}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;II)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    const-string v8, "pkg"

    :try_start_6
    iget v9, p0, Lcom/transsion/ga/athena;->f:I

    const/4 v10, 0x2

    if-ne v9, v10, :cond_8

    iget-object v9, p0, Lcom/transsion/ga/athena;->g:Ljava/lang/String;

    goto :goto_4

    :cond_8
    move-object v9, v4

    :goto_4
    invoke-virtual {v2, v8, v9}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    const-string v8, "s_s"

    :try_start_7
    iget-wide v9, p0, Lcom/transsion/ga/athena;->e:J

    invoke-virtual {v2, v9, v10, v8}, Lcom/transsion/athena/data/TrackData;->add(JLjava/lang/String;)V

    invoke-virtual {v2, v6, v7, v3}, Lcom/transsion/athena/data/TrackData;->add(JLjava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    int-to-long v8, v8

    invoke-static {v8, v9}, Lcom/transsion/ga/AthenaAnalytics;->getInstance(J)Lcom/transsion/ga/AthenaAnalytics;

    move-result-object v8
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    const-string v9, "app_active"

    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v10, v0

    invoke-virtual {v8, v9, v2, v10, v11}, Lcom/transsion/ga/AthenaAnalytics;->track(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V

    goto :goto_3

    :cond_9
    iget-object p1, p0, Lcom/transsion/ga/athena;->d:Landroidx/lifecycle/LiveData$1;

    if-eqz p1, :cond_a

    iget-object v0, p0, Lcom/transsion/ga/athena;->a:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_a
    iget-object p1, p0, Lcom/transsion/ga/athena;->a:Landroid/os/Handler;

    new-instance v0, Landroidx/lifecycle/LiveData$1;

    const/16 v1, 0xf

    invoke-direct {v0, v1, p0}, Landroidx/lifecycle/LiveData$1;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lcom/transsion/ga/athena;->d:Landroidx/lifecycle/LiveData$1;

    sget-wide v1, Lcom/transsion/athena/config/data/model/ehanat;->r:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    sget p0, Lcom/transsion/ga/AthenaAnalytics;->f:I

    if-nez p0, :cond_c

    sget-object p0, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    if-eqz p0, :cond_c

    sget-object p0, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    invoke-virtual {p0}, Lcom/transsion/ga/AthenaAnalytics;->e()Lcom/transsion/athena/enatha/athena;

    move-result-object p0

    if-nez p0, :cond_b

    goto :goto_5

    :cond_b
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p0

    const/16 p1, 0x258

    iput p1, p0, Landroid/os/Message;->what:I

    sget-object p1, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    invoke-virtual {p1}, Lcom/transsion/ga/AthenaAnalytics;->e()Lcom/transsion/athena/enatha/athena;

    move-result-object p1

    const-wide/16 v0, 0x64

    invoke-virtual {p1, p0, v0, v1}, Lcom/transsion/athena/enatha/athena;->a(Landroid/os/Message;J)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    goto :goto_5

    :catch_0
    move-exception p0

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :cond_c
    :goto_5
    return-void
.end method
