.class public final synthetic Lcom/transsion/hubsdk/common/bp/TranThubBpManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/lang/Throwable;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/String;Landroid/os/RemoteException;)V
    .locals 0

    iput p1, p0, Lcom/transsion/hubsdk/common/bp/TranThubBpManager$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p2, p0, Lcom/transsion/hubsdk/common/bp/TranThubBpManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iput-object p3, p0, Lcom/transsion/hubsdk/common/bp/TranThubBpManager$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lcom/transsion/hubsdk/common/bp/TranThubBpManager$$ExternalSyntheticLambda0;->$r8$classId:I

    iget-object v1, p0, Lcom/transsion/hubsdk/common/bp/TranThubBpManager$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Throwable;

    iget-object p0, p0, Lcom/transsion/hubsdk/common/bp/TranThubBpManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v1}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->lambda$recordException$0(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :goto_0
    invoke-static {p0, v1}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->lambda$recordException$1(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
