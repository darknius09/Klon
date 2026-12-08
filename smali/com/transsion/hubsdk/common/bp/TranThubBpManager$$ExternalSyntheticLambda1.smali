.class public final synthetic Lcom/transsion/hubsdk/common/bp/TranThubBpManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/util/concurrent/TimeoutException;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/util/concurrent/TimeoutException;I)V
    .locals 0

    iput p3, p0, Lcom/transsion/hubsdk/common/bp/TranThubBpManager$$ExternalSyntheticLambda1;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/hubsdk/common/bp/TranThubBpManager$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/transsion/hubsdk/common/bp/TranThubBpManager$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/TimeoutException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lcom/transsion/hubsdk/common/bp/TranThubBpManager$$ExternalSyntheticLambda1;->$r8$classId:I

    iget-object v1, p0, Lcom/transsion/hubsdk/common/bp/TranThubBpManager$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/TimeoutException;

    iget-object p0, p0, Lcom/transsion/hubsdk/common/bp/TranThubBpManager$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v1}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->lambda$recordTimeout$2(Ljava/lang/String;Ljava/util/concurrent/TimeoutException;)V

    return-void

    :goto_0
    invoke-static {p0, v1}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->lambda$recordTimeout$3(Ljava/lang/String;Ljava/util/concurrent/TimeoutException;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
