.class public final Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

.field public L$1:Lorg/json/JSONObject;

.field public label:I

.field public synthetic result:Ljava/lang/Object;

.field public final synthetic this$0:Lcom/transsion/dualapp/utils/CloudConfigManager;


# direct methods
.method public constructor <init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->this$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->label:I

    iget-object p1, p0, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->this$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    invoke-static {p1, p0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->access$updateConfigFromCloud(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
