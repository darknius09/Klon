.class public final Lcom/transsion/json/m;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:I

.field public final b:Ljava/io/Reader;

.field public c:C

.field public d:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Ljava/io/StringReader;

    invoke-direct {v0, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0}, Ljava/io/Reader;->markSupported()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/BufferedReader;

    invoke-direct {p1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v0, p1

    :goto_0
    iput-object v0, p0, Lcom/transsion/json/m;->b:Ljava/io/Reader;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/transsion/json/m;->d:Z

    iput p1, p0, Lcom/transsion/json/m;->a:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Lcom/transsion/json/k;
    .locals 1

    new-instance v0, Lcom/transsion/json/k;

    .line 1
    invoke-static {p1}, Landroidx/constraintlayout/core/ArrayRow$$ExternalSyntheticOutline0;->m(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 2
    invoke-virtual {p0}, Lcom/transsion/json/m;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/transsion/json/k;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public final a()V
    .locals 2

    .line 9
    iget-boolean v0, p0, Lcom/transsion/json/m;->d:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/transsion/json/m;->a:I

    if-lez v0, :cond_0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/transsion/json/m;->a:I

    iput-boolean v1, p0, Lcom/transsion/json/m;->d:Z

    return-void

    :cond_0
    new-instance p0, Lcom/transsion/json/k;

    const-string v0, "Stepping back two steps is not supported"

    invoke-direct {p0, v0}, Lcom/transsion/json/k;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final b()C
    .locals 2

    iget-boolean v0, p0, Lcom/transsion/json/m;->d:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iput-boolean v1, p0, Lcom/transsion/json/m;->d:Z

    iget-char v0, p0, Lcom/transsion/json/m;->c:C

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/transsion/json/m;->a:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/transsion/json/m;->a:I

    :cond_0
    return v0

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/transsion/json/m;->b:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-gtz v0, :cond_2

    iput-char v1, p0, Lcom/transsion/json/m;->c:C

    return v1

    :cond_2
    iget v1, p0, Lcom/transsion/json/m;->a:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/transsion/json/m;->a:I

    int-to-char v0, v0

    iput-char v0, p0, Lcom/transsion/json/m;->c:C

    return v0

    :catch_0
    move-exception p0

    new-instance v0, Lcom/transsion/json/k;

    invoke-direct {v0, p0}, Lcom/transsion/json/k;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final c()C
    .locals 2

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/json/m;->b()C

    move-result v0

    if-eqz v0, :cond_1

    const/16 v1, 0x20

    if-le v0, v1, :cond_0

    :cond_1
    return v0
.end method

.method public final d()Ljava/io/Serializable;
    .locals 10

    invoke-virtual {p0}, Lcom/transsion/json/m;->c()C

    move-result v0

    const/16 v1, 0x22

    const/4 v2, 0x0

    const-string v3, ""

    const/4 v4, 0x1

    if-eq v0, v1, :cond_1e

    const/16 v1, 0x3b

    const/4 v5, 0x0

    const/16 v6, 0x2c

    const/16 v7, 0x28

    const/16 v8, 0x5b

    if-eq v0, v8, :cond_15

    const/16 v9, 0x7b

    if-eq v0, v9, :cond_9

    const/16 v9, 0x27

    if-eq v0, v9, :cond_1e

    if-eq v0, v7, :cond_15

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    :goto_0
    const/16 v6, 0x20

    if-lt v0, v6, :cond_0

    const-string v6, ",:]}/\\\"[{;=#"

    invoke-virtual {v6, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-gez v6, :cond_0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/transsion/json/m;->b()C

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/transsion/json/m;->a()V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_3

    :cond_1
    const-string p0, "true"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_4

    :cond_2
    const-string p0, "false"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_4

    :cond_3
    const-string p0, "null"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_4

    :cond_4
    move p0, v2

    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge p0, v1, :cond_6

    invoke-virtual {v0, p0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    move-result v3

    if-nez v3, :cond_5

    const/16 v3, 0x2d

    if-eq v1, v3, :cond_5

    const/16 v3, 0x2e

    if-eq v1, v3, :cond_5

    const/16 v3, 0x2b

    if-eq v1, v3, :cond_5

    const/16 v3, 0x65

    if-eq v1, v3, :cond_5

    const/16 v3, 0x45

    if-eq v1, v3, :cond_5

    goto :goto_2

    :cond_5
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_6
    move v2, v4

    :goto_2
    if-eqz v2, :cond_7

    new-instance v5, Lcom/transsion/json/n;

    invoke-direct {v5, v0}, Lcom/transsion/json/n;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :cond_7
    :goto_3
    move-object v5, v0

    :goto_4
    return-object v5

    :cond_8
    const-string v0, "Missing value"

    invoke-virtual {p0, v0}, Lcom/transsion/json/m;->a(Ljava/lang/String;)Lcom/transsion/json/k;

    move-result-object p0

    throw p0

    :cond_9
    invoke-virtual {p0}, Lcom/transsion/json/m;->a()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p0}, Lcom/transsion/json/m;->c()C

    move-result v2

    if-ne v2, v9, :cond_14

    :goto_5
    invoke-virtual {p0}, Lcom/transsion/json/m;->c()C

    move-result v2

    if-eqz v2, :cond_13

    const/16 v3, 0x7d

    if-eq v2, v3, :cond_12

    invoke-virtual {p0}, Lcom/transsion/json/m;->a()V

    invoke-virtual {p0}, Lcom/transsion/json/m;->d()Ljava/io/Serializable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/transsion/json/m;->c()C

    move-result v4

    const/16 v5, 0x3d

    if-ne v4, v5, :cond_a

    invoke-virtual {p0}, Lcom/transsion/json/m;->b()C

    move-result v4

    const/16 v5, 0x3e

    if-eq v4, v5, :cond_b

    invoke-virtual {p0}, Lcom/transsion/json/m;->a()V

    goto :goto_6

    :cond_a
    const/16 v5, 0x3a

    if-ne v4, v5, :cond_11

    :cond_b
    :goto_6
    invoke-virtual {p0}, Lcom/transsion/json/m;->d()Ljava/io/Serializable;

    move-result-object v4

    if-eqz v2, :cond_d

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c

    invoke-virtual {v0, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    :cond_c
    new-instance p0, Lcom/transsion/json/k;

    const-string v0, "Duplicate key \""

    const-string v1, "\""

    invoke-static {v0, v2, v1}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/transsion/json/k;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_d
    :goto_7
    invoke-virtual {p0}, Lcom/transsion/json/m;->c()C

    move-result v2

    if-eq v2, v6, :cond_f

    if-eq v2, v1, :cond_f

    if-ne v2, v3, :cond_e

    goto :goto_8

    :cond_e
    const-string v0, "Expected a \',\' or \'}\'"

    invoke-virtual {p0, v0}, Lcom/transsion/json/m;->a(Ljava/lang/String;)Lcom/transsion/json/k;

    move-result-object p0

    throw p0

    :cond_f
    invoke-virtual {p0}, Lcom/transsion/json/m;->c()C

    move-result v2

    if-ne v2, v3, :cond_10

    goto :goto_8

    :cond_10
    invoke-virtual {p0}, Lcom/transsion/json/m;->a()V

    goto :goto_5

    :cond_11
    const-string v0, "Expected a \':\' after a key"

    invoke-virtual {p0, v0}, Lcom/transsion/json/m;->a(Ljava/lang/String;)Lcom/transsion/json/k;

    move-result-object p0

    throw p0

    :cond_12
    :goto_8
    return-object v0

    :cond_13
    const-string v0, "A JSONObject text must end with \'}\'"

    invoke-virtual {p0, v0}, Lcom/transsion/json/m;->a(Ljava/lang/String;)Lcom/transsion/json/k;

    move-result-object p0

    throw p0

    :cond_14
    const-string v0, "A JSONObject text must begin with \'{\'"

    invoke-virtual {p0, v0}, Lcom/transsion/json/m;->a(Ljava/lang/String;)Lcom/transsion/json/k;

    move-result-object p0

    throw p0

    :cond_15
    invoke-virtual {p0}, Lcom/transsion/json/m;->a()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Lcom/transsion/json/m;->c()C

    move-result v2

    const/16 v3, 0x29

    const/16 v4, 0x5d

    if-ne v2, v8, :cond_16

    move v2, v4

    goto :goto_9

    :cond_16
    if-ne v2, v7, :cond_1d

    move v2, v3

    :goto_9
    invoke-virtual {p0}, Lcom/transsion/json/m;->c()C

    move-result v7

    if-ne v7, v4, :cond_17

    goto :goto_c

    :cond_17
    invoke-virtual {p0}, Lcom/transsion/json/m;->a()V

    invoke-virtual {p0}, Lcom/transsion/json/m;->c()C

    move-result v7

    invoke-virtual {p0}, Lcom/transsion/json/m;->a()V

    if-ne v7, v6, :cond_18

    move-object v7, v5

    goto :goto_a

    :cond_18
    invoke-virtual {p0}, Lcom/transsion/json/m;->d()Ljava/io/Serializable;

    move-result-object v7

    :goto_a
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/transsion/json/m;->c()C

    move-result v7

    if-eq v7, v3, :cond_1b

    if-eq v7, v6, :cond_1a

    if-eq v7, v1, :cond_1a

    if-ne v7, v4, :cond_19

    goto :goto_b

    :cond_19
    const-string v0, "Expected a \',\' or \']\'"

    invoke-virtual {p0, v0}, Lcom/transsion/json/m;->a(Ljava/lang/String;)Lcom/transsion/json/k;

    move-result-object p0

    throw p0

    :cond_1a
    invoke-virtual {p0}, Lcom/transsion/json/m;->c()C

    move-result v7

    if-ne v7, v4, :cond_17

    goto :goto_c

    :cond_1b
    :goto_b
    if-ne v2, v7, :cond_1c

    :goto_c
    return-object v0

    :cond_1c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Expected a \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/transsion/json/m;->a(Ljava/lang/String;)Lcom/transsion/json/k;

    move-result-object p0

    throw p0

    :cond_1d
    const-string v0, "A JSONArray text must start with \'[\'"

    invoke-virtual {p0, v0}, Lcom/transsion/json/m;->a(Ljava/lang/String;)Lcom/transsion/json/k;

    move-result-object p0

    throw p0

    :cond_1e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    :goto_d
    invoke-virtual {p0}, Lcom/transsion/json/m;->b()C

    move-result v5

    if-eqz v5, :cond_2c

    const/16 v6, 0xa

    if-eq v5, v6, :cond_2c

    const/16 v7, 0xd

    if-eq v5, v7, :cond_2c

    const/16 v8, 0x5c

    if-eq v5, v8, :cond_1f

    if-ne v5, v0, :cond_2b

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1f
    invoke-virtual {p0}, Lcom/transsion/json/m;->b()C

    move-result v5

    const/16 v8, 0x62

    if-eq v5, v8, :cond_2a

    const/16 v8, 0x66

    if-eq v5, v8, :cond_29

    const/16 v8, 0x6e

    if-eq v5, v8, :cond_28

    const/16 v6, 0x72

    if-eq v5, v6, :cond_27

    const/16 v6, 0x78

    if-eq v5, v6, :cond_22

    const/16 v6, 0x74

    if-eq v5, v6, :cond_21

    const/16 v6, 0x75

    if-eq v5, v6, :cond_20

    goto :goto_11

    :cond_20
    const/4 v5, 0x4

    goto :goto_e

    :cond_21
    const/16 v5, 0x9

    goto :goto_11

    :cond_22
    const/4 v5, 0x2

    :goto_e
    if-nez v5, :cond_23

    move-object v5, v3

    goto :goto_10

    :cond_23
    new-array v6, v5, [C

    iget-boolean v7, p0, Lcom/transsion/json/m;->d:Z

    if-eqz v7, :cond_24

    iput-boolean v2, p0, Lcom/transsion/json/m;->d:Z

    iget-char v7, p0, Lcom/transsion/json/m;->c:C

    aput-char v7, v6, v2

    move v7, v4

    goto :goto_f

    :cond_24
    move v7, v2

    :goto_f
    if-ge v7, v5, :cond_25

    :try_start_0
    iget-object v8, p0, Lcom/transsion/json/m;->b:Ljava/io/Reader;

    sub-int v9, v5, v7

    invoke-virtual {v8, v6, v7, v9}, Ljava/io/Reader;->read([CII)I

    move-result v8
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v9, -0x1

    if-eq v8, v9, :cond_25

    add-int/2addr v7, v8

    goto :goto_f

    :catch_0
    move-exception p0

    new-instance v0, Lcom/transsion/json/k;

    invoke-direct {v0, p0}, Lcom/transsion/json/k;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_25
    iget v8, p0, Lcom/transsion/json/m;->a:I

    add-int/2addr v8, v7

    iput v8, p0, Lcom/transsion/json/m;->a:I

    if-lt v7, v5, :cond_26

    add-int/lit8 v5, v5, -0x1

    aget-char v5, v6, v5

    iput-char v5, p0, Lcom/transsion/json/m;->c:C

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/lang/String;-><init>([C)V

    :goto_10
    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v5

    int-to-char v5, v5

    goto :goto_11

    :cond_26
    const-string v0, "Substring bounds error"

    invoke-virtual {p0, v0}, Lcom/transsion/json/m;->a(Ljava/lang/String;)Lcom/transsion/json/k;

    move-result-object p0

    throw p0

    :cond_27
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_d

    :cond_28
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_d

    :cond_29
    const/16 v5, 0xc

    goto :goto_11

    :cond_2a
    const/16 v5, 0x8

    :cond_2b
    :goto_11
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_d

    :cond_2c
    const-string v0, "Unterminated string"

    invoke-virtual {p0, v0}, Lcom/transsion/json/m;->a(Ljava/lang/String;)Lcom/transsion/json/k;

    move-result-object p0

    throw p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " at character "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/transsion/json/m;->a:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
