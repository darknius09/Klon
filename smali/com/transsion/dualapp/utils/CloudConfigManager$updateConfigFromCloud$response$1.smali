.class public final Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$response$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic $url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$response$1;->$url:Ljava/lang/String;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$response$1;

    iget-object p0, p0, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$response$1;->$url:Ljava/lang/String;

    invoke-direct {p1, p0, p2}, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$response$1;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$response$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$response$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$response$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    sget-object v0, Lkotlin/coroutines/intrinsics/CoroutineSingletons;->COROUTINE_SUSPENDED:Lkotlin/coroutines/intrinsics/CoroutineSingletons;

    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$response$1;->$url:Ljava/lang/String;

    invoke-static {p0}, Loneid/a;->downloadJson(Ljava/lang/String;)Lokhttp3/Response;

    move-result-object p0

    return-object p0
.end method
