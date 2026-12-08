.class public final Lcom/transsion/athena/aethna/anehat/athena;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/dynamicanimation/AnimationHandler$FrameCallbackScheduler;


# static fields
.field public static volatile a:Lcom/transsion/athena/aethna/anehat/athena;


# instance fields
.field public final b:Ljava/lang/Object;

.field public c:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/athena/aethna/anehat/athena;->b:Ljava/lang/Object;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/transsion/athena/aethna/anehat/aethna/athena;)V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lathena/athena/athena/athena/athena;

    invoke-direct {v0}, Lathena/athena/athena/athena/athena;-><init>()V

    iput-object v0, p0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    iput-object p1, p0, Lcom/transsion/athena/aethna/anehat/athena;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;Lokio/Options;)V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/athena/aethna/anehat/athena;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    return-void
.end method

.method public static varargs of([Ljava/lang/String;)Lcom/transsion/athena/aethna/anehat/athena;
    .locals 12

    :try_start_0
    array-length v0, p0

    new-array v0, v0, [Lokio/ByteString;

    new-instance v1, Lokio/Buffer;

    invoke-direct {v1}, Lokio/Buffer;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    array-length v4, p0

    if-ge v3, v4, :cond_7

    aget-object v4, p0, v3

    sget-object v5, Lcom/airbnb/lottie/parser/moshi/JsonReader;->REPLACEMENT_CHARS:[Ljava/lang/String;

    const/16 v6, 0x22

    invoke-virtual {v1, v6}, Lokio/Buffer;->writeByte(I)V

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    move v8, v2

    move v9, v8

    :goto_1
    if-ge v8, v7, :cond_5

    invoke-virtual {v4, v8}, Ljava/lang/String;->charAt(I)C

    move-result v10

    const/16 v11, 0x80

    if-ge v10, v11, :cond_0

    aget-object v10, v5, v10

    if-nez v10, :cond_2

    goto :goto_3

    :cond_0
    const/16 v11, 0x2028

    if-ne v10, v11, :cond_1

    const-string v10, "\\u2028"

    goto :goto_2

    :cond_1
    const/16 v11, 0x2029

    if-ne v10, v11, :cond_4

    const-string v10, "\\u2029"

    :cond_2
    :goto_2
    if-ge v9, v8, :cond_3

    invoke-virtual {v1, v4, v9, v8}, Lokio/Buffer;->writeUtf8(Ljava/lang/String;II)V

    :cond_3
    invoke-virtual {v1, v10}, Lokio/Buffer;->writeUtf8(Ljava/lang/String;)V

    add-int/lit8 v9, v8, 0x1

    :cond_4
    :goto_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_5
    if-ge v9, v7, :cond_6

    invoke-virtual {v1, v4, v9, v7}, Lokio/Buffer;->writeUtf8(Ljava/lang/String;II)V

    :cond_6
    invoke-virtual {v1, v6}, Lokio/Buffer;->writeByte(I)V

    invoke-virtual {v1}, Lokio/Buffer;->readByte()B

    iget-wide v4, v1, Lokio/Buffer;->size:J

    invoke-virtual {v1, v4, v5}, Lokio/Buffer;->readByteString(J)Lokio/ByteString;

    move-result-object v4

    aput-object v4, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_7
    new-instance v1, Lcom/transsion/athena/aethna/anehat/athena;

    invoke-virtual {p0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    invoke-static {v0}, Lokio/Options$Companion;->of([Lokio/ByteString;)Lokio/Options;

    move-result-object v0

    invoke-direct {v1, p0, v0}, Lcom/transsion/athena/aethna/anehat/athena;-><init>([Ljava/lang/String;Lokio/Options;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method


# virtual methods
.method public final c()V
    .locals 3

    iget-object p0, p0, Lcom/transsion/athena/aethna/anehat/athena;->b:Ljava/lang/Object;

    :try_start_0
    move-object v0, p0

    check-cast v0, Lcom/transsion/athena/aethna/anehat/aethna/athena;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "63D4BEBEBC7ABCA4BC6A796B6AB06B766A6C7D706B6B756F70B07B6F71A4A5AEBCB2D4BEBEBC6A69BCA4BC7A6B69B16A796B6AB06B767D72726A6C65B07B6F71BCB2D4BEBEBC6A7BBCA4BC7A6B7BB16A796B6AB06B767D72726A6C65B07B6F71BCB2D4BEBEBC6F69BCA4BC7A6B69B06B767D72726A6C65B07B6F71BCB2D4BEBEBC6F7BBCA4BC7A6B7BB06B767D72726A6C65B07B6F71BCB2D4BEBEBC7BBCA4BCAF726F777B6F7078AF68A8AF696E726F7D7A7B6F7078BCB2D4BEBEBC77BCA4BCAF726F777B6F7078AF68ADAF6B797B6C796ABCB2D4BEBEBC69BCA4BCAF7D6A7679707DAF7B76797B736E6F75706AAF68ACAF696E726F7D7ABCB2D4BEBEBC787BBCA4BC68AEAC7BBCB2D4BEBEBC787ABCA4BC68AEAC7ABCB2D4BEBEBC7879BCA4BC68AEAC79BCB2D4BEBEBC7568BCA4BC7D7C7B7A79787776757473AD71706F6EBCB2D4BEBEBC67BCA4BCABA7ADA899A99B9CAD9CA5A6AC9BAEABA9AEADAB99A9ACADA8A79D9D98A9AA9DBCD461D4D4"

    invoke-static {v0}, Loneid/c;->a(Ljava/lang/String;)[B

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_0
    :try_start_1
    array-length v2, v0

    if-ge v1, v2, :cond_1

    aget-byte v2, v0, v1

    int-to-char v2, v2

    rsub-int v2, v2, 0xde

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    move-object v0, v1

    :goto_1
    invoke-static {v0}, Lcom/transsion/athena/config/data/model/ehanat;->c(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    check-cast p0, Lcom/transsion/athena/aethna/anehat/aethna/athena;

    sget-object v0, Lcom/transsion/athena/config/data/model/ehanat;->j:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/transsion/athena/aethna/anehat/aethna/athena;->a(Ljava/lang/String;)V

    sget-object v0, Lcom/transsion/athena/config/data/model/ehanat;->m:[B

    iput-object v0, p0, Lcom/transsion/athena/aethna/anehat/aethna/athena;->b:[B

    goto :goto_2

    :catch_0
    move-exception v0

    :try_start_2
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    const-string v1, "initSDKConfig"

    invoke-static {v1, v0}, Lcom/transsion/ga/anateh;->a(Ljava/lang/String;Ljava/lang/Exception;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    check-cast p0, Lcom/transsion/athena/aethna/anehat/aethna/athena;

    sget-object v0, Lcom/transsion/athena/config/data/model/ehanat;->j:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/transsion/athena/aethna/anehat/aethna/athena;->a(Ljava/lang/String;)V

    sget-object v0, Lcom/transsion/athena/config/data/model/ehanat;->m:[B

    iput-object v0, p0, Lcom/transsion/athena/aethna/anehat/aethna/athena;->b:[B

    :goto_2
    return-void

    :catchall_0
    move-exception v0

    check-cast p0, Lcom/transsion/athena/aethna/anehat/aethna/athena;

    sget-object v1, Lcom/transsion/athena/config/data/model/ehanat;->j:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/transsion/athena/aethna/anehat/aethna/athena;->a(Ljava/lang/String;)V

    sget-object v1, Lcom/transsion/athena/config/data/model/ehanat;->m:[B

    iput-object v1, p0, Lcom/transsion/athena/aethna/anehat/aethna/athena;->b:[B

    throw v0
.end method

.method public final e()Landroid/util/Pair;
    .locals 4

    iget-object p0, p0, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast p0, Lathena/athena/athena/athena/athena;

    iget-object p0, p0, Lathena/athena/athena/athena/athena;->b:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/athena/config/data/model/enatha;

    iget-object p0, p0, Lcom/transsion/athena/config/data/model/enatha;->l:Ljava/util/ArrayList;

    invoke-static {p0}, Loneid/c;->b(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    int-to-long v2, v2

    rem-long/2addr v0, v2

    long-to-int v0, v0

    new-instance v1, Landroid/util/Pair;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    invoke-direct {v1, v2, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :cond_0
    new-instance p0, Landroid/util/Pair;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v1, Lcom/transsion/athena/config/data/model/ehanat;->n:[B

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method public final postFrameCallback(Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;)V
    .locals 2

    iget-object p0, p0, Lcom/transsion/athena/aethna/anehat/athena;->b:Ljava/lang/Object;

    check-cast p0, Landroid/view/Choreographer;

    new-instance v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo$z1OoOnew$$ExternalSyntheticLambda0;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo$z1OoOnew$$ExternalSyntheticLambda0;-><init>(Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;I)V

    invoke-virtual {p0, v0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method
