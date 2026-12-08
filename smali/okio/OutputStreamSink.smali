.class public final Lokio/OutputStreamSink;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lokio/Sink;


# instance fields
.field public final synthetic $r8$classId:I

.field public final out:Ljava/lang/Object;

.field public final timeout:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;Lokio/SocketAsyncTimeout;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lokio/OutputStreamSink;->$r8$classId:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lokio/OutputStreamSink;->out:Ljava/lang/Object;

    iput-object p2, p0, Lokio/OutputStreamSink;->timeout:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lokio/SocketAsyncTimeout;Lokio/OutputStreamSink;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lokio/OutputStreamSink;->$r8$classId:I

    .line 2
    iput-object p1, p0, Lokio/OutputStreamSink;->out:Ljava/lang/Object;

    iput-object p2, p0, Lokio/OutputStreamSink;->timeout:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final close()V
    .locals 2

    iget v0, p0, Lokio/OutputStreamSink;->$r8$classId:I

    iget-object v1, p0, Lokio/OutputStreamSink;->out:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v1, Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    return-void

    :goto_0
    check-cast v1, Lokio/AsyncTimeout;

    iget-object p0, p0, Lokio/OutputStreamSink;->timeout:Ljava/lang/Object;

    check-cast p0, Lokio/Sink;

    invoke-virtual {v1}, Lokio/AsyncTimeout;->enter()V

    :try_start_0
    invoke-interface {p0}, Lokio/Sink;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Lokio/AsyncTimeout;->exit()Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 p0, 0x0

    invoke-virtual {v1, p0}, Lokio/AsyncTimeout;->newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_0
    move-exception p0

    :try_start_1
    invoke-virtual {v1}, Lokio/AsyncTimeout;->exit()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1, p0}, Lokio/AsyncTimeout;->newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p0

    :goto_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_2
    invoke-virtual {v1}, Lokio/AsyncTimeout;->exit()Z

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final flush()V
    .locals 2

    iget v0, p0, Lokio/OutputStreamSink;->$r8$classId:I

    iget-object v1, p0, Lokio/OutputStreamSink;->out:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v1, Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    return-void

    :goto_0
    check-cast v1, Lokio/AsyncTimeout;

    iget-object p0, p0, Lokio/OutputStreamSink;->timeout:Ljava/lang/Object;

    check-cast p0, Lokio/Sink;

    invoke-virtual {v1}, Lokio/AsyncTimeout;->enter()V

    :try_start_0
    invoke-interface {p0}, Lokio/Sink;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Lokio/AsyncTimeout;->exit()Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 p0, 0x0

    invoke-virtual {v1, p0}, Lokio/AsyncTimeout;->newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_0
    move-exception p0

    :try_start_1
    invoke-virtual {v1}, Lokio/AsyncTimeout;->exit()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1, p0}, Lokio/AsyncTimeout;->newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p0

    :goto_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_2
    invoke-virtual {v1}, Lokio/AsyncTimeout;->exit()Z

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final timeout()Lokio/Timeout;
    .locals 1

    iget v0, p0, Lokio/OutputStreamSink;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Lokio/OutputStreamSink;->timeout:Ljava/lang/Object;

    check-cast p0, Lokio/Timeout;

    return-object p0

    :goto_0
    iget-object p0, p0, Lokio/OutputStreamSink;->out:Ljava/lang/Object;

    check-cast p0, Lokio/AsyncTimeout;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    iget v0, p0, Lokio/OutputStreamSink;->$r8$classId:I

    const/16 v1, 0x29

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "sink("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lokio/OutputStreamSink;->out:Ljava/lang/Object;

    check-cast p0, Ljava/io/OutputStream;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "AsyncTimeout.sink("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lokio/OutputStreamSink;->timeout:Ljava/lang/Object;

    check-cast p0, Lokio/Sink;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final write(Lokio/Buffer;J)V
    .locals 11

    iget v0, p0, Lokio/OutputStreamSink;->$r8$classId:I

    iget-object v1, p0, Lokio/OutputStreamSink;->out:Ljava/lang/Object;

    iget-object p0, p0, Lokio/OutputStreamSink;->timeout:Ljava/lang/Object;

    const-wide/16 v2, 0x0

    const-string v4, "source"

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-static {p1, v4}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v5, p1, Lokio/Buffer;->size:J

    const-wide/16 v7, 0x0

    move-wide v9, p2

    invoke-static/range {v5 .. v10}, Loneid/a;->checkOffsetAndCount(JJJ)V

    :cond_0
    :goto_0
    cmp-long v0, p2, v2

    if-lez v0, :cond_1

    move-object v0, p0

    check-cast v0, Lokio/Timeout;

    invoke-virtual {v0}, Lokio/Timeout;->throwIfReached()V

    iget-object v0, p1, Lokio/Buffer;->head:Lokio/Segment;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    iget v4, v0, Lokio/Segment;->limit:I

    iget v5, v0, Lokio/Segment;->pos:I

    sub-int/2addr v4, v5

    int-to-long v4, v4

    invoke-static {p2, p3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    move-object v5, v1

    check-cast v5, Ljava/io/OutputStream;

    iget-object v6, v0, Lokio/Segment;->data:[B

    iget v7, v0, Lokio/Segment;->pos:I

    invoke-virtual {v5, v6, v7, v4}, Ljava/io/OutputStream;->write([BII)V

    iget v5, v0, Lokio/Segment;->pos:I

    add-int/2addr v5, v4

    iput v5, v0, Lokio/Segment;->pos:I

    int-to-long v6, v4

    sub-long/2addr p2, v6

    iget-wide v8, p1, Lokio/Buffer;->size:J

    sub-long/2addr v8, v6

    iput-wide v8, p1, Lokio/Buffer;->size:J

    iget v4, v0, Lokio/Segment;->limit:I

    if-ne v5, v4, :cond_0

    invoke-virtual {v0}, Lokio/Segment;->pop()Lokio/Segment;

    move-result-object v4

    iput-object v4, p1, Lokio/Buffer;->head:Lokio/Segment;

    invoke-static {v0}, Lokio/SegmentPool;->recycle(Lokio/Segment;)V

    goto :goto_0

    :cond_1
    return-void

    :goto_1
    invoke-static {p1, v4}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v5, p1, Lokio/Buffer;->size:J

    const-wide/16 v7, 0x0

    move-wide v9, p2

    invoke-static/range {v5 .. v10}, Loneid/a;->checkOffsetAndCount(JJJ)V

    :goto_2
    cmp-long v0, p2, v2

    if-lez v0, :cond_6

    iget-object v0, p1, Lokio/Buffer;->head:Lokio/Segment;

    move-wide v4, v2

    :goto_3
    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    const-wide/32 v6, 0x10000

    cmp-long v6, v4, v6

    if-gez v6, :cond_3

    iget v6, v0, Lokio/Segment;->limit:I

    iget v7, v0, Lokio/Segment;->pos:I

    sub-int/2addr v6, v7

    int-to-long v6, v6

    add-long/2addr v4, v6

    cmp-long v6, v4, p2

    if-ltz v6, :cond_2

    move-wide v4, p2

    goto :goto_4

    :cond_2
    iget-object v0, v0, Lokio/Segment;->next:Lokio/Segment;

    goto :goto_3

    :cond_3
    :goto_4
    move-object v0, v1

    check-cast v0, Lokio/AsyncTimeout;

    move-object v6, p0

    check-cast v6, Lokio/Sink;

    invoke-virtual {v0}, Lokio/AsyncTimeout;->enter()V

    :try_start_0
    invoke-interface {v6, p1, v4, v5}, Lokio/Sink;->write(Lokio/Buffer;J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Lokio/AsyncTimeout;->exit()Z

    move-result v6

    if-nez v6, :cond_4

    sub-long/2addr p2, v4

    goto :goto_2

    :cond_4
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Lokio/AsyncTimeout;->newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_6

    :catch_0
    move-exception p0

    :try_start_1
    invoke-virtual {v0}, Lokio/AsyncTimeout;->exit()Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_5

    :cond_5
    invoke-virtual {v0, p0}, Lokio/AsyncTimeout;->newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p0

    :goto_5
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_6
    invoke-virtual {v0}, Lokio/AsyncTimeout;->exit()Z

    throw p0

    :cond_6
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
