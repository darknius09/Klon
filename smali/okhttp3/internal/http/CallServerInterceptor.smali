.class public final Lokhttp3/internal/http/CallServerInterceptor;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lokhttp3/Interceptor;


# instance fields
.field public final forWebSocket:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lokhttp3/internal/http/CallServerInterceptor;->forWebSocket:Z

    return-void
.end method


# virtual methods
.method public final intercept(Lokhttp3/internal/http/RealInterceptorChain;)Lokhttp3/Response;
    .locals 18

    move-object/from16 v0, p1

    const-string v1, "Connection"

    const-string v2, "close"

    const-string v3, "call"

    const-string v4, "HTTP "

    iget-object v5, v0, Lokhttp3/internal/http/RealInterceptorChain;->exchange:Lokhttp3/internal/connection/Exchange;

    invoke-static {v5}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    iget-object v6, v5, Lokhttp3/internal/connection/Exchange;->codec:Lokhttp3/internal/http/ExchangeCodec;

    iget-object v7, v5, Lokhttp3/internal/connection/Exchange;->connection:Lokhttp3/internal/connection/RealConnection;

    iget-object v8, v5, Lokhttp3/internal/connection/Exchange;->eventListener:Lokhttp3/Cookie$Companion;

    iget-object v9, v5, Lokhttp3/internal/connection/Exchange;->call:Lokhttp3/internal/connection/RealCall;

    iget-object v10, v0, Lokhttp3/internal/http/RealInterceptorChain;->request:Lokhttp3/Request;

    iget-object v0, v10, Lokhttp3/Request;->body:Ljava/lang/Object;

    check-cast v0, Loneid/c;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    const/4 v15, 0x1

    :try_start_0
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9, v3}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v6, v10}, Lokhttp3/internal/http/ExchangeCodec;->writeRequestHeaders(Lokhttp3/Request;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_b

    :try_start_1
    iget-object v13, v10, Lokhttp3/Request;->method:Ljava/io/Serializable;

    check-cast v13, Ljava/lang/String;

    invoke-static {v13}, Loneid/a;->permitsRequestBody(Ljava/lang/String;)Z

    move-result v13
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_a

    if-eqz v13, :cond_4

    if-eqz v0, :cond_4

    :try_start_2
    const-string v0, "100-continue"

    const-string v13, "Expect"

    iget-object v14, v10, Lokhttp3/Request;->headers:Ljava/lang/Object;

    check-cast v14, Lokhttp3/Headers;

    invoke-virtual {v14, v13}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v0, v13}, Lkotlin/text/StringsKt__StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_6

    if-eqz v0, :cond_0

    :try_start_3
    invoke-interface {v6}, Lokhttp3/internal/http/ExchangeCodec;->flushRequest()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    :try_start_4
    invoke-virtual {v5, v15}, Lokhttp3/internal/connection/Exchange;->readResponseHeaders(Z)Lokhttp3/Response$Builder;

    move-result-object v13
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    :try_start_5
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9, v3}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    const/4 v14, 0x0

    goto :goto_2

    :catch_0
    move-exception v0

    move-object v14, v1

    move-object/from16 v16, v13

    move/from16 v17, v15

    :goto_0
    const/4 v13, 0x0

    goto/16 :goto_7

    :catch_1
    move-exception v0

    goto :goto_1

    :catch_2
    move-exception v0

    move-object v13, v0

    :try_start_6
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9, v3}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v13}, Lokhttp3/internal/connection/Exchange;->trackFailure(Ljava/io/IOException;)V

    throw v13
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1

    :goto_1
    move-object v14, v1

    move/from16 v17, v15

    const/4 v13, 0x0

    const/16 v16, 0x0

    goto/16 :goto_7

    :cond_0
    move v14, v15

    const/4 v13, 0x0

    :goto_2
    move-object/from16 v16, v13

    move/from16 v17, v14

    if-eqz v13, :cond_3

    const/4 v13, 0x0

    const/4 v14, 0x0

    :try_start_7
    invoke-virtual {v9, v5, v15, v14, v13}, Lokhttp3/internal/connection/RealCall;->messageDone$okhttp(Lokhttp3/internal/connection/Exchange;ZZLjava/io/IOException;)Ljava/io/IOException;

    iget-object v0, v7, Lokhttp3/internal/connection/RealConnection;->http2Connection:Lokhttp3/internal/http2/Http2Connection;

    if-eqz v0, :cond_1

    move v0, v15

    goto :goto_3

    :cond_1
    const/4 v0, 0x0

    :goto_3
    if-nez v0, :cond_2

    invoke-interface {v6}, Lokhttp3/internal/http/ExchangeCodec;->getConnection()Lokhttp3/internal/connection/RealConnection;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/internal/connection/RealConnection;->noNewExchanges$okhttp()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    :cond_2
    move-object v14, v1

    const/4 v13, 0x0

    goto :goto_5

    :catch_3
    move-exception v0

    move-object v14, v1

    goto :goto_0

    :cond_3
    const/4 v13, 0x0

    :try_start_8
    iput-boolean v13, v5, Lokhttp3/internal/connection/Exchange;->isDuplex:Z

    iget-object v0, v10, Lokhttp3/Request;->body:Ljava/lang/Object;

    check-cast v0, Loneid/c;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_5

    move-object v14, v1

    int-to-long v0, v13

    :try_start_9
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9, v3}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v6, v10, v0, v1}, Lokhttp3/internal/http/ExchangeCodec;->createRequestBody(Lokhttp3/Request;J)Lokio/Sink;

    move-result-object v13

    new-instance v15, Lokhttp3/internal/connection/Exchange$RequestBodySink;

    invoke-direct {v15, v5, v13, v0, v1}, Lokhttp3/internal/connection/Exchange$RequestBodySink;-><init>(Lokhttp3/internal/connection/Exchange;Lokio/Sink;J)V

    new-instance v0, Lokio/RealBufferedSink;

    invoke-direct {v0, v15}, Lokio/RealBufferedSink;-><init>(Lokio/Sink;)V

    const/4 v1, 0x0

    const/4 v13, 0x0

    invoke-virtual {v0, v1, v13, v13}, Lokio/RealBufferedSink;->write([BII)Lokio/BufferedSink;

    throw v1
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_4

    :catch_4
    move-exception v0

    goto :goto_4

    :catch_5
    move-exception v0

    move-object v14, v1

    :goto_4
    const/4 v13, 0x0

    const/4 v15, 0x1

    goto :goto_7

    :catch_6
    move-exception v0

    move-object v14, v1

    const/4 v13, 0x0

    const/4 v15, 0x1

    goto :goto_6

    :cond_4
    move-object v14, v1

    const/4 v1, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x1

    :try_start_a
    invoke-virtual {v9, v5, v15, v1, v13}, Lokhttp3/internal/connection/RealCall;->messageDone$okhttp(Lokhttp3/internal/connection/Exchange;ZZLjava/io/IOException;)Ljava/io/IOException;
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_9

    move-object/from16 v16, v13

    move/from16 v17, v15

    :goto_5
    :try_start_b
    invoke-interface {v6}, Lokhttp3/internal/http/ExchangeCodec;->finishRequest()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_7

    move-object v1, v13

    goto :goto_8

    :catch_7
    move-exception v0

    move-object v1, v0

    :try_start_c
    invoke-virtual {v5, v1}, Lokhttp3/internal/connection/Exchange;->trackFailure(Ljava/io/IOException;)V

    throw v1
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_8

    :catch_8
    move-exception v0

    goto :goto_7

    :catch_9
    move-exception v0

    goto :goto_6

    :catch_a
    move-exception v0

    move-object v14, v1

    const/4 v13, 0x0

    goto :goto_6

    :catch_b
    move-exception v0

    move-object v14, v1

    const/4 v13, 0x0

    :try_start_d
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9, v3}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Lokhttp3/internal/connection/Exchange;->trackFailure(Ljava/io/IOException;)V

    throw v0
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_9

    :goto_6
    move-object/from16 v16, v13

    move/from16 v17, v15

    :goto_7
    instance-of v1, v0, Lokhttp3/internal/http2/ConnectionShutdownException;

    if-nez v1, :cond_14

    iget-boolean v1, v5, Lokhttp3/internal/connection/Exchange;->hasFailure:Z

    if-eqz v1, :cond_13

    move-object v1, v0

    :goto_8
    if-nez v16, :cond_5

    const/4 v13, 0x0

    :try_start_e
    invoke-virtual {v5, v13}, Lokhttp3/internal/connection/Exchange;->readResponseHeaders(Z)Lokhttp3/Response$Builder;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    if-eqz v17, :cond_5

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9, v3}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v0, v16

    const/16 v17, 0x0

    goto :goto_9

    :catch_c
    move-exception v0

    goto/16 :goto_10

    :cond_5
    move-object/from16 v0, v16

    :goto_9
    iput-object v10, v0, Lokhttp3/Response$Builder;->request:Lokhttp3/Request;

    iget-object v13, v7, Lokhttp3/internal/connection/RealConnection;->handshake:Lokhttp3/Handshake;

    iput-object v13, v0, Lokhttp3/Response$Builder;->handshake:Lokhttp3/Handshake;

    iput-wide v11, v0, Lokhttp3/Response$Builder;->sentRequestAtMillis:J

    move-object/from16 v16, v14

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    iput-wide v13, v0, Lokhttp3/Response$Builder;->receivedResponseAtMillis:J

    invoke-virtual {v0}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object v0

    iget v13, v0, Lokhttp3/Response;->code:I

    const/16 v14, 0x64

    if-ne v13, v14, :cond_6

    goto :goto_b

    :cond_6
    const/16 v14, 0x66

    if-gt v14, v13, :cond_7

    const/16 v14, 0xc8

    if-ge v13, v14, :cond_7

    move v14, v15

    goto :goto_a

    :cond_7
    const/4 v14, 0x0

    :goto_a
    if-eqz v14, :cond_8

    goto :goto_b

    :cond_8
    const/4 v15, 0x0

    :goto_b
    if-eqz v15, :cond_a

    const/4 v14, 0x0

    invoke-virtual {v5, v14}, Lokhttp3/internal/connection/Exchange;->readResponseHeaders(Z)Lokhttp3/Response$Builder;

    move-result-object v0

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    if-eqz v17, :cond_9

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9, v3}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_9
    iput-object v10, v0, Lokhttp3/Response$Builder;->request:Lokhttp3/Request;

    iget-object v7, v7, Lokhttp3/internal/connection/RealConnection;->handshake:Lokhttp3/Handshake;

    iput-object v7, v0, Lokhttp3/Response$Builder;->handshake:Lokhttp3/Handshake;

    iput-wide v11, v0, Lokhttp3/Response$Builder;->sentRequestAtMillis:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    iput-wide v10, v0, Lokhttp3/Response$Builder;->receivedResponseAtMillis:J

    invoke-virtual {v0}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object v0

    iget v13, v0, Lokhttp3/Response;->code:I

    :cond_a
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9, v3}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v3, p0

    iget-boolean v3, v3, Lokhttp3/internal/http/CallServerInterceptor;->forWebSocket:Z

    if-eqz v3, :cond_b

    const/16 v3, 0x65

    if-ne v13, v3, :cond_b

    new-instance v3, Lokhttp3/Response$Builder;

    invoke-direct {v3, v0}, Lokhttp3/Response$Builder;-><init>(Lokhttp3/Response;)V

    sget-object v0, Lokhttp3/internal/Util;->EMPTY_RESPONSE:Lokhttp3/internal/http/RealResponseBody;

    :goto_c
    iput-object v0, v3, Lokhttp3/Response$Builder;->body:Lokhttp3/ResponseBody;

    goto :goto_d

    :cond_b
    new-instance v3, Lokhttp3/Response$Builder;

    invoke-direct {v3, v0}, Lokhttp3/Response$Builder;-><init>(Lokhttp3/Response;)V

    invoke-virtual {v5, v0}, Lokhttp3/internal/connection/Exchange;->openResponseBody(Lokhttp3/Response;)Lokhttp3/internal/http/RealResponseBody;

    move-result-object v0

    goto :goto_c

    :goto_d
    invoke-virtual {v3}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object v0

    iget-object v3, v0, Lokhttp3/Response;->request:Lokhttp3/Request;

    iget-object v3, v3, Lokhttp3/Request;->headers:Ljava/lang/Object;

    check-cast v3, Lokhttp3/Headers;

    move-object/from16 v5, v16

    invoke-virtual {v3, v5}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/text/StringsKt__StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_c

    invoke-static {v0, v5}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/text/StringsKt__StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d

    :cond_c
    invoke-interface {v6}, Lokhttp3/internal/http/ExchangeCodec;->getConnection()Lokhttp3/internal/connection/RealConnection;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/internal/connection/RealConnection;->noNewExchanges$okhttp()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_c

    :cond_d
    const/16 v2, 0xcc

    if-eq v13, v2, :cond_e

    const/16 v2, 0xcd

    if-ne v13, v2, :cond_11

    :cond_e
    iget-object v2, v0, Lokhttp3/Response;->body:Lokhttp3/ResponseBody;

    if-eqz v2, :cond_f

    :try_start_f
    move-object v3, v2

    check-cast v3, Lokhttp3/internal/http/RealResponseBody;

    iget-wide v5, v3, Lokhttp3/internal/http/RealResponseBody;->contentLength:J

    goto :goto_e

    :cond_f
    const-wide/16 v5, -0x1

    :goto_e
    const-wide/16 v7, 0x0

    cmp-long v3, v5, v7

    if-lez v3, :cond_11

    new-instance v0, Ljava/net/ProtocolException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " had non-zero Content-Length: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_10

    check-cast v2, Lokhttp3/internal/http/RealResponseBody;

    iget-wide v4, v2, Lokhttp3/internal/http/RealResponseBody;->contentLength:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    goto :goto_f

    :cond_10
    const/4 v13, 0x0

    :goto_f
    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_c

    :cond_11
    return-object v0

    :goto_10
    if-eqz v1, :cond_12

    invoke-static {v1, v0}, Loneid/c;->addSuppressed(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    throw v1

    :cond_12
    throw v0

    :cond_13
    throw v0

    :cond_14
    throw v0
.end method
