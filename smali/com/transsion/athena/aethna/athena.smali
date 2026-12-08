.class public final Lcom/transsion/athena/aethna/athena;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static volatile a:Lcom/transsion/athena/aethna/athena;

.field public static final b:Ljava/security/SecureRandom;


# instance fields
.field public final c:Lcom/transsion/athena/aethna/anehat/athena;

.field public volatile d:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lcom/transsion/athena/aethna/athena;->b:Ljava/security/SecureRandom;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/transsion/athena/aethna/anehat/aethna/athena;->a:Lcom/transsion/athena/aethna/anehat/aethna/athena;

    if-nez v0, :cond_1

    const-class v0, Lcom/transsion/athena/aethna/anehat/aethna/athena;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/transsion/athena/aethna/anehat/aethna/athena;->a:Lcom/transsion/athena/aethna/anehat/aethna/athena;

    if-nez v1, :cond_0

    new-instance v1, Lcom/transsion/athena/aethna/anehat/aethna/athena;

    invoke-direct {v1}, Lcom/transsion/athena/aethna/anehat/aethna/athena;-><init>()V

    sput-object v1, Lcom/transsion/athena/aethna/anehat/aethna/athena;->a:Lcom/transsion/athena/aethna/anehat/aethna/athena;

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
    sget-object v0, Lcom/transsion/athena/aethna/anehat/aethna/athena;->a:Lcom/transsion/athena/aethna/anehat/aethna/athena;

    sget-object v1, Lcom/transsion/athena/aethna/anehat/athena;->a:Lcom/transsion/athena/aethna/anehat/athena;

    if-nez v1, :cond_3

    const-class v1, Lcom/transsion/athena/aethna/anehat/athena;

    monitor-enter v1

    :try_start_1
    sget-object v2, Lcom/transsion/athena/aethna/anehat/athena;->a:Lcom/transsion/athena/aethna/anehat/athena;

    if-nez v2, :cond_2

    new-instance v2, Lcom/transsion/athena/aethna/anehat/athena;

    invoke-direct {v2, v0}, Lcom/transsion/athena/aethna/anehat/athena;-><init>(Lcom/transsion/athena/aethna/anehat/aethna/athena;)V

    sput-object v2, Lcom/transsion/athena/aethna/anehat/athena;->a:Lcom/transsion/athena/aethna/anehat/athena;

    :cond_2
    monitor-exit v1

    goto :goto_1

    :catchall_1
    move-exception p0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0

    :cond_3
    :goto_1
    sget-object v0, Lcom/transsion/athena/aethna/anehat/athena;->a:Lcom/transsion/athena/aethna/anehat/athena;

    iput-object v0, p0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    return-void
.end method

.method public static a(F)Z
    .locals 3

    .line 51
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p0, v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    const v0, 0x461c4000    # 10000.0f

    mul-float/2addr v0, p0

    float-to-int v0, v0

    sget-object v2, Lcom/transsion/athena/aethna/athena;->b:Ljava/security/SecureRandom;

    invoke-virtual {v2}, Ljava/util/Random;->nextInt()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    rem-int/lit16 v2, v2, 0x2710

    if-ge v2, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p0, v0, v2}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "checkSamplingRate false, samplingRate : %f, samplingRateInTenThousand : %d, randomHash : %d"

    invoke-static {v0, p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return v1
.end method

.method public static c()Lcom/transsion/athena/aethna/athena;
    .locals 2

    sget-object v0, Lcom/transsion/athena/aethna/athena;->a:Lcom/transsion/athena/aethna/athena;

    if-nez v0, :cond_1

    const-class v0, Lcom/transsion/athena/aethna/athena;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/transsion/athena/aethna/athena;->a:Lcom/transsion/athena/aethna/athena;

    if-nez v1, :cond_0

    new-instance v1, Lcom/transsion/athena/aethna/athena;

    invoke-direct {v1}, Lcom/transsion/athena/aethna/athena;-><init>()V

    sput-object v1, Lcom/transsion/athena/aethna/athena;->a:Lcom/transsion/athena/aethna/athena;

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
    sget-object v0, Lcom/transsion/athena/aethna/athena;->a:Lcom/transsion/athena/aethna/athena;

    return-object v0
.end method


# virtual methods
.method public final a(ILjava/lang/String;F)I
    .locals 4

    iget-boolean v0, p0, Lcom/transsion/athena/aethna/athena;->d:Z

    if-nez v0, :cond_0

    const-string p0, "isTidEnable init not completed"

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    const/16 p0, 0x65

    return p0

    .line 1
    :cond_0
    sget-boolean v0, Lcom/transsion/athena/config/data/model/ehanat;->u:Z

    if-nez v0, :cond_1

    const-string p0, "isTidEnable sdk disable"

    .line 2
    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    const/16 p0, 0x64

    return p0

    :cond_1
    iget-object p0, p0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    .line 3
    iget-object p0, p0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    .line 4
    check-cast p0, Lathena/athena/athena/athena/athena;

    .line 5
    iget-object v0, p0, Lathena/athena/athena/athena/athena;->b:Ljava/lang/Object;

    .line 6
    check-cast v0, Lcom/transsion/athena/config/data/model/enatha;

    .line 7
    invoke-virtual {p0, p1}, Lathena/athena/athena/athena/athena;->a(I)Lcom/transsion/athena/config/data/model/athena;

    move-result-object p0

    .line 8
    iget-object v0, v0, Lcom/transsion/athena/config/data/model/enatha;->l:Ljava/util/ArrayList;

    .line 9
    invoke-static {v0}, Loneid/c;->a(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x69

    if-nez v0, :cond_a

    if-eqz p0, :cond_a

    .line 10
    iget-object v0, p0, Lcom/transsion/athena/config/data/model/athena;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Loneid/c;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_4

    .line 11
    :cond_2
    invoke-virtual {p0, p2}, Lcom/transsion/athena/config/data/model/athena;->b(Ljava/lang/String;)Lcom/transsion/athena/config/data/model/TidConfigBean;

    move-result-object p0

    const/4 p3, 0x1

    if-nez p0, :cond_6

    :try_start_0
    sget-object p0, Lcom/transsion/athena/taaneh/anehat;->a:Ljava/lang/String;

    .line 12
    sget-boolean p0, Lcom/transsion/athena/config/data/model/ehanat;->p:Z

    if-nez p0, :cond_4

    const-string p0, "online"

    const-string v0, "test"

    .line 13
    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    move p0, v1

    goto :goto_1

    :cond_4
    :goto_0
    move p0, p3

    :goto_1
    if-eqz p0, :cond_5

    .line 14
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "appid"

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "event"

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string p1, "invalid or not registered:%s"

    :try_start_1
    new-array p2, p3, [Ljava/lang/Object;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, p2, v1

    invoke-static {p1, p2}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "checkTidEnable exception:%s"

    invoke-static {p1, p0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5
    :goto_2
    const/16 p0, 0x67

    return p0

    :cond_6
    invoke-virtual {p0}, Lcom/transsion/athena/config/data/model/TidConfigBean;->inSamplingRange()Z

    move-result p1

    if-nez p1, :cond_7

    const-string p0, "isTidEnable device is not in sampling range"

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    return v2

    .line 15
    :cond_7
    iget-object p0, p0, Lcom/transsion/athena/config/data/model/TidConfigBean;->c:Lcom/transsion/athena/config/data/model/aatnhe;

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Lcom/transsion/athena/config/data/model/aatnhe;->i()J

    move-result-wide p0

    const-wide/16 v2, 0x0

    cmp-long p0, p0, v2

    if-ltz p0, :cond_8

    goto :goto_3

    :cond_8
    move p3, v1

    :goto_3
    if-eqz p3, :cond_9

    return v1

    :cond_9
    const-string p0, "isTidEnable tid config is closed"

    .line 16
    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    const/16 p0, 0x68

    return p0

    :cond_a
    :goto_4
    const-string p0, "location#page_view#athena_anr_full#athena_crash_full"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_c

    invoke-static {p3}, Lcom/transsion/athena/aethna/athena;->a(F)Z

    move-result p0

    if-eqz p0, :cond_b

    return v1

    :cond_b
    return v2

    :cond_c
    const/16 p0, 0x66

    return p0
.end method

.method public final a(JF)I
    .locals 3

    iget-boolean v0, p0, Lcom/transsion/athena/aethna/athena;->d:Z

    if-nez v0, :cond_0

    const-string p0, "isTidEnable init not completed"

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    const/16 p0, 0x65

    return p0

    .line 17
    :cond_0
    sget-boolean v0, Lcom/transsion/athena/config/data/model/ehanat;->u:Z

    if-nez v0, :cond_1

    const-string p0, "isTidEnable sdk disable"

    .line 18
    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    const/16 p0, 0x64

    return p0

    :cond_1
    iget-object p0, p0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    .line 19
    iget-object p0, p0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    .line 20
    check-cast p0, Lathena/athena/athena/athena/athena;

    .line 21
    iget-object v0, p0, Lathena/athena/athena/athena/athena;->b:Ljava/lang/Object;

    .line 22
    check-cast v0, Lcom/transsion/athena/config/data/model/enatha;

    .line 23
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, p2}, Lcom/transsion/athena/taaneh/anehat;->a(J)I

    move-result v1

    invoke-virtual {p0, v1}, Lathena/athena/athena/athena/athena;->a(I)Lcom/transsion/athena/config/data/model/athena;

    move-result-object p0

    .line 24
    iget-object v0, v0, Lcom/transsion/athena/config/data/model/enatha;->l:Ljava/util/ArrayList;

    .line 25
    invoke-static {v0}, Loneid/c;->a(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x69

    if-nez v0, :cond_7

    if-eqz p0, :cond_7

    .line 26
    iget-object v0, p0, Lcom/transsion/athena/config/data/model/athena;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Loneid/c;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 27
    :cond_2
    invoke-virtual {p0, p1, p2}, Lcom/transsion/athena/config/data/model/athena;->a(J)Lcom/transsion/athena/config/data/model/TidConfigBean;

    move-result-object p0

    if-nez p0, :cond_3

    const-string p0, "isTidEnable tid config is null"

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    const/16 p0, 0x67

    return p0

    :cond_3
    invoke-virtual {p0}, Lcom/transsion/athena/config/data/model/TidConfigBean;->inSamplingRange()Z

    move-result p1

    if-nez p1, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "isTidEnable tid "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 28
    iget-wide p2, p0, Lcom/transsion/athena/config/data/model/TidConfigBean;->a:J

    .line 29
    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " is not in sampling range"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    return v2

    .line 30
    :cond_4
    iget-object p0, p0, Lcom/transsion/athena/config/data/model/TidConfigBean;->c:Lcom/transsion/athena/config/data/model/aatnhe;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/transsion/athena/config/data/model/aatnhe;->i()J

    move-result-wide p0

    const-wide/16 p2, 0x0

    cmp-long p0, p0, p2

    if-ltz p0, :cond_5

    const/4 p0, 0x1

    goto :goto_0

    :cond_5
    move p0, v1

    :goto_0
    if-eqz p0, :cond_6

    return v1

    :cond_6
    const-string p0, "isTidEnable tid config is closed"

    .line 31
    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    const/16 p0, 0x68

    return p0

    :cond_7
    :goto_1
    invoke-static {p3}, Lcom/transsion/athena/aethna/athena;->a(F)Z

    move-result p0

    if-eqz p0, :cond_8

    return v1

    :cond_8
    return v2
.end method

.method public final a(Ljava/lang/String;I)Lcom/transsion/athena/config/data/model/TidConfigBean;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    iget-object p0, p0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    .line 33
    check-cast p0, Lathena/athena/athena/athena/athena;

    .line 34
    invoke-virtual {p0, p2}, Lathena/athena/athena/athena/athena;->a(I)Lcom/transsion/athena/config/data/model/athena;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/transsion/athena/config/data/model/athena;->b(Ljava/lang/String;)Lcom/transsion/athena/config/data/model/TidConfigBean;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final a(J)Lcom/transsion/athenacust/AthenaCust;
    .locals 2

    .line 35
    new-instance v0, Lcom/transsion/athenacust/AthenaCust;

    invoke-direct {v0}, Lcom/transsion/athenacust/AthenaCust;-><init>()V

    .line 36
    iget-object p0, p0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    iget-object v1, p0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    .line 37
    check-cast v1, Lathena/athena/athena/athena/athena;

    .line 38
    iget-object v1, v1, Lathena/athena/athena/athena/athena;->b:Ljava/lang/Object;

    .line 39
    check-cast v1, Lcom/transsion/athena/config/data/model/enatha;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    iget-object p2, v1, Lcom/transsion/athena/config/data/model/enatha;->e:Lorg/json/JSONObject;

    if-eqz p2, :cond_0

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    :try_start_0
    iget-object p2, v1, Lcom/transsion/athena/config/data/model/enatha;->e:Lorg/json/JSONObject;

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p1, v1, Lcom/transsion/athena/config/data/model/enatha;->d:Ljava/lang/String;

    .line 41
    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2

    const/4 p1, 0x1

    invoke-static {p1}, Lcom/transsion/athena/config/data/model/ehanat;->a(Z)Ljava/lang/String;

    move-result-object p1

    .line 42
    :cond_2
    invoke-static {p1}, Landroidx/constraintlayout/core/ArrayRow$$ExternalSyntheticOutline0;->m(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 43
    sget-object p2, Lcom/transsion/athena/config/data/model/ehanat;->h:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/transsion/athenacust/AthenaCust;->b:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/transsion/athena/aethna/anehat/athena;->e()Landroid/util/Pair;

    move-result-object p1

    iput-object p1, v0, Lcom/transsion/athenacust/AthenaCust;->a:Ljava/lang/Object;

    iget-object p0, p0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast p0, Lathena/athena/athena/athena/athena;

    .line 44
    iget-object p0, p0, Lathena/athena/athena/athena/athena;->b:Ljava/lang/Object;

    .line 45
    check-cast p0, Lcom/transsion/athena/config/data/model/enatha;

    .line 46
    iget-wide p0, p0, Lcom/transsion/athena/config/data/model/enatha;->b:J

    .line 47
    iput-wide p0, v0, Lcom/transsion/athenacust/AthenaCust;->c:J

    return-object v0
.end method

.method public final b(J)Lcom/transsion/athena/config/data/model/TidConfigBean;
    .locals 3

    .line 1
    iget-object p0, p0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    iget-object p0, p0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    .line 2
    check-cast p0, Lathena/athena/athena/athena/athena;

    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, p2}, Lcom/transsion/athena/taaneh/anehat;->a(J)I

    move-result v0

    invoke-virtual {p0, v0}, Lathena/athena/athena/athena/athena;->a(I)Lcom/transsion/athena/config/data/model/athena;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 4
    :cond_0
    iget-object p0, p0, Lcom/transsion/athena/config/data/model/athena;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 5
    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/athena/config/data/model/TidConfigBean;

    .line 6
    iget-wide v1, v0, Lcom/transsion/athena/config/data/model/TidConfigBean;->a:J

    cmp-long v1, v1, p1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return-object v0
.end method

.method public final b(I)Lcom/transsion/athena/config/data/model/athena;
    .locals 0

    .line 7
    iget-object p0, p0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    iget-object p0, p0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    .line 8
    check-cast p0, Lathena/athena/athena/athena/athena;

    .line 9
    invoke-virtual {p0, p1}, Lathena/athena/athena/athena/athena;->a(I)Lcom/transsion/athena/config/data/model/athena;

    move-result-object p0

    return-object p0
.end method

.method public final d()Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    iget-object p0, p0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast p0, Lathena/athena/athena/athena/athena;

    iget-object p0, p0, Lathena/athena/athena/athena/athena;->b:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/athena/config/data/model/enatha;

    iget-object p0, p0, Lcom/transsion/athena/config/data/model/enatha;->l:Ljava/util/ArrayList;

    return-object p0
.end method

.method public final i()Landroid/util/Pair;
    .locals 0

    iget-object p0, p0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    invoke-virtual {p0}, Lcom/transsion/athena/aethna/anehat/athena;->e()Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method public final j()V
    .locals 7

    iget-object p0, p0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    iget-object v0, p0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast v0, Lathena/athena/athena/athena/athena;

    iget-object v1, v0, Lathena/athena/athena/athena/athena;->c:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-wide/16 v3, -0x1

    const-wide/16 v5, 0x0

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/athena/config/data/model/athena;

    iput-wide v5, v2, Lcom/transsion/athena/config/data/model/athena;->d:J

    invoke-virtual {v2, v3, v4}, Lcom/transsion/athena/config/data/model/athena;->b(J)V

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lathena/athena/athena/athena/athena;->b:Ljava/lang/Object;

    check-cast v0, Lcom/transsion/athena/config/data/model/enatha;

    iput-wide v5, v0, Lcom/transsion/athena/config/data/model/enatha;->f:J

    iput-wide v3, v0, Lcom/transsion/athena/config/data/model/enatha;->g:J

    iget-object v0, p0, Lcom/transsion/athena/aethna/anehat/athena;->b:Ljava/lang/Object;

    check-cast v0, Lcom/transsion/athena/aethna/anehat/aethna/athena;

    iget-object p0, p0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast p0, Lathena/athena/athena/athena/athena;

    invoke-virtual {p0}, Lathena/athena/athena/athena/athena;->e()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/transsion/athena/aethna/anehat/aethna/athena;->b(Ljava/lang/String;)V

    return-void
.end method

.method public final k()V
    .locals 2

    iget-object p0, p0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    iget-object v0, p0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast v0, Lathena/athena/athena/athena/athena;

    iget-object v0, v0, Lathena/athena/athena/athena/athena;->b:Ljava/lang/Object;

    check-cast v0, Lcom/transsion/athena/config/data/model/enatha;

    sget-object v1, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-static {v1}, Loneid/a;->j(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/transsion/athena/config/data/model/enatha;->j:Ljava/lang/String;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/transsion/athena/config/data/model/enatha;->i:Z

    iget-object v0, p0, Lcom/transsion/athena/aethna/anehat/athena;->b:Ljava/lang/Object;

    check-cast v0, Lcom/transsion/athena/aethna/anehat/aethna/athena;

    iget-object p0, p0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast p0, Lathena/athena/athena/athena/athena;

    invoke-virtual {p0}, Lathena/athena/athena/athena/athena;->e()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/transsion/athena/aethna/anehat/aethna/athena;->b(Ljava/lang/String;)V

    return-void
.end method
