.class public final Lcom/transsion/ga/aethna;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lcom/transsion/ga/aethna;->$r8$classId:I

    iput-object p2, p0, Lcom/transsion/ga/aethna;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 5

    iget p1, p0, Lcom/transsion/ga/aethna;->$r8$classId:I

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/transsion/ga/aethna;->a:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_3

    :pswitch_0
    :try_start_0
    move-object p0, v1

    check-cast p0, Lcom/transsion/ga/AthenaAnalytics;

    sget p1, Lcom/transsion/athena/aidl/AthenaTrackService$athena;->$r8$clinit:I

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "com.transsion.athena.IAthenaTrackInterface"

    invoke-interface {p2, p1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object p1

    if-eqz p1, :cond_1

    instance-of v0, p1, Lcom/transsion/athena/athena;

    if-eqz v0, :cond_1

    move-object v0, p1

    check-cast v0, Lcom/transsion/athena/athena;

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/transsion/athena/athena$athena$athena;

    invoke-direct {v0, p2}, Lcom/transsion/athena/athena$athena$athena;-><init>(Landroid/os/IBinder;)V

    :goto_0
    iput-object v0, p0, Lcom/transsion/ga/AthenaAnalytics;->o:Lcom/transsion/athena/athena;

    move-object p0, v1

    check-cast p0, Lcom/transsion/ga/AthenaAnalytics;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/transsion/ga/AthenaAnalytics;->p:Z

    const-string p0, "AthenaTrackService onServiceConnected"

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;)V

    move-object p0, v1

    check-cast p0, Lcom/transsion/ga/AthenaAnalytics;

    iget-object p0, p0, Lcom/transsion/ga/AthenaAnalytics;->q:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/transsion/athena/data/TrackDataWrapper;

    iget-object p2, p1, Lcom/transsion/athena/data/TrackDataWrapper;->b:Lcom/transsion/athena/data/TrackData;

    invoke-virtual {p2}, Lcom/transsion/athena/data/TrackData;->c()I

    move-result p2

    const/high16 v0, 0x80000

    if-ge p2, v0, :cond_3

    move-object p2, v1

    check-cast p2, Lcom/transsion/ga/AthenaAnalytics;

    iget-object v0, p1, Lcom/transsion/athena/data/TrackDataWrapper;->a:Ljava/lang/String;

    if-nez v0, :cond_2

    const-string v0, ""

    :cond_2
    iget-object v2, p1, Lcom/transsion/athena/data/TrackDataWrapper;->b:Lcom/transsion/athena/data/TrackData;

    iget-wide v3, p1, Lcom/transsion/athena/data/TrackDataWrapper;->c:J

    invoke-virtual {p2, v0, v2, v3, v4}, Lcom/transsion/ga/AthenaAnalytics;->c(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V

    goto :goto_1

    :cond_3
    const-string p1, "TrackData size is too large, ignored !!"

    invoke-static {p1}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    check-cast v1, Lcom/transsion/ga/AthenaAnalytics;

    iget-object p0, v1, Lcom/transsion/ga/AthenaAnalytics;->q:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :goto_2
    return-void

    :goto_3
    check-cast v1, Lcom/hoffnung/tpms_sdk/TPMSDelegator;

    sget p1, Lcom/hoffnung/external/ITpmsProxy$Stub;->$r8$clinit:I

    if-nez p2, :cond_5

    goto :goto_4

    :cond_5
    const-string p1, "com.hoffnung.external.ITpmsProxy"

    invoke-interface {p2, p1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object p1

    if-eqz p1, :cond_6

    instance-of v0, p1, Lcom/hoffnung/external/ITpmsProxy;

    if-eqz v0, :cond_6

    move-object v0, p1

    check-cast v0, Lcom/hoffnung/external/ITpmsProxy;

    goto :goto_4

    :cond_6
    new-instance v0, Lcom/hoffnung/external/ITpmsProxy$Stub$Proxy;

    invoke-direct {v0, p2}, Lcom/hoffnung/external/ITpmsProxy$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    :goto_4
    iput-object v0, v1, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->iTpmsProxy:Ljava/lang/Object;

    iget-object p1, v1, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->mHandler:Ljava/lang/Object;

    check-cast p1, Landroid/os/Handler;

    new-instance p2, Landroidx/lifecycle/LiveData$1;

    const/16 v0, 0xa

    invoke-direct {p2, v0, p0}, Landroidx/lifecycle/LiveData$1;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    iget p1, p0, Lcom/transsion/ga/aethna;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/ga/aethna;->a:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/transsion/ga/AthenaAnalytics;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/transsion/ga/AthenaAnalytics;->p:Z

    const-string p0, "AthenaTrackService onServiceDisconnected"

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;)V

    return-void

    :goto_0
    check-cast p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->iTpmsProxy:Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
