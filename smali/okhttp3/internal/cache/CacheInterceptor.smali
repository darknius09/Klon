.class public final Lokhttp3/internal/cache/CacheInterceptor;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lokhttp3/Interceptor;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lokhttp3/Cookie$Companion;

    invoke-direct {v0}, Lokhttp3/Cookie$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final intercept(Lokhttp3/internal/http/RealInterceptorChain;)Lokhttp3/Response;
    .locals 19

    move-object/from16 v0, p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    iget-object v1, v0, Lokhttp3/internal/http/RealInterceptorChain;->request:Lokhttp3/Request;

    const-string v2, "request"

    invoke-static {v1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lokhttp3/internal/cache/CacheStrategy;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v3}, Lokhttp3/internal/cache/CacheStrategy;-><init>(Lokhttp3/Request;Lokhttp3/Response;)V

    iget-object v4, v1, Lokhttp3/Request;->lazyCacheControl:Ljava/lang/Object;

    check-cast v4, Lokhttp3/CacheControl;

    if-nez v4, :cond_0

    sget v4, Lokhttp3/CacheControl;->$r8$clinit:I

    iget-object v4, v1, Lokhttp3/Request;->headers:Ljava/lang/Object;

    check-cast v4, Lokhttp3/Headers;

    invoke-static {v4}, Lokhttp3/Cookie$Companion;->parse(Lokhttp3/Headers;)Lokhttp3/CacheControl;

    move-result-object v4

    iput-object v4, v1, Lokhttp3/Request;->lazyCacheControl:Ljava/lang/Object;

    :cond_0
    iget-boolean v4, v4, Lokhttp3/CacheControl;->onlyIfCached:Z

    if-eqz v4, :cond_1

    new-instance v2, Lokhttp3/internal/cache/CacheStrategy;

    invoke-direct {v2, v3, v3}, Lokhttp3/internal/cache/CacheStrategy;-><init>(Lokhttp3/Request;Lokhttp3/Response;)V

    :cond_1
    iget-object v4, v0, Lokhttp3/internal/http/RealInterceptorChain;->call:Lokhttp3/internal/connection/RealCall;

    instance-of v5, v4, Lokhttp3/internal/connection/RealCall;

    if-eqz v5, :cond_2

    move-object v5, v4

    goto :goto_0

    :cond_2
    move-object v5, v3

    :goto_0
    if-eqz v5, :cond_3

    iget-object v5, v5, Lokhttp3/internal/connection/RealCall;->eventListener:Lokhttp3/Cookie$Companion;

    :cond_3
    const-string v5, "call"

    iget-object v6, v2, Lokhttp3/internal/cache/CacheStrategy;->networkRequest:Lokhttp3/Request;

    iget-object v2, v2, Lokhttp3/internal/cache/CacheStrategy;->cacheResponse:Lokhttp3/Response;

    if-nez v6, :cond_4

    if-nez v2, :cond_4

    new-instance v0, Lokhttp3/Response$Builder;

    invoke-direct {v0}, Lokhttp3/Response$Builder;-><init>()V

    iput-object v1, v0, Lokhttp3/Response$Builder;->request:Lokhttp3/Request;

    sget-object v1, Lokhttp3/Protocol;->HTTP_1_1:Lokhttp3/Protocol;

    iput-object v1, v0, Lokhttp3/Response$Builder;->protocol:Lokhttp3/Protocol;

    const/16 v1, 0x1f8

    iput v1, v0, Lokhttp3/Response$Builder;->code:I

    const-string v1, "Unsatisfiable Request (only-if-cached)"

    iput-object v1, v0, Lokhttp3/Response$Builder;->message:Ljava/lang/String;

    sget-object v1, Lokhttp3/internal/Util;->EMPTY_RESPONSE:Lokhttp3/internal/http/RealResponseBody;

    iput-object v1, v0, Lokhttp3/Response$Builder;->body:Lokhttp3/ResponseBody;

    const-wide/16 v1, -0x1

    iput-wide v1, v0, Lokhttp3/Response$Builder;->sentRequestAtMillis:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lokhttp3/Response$Builder;->receivedResponseAtMillis:J

    invoke-virtual {v0}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object v0

    invoke-static {v4, v5}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :cond_4
    const-string v1, "cacheResponse"

    if-nez v6, :cond_5

    invoke-static {v2}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    new-instance v0, Lokhttp3/Response$Builder;

    invoke-direct {v0, v2}, Lokhttp3/Response$Builder;-><init>(Lokhttp3/Response;)V

    invoke-static {v2}, Lokhttp3/Cookie$Companion;->access$stripBody(Lokhttp3/Response;)Lokhttp3/Response;

    move-result-object v2

    invoke-static {v1, v2}, Lokhttp3/Response$Builder;->checkSupportResponse(Ljava/lang/String;Lokhttp3/Response;)V

    iput-object v2, v0, Lokhttp3/Response$Builder;->cacheResponse:Lokhttp3/Response;

    invoke-virtual {v0}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object v0

    invoke-static {v4, v5}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :cond_5
    if-eqz v2, :cond_6

    invoke-static {v4, v5}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_6
    invoke-virtual {v0, v6}, Lokhttp3/internal/http/RealInterceptorChain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v0

    const-string v4, "networkResponse"

    if-eqz v2, :cond_14

    const/16 v5, 0x130

    iget v6, v0, Lokhttp3/Response;->code:I

    if-ne v6, v5, :cond_7

    const/4 v5, 0x1

    goto :goto_1

    :cond_7
    const/4 v5, 0x0

    :goto_1
    if-eqz v5, :cond_13

    new-instance v5, Lokhttp3/Response$Builder;

    invoke-direct {v5, v2}, Lokhttp3/Response$Builder;-><init>(Lokhttp3/Response;)V

    new-instance v6, Ljava/util/ArrayList;

    const/16 v9, 0x14

    invoke-direct {v6, v9}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v9, v2, Lokhttp3/Response;->headers:Lokhttp3/Headers;

    iget-object v10, v9, Lokhttp3/Headers;->namesAndValues:[Ljava/lang/String;

    array-length v10, v10

    div-int/lit8 v10, v10, 0x2

    const/4 v11, 0x0

    :goto_2
    const-string v12, "value"

    const-string v13, "name"

    const-string v14, "Content-Type"

    const-string v15, "Content-Encoding"

    const-string v7, "Content-Length"

    iget-object v3, v0, Lokhttp3/Response;->headers:Lokhttp3/Headers;

    if-ge v11, v10, :cond_e

    invoke-virtual {v9, v11}, Lokhttp3/Headers;->name(I)Ljava/lang/String;

    move-result-object v8

    move/from16 v16, v10

    invoke-virtual {v9, v11}, Lokhttp3/Headers;->value(I)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v17, v9

    const-string v9, "Warning"

    invoke-static {v9, v8}, Lkotlin/text/StringsKt__StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_8

    const-string v9, "1"

    move-object/from16 v18, v4

    const/4 v4, 0x0

    invoke-static {v10, v9, v4}, Lkotlin/text/StringsKt__StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_9

    goto :goto_5

    :cond_8
    move-object/from16 v18, v4

    :cond_9
    invoke-static {v7, v8}, Lkotlin/text/StringsKt__StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b

    invoke-static {v15, v8}, Lkotlin/text/StringsKt__StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b

    invoke-static {v14, v8}, Lkotlin/text/StringsKt__StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a

    goto :goto_3

    :cond_a
    const/4 v4, 0x0

    goto :goto_4

    :cond_b
    :goto_3
    const/4 v4, 0x1

    :goto_4
    if-nez v4, :cond_c

    invoke-static {v8}, Lokhttp3/Cookie$Companion;->isEndToEnd(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-virtual {v3, v8}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_d

    :cond_c
    invoke-static {v8, v13}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v10, v12}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v10}, Lkotlin/text/StringsKt__StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_d
    :goto_5
    add-int/lit8 v11, v11, 0x1

    move/from16 v10, v16

    move-object/from16 v9, v17

    move-object/from16 v4, v18

    const/4 v3, 0x0

    goto :goto_2

    :cond_e
    move-object/from16 v18, v4

    iget-object v4, v3, Lokhttp3/Headers;->namesAndValues:[Ljava/lang/String;

    array-length v4, v4

    div-int/lit8 v4, v4, 0x2

    const/4 v8, 0x0

    :goto_6
    if-ge v8, v4, :cond_12

    invoke-virtual {v3, v8}, Lokhttp3/Headers;->name(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9}, Lkotlin/text/StringsKt__StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_10

    invoke-static {v15, v9}, Lkotlin/text/StringsKt__StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_10

    invoke-static {v14, v9}, Lkotlin/text/StringsKt__StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_f

    goto :goto_7

    :cond_f
    const/4 v10, 0x0

    goto :goto_8

    :cond_10
    :goto_7
    const/4 v10, 0x1

    :goto_8
    if-nez v10, :cond_11

    invoke-static {v9}, Lokhttp3/Cookie$Companion;->isEndToEnd(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_11

    invoke-virtual {v3, v8}, Lokhttp3/Headers;->value(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v13}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v10, v12}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v10}, Lkotlin/text/StringsKt__StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_11
    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    :cond_12
    new-instance v3, Lokhttp3/Headers;

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/String;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    invoke-direct {v3, v4}, Lokhttp3/Headers;-><init>([Ljava/lang/String;)V

    invoke-virtual {v3}, Lokhttp3/Headers;->newBuilder()Lokhttp3/Headers$Builder;

    move-result-object v3

    iput-object v3, v5, Lokhttp3/Response$Builder;->headers:Lokhttp3/Headers$Builder;

    iget-wide v3, v0, Lokhttp3/Response;->sentRequestAtMillis:J

    iput-wide v3, v5, Lokhttp3/Response$Builder;->sentRequestAtMillis:J

    iget-wide v3, v0, Lokhttp3/Response;->receivedResponseAtMillis:J

    iput-wide v3, v5, Lokhttp3/Response$Builder;->receivedResponseAtMillis:J

    invoke-static {v2}, Lokhttp3/Cookie$Companion;->access$stripBody(Lokhttp3/Response;)Lokhttp3/Response;

    move-result-object v2

    invoke-static {v1, v2}, Lokhttp3/Response$Builder;->checkSupportResponse(Ljava/lang/String;Lokhttp3/Response;)V

    iput-object v2, v5, Lokhttp3/Response$Builder;->cacheResponse:Lokhttp3/Response;

    invoke-static {v0}, Lokhttp3/Cookie$Companion;->access$stripBody(Lokhttp3/Response;)Lokhttp3/Response;

    move-result-object v1

    move-object/from16 v3, v18

    invoke-static {v3, v1}, Lokhttp3/Response$Builder;->checkSupportResponse(Ljava/lang/String;Lokhttp3/Response;)V

    iput-object v1, v5, Lokhttp3/Response$Builder;->networkResponse:Lokhttp3/Response;

    invoke-virtual {v5}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    iget-object v0, v0, Lokhttp3/Response;->body:Lokhttp3/ResponseBody;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->close()V

    const/4 v0, 0x0

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    throw v0

    :cond_13
    move-object v3, v4

    iget-object v4, v2, Lokhttp3/Response;->body:Lokhttp3/ResponseBody;

    if-eqz v4, :cond_15

    invoke-static {v4}, Lokhttp3/internal/Util;->closeQuietly(Ljava/io/Closeable;)V

    goto :goto_9

    :cond_14
    move-object v3, v4

    :cond_15
    :goto_9
    new-instance v4, Lokhttp3/Response$Builder;

    invoke-direct {v4, v0}, Lokhttp3/Response$Builder;-><init>(Lokhttp3/Response;)V

    invoke-static {v2}, Lokhttp3/Cookie$Companion;->access$stripBody(Lokhttp3/Response;)Lokhttp3/Response;

    move-result-object v2

    invoke-static {v1, v2}, Lokhttp3/Response$Builder;->checkSupportResponse(Ljava/lang/String;Lokhttp3/Response;)V

    iput-object v2, v4, Lokhttp3/Response$Builder;->cacheResponse:Lokhttp3/Response;

    invoke-static {v0}, Lokhttp3/Cookie$Companion;->access$stripBody(Lokhttp3/Response;)Lokhttp3/Response;

    move-result-object v0

    invoke-static {v3, v0}, Lokhttp3/Response$Builder;->checkSupportResponse(Ljava/lang/String;Lokhttp3/Response;)V

    iput-object v0, v4, Lokhttp3/Response$Builder;->networkResponse:Lokhttp3/Response;

    invoke-virtual {v4}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object v0

    return-object v0
.end method
