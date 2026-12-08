.class public final Lcom/transsion/athena/hatnea/atenha;
.super Lcom/transsion/athena/hatnea/anateh;
.source "SourceFile"


# instance fields
.field public final c:Lcom/transsion/athena/config/data/model/enatha;

.field public final d:Lcom/transsion/athena/anateh/aethna;


# direct methods
.method public constructor <init>(Landroid/os/Handler;Lcom/transsion/athena/config/data/model/enatha;Lcom/transsion/athena/anateh/aethna;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/transsion/athena/hatnea/anateh;-><init>(Landroid/os/Handler;)V

    iput-object p2, p0, Lcom/transsion/athena/hatnea/atenha;->c:Lcom/transsion/athena/config/data/model/enatha;

    iput-object p3, p0, Lcom/transsion/athena/hatnea/atenha;->d:Lcom/transsion/athena/anateh/aethna;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 17

    move-object/from16 v1, p0

    const-string v2, "url"

    const-string v3, "ver"

    const-string v4, ","

    sget-object v0, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x0

    invoke-static {v5}, Lcom/transsion/athena/config/data/model/ehanat;->a(Z)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Lcom/transsion/athena/config/data/model/ehanat;->g:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Lcom/transsion/athena/hatnea/atenha;->c:Lcom/transsion/athena/config/data/model/enatha;

    iget-wide v8, v7, Lcom/transsion/athena/config/data/model/enatha;->f:J

    new-instance v10, Loneid/i;

    const/4 v11, -0x1

    const/4 v12, 0x0

    invoke-direct {v10, v11, v12}, Loneid/i;-><init>(ILjava/lang/Object;)V

    :try_start_0
    const-string v0, "AES"

    invoke-static {v0}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object v0

    const/16 v14, 0x80

    invoke-virtual {v0, v14}, Ljavax/crypto/KeyGenerator;->init(I)V

    invoke-virtual {v0}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object v0

    invoke-interface {v0}, Ljava/security/Key;->getEncoded()[B

    move-result-object v0

    invoke-static {v0}, Loneid/c;->c([B)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Lathena/athena/athena/athena/aethna;

    invoke-virtual {v14}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-direct {v15, v0}, Lathena/athena/athena/athena/aethna;-><init>([B)V

    iget-object v0, v15, Lathena/athena/athena/athena/aethna;->b:Ljava/lang/Object;

    check-cast v0, Ljavax/crypto/Cipher;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-string v11, ""

    const-string v12, "UTF-8"

    if-eqz v0, :cond_0

    :try_start_1
    invoke-virtual {v11, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    invoke-virtual {v0, v5}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :goto_0
    const/4 v12, 0x0

    goto/16 :goto_f

    :cond_0
    :goto_1
    const/4 v0, 0x0

    :goto_2
    :try_start_3
    const-string v5, "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEArNrm4jErOdstd1P5L1X/\nCGSS6NKf4glPrFbTM97aE9ZKGUiMALIV8W7FClAgLZdtTZkL5XEQdbX4RB/C6edc\nnN2ifla6sVu23y78FMiL6smp9ayE7Y3gSEfB3md4nvEUpyRUu4wYLIf9nVR36okK\nGCerxYdLtDbJ69Rux4lgE5C9a6qLfV6BzjJYONk/vQhGQYT6qes+TFtXV0hvF8UM\nDG+0GfA3MiQue/Ny8uIPBykDPS1dcIADzVos2fXs/o2aFTrkdVjiX8irwYBze69K\nzFx18H12iZ9gG1VztMbHetvImBoXeCOwjTc5RnGIz+Hya96pxJLK2DcSlAaHEs1H\nOQIDAQAB"

    const/4 v13, 0x2

    invoke-static {v5, v13}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v5

    invoke-static {v12}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v12

    invoke-virtual {v14, v12}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v12

    new-instance v14, Ljava/security/spec/X509EncodedKeySpec;

    invoke-direct {v14, v5}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    const-string v5, "RSA"

    invoke-static {v5}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object v5

    const-string v14, "RSA/ECB/PKCS1Padding"

    invoke-static {v14}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v14

    const/4 v13, 0x1

    invoke-virtual {v14, v13, v5}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    invoke-virtual {v14, v12}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v5

    const/4 v12, 0x2

    invoke-static {v5, v12}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v5

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, v12}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/net/URL;

    const/4 v12, 0x1

    invoke-static {v6, v12}, Loneid/a;->getDomain(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v5, v13}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v12

    check-cast v12, Ljava/net/HttpURLConnection;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    instance-of v13, v12, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v13, :cond_2

    sget-object v13, Loneid/c;->a:Ljavax/net/ssl/SSLSocketFactory;

    if-nez v13, :cond_1

    invoke-static {}, Lcom/transsion/athena/ehanat/athena;->a()Ljavax/net/ssl/SSLContext;

    move-result-object v13

    if-eqz v13, :cond_1

    invoke-virtual {v13}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v13

    sput-object v13, Loneid/c;->a:Ljavax/net/ssl/SSLSocketFactory;

    :cond_1
    sget-object v13, Loneid/c;->a:Ljavax/net/ssl/SSLSocketFactory;

    if-eqz v13, :cond_2

    move-object v14, v12

    check-cast v14, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v14, v13}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    move-object v13, v12

    check-cast v13, Ljavax/net/ssl/HttpsURLConnection;

    sget-object v14, Lcom/transsion/athena/ehanat/athena;->a:Loneid/k$b;

    invoke-virtual {v13, v14}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    :cond_2
    const-string v13, "accept"

    const-string v14, "*/*"

    invoke-virtual {v12, v13, v14}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    const-string v13, "Content-Length"

    :try_start_5
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v14

    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v13, v14}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v13, "encrypt-level"

    const-string v14, "2"

    invoke-virtual {v12, v13, v14}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v3, v13}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v13, "vn"

    const-string v14, "1"

    invoke-virtual {v12, v13, v14}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v13, "POST"

    invoke-virtual {v12, v13}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v13, 0x4e20

    invoke-virtual {v12, v13}, Ljava/net/URLConnection;->setReadTimeout(I)V

    const/16 v13, 0x7530

    invoke-virtual {v12, v13}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    const/4 v13, 0x1

    invoke-virtual {v12, v13}, Ljava/net/URLConnection;->setDoInput(Z)V

    invoke-virtual {v12, v13}, Ljava/net/URLConnection;->setDoOutput(Z)V

    new-instance v13, Ljava/io/PrintWriter;

    invoke-virtual {v12}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v13, v0}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v13}, Ljava/io/PrintWriter;->flush()V

    invoke-virtual {v13}, Ljava/io/PrintWriter;->close()V

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v13
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :try_start_6
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "params"

    invoke-virtual {v0, v5, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "version"

    invoke-virtual {v0, v5, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v5, "code"

    invoke-virtual {v0, v5, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    const-string v5, "--> request config:%s"

    const/4 v8, 0x1

    :try_start_7
    new-array v9, v8, [Ljava/lang/Object;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x0

    aput-object v0, v9, v8

    invoke-static {v5, v9}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catch_1
    move-exception v0

    const-string v5, "print request config exception:%s"

    const/4 v8, 0x1

    :try_start_8
    new-array v9, v8, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x0

    aput-object v0, v9, v8

    invoke-static {v5, v9}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_3
    const/16 v0, 0xc8

    if-ne v13, v0, :cond_6

    invoke-virtual {v12}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Loneid/c;->a(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "{}"

    invoke-static {v5, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    new-instance v0, Loneid/i;

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-direct {v0, v5, v6}, Loneid/i;-><init>(ILjava/lang/Object;)V

    goto :goto_5

    :cond_3
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    new-instance v0, Loneid/i;

    const/4 v5, -0x1

    const/4 v6, 0x0

    invoke-direct {v0, v5, v6}, Loneid/i;-><init>(ILjava/lang/Object;)V

    goto :goto_5

    :cond_4
    const-string v5, "secret"

    invoke-virtual {v6, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5

    const/4 v5, 0x2

    invoke-static {v0, v5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-virtual {v15, v0}, Lathena/athena/athena/athena/aethna;->a([B)[B

    move-result-object v0

    new-instance v5, Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v0, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    goto :goto_4

    :cond_5
    const/4 v5, 0x2

    invoke-static {v0, v5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-virtual {v15, v0}, Lathena/athena/athena/athena/aethna;->a([B)[B

    move-result-object v0

    invoke-static {v0}, Loneid/c;->d([B)[B

    move-result-object v0

    new-instance v5, Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v0, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    :goto_4
    new-instance v0, Loneid/i;

    const/4 v6, 0x0

    invoke-direct {v0, v6, v5}, Loneid/i;-><init>(ILjava/lang/Object;)V

    :goto_5
    move-object v10, v0

    goto :goto_9

    :cond_6
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Loneid/c;->a(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    new-instance v5, Loneid/i;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v0}, Loneid/i;-><init>(ILjava/lang/Object;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    move-object v10, v5

    goto :goto_9

    :catch_2
    move-exception v0

    goto :goto_8

    :catchall_1
    move-exception v0

    const/4 v6, 0x0

    goto :goto_6

    :catch_3
    move-exception v0

    const/4 v6, 0x0

    goto :goto_7

    :catchall_2
    move-exception v0

    move-object v6, v12

    :goto_6
    move-object v12, v6

    goto/16 :goto_f

    :catch_4
    move-exception v0

    move-object v6, v12

    :goto_7
    move-object v12, v6

    :goto_8
    :try_start_9
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    if-eqz v12, :cond_7

    :goto_9
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_7
    iget v0, v10, Loneid/i;->a:I

    const/4 v5, -0x1

    if-ne v0, v5, :cond_8

    iget-object v5, v7, Lcom/transsion/athena/config/data/model/enatha;->l:Ljava/util/ArrayList;

    invoke-static {v5}, Loneid/c;->a(Ljava/util/Collection;)Z

    move-result v5

    if-eqz v5, :cond_8

    sget-object v5, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    :cond_8
    const-string v5, "<-- globalConfig:%s"

    if-eqz v0, :cond_a

    const/4 v6, 0x1

    if-eq v0, v6, :cond_9

    iget v0, v7, Lcom/transsion/athena/config/data/model/enatha;->h:I

    add-int/2addr v0, v6

    iput v0, v7, Lcom/transsion/athena/config/data/model/enatha;->h:I

    goto/16 :goto_e

    :cond_9
    const-string v0, "NOT_MODIFIED"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, v7, Lcom/transsion/athena/config/data/model/enatha;->a:J

    add-long/2addr v0, v2

    iput-wide v0, v7, Lcom/transsion/athena/config/data/model/enatha;->g:J

    const/4 v1, 0x0

    iput v1, v7, Lcom/transsion/athena/config/data/model/enatha;->h:I

    goto/16 :goto_e

    :cond_a
    iget-object v0, v10, Loneid/i;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v5

    iget-object v5, v5, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v6, "dlt"

    const-string v8, "tz"

    const-string v9, "delays"

    const-string v10, "p"

    const-string v11, "networks"

    :try_start_a
    iget-object v5, v5, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast v5, Lathena/athena/athena/athena/athena;

    iget-object v5, v5, Lathena/athena/athena/athena/athena;->b:Ljava/lang/Object;

    check-cast v5, Lcom/transsion/athena/config/data/model/enatha;

    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "cv"

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v13

    const-wide/16 v15, 0x3c

    mul-long/2addr v13, v15

    mul-long/2addr v13, v15

    const-wide/16 v15, 0x3e8

    mul-long/2addr v13, v15

    iput-wide v13, v5, Lcom/transsion/athena/config/data/model/enatha;->a:J

    const-string v0, "threshold"

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v13

    const-wide/16 v15, 0x0

    cmp-long v0, v13, v15

    if-gtz v0, :cond_b

    goto :goto_a

    :cond_b
    iput-wide v13, v5, Lcom/transsion/athena/config/data/model/enatha;->b:J

    :goto_a
    const-string v0, "once"

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v13, 0x1

    if-ne v0, v13, :cond_c

    const/4 v0, 0x1

    goto :goto_b

    :cond_c
    const/4 v0, 0x0

    :goto_b
    iput-boolean v0, v5, Lcom/transsion/athena/config/data/model/enatha;->c:Z

    invoke-virtual {v12, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {v12, v11}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v5, Lcom/transsion/athena/config/data/model/enatha;->d:Ljava/lang/String;

    const-string v2, "tids"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v5, Lcom/transsion/athena/config/data/model/enatha;->e:Lorg/json/JSONObject;

    :cond_d
    invoke-virtual {v12, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {v12, v10}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/transsion/athena/config/data/model/enatha;->a(Lorg/json/JSONArray;)V

    :cond_e
    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, v5, Lcom/transsion/athena/config/data/model/enatha;->f:J

    :cond_f
    invoke-virtual {v12, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {v12, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v3, v0, v2

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    new-instance v3, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {v3, v2, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v3, v5, Lcom/transsion/athena/config/data/model/enatha;->m:Landroid/util/Pair;

    :cond_10
    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v5, Lcom/transsion/athena/config/data/model/enatha;->n:Ljava/lang/String;

    :cond_11
    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, v5, Lcom/transsion/athena/config/data/model/enatha;->p:I

    :cond_12
    const-string v0, "geo"

    const/4 v2, 0x6

    invoke-virtual {v12, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_14

    const/16 v3, 0xc

    if-lt v0, v3, :cond_13

    goto :goto_c

    :cond_13
    move v2, v0

    :cond_14
    :goto_c
    iput v2, v5, Lcom/transsion/athena/config/data/model/enatha;->o:I
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_5

    goto :goto_d

    :catch_5
    move-exception v0

    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    const-string v2, "updateGlobalConfig"

    invoke-static {v2, v0}, Lcom/transsion/ga/anateh;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    :goto_d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, v7, Lcom/transsion/athena/config/data/model/enatha;->a:J

    add-long/2addr v2, v4

    iput-wide v2, v7, Lcom/transsion/athena/config/data/model/enatha;->g:J

    const/4 v2, 0x0

    iput v2, v7, Lcom/transsion/athena/config/data/model/enatha;->h:I

    new-instance v0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    const/4 v2, 0x4

    invoke-direct {v0, v2, v1}, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    iget-object v1, v1, Lcom/transsion/athena/hatnea/anateh;->a:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z

    :goto_e
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object v0

    iget-object v0, v0, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    iget-object v1, v0, Lcom/transsion/athena/aethna/anehat/athena;->b:Ljava/lang/Object;

    check-cast v1, Lcom/transsion/athena/aethna/anehat/aethna/athena;

    if-eqz v1, :cond_15

    iget-object v0, v0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast v0, Lathena/athena/athena/athena/athena;

    invoke-virtual {v0}, Lathena/athena/athena/athena/athena;->e()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/transsion/athena/aethna/anehat/aethna/athena;->b(Ljava/lang/String;)V

    :cond_15
    return-void

    :catchall_3
    move-exception v0

    :goto_f
    if-eqz v12, :cond_16

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_16
    throw v0
.end method

.method public final c()Ljava/lang/String;
    .locals 0

    const-string p0, "Retrieve-Global-Config"

    return-object p0
.end method
