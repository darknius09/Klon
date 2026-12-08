.class public final Lcom/transsion/hubsdk/core/content/TranThubContext;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/content/ITranContextAdapter;


# virtual methods
.method public final registerReceiverAsUser(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;)Landroid/content/Intent;
    .locals 7

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static {p1}, Lcom/transsion/hubsdk/TranContext;->get(Landroid/content/Context;)Lcom/transsion/hubsdk/TranContext;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v6}, Lcom/transsion/hubsdk/TranContext;->registerReceiverAsUser(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method
