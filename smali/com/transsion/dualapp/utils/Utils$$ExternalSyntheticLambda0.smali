.class public final synthetic Lcom/transsion/dualapp/utils/Utils$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/util/HashSet;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/dualapp/utils/Utils$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/dualapp/utils/Utils$$ExternalSyntheticLambda0;->f$0:Ljava/util/Set;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, Lcom/transsion/dualapp/utils/Utils$$ExternalSyntheticLambda0;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/dualapp/utils/Utils$$ExternalSyntheticLambda0;->f$0:Ljava/util/Set;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    check-cast p1, Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
