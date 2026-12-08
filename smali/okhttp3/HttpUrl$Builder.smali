.class public final Lokhttp3/HttpUrl$Builder;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public encodedFragment:Ljava/lang/String;

.field public encodedPassword:Ljava/lang/String;

.field public final encodedPathSegments:Ljava/util/ArrayList;

.field public encodedQueryNamesAndValues:Ljava/util/ArrayList;

.field public encodedUsername:Ljava/lang/String;

.field public host:Ljava/lang/String;

.field public port:I

.field public scheme:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lokhttp3/HttpUrl$Builder;->encodedUsername:Ljava/lang/String;

    iput-object v0, p0, Lokhttp3/HttpUrl$Builder;->encodedPassword:Ljava/lang/String;

    const/4 v1, -0x1

    iput v1, p0, Lokhttp3/HttpUrl$Builder;->port:I

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lokhttp3/HttpUrl$Builder;->encodedPathSegments:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public final build()Lokhttp3/HttpUrl;
    .locals 14

    iget-object v1, p0, Lokhttp3/HttpUrl$Builder;->scheme:Ljava/lang/String;

    if-eqz v1, :cond_7

    sget-object v0, Lokhttp3/HttpUrl;->HEX_DIGITS:[C

    iget-object v0, p0, Lokhttp3/HttpUrl$Builder;->encodedUsername:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x7

    invoke-static {v0, v2, v2, v2, v3}, Lkotlin/Result$Companion;->percentDecode$okhttp$default(Ljava/lang/String;IIZI)Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Lokhttp3/HttpUrl$Builder;->encodedPassword:Ljava/lang/String;

    invoke-static {v0, v2, v2, v2, v3}, Lkotlin/Result$Companion;->percentDecode$okhttp$default(Ljava/lang/String;IIZI)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lokhttp3/HttpUrl$Builder;->host:Ljava/lang/String;

    if-eqz v6, :cond_6

    iget v0, p0, Lokhttp3/HttpUrl$Builder;->port:I

    const/4 v7, -0x1

    if-eq v0, v7, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lokhttp3/HttpUrl$Builder;->scheme:Ljava/lang/String;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0}, Lkotlin/Result$Companion;->defaultPort(Ljava/lang/String;)I

    move-result v0

    :goto_0
    move v7, v0

    iget-object v0, p0, Lokhttp3/HttpUrl$Builder;->encodedPathSegments:Ljava/util/ArrayList;

    new-instance v8, Ljava/util/ArrayList;

    invoke-static {v0}, Lkotlin/collections/MapsKt___MapsJvmKt;->collectionSizeOrDefault(Ljava/lang/Iterable;)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    sget-object v10, Lokhttp3/HttpUrl;->HEX_DIGITS:[C

    invoke-static {v9, v2, v2, v2, v3}, Lkotlin/Result$Companion;->percentDecode$okhttp$default(Ljava/lang/String;IIZI)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lokhttp3/HttpUrl$Builder;->encodedQueryNamesAndValues:Ljava/util/ArrayList;

    const/4 v9, 0x0

    if-eqz v0, :cond_3

    new-instance v10, Ljava/util/ArrayList;

    invoke-static {v0}, Lkotlin/collections/MapsKt___MapsJvmKt;->collectionSizeOrDefault(Ljava/lang/Iterable;)I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    if-eqz v11, :cond_2

    sget-object v12, Lokhttp3/HttpUrl;->HEX_DIGITS:[C

    const/4 v12, 0x1

    const/4 v13, 0x3

    invoke-static {v11, v2, v2, v12, v13}, Lkotlin/Result$Companion;->percentDecode$okhttp$default(Ljava/lang/String;IIZI)Ljava/lang/String;

    move-result-object v11

    goto :goto_3

    :cond_2
    move-object v11, v9

    :goto_3
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    move-object v10, v9

    :cond_4
    iget-object v0, p0, Lokhttp3/HttpUrl$Builder;->encodedFragment:Ljava/lang/String;

    if-eqz v0, :cond_5

    sget-object v9, Lokhttp3/HttpUrl;->HEX_DIGITS:[C

    invoke-static {v0, v2, v2, v2, v3}, Lkotlin/Result$Companion;->percentDecode$okhttp$default(Ljava/lang/String;IIZI)Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    :cond_5
    invoke-virtual {p0}, Lokhttp3/HttpUrl$Builder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v11, Lokhttp3/HttpUrl;

    move-object v0, v11

    move-object v2, v4

    move-object v3, v5

    move-object v4, v6

    move v5, v7

    move-object v6, v8

    move-object v7, v10

    move-object v8, v9

    move-object v9, p0

    invoke-direct/range {v0 .. v9}, Lokhttp3/HttpUrl;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;)V

    return-object v11

    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "host == null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "scheme == null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final encodedQuery(Ljava/lang/String;)V
    .locals 10

    if-eqz p1, :cond_0

    sget-object v0, Lokhttp3/HttpUrl;->HEX_DIGITS:[C

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v4, " \"\'<>#"

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/16 v9, 0xd3

    move-object v1, p1

    invoke-static/range {v1 .. v9}, Lkotlin/Result$Companion;->canonicalize$okhttp$default(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result$Companion;->toQueryNamesAndValues$okhttp(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lokhttp3/HttpUrl$Builder;->encodedQueryNamesAndValues:Ljava/util/ArrayList;

    return-void
.end method

.method public final parse$okhttp(Lokhttp3/HttpUrl;Ljava/lang/String;)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v10, p2

    sget-object v2, Lokhttp3/internal/Util;->EMPTY_BYTE_ARRAY:[B

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v10, v3, v2}, Lokhttp3/internal/Util;->indexOfFirstNonAsciiWhitespace(Ljava/lang/String;II)I

    move-result v2

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v4

    invoke-static {v10, v2, v4}, Lokhttp3/internal/Util;->indexOfLastNonAsciiWhitespace(Ljava/lang/String;II)I

    move-result v11

    sub-int v4, v11, v2

    const/16 v5, 0x5b

    const/4 v6, 0x2

    const/16 v7, 0x3a

    const/4 v8, -0x1

    const/4 v9, 0x1

    if-ge v4, v6, :cond_0

    goto/16 :goto_c

    :cond_0
    invoke-virtual {v10, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v12, 0x61

    invoke-static {v4, v12}, Loneid/c;->compare(II)I

    move-result v13

    const/16 v14, 0x41

    if-ltz v13, :cond_1

    const/16 v13, 0x7a

    invoke-static {v4, v13}, Loneid/c;->compare(II)I

    move-result v13

    if-lez v13, :cond_2

    :cond_1
    invoke-static {v4, v14}, Loneid/c;->compare(II)I

    move-result v13

    if-ltz v13, :cond_f

    const/16 v13, 0x5a

    invoke-static {v4, v13}, Loneid/c;->compare(II)I

    move-result v4

    if-lez v4, :cond_2

    goto/16 :goto_c

    :cond_2
    add-int/lit8 v4, v2, 0x1

    :goto_0
    if-ge v4, v11, :cond_f

    invoke-virtual {v10, v4}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-gt v12, v13, :cond_3

    const/16 v15, 0x7b

    if-ge v13, v15, :cond_3

    move v15, v9

    goto :goto_1

    :cond_3
    move v15, v3

    :goto_1
    if-eqz v15, :cond_4

    goto :goto_2

    :cond_4
    if-gt v14, v13, :cond_5

    if-ge v13, v5, :cond_5

    :goto_2
    move v15, v9

    goto :goto_3

    :cond_5
    move v15, v3

    :goto_3
    if-eqz v15, :cond_6

    goto :goto_4

    :cond_6
    const/16 v15, 0x30

    if-gt v15, v13, :cond_7

    if-ge v13, v7, :cond_7

    :goto_4
    move v15, v9

    goto :goto_5

    :cond_7
    move v15, v3

    :goto_5
    if-eqz v15, :cond_8

    goto :goto_6

    :cond_8
    const/16 v15, 0x2b

    if-ne v13, v15, :cond_9

    :goto_6
    move v15, v9

    goto :goto_7

    :cond_9
    move v15, v3

    :goto_7
    if-eqz v15, :cond_a

    goto :goto_8

    :cond_a
    const/16 v15, 0x2d

    if-ne v13, v15, :cond_b

    :goto_8
    move v15, v9

    goto :goto_9

    :cond_b
    move v15, v3

    :goto_9
    if-eqz v15, :cond_c

    goto :goto_a

    :cond_c
    const/16 v15, 0x2e

    if-ne v13, v15, :cond_d

    :goto_a
    move v15, v9

    goto :goto_b

    :cond_d
    move v15, v3

    :goto_b
    if-nez v15, :cond_e

    if-ne v13, v7, :cond_f

    goto :goto_d

    :cond_e
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_f
    :goto_c
    move v4, v8

    :goto_d
    const-string v12, "this as java.lang.String\u2026ing(startIndex, endIndex)"

    if-eq v4, v8, :cond_12

    const-string v5, "https:"

    invoke-static {v2, v10, v5, v9}, Lkotlin/text/StringsKt__StringsKt;->startsWith(ILjava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_10

    const-string v4, "https"

    iput-object v4, v0, Lokhttp3/HttpUrl$Builder;->scheme:Ljava/lang/String;

    add-int/lit8 v2, v2, 0x6

    goto :goto_e

    :cond_10
    const-string v5, "http:"

    invoke-static {v2, v10, v5, v9}, Lkotlin/text/StringsKt__StringsKt;->startsWith(ILjava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_11

    const-string v4, "http"

    iput-object v4, v0, Lokhttp3/HttpUrl$Builder;->scheme:Ljava/lang/String;

    add-int/lit8 v2, v2, 0x5

    goto :goto_e

    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected URL scheme \'http\' or \'https\' but was \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v12}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x27

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_12
    if-eqz v1, :cond_3d

    iget-object v4, v1, Lokhttp3/HttpUrl;->scheme:Ljava/lang/String;

    iput-object v4, v0, Lokhttp3/HttpUrl$Builder;->scheme:Ljava/lang/String;

    :goto_e
    move v4, v2

    :goto_f
    const/16 v5, 0x5c

    const/16 v9, 0x2f

    if-ge v4, v11, :cond_14

    invoke-virtual {v10, v4}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-eq v13, v5, :cond_13

    if-ne v13, v9, :cond_14

    :cond_13
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    :cond_14
    iget-object v13, v0, Lokhttp3/HttpUrl$Builder;->encodedPathSegments:Ljava/util/ArrayList;

    const/16 v14, 0x3f

    const/16 v4, 0x23

    if-ge v3, v6, :cond_18

    if-eqz v1, :cond_18

    iget-object v6, v0, Lokhttp3/HttpUrl$Builder;->scheme:Ljava/lang/String;

    iget-object v15, v1, Lokhttp3/HttpUrl;->scheme:Ljava/lang/String;

    invoke-static {v15, v6}, Loneid/c;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_15

    goto :goto_10

    :cond_15
    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl;->encodedUsername()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lokhttp3/HttpUrl$Builder;->encodedUsername:Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl;->encodedPassword()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lokhttp3/HttpUrl$Builder;->encodedPassword:Ljava/lang/String;

    iget-object v3, v1, Lokhttp3/HttpUrl;->host:Ljava/lang/String;

    iput-object v3, v0, Lokhttp3/HttpUrl$Builder;->host:Ljava/lang/String;

    iget v3, v1, Lokhttp3/HttpUrl;->port:I

    iput v3, v0, Lokhttp3/HttpUrl$Builder;->port:I

    invoke-virtual {v13}, Ljava/util/ArrayList;->clear()V

    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl;->encodedPathSegments()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v13, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    if-eq v2, v11, :cond_16

    invoke-virtual {v10, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, v4, :cond_17

    :cond_16
    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl;->encodedQuery()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/HttpUrl$Builder;->encodedQuery(Ljava/lang/String;)V

    :cond_17
    const/4 v1, 0x0

    const/4 v3, 0x1

    move v12, v1

    move v14, v3

    goto/16 :goto_1d

    :cond_18
    :goto_10
    add-int/2addr v2, v3

    const/4 v1, 0x0

    const/4 v3, 0x0

    move v15, v1

    move/from16 v16, v3

    move v1, v9

    move v9, v2

    :goto_11
    const-string v2, "@/\\?#"

    invoke-static {v10, v2, v9, v11}, Lokhttp3/internal/Util;->delimiterOffset(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v6

    if-eq v6, v11, :cond_19

    invoke-virtual {v10, v6}, Ljava/lang/String;->charAt(I)C

    move-result v2

    goto :goto_12

    :cond_19
    move v2, v8

    :goto_12
    if-eq v2, v8, :cond_1e

    if-eq v2, v4, :cond_1e

    if-eq v2, v1, :cond_1e

    if-eq v2, v5, :cond_1e

    if-eq v2, v14, :cond_1e

    const/16 v3, 0x40

    if-eq v2, v3, :cond_1a

    goto :goto_11

    :cond_1a
    const-string v8, "%40"

    if-nez v15, :cond_1d

    invoke-static {v10, v7, v9, v6}, Lokhttp3/internal/Util;->delimiterOffset(Ljava/lang/String;CII)I

    move-result v7

    sget-object v1, Lokhttp3/HttpUrl;->HEX_DIGITS:[C

    const-string v4, " \"\':;<=>@[]^`{}|/\\?#"

    const/4 v5, 0x1

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0xf0

    const/16 v21, 0x1

    move-object/from16 v1, p2

    move v2, v9

    move v3, v7

    move v9, v6

    move/from16 v6, v17

    move v14, v7

    move/from16 v7, v18

    move-object/from16 v22, v8

    move/from16 v8, v19

    move/from16 p1, v15

    move v15, v9

    move/from16 v9, v20

    invoke-static/range {v1 .. v9}, Lkotlin/Result$Companion;->canonicalize$okhttp$default(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    move-result-object v1

    if-eqz v16, :cond_1b

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Lokhttp3/HttpUrl$Builder;->encodedUsername:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, v22

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_1b
    iput-object v1, v0, Lokhttp3/HttpUrl$Builder;->encodedUsername:Ljava/lang/String;

    if-eq v14, v15, :cond_1c

    add-int/lit8 v2, v14, 0x1

    const-string v4, " \"\':;<=>@[]^`{}|/\\?#"

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0xf0

    move-object/from16 v1, p2

    move v3, v15

    invoke-static/range {v1 .. v9}, Lkotlin/Result$Companion;->canonicalize$okhttp$default(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lokhttp3/HttpUrl$Builder;->encodedPassword:Ljava/lang/String;

    move/from16 v1, v21

    goto :goto_13

    :cond_1c
    move/from16 v1, p1

    :goto_13
    move/from16 v16, v21

    goto :goto_14

    :cond_1d
    move-object v3, v8

    move/from16 p1, v15

    move v15, v6

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v0, Lokhttp3/HttpUrl$Builder;->encodedPassword:Ljava/lang/String;

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lokhttp3/HttpUrl;->HEX_DIGITS:[C

    const-string v4, " \"\':;<=>@[]^`{}|/\\?#"

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v18, 0xf0

    move-object/from16 v1, p2

    move v2, v9

    move v3, v15

    move/from16 v9, v18

    invoke-static/range {v1 .. v9}, Lkotlin/Result$Companion;->canonicalize$okhttp$default(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lokhttp3/HttpUrl$Builder;->encodedPassword:Ljava/lang/String;

    move/from16 v1, p1

    :goto_14
    add-int/lit8 v9, v15, 0x1

    const/16 v2, 0x2f

    const/16 v5, 0x5c

    const/16 v4, 0x23

    const/16 v7, 0x3a

    const/4 v8, -0x1

    move v15, v1

    move v1, v2

    const/16 v14, 0x3f

    goto/16 :goto_11

    :cond_1e
    move v15, v6

    const/4 v14, 0x1

    move v6, v9

    :goto_15
    if-ge v6, v15, :cond_22

    invoke-virtual {v10, v6}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x5b

    if-ne v1, v2, :cond_20

    :cond_1f
    add-int/2addr v6, v14

    if-ge v6, v15, :cond_21

    invoke-virtual {v10, v6}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x5d

    if-ne v1, v2, :cond_1f

    goto :goto_16

    :cond_20
    const/16 v2, 0x3a

    if-ne v1, v2, :cond_21

    move v8, v6

    goto :goto_17

    :cond_21
    :goto_16
    add-int/2addr v6, v14

    goto :goto_15

    :cond_22
    move v8, v15

    :goto_17
    add-int/lit8 v7, v8, 0x1

    const/4 v1, 0x4

    if-ge v7, v15, :cond_27

    sget-object v2, Lokhttp3/HttpUrl;->HEX_DIGITS:[C

    const/4 v2, 0x0

    invoke-static {v10, v9, v8, v2, v1}, Lkotlin/Result$Companion;->percentDecode$okhttp$default(Ljava/lang/String;IIZI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Loneid/c;->toCanonicalHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lokhttp3/HttpUrl$Builder;->host:Ljava/lang/String;

    :try_start_0
    const-string v4, ""
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0xf8

    move-object/from16 v1, p2

    move v2, v7

    move v3, v15

    move/from16 v23, v7

    move/from16 v7, v16

    move/from16 v24, v8

    move/from16 v8, v17

    move/from16 v25, v9

    move/from16 v9, v18

    :try_start_1
    invoke-static/range {v1 .. v9}, Lkotlin/Result$Companion;->canonicalize$okhttp$default(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    if-gt v14, v1, :cond_23

    const/high16 v2, 0x10000

    if-ge v1, v2, :cond_23

    move v2, v14

    goto :goto_18

    :cond_23
    const/4 v2, 0x0

    :goto_18
    if-eqz v2, :cond_24

    goto :goto_19

    :catch_0
    move/from16 v23, v7

    move/from16 v24, v8

    move/from16 v25, v9

    :catch_1
    :cond_24
    const/4 v1, -0x1

    :goto_19
    iput v1, v0, Lokhttp3/HttpUrl$Builder;->port:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_25

    move v1, v14

    goto :goto_1a

    :cond_25
    const/4 v1, 0x0

    :goto_1a
    if-eqz v1, :cond_26

    const/4 v1, 0x0

    move/from16 v6, v24

    move/from16 v9, v25

    goto :goto_1b

    :cond_26
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid URL port: \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v8, v23

    invoke-virtual {v10, v8, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v12}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_27
    move/from16 v24, v8

    move/from16 v25, v9

    sget-object v2, Lokhttp3/HttpUrl;->HEX_DIGITS:[C

    const/4 v2, 0x0

    move/from16 v6, v24

    invoke-static {v10, v9, v6, v2, v1}, Lkotlin/Result$Companion;->percentDecode$okhttp$default(Ljava/lang/String;IIZI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Loneid/c;->toCanonicalHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lokhttp3/HttpUrl$Builder;->host:Ljava/lang/String;

    iget-object v1, v0, Lokhttp3/HttpUrl$Builder;->scheme:Ljava/lang/String;

    invoke-static {v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v1}, Lkotlin/Result$Companion;->defaultPort(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lokhttp3/HttpUrl$Builder;->port:I

    move v1, v2

    :goto_1b
    iget-object v2, v0, Lokhttp3/HttpUrl$Builder;->host:Ljava/lang/String;

    if-eqz v2, :cond_28

    move v2, v14

    goto :goto_1c

    :cond_28
    move v2, v1

    :goto_1c
    if-eqz v2, :cond_3c

    move v12, v1

    move v2, v15

    :goto_1d
    const-string v1, "?#"

    invoke-static {v10, v1, v2, v11}, Lokhttp3/internal/Util;->delimiterOffset(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v15

    if-ne v2, v15, :cond_29

    goto/16 :goto_2a

    :cond_29
    invoke-virtual {v10, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const-string v9, ""

    const/16 v3, 0x2f

    if-eq v1, v3, :cond_2b

    const/16 v3, 0x5c

    if-ne v1, v3, :cond_2a

    goto :goto_1e

    :cond_2a
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v14

    invoke-virtual {v13, v1, v9}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1f

    :cond_2b
    :goto_1e
    invoke-virtual {v13}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v13, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    :goto_1f
    if-ge v2, v15, :cond_39

    const-string v1, "/\\"

    invoke-static {v10, v1, v2, v15}, Lokhttp3/internal/Util;->delimiterOffset(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v8

    if-ge v8, v15, :cond_2c

    move/from16 v16, v14

    goto :goto_20

    :cond_2c
    move/from16 v16, v12

    :goto_20
    const/4 v5, 0x1

    sget-object v1, Lokhttp3/HttpUrl;->HEX_DIGITS:[C

    const-string v4, " \"<>^`{}|/\\?#"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v17, 0x0

    const/16 v18, 0xf0

    move-object/from16 v1, p2

    move v3, v8

    move/from16 v19, v8

    move/from16 v8, v17

    move/from16 p1, v12

    move-object v12, v9

    move/from16 v9, v18

    invoke-static/range {v1 .. v9}, Lkotlin/Result$Companion;->canonicalize$okhttp$default(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    move-result-object v1

    const-string v2, "."

    invoke-static {v1, v2}, Loneid/c;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2e

    const-string v2, "%2e"

    invoke-static {v1, v2}, Lkotlin/text/StringsKt__StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2d

    goto :goto_21

    :cond_2d
    move/from16 v2, p1

    goto :goto_22

    :cond_2e
    :goto_21
    move v2, v14

    :goto_22
    if-eqz v2, :cond_2f

    goto/16 :goto_28

    :cond_2f
    const-string v2, ".."

    invoke-static {v1, v2}, Loneid/c;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_31

    const-string v2, "%2e."

    invoke-static {v1, v2}, Lkotlin/text/StringsKt__StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_31

    const-string v2, ".%2e"

    invoke-static {v1, v2}, Lkotlin/text/StringsKt__StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_31

    const-string v2, "%2e%2e"

    invoke-static {v1, v2}, Lkotlin/text/StringsKt__StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_30

    goto :goto_23

    :cond_30
    move/from16 v2, p1

    goto :goto_24

    :cond_31
    :goto_23
    move v2, v14

    :goto_24
    if-eqz v2, :cond_34

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v14

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_32

    move v1, v14

    goto :goto_25

    :cond_32
    move/from16 v1, p1

    :goto_25
    if-eqz v1, :cond_33

    invoke-virtual {v13}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    xor-int/2addr v1, v14

    if-eqz v1, :cond_33

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v14

    invoke-virtual {v13, v1, v12}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_28

    :cond_33
    invoke-virtual {v13, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_28

    :cond_34
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v14

    invoke-virtual {v13, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_35

    move v2, v14

    goto :goto_26

    :cond_35
    move/from16 v2, p1

    :goto_26
    if-eqz v2, :cond_36

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v14

    invoke-virtual {v13, v2, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_27

    :cond_36
    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_27
    if-eqz v16, :cond_37

    invoke-virtual {v13, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_37
    :goto_28
    if-eqz v16, :cond_38

    add-int/lit8 v2, v19, 0x1

    move-object v9, v12

    goto :goto_29

    :cond_38
    move-object v9, v12

    move/from16 v2, v19

    :goto_29
    move/from16 v12, p1

    goto/16 :goto_1f

    :cond_39
    :goto_2a
    if-ge v15, v11, :cond_3a

    invoke-virtual {v10, v15}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x3f

    if-ne v1, v2, :cond_3a

    const/16 v1, 0x23

    invoke-static {v10, v1, v15, v11}, Lokhttp3/internal/Util;->delimiterOffset(Ljava/lang/String;CII)I

    move-result v12

    sget-object v1, Lokhttp3/HttpUrl;->HEX_DIGITS:[C

    add-int/lit8 v2, v15, 0x1

    const-string v4, " \"\'<>#"

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/16 v9, 0xd0

    move-object/from16 v1, p2

    move v3, v12

    invoke-static/range {v1 .. v9}, Lkotlin/Result$Companion;->canonicalize$okhttp$default(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result$Companion;->toQueryNamesAndValues$okhttp(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v0, Lokhttp3/HttpUrl$Builder;->encodedQueryNamesAndValues:Ljava/util/ArrayList;

    move v15, v12

    :cond_3a
    if-ge v15, v11, :cond_3b

    invoke-virtual {v10, v15}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x23

    if-ne v1, v2, :cond_3b

    sget-object v1, Lokhttp3/HttpUrl;->HEX_DIGITS:[C

    add-int/lit8 v2, v15, 0x1

    const-string v4, ""

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/16 v9, 0xb0

    move-object/from16 v1, p2

    move v3, v11

    invoke-static/range {v1 .. v9}, Lkotlin/Result$Companion;->canonicalize$okhttp$default(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lokhttp3/HttpUrl$Builder;->encodedFragment:Ljava/lang/String;

    :cond_3b
    return-void

    :cond_3c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid URL host: \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v12}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3d
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    if-le v0, v1, :cond_3e

    invoke-static {v10, v1}, Lkotlin/text/StringsKt___StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "..."

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2b

    :cond_3e
    move-object v0, v10

    :goto_2b
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Expected URL scheme \'http\' or \'https\' but no scheme was found for "

    invoke-static {v2, v0}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final toString()Ljava/lang/String;
    .locals 8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lokhttp3/HttpUrl$Builder;->scheme:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "://"

    goto :goto_0

    :cond_0
    const-string v1, "//"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lokhttp3/HttpUrl$Builder;->encodedUsername:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lez v1, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    const/16 v4, 0x3a

    if-nez v1, :cond_3

    iget-object v1, p0, Lokhttp3/HttpUrl$Builder;->encodedPassword:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    move v1, v3

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    if-eqz v1, :cond_6

    :cond_3
    iget-object v1, p0, Lokhttp3/HttpUrl$Builder;->encodedUsername:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lokhttp3/HttpUrl$Builder;->encodedPassword:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4

    move v1, v3

    goto :goto_3

    :cond_4
    move v1, v2

    :goto_3
    if-eqz v1, :cond_5

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lokhttp3/HttpUrl$Builder;->encodedPassword:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_6
    iget-object v1, p0, Lokhttp3/HttpUrl$Builder;->host:Ljava/lang/String;

    const/4 v5, 0x2

    if-eqz v1, :cond_9

    invoke-static {v1, v4, v2, v2, v5}, Lkotlin/text/StringsKt__StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZI)I

    move-result v1

    if-ltz v1, :cond_7

    goto :goto_4

    :cond_7
    move v3, v2

    :goto_4
    if-eqz v3, :cond_8

    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lokhttp3/HttpUrl$Builder;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5

    :cond_8
    iget-object v1, p0, Lokhttp3/HttpUrl$Builder;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_9
    :goto_5
    iget v1, p0, Lokhttp3/HttpUrl$Builder;->port:I

    const/4 v3, -0x1

    if-ne v1, v3, :cond_a

    iget-object v6, p0, Lokhttp3/HttpUrl$Builder;->scheme:Ljava/lang/String;

    if-eqz v6, :cond_d

    :cond_a
    if-eq v1, v3, :cond_b

    goto :goto_6

    :cond_b
    sget-object v1, Lokhttp3/HttpUrl;->HEX_DIGITS:[C

    iget-object v1, p0, Lokhttp3/HttpUrl$Builder;->scheme:Ljava/lang/String;

    invoke-static {v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v1}, Lkotlin/Result$Companion;->defaultPort(Ljava/lang/String;)I

    move-result v1

    :goto_6
    iget-object v3, p0, Lokhttp3/HttpUrl$Builder;->scheme:Ljava/lang/String;

    if-eqz v3, :cond_c

    sget-object v6, Lokhttp3/HttpUrl;->HEX_DIGITS:[C

    invoke-static {v3}, Lkotlin/Result$Companion;->defaultPort(Ljava/lang/String;)I

    move-result v3

    if-eq v1, v3, :cond_d

    :cond_c
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_d
    sget-object v1, Lokhttp3/HttpUrl;->HEX_DIGITS:[C

    iget-object v1, p0, Lokhttp3/HttpUrl$Builder;->encodedPathSegments:Ljava/util/ArrayList;

    const-string v3, "<this>"

    invoke-static {v1, v3}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v4, v2

    :goto_7
    if-ge v4, v3, :cond_e

    const/16 v6, 0x2f

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_e
    iget-object v1, p0, Lokhttp3/HttpUrl$Builder;->encodedQueryNamesAndValues:Ljava/util/ArrayList;

    if-eqz v1, :cond_13

    const/16 v1, 0x3f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v1, Lokhttp3/HttpUrl;->HEX_DIGITS:[C

    iget-object v1, p0, Lokhttp3/HttpUrl$Builder;->encodedQueryNamesAndValues:Ljava/util/ArrayList;

    invoke-static {v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v2, v3}, Loneid/c;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v2

    invoke-static {v2, v5}, Loneid/c;->step(Lkotlin/ranges/IntRange;I)Lkotlin/ranges/IntProgression;

    move-result-object v2

    iget v3, v2, Lkotlin/ranges/IntProgression;->first:I

    iget v4, v2, Lkotlin/ranges/IntProgression;->last:I

    iget v2, v2, Lkotlin/ranges/IntProgression;->step:I

    if-lez v2, :cond_f

    if-le v3, v4, :cond_10

    :cond_f
    if-gez v2, :cond_13

    if-gt v4, v3, :cond_13

    :cond_10
    :goto_8
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    add-int/lit8 v6, v3, 0x1

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-lez v3, :cond_11

    const/16 v7, 0x26

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_11
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_12

    const/16 v5, 0x3d

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_12
    if-eq v3, v4, :cond_13

    add-int/2addr v3, v2

    goto :goto_8

    :cond_13
    iget-object v1, p0, Lokhttp3/HttpUrl$Builder;->encodedFragment:Ljava/lang/String;

    if-eqz v1, :cond_14

    const/16 v1, 0x23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lokhttp3/HttpUrl$Builder;->encodedFragment:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_14
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "StringBuilder().apply(builderAction).toString()"

    invoke-static {p0, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
