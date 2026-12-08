.class public final Lcom/transsion/hubsdk/core/os/TranThubUserHandleManager;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/os/ITranUserHandleManagerAdapter;


# virtual methods
.method public final getIdentifier()I
    .locals 0

    invoke-static {}, Lcom/transsion/hubsdk/os/TranUserHandle;->getIdentifier()I

    move-result p0

    return p0
.end method

.method public final getUserIdentifier(Landroid/os/UserHandle;)I
    .locals 0

    new-instance p0, Lcom/transsion/hubsdk/os/TranUserHandle;

    invoke-direct {p0}, Lcom/transsion/hubsdk/os/TranUserHandle;-><init>()V

    invoke-virtual {p0, p1}, Lcom/transsion/hubsdk/os/TranUserHandle;->getUserIdentifier(Landroid/os/UserHandle;)I

    move-result p0

    return p0
.end method
