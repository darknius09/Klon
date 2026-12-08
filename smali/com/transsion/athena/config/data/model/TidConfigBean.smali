.class public final Lcom/transsion/athena/config/data/model/TidConfigBean;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:J

.field public b:Ljava/lang/String;

.field public final c:Lcom/transsion/athena/config/data/model/aatnhe;

.field public d:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/transsion/athena/config/data/model/aatnhe;

    invoke-direct {v0}, Lcom/transsion/athena/config/data/model/aatnhe;-><init>()V

    iput-object v0, p0, Lcom/transsion/athena/config/data/model/TidConfigBean;->c:Lcom/transsion/athena/config/data/model/aatnhe;

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;Lcom/transsion/athena/config/data/model/aatnhe;)V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/transsion/athena/config/data/model/aatnhe;

    invoke-direct {v0}, Lcom/transsion/athena/config/data/model/aatnhe;-><init>()V

    iput-object v0, p0, Lcom/transsion/athena/config/data/model/TidConfigBean;->c:Lcom/transsion/athena/config/data/model/aatnhe;

    iput-wide p1, p0, Lcom/transsion/athena/config/data/model/TidConfigBean;->a:J

    iput-object p3, p0, Lcom/transsion/athena/config/data/model/TidConfigBean;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/transsion/athena/config/data/model/TidConfigBean;->c:Lcom/transsion/athena/config/data/model/aatnhe;

    return-void
.end method


# virtual methods
.method public final inSamplingRange()Z
    .locals 9

    iget-object p0, p0, Lcom/transsion/athena/config/data/model/TidConfigBean;->c:Lcom/transsion/athena/config/data/model/aatnhe;

    iget v0, p0, Lcom/transsion/athena/config/data/model/aatnhe;->f:I

    iget v1, p0, Lcom/transsion/athena/config/data/model/aatnhe;->g:I

    iget v2, p0, Lcom/transsion/athena/config/data/model/aatnhe;->h:I

    iget v3, p0, Lcom/transsion/athena/config/data/model/aatnhe;->b:I

    iget p0, p0, Lcom/transsion/athena/config/data/model/aatnhe;->c:I

    const/16 v4, 0x64

    const/4 v5, 0x1

    if-ne v3, v4, :cond_0

    if-nez v0, :cond_0

    if-ne v1, v4, :cond_0

    if-ne v2, v5, :cond_0

    if-ne p0, v5, :cond_0

    return v5

    :cond_0
    invoke-static {}, Lcom/transsion/athena/taaneh/anehat;->a()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-static {}, Lcom/transsion/athena/taaneh/anehat;->a()Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    :cond_1
    sget-object v6, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-static {v6}, Loneid/a;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    :goto_0
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    const/4 v8, 0x0

    if-nez v7, :cond_3

    mul-int/2addr v2, v4

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    rem-int/2addr v6, v2

    if-lt v6, v0, :cond_2

    if-gt v6, v1, :cond_2

    goto :goto_1

    :cond_2
    move v2, v8

    goto :goto_2

    :cond_3
    :goto_1
    move v2, v5

    :goto_2
    sget-object v6, Lcom/transsion/athena/aethna/athena;->b:Ljava/security/SecureRandom;

    invoke-virtual {v6}, Ljava/util/Random;->nextInt()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    mul-int/2addr p0, v4

    rem-int/2addr v6, p0

    if-ge v6, v3, :cond_4

    move p0, v5

    goto :goto_3

    :cond_4
    move p0, v8

    :goto_3
    sget-boolean v3, Lcom/transsion/athena/config/data/model/ehanat;->p:Z

    if-nez v3, :cond_6

    const-string v3, "online"

    const-string v4, "test"

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_4

    :cond_5
    move v3, v8

    goto :goto_5

    :cond_6
    :goto_4
    move v3, v5

    :goto_5
    if-eqz v3, :cond_7

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "gaidHashHit: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " eventHashHit: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " gmin = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " gmax = "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;)V

    :cond_7
    if-eqz v2, :cond_8

    if-eqz p0, :cond_8

    goto :goto_6

    :cond_8
    move v5, v8

    :goto_6
    return v5
.end method
