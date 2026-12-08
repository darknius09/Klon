.class public final Lcom/transsion/athena/enatha/enatha;
.super Lcom/transsion/athena/enatha/athena;
.source "SourceFile"

# interfaces
.implements Landroid/os/Handler$Callback;


# static fields
.field public static volatile c:Lcom/transsion/athena/enatha/enatha;


# instance fields
.field public e:Z

.field public f:I

.field public h:I

.field public final k:Landroid/util/SparseArray;

.field public l:Ljava/lang/String;

.field public m:Z

.field public n:J

.field public o:Z

.field public p:J

.field public final q:Lcom/transsion/athena/anateh/aethna;

.field public s:J

.field public final t:Landroidx/lifecycle/LiveData$1;

.field public final u:Lcom/transsion/athena/enatha/enatha$hatnea;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Lcom/transsion/athena/enatha/athena;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/transsion/athena/enatha/enatha;->e:Z

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lcom/transsion/athena/enatha/enatha;->k:Landroid/util/SparseArray;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/transsion/athena/enatha/enatha;->p:J

    new-instance p1, Lcom/transsion/athena/anateh/aethna;

    invoke-direct {p1, p0}, Lcom/transsion/athena/anateh/aethna;-><init>(Lcom/transsion/athena/enatha/enatha;)V

    iput-object p1, p0, Lcom/transsion/athena/enatha/enatha;->q:Lcom/transsion/athena/anateh/aethna;

    new-instance p1, Lcom/transsion/athena/enatha/enatha$anehat;

    invoke-direct {p1, p0}, Lcom/transsion/athena/enatha/enatha$anehat;-><init>(Lcom/transsion/athena/enatha/enatha;)V

    iput-wide v0, p0, Lcom/transsion/athena/enatha/enatha;->s:J

    new-instance p1, Landroidx/lifecycle/LiveData$1;

    const/16 v0, 0xc

    invoke-direct {p1, v0, p0}, Landroidx/lifecycle/LiveData$1;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lcom/transsion/athena/enatha/enatha;->t:Landroidx/lifecycle/LiveData$1;

    new-instance p1, Lcom/transsion/athena/enatha/enatha$hatnea;

    invoke-direct {p1, p0}, Lcom/transsion/athena/enatha/enatha$hatnea;-><init>(Lcom/transsion/athena/enatha/enatha;)V

    iput-object p1, p0, Lcom/transsion/athena/enatha/enatha;->u:Lcom/transsion/athena/enatha/enatha$hatnea;

    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "Athena-Worker"

    const/16 v1, 0xa

    invoke-direct {p1, v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    const/16 p0, 0x12f

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public static a(Lcom/transsion/athena/enatha/enatha;IZ)V
    .locals 8

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 146
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/transsion/athena/aethna/athena;->b(I)Lcom/transsion/athena/config/data/model/athena;

    move-result-object v0

    iget-object v1, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/transsion/athena/config/data/model/athena;->m()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "handleTidChange appconf : %s"

    invoke-static {v3, v2}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v2, v1

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v3

    invoke-virtual {v3, v0, p2}, Landroidx/core/view/MenuHostHelper;->a(Lcom/transsion/athena/config/data/model/athena;Z)V

    .line 147
    iget-object v3, v0, Lcom/transsion/athena/config/data/model/athena;->h:Ljava/lang/String;

    .line 148
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_1

    invoke-static {v3}, Loneid/a;->isInitSuccess(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/transsion/athena/enatha/enatha$anateh;

    invoke-direct {v6, p0, v3, p1, v0}, Lcom/transsion/athena/enatha/enatha$anateh;-><init>(Lcom/transsion/athena/enatha/enatha;Ljava/lang/String;ILcom/transsion/athena/config/data/model/athena;)V

    invoke-static {v2, v4, v6}, Loneid/a;->init(Landroid/content/Context;[Ljava/lang/String;Lcom/transsion/gslb/GslbSdk$InitListener;)V

    goto :goto_0

    :cond_0
    iget-object v4, p0, Lcom/transsion/athena/enatha/enatha;->l:Ljava/lang/String;

    invoke-static {v3, p1, v0, v4}, Lcom/transsion/athena/enatha/enatha;->a(Ljava/lang/String;ILcom/transsion/athena/config/data/model/athena;Ljava/lang/String;)V

    :goto_0
    new-instance v4, Landroidx/transition/ViewUtilsBase;

    invoke-direct {v4, v5}, Landroidx/transition/ViewUtilsBase;-><init>(L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;)V

    invoke-static {v3, v4}, Loneid/a;->getDomain(Ljava/lang/String;Landroidx/transition/ViewUtilsBase;)V

    .line 149
    :cond_1
    iget-object v3, v0, Lcom/transsion/athena/config/data/model/athena;->k:Ljava/lang/String;

    if-nez v3, :cond_2

    const-string v3, ""

    .line 150
    :cond_2
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lokio/Segment$Companion;

    const/16 v7, 0x1b

    invoke-direct {v6, v7, v5}, Lokio/Segment$Companion;-><init>(ILjava/lang/Object;)V

    invoke-static {v2, v4, v6}, Loneid/a;->init(Landroid/content/Context;[Ljava/lang/String;Lcom/transsion/gslb/GslbSdk$InitListener;)V

    invoke-static {v3, v5}, Loneid/a;->getDomain(Ljava/lang/String;Landroidx/transition/ViewUtilsBase;)V

    :cond_3
    if-eqz p2, :cond_9

    .line 151
    iget-object p2, v0, Lcom/transsion/athena/config/data/model/athena;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 152
    invoke-static {p2}, Loneid/c;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "handleTidChange tid config is null"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%s"

    invoke-static {p1, p0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_5
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/athena/config/data/model/TidConfigBean;

    .line 153
    iget-object v3, v2, Lcom/transsion/athena/config/data/model/TidConfigBean;->c:Lcom/transsion/athena/config/data/model/aatnhe;

    .line 154
    invoke-virtual {v3}, Lcom/transsion/athena/config/data/model/aatnhe;->i()J

    move-result-wide v3

    const-wide/16 v5, -0x1

    cmp-long v3, v3, v5

    if-nez v3, :cond_5

    .line 155
    iget-wide v2, v2, Lcom/transsion/athena/config/data/model/TidConfigBean;->a:J

    .line 156
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_7

    :try_start_0
    check-cast v1, Landroid/content/Context;

    invoke-static {v1}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object p2

    iget-boolean p0, p0, Lcom/transsion/athena/enatha/enatha;->e:Z

    new-instance v1, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-virtual {p2, v0, p0, v1}, Landroidx/core/view/MenuHostHelper;->a(Ljava/util/ArrayList;ZLcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v0, "Handle tid change exception : %s"

    invoke-static {v0, p2}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 157
    new-instance p2, Lcom/transsion/ga/anateh;

    const-string v0, "handleTidChange"

    invoke-direct {p2, v0, p0}, Lcom/transsion/ga/anateh;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 158
    sget-object p0, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    .line 159
    invoke-virtual {p0, p2}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V

    .line 160
    :cond_7
    :goto_2
    sget p0, Lcom/transsion/athena/data/athena;->a:I

    if-ne p0, p1, :cond_9

    .line 161
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object p0

    const-string p2, "page_view"

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1, p2, v0}, Lcom/transsion/athena/aethna/athena;->a(ILjava/lang/String;F)I

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x1

    goto :goto_3

    :cond_8
    const/4 p0, 0x0

    .line 162
    :goto_3
    sput-boolean p0, Lcom/transsion/athena/config/data/model/ehanat;->B:Z

    :cond_9
    :goto_4
    return-void
.end method

.method public static synthetic a(Lcom/transsion/athena/enatha/enatha;Lcom/tencent/mmkv/MMKV;)V
    .locals 0

    .line 163
    invoke-virtual {p0, p1}, Lcom/transsion/athena/enatha/enatha;->a(Lcom/tencent/mmkv/MMKV;)V

    return-void
.end method

.method public static a(Ljava/lang/String;ILcom/transsion/athena/config/data/model/athena;Ljava/lang/String;)V
    .locals 2

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/transsion/athena/config/data/model/ehanat;->o()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/transsion/athena/config/data/model/ehanat;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    const/4 v0, 0x1

    invoke-static {p0, v0}, Loneid/a;->getDomain(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "app_id"

    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "url"

    invoke-virtual {v0, p1, p0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    iget-wide p0, p2, Lcom/transsion/athena/config/data/model/athena;->d:J

    const-string p2, "ver"

    .line 178
    invoke-virtual {v0, p2, p0, p1}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    const-string p0, "gslb_data"

    invoke-virtual {v0, p0, p3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Lcom/transsion/athenacust/AthenaCust;

    const-string p1, "app_cfg_log"

    const/16 p2, 0x270f

    invoke-direct {p0, p1, p2}, Lcom/transsion/athenacust/AthenaCust;-><init>(Ljava/lang/String;I)V

    .line 179
    iget-object p1, p0, Lcom/transsion/athenacust/AthenaCust;->a:Ljava/lang/Object;

    check-cast p1, Lcom/transsion/athena/data/TrackData;

    const/4 p2, 0x0

    const-string p3, "eparam"

    .line 180
    invoke-virtual {p1, p3, p2, v0}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;ILandroid/os/Bundle;)V

    .line 181
    invoke-virtual {p0}, Lcom/transsion/athenacust/AthenaCust;->submit()V

    return-void
.end method

.method public static a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 190
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_0
    return-void
.end method

.method public static f()Z
    .locals 3

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v0

    iget-object v0, v0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    iget-object v0, v0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast v0, Lathena/athena/athena/athena/athena;

    iget-object v0, v0, Lathena/athena/athena/athena/athena;->c:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Loneid/c;->a(Ljava/util/Collection;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/athena/config/data/model/athena;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/transsion/athena/config/data/model/athena;->a$1()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_2
    return v2
.end method


# virtual methods
.method public final a(Lcom/transsion/athena/data/TrackDataWrapper;)Lcom/transsion/athena/data/Track;
    .locals 9

    const-string v0, "_eparam"

    new-instance v1, Lcom/transsion/athena/data/Track;

    invoke-direct {v1}, Lcom/transsion/athena/data/Track;-><init>()V

    .line 1
    iget-object v2, p1, Lcom/transsion/athena/data/TrackDataWrapper;->a:Ljava/lang/String;

    if-nez v2, :cond_0

    const-string v2, ""

    .line 2
    :cond_0
    iput-object v2, v1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    .line 3
    iget-wide v2, p1, Lcom/transsion/athena/data/TrackDataWrapper;->c:J

    iput-wide v2, v1, Lcom/transsion/athena/data/Track;->d:J

    .line 4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 5
    iput-wide v2, v1, Lcom/transsion/athena/data/Track;->f:J

    .line 6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 7
    iput-wide v2, v1, Lcom/transsion/athena/data/Track;->g:J

    .line 8
    iget-object p1, p1, Lcom/transsion/athena/data/TrackDataWrapper;->b:Lcom/transsion/athena/data/TrackData;

    .line 9
    :try_start_0
    iget-object v2, p1, Lcom/transsion/athena/data/TrackData;->a:Lorg/json/JSONObject;

    .line 10
    sget-object v3, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lorg/json/JSONArray;

    if-eqz v4, :cond_1

    invoke-virtual {v2}, Lorg/json/JSONObject;->length()I

    move-result v4

    const/4 v5, 0x1

    if-le v4, v5, :cond_1

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    goto :goto_0

    :cond_1
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    :goto_0
    instance-of v4, v3, Lorg/json/JSONObject;

    if-eqz v4, :cond_3

    invoke-virtual {v2}, Lorg/json/JSONObject;->length()I

    move-result v4

    if-lez v4, :cond_3

    invoke-virtual {v2}, Lorg/json/JSONObject;->names()Lorg/json/JSONArray;

    move-result-object v4

    const/4 v5, 0x0

    :goto_1
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_3

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    move-object v7, v3

    check-cast v7, Lorg/json/JSONObject;

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    new-instance v4, Lorg/json/JSONObject;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "net"

    :try_start_1
    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    invoke-static {p0}, Loneid/a;->b(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v2, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    const-string p0, "event"

    .line 11
    :try_start_2
    iget-object v0, v1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    .line 12
    invoke-virtual {v2, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 13
    iput-object v2, v1, Lcom/transsion/athena/data/Track;->b:Lorg/json/JSONObject;

    .line 14
    iput-object v4, v1, Lcom/transsion/athena/data/Track;->c:Lorg/json/JSONObject;

    .line 15
    iget p0, p1, Lcom/transsion/athena/data/TrackData;->b:I

    .line 16
    iput p0, v1, Lcom/transsion/athena/data/Track;->e:I

    .line 17
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object p0

    .line 18
    iget-wide v2, v1, Lcom/transsion/athena/data/Track;->d:J

    long-to-int p1, v2

    .line 19
    iget-object v0, v1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    .line 20
    invoke-virtual {p0, v0, p1}, Lcom/transsion/athena/aethna/athena;->a(Ljava/lang/String;I)Lcom/transsion/athena/config/data/model/TidConfigBean;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 21
    iget-wide p0, p0, Lcom/transsion/athena/config/data/model/TidConfigBean;->a:J

    .line 22
    iput-wide p0, v1, Lcom/transsion/athena/data/Track;->d:J
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    .line 23
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Convert to Track exception : %s"

    invoke-static {p1, p0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4
    :goto_2
    return-object v1
.end method

.method public final a(JZ)V
    .locals 2

    .line 24
    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast v0, Landroid/os/Handler;

    const/16 v1, 0x12a

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    if-eqz p3, :cond_0

    const/4 p1, 0x1

    iput p1, v0, Landroid/os/Message;->arg1:I

    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    iput p3, v0, Landroid/os/Message;->arg1:I

    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v0, p1, p2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public final a(Landroid/location/Location;)V
    .locals 22

    new-instance v1, Lcom/transsion/athena/data/TrackData;

    invoke-direct {v1}, Lcom/transsion/athena/data/TrackData;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x5

    const-string v0, "lat"

    const-string v4, "lng"

    const/4 v5, 0x0

    if-eqz p1, :cond_2

    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/math/BigDecimal;->valueOf(D)Ljava/math/BigDecimal;

    move-result-object v6

    sget-object v7, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    const/4 v8, 0x2

    invoke-virtual {v6, v8, v7}, Ljava/math/BigDecimal;->setScale(ILjava/math/RoundingMode;)Ljava/math/BigDecimal;

    move-result-object v6

    invoke-virtual {v6}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v12

    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/math/BigDecimal;->valueOf(D)Ljava/math/BigDecimal;

    move-result-object v6

    sget-object v7, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    invoke-virtual {v6, v8, v7}, Ljava/math/BigDecimal;->setScale(ILjava/math/RoundingMode;)Ljava/math/BigDecimal;

    move-result-object v6

    invoke-virtual {v6}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v10

    invoke-virtual {v1, v4, v12, v13}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;D)V

    invoke-virtual {v1, v0, v10, v11}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;D)V

    :try_start_0
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v0

    .line 25
    iget-object v0, v0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    .line 26
    iget-object v0, v0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    .line 27
    check-cast v0, Lathena/athena/athena/athena/athena;

    .line 28
    iget-object v0, v0, Lathena/athena/athena/athena/athena;->b:Ljava/lang/Object;

    .line 29
    check-cast v0, Lcom/transsion/athena/config/data/model/enatha;

    .line 30
    iget v0, v0, Lcom/transsion/athena/config/data/model/enatha;->o:I

    .line 31
    sget-object v4, Lcom/transsion/athena/aatnhe/aethna;->a:[C

    const/16 v4, 0xc

    if-gt v0, v4, :cond_1

    mul-int/2addr v0, v3

    const/16 v4, 0x3c

    if-gt v0, v4, :cond_0

    move v14, v0

    goto :goto_0

    :cond_0
    move v14, v4

    .line 32
    :goto_0
    new-instance v0, Lcom/transsion/athena/aatnhe/aethna;

    move-object v9, v0

    invoke-direct/range {v9 .. v14}, Lcom/transsion/athena/aatnhe/aethna;-><init>(DDI)V

    .line 33
    invoke-virtual {v0}, Lcom/transsion/athena/aatnhe/aethna;->a()Ljava/lang/String;

    move-result-object v0

    const-string v4, "geono"

    invoke-virtual {v1, v4, v0}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 34
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v4, "A geohash can only be 12 character long."

    invoke-direct {v0, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    .line 35
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :goto_1
    move-object/from16 v4, p0

    move v6, v2

    goto :goto_2

    .line 36
    :cond_2
    invoke-virtual {v1, v4, v5, v5}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;II)V

    invoke-virtual {v1, v0, v5, v5}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;II)V

    move-object/from16 v4, p0

    move v6, v5

    .line 37
    :goto_2
    iget-object v0, v4, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    const-string v4, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {v0, v4}, Lcom/transsion/athena/taaneh/anehat;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 38
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v4, "phone"

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    const-string v8, ""

    if-nez v7, :cond_3

    const/4 v7, 0x3

    invoke-virtual {v4, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    :cond_3
    move-object v4, v8

    move-object v5, v4

    :goto_3
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getAllCellInfo()Ljava/util/List;

    move-result-object v0

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    if-eqz v0, :cond_f

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v9, 0x0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/telephony/CellInfo;

    instance-of v11, v10, Landroid/telephony/CellInfoGsm;

    const/16 v12, 0x63

    const v13, 0x7fffffff

    if-eqz v11, :cond_7

    move-object v11, v10

    check-cast v11, Landroid/telephony/CellInfoGsm;

    invoke-virtual {v11}, Landroid/telephony/CellInfoGsm;->getCellIdentity()Landroid/telephony/CellIdentityGsm;

    move-result-object v14

    invoke-virtual {v11}, Landroid/telephony/CellInfoGsm;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v11

    invoke-virtual {v11}, Landroid/telephony/CellSignalStrengthGsm;->getAsuLevel()I

    move-result v11

    invoke-virtual {v14}, Landroid/telephony/CellIdentityGsm;->getCid()I

    move-result v15

    if-lez v15, :cond_d

    invoke-virtual {v14}, Landroid/telephony/CellIdentityGsm;->getLac()I

    move-result v15

    if-lez v15, :cond_d

    if-eq v11, v12, :cond_d

    invoke-virtual {v14}, Landroid/telephony/CellIdentityGsm;->getMcc()I

    move-result v9

    if-eq v9, v13, :cond_6

    invoke-virtual {v14}, Landroid/telephony/CellIdentityGsm;->getMnc()I

    move-result v9

    if-ne v9, v13, :cond_5

    goto :goto_4

    :cond_5
    new-instance v9, Lcom/transsion/athena/aatnhe/athena;

    invoke-virtual {v14}, Landroid/telephony/CellIdentityGsm;->getMcc()I

    move-result v12

    invoke-static {v12}, Lcom/transsion/athena/taaneh/anehat;->a(I)Ljava/lang/String;

    move-result-object v19

    invoke-virtual {v14}, Landroid/telephony/CellIdentityGsm;->getMnc()I

    move-result v12

    invoke-static {v12}, Lcom/transsion/athena/taaneh/anehat;->a(I)Ljava/lang/String;

    move-result-object v20

    invoke-virtual {v14}, Landroid/telephony/CellIdentityGsm;->getCid()I

    move-result v16

    invoke-virtual {v14}, Landroid/telephony/CellIdentityGsm;->getLac()I

    move-result v17

    invoke-virtual {v10}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v21

    move-object v15, v9

    move/from16 v18, v11

    invoke-direct/range {v15 .. v21}, Lcom/transsion/athena/aatnhe/athena;-><init>(IIILjava/lang/String;Ljava/lang/String;Z)V

    goto/16 :goto_7

    :cond_6
    :goto_4
    new-instance v16, Lcom/transsion/athena/aatnhe/athena;

    invoke-virtual {v14}, Landroid/telephony/CellIdentityGsm;->getCid()I

    move-result v12

    invoke-virtual {v14}, Landroid/telephony/CellIdentityGsm;->getLac()I

    move-result v13

    invoke-virtual {v10}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v15

    move-object/from16 v9, v16

    move v10, v12

    move v12, v11

    move v11, v13

    move-object v13, v5

    move-object v14, v4

    invoke-direct/range {v9 .. v15}, Lcom/transsion/athena/aatnhe/athena;-><init>(IIILjava/lang/String;Ljava/lang/String;Z)V

    goto/16 :goto_7

    :cond_7
    instance-of v11, v10, Landroid/telephony/CellInfoWcdma;

    if-eqz v11, :cond_a

    move-object v11, v10

    check-cast v11, Landroid/telephony/CellInfoWcdma;

    invoke-virtual {v11}, Landroid/telephony/CellInfoWcdma;->getCellIdentity()Landroid/telephony/CellIdentityWcdma;

    move-result-object v14

    invoke-virtual {v11}, Landroid/telephony/CellInfoWcdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v11

    invoke-virtual {v11}, Landroid/telephony/CellSignalStrengthWcdma;->getAsuLevel()I

    move-result v11

    invoke-virtual {v14}, Landroid/telephony/CellIdentityWcdma;->getCid()I

    move-result v15

    if-lez v15, :cond_d

    invoke-virtual {v14}, Landroid/telephony/CellIdentityWcdma;->getLac()I

    move-result v15

    if-lez v15, :cond_d

    if-eq v11, v12, :cond_d

    invoke-virtual {v14}, Landroid/telephony/CellIdentityWcdma;->getMcc()I

    move-result v9

    if-eq v9, v13, :cond_9

    invoke-virtual {v14}, Landroid/telephony/CellIdentityWcdma;->getMnc()I

    move-result v9

    if-ne v9, v13, :cond_8

    goto :goto_5

    :cond_8
    new-instance v9, Lcom/transsion/athena/aatnhe/athena;

    invoke-virtual {v14}, Landroid/telephony/CellIdentityWcdma;->getMcc()I

    move-result v12

    invoke-static {v12}, Lcom/transsion/athena/taaneh/anehat;->a(I)Ljava/lang/String;

    move-result-object v19

    invoke-virtual {v14}, Landroid/telephony/CellIdentityWcdma;->getMnc()I

    move-result v12

    invoke-static {v12}, Lcom/transsion/athena/taaneh/anehat;->a(I)Ljava/lang/String;

    move-result-object v20

    invoke-virtual {v14}, Landroid/telephony/CellIdentityWcdma;->getCid()I

    move-result v16

    invoke-virtual {v14}, Landroid/telephony/CellIdentityWcdma;->getLac()I

    move-result v17

    invoke-virtual {v10}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v21

    move-object v15, v9

    move/from16 v18, v11

    invoke-direct/range {v15 .. v21}, Lcom/transsion/athena/aatnhe/athena;-><init>(IIILjava/lang/String;Ljava/lang/String;Z)V

    goto/16 :goto_7

    :cond_9
    :goto_5
    new-instance v16, Lcom/transsion/athena/aatnhe/athena;

    invoke-virtual {v14}, Landroid/telephony/CellIdentityWcdma;->getCid()I

    move-result v12

    invoke-virtual {v14}, Landroid/telephony/CellIdentityWcdma;->getLac()I

    move-result v13

    invoke-virtual {v10}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v15

    move-object/from16 v9, v16

    move v10, v12

    move v12, v11

    move v11, v13

    move-object v13, v5

    move-object v14, v4

    invoke-direct/range {v9 .. v15}, Lcom/transsion/athena/aatnhe/athena;-><init>(IIILjava/lang/String;Ljava/lang/String;Z)V

    goto/16 :goto_7

    :cond_a
    instance-of v11, v10, Landroid/telephony/CellInfoLte;

    if-eqz v11, :cond_d

    move-object v11, v10

    check-cast v11, Landroid/telephony/CellInfoLte;

    invoke-virtual {v11}, Landroid/telephony/CellInfoLte;->getCellIdentity()Landroid/telephony/CellIdentityLte;

    move-result-object v14

    invoke-virtual {v11}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object v11

    invoke-virtual {v11}, Landroid/telephony/CellSignalStrengthLte;->getAsuLevel()I

    move-result v11

    invoke-virtual {v14}, Landroid/telephony/CellIdentityLte;->getCi()I

    move-result v15

    if-lez v15, :cond_d

    invoke-virtual {v14}, Landroid/telephony/CellIdentityLte;->getTac()I

    move-result v15

    if-lez v15, :cond_d

    if-eq v11, v12, :cond_d

    invoke-virtual {v14}, Landroid/telephony/CellIdentityLte;->getMcc()I

    move-result v9

    if-eq v9, v13, :cond_c

    invoke-virtual {v14}, Landroid/telephony/CellIdentityLte;->getMnc()I

    move-result v9

    if-ne v9, v13, :cond_b

    goto :goto_6

    :cond_b
    new-instance v9, Lcom/transsion/athena/aatnhe/athena;

    invoke-virtual {v14}, Landroid/telephony/CellIdentityLte;->getMcc()I

    move-result v12

    invoke-static {v12}, Lcom/transsion/athena/taaneh/anehat;->a(I)Ljava/lang/String;

    move-result-object v19

    invoke-virtual {v14}, Landroid/telephony/CellIdentityLte;->getMnc()I

    move-result v12

    invoke-static {v12}, Lcom/transsion/athena/taaneh/anehat;->a(I)Ljava/lang/String;

    move-result-object v20

    invoke-virtual {v14}, Landroid/telephony/CellIdentityLte;->getCi()I

    move-result v16

    invoke-virtual {v14}, Landroid/telephony/CellIdentityLte;->getTac()I

    move-result v17

    invoke-virtual {v10}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v21

    move-object v15, v9

    move/from16 v18, v11

    invoke-direct/range {v15 .. v21}, Lcom/transsion/athena/aatnhe/athena;-><init>(IIILjava/lang/String;Ljava/lang/String;Z)V

    goto :goto_7

    :cond_c
    :goto_6
    new-instance v16, Lcom/transsion/athena/aatnhe/athena;

    invoke-virtual {v14}, Landroid/telephony/CellIdentityLte;->getCi()I

    move-result v12

    invoke-virtual {v14}, Landroid/telephony/CellIdentityLte;->getTac()I

    move-result v13

    invoke-virtual {v10}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v15

    move-object/from16 v9, v16

    move v10, v12

    move v12, v11

    move v11, v13

    move-object v13, v5

    move-object v14, v4

    invoke-direct/range {v9 .. v15}, Lcom/transsion/athena/aatnhe/athena;-><init>(IIILjava/lang/String;Ljava/lang/String;Z)V

    :cond_d
    :goto_7
    if-eqz v9, :cond_e

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_e

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_e
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/16 v11, 0xa

    if-ne v10, v11, :cond_4

    :cond_f
    new-instance v0, Lcom/transsion/athena/taaneh/anateh;

    invoke-direct {v0, v3}, Lcom/transsion/athena/taaneh/anateh;-><init>(I)V

    invoke-static {v7, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 39
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/athena/aatnhe/athena;

    :try_start_1
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    const-string v7, "cellid"

    :try_start_2
    invoke-virtual {v0}, Lcom/transsion/athena/aatnhe/athena;->a()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    const-string v7, "level"

    :try_start_3
    iget v0, v0, Lcom/transsion/athena/aatnhe/athena;->e:I

    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_8

    :catch_1
    move-exception v0

    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v5, "%s"

    invoke-static {v5, v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_8

    :cond_10
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v0

    const-string v4, "cellidlist"

    if-lez v0, :cond_11

    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v4, v0}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9

    :cond_11
    invoke-virtual {v1, v4, v8}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    move v2, v6

    :goto_9
    if-eqz v2, :cond_13

    const/16 v0, 0x270f

    int-to-long v2, v0

    .line 40
    invoke-static {v2, v3}, Lcom/transsion/ga/AthenaAnalytics;->getInstance(J)Lcom/transsion/ga/AthenaAnalytics;

    move-result-object v0

    const-string v4, "location"

    .line 41
    invoke-virtual {v0, v4, v1, v2, v3}, Lcom/transsion/ga/AthenaAnalytics;->track(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V

    :cond_13
    return-void
.end method

.method public final a(Landroid/os/Message;J)V
    .locals 3

    .line 42
    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast v0, Landroid/os/Handler;

    if-eqz v0, :cond_1

    const-wide/16 v1, 0x0

    cmp-long v1, p2, v1

    if-lez v1, :cond_0

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, p1, p2, p3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_1
    return-void
.end method

.method public final a(Lcom/tencent/mmkv/MMKV;)V
    .locals 10

    :try_start_0
    invoke-virtual {p1}, Lcom/tencent/mmkv/MMKV;->allKeys()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9

    array-length v1, v0

    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    goto/16 :goto_5

    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/16 v2, 0x64

    new-array v3, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    array-length v6, v0

    if-ge v5, v6, :cond_3

    aget-object v6, v0, v5

    const-class v7, Lcom/transsion/athena/data/TrackDataWrapper;

    invoke-virtual {p1, v6, v7}, Lcom/tencent/mmkv/MMKV;->decodeParcelable(Ljava/lang/String;Ljava/lang/Class;)Landroid/os/Parcelable;

    move-result-object v6

    check-cast v6, Lcom/transsion/athena/data/TrackDataWrapper;

    if-nez v6, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v7, v2, :cond_2

    invoke-virtual {p0, v6}, Lcom/transsion/athena/enatha/enatha;->a(Lcom/transsion/athena/data/TrackDataWrapper;)Lcom/transsion/athena/data/Track;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    aget-object v6, v0, v5

    aput-object v6, v3, v5

    :cond_2
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/transsion/athena/data/Track;

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v6

    .line 44
    iget-wide v7, v5, Lcom/transsion/athena/data/Track;->d:J

    .line 45
    iget-object v9, v5, Lcom/transsion/athena/data/Track;->i:Lcom/transsion/athena/data/TrackData;

    .line 46
    iget v9, v9, Lcom/transsion/athena/data/TrackData;->c:F

    .line 47
    invoke-virtual {v6, v7, v8, v9}, Lcom/transsion/athena/aethna/athena;->a(JF)I

    move-result v6

    if-nez v6, :cond_4

    invoke-static {}, Lcom/transsion/athena/ehatna/aethna;->b()Lcom/transsion/athena/ehatna/aethna;

    move-result-object v6

    invoke-virtual {v6, v5}, Lcom/transsion/athena/ehatna/aethna;->a(Lcom/transsion/athena/data/Track;)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_7

    iget-object v2, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v2

    new-instance v5, Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;

    const/4 v6, 0x2

    invoke-direct {v5, v6, v1}, Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 48
    :try_start_1
    iget-object v1, v2, Landroidx/core/view/MenuHostHelper;->mMenuProviders:Ljava/lang/Object;

    check-cast v1, Lcom/transsion/athena/data/anateh/anehat;

    invoke-virtual {v1, v0, v5}, Lcom/transsion/athena/data/anateh/anehat;->b(Ljava/util/ArrayList;Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;)I

    move-result v0
    :try_end_1
    .catch Lcom/transsion/ga/anateh; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_3

    :catch_0
    move-exception v0

    :try_start_2
    sget v1, Lcom/transsion/ga/anateh;->$r8$clinit:I

    .line 49
    sget-object v1, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    .line 50
    invoke-virtual {v1, v0}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V

    move v0, v4

    .line 51
    :goto_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "saveMemCacheToDb Count = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;)V

    const/4 v1, -0x2

    if-ne v0, v1, :cond_6

    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v0

    new-instance v1, Lokio/Segment$Companion;

    const/16 v2, 0x1c

    const/4 v5, 0x0

    invoke-direct {v1, v2, v5}, Lokio/Segment$Companion;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 52
    :try_start_3
    iget-object v0, v0, Landroidx/core/view/MenuHostHelper;->mMenuProviders:Ljava/lang/Object;

    check-cast v0, Lcom/transsion/athena/data/anateh/anehat;

    invoke-virtual {v0, v1}, Lcom/transsion/athena/data/anateh/anehat;->a(Lcom/transsion/athena/data/anateh/enatha;)I

    move-result v0
    :try_end_3
    .catch Lcom/transsion/ga/anateh; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_4

    :catch_1
    move-exception v0

    :try_start_4
    sget v1, Lcom/transsion/ga/anateh;->$r8$clinit:I

    .line 53
    sget-object v1, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    .line 54
    invoke-virtual {v1, v0}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V

    const/4 v0, -0x1

    .line 55
    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "saveToDB out of memory cleanCount = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :cond_6
    iget v0, p0, Lcom/transsion/athena/enatha/enatha;->f:I

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1, v4}, Lcom/transsion/athena/enatha/enatha;->a(JZ)V

    .line 56
    :cond_7
    invoke-virtual {p1, v3}, Lcom/tencent/mmkv/MMKV;->removeValuesForKeys([Ljava/lang/String;)V

    :cond_8
    invoke-virtual {p1}, Lcom/tencent/mmkv/MMKV;->allKeys()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {p1}, Lcom/tencent/mmkv/MMKV;->allKeys()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_a

    invoke-virtual {p0, p1}, Lcom/transsion/athena/enatha/enatha;->a(Lcom/tencent/mmkv/MMKV;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_6

    :cond_9
    :goto_5
    return-void

    :catch_2
    move-exception p0

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :cond_a
    :goto_6
    return-void
.end method

.method public final a(Lcom/transsion/athena/data/Track;)V
    .locals 14

    const-string v0, "net"

    const-string v1, "first_page_enter_"

    .line 57
    iget-wide v2, p1, Lcom/transsion/athena/data/Track;->d:J

    .line 58
    invoke-static {v2, v3}, Lcom/transsion/athena/taaneh/anehat;->a(J)I

    move-result v2

    iget-object v3, p0, Lcom/transsion/athena/enatha/enatha;->k:Landroid/util/SparseArray;

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, ""

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x2

    const-string v5, "tid"

    const-string v6, "ts"

    const-string v7, "event"

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-nez v3, :cond_0

    .line 59
    iget-object v3, p1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    const-string v10, "page_enter"

    .line 60
    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 61
    iget-object v10, p1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    .line 62
    invoke-virtual {v3, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    .line 63
    iget-wide v10, p1, Lcom/transsion/athena/data/Track;->f:J

    .line 64
    invoke-virtual {v3, v6, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v3

    .line 65
    iget-wide v10, p1, Lcom/transsion/athena/data/Track;->d:J

    .line 66
    invoke-virtual {v3, v5, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v3

    .line 67
    iget-object v10, p1, Lcom/transsion/athena/data/Track;->b:Lorg/json/JSONObject;

    .line 68
    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v3, v0, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "eparam"

    .line 69
    :try_start_1
    iget-object v10, p1, Lcom/transsion/athena/data/Track;->b:Lorg/json/JSONObject;

    const-string v11, "_eparam"

    .line 70
    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v3, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/transsion/athena/enatha/enatha;->k:Landroid/util/SparseArray;

    invoke-virtual {v3, v2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    iget-object v3, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v3, Landroid/content/Context;

    invoke-static {v3}, Lathena/athena/athena/athena/aethna;->a(Landroid/content/Context;)Lathena/athena/athena/athena/aethna;

    move-result-object v3

    invoke-virtual {v3, v1, v0}, Lathena/athena/athena/athena/aethna;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v1, "save [%d] fpe to sp : %s"

    :try_start_2
    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v3, v9

    aput-object v0, v3, v8

    invoke-static {v1, v3}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move v0, v8

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "saveFpeForAppId exception : %s"

    invoke-static {v1, v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    move v0, v9

    :goto_0
    if-eqz v0, :cond_1

    return-void

    .line 71
    :cond_1
    sget-boolean v0, Lcom/transsion/athena/config/data/model/ehanat;->u:Z

    if-nez v0, :cond_2

    const-string p0, "Athena SDK Enable : [false]"

    .line 72
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%s"

    invoke-static {p1, p0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 73
    :cond_2
    iget-object v0, p1, Lcom/transsion/athena/data/Track;->b:Lorg/json/JSONObject;

    .line 74
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    :try_start_3
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    const-string v2, "appid"

    .line 75
    :try_start_4
    iget-wide v10, p1, Lcom/transsion/athena/data/Track;->d:J

    .line 76
    invoke-static {v10, v11}, Lcom/transsion/athena/taaneh/anehat;->a(J)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 77
    iget-object v2, p1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    .line 78
    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 79
    iget-wide v2, p1, Lcom/transsion/athena/data/Track;->f:J

    .line 80
    invoke-virtual {v1, v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    const-string v2, "params"

    .line 81
    :try_start_5
    iget-object v3, p1, Lcom/transsion/athena/data/Track;->b:Lorg/json/JSONObject;

    .line 82
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    const-string v2, "track event:%s"

    :try_start_6
    new-array v3, v8, [Ljava/lang/Object;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v9

    invoke-static {v2, v3}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "handleSaveData exception:%s"

    invoke-static {v2, v1}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0xaf000

    if-lt v0, v1, :cond_3

    .line 83
    iget-wide v2, p1, Lcom/transsion/athena/data/Track;->d:J

    .line 84
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    .line 85
    iget-object p1, p1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    .line 86
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p0, p1, v0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "track [%d]-[%s], save2DB failed due to eparam out of limit [%d]"

    invoke-static {p1, p0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_3
    invoke-virtual {p0, p1}, Lcom/transsion/athena/enatha/enatha;->c(Lcom/transsion/athena/data/Track;)Z

    move-result v0

    if-nez v0, :cond_4

    return-void

    .line 87
    :cond_4
    iget-wide v0, p1, Lcom/transsion/athena/data/Track;->d:J

    const-wide/16 v2, 0x270f

    cmp-long v0, v0, v2

    if-lez v0, :cond_5

    .line 88
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v0

    .line 89
    iget-wide v10, p1, Lcom/transsion/athena/data/Track;->d:J

    .line 90
    invoke-virtual {v0, v10, v11}, Lcom/transsion/athena/aethna/athena;->b(J)Lcom/transsion/athena/config/data/model/TidConfigBean;

    move-result-object v0

    goto :goto_2

    :cond_5
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v0

    .line 91
    iget-wide v10, p1, Lcom/transsion/athena/data/Track;->d:J

    long-to-int v1, v10

    .line 92
    iget-object v10, p1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    .line 93
    invoke-virtual {v0, v10, v1}, Lcom/transsion/athena/aethna/athena;->a(Ljava/lang/String;I)Lcom/transsion/athena/config/data/model/TidConfigBean;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 94
    iget-wide v10, v0, Lcom/transsion/athena/config/data/model/TidConfigBean;->a:J

    .line 95
    iput-wide v10, p1, Lcom/transsion/athena/data/Track;->d:J

    .line 96
    :cond_6
    :goto_2
    iget v1, p1, Lcom/transsion/athena/data/Track;->e:I

    if-nez v1, :cond_7

    if-eqz v0, :cond_7

    .line 97
    iget-object v1, v0, Lcom/transsion/athena/config/data/model/TidConfigBean;->c:Lcom/transsion/athena/config/data/model/aatnhe;

    iget v1, v1, Lcom/transsion/athena/config/data/model/aatnhe;->n:I

    .line 98
    :cond_7
    sget-object v1, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    .line 99
    iget-wide v10, p1, Lcom/transsion/athena/data/Track;->d:J

    cmp-long v1, v10, v2

    if-lez v1, :cond_8

    .line 100
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v1

    .line 101
    iget-wide v2, p1, Lcom/transsion/athena/data/Track;->d:J

    .line 102
    iget-object v10, p1, Lcom/transsion/athena/data/Track;->i:Lcom/transsion/athena/data/TrackData;

    .line 103
    iget v10, v10, Lcom/transsion/athena/data/TrackData;->c:F

    .line 104
    invoke-virtual {v1, v2, v3, v10}, Lcom/transsion/athena/aethna/athena;->a(JF)I

    move-result v1

    goto :goto_3

    :cond_8
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v1

    .line 105
    iget-wide v2, p1, Lcom/transsion/athena/data/Track;->d:J

    long-to-int v2, v2

    .line 106
    iget-object v3, p1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    .line 107
    iget-object v10, p1, Lcom/transsion/athena/data/Track;->i:Lcom/transsion/athena/data/TrackData;

    .line 108
    iget v10, v10, Lcom/transsion/athena/data/TrackData;->c:F

    .line 109
    invoke-virtual {v1, v2, v3, v10}, Lcom/transsion/athena/aethna/athena;->a(ILjava/lang/String;F)I

    move-result v1

    :goto_3
    if-nez v1, :cond_14

    if-eqz v0, :cond_c

    .line 110
    iget-wide v1, p1, Lcom/transsion/athena/data/Track;->f:J

    .line 111
    iget-object v3, v0, Lcom/transsion/athena/config/data/model/TidConfigBean;->c:Lcom/transsion/athena/config/data/model/aatnhe;

    iget-wide v10, v3, Lcom/transsion/athena/config/data/model/aatnhe;->m:J

    const-wide/16 v12, 0x0

    cmp-long v3, v10, v12

    if-nez v3, :cond_9

    goto :goto_4

    .line 112
    :cond_9
    iget-wide v12, v0, Lcom/transsion/athena/config/data/model/TidConfigBean;->d:J

    add-long/2addr v12, v10

    cmp-long v1, v1, v12

    if-ltz v1, :cond_a

    :goto_4
    move v1, v8

    goto :goto_5

    :cond_a
    move v1, v9

    :goto_5
    if-eqz v1, :cond_b

    goto :goto_6

    .line 113
    :cond_b
    iget-wide v1, p1, Lcom/transsion/athena/data/Track;->d:J

    .line 114
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 115
    iget-object v2, p1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    .line 116
    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "save [%d]-[%s] to DB failed due to limit in one-life-cycle"

    invoke-static {v2, v1}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    move v1, v9

    goto :goto_a

    :cond_c
    :goto_6
    invoke-static {}, Lcom/transsion/athena/ehatna/aethna;->b()Lcom/transsion/athena/ehatna/aethna;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/transsion/athena/ehatna/aethna;->a(Lcom/transsion/athena/data/Track;)V

    iget-object v1, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v1, Landroid/content/Context;

    invoke-static {v1}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 117
    iget v2, p1, Lcom/transsion/athena/data/Track;->e:I

    if-eq v2, v8, :cond_e

    if-ne v2, v4, :cond_d

    goto :goto_7

    :cond_d
    move v2, v9

    goto :goto_8

    :cond_e
    :goto_7
    move v2, v8

    .line 118
    :goto_8
    :try_start_7
    iget-object v1, v1, Landroidx/core/view/MenuHostHelper;->mMenuProviders:Ljava/lang/Object;

    check-cast v1, Lcom/transsion/athena/data/anateh/anehat;

    invoke-virtual {v1, p1, v2}, Lcom/transsion/athena/data/anateh/anehat;->a(Lcom/transsion/athena/data/Track;I)I

    move-result v1
    :try_end_7
    .catch Lcom/transsion/ga/anateh; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_9

    :catch_2
    move-exception v1

    sget v2, Lcom/transsion/ga/anateh;->$r8$clinit:I

    .line 119
    sget-object v2, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    .line 120
    invoke-virtual {v2, v1}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V

    move v1, v9

    .line 121
    :goto_9
    :try_start_8
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 122
    iget-wide v10, p1, Lcom/transsion/athena/data/Track;->d:J

    .line 123
    invoke-virtual {v2, v5, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 124
    iget-object v3, p1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    .line 125
    invoke-virtual {v2, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 126
    iget-wide v10, p1, Lcom/transsion/athena/data/Track;->f:J

    .line 127
    invoke-virtual {v2, v6, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "db_count"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_3

    const-string v3, "save event to DB:%s"

    :try_start_9
    new-array v5, v8, [Ljava/lang/Object;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v9

    invoke-static {v3, v5}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3

    goto :goto_a

    :catch_3
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "saveTrack2DB exception:%s"

    invoke-static {v3, v2}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_a
    const/4 v2, -0x1

    if-ne v1, v2, :cond_f

    const-string v2, "DB_UPDATE_ERROR"

    invoke-static {v2}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    goto :goto_c

    :cond_f
    const/4 v3, -0x2

    if-ne v1, v3, :cond_10

    .line 128
    iget-wide v5, p1, Lcom/transsion/athena/data/Track;->d:J

    .line 129
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 130
    iget-object v5, p1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    .line 131
    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "save [%d]-[%s] to DB failed due to DB_OUT_OF_MEMORY_ERROR"

    invoke-static {v5, v3}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v3, Landroid/content/Context;

    invoke-static {v3}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v3

    new-instance v5, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;

    invoke-direct {v5, v4}, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 132
    :try_start_a
    iget-object v3, v3, Landroidx/core/view/MenuHostHelper;->mMenuProviders:Ljava/lang/Object;

    check-cast v3, Lcom/transsion/athena/data/anateh/anehat;

    invoke-virtual {v3, v5}, Lcom/transsion/athena/data/anateh/anehat;->a(Lcom/transsion/athena/data/anateh/enatha;)I

    move-result v2
    :try_end_a
    .catch Lcom/transsion/ga/anateh; {:try_start_a .. :try_end_a} :catch_4

    goto :goto_b

    :catch_4
    move-exception v3

    sget v4, Lcom/transsion/ga/anateh;->$r8$clinit:I

    .line 133
    sget-object v4, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    .line 134
    invoke-virtual {v4, v3}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V

    .line 135
    :goto_b
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Clean up DB due to DB_OUT_OF_MEMORY_ERROR, Count [%d]"

    invoke-static {v3, v2}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 136
    :cond_10
    :goto_c
    iget-object v2, p1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    const-string v3, "ev_athena"

    .line 137
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    goto :goto_d

    :cond_11
    if-lez v1, :cond_13

    if-eqz v0, :cond_12

    .line 138
    iget-wide v2, p1, Lcom/transsion/athena/data/Track;->f:J

    .line 139
    iput-wide v2, v0, Lcom/transsion/athena/config/data/model/TidConfigBean;->d:J

    .line 140
    iget-object v0, v0, Lcom/transsion/athena/config/data/model/TidConfigBean;->c:Lcom/transsion/athena/config/data/model/aatnhe;

    .line 141
    iput v1, v0, Lcom/transsion/athena/config/data/model/aatnhe;->k:I

    .line 142
    :cond_12
    iget-object v0, p1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    const-string v1, "device"

    .line 143
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 144
    iget-wide v0, p1, Lcom/transsion/athena/data/Track;->d:J

    .line 145
    invoke-static {v0, v1}, Lcom/transsion/athena/taaneh/anehat;->a(J)I

    move-result p1

    const/16 v0, 0x270f

    if-ne v0, p1, :cond_13

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object p1

    invoke-virtual {p1}, Lcom/transsion/athena/aethna/athena;->k()V

    :cond_13
    iget p1, p0, Lcom/transsion/athena/enatha/enatha;->f:I

    int-to-long v0, p1

    invoke-virtual {p0, v0, v1, v9}, Lcom/transsion/athena/enatha/enatha;->a(JZ)V

    goto :goto_d

    :cond_14
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "recordTrackFailed reason : %d"

    invoke-static {p1, p0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_d
    return-void
.end method

.method public final a(Ljava/lang/Runnable;)V
    .locals 0

    .line 164
    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p0, Landroid/os/Handler;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public final a(Ljava/lang/Runnable;J)V
    .locals 0

    .line 165
    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p0, Landroid/os/Handler;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public final a(Ljava/lang/String;I)V
    .locals 3

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v0

    .line 166
    iget-object v0, v0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    .line 167
    iget-object v0, v0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    .line 168
    check-cast v0, Lathena/athena/athena/athena/athena;

    .line 169
    iget-object v0, v0, Lathena/athena/athena/athena/athena;->c:Ljava/lang/Object;

    .line 170
    check-cast v0, Ljava/util/List;

    .line 171
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/athena/config/data/model/athena;

    .line 172
    iget v2, v2, Lcom/transsion/athena/config/data/model/athena;->a:I

    if-ne v2, p2, :cond_0

    goto :goto_0

    .line 173
    :cond_1
    new-instance v1, Lcom/transsion/athena/config/data/model/athena;

    invoke-direct {v1}, Lcom/transsion/athena/config/data/model/athena;-><init>()V

    .line 174
    iput p2, v1, Lcom/transsion/athena/config/data/model/athena;->a:I

    .line 175
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 176
    :goto_0
    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v0

    if-eqz v0, :cond_3

    if-nez p1, :cond_2

    move-object p1, p0

    check-cast p1, Landroid/content/Context;

    invoke-static {p1}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object p1

    check-cast p0, Landroid/content/Context;

    invoke-static {p0, p2}, Lcom/transsion/athena/data/AppIdData;->a(Landroid/content/Context;I)Lcom/transsion/athena/data/AppIdData;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/core/view/MenuHostHelper;->a(Lcom/transsion/athena/data/AppIdData;)V

    goto :goto_1

    :cond_2
    check-cast p0, Landroid/content/Context;

    invoke-static {p0}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object p0

    new-instance v0, Lcom/transsion/athena/data/AppIdData;

    invoke-direct {v0}, Lcom/transsion/athena/data/AppIdData;-><init>()V

    iput p2, v0, Lcom/transsion/athena/data/AppIdData;->a:I

    iput-object p1, v0, Lcom/transsion/athena/data/AppIdData;->b:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroidx/core/view/MenuHostHelper;->a(Lcom/transsion/athena/data/AppIdData;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public final a(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V
    .locals 1

    new-instance v0, Lcom/transsion/athena/data/Track;

    invoke-direct {v0}, Lcom/transsion/athena/data/Track;-><init>()V

    .line 182
    iput-object p1, v0, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    .line 183
    iput-wide p3, v0, Lcom/transsion/athena/data/Track;->d:J

    .line 184
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    .line 185
    iput-wide p3, v0, Lcom/transsion/athena/data/Track;->f:J

    .line 186
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p3

    .line 187
    iput-wide p3, v0, Lcom/transsion/athena/data/Track;->g:J

    .line 188
    iput-object p2, v0, Lcom/transsion/athena/data/Track;->i:Lcom/transsion/athena/data/TrackData;

    .line 189
    iget p1, p0, Lcom/transsion/athena/enatha/enatha;->h:I

    const/16 p2, 0x1388

    if-ge p1, p2, :cond_0

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/transsion/athena/enatha/enatha;->h:I

    iget-object p1, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p1, Landroid/os/Handler;

    const/16 p2, 0x12e

    invoke-virtual {p1, p2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method public final a(Z)V
    .locals 11

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x36ee80

    const/16 v4, 0x1f6

    if-eqz p1, :cond_0

    .line 191
    sget-object p1, Lcom/transsion/athena/config/data/model/ehanat;->t:Ljava/lang/String;

    .line 192
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    iget-wide v5, p0, Lcom/transsion/athena/enatha/enatha;->s:J

    sub-long v5, v0, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    cmp-long p1, v5, v2

    if-gez p1, :cond_3

    :cond_1
    iget-object p1, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v4}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v4}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, p1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_2
    return-void

    :cond_3
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object p1

    const/16 v5, 0x270f

    const-string v6, "location"

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {p1, v5, v6, v7}, Lcom/transsion/athena/aethna/athena;->a(ILjava/lang/String;F)I

    move-result p1

    if-nez p1, :cond_4

    const/4 p1, 0x1

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast p1, Landroid/content/Context;

    const-string v5, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-static {p1, v5}, Lcom/transsion/athena/taaneh/anehat;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {p1, v5}, Lcom/transsion/athena/taaneh/anehat;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b

    :cond_5
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/LocationManager;

    const/4 v5, 0x0

    if-nez p1, :cond_6

    invoke-virtual {p0, v5}, Lcom/transsion/athena/enatha/enatha;->a(Landroid/location/Location;)V

    return-void

    :cond_6
    const-string v6, "network"

    invoke-virtual {p1, v6}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7

    goto :goto_1

    :cond_7
    const-string v6, "passive"

    invoke-virtual {p1, v6}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_8

    goto :goto_1

    :cond_8
    const-string v6, "gps"

    invoke-virtual {p1, v6}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_9

    goto :goto_1

    :cond_9
    move-object v6, v5

    :goto_1
    if-eqz v6, :cond_a

    iget-object v7, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast v7, Landroid/os/Handler;

    iget-object v8, p0, Lcom/transsion/athena/enatha/enatha;->t:Landroidx/lifecycle/LiveData$1;

    invoke-virtual {v7, v8}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v7, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast v7, Landroid/os/Handler;

    const-wide/16 v9, 0x7530

    invoke-virtual {v7, v8, v9, v10}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object v7, p0, Lcom/transsion/athena/enatha/enatha;->u:Lcom/transsion/athena/enatha/enatha$hatnea;

    invoke-virtual {p1, v6, v7, v5}, Landroid/location/LocationManager;->requestSingleUpdate(Ljava/lang/String;Landroid/location/LocationListener;Landroid/os/Looper;)V

    iput-wide v0, p0, Lcom/transsion/athena/enatha/enatha;->s:J

    :cond_a
    iget-object p1, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v4}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_b

    iget-object p1, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v4}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, p1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_b
    return-void
.end method

.method public final a$1()V
    .locals 2

    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast v0, Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/16 v1, 0x134

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method public final b(Lcom/transsion/athena/data/Track;)V
    .locals 12

    const-string v0, "eparam"

    iget-object v1, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    const-string v2, "first_page_enter_"

    sget-boolean v3, Lcom/transsion/athena/config/data/model/ehanat;->u:Z

    if-nez v3, :cond_0

    const-string p0, "Athena SDK isAthenaEnable = false"

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lcom/transsion/athena/enatha/enatha;->c(Lcom/transsion/athena/data/Track;)Z

    move-result v3

    if-nez v3, :cond_1

    return-void

    :cond_1
    iget-wide v3, p1, Lcom/transsion/athena/data/Track;->d:J

    invoke-static {v3, v4}, Lcom/transsion/athena/taaneh/anehat;->a(J)I

    move-result v3

    iget-object v4, p0, Lcom/transsion/athena/enatha/enatha;->k:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v5

    const-string v6, "tid"

    const-string v7, "event"

    const-string v8, ""

    if-ltz v5, :cond_4

    invoke-virtual {v4, v3, v8}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_4

    :try_start_0
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    move-object v0, v8

    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    goto :goto_1

    :cond_3
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v0, v5

    :goto_1
    new-instance v5, Lcom/transsion/athena/data/Track;

    invoke-direct {v5}, Lcom/transsion/athena/data/Track;-><init>()V

    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v5, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v10

    iput-wide v10, v5, Lcom/transsion/athena/data/Track;->d:J

    const-string v10, "ts"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v9

    iput-wide v9, v5, Lcom/transsion/athena/data/Track;->f:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    iput-wide v9, v5, Lcom/transsion/athena/data/Track;->g:J

    iput-object v0, v5, Lcom/transsion/athena/data/Track;->c:Lorg/json/JSONObject;

    invoke-virtual {v4, v3, v8}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-static {v2}, Lathena/athena/athena/athena/aethna;->a(Landroid/content/Context;)Lathena/athena/athena/athena/aethna;

    move-result-object v2

    invoke-virtual {v2, v0, v8}, Lathena/athena/athena/athena/aethna;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Lcom/transsion/athena/enatha/enatha;->b(Lcom/transsion/athena/data/Track;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_4
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    :try_start_1
    iget-object v0, p1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    invoke-virtual {p0, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-wide v2, p1, Lcom/transsion/athena/data/Track;->d:J

    invoke-virtual {p0, v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    const-string v0, "type"

    :try_start_2
    iget v2, p1, Lcom/transsion/athena/data/Track;->e:I

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object p1, p1, Lcom/transsion/athena/data/Track;->c:Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    const-string v0, "_apkg"

    :try_start_3
    move-object v2, v1

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Loneid/a;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v2}, Lcom/transsion/athena/enatha/enatha;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_1

    const-string v0, "_avn"

    :try_start_4
    move-object v2, v1

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Loneid/a;->j(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v2}, Lcom/transsion/athena/enatha/enatha;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_1

    const-string v0, "_avc"

    :try_start_5
    move-object v2, v1

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Loneid/a;->i(Landroid/content/Context;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1, v0, v2}, Lcom/transsion/athena/enatha/enatha;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_1

    const-string v0, "_atutp"

    :try_start_6
    sget-object v2, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-static {p1, v0, v2}, Lcom/transsion/athena/enatha/enatha;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_1

    const-string v0, "_atuid"

    :try_start_7
    invoke-static {p1, v0, v8}, Lcom/transsion/athena/enatha/enatha;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_1

    const-string v0, "_achannel"

    :try_start_8
    sget-object v2, Lcom/transsion/athena/config/data/model/ehanat;->s:Ljava/lang/String;

    invoke-static {p1, v0, v2}, Lcom/transsion/athena/enatha/enatha;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_8
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_8} :catch_1

    const-string v0, "_ainstallchnl"

    :try_start_9
    move-object v2, v1

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Loneid/a;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_9
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_9} :catch_1

    if-eqz v2, :cond_5

    const-string v2, " "

    goto :goto_2

    :cond_5
    :try_start_a
    move-object v2, v1

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Loneid/a;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    :goto_2
    invoke-static {p1, v0, v2}, Lcom/transsion/athena/enatha/enatha;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "_eparam"

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_a
    .catch Lorg/json/JSONException; {:try_start_a .. :try_end_a} :catch_1

    goto :goto_3

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Track by DCS exception : "

    invoke-static {v0, p1}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_3
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "trackObject"

    invoke-virtual {p1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "content://com.transsion.dataservice.provider/track"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "track by DCS:%s"

    invoke-static {p1, p0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final c(Lcom/transsion/athena/data/Track;)Z
    .locals 8

    iget-object v0, p1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    const-string v1, "app_launch"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    invoke-static {p0}, Lathena/athena/athena/athena/aethna;->a(Landroid/content/Context;)Lathena/athena/athena/athena/aethna;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "app_launch_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p1, Lcom/transsion/athena/data/Track;->d:J

    invoke-static {v1, v2}, Lcom/transsion/athena/taaneh/anehat;->a(J)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lathena/athena/athena/athena/aethna;->b(Ljava/lang/String;)I

    move-result v1

    const-wide/16 v2, 0x3e8

    if-eqz v1, :cond_0

    iget-wide v4, p1, Lcom/transsion/athena/data/Track;->f:J

    div-long/2addr v4, v2

    int-to-long v6, v1

    sub-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    const-wide/16 v6, 0x1c20

    cmp-long v1, v4, v6

    if-gtz v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-wide v4, p1, Lcom/transsion/athena/data/Track;->f:J

    div-long/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->intValue()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lathena/athena/athena/athena/aethna;->a(Ljava/lang/String;I)V

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public final d()V
    .locals 3

    iget v0, p0, Lcom/transsion/athena/enatha/enatha;->f:I

    int-to-long v0, v0

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/transsion/athena/enatha/enatha;->a(JZ)V

    return-void
.end method

.method public final e()V
    .locals 11

    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_0
    move-object v4, v0

    check-cast v4, Landroid/content/Context;

    invoke-static {v4}, Loneid/a;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v0, "content://com.transsion.dataservice.provider/authorize"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v7, 0x0

    const-string v8, "pkg = ?"

    :try_start_1
    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/transsion/athena/enatha/enatha;->o:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string p0, "Pkg [%s] DCS authorize [%s]"

    const/4 v5, 0x2

    :try_start_2
    new-array v5, v5, [Ljava/lang/Object;

    aput-object v4, v5, v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_1

    const-string v0, "enable"

    goto :goto_1

    :cond_1
    const-string v0, "disable"

    :goto_1
    :try_start_3
    aput-object v0, v5, v2

    invoke-static {p0, v5}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :cond_2
    const-string p0, "Cursor is null, Pkg [%s] may not on the DCS white list"

    :try_start_4
    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :goto_2
    if-eqz v3, :cond_3

    goto :goto_3

    :catchall_0
    move-exception p0

    goto :goto_4

    :catch_0
    move-exception p0

    const-string v0, "Dcs applyForAccess exception : %s"

    :try_start_5
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v2, v1

    invoke-static {v0, v2}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v3, :cond_3

    :goto_3
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_3
    return-void

    :goto_4
    if-eqz v3, :cond_4

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_4
    throw p0
.end method

.method public final g()V
    .locals 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v1, Landroid/content/Context;

    invoke-static {v1}, Loneid/a;->c(Landroid/content/Context;)Z

    move-result v1

    const-string v2, "%s"

    if-nez v1, :cond_0

    const-string v0, "CheckConfig cancel, network is not available"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    const/4 v1, 0x0

    invoke-static {v1}, Lcom/transsion/athena/config/data/model/ehanat;->a(Z)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Loneid/a;->isInitSuccess(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v0, "CheckConfig cancel, GslbSdk is not inited"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_1
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v2

    iget-object v3, v0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast v3, Landroid/os/Handler;

    iget-object v0, v0, Lcom/transsion/athena/enatha/enatha;->q:Lcom/transsion/athena/anateh/aethna;

    iget-object v2, v2, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v4, Lcom/transsion/athena/config/data/model/ehanat;->u:Z

    if-nez v4, :cond_2

    goto/16 :goto_a

    :cond_2
    iget-object v4, v2, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast v4, Lathena/athena/athena/athena/athena;

    iget-object v4, v4, Lathena/athena/athena/athena/athena;->b:Ljava/lang/Object;

    check-cast v4, Lcom/transsion/athena/config/data/model/enatha;

    iget-wide v5, v4, Lcom/transsion/athena/config/data/model/enatha;->g:J

    const-wide/16 v7, -0x1

    cmp-long v5, v5, v7

    const-wide/16 v9, 0x0

    const/16 v11, 0x20

    if-eqz v5, :cond_6

    iget-wide v12, v4, Lcom/transsion/athena/config/data/model/enatha;->a:J

    cmp-long v5, v12, v7

    if-nez v5, :cond_3

    goto :goto_0

    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    iget-wide v14, v4, Lcom/transsion/athena/config/data/model/enatha;->g:J

    sub-long v14, v12, v14

    invoke-static {v14, v15}, Ljava/lang/Math;->abs(J)J

    move-result-wide v16

    iget-wide v6, v4, Lcom/transsion/athena/config/data/model/enatha;->a:J

    cmp-long v5, v16, v6

    if-ltz v5, :cond_4

    iput-wide v12, v4, Lcom/transsion/athena/config/data/model/enatha;->g:J

    iput v1, v4, Lcom/transsion/athena/config/data/model/enatha;->h:I

    goto :goto_0

    :cond_4
    cmp-long v5, v14, v9

    if-ltz v5, :cond_5

    iget v5, v4, Lcom/transsion/athena/config/data/model/enatha;->h:I

    if-ge v5, v11, :cond_5

    goto :goto_0

    :cond_5
    move v5, v1

    goto :goto_1

    :cond_6
    :goto_0
    const/4 v5, 0x1

    :goto_1
    if-eqz v5, :cond_7

    invoke-static {}, Lcom/transsion/athena/hatnea/athena;->a()Lcom/transsion/athena/hatnea/athena;

    move-result-object v5

    new-instance v6, Lcom/transsion/athena/hatnea/atenha;

    invoke-direct {v6, v3, v4, v0}, Lcom/transsion/athena/hatnea/atenha;-><init>(Landroid/os/Handler;Lcom/transsion/athena/config/data/model/enatha;Lcom/transsion/athena/anateh/aethna;)V

    invoke-virtual {v5, v6}, Lcom/transsion/athena/hatnea/athena;->a(Lcom/transsion/athena/hatnea/anateh;)V

    :cond_7
    iget-object v2, v2, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast v2, Lathena/athena/athena/athena/athena;

    iget-object v2, v2, Lathena/athena/athena/athena/athena;->c:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/athena/config/data/model/athena;

    iget v5, v3, Lcom/transsion/athena/config/data/model/athena;->i:I

    if-lez v5, :cond_8

    int-to-long v5, v5

    const-wide/32 v7, 0x36ee80

    mul-long/2addr v5, v7

    goto :goto_3

    :cond_8
    iget-wide v5, v4, Lcom/transsion/athena/config/data/model/enatha;->a:J

    :goto_3
    iget-wide v7, v3, Lcom/transsion/athena/config/data/model/athena;->b:J

    const-wide/16 v12, -0x1

    cmp-long v7, v7, v12

    if-eqz v7, :cond_f

    cmp-long v7, v5, v12

    if-nez v7, :cond_9

    goto :goto_7

    :cond_9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-wide v14, v3, Lcom/transsion/athena/config/data/model/athena;->b:J

    sub-long v14, v7, v14

    invoke-static {v14, v15}, Ljava/lang/Math;->abs(J)J

    move-result-wide v16

    cmp-long v16, v16, v5

    if-ltz v16, :cond_a

    invoke-virtual {v3, v7, v8}, Lcom/transsion/athena/config/data/model/athena;->b(J)V

    goto :goto_4

    :cond_a
    cmp-long v7, v14, v9

    if-ltz v7, :cond_c

    iget v7, v3, Lcom/transsion/athena/config/data/model/athena;->c:I

    if-ge v7, v11, :cond_b

    :goto_4
    const/4 v7, 0x1

    goto :goto_5

    :cond_b
    move v7, v1

    :goto_5
    const/4 v1, 0x1

    goto :goto_9

    :cond_c
    iget-wide v7, v3, Lcom/transsion/athena/config/data/model/athena;->b:J

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v14

    const/4 v15, 0x1

    invoke-virtual {v14, v15}, Ljava/util/Calendar;->get(I)I

    const/4 v15, 0x2

    invoke-virtual {v14, v15}, Ljava/util/Calendar;->get(I)I

    const/4 v15, 0x5

    invoke-virtual {v14, v15}, Ljava/util/Calendar;->get(I)I

    const/16 v9, 0xb

    invoke-virtual {v14, v9, v1}, Ljava/util/Calendar;->set(II)V

    const/16 v9, 0xc

    invoke-virtual {v14, v9, v1}, Ljava/util/Calendar;->set(II)V

    const/16 v9, 0xd

    invoke-virtual {v14, v9, v1}, Ljava/util/Calendar;->set(II)V

    const/16 v9, 0xe

    invoke-virtual {v14, v9, v1}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v14}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v9

    const/4 v1, 0x1

    invoke-virtual {v14, v15, v1}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {v14}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v14

    cmp-long v9, v7, v9

    if-ltz v9, :cond_d

    cmp-long v7, v7, v14

    if-gez v7, :cond_d

    move v15, v1

    goto :goto_6

    :cond_d
    const/4 v15, 0x0

    :goto_6
    if-eqz v15, :cond_e

    goto :goto_8

    :cond_e
    const/4 v7, 0x0

    goto :goto_9

    :cond_f
    :goto_7
    const/4 v1, 0x1

    :goto_8
    move v7, v1

    :goto_9
    if-eqz v7, :cond_10

    invoke-static {}, Lcom/transsion/athena/hatnea/athena;->a()Lcom/transsion/athena/hatnea/athena;

    move-result-object v7

    new-instance v8, Lcom/transsion/athena/hatnea/athaen;

    invoke-direct {v8, v3, v5, v6, v0}, Lcom/transsion/athena/hatnea/athaen;-><init>(Lcom/transsion/athena/config/data/model/athena;JLcom/transsion/athena/anateh/aethna;)V

    invoke-virtual {v7, v8}, Lcom/transsion/athena/hatnea/athena;->a(Lcom/transsion/athena/hatnea/anateh;)V

    :cond_10
    const/4 v1, 0x0

    const-wide/16 v9, 0x0

    goto/16 :goto_2

    :cond_11
    :goto_a
    return-void
.end method

.method public final h()V
    .locals 11

    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Loneid/a;->c(Landroid/content/Context;)Z

    move-result v0

    const-string v1, "%s"

    if-nez v0, :cond_0

    const-string p0, "checkUpload network unavailable"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/transsion/athena/ehatna/aethna;->b()Lcom/transsion/athena/ehatna/aethna;

    move-result-object v0

    iget-wide v2, v0, Lcom/transsion/athena/ehatna/aethna;->e:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const/4 v3, 0x1

    if-lez v2, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, v0, Lcom/transsion/athena/ehatna/aethna;->e:J

    sub-long/2addr v4, v6

    const-wide/32 v6, 0xea60

    cmp-long v2, v4, v6

    if-lez v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v2, v0, Lcom/transsion/athena/ehatna/aethna;->b:Lcom/transsion/athena/ehatna/athena;

    if-eqz v2, :cond_3

    iget-object v2, v2, Lcom/transsion/athena/ehatna/athena;->c:Ljava/lang/String;

    iget-object v0, v0, Lcom/transsion/athena/ehatna/aethna;->c:Ljava/lang/String;

    invoke-static {v2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    move v0, v3

    :goto_2
    if-eqz v0, :cond_5

    invoke-static {}, Lcom/transsion/athena/ehatna/aethna;->b()Lcom/transsion/athena/ehatna/aethna;

    move-result-object v0

    iget-boolean v0, v0, Lcom/transsion/athena/ehatna/aethna;->f:Z

    if-nez v0, :cond_4

    const-string v0, "checkUpload sync baseTime"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/transsion/athena/ehatna/aethna;->b()Lcom/transsion/athena/ehatna/aethna;

    move-result-object v0

    iput-boolean v3, v0, Lcom/transsion/athena/ehatna/aethna;->f:Z

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/transsion/athena/ehatna/aethna;->e:J

    invoke-static {}, Lcom/transsion/athena/hatnea/athena;->a()Lcom/transsion/athena/hatnea/athena;

    move-result-object v0

    new-instance v1, Lcom/transsion/athena/hatnea/atnhae;

    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p0, Landroid/os/Handler;

    invoke-direct {v1, p0}, Lcom/transsion/athena/hatnea/atnhae;-><init>(Landroid/os/Handler;)V

    invoke-virtual {v0, v1}, Lcom/transsion/athena/hatnea/athena;->a(Lcom/transsion/athena/hatnea/anateh;)V

    :cond_4
    return-void

    :cond_5
    sget-boolean v0, Lcom/transsion/athena/config/data/model/ehanat;->u:Z

    if-nez v0, :cond_7

    const-string v0, "checkUpload sdk disable or gaid invalid"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lathena/athena/athena/athena/aethna;->a(Landroid/content/Context;)Lathena/athena/athena/athena/aethna;

    move-result-object v0

    const-string v1, "gdpr_close"

    invoke-virtual {v0, v1}, Lathena/athena/athena/athena/aethna;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    invoke-static {}, Lcom/transsion/athena/hatnea/athena;->a()Lcom/transsion/athena/hatnea/athena;

    move-result-object v1

    new-instance v2, Lcom/transsion/athena/hatnea/aethna;

    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p0, Landroid/os/Handler;

    invoke-direct {v2, p0, v0}, Lcom/transsion/athena/hatnea/aethna;-><init>(Landroid/os/Handler;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/transsion/athena/hatnea/athena;->a(Lcom/transsion/athena/hatnea/anateh;)V

    :cond_6
    return-void

    :cond_7
    invoke-static {}, Lcom/transsion/athena/config/data/model/ehanat;->o()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Loneid/a;->isInitSuccess(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string p0, "checkUpload GSLB is not ready"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_8
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v0

    invoke-virtual {v0}, Lcom/transsion/athena/aethna/athena;->d()Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {v0}, Loneid/c;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, "checkUpload global config is not ready"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_9
    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    iget-object v0, v0, Landroidx/core/view/MenuHostHelper;->mMenuProviders:Ljava/lang/Object;

    check-cast v0, Lcom/transsion/athena/data/anateh/anehat;

    invoke-virtual {v0}, Lcom/transsion/athena/data/anateh/anehat;->a()Ljava/util/ArrayList;

    move-result-object v0
    :try_end_0
    .catch Lcom/transsion/ga/anateh; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    sget v2, Lcom/transsion/ga/anateh;->$r8$clinit:I

    sget-object v2, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    invoke-virtual {v2, v0}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V

    const/4 v0, 0x0

    :goto_3
    invoke-static {v0}, Loneid/c;->a(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v2

    iget-object v2, v2, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    iget-object v2, v2, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast v2, Lathena/athena/athena/athena/athena;

    iget-object v2, v2, Lathena/athena/athena/athena/athena;->c:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-static {v2}, Loneid/c;->a(Ljava/util/Collection;)Z

    move-result v4

    if-eqz v4, :cond_a

    const-string p0, "checkUpload appid config list is null"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_a
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/athena/config/data/model/athena;

    iget-object v4, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v4, Landroid/content/Context;

    iget v2, v2, Lcom/transsion/athena/config/data/model/athena;->a:I

    invoke-static {v4, v2}, Lcom/transsion/athena/data/AppIdData;->a(Landroid/content/Context;I)Lcom/transsion/athena/data/AppIdData;

    move-result-object v2

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :cond_b
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v4, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v4, Landroid/content/Context;

    invoke-static {v4}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroidx/core/view/MenuHostHelper;->a(Lcom/transsion/athena/data/AppIdData;)V

    goto :goto_4

    :cond_c
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_d
    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/transsion/athena/data/AppIdData;

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v5

    iget v6, v4, Lcom/transsion/athena/data/AppIdData;->a:I

    invoke-virtual {v5, v6}, Lcom/transsion/athena/aethna/athena;->b(I)Lcom/transsion/athena/config/data/model/athena;

    move-result-object v5

    if-eqz v5, :cond_d

    iget-object v6, v5, Lcom/transsion/athena/config/data/model/athena;->h:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_e

    invoke-static {}, Lcom/transsion/athena/config/data/model/ehanat;->o()Ljava/lang/String;

    move-result-object v5

    goto :goto_6

    :cond_e
    iget-object v5, v5, Lcom/transsion/athena/config/data/model/athena;->h:Ljava/lang/String;

    invoke-static {v5}, Lcom/transsion/athena/config/data/model/ehanat;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_6
    invoke-static {v5, v3}, Loneid/a;->getDomain(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/transsion/athena/data/AppIdData;->f:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_f
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Ljava/lang/String;

    invoke-static {}, Lcom/transsion/athena/hatnea/athena;->a()Lcom/transsion/athena/hatnea/athena;

    move-result-object v2

    new-instance v3, Lcom/transsion/athena/hatnea/hatnea;

    iget-object v4, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    move-object v6, v4

    check-cast v6, Landroid/os/Handler;

    iget-boolean v9, p0, Lcom/transsion/athena/enatha/enatha;->e:Z

    iget-object v10, p0, Lcom/transsion/athena/enatha/enatha;->k:Landroid/util/SparseArray;

    move-object v5, v3

    move-object v8, v0

    invoke-direct/range {v5 .. v10}, Lcom/transsion/athena/hatnea/hatnea;-><init>(Landroid/os/Handler;Ljava/lang/String;Ljava/util/ArrayList;ZLandroid/util/SparseArray;)V

    invoke-virtual {v2, v3}, Lcom/transsion/athena/hatnea/athena;->a(Lcom/transsion/athena/hatnea/anateh;)V

    goto :goto_7

    :cond_10
    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .locals 12

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    iget v2, p1, Landroid/os/Message;->what:I

    const/16 v3, 0x12a

    const/16 v4, 0x12b

    if-eq v2, v3, :cond_15

    if-eq v2, v4, :cond_14

    const/16 v3, 0x12e

    const-wide/16 v5, 0x0

    if-eq v2, v3, :cond_8

    const/16 v3, 0x12f

    if-eq v2, v3, :cond_7

    const/16 v3, 0x134

    if-eq v2, v3, :cond_6

    const/16 v3, 0x190

    if-eq v2, v3, :cond_5

    const/16 v3, 0x258

    if-eq v2, v3, :cond_15

    const/16 v3, 0x1f6

    if-eq v2, v3, :cond_3

    const/16 v3, 0x1f7

    if-eq v2, v3, :cond_0

    goto/16 :goto_10

    :cond_0
    invoke-static {}, Lcom/transsion/athena/ehatna/aethna;->b()Lcom/transsion/athena/ehatna/aethna;

    move-result-object v2

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/transsion/athena/ehatna/aethna;->a(J)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {}, Lcom/transsion/athena/ehatna/aethna;->b()Lcom/transsion/athena/ehatna/aethna;

    move-result-object p1

    iget-object p1, p1, Lcom/transsion/athena/ehatna/aethna;->c:Ljava/lang/String;

    invoke-static {}, Lcom/transsion/athena/ehatna/aethna;->b()Lcom/transsion/athena/ehatna/aethna;

    move-result-object v2

    iget-object v2, v2, Lcom/transsion/athena/ehatna/aethna;->b:Lcom/transsion/athena/ehatna/athena;

    if-eqz v2, :cond_1

    iget-wide v3, v2, Lcom/transsion/athena/ehatna/athena;->a:J

    iget-wide v7, v2, Lcom/transsion/athena/ehatna/athena;->b:J

    sub-long/2addr v3, v7

    goto :goto_0

    :cond_1
    move-wide v3, v5

    :goto_0
    cmp-long v2, v3, v5

    if-lez v2, :cond_2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v2

    monitor-enter v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    iget-object v5, v2, Landroidx/core/view/MenuHostHelper;->mMenuProviders:Ljava/lang/Object;

    check-cast v5, Lcom/transsion/athena/data/anateh/anehat;

    invoke-virtual {v5, p1, v3, v4}, Lcom/transsion/athena/data/anateh/anehat;->a(Ljava/lang/String;J)V
    :try_end_1
    .catch Lcom/transsion/ga/anateh; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_0
    move-exception p1

    :try_start_2
    sget v3, Lcom/transsion/ga/anateh;->$r8$clinit:I

    sget-object v3, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    invoke-virtual {v3, p1}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_1
    :try_start_3
    monitor-exit v2

    goto :goto_3

    :goto_2
    monitor-exit v2

    throw p0

    :cond_2
    :goto_3
    iget p1, p0, Lcom/transsion/athena/enatha/enatha;->f:I

    int-to-long v2, p1

    invoke-virtual {p0, v2, v3, v1}, Lcom/transsion/athena/enatha/enatha;->a(JZ)V

    goto/16 :goto_10

    :cond_3
    iget p1, p1, Landroid/os/Message;->arg1:I

    if-ne p1, v0, :cond_4

    move p1, v0

    goto :goto_4

    :cond_4
    move p1, v1

    :goto_4
    invoke-virtual {p0, p1}, Lcom/transsion/athena/enatha/enatha;->a(Z)V

    goto/16 :goto_10

    :cond_5
    iget v2, p1, Landroid/os/Message;->arg1:I

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1, v2}, Lcom/transsion/athena/enatha/enatha;->a(Ljava/lang/String;I)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto/16 :goto_10

    :cond_6
    :try_start_4
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object p1

    invoke-virtual {p1}, Lcom/transsion/athena/aethna/athena;->j()V

    iget-object p1, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast p1, Landroid/content/Context;

    invoke-static {p1}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object p1

    if-eqz p1, :cond_1b

    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    invoke-static {p0}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/core/view/MenuHostHelper;->a$5()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto/16 :goto_10

    :catch_1
    move-exception p0

    :try_start_5
    const-string p1, "handleCleanupData"

    new-instance v2, Lcom/transsion/ga/anateh;

    invoke-direct {v2, p1, p0}, Lcom/transsion/ga/anateh;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    sget-object p0, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    invoke-virtual {p0, v2}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V

    goto/16 :goto_10

    :catch_2
    move-exception p0

    goto/16 :goto_e

    :cond_7
    sget-object p1, Lcom/transsion/athena/taaneh/aethna;->a:Lcom/transsion/core/log/ObjectLogUtils;

    iget-object p1, p1, Lcom/transsion/core/log/ObjectLogUtils;->builder:Lcom/transsion/core/log/ObjectLogUtils$Builder;

    sget-boolean v2, Lcom/transsion/athena/config/data/model/ehanat;->p:Z

    iput-boolean v2, p1, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sLogSwitch:Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    const-string p1, "Athena init, SDK Version is [%s]"

    :try_start_6
    new-array v2, v0, [Ljava/lang/Object;

    const-string v3, "3.1.0.7"

    aput-object v3, v2, v1

    invoke-static {p1, v2}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/transsion/athena/enatha/enatha;->i()V

    invoke-virtual {p0}, Lcom/transsion/athena/enatha/enatha;->g()V

    goto/16 :goto_10

    :cond_8
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/transsion/athena/data/Track;

    iget-object v2, p1, Lcom/transsion/athena/data/Track;->i:Lcom/transsion/athena/data/TrackData;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    :try_start_7
    iget-object v3, p1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    const-string v4, "page_enter"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    sget-object v3, Loneid/a;->b:Ljava/lang/ref/WeakReference;

    const/4 v4, 0x0

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_9

    sget-object v3, Loneid/a;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/Activity;

    goto :goto_5

    :catch_3
    move-exception v3

    goto :goto_6

    :cond_9
    move-object v3, v4

    :goto_5
    if-eqz v3, :cond_b

    sget-object v3, Loneid/a;->b:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_a

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_a

    sget-object v3, Loneid/a;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Landroid/app/Activity;

    :cond_a
    invoke-static {v4}, Loneid/a;->a(Landroid/app/Activity;)I

    move-result v3

    const-string v4, "fromsite"

    invoke-virtual {v2, v4, v3, v1}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;II)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    goto :goto_7

    :goto_6
    :try_start_8
    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    :cond_b
    :goto_7
    :try_start_9
    iget-object v3, v2, Lcom/transsion/athena/data/TrackData;->a:Lorg/json/JSONObject;

    sget-object v4, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    const-string v4, "_eparam"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    const-string v4, "_eparam"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    instance-of v7, v4, Lorg/json/JSONArray;

    if-eqz v7, :cond_c

    invoke-virtual {v3}, Lorg/json/JSONObject;->length()I

    move-result v7

    if-le v7, v0, :cond_c

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    goto :goto_8

    :cond_c
    const-string v7, "_eparam"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_8

    :cond_d
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    :goto_8
    instance-of v7, v4, Lorg/json/JSONObject;

    if-eqz v7, :cond_e

    invoke-virtual {v3}, Lorg/json/JSONObject;->length()I

    move-result v7

    if-lez v7, :cond_e

    invoke-virtual {v3}, Lorg/json/JSONObject;->names()Lorg/json/JSONArray;

    move-result-object v7

    move v8, v1

    :goto_9
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_e

    invoke-virtual {v7, v8}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    move-object v10, v4

    check-cast v10, Lorg/json/JSONObject;

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v10, v9, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    add-int/lit8 v8, v8, 0x1

    goto :goto_9

    :cond_e
    new-instance v7, Lorg/json/JSONObject;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v8, "_eparam"

    invoke-virtual {v3, v8, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_9
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_9} :catch_4
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2

    const-string v4, "net"

    :try_start_a
    iget-object v8, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v8, Landroid/content/Context;

    invoke-static {v8}, Loneid/a;->b(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v3, v4, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_a
    .catch Lorg/json/JSONException; {:try_start_a .. :try_end_a} :catch_4
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2

    const-string v4, "event"

    :try_start_b
    iget-object v8, p1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    invoke-virtual {v3, v4, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iput-object v3, p1, Lcom/transsion/athena/data/Track;->b:Lorg/json/JSONObject;

    iput-object v7, p1, Lcom/transsion/athena/data/Track;->c:Lorg/json/JSONObject;

    iget v2, v2, Lcom/transsion/athena/data/TrackData;->b:I

    iput v2, p1, Lcom/transsion/athena/data/Track;->e:I
    :try_end_b
    .catch Lorg/json/JSONException; {:try_start_b .. :try_end_b} :catch_4
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_2

    goto :goto_a

    :catch_4
    move-exception v2

    const-string v3, "Record track exception : %s"

    :try_start_c
    new-array v4, v0, [Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v1

    invoke-static {v3, v4}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v7, p0, Lcom/transsion/athena/enatha/enatha;->n:J

    sub-long v7, v2, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(J)J

    move-result-wide v7

    const-wide/32 v9, 0x36ee80

    cmp-long v4, v7, v9

    if-lez v4, :cond_f

    iput-wide v2, p0, Lcom/transsion/athena/enatha/enatha;->n:J

    iget-object v2, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Loneid/a;->c(Landroid/content/Context;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/transsion/athena/enatha/enatha;->m:Z

    :cond_f
    iget v2, p0, Lcom/transsion/athena/enatha/enatha;->h:I

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/transsion/athena/enatha/enatha;->h:I

    iget-boolean v2, p0, Lcom/transsion/athena/enatha/enatha;->m:Z

    if-nez v2, :cond_12

    iget-boolean v2, p0, Lcom/transsion/athena/enatha/enatha;->o:Z

    if-eqz v2, :cond_12

    sget-boolean v2, Lcom/transsion/athena/config/data/model/ehanat;->R:Z

    if-eqz v2, :cond_12

    sget v2, Lcom/transsion/ga/AthenaAnalytics;->b:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_10

    move v2, v0

    goto :goto_b

    :cond_10
    move v2, v1

    :goto_b
    if-nez v2, :cond_12

    iget-wide v2, p1, Lcom/transsion/athena/data/Track;->d:J

    invoke-static {v2, v3}, Lcom/transsion/athena/taaneh/anehat;->a(J)I

    move-result v2

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/transsion/athena/aethna/athena;->b(I)Lcom/transsion/athena/config/data/model/athena;

    move-result-object v2

    if-eqz v2, :cond_11

    invoke-virtual {v2}, Lcom/transsion/athena/config/data/model/athena;->a$1()Z

    move-result v2

    if-eqz v2, :cond_11

    move v2, v0

    goto :goto_c

    :cond_11
    move v2, v1

    :goto_c
    if-eqz v2, :cond_12

    invoke-virtual {p0, p1}, Lcom/transsion/athena/enatha/enatha;->b(Lcom/transsion/athena/data/Track;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2

    goto :goto_d

    :cond_12
    const-string v2, "ev_athena"

    :try_start_d
    iget-object v3, p1, Lcom/transsion/athena/data/Track;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13

    invoke-virtual {p0}, Lcom/transsion/athena/enatha/enatha;->g()V

    :cond_13
    invoke-virtual {p0, p1}, Lcom/transsion/athena/enatha/enatha;->a(Lcom/transsion/athena/data/Track;)V

    :goto_d
    iget-boolean p1, p0, Lcom/transsion/athena/enatha/enatha;->m:Z

    if-nez p1, :cond_1b

    iget-boolean p1, p0, Lcom/transsion/athena/enatha/enatha;->o:Z

    if-nez p1, :cond_1b

    sget-boolean p1, Lcom/transsion/athena/config/data/model/ehanat;->R:Z

    if-eqz p1, :cond_1b

    sget-boolean p1, Lcom/transsion/athena/config/data/model/ehanat;->u:Z

    if-eqz p1, :cond_1b

    iget-wide v2, p0, Lcom/transsion/athena/enatha/enatha;->p:J

    const-wide/16 v7, 0x1

    add-long/2addr v2, v7

    iput-wide v2, p0, Lcom/transsion/athena/enatha/enatha;->p:J

    invoke-static {}, Lcom/transsion/athena/enatha/enatha;->f()Z

    move-result p1

    if-eqz p1, :cond_1b

    iget-wide v2, p0, Lcom/transsion/athena/enatha/enatha;->p:J

    const/16 p1, 0x14

    int-to-long v7, p1

    rem-long v9, v2, v7

    cmp-long p1, v9, v5

    if-nez p1, :cond_1b

    div-long/2addr v2, v7

    const-wide/16 v4, 0x3

    cmp-long p1, v2, v4

    if-gtz p1, :cond_1b

    iget-object p1, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast p1, Landroid/content/Context;

    invoke-static {p1}, Lcom/transsion/athena/taaneh/anehat;->c(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1b

    invoke-virtual {p0}, Lcom/transsion/athena/enatha/enatha;->e()V

    goto :goto_10

    :cond_14
    invoke-virtual {p0}, Lcom/transsion/athena/enatha/enatha;->h()V

    goto :goto_10

    :cond_15
    iget p1, p1, Landroid/os/Message;->arg1:I

    if-ne p1, v0, :cond_16

    invoke-virtual {p0}, Lcom/transsion/athena/enatha/enatha;->g()V

    :cond_16
    iget-object p1, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v4}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_1b

    iget-object p1, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast p1, Landroid/content/Context;

    sget-object v2, Lcom/transsion/athena/taaneh/anehat;->a:Ljava/lang/String;

    invoke-static {p1}, Lathena/athena/athena/athena/aethna;->a(Landroid/content/Context;)Lathena/athena/athena/athena/aethna;

    move-result-object p1

    const-string v2, "first_init"

    invoke-virtual {p1, v2}, Lathena/athena/athena/athena/aethna;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_17

    sget-object p1, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    :cond_17
    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast p0, Landroid/os/Handler;

    invoke-static {p0, v4}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_2

    goto :goto_10

    :goto_e
    sget-object p1, Lcom/transsion/athena/taaneh/anehat;->a:Ljava/lang/String;

    sget-boolean p1, Lcom/transsion/athena/config/data/model/ehanat;->p:Z

    if-nez p1, :cond_19

    const-string p1, "online"

    const-string v2, "test"

    invoke-static {p1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_18

    goto :goto_f

    :cond_18
    move v0, v1

    :cond_19
    :goto_f
    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Worker handle message exception : %s"

    invoke-static {v0, p1}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1a
    const-string p1, "handleMessage"

    new-instance v0, Lcom/transsion/ga/anateh;

    invoke-direct {v0, p1, p0}, Lcom/transsion/ga/anateh;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    sget-object p0, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    invoke-virtual {p0, v0}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V

    :cond_1b
    :goto_10
    return v1
.end method

.method public final i()V
    .locals 13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/transsion/athena/enatha/enatha;->n:J

    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Loneid/a;->c(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/transsion/athena/enatha/enatha;->m:Z

    invoke-static {}, Lcom/transsion/athena/ehatna/aethna;->b()Lcom/transsion/athena/ehatna/aethna;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "base_time"

    const-string v2, "baseTimeJs = "

    :try_start_0
    sget-object v3, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-static {v3}, Lathena/athena/athena/athena/aethna;->a(Landroid/content/Context;)Lathena/athena/athena/athena/aethna;

    move-result-object v3

    invoke-virtual {v3, v1}, Lathena/athena/athena/athena/aethna;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Lcom/transsion/athena/ehatna/athena;

    invoke-direct {v2, v3}, Lcom/transsion/athena/ehatna/athena;-><init>(Ljava/lang/String;)V

    iput-object v2, v0, Lcom/transsion/athena/ehatna/aethna;->b:Lcom/transsion/athena/ehatna/athena;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    invoke-static {v2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :cond_0
    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_1
    new-instance v4, Ljava/io/FileInputStream;

    const-string v5, "/proc/sys/kernel/random/boot_id"

    invoke-direct {v4, v5}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v5, 0x400

    :try_start_2
    new-array v5, v5, [B

    invoke-virtual {v4, v5}, Ljava/io/FileInputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_2

    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, v5, v2, v6}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_5

    goto :goto_2

    :catchall_0
    move-exception p0

    move-object v3, v4

    goto :goto_1

    :catchall_1
    move-exception p0

    :goto_1
    if-eqz v3, :cond_1

    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    :cond_1
    throw p0

    :catch_2
    move-object v4, v3

    :catch_3
    if-eqz v4, :cond_3

    :cond_2
    :try_start_5
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    :catch_4
    :cond_3
    move-object v5, v3

    :catch_5
    :goto_2
    iput-object v5, v0, Lcom/transsion/athena/ehatna/aethna;->c:Ljava/lang/String;

    iget-object v4, v0, Lcom/transsion/athena/ehatna/aethna;->b:Lcom/transsion/athena/ehatna/athena;

    const/4 v6, 0x1

    if-eqz v4, :cond_5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5

    iget-object v4, v0, Lcom/transsion/athena/ehatna/aethna;->c:Ljava/lang/String;

    iget-object v5, v0, Lcom/transsion/athena/ehatna/aethna;->b:Lcom/transsion/athena/ehatna/athena;

    iget-object v5, v5, Lcom/transsion/athena/ehatna/athena;->c:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-object v1, v0, Lcom/transsion/athena/ehatna/aethna;->b:Lcom/transsion/athena/ehatna/athena;

    iget-wide v7, v1, Lcom/transsion/athena/ehatna/athena;->a:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    iget-object v1, v0, Lcom/transsion/athena/ehatna/aethna;->b:Lcom/transsion/athena/ehatna/athena;

    iget-wide v11, v1, Lcom/transsion/athena/ehatna/athena;->b:J

    sub-long/2addr v9, v11

    add-long/2addr v9, v7

    sub-long/2addr v9, v4

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    const-wide/32 v7, 0x927c0

    cmp-long v1, v4, v7

    if-lez v1, :cond_5

    iput-boolean v6, v0, Lcom/transsion/athena/ehatna/aethna;->d:Z

    goto :goto_3

    :cond_4
    iput-object v3, v0, Lcom/transsion/athena/ehatna/aethna;->b:Lcom/transsion/athena/ehatna/athena;

    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-static {v0}, Lathena/athena/athena/athena/aethna;->a(Landroid/content/Context;)Lathena/athena/athena/athena/aethna;

    move-result-object v0

    const-string v4, ""

    invoke-virtual {v0, v1, v4}, Lathena/athena/athena/athena/aethna;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_3
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v0

    iget-object v1, v0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    iget-object v4, v1, Lcom/transsion/athena/aethna/anehat/athena;->b:Ljava/lang/Object;

    :try_start_6
    invoke-virtual {v1}, Lcom/transsion/athena/aethna/anehat/athena;->c()V

    move-object v5, v4

    check-cast v5, Lcom/transsion/athena/aethna/anehat/aethna/athena;

    invoke-virtual {v5}, Lcom/transsion/athena/aethna/anehat/aethna/athena;->c()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_7

    if-nez v7, :cond_7

    :try_start_7
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v5, Lathena/athena/athena/athena/athena;

    invoke-direct {v5}, Lathena/athena/athena/athena/athena;-><init>()V

    const-string v8, "global_config"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-static {v7}, Lcom/transsion/athena/config/data/model/enatha;->a(Lorg/json/JSONObject;)Lcom/transsion/athena/config/data/model/enatha;

    move-result-object v7

    if-eqz v7, :cond_6

    iput-object v7, v5, Lathena/athena/athena/athena/athena;->b:Ljava/lang/Object;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6

    :cond_6
    move-object v3, v5

    goto :goto_4

    :catch_6
    move-exception v5

    :try_start_8
    invoke-static {v5}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    const-string v7, "fromJSON"

    invoke-static {v7, v5}, Lcom/transsion/ga/anateh;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    :cond_7
    :goto_4
    if-nez v3, :cond_8

    check-cast v4, Lcom/transsion/athena/aethna/anehat/aethna/athena;

    iget-object v3, v1, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast v3, Lathena/athena/athena/athena/athena;

    invoke-virtual {v3}, Lathena/athena/athena/athena/athena;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/transsion/athena/aethna/anehat/aethna/athena;->b(Ljava/lang/String;)V

    goto :goto_5

    :cond_8
    iput-object v3, v1, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    :goto_5
    iget-object v1, v1, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast v1, Lathena/athena/athena/athena/athena;

    sget v3, Lcom/transsion/athena/data/athena;->a:I

    invoke-virtual {v1, v3}, Lathena/athena/athena/athena/athena;->a(I)Lcom/transsion/athena/config/data/model/athena;

    move-result-object v1

    if-nez v1, :cond_9

    goto :goto_7

    :cond_9
    iget-object v1, v1, Lcom/transsion/athena/config/data/model/athena;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v1}, Loneid/c;->a(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_a

    const-wide/16 v3, 0x0

    goto :goto_6

    :cond_a
    invoke-virtual {v1, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/athena/config/data/model/TidConfigBean;

    iget-object v1, v1, Lcom/transsion/athena/config/data/model/TidConfigBean;->c:Lcom/transsion/athena/config/data/model/aatnhe;

    iget-wide v3, v1, Lcom/transsion/athena/config/data/model/aatnhe;->l:J

    :goto_6
    sget-object v1, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    const-wide/16 v7, 0x7530

    cmp-long v1, v3, v7

    if-gez v1, :cond_b

    move-wide v3, v7

    :cond_b
    sput-wide v3, Lcom/transsion/athena/config/data/model/ehanat;->r:J
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_7

    goto :goto_7

    :catch_7
    move-exception v1

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :goto_7
    iput-boolean v6, v0, Lcom/transsion/athena/aethna/athena;->d:Z

    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Landroidx/core/view/MenuHostHelper;->a(Landroid/content/Context;)Landroidx/core/view/MenuHostHelper;

    move-result-object v0

    new-instance v1, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;

    invoke-direct {v1, v6}, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_9
    iget-object v0, v0, Landroidx/core/view/MenuHostHelper;->mMenuProviders:Ljava/lang/Object;

    check-cast v0, Lcom/transsion/athena/data/anateh/anehat;

    invoke-virtual {v0, v1}, Lcom/transsion/athena/data/anateh/anehat;->a(Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;)V
    :try_end_9
    .catch Lcom/transsion/ga/anateh; {:try_start_9 .. :try_end_9} :catch_8

    goto :goto_8

    :catch_8
    move-exception v0

    sget v1, Lcom/transsion/ga/anateh;->$r8$clinit:I

    sget-object v1, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    invoke-virtual {v1, v0}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V

    :goto_8
    sget v0, Lcom/transsion/athena/data/athena;->a:I

    if-eqz v0, :cond_d

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v1

    const-string v3, "page_view"

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v0, v3, v4}, Lcom/transsion/athena/aethna/athena;->a(ILjava/lang/String;F)I

    move-result v0

    if-nez v0, :cond_c

    move v0, v6

    goto :goto_9

    :cond_c
    move v0, v2

    :goto_9
    sput-boolean v0, Lcom/transsion/athena/config/data/model/ehanat;->B:Z

    :cond_d
    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/transsion/athena/taaneh/anehat;->c(Landroid/content/Context;)Z

    move-result v0

    const-string v1, "%s"

    if-eqz v0, :cond_e

    invoke-static {}, Lcom/transsion/athena/enatha/enatha;->f()Z

    move-result v0

    if-eqz v0, :cond_e

    sget-boolean v0, Lcom/transsion/athena/config/data/model/ehanat;->u:Z

    if-eqz v0, :cond_e

    const-string v0, "Dcs available"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/transsion/athena/enatha/enatha;->e()V

    goto :goto_a

    :cond_e
    const-string v0, "Dcs unavailable because of not support or conf disable"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_a
    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    sget-object v3, Lcom/transsion/athena/anehat/athena;->a:[Ljava/lang/String;

    new-instance v4, Loneid/g;

    const/16 v5, 0x17

    invoke-direct {v4, v5, p0}, Loneid/g;-><init>(ILjava/lang/Object;)V

    invoke-static {v0, v3, v4}, Loneid/a;->init(Landroid/content/Context;[Ljava/lang/String;Lcom/transsion/gslb/GslbSdk$InitListener;)V

    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast v0, Landroid/os/Handler;

    new-instance v3, Landroidx/lifecycle/LiveData$1;

    const/16 v4, 0xb

    invoke-direct {v3, v4, v0}, Landroidx/lifecycle/LiveData$1;-><init>(ILjava/lang/Object;)V

    const-wide/32 v4, 0x6ddd00

    invoke-virtual {v0, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :try_start_a
    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lathena/athena/athena/athena/aethna;->a(Landroid/content/Context;)Lathena/athena/athena/athena/aethna;

    move-result-object v0

    sget-object v3, Lcom/transsion/athena/data/athena;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_f
    :goto_b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "first_page_enter_"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v7, v0, Lathena/athena/athena/athena/aethna;->b:Ljava/lang/Object;

    check-cast v7, Landroid/content/SharedPreferences;

    if-nez v7, :cond_10

    iget-object v7, v0, Lathena/athena/athena/athena/aethna;->c:Ljava/lang/Object;

    check-cast v7, Landroid/content/Context;

    invoke-virtual {v0, v7}, Lathena/athena/athena/athena/aethna;->b(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v7

    iput-object v7, v0, Lathena/athena/athena/athena/aethna;->b:Ljava/lang/Object;

    :cond_10
    iget-object v7, v0, Lathena/athena/athena/athena/aethna;->b:Ljava/lang/Object;

    check-cast v7, Landroid/content/SharedPreferences;

    if-eqz v7, :cond_11

    invoke-interface {v7, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_11

    move v7, v6

    goto :goto_c

    :cond_11
    move v7, v2

    :goto_c
    if-eqz v7, :cond_f

    iget-object v7, p0, Lcom/transsion/athena/enatha/enatha;->k:Landroid/util/SparseArray;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v0, v5}, Lathena/athena/athena/athena/aethna;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v4, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_b

    :cond_12
    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/transsion/athena/config/data/model/ehanat;->k:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/transsion/athena/config/data/model/ehanat;->l:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sget v0, Lcom/transsion/ga/AthenaAnalytics;->b:I

    const/4 v5, 0x3

    if-ne v0, v5, :cond_13

    move v0, v6

    goto :goto_d

    :cond_13
    move v0, v2

    :goto_d
    if-eqz v0, :cond_14

    goto :goto_e

    :cond_14
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {v3}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    array-length v0, v0

    if-nez v0, :cond_15

    goto :goto_f

    :cond_15
    :goto_e
    iput-boolean v6, p0, Lcom/transsion/athena/enatha/enatha;->e:Z

    goto :goto_10

    :cond_16
    :goto_f
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_17

    new-array v0, v6, [Ljava/lang/Object;

    const-string v3, "dataFile deleted"

    aput-object v3, v0, v2

    invoke-static {v1, v0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_17
    :goto_10
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Loneid/a;->a(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_9

    goto :goto_11

    :catch_9
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Lcom/transsion/ga/anateh;

    const-string v2, "handleInit"

    invoke-direct {v1, v2, v0}, Lcom/transsion/ga/anateh;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    sget-object v0, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    invoke-virtual {v0, v1}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V

    :cond_18
    :goto_11
    iget-object v0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast v0, Landroid/os/Handler;

    const/16 v1, 0x1f6

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iput v6, v0, Landroid/os/Message;->arg1:I

    iget-object v1, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    check-cast v1, Landroid/os/Handler;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v0

    iget-object v0, v0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    iget-object v0, v0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast v0, Lathena/athena/athena/athena/athena;

    iget-object v0, v0, Lathena/athena/athena/athena/athena;->b:Ljava/lang/Object;

    check-cast v0, Lcom/transsion/athena/config/data/model/enatha;

    iget v0, v0, Lcom/transsion/athena/config/data/model/enatha;->p:I

    mul-int/lit16 v0, v0, 0x3e8

    iput v0, p0, Lcom/transsion/athena/enatha/enatha;->f:I

    return-void
.end method
