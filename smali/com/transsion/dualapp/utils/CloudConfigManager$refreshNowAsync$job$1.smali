.class public final Lcom/transsion/dualapp/utils/CloudConfigManager$refreshNowAsync$job$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic $onUpdated:Lkotlin/jvm/functions/Function1;

.field public label:I

.field public final synthetic this$0:Lcom/transsion/dualapp/utils/CloudConfigManager;


# direct methods
.method public constructor <init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshNowAsync$job$1;->this$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    iput-object p2, p0, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshNowAsync$job$1;->$onUpdated:Lkotlin/jvm/functions/Function1;

    invoke-direct {p0, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshNowAsync$job$1;

    iget-object v0, p0, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshNowAsync$job$1;->this$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    iget-object p0, p0, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshNowAsync$job$1;->$onUpdated:Lkotlin/jvm/functions/Function1;

    invoke-direct {p1, v0, p0, p2}, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshNowAsync$job$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshNowAsync$job$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshNowAsync$job$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshNowAsync$job$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    sget-object v0, Lkotlin/coroutines/intrinsics/CoroutineSingletons;->COROUTINE_SUSPENDED:Lkotlin/coroutines/intrinsics/CoroutineSingletons;

    iget v1, p0, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshNowAsync$job$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    iput v2, p0, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshNowAsync$job$1;->label:I

    iget-object p1, p0, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshNowAsync$job$1;->this$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    invoke-static {p1, p0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->access$refreshIfNewVersion(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    :try_start_0
    iget-object p0, p0, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshNowAsync$job$1;->$onUpdated:Lkotlin/jvm/functions/Function1;

    if-eqz p0, :cond_4

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    :goto_1
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "refreshNowAsync callback error: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CloudConfigManager"

    invoke-static {p1, p0}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
