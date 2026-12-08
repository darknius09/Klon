.class public abstract Lcom/transsion/hubsdk/core/os/TranThubUserHandle;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static getAll()V
    .locals 1

    sget-object v0, Lcom/transsion/hubsdk/os/TranUserHandle;->ALL:Landroid/os/UserHandle;

    return-void
.end method

.method public static getCurrent()V
    .locals 1

    sget-object v0, Lcom/transsion/hubsdk/os/TranUserHandle;->CURRENT:Landroid/os/UserHandle;

    return-void
.end method

.method public static isSystem()Z
    .locals 1

    invoke-static {}, Lcom/transsion/hubsdk/os/TranUserHandle;->isSystem()Z

    move-result v0

    return v0
.end method

.method public static myUserId()I
    .locals 1

    invoke-static {}, Lcom/transsion/hubsdk/os/TranUserHandle;->myUserId()I

    move-result v0

    return v0
.end method

.method public static of(I)Landroid/os/UserHandle;
    .locals 0

    invoke-static {p0}, Lcom/transsion/hubsdk/os/TranUserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    return-object p0
.end method
