.class public final synthetic Lcom/transsion/hubsdk/core/os/TranThubUserManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/common/bp/TranTimeOutOrExceptionExecute$TimeOutAndExceptionRunnable;


# instance fields
.field public final synthetic f$0:Lcom/transsion/hubsdk/core/os/TranThubUserManager;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/hubsdk/core/os/TranThubUserManager;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/hubsdk/core/os/TranThubUserManager$$ExternalSyntheticLambda2;->f$0:Lcom/transsion/hubsdk/core/os/TranThubUserManager;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/transsion/hubsdk/core/os/TranThubUserManager$$ExternalSyntheticLambda2;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/transsion/hubsdk/core/os/TranThubUserManager$$ExternalSyntheticLambda2;->f$0:Lcom/transsion/hubsdk/core/os/TranThubUserManager;

    iget-boolean p0, p0, Lcom/transsion/hubsdk/core/os/TranThubUserManager$$ExternalSyntheticLambda2;->f$1:Z

    invoke-static {v0, p0}, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->$r8$lambda$t-o9q624ANgzWVk3paU_vJBTxUM(Lcom/transsion/hubsdk/core/os/TranThubUserManager;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
