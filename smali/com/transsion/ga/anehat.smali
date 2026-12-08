.class public final Lcom/transsion/ga/anehat;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# instance fields
.field public final synthetic $r8$classId:I

.field public a:Z


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/ga/anehat;->$r8$classId:I

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/transsion/ga/anehat;->a:Z

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    iget v0, p0, Lcom/transsion/ga/anehat;->$r8$classId:I

    const/4 v1, 0x0

    const-string v2, "android.net.conn.CONNECTIVITY_CHANGE"

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_3

    :pswitch_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean p2, p0, Lcom/transsion/ga/anehat;->a:Z

    if-eqz p2, :cond_0

    iput-boolean v1, p0, Lcom/transsion/ga/anehat;->a:Z

    goto/16 :goto_2

    :cond_0
    :try_start_0
    invoke-static {p1}, Loneid/a;->c(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_7

    invoke-static {p1}, Loneid/c;->c(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_7

    sget-object p0, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    if-eqz p0, :cond_2

    sget-object p0, Lcom/transsion/ga/AthenaAnalytics;->c:Lcom/transsion/ga/AthenaAnalytics;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget p1, Lcom/transsion/ga/AthenaAnalytics;->b:I

    const/4 p2, 0x3

    if-eq p1, p2, :cond_1

    invoke-static {}, Lcom/transsion/ga/AthenaAnalytics;->g()Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    sget p1, Lcom/transsion/ga/AthenaAnalytics;->f:I

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/transsion/ga/AthenaAnalytics;->e()Lcom/transsion/athena/enatha/athena;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/transsion/ga/AthenaAnalytics;->e()Lcom/transsion/athena/enatha/athena;

    move-result-object p0

    invoke-virtual {p0}, Lcom/transsion/athena/enatha/athena;->d()V

    :cond_2
    :goto_0
    invoke-static {}, Lcom/transsion/ga/AthenaAnalytics;->f()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    goto :goto_1

    :cond_3
    const-string p0, "android.location.PROVIDERS_CHANGED"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const-string p0, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {p1, p0}, Lcom/transsion/athena/taaneh/anehat;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-static {p1, p0}, Lcom/transsion/athena/taaneh/anehat;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_7

    :cond_4
    :try_start_1
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "location"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/location/LocationManager;

    const-string p1, "gps"

    invoke-virtual {p0, p1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, "network"

    invoke-virtual {p0, p1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_7

    :cond_5
    const/16 p0, 0x270f

    int-to-long p0, p0

    invoke-static {p0, p1}, Lcom/transsion/ga/AthenaAnalytics;->getInstance(J)Lcom/transsion/ga/AthenaAnalytics;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/transsion/ga/AthenaAnalytics;->g()Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_2

    :cond_6
    sget p1, Lcom/transsion/ga/AthenaAnalytics;->f:I

    if-nez p1, :cond_7

    invoke-virtual {p0}, Lcom/transsion/ga/AthenaAnalytics;->e()Lcom/transsion/athena/enatha/athena;

    move-result-object p1

    if-eqz p1, :cond_7

    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    const/16 p2, 0x1f6

    iput p2, p1, Landroid/os/Message;->what:I

    invoke-virtual {p0}, Lcom/transsion/ga/AthenaAnalytics;->e()Lcom/transsion/athena/enatha/athena;

    move-result-object p0

    const-wide/16 v0, 0xbb8

    invoke-virtual {p0, p1, v0, v1}, Lcom/transsion/athena/enatha/athena;->a(Landroid/os/Message;J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :goto_1
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_7
    :goto_2
    return-void

    :goto_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_9

    iget-boolean p2, p0, Lcom/transsion/ga/anehat;->a:Z

    if-eqz p2, :cond_8

    iput-boolean v1, p0, Lcom/transsion/ga/anehat;->a:Z

    goto :goto_4

    :cond_8
    :try_start_2
    invoke-static {p1}, Lcom/transsion/sdk/oneid/d;->d(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_9

    invoke-static {p1}, Lcom/transsion/sdk/oneid/e;->a(Landroid/content/Context;)Lcom/transsion/sdk/oneid/e;

    move-result-object p0

    invoke-virtual {p0}, Lcom/transsion/sdk/oneid/e;->e()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_4

    :catch_1
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_9
    :goto_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
