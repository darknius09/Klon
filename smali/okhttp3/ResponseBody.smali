.class public abstract Lokhttp3/ResponseBody;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Closeable;


# virtual methods
.method public final charset()Ljava/nio/charset/Charset;
    .locals 6

    check-cast p0, Lokhttp3/internal/http/RealResponseBody;

    const/4 v0, 0x0

    iget v1, p0, Lokhttp3/internal/http/RealResponseBody;->$r8$classId:I

    iget-object p0, p0, Lokhttp3/internal/http/RealResponseBody;->contentTypeString:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_0

    sget-object v1, Lokhttp3/MediaType;->TYPE_SUBTYPE:Ljava/util/regex/Pattern;

    :try_start_0
    invoke-static {p0}, Lokhttp3/Cookie$Companion;->get(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    :cond_0
    move-object p0, v0

    goto :goto_1

    :goto_0
    check-cast p0, Lokhttp3/MediaType;

    :goto_1
    if-eqz p0, :cond_4

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    iget-object p0, p0, Lokhttp3/MediaType;->parameterNamesAndValues:[Ljava/lang/String;

    array-length v2, p0

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static {v3, v2, v4}, Loneid/c;->getProgressionLastElement(III)I

    move-result v2

    if-ltz v2, :cond_2

    :goto_2
    aget-object v4, p0, v3

    const-string v5, "charset"

    invoke-static {v4, v5}, Lkotlin/text/StringsKt__StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    add-int/lit8 v3, v3, 0x1

    aget-object v0, p0, v3

    goto :goto_3

    :cond_1
    if-eq v3, v2, :cond_2

    add-int/lit8 v3, v3, 0x2

    goto :goto_2

    :cond_2
    :goto_3
    if-nez v0, :cond_3

    goto :goto_4

    :cond_3
    :try_start_1
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :goto_4
    if-nez v1, :cond_5

    :cond_4
    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    :cond_5
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final close()V
    .locals 0

    check-cast p0, Lokhttp3/internal/http/RealResponseBody;

    iget-object p0, p0, Lokhttp3/internal/http/RealResponseBody;->source:Lokio/BufferedSource;

    invoke-static {p0}, Lokhttp3/internal/Util;->closeQuietly(Ljava/io/Closeable;)V

    return-void
.end method
