.class public final Lcom/transsion/athena/hatnea/atnhae;
.super Lcom/transsion/athena/hatnea/anateh;
.source "SourceFile"


# static fields
.field public static final c:[Ljava/lang/String;


# instance fields
.field public d:I


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    const-string v0, "https://time.cloudflare.com"

    const-string v1, "https://www.pool.ntp.org"

    const-string v2, "https://time1.google.com"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/transsion/athena/hatnea/atnhae;->c:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/transsion/athena/hatnea/anateh;-><init>(Landroid/os/Handler;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/transsion/athena/hatnea/atnhae;->d:I

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 8

    const/16 v0, 0x1f7

    iget-object v1, p0, Lcom/transsion/athena/hatnea/anateh;->a:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iput-object v2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    :goto_0
    iget v3, p0, Lcom/transsion/athena/hatnea/atnhae;->d:I

    const/4 v4, 0x3

    if-ge v3, v4, :cond_7

    sget-object v4, Lcom/transsion/athena/hatnea/atnhae;->c:[Ljava/lang/String;

    aget-object v3, v4, v3

    const/4 v4, 0x0

    :try_start_0
    new-instance v5, Ljava/net/URL;

    invoke-direct {v5, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    instance-of v4, v3, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v4, :cond_1

    sget-object v4, Loneid/c;->a:Ljavax/net/ssl/SSLSocketFactory;

    if-nez v4, :cond_0

    invoke-static {}, Lcom/transsion/athena/ehanat/athena;->a()Ljavax/net/ssl/SSLContext;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v4

    sput-object v4, Loneid/c;->a:Ljavax/net/ssl/SSLSocketFactory;

    :cond_0
    sget-object v4, Loneid/c;->a:Ljavax/net/ssl/SSLSocketFactory;

    if-eqz v4, :cond_1

    move-object v5, v3

    check-cast v5, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v5, v4}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    move-object v4, v3

    check-cast v4, Ljavax/net/ssl/HttpsURLConnection;

    sget-object v5, Lcom/transsion/athena/ehanat/athena;->a:Loneid/k$b;

    invoke-virtual {v4, v5}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    :cond_1
    const/16 v4, 0x2710

    invoke-virtual {v3, v4}, Ljava/net/URLConnection;->setReadTimeout(I)V

    invoke-virtual {v3, v4}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0xc8

    if-lt v4, v5, :cond_3

    const/16 v5, 0x190

    if-ge v4, v5, :cond_3

    new-instance v4, Loneid/i;

    invoke-virtual {v3}, Ljava/net/URLConnection;->getDate()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v6, 0x0

    invoke-direct {v4, v6, v5}, Loneid/i;-><init>(ILjava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_3

    :catch_0
    move-exception v4

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_4

    :catch_1
    move-exception v3

    move-object v7, v4

    move-object v4, v3

    move-object v3, v7

    :goto_1
    :try_start_2
    instance-of v5, v4, Ljava/net/UnknownHostException;

    if-eqz v5, :cond_2

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_2
    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    :goto_2
    invoke-static {v4}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v3, :cond_4

    :cond_3
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4
    new-instance v4, Loneid/i;

    const/4 v3, -0x1

    invoke-direct {v4, v3, v2}, Loneid/i;-><init>(ILjava/lang/Object;)V

    :goto_3
    iget v3, v4, Loneid/i;->a:I

    if-nez v3, :cond_5

    iget-object p0, v4, Loneid/i;->b:Ljava/lang/Object;

    iput-object p0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    goto :goto_5

    :cond_5
    iget v3, p0, Lcom/transsion/athena/hatnea/atnhae;->d:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/transsion/athena/hatnea/atnhae;->d:I

    goto/16 :goto_0

    :catchall_1
    move-exception p0

    move-object v4, v3

    :goto_4
    if-eqz v4, :cond_6

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_6
    throw p0

    :cond_7
    :goto_5
    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    return-void
.end method

.method public final c()Ljava/lang/String;
    .locals 0

    const-string p0, "Retrieve-Time"

    return-object p0
.end method
