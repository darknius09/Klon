.class public final Lcom/transsion/athena/hatnea/athaen;
.super Lcom/transsion/athena/hatnea/anateh;
.source "SourceFile"


# instance fields
.field public final c:Lcom/transsion/athena/config/data/model/athena;

.field public d:J

.field public final e:I

.field public final f:Lcom/transsion/athena/anateh/aethna;


# direct methods
.method public constructor <init>(Lcom/transsion/athena/config/data/model/athena;JLcom/transsion/athena/anateh/aethna;)V
    .locals 5

    invoke-direct {p0}, Lcom/transsion/athena/hatnea/anateh;-><init>()V

    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    :try_start_0
    invoke-static {v0}, Loneid/a;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Loneid/a;->i(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Loneid/a;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Loneid/a;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v2, :cond_0

    const-string v2, ""

    :cond_0
    :try_start_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    iput v0, p0, Lcom/transsion/athena/hatnea/athaen;->e:I

    iget-wide v1, p1, Lcom/transsion/athena/config/data/model/athena;->d:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    iget v1, p1, Lcom/transsion/athena/config/data/model/athena;->e:I

    if-eq v0, v1, :cond_1

    const-string v0, "dimensionChanged, so set appConfig version to 0"

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;)V

    iput-wide v3, p1, Lcom/transsion/athena/config/data/model/athena;->d:J

    :cond_1
    iput-object p1, p0, Lcom/transsion/athena/hatnea/athaen;->c:Lcom/transsion/athena/config/data/model/athena;

    iput-wide p2, p0, Lcom/transsion/athena/hatnea/athaen;->d:J

    iput-object p4, p0, Lcom/transsion/athena/hatnea/athaen;->f:Lcom/transsion/athena/anateh/aethna;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 32

    move-object/from16 v1, p0

    const-string v2, "url"

    const-string v3, "ver"

    iget-object v4, v1, Lcom/transsion/athena/hatnea/athaen;->c:Lcom/transsion/athena/config/data/model/athena;

    const-string v5, ""

    :try_start_0
    sget-object v0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-static {v0}, Loneid/c;->a(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, "sname"

    :try_start_1
    iget v7, v4, Lcom/transsion/athena/config/data/model/athena;->a:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v6, "sdkver"

    :try_start_2
    iget v7, v4, Lcom/transsion/athena/config/data/model/athena;->a:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    sget-object v9, Lcom/transsion/athena/config/data/model/ehanat;->Q:Landroid/util/ArrayMap;

    invoke-virtual {v9, v8}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v9, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v7, v5

    :goto_0
    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    move-object v0, v5

    :goto_1
    iget-object v6, v4, Lcom/transsion/athena/config/data/model/athena;->k:Ljava/lang/String;

    if-nez v6, :cond_1

    move-object v6, v5

    :cond_1
    sget-object v7, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    const/4 v8, 0x0

    if-nez v7, :cond_2

    invoke-static {v6}, Landroidx/constraintlayout/core/ArrayRow$$ExternalSyntheticOutline0;->m(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    goto :goto_2

    :cond_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v8}, Lcom/transsion/athena/config/data/model/ehanat;->a(Z)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2
    sget-object v7, Lcom/transsion/athena/config/data/model/ehanat;->f:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-wide v7, v4, Lcom/transsion/athena/config/data/model/athena;->d:J

    iget v9, v4, Lcom/transsion/athena/config/data/model/athena;->a:I

    new-instance v10, Loneid/i;

    const/4 v11, -0x1

    const/4 v12, 0x0

    invoke-direct {v10, v11, v12}, Loneid/i;-><init>(ILjava/lang/Object;)V

    const/4 v11, 0x1

    :try_start_3
    new-instance v13, Ljava/net/URL;

    invoke-static {v6, v11}, Loneid/a;->getDomain(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v13, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v6

    check-cast v6, Ljava/net/HttpURLConnection;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    instance-of v11, v6, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v11, :cond_4

    sget-object v11, Loneid/c;->a:Ljavax/net/ssl/SSLSocketFactory;

    if-nez v11, :cond_3

    invoke-static {}, Lcom/transsion/athena/ehanat/athena;->a()Ljavax/net/ssl/SSLContext;

    move-result-object v11

    if-eqz v11, :cond_3

    invoke-virtual {v11}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v11

    sput-object v11, Loneid/c;->a:Ljavax/net/ssl/SSLSocketFactory;

    :cond_3
    sget-object v11, Loneid/c;->a:Ljavax/net/ssl/SSLSocketFactory;

    if-eqz v11, :cond_4

    move-object v12, v6

    check-cast v12, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v12, v11}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    move-object v11, v6

    check-cast v11, Ljavax/net/ssl/HttpsURLConnection;

    sget-object v12, Lcom/transsion/athena/ehanat/athena;->a:Loneid/k$b;

    invoke-virtual {v11, v12}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    :cond_4
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v11

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v12

    invoke-virtual {v12}, Lcom/transsion/athena/aethna/athena;->i()Landroid/util/Pair;

    move-result-object v12

    iget-object v14, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v14, [B

    if-nez v14, :cond_5

    const/4 v14, 0x0

    goto :goto_3

    :cond_5
    new-instance v15, Lathena/athena/athena/athena/aethna;

    invoke-direct {v15, v14}, Lathena/athena/athena/athena/aethna;-><init>([B)V

    move-object v14, v15

    :goto_3
    if-nez v14, :cond_6

    if-eqz v6, :cond_a

    goto/16 :goto_6

    :cond_6
    invoke-virtual {v14, v11}, Lathena/athena/athena/athena/aethna;->b([B)[B

    move-result-object v11

    const/4 v14, 0x2

    invoke-static {v11, v14}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->getBytes()[B

    move-result-object v11
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const-string v15, "index"

    :try_start_5
    iget-object v12, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    add-int/lit8 v12, v12, 0x1

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v15, v12}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v12, "accept"

    const-string v15, "*/*"

    invoke-virtual {v6, v12, v15}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    const-string v12, "Content-Length"

    :try_start_6
    array-length v15, v11

    invoke-static {v15}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v6, v12, v15}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v3, v12}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v12, "vn"

    const-string v15, "1"

    invoke-virtual {v6, v12, v15}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    const-string v12, "app"

    :try_start_7
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v12, v9}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    const-string v9, "model"

    :try_start_8
    sget-object v12, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v6, v9, v12}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v9, "POST"

    invoke-virtual {v6, v9}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v9, 0x4e20

    invoke-virtual {v6, v9}, Ljava/net/URLConnection;->setReadTimeout(I)V

    const/16 v9, 0x7530

    invoke-virtual {v6, v9}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    const/4 v9, 0x1

    invoke-virtual {v6, v9}, Ljava/net/URLConnection;->setDoInput(Z)V

    invoke-virtual {v6, v9}, Ljava/net/URLConnection;->setDoOutput(Z)V

    new-instance v9, Ljava/io/DataOutputStream;

    invoke-virtual {v6}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v12

    invoke-direct {v9, v12}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v9, v11}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v9}, Ljava/io/DataOutputStream;->flush()V

    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v9
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :try_start_9
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v11, v2, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v12, "params"

    invoke-virtual {v11, v12, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "version"

    invoke-virtual {v11, v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "code"

    invoke-virtual {v11, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    const-string v0, "--> request config:%s"

    const/4 v7, 0x1

    :try_start_a
    new-array v7, v7, [Ljava/lang/Object;

    invoke-virtual {v11}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v11, 0x0

    aput-object v8, v7, v11

    invoke-static {v0, v7}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto :goto_4

    :catch_1
    move-exception v0

    const-string v7, "print request config exception:%s"

    const/4 v8, 0x1

    :try_start_b
    new-array v8, v8, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v11, 0x0

    aput-object v0, v8, v11

    invoke-static {v7, v8}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_4
    const/16 v0, 0xc8

    if-ne v9, v0, :cond_9

    invoke-virtual {v6}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Loneid/c;->a(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    const-string v7, "{}"

    invoke-static {v7, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_7

    new-instance v0, Loneid/i;

    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-direct {v0, v8, v7}, Loneid/i;-><init>(ILjava/lang/Object;)V

    :goto_5
    move-object v10, v0

    goto :goto_6

    :cond_7
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_8

    new-instance v0, Loneid/i;

    const/4 v7, -0x1

    const/4 v8, 0x0

    invoke-direct {v0, v7, v8}, Loneid/i;-><init>(ILjava/lang/Object;)V

    goto :goto_5

    :cond_8
    invoke-static {v0, v14}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-static {v0}, Loneid/c;->d([B)[B

    move-result-object v0

    new-instance v7, Ljava/lang/String;

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v0, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v0, Loneid/i;

    const/4 v8, 0x0

    invoke-direct {v0, v8, v7}, Loneid/i;-><init>(ILjava/lang/Object;)V

    goto :goto_5

    :cond_9
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Loneid/c;->a(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    new-instance v7, Loneid/i;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v0}, Loneid/i;-><init>(ILjava/lang/Object;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_2
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    move-object v10, v7

    :goto_6
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_8

    :catchall_0
    move-exception v0

    goto/16 :goto_15

    :catch_2
    move-exception v0

    move-object v12, v6

    goto :goto_7

    :catchall_1
    move-exception v0

    goto/16 :goto_14

    :catch_3
    move-exception v0

    :goto_7
    :try_start_c
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    if-eqz v12, :cond_a

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_a
    :goto_8
    iget v6, v1, Lcom/transsion/athena/hatnea/athaen;->e:I

    const-string v0, "<-- appIdConfig:%s"

    iget v7, v10, Loneid/i;->a:I

    if-eqz v7, :cond_c

    const/4 v2, 0x1

    if-eq v7, v2, :cond_b

    iget v0, v4, Lcom/transsion/athena/config/data/model/athena;->c:I

    add-int/2addr v0, v2

    iput v0, v4, Lcom/transsion/athena/config/data/model/athena;->c:I

    goto :goto_9

    :cond_b
    const-string v2, "NOT_MODIFIED"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    iput v6, v4, Lcom/transsion/athena/config/data/model/athena;->e:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v5, v1, Lcom/transsion/athena/hatnea/athaen;->d:J

    add-long/2addr v2, v5

    invoke-virtual {v4, v2, v3}, Lcom/transsion/athena/config/data/model/athena;->b(J)V

    :goto_9
    const/4 v0, 0x0

    move-object v2, v1

    move-object v9, v4

    goto/16 :goto_13

    :cond_c
    iget-object v7, v10, Loneid/i;->b:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v0

    const-string v8, "cfg"

    iget-object v0, v0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v9, "table"

    const-string v10, "data"

    const-string v11, "url_config"

    const-string v12, "offline"

    const-string v13, "interval"

    const-string v14, "gpct"

    const-string v15, "upct"

    const-string v1, "pr"

    move/from16 v16, v6

    const-string v6, "stats"

    move-object/from16 v17, v0

    const-string v0, "frq"

    move-object/from16 v18, v5

    const-string v5, "ur"

    move-object/from16 v19, v9

    const-string v9, "iw"

    move-object/from16 v20, v14

    const-string v14, "s"

    move-object/from16 v21, v15

    const-string v15, "num"

    move-object/from16 v22, v1

    const-string v1, "gmax"

    move-object/from16 v23, v6

    const-string v6, "gmin"

    move-object/from16 v24, v0

    const-string v0, "cv"

    move-object/from16 v25, v5

    :try_start_d
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_d

    move-object v7, v14

    move-object/from16 v26, v15

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v14

    iput-wide v14, v4, Lcom/transsion/athena/config/data/model/athena;->d:J

    goto :goto_a

    :cond_d
    move-object v7, v14

    move-object/from16 v26, v15

    :goto_a
    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lcom/transsion/athena/config/data/model/athena;->h:Ljava/lang/String;

    :cond_e
    invoke-virtual {v5, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-virtual {v5, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v4, Lcom/transsion/athena/config/data/model/athena;->i:I

    :cond_f
    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v4, Lcom/transsion/athena/config/data/model/athena;->j:I

    :cond_10
    invoke-virtual {v5, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-virtual {v5, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lcom/transsion/athena/config/data/model/athena;->k:Ljava/lang/String;

    :cond_11
    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_5

    iget-object v3, v4, Lcom/transsion/athena/config/data/model/athena;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v2, :cond_21

    :try_start_e
    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-lez v10, :cond_21

    const/4 v10, 0x0

    invoke-virtual {v2, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    invoke-virtual {v10, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    const/4 v11, 0x0

    :goto_b
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v11, v12, :cond_21

    invoke-virtual {v2, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    invoke-virtual {v2, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    const-string v14, "tids"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13

    const/4 v14, 0x0

    :goto_c
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v14, v15, :cond_20

    move-object v15, v8

    move-object/from16 v27, v9

    invoke-virtual {v13, v14}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v8

    invoke-virtual {v4, v8, v9}, Lcom/transsion/athena/config/data/model/athena;->a(J)Lcom/transsion/athena/config/data/model/TidConfigBean;

    move-result-object v28

    if-nez v28, :cond_12

    move-object/from16 v29, v2

    new-instance v2, Lcom/transsion/athena/config/data/model/TidConfigBean;

    invoke-direct {v2}, Lcom/transsion/athena/config/data/model/TidConfigBean;-><init>()V

    iput-wide v8, v2, Lcom/transsion/athena/config/data/model/TidConfigBean;->a:J

    invoke-virtual {v3, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_12
    move-object/from16 v29, v2

    move-object/from16 v2, v28

    :goto_d
    const/4 v8, 0x0

    invoke-virtual {v10, v0, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_13

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    :cond_13
    iget-object v2, v2, Lcom/transsion/athena/config/data/model/TidConfigBean;->c:Lcom/transsion/athena/config/data/model/aatnhe;
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_5

    move-object/from16 v28, v3

    move-object v9, v4

    int-to-long v3, v8

    const-wide/32 v30, 0xea60

    if-lez v8, :cond_14

    mul-long v3, v3, v30

    :cond_14
    :try_start_f
    iput-wide v3, v2, Lcom/transsion/athena/config/data/model/aatnhe;->d:J

    const/4 v3, 0x0

    invoke-virtual {v10, v6, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_15

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    :cond_15
    iput v3, v2, Lcom/transsion/athena/config/data/model/aatnhe;->f:I

    const/16 v3, 0x64

    invoke-virtual {v10, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_16

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    :cond_16
    iput v3, v2, Lcom/transsion/athena/config/data/model/aatnhe;->g:I

    const/4 v3, 0x0

    move-object/from16 v4, v26

    invoke-virtual {v10, v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_17

    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    :cond_17
    iput v3, v2, Lcom/transsion/athena/config/data/model/aatnhe;->j:I

    const/16 v3, 0xa

    invoke-virtual {v10, v7, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v12, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_18

    invoke-virtual {v12, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    :cond_18
    move-object/from16 v26, v0

    move-object v8, v1

    int-to-long v0, v3

    mul-long v0, v0, v30

    iput-wide v0, v2, Lcom/transsion/athena/config/data/model/aatnhe;->l:J

    const/4 v0, 0x0

    move-object/from16 v1, v27

    invoke-virtual {v10, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_19

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    :cond_19
    iput v0, v2, Lcom/transsion/athena/config/data/model/aatnhe;->e:I

    const/16 v0, 0x64

    move-object/from16 v3, v25

    invoke-virtual {v10, v3, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v25

    if-eqz v25, :cond_1a

    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    :cond_1a
    iput v0, v2, Lcom/transsion/athena/config/data/model/aatnhe;->b:I

    const/4 v0, 0x0

    move-object/from16 v27, v1

    move-object/from16 v1, v24

    invoke-virtual {v10, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v24

    if-eqz v24, :cond_1b

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    :cond_1b
    mul-int/lit8 v0, v0, 0x3c

    move-object/from16 v24, v1

    int-to-long v0, v0

    const-wide/16 v30, 0x3e8

    mul-long v0, v0, v30

    iput-wide v0, v2, Lcom/transsion/athena/config/data/model/aatnhe;->m:J

    const/4 v0, 0x0

    move-object/from16 v1, v23

    invoke-virtual {v10, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v23

    if-eqz v23, :cond_1c

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    :cond_1c
    iput v0, v2, Lcom/transsion/athena/config/data/model/aatnhe;->a:I

    const/4 v0, 0x0

    move-object/from16 v23, v1

    move-object/from16 v1, v22

    invoke-virtual {v10, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v22

    if-eqz v22, :cond_1d

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    :cond_1d
    iput v0, v2, Lcom/transsion/athena/config/data/model/aatnhe;->n:I

    const/4 v0, 0x1

    move-object/from16 v22, v1

    move-object/from16 v1, v21

    invoke-virtual {v10, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v21

    if-eqz v21, :cond_1e

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    :cond_1e
    iput v0, v2, Lcom/transsion/athena/config/data/model/aatnhe;->c:I

    const/4 v0, 0x1

    move-object/from16 v21, v1

    move-object/from16 v1, v20

    invoke-virtual {v10, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v20

    if-eqz v20, :cond_1f

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    :cond_1f
    iput v0, v2, Lcom/transsion/athena/config/data/model/aatnhe;->h:I

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v20, v1

    move-object/from16 v25, v3

    move-object v1, v8

    move-object v8, v15

    move-object/from16 v0, v26

    move-object/from16 v3, v28

    move-object/from16 v2, v29

    move-object/from16 v26, v4

    move-object v4, v9

    move-object/from16 v9, v27

    goto/16 :goto_c

    :cond_20
    move-object/from16 v29, v2

    move-object/from16 v28, v3

    move-object v15, v8

    move-object/from16 v27, v9

    move-object/from16 v3, v25

    move-object v8, v1

    move-object v9, v4

    move-object/from16 v1, v20

    move-object/from16 v4, v26

    move-object/from16 v26, v0

    add-int/lit8 v11, v11, 0x1

    move-object v1, v8

    move-object v8, v15

    move-object/from16 v3, v28

    move-object/from16 v26, v4

    move-object v4, v9

    move-object/from16 v9, v27

    goto/16 :goto_b

    :cond_21
    move-object/from16 v28, v3

    move-object v9, v4

    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual/range {v28 .. v28}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/transsion/athena/config/data/model/TidConfigBean;

    iget-wide v3, v2, Lcom/transsion/athena/config/data/model/TidConfigBean;->a:J

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v4, v18

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_22

    iput-object v3, v2, Lcom/transsion/athena/config/data/model/TidConfigBean;->b:Ljava/lang/String;

    :cond_22
    move-object/from16 v18, v4

    goto :goto_e

    :cond_23
    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast v0, Lathena/athena/athena/athena/athena;

    sget v1, Lcom/transsion/athena/data/athena;->a:I

    invoke-virtual {v0, v1}, Lathena/athena/athena/athena/athena;->a(I)Lcom/transsion/athena/config/data/model/athena;

    move-result-object v0

    if-nez v0, :cond_24

    goto :goto_11

    :cond_24
    iget-object v0, v0, Lcom/transsion/athena/config/data/model/athena;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Loneid/c;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_25

    const-wide/16 v0, 0x0

    goto :goto_f

    :cond_25
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/athena/config/data/model/TidConfigBean;

    iget-object v0, v0, Lcom/transsion/athena/config/data/model/TidConfigBean;->c:Lcom/transsion/athena/config/data/model/aatnhe;

    iget-wide v0, v0, Lcom/transsion/athena/config/data/model/aatnhe;->l:J

    :goto_f
    const-wide/16 v2, 0x7530

    cmp-long v4, v0, v2

    if-gez v4, :cond_26

    move-wide v0, v2

    :cond_26
    sput-wide v0, Lcom/transsion/athena/config/data/model/ehanat;->r:J
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_4

    goto :goto_11

    :catch_4
    move-exception v0

    goto :goto_10

    :catch_5
    move-exception v0

    move-object v9, v4

    :goto_10
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    const-string v1, "updateAppConfig"

    invoke-static {v1, v0}, Lcom/transsion/ga/anateh;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    :goto_11
    move/from16 v1, v16

    iput v1, v9, Lcom/transsion/athena/config/data/model/athena;->e:I

    iget v0, v9, Lcom/transsion/athena/config/data/model/athena;->i:I

    if-lez v0, :cond_27

    int-to-long v0, v0

    const-wide/32 v2, 0x36ee80

    mul-long/2addr v0, v2

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/transsion/athena/hatnea/athaen;->d:J

    goto :goto_12

    :cond_27
    move-object/from16 v2, p0

    :goto_12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v3, v2, Lcom/transsion/athena/hatnea/athaen;->d:J

    add-long/2addr v0, v3

    invoke-virtual {v9, v0, v1}, Lcom/transsion/athena/config/data/model/athena;->b(J)V

    const/4 v0, 0x1

    :goto_13
    iget-object v1, v2, Lcom/transsion/athena/hatnea/athaen;->f:Lcom/transsion/athena/anateh/aethna;

    if-eqz v1, :cond_28

    iget v2, v9, Lcom/transsion/athena/config/data/model/athena;->a:I

    invoke-virtual {v1, v2, v0}, Lcom/transsion/athena/anateh/aethna;->a(IZ)V

    :cond_28
    return-void

    :goto_14
    move-object v6, v12

    :goto_15
    if-eqz v6, :cond_29

    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_29
    throw v0
.end method

.method public final c()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Retrieve-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/athena/hatnea/athaen;->c:Lcom/transsion/athena/config/data/model/athena;

    iget p0, p0, Lcom/transsion/athena/config/data/model/athena;->a:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "-Config"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
