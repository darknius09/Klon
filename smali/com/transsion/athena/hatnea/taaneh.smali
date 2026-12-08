.class public final Lcom/transsion/athena/hatnea/taaneh;
.super Lcom/transsion/athena/hatnea/anateh;
.source "SourceFile"


# instance fields
.field public final c:J

.field public final d:Ljava/io/File;

.field public final e:Lcom/transsion/athenacust/AthenaCust;


# direct methods
.method public constructor <init>(JLjava/io/File;Lcom/transsion/athenacust/AthenaCust;)V
    .locals 0

    invoke-direct {p0}, Lcom/transsion/athena/hatnea/anateh;-><init>()V

    iput-wide p1, p0, Lcom/transsion/athena/hatnea/taaneh;->c:J

    iput-object p3, p0, Lcom/transsion/athena/hatnea/taaneh;->d:Ljava/io/File;

    iput-object p4, p0, Lcom/transsion/athena/hatnea/taaneh;->e:Lcom/transsion/athenacust/AthenaCust;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 18

    move-object/from16 v0, p0

    iget-wide v1, v0, Lcom/transsion/athena/hatnea/taaneh;->c:J

    const-string v4, ""

    const/4 v5, 0x0

    iget-object v6, v0, Lcom/transsion/athena/hatnea/taaneh;->d:Ljava/io/File;

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "upload"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1

    :try_start_0
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_0

    goto :goto_0

    :cond_0
    new-instance v7, Lcom/transsion/athena/anateh/aethna;

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Lcom/transsion/athena/anateh/aethna;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Lcom/transsion/athena/anateh/aethna;->a()Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    :goto_0
    move-object v7, v4

    :goto_1
    const-string v8, "\n"

    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    array-length v8, v8

    goto :goto_2

    :cond_1
    move v8, v5

    const/4 v7, 0x0

    :goto_2
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_12

    if-lez v8, :cond_12

    invoke-virtual {v7}, Ljava/lang/String;->getBytes()[B

    move-result-object v7

    iget-object v0, v0, Lcom/transsion/athena/hatnea/taaneh;->e:Lcom/transsion/athenacust/AthenaCust;

    const-string v9, "requestByPost TidConfigBean "

    new-instance v10, Loneid/i;

    new-instance v11, Lcom/transsion/athena/hatnea/aatnhe;

    const-string v12, "sdk_error"

    invoke-direct {v11, v12}, Lcom/transsion/athena/hatnea/aatnhe;-><init>(Ljava/lang/String;)V

    const/4 v12, 0x2

    invoke-direct {v10, v12, v11}, Loneid/i;-><init>(ILjava/lang/Object;)V

    :try_start_1
    new-instance v14, Ljava/net/URL;

    iget-object v15, v0, Lcom/transsion/athenacust/AthenaCust;->b:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {v15, v3}, Loneid/a;->getDomain(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v15

    check-cast v15, Ljava/net/HttpURLConnection;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    instance-of v13, v15, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v13, :cond_3

    sget-object v13, Loneid/c;->a:Ljavax/net/ssl/SSLSocketFactory;

    if-nez v13, :cond_2

    invoke-static {}, Lcom/transsion/athena/ehanat/athena;->a()Ljavax/net/ssl/SSLContext;

    move-result-object v13

    if-eqz v13, :cond_2

    invoke-virtual {v13}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v13

    sput-object v13, Loneid/c;->a:Ljavax/net/ssl/SSLSocketFactory;

    :cond_2
    sget-object v13, Loneid/c;->a:Ljavax/net/ssl/SSLSocketFactory;

    if-eqz v13, :cond_3

    move-object v12, v15

    check-cast v12, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v12, v13}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    move-object v12, v15

    check-cast v12, Ljavax/net/ssl/HttpsURLConnection;

    sget-object v13, Lcom/transsion/athena/ehanat/athena;->a:Loneid/k$b;

    invoke-virtual {v12, v13}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    :cond_3
    const/16 v12, 0x4e20

    invoke-virtual {v15, v12}, Ljava/net/URLConnection;->setReadTimeout(I)V

    const/16 v12, 0x7530

    invoke-virtual {v15, v12}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    invoke-virtual {v15, v3}, Ljava/net/URLConnection;->setDoOutput(Z)V

    invoke-virtual {v15, v5}, Ljava/net/URLConnection;->setUseCaches(Z)V

    const-string v12, "POST"

    invoke-virtual {v15, v12}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    invoke-virtual {v15, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    iget-wide v12, v0, Lcom/transsion/athenacust/AthenaCust;->c:J

    const-wide/16 v16, 0x400

    mul-long v12, v12, v16

    array-length v5, v7
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 v17, v4

    int-to-long v3, v5

    cmp-long v3, v12, v3

    if-gtz v3, :cond_4

    const/4 v3, 0x1

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    :goto_3
    const-string v4, "1"

    const-string v5, "zip"

    const-string v12, "Accept-Encoding"

    if-eqz v3, :cond_5

    :try_start_3
    const-string v3, "gzip, deflate"

    invoke-virtual {v15, v12, v3}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v15, v5, v4}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v7}, Loneid/c;->b([B)[B

    move-result-object v7

    goto :goto_4

    :cond_5
    const-string v3, "text/example"

    invoke-virtual {v15, v12, v3}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "0"

    invoke-virtual {v15, v5, v3}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :goto_4
    const-string v3, "fixed"

    invoke-virtual {v15, v3, v4}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v3, "record-id"

    :try_start_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-object/from16 v5, v17

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v3, v4}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const-string v3, "count"

    :try_start_5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v3, v4}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "ver"

    const-string v4, "3.1.0.7"

    invoke-virtual {v15, v3, v4}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lcom/transsion/athena/aethna/athena;->b(J)Lcom/transsion/athena/config/data/model/TidConfigBean;

    move-result-object v3

    if-nez v3, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " is missing, maybe cancelled"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->a(Ljava/lang/String;)V

    const-string v0, "tid not found"

    goto :goto_6

    :cond_6
    iget-object v3, v3, Lcom/transsion/athena/config/data/model/TidConfigBean;->c:Lcom/transsion/athena/config/data/model/aatnhe;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v0, Lcom/transsion/athenacust/AthenaCust;->a:Ljava/lang/Object;

    check-cast v3, Landroid/util/Pair;

    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, [B

    if-nez v3, :cond_7

    const/4 v3, 0x0

    goto :goto_5

    :cond_7
    new-instance v4, Lathena/athena/athena/athena/aethna;

    invoke-direct {v4, v3}, Lathena/athena/athena/athena/aethna;-><init>([B)V

    move-object v3, v4

    :goto_5
    if-nez v3, :cond_8

    const-string v0, "encrypt error"

    goto :goto_6

    :cond_8
    invoke-virtual {v3, v7}, Lathena/athena/athena/athena/aethna;->b([B)[B

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v3, v4}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    if-nez v3, :cond_9

    const-string v0, "requestByPost buffer is null"

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    const-string v0, "base64 error"

    :goto_6
    iput-object v0, v11, Lcom/transsion/athena/hatnea/aatnhe;->d:Ljava/lang/String;

    goto/16 :goto_7

    :cond_9
    invoke-static {v3}, Loneid/c;->a([B)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    const-string v7, "md5"

    if-eqz v5, :cond_a

    :try_start_6
    const-string v4, "error"

    :cond_a
    invoke-virtual {v15, v7, v4}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    const-string v4, "encrypt-level"

    const/4 v5, 0x3

    :try_start_7
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v15, v4, v5}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    const-string v4, "encrypt-index"

    :try_start_8
    iget-object v0, v0, Lcom/transsion/athenacust/AthenaCust;->a:Ljava/lang/Object;

    check-cast v0, Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v5, 0x1

    add-int/2addr v0, v5

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v4, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " tid = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " count = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;)V

    invoke-virtual {v15}, Ljava/net/URLConnection;->connect()V

    new-instance v0, Ljava/io/DataOutputStream;

    invoke-virtual {v15}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v0, v3}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    const/16 v3, 0xc8

    const-string v4, "rc_"

    if-ne v0, v3, :cond_d

    :try_start_9
    invoke-virtual {v15}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Loneid/c;->a(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    const-string v5, "post tid: %s response: %s"

    const/4 v7, 0x2

    :try_start_a
    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/4 v10, 0x0

    aput-object v9, v7, v10

    const/4 v9, 0x1

    aput-object v0, v7, v9

    invoke-static {v3, v5, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "code"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_b

    new-instance v0, Lcom/transsion/athena/hatnea/aatnhe;

    invoke-direct {v0}, Lcom/transsion/athena/hatnea/aatnhe;-><init>()V

    new-instance v10, Loneid/i;

    const/4 v3, 0x0

    invoke-direct {v10, v3, v0}, Loneid/i;-><init>(ILjava/lang/Object;)V

    goto :goto_7

    :cond_b
    new-instance v10, Loneid/i;

    new-instance v3, Lcom/transsion/athena/hatnea/aatnhe;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Lcom/transsion/athena/hatnea/aatnhe;-><init>(Ljava/lang/String;)V

    const/4 v4, -0x1

    invoke-direct {v10, v4, v3}, Loneid/i;-><init>(ILjava/lang/Object;)V

    goto :goto_7

    :cond_c
    new-instance v10, Loneid/i;

    new-instance v0, Lcom/transsion/athena/hatnea/aatnhe;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/transsion/athena/hatnea/aatnhe;-><init>(Ljava/lang/String;)V

    const/4 v3, -0x1

    invoke-direct {v10, v3, v0}, Loneid/i;-><init>(ILjava/lang/Object;)V

    goto :goto_7

    :cond_d
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Loneid/c;->a(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    new-instance v10, Loneid/i;

    new-instance v3, Lcom/transsion/athena/hatnea/aatnhe;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Lcom/transsion/athena/hatnea/aatnhe;-><init>(Ljava/lang/String;)V

    const/4 v4, -0x1

    invoke-direct {v10, v4, v3}, Loneid/i;-><init>(ILjava/lang/Object;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    :goto_7
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_a

    :catchall_0
    move-exception v0

    goto :goto_c

    :catch_1
    move-exception v0

    move-object v3, v15

    goto :goto_8

    :catchall_1
    move-exception v0

    const/4 v3, 0x0

    goto :goto_b

    :catch_2
    move-exception v0

    const/4 v3, 0x0

    :goto_8
    :try_start_b
    instance-of v4, v0, Ljava/net/UnknownHostException;

    if-eqz v4, :cond_e

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    :cond_e
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    :goto_9
    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    if-eqz v3, :cond_f

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_f
    new-instance v10, Loneid/i;

    new-instance v0, Lcom/transsion/athena/hatnea/aatnhe;

    invoke-direct {v0}, Lcom/transsion/athena/hatnea/aatnhe;-><init>()V

    const/4 v3, -0x1

    invoke-direct {v10, v3, v0}, Loneid/i;-><init>(ILjava/lang/Object;)V

    :goto_a
    iget v0, v10, Loneid/i;->a:I

    if-eqz v0, :cond_10

    const-string v0, "PostEventFileTask requestByPost error"

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    return-void

    :cond_10
    if-eqz v6, :cond_12

    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-static {v0, v6}, Loneid/a;->b(Landroid/content/Context;Ljava/io/File;)Z

    move-result v0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v1, v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "PostEventFileTask lines : %d, deleteFile : %s"

    invoke-static {v1, v0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_d

    :catchall_2
    move-exception v0

    :goto_b
    move-object v15, v3

    :goto_c
    if-eqz v15, :cond_11

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_11
    throw v0

    :cond_12
    :goto_d
    return-void
.end method

.method public final c()Ljava/lang/String;
    .locals 0

    const-string p0, "Upload-File"

    return-object p0
.end method
