.class public final Lcom/transsion/dualapp/utils/CloudConfigManager;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final Companion:Landroidx/transition/ViewUtilsBase;

.field public static volatile instance:Lcom/transsion/dualapp/utils/CloudConfigManager;


# instance fields
.field public configUpdateJob:Lkotlinx/coroutines/StandaloneCoroutine;

.field public final mArrayCache:Ljava/util/HashMap;

.field public final mContext:Landroid/content/Context;

.field public final mSetCache:Ljava/util/HashMap;

.field public volatile refreshJob:Lkotlinx/coroutines/StandaloneCoroutine;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroidx/transition/ViewUtilsBase;

    const/16 v1, 0x1c

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroidx/transition/ViewUtilsBase;-><init>(II)V

    sput-object v0, Lcom/transsion/dualapp/utils/CloudConfigManager;->Companion:Landroidx/transition/ViewUtilsBase;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/transsion/dualapp/utils/CloudConfigManager;->mSetCache:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/transsion/dualapp/utils/CloudConfigManager;->mArrayCache:Ljava/util/HashMap;

    sget-object v0, Lkotlinx/coroutines/Dispatchers;->IO:Lkotlinx/coroutines/scheduling/DefaultIoScheduler;

    sget-object v1, Lokhttp3/Cookie$Companion;->$$INSTANCE$3:Lokhttp3/Cookie$Companion;

    invoke-virtual {v0, v1}, Lkotlinx/coroutines/CoroutineDispatcher;->get(Lkotlin/coroutines/CoroutineContext$Key;)Lkotlin/coroutines/CoroutineContext$Element;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Lkotlinx/coroutines/JobImpl;

    invoke-direct {v1, v2}, Lkotlinx/coroutines/JobImpl;-><init>(Lkotlinx/coroutines/Job;)V

    invoke-static {v0, v1}, Loneid/c;->plus(Lkotlin/coroutines/CoroutineContext;Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    :goto_0
    new-instance v1, Lcom/transsion/dualapp/utils/CloudConfigManager$initCloudConfig$1;

    invoke-direct {v1, p0, v2}, Lcom/transsion/dualapp/utils/CloudConfigManager$initCloudConfig$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    sget-object v2, Lkotlin/coroutines/EmptyCoroutineContext;->INSTANCE:Lkotlin/coroutines/EmptyCoroutineContext;

    sget-object v3, Lkotlinx/coroutines/CoroutineStart;->DEFAULT:Lkotlinx/coroutines/CoroutineStart;

    const/4 v4, 0x1

    invoke-static {v0, v2, v4}, Loneid/c;->foldCopies(Lkotlin/coroutines/CoroutineContext;Lkotlin/coroutines/CoroutineContext;Z)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    sget-object v2, Lkotlinx/coroutines/Dispatchers;->Default:Lkotlinx/coroutines/scheduling/DefaultScheduler;

    if-eq v0, v2, :cond_1

    sget-object v5, Lokhttp3/Cookie$Companion;->$$INSTANCE$1:Lokhttp3/Cookie$Companion;

    invoke-interface {v0, v5}, Lkotlin/coroutines/CoroutineContext;->get(Lkotlin/coroutines/CoroutineContext$Key;)Lkotlin/coroutines/CoroutineContext$Element;

    move-result-object v5

    if-nez v5, :cond_1

    invoke-interface {v0, v2}, Lkotlin/coroutines/CoroutineContext;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    :cond_1
    sget-object v2, Lkotlinx/coroutines/CoroutineStart;->DEFAULT:Lkotlinx/coroutines/CoroutineStart;

    new-instance v2, Lkotlinx/coroutines/StandaloneCoroutine;

    invoke-direct {v2, v0, v4}, Lkotlinx/coroutines/StandaloneCoroutine;-><init>(Lkotlin/coroutines/CoroutineContext;Z)V

    invoke-virtual {v2, v3, v2, v1}, Lkotlinx/coroutines/AbstractCoroutine;->start(Lkotlinx/coroutines/CoroutineStart;Lkotlinx/coroutines/AbstractCoroutine;Lkotlin/jvm/functions/Function2;)V

    iput-object v2, p0, Lcom/transsion/dualapp/utils/CloudConfigManager;->configUpdateJob:Lkotlinx/coroutines/StandaloneCoroutine;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "getApplicationContext(...)"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/transsion/dualapp/utils/CloudConfigManager;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static final access$getDisableIconPkg(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)Ljava/io/Serializable;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lcom/transsion/dualapp/utils/CloudConfigManager$getDisableIconPkg$1;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDisableIconPkg$1;

    iget v1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDisableIconPkg$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDisableIconPkg$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDisableIconPkg$1;

    invoke-direct {v0, p0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager$getDisableIconPkg$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDisableIconPkg$1;->result:Ljava/lang/Object;

    sget-object v1, Lkotlin/coroutines/intrinsics/CoroutineSingletons;->COROUTINE_SUSPENDED:Lkotlin/coroutines/intrinsics/CoroutineSingletons;

    iget v2, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDisableIconPkg$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDisableIconPkg$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    iput-object p0, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDisableIconPkg$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    iput v3, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDisableIconPkg$1;->label:I

    invoke-virtual {p0, v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->awaitConfigUpdate(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    sget-object p1, Lcom/transsion/dualapp/StaticLists;->DISABLE_ICON_PKG:Ljava/util/ArrayList;

    const-string v0, "DISABLE_ICON_PKG"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "disable_icon_pkg"

    invoke-virtual {p0, v0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getCloudArrayPkg(Ljava/lang/String;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v1

    :goto_2
    return-object v1
.end method

.method public static final access$getDualMaybeSupportList(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualMaybeSupportList$1;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualMaybeSupportList$1;

    iget v1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualMaybeSupportList$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualMaybeSupportList$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualMaybeSupportList$1;

    invoke-direct {v0, p0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualMaybeSupportList$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualMaybeSupportList$1;->result:Ljava/lang/Object;

    sget-object v1, Lkotlin/coroutines/intrinsics/CoroutineSingletons;->COROUTINE_SUSPENDED:Lkotlin/coroutines/intrinsics/CoroutineSingletons;

    iget v2, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualMaybeSupportList$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualMaybeSupportList$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    iput-object p0, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualMaybeSupportList$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    iput v3, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualMaybeSupportList$1;->label:I

    invoke-virtual {p0, v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->awaitConfigUpdate(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    sget-object p1, Lcom/transsion/dualapp/StaticLists;->DUAL_MAYBE_SUPPORT_LIST:Ljava/util/TreeSet;

    const-string v0, "DUAL_MAYBE_SUPPORT_LIST"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dual_maybe_support_list"

    invoke-virtual {p0, v0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getCloudSetPkg(Ljava/lang/String;Ljava/util/TreeSet;)Ljava/util/Set;

    move-result-object v1

    :goto_2
    return-object v1
.end method

.method public static final access$getDualNotSupportedList(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)Ljava/io/Serializable;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualNotSupportedList$1;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualNotSupportedList$1;

    iget v1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualNotSupportedList$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualNotSupportedList$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualNotSupportedList$1;

    invoke-direct {v0, p0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualNotSupportedList$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualNotSupportedList$1;->result:Ljava/lang/Object;

    sget-object v1, Lkotlin/coroutines/intrinsics/CoroutineSingletons;->COROUTINE_SUSPENDED:Lkotlin/coroutines/intrinsics/CoroutineSingletons;

    iget v2, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualNotSupportedList$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualNotSupportedList$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    iput-object p0, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualNotSupportedList$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    iput v3, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualNotSupportedList$1;->label:I

    invoke-virtual {p0, v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->awaitConfigUpdate(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    sget-object p1, Lcom/transsion/dualapp/StaticLists;->DUAL_NOT_SUPPORTED_LIST:Ljava/util/ArrayList;

    const-string v0, "DUAL_NOT_SUPPORTED_LIST"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "a16_blacklist"

    invoke-virtual {p0, v0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getCloudArrayPkg(Ljava/lang/String;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v1

    :goto_2
    return-object v1
.end method

.method public static final access$getDualSupportList(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportList$1;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportList$1;

    iget v1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportList$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportList$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportList$1;

    invoke-direct {v0, p0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportList$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportList$1;->result:Ljava/lang/Object;

    sget-object v1, Lkotlin/coroutines/intrinsics/CoroutineSingletons;->COROUTINE_SUSPENDED:Lkotlin/coroutines/intrinsics/CoroutineSingletons;

    iget v2, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportList$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportList$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    iput-object p0, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportList$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    iput v3, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualSupportList$1;->label:I

    invoke-virtual {p0, v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->awaitConfigUpdate(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    sget-object p1, Lcom/transsion/dualapp/StaticLists;->DUAL_SUPPORT_LIST:Ljava/util/TreeSet;

    const-string v0, "DUAL_SUPPORT_LIST"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "a16_whitelist"

    invoke-virtual {p0, v0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getCloudSetPkg(Ljava/lang/String;Ljava/util/TreeSet;)Ljava/util/Set;

    move-result-object v1

    :goto_2
    return-object v1
.end method

.method public static final access$getGmsRelatedApps(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)Ljava/io/Serializable;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedApps$1;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedApps$1;

    iget v1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedApps$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedApps$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedApps$1;

    invoke-direct {v0, p0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedApps$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedApps$1;->result:Ljava/lang/Object;

    sget-object v1, Lkotlin/coroutines/intrinsics/CoroutineSingletons;->COROUTINE_SUSPENDED:Lkotlin/coroutines/intrinsics/CoroutineSingletons;

    iget v2, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedApps$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedApps$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    iput-object p0, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedApps$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    iput v3, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getGmsRelatedApps$1;->label:I

    invoke-virtual {p0, v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->awaitConfigUpdate(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    sget-object p1, Lcom/transsion/dualapp/StaticLists;->GMS_RELATED_APPS:Ljava/util/ArrayList;

    const-string v0, "GMS_RELATED_APPS"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gms_related_apps"

    invoke-virtual {p0, v0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getCloudArrayPkg(Ljava/lang/String;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v1

    :goto_2
    return-object v1
.end method

.method public static final access$getRequireGmsApps(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequireGmsApps$1;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequireGmsApps$1;

    iget v1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequireGmsApps$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequireGmsApps$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequireGmsApps$1;

    invoke-direct {v0, p0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequireGmsApps$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequireGmsApps$1;->result:Ljava/lang/Object;

    sget-object v1, Lkotlin/coroutines/intrinsics/CoroutineSingletons;->COROUTINE_SUSPENDED:Lkotlin/coroutines/intrinsics/CoroutineSingletons;

    iget v2, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequireGmsApps$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequireGmsApps$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    iput-object p0, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequireGmsApps$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    iput v3, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequireGmsApps$1;->label:I

    invoke-virtual {p0, v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->awaitConfigUpdate(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    sget-object p1, Lcom/transsion/dualapp/StaticLists;->REQUIRE_GMS_APPS:Ljava/util/TreeSet;

    const-string v0, "REQUIRE_GMS_APPS"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "require_gms_apps"

    invoke-virtual {p0, v0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getCloudSetPkg(Ljava/lang/String;Ljava/util/TreeSet;)Ljava/util/Set;

    move-result-object v1

    :goto_2
    return-object v1
.end method

.method public static final access$getRequiredAppList(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)Ljava/io/Serializable;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppList$1;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppList$1;

    iget v1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppList$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppList$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppList$1;

    invoke-direct {v0, p0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppList$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppList$1;->result:Ljava/lang/Object;

    sget-object v1, Lkotlin/coroutines/intrinsics/CoroutineSingletons;->COROUTINE_SUSPENDED:Lkotlin/coroutines/intrinsics/CoroutineSingletons;

    iget v2, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppList$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppList$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    iput-object p0, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppList$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    iput v3, v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getRequiredAppList$1;->label:I

    invoke-virtual {p0, v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->awaitConfigUpdate(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    sget-object p1, Lcom/transsion/dualapp/StaticLists;->REQUIRED_APP_LIST:Ljava/util/ArrayList;

    const-string v0, "REQUIRED_APP_LIST"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "required_app_list"

    invoke-virtual {p0, v0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getCloudArrayPkg(Ljava/lang/String;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v1

    :goto_2
    return-object v1
.end method

.method public static final access$refreshIfNewVersion(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 12

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "cloud json saved, length = "

    const-string v1, "event refresh download end, success = "

    instance-of v2, p1, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;

    if-eqz v2, :cond_0

    move-object v2, p1

    check-cast v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;

    iget v3, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;->label:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;

    invoke-direct {v2, p0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;->result:Ljava/lang/Object;

    sget-object v3, Lkotlin/coroutines/intrinsics/CoroutineSingletons;->COROUTINE_SUSPENDED:Lkotlin/coroutines/intrinsics/CoroutineSingletons;

    iget v4, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x3

    const/4 v9, 0x2

    const-string v10, "CloudConfigManager"

    if-eqz v4, :cond_4

    if-eq v4, v6, :cond_3

    if-eq v4, v9, :cond_2

    if-ne v4, v8, :cond_1

    iget-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;->L$1:Lorg/json/JSONObject;

    iget-object v2, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    :try_start_0
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_5

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    :try_start_1
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :cond_3
    iget-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    :try_start_2
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :cond_4
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    :try_start_3
    invoke-virtual {p0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->hasNetwork()Z

    move-result p1

    if-nez p1, :cond_5

    const-string p0, "refreshIfNewVersion skipped: no network"

    :goto_1
    invoke-static {v10, p0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :cond_5
    iput-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    iput v6, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;->label:I

    invoke-virtual {p0, v2}, Lcom/transsion/dualapp/utils/CloudConfigManager;->checkCloudConfigVersion(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_6

    goto/16 :goto_d

    :cond_6
    :goto_2
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_12

    iput-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    iput v9, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;->label:I

    invoke-virtual {p0, v2}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getCloudConfig(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_7

    goto/16 :goto_d

    :cond_7
    :goto_3
    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_8

    const-string p0, "refreshIfNewVersion, config is null"

    goto :goto_1

    :goto_4
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto/16 :goto_d

    :cond_8
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "event refresh, start download cloud config"

    invoke-static {v10, p1}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "A16ListJsonUrl"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v9, Lkotlinx/coroutines/Dispatchers;->IO:Lkotlinx/coroutines/scheduling/DefaultIoScheduler;

    new-instance v11, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$response$1;

    invoke-direct {v11, p1, v7}, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$response$1;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    iput-object v4, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;->L$1:Lorg/json/JSONObject;

    iput v8, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$refreshIfNewVersion$1;->label:I

    invoke-static {v9, v11, v2}, Loneid/c;->withContext(Lkotlinx/coroutines/scheduling/DefaultIoScheduler;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_9

    goto/16 :goto_d

    :cond_9
    move-object v2, p0

    move-object p0, v4

    :goto_5
    check-cast p1, Lokhttp3/Response;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x12c

    const/16 v4, 0xc8

    if-eqz p1, :cond_b

    iget v8, p1, Lokhttp3/Response;->code:I

    if-gt v4, v8, :cond_a

    if-ge v8, v1, :cond_a

    move v8, v6

    goto :goto_6

    :cond_a
    move v8, v5

    :goto_6
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    goto :goto_7

    :cond_b
    move-object v8, v7

    :goto_7
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ", code = "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_c

    iget v8, p1, Lokhttp3/Response;->code:I

    new-instance v9, Ljava/lang/Integer;

    invoke-direct {v9, v8}, Ljava/lang/Integer;-><init>(I)V

    goto :goto_8

    :cond_c
    move-object v9, v7

    :goto_8
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ", url = "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_d

    iget-object v8, p1, Lokhttp3/Response;->request:Lokhttp3/Request;

    if-eqz v8, :cond_d

    iget-object v8, v8, Lokhttp3/Request;->url:Ljava/lang/Object;

    check-cast v8, Lokhttp3/HttpUrl;

    goto :goto_9

    :cond_d
    move-object v8, v7

    :goto_9
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v3}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_11

    iget v3, p1, Lokhttp3/Response;->code:I

    if-gt v4, v3, :cond_e

    if-ge v3, v1, :cond_e

    move v1, v6

    goto :goto_a

    :cond_e
    move v1, v5

    :goto_a
    if-eqz v1, :cond_11

    iget-object p1, p1, Lokhttp3/Response;->body:Lokhttp3/ResponseBody;

    if-eqz p1, :cond_11

    move-object v1, p1

    check-cast v1, Lokhttp3/internal/http/RealResponseBody;

    iget-object v1, v1, Lokhttp3/internal/http/RealResponseBody;->source:Lokio/BufferedSource;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :try_start_4
    invoke-virtual {p1}, Lokhttp3/ResponseBody;->charset()Ljava/nio/charset/Charset;

    move-result-object p1

    invoke-static {v1, p1}, Lokhttp3/internal/Util;->readBomAsCharset(Lokio/BufferedSource;Ljava/nio/charset/Charset;)Ljava/nio/charset/Charset;

    move-result-object p1

    invoke-interface {v1, p1}, Lokio/BufferedSource;->readString(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    invoke-static {v1, v7}, Loneid/c;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    if-eqz p1, :cond_11

    iget-object v1, v2, Lcom/transsion/dualapp/utils/CloudConfigManager;->mContext:Landroid/content/Context;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    const-string v3, "mContext"

    if-eqz v1, :cond_10

    :try_start_6
    const-string v4, "cloud_version"

    const-string v8, "version"

    invoke-virtual {p0, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0, v1, v4}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    iget-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager;->mContext:Landroid/content/Context;

    if-eqz p0, :cond_f

    invoke-static {p0}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "cloud_json"

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v10, p0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager;->mSetCache:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    iget-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager;->mArrayCache:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    goto :goto_b

    :cond_f
    invoke-static {v3}, Loneid/c;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    throw v7

    :cond_10
    invoke-static {v3}, Loneid/c;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    throw v7
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catchall_0
    move-exception p0

    :try_start_7
    throw p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :catchall_1
    move-exception p1

    :try_start_8
    invoke-static {v1, p0}, Loneid/c;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    :cond_11
    :goto_b
    move v5, v6

    goto :goto_c

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "refreshIfNewVersion error: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v10, p0}, Loneid/c;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    :goto_c
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    :goto_d
    return-object v3
.end method

.method public static final access$updateConfigFromCloud(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 12

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "cloud json saved, length = "

    const-string v1, "download end, response = "

    instance-of v2, p1, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;

    if-eqz v2, :cond_0

    move-object v2, p1

    check-cast v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;

    iget v3, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->label:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;

    invoke-direct {v2, p0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->result:Ljava/lang/Object;

    sget-object v3, Lkotlin/coroutines/intrinsics/CoroutineSingletons;->COROUTINE_SUSPENDED:Lkotlin/coroutines/intrinsics/CoroutineSingletons;

    iget v4, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->label:I

    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x3

    const/4 v9, 0x2

    const-string v10, "CloudConfigManager"

    if-eqz v4, :cond_4

    if-eq v4, v6, :cond_3

    if-eq v4, v9, :cond_2

    if-ne v4, v8, :cond_1

    iget-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->L$1:Lorg/json/JSONObject;

    iget-object v2, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    :try_start_0
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    :try_start_1
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :cond_3
    iget-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    :try_start_2
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :cond_4
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    :try_start_3
    invoke-virtual {p0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->hasNetwork()Z

    move-result p1

    if-nez p1, :cond_5

    const-string p0, "updateConfigFromCloud skipped: no network"

    invoke-static {v10, p0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_5
    iput-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    iput v6, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->label:I

    invoke-virtual {p0, v2}, Lcom/transsion/dualapp/utils/CloudConfigManager;->checkCloudConfigVersion(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_6

    goto/16 :goto_6

    :cond_6
    :goto_1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_c

    iput-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    iput v9, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->label:I

    invoke-virtual {p0, v2}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getCloudConfig(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_7

    goto/16 :goto_6

    :cond_7
    :goto_2
    check-cast p1, Ljava/lang/String;

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "cloud has new version, start download cloud config"

    invoke-static {v10, p1}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "A16ListJsonUrl"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v9, Lkotlinx/coroutines/Dispatchers;->IO:Lkotlinx/coroutines/scheduling/DefaultIoScheduler;

    new-instance v11, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$response$1;

    invoke-direct {v11, p1, v7}, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$response$1;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    iput-object v4, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->L$1:Lorg/json/JSONObject;

    iput v8, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$updateConfigFromCloud$1;->label:I

    invoke-static {v9, v11, v2}, Loneid/c;->withContext(Lkotlinx/coroutines/scheduling/DefaultIoScheduler;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_8

    goto/16 :goto_6

    :cond_8
    move-object v2, p0

    move-object p0, v4

    :goto_3
    check-cast p1, Lokhttp3/Response;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_c

    iget v1, p1, Lokhttp3/Response;->code:I

    const/16 v3, 0xc8

    if-gt v3, v1, :cond_9

    const/16 v3, 0x12c

    if-ge v1, v3, :cond_9

    goto :goto_4

    :cond_9
    const/4 v6, 0x0

    :goto_4
    if-eqz v6, :cond_c

    iget-object p1, p1, Lokhttp3/Response;->body:Lokhttp3/ResponseBody;

    if-eqz p1, :cond_c

    move-object v1, p1

    check-cast v1, Lokhttp3/internal/http/RealResponseBody;

    iget-object v1, v1, Lokhttp3/internal/http/RealResponseBody;->source:Lokio/BufferedSource;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :try_start_4
    invoke-virtual {p1}, Lokhttp3/ResponseBody;->charset()Ljava/nio/charset/Charset;

    move-result-object p1

    invoke-static {v1, p1}, Lokhttp3/internal/Util;->readBomAsCharset(Lokio/BufferedSource;Ljava/nio/charset/Charset;)Ljava/nio/charset/Charset;

    move-result-object p1

    invoke-interface {v1, p1}, Lokio/BufferedSource;->readString(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    invoke-static {v1, v7}, Loneid/c;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    if-eqz p1, :cond_c

    iget-object v1, v2, Lcom/transsion/dualapp/utils/CloudConfigManager;->mContext:Landroid/content/Context;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    const-string v3, "mContext"

    if-eqz v1, :cond_b

    :try_start_6
    const-string v4, "cloud_version"

    const-string v6, "version"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0, v1, v4}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    iget-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager;->mContext:Landroid/content/Context;

    if-eqz p0, :cond_a

    invoke-static {p0}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "cloud_json"

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v10, p0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager;->mSetCache:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    iget-object p0, v2, Lcom/transsion/dualapp/utils/CloudConfigManager;->mArrayCache:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    goto :goto_5

    :cond_a
    invoke-static {v3}, Loneid/c;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    throw v7

    :cond_b
    invoke-static {v3}, Loneid/c;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    throw v7
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catchall_0
    move-exception p0

    :try_start_7
    throw p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :catchall_1
    move-exception p1

    :try_start_8
    invoke-static {v1, p0}, Loneid/c;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "initCloudConfig error: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v10, p0}, Loneid/c;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    :goto_5
    move-object v3, v5

    :goto_6
    return-object v3
.end method

.method public static final getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;
    .locals 2

    sget-object v0, Lcom/transsion/dualapp/utils/CloudConfigManager;->Companion:Landroidx/transition/ViewUtilsBase;

    const-string v1, "context"

    invoke-static {p0, v1}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lcom/transsion/dualapp/utils/CloudConfigManager;->instance:Lcom/transsion/dualapp/utils/CloudConfigManager;

    if-nez v1, :cond_1

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/transsion/dualapp/utils/CloudConfigManager;->instance:Lcom/transsion/dualapp/utils/CloudConfigManager;

    if-nez v1, :cond_0

    new-instance v1, Lcom/transsion/dualapp/utils/CloudConfigManager;

    invoke-direct {v1, p0}, Lcom/transsion/dualapp/utils/CloudConfigManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/transsion/dualapp/utils/CloudConfigManager;->instance:Lcom/transsion/dualapp/utils/CloudConfigManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_1
    :goto_0
    return-object v1
.end method


# virtual methods
.method public final awaitConfigUpdate(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v1, Lcom/transsion/dualapp/utils/CloudConfigManager$awaitConfigUpdate$1;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/transsion/dualapp/utils/CloudConfigManager$awaitConfigUpdate$1;

    iget v3, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$awaitConfigUpdate$1;->label:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$awaitConfigUpdate$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/transsion/dualapp/utils/CloudConfigManager$awaitConfigUpdate$1;

    invoke-direct {v2, v0, v1}, Lcom/transsion/dualapp/utils/CloudConfigManager$awaitConfigUpdate$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$awaitConfigUpdate$1;->result:Ljava/lang/Object;

    sget-object v3, Lkotlin/coroutines/intrinsics/CoroutineSingletons;->COROUTINE_SUSPENDED:Lkotlin/coroutines/intrinsics/CoroutineSingletons;

    iget v4, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$awaitConfigUpdate$1;->label:I

    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    const/4 v6, 0x1

    if-eqz v4, :cond_2

    if-ne v4, v6, :cond_1

    iget-wide v2, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$awaitConfigUpdate$1;->J$0:J

    invoke-static {v1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_10

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-object v0, v0, Lcom/transsion/dualapp/utils/CloudConfigManager;->configUpdateJob:Lkotlinx/coroutines/StandaloneCoroutine;

    if-eqz v0, :cond_25

    iput-wide v7, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$awaitConfigUpdate$1;->J$0:J

    iput v6, v2, Lcom/transsion/dualapp/utils/CloudConfigManager$awaitConfigUpdate$1;->label:I

    :cond_3
    invoke-virtual {v0}, Lkotlinx/coroutines/JobSupport;->getState$kotlinx_coroutines_core()Ljava/lang/Object;

    move-result-object v1

    instance-of v4, v1, Lkotlinx/coroutines/Incomplete;

    const/4 v9, 0x0

    if-nez v4, :cond_4

    move v1, v9

    goto :goto_1

    :cond_4
    invoke-virtual {v0, v1}, Lkotlinx/coroutines/JobSupport;->startInternal(Ljava/lang/Object;)I

    move-result v1

    if-ltz v1, :cond_3

    move v1, v6

    :goto_1
    sget-object v4, Lokhttp3/Cookie$Companion;->$$INSTANCE$3:Lokhttp3/Cookie$Companion;

    if-nez v1, :cond_6

    iget-object v0, v2, Lkotlin/coroutines/jvm/internal/ContinuationImpl;->_context:Lkotlin/coroutines/CoroutineContext;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v0, v4}, Lkotlin/coroutines/CoroutineContext;->get(Lkotlin/coroutines/CoroutineContext$Key;)Lkotlin/coroutines/CoroutineContext$Element;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_20

    invoke-interface {v0}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v1

    if-eqz v1, :cond_5

    goto/16 :goto_e

    :cond_5
    check-cast v0, Lkotlinx/coroutines/JobSupport;

    invoke-virtual {v0}, Lkotlinx/coroutines/JobSupport;->getCancellationException()Ljava/util/concurrent/CancellationException;

    move-result-object v0

    throw v0

    :cond_6
    new-instance v1, Lkotlinx/coroutines/CancellableContinuationImpl;

    invoke-static {v2}, Loneid/c;->intercepted(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v2

    invoke-direct {v1, v2}, Lkotlinx/coroutines/CancellableContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-virtual {v1}, Lkotlinx/coroutines/CancellableContinuationImpl;->installParentHandle()Lkotlinx/coroutines/DisposableHandle;

    move-result-object v2

    if-nez v2, :cond_7

    goto :goto_2

    :cond_7
    sget-object v10, Lkotlinx/coroutines/CancellableContinuationImpl;->_state$volatile$FU:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v10, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    instance-of v10, v10, Lkotlinx/coroutines/NotCompleted;

    xor-int/2addr v10, v6

    if-eqz v10, :cond_8

    invoke-interface {v2}, Lkotlinx/coroutines/DisposableHandle;->dispose()V

    sget-object v2, Lkotlinx/coroutines/NonDisposableHandle;->INSTANCE:Lkotlinx/coroutines/NonDisposableHandle;

    sget-object v10, Lkotlinx/coroutines/CancellableContinuationImpl;->_parentHandle$volatile$FU:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v10, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_8
    :goto_2
    new-instance v2, Lkotlinx/coroutines/InvokeOnCompletion;

    invoke-direct {v2, v6, v1}, Lkotlinx/coroutines/InvokeOnCompletion;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v9, v6, v2}, Lkotlinx/coroutines/JobSupport;->invokeOnCompletion(ZZLkotlinx/coroutines/JobNode;)Lkotlinx/coroutines/DisposableHandle;

    move-result-object v0

    new-instance v2, Lkotlinx/coroutines/InvokeOnCancel;

    invoke-direct {v2, v6, v0}, Lkotlinx/coroutines/InvokeOnCancel;-><init>(ILkotlinx/coroutines/DisposableHandle;)V

    :cond_9
    :goto_3
    sget-object v0, Lkotlinx/coroutines/CancellableContinuationImpl;->_state$volatile$FU:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    instance-of v10, v15, Lkotlinx/coroutines/Active;

    if-eqz v10, :cond_a

    invoke-virtual {v0, v1, v15, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto/16 :goto_7

    :cond_a
    instance-of v10, v15, Lkotlinx/coroutines/CancelHandler;

    const/4 v11, 0x0

    if-nez v10, :cond_24

    instance-of v10, v15, Lkotlinx/coroutines/CompletedExceptionally;

    if-eqz v10, :cond_d

    move-object v0, v15

    check-cast v0, Lkotlinx/coroutines/CompletedExceptionally;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v12, Lkotlinx/coroutines/CompletedExceptionally;->_handled$volatile$FU:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v12, v0, v9, v6}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v12

    if-eqz v12, :cond_c

    instance-of v12, v15, Lkotlinx/coroutines/CancelledContinuation;

    if-eqz v12, :cond_13

    if-eqz v10, :cond_b

    goto :goto_4

    :cond_b
    move-object v0, v11

    :goto_4
    if-eqz v0, :cond_f

    iget-object v11, v0, Lkotlinx/coroutines/CompletedExceptionally;->cause:Ljava/lang/Throwable;

    goto :goto_6

    :cond_c
    invoke-static {v2, v15}, Lkotlinx/coroutines/CancellableContinuationImpl;->multipleHandlersError(Lkotlinx/coroutines/CancelHandler;Ljava/lang/Object;)V

    throw v11

    :cond_d
    instance-of v10, v15, Lkotlinx/coroutines/CompletedContinuation;

    if-eqz v10, :cond_12

    move-object v10, v15

    check-cast v10, Lkotlinx/coroutines/CompletedContinuation;

    iget-object v12, v10, Lkotlinx/coroutines/CompletedContinuation;->cancelHandler:Lkotlinx/coroutines/CancelHandler;

    if-nez v12, :cond_11

    iget-object v12, v10, Lkotlinx/coroutines/CompletedContinuation;->cancelCause:Ljava/lang/Throwable;

    if-eqz v12, :cond_e

    move v13, v6

    goto :goto_5

    :cond_e
    move v13, v9

    :goto_5
    if-eqz v13, :cond_10

    move-object v11, v12

    :cond_f
    :goto_6
    invoke-virtual {v1, v2, v11}, Lkotlinx/coroutines/CancellableContinuationImpl;->callCancelHandler(Lkotlinx/coroutines/CancelHandler;Ljava/lang/Throwable;)V

    goto :goto_7

    :cond_10
    const/16 v12, 0x1d

    invoke-static {v10, v2, v11, v12}, Lkotlinx/coroutines/CompletedContinuation;->copy$default(Lkotlinx/coroutines/CompletedContinuation;Lkotlinx/coroutines/CancelHandler;Ljava/util/concurrent/CancellationException;I)Lkotlinx/coroutines/CompletedContinuation;

    move-result-object v10

    invoke-virtual {v0, v1, v15, v10}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_7

    :cond_11
    invoke-static {v2, v15}, Lkotlinx/coroutines/CancellableContinuationImpl;->multipleHandlersError(Lkotlinx/coroutines/CancelHandler;Ljava/lang/Object;)V

    throw v11

    :cond_12
    new-instance v14, Lkotlinx/coroutines/CompletedContinuation;

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x1c

    move-object v10, v14

    move-object v11, v15

    move-object v12, v2

    move-object v9, v14

    move-object/from16 v14, v16

    move-object v6, v15

    move/from16 v15, v17

    invoke-direct/range {v10 .. v15}, Lkotlinx/coroutines/CompletedContinuation;-><init>(Ljava/lang/Object;Lkotlinx/coroutines/CancelHandler;Lkotlin/jvm/functions/Function1;Ljava/util/concurrent/CancellationException;I)V

    invoke-virtual {v0, v1, v6, v9}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    :cond_13
    :goto_7
    invoke-virtual {v1}, Lkotlinx/coroutines/CancellableContinuationImpl;->isReusable()Z

    move-result v0

    :cond_14
    sget-object v2, Lkotlinx/coroutines/CancellableContinuationImpl;->_decisionAndIndex$volatile$FU:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v6

    shr-int/lit8 v9, v6, 0x1d

    const/4 v10, 0x2

    if-eqz v9, :cond_16

    if-ne v9, v10, :cond_15

    const/4 v2, 0x0

    goto :goto_8

    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Already suspended"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_16
    const v9, 0x1fffffff

    and-int/2addr v9, v6

    const/high16 v11, 0x20000000

    add-int/2addr v9, v11

    invoke-virtual {v2, v1, v6, v9}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_14

    const/4 v2, 0x1

    :goto_8
    if-eqz v2, :cond_19

    sget-object v2, Lkotlinx/coroutines/CancellableContinuationImpl;->_parentHandle$volatile$FU:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/DisposableHandle;

    if-nez v2, :cond_17

    invoke-virtual {v1}, Lkotlinx/coroutines/CancellableContinuationImpl;->installParentHandle()Lkotlinx/coroutines/DisposableHandle;

    :cond_17
    if-eqz v0, :cond_18

    invoke-virtual {v1}, Lkotlinx/coroutines/CancellableContinuationImpl;->releaseClaimedReusableContinuation$kotlinx_coroutines_core()V

    :cond_18
    sget-object v0, Lkotlin/coroutines/intrinsics/CoroutineSingletons;->COROUTINE_SUSPENDED:Lkotlin/coroutines/intrinsics/CoroutineSingletons;

    goto :goto_c

    :cond_19
    if-eqz v0, :cond_1a

    invoke-virtual {v1}, Lkotlinx/coroutines/CancellableContinuationImpl;->releaseClaimedReusableContinuation$kotlinx_coroutines_core()V

    :cond_1a
    sget-object v0, Lkotlinx/coroutines/CancellableContinuationImpl;->_state$volatile$FU:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Lkotlinx/coroutines/CompletedExceptionally;

    if-nez v2, :cond_22

    iget v2, v1, Lkotlinx/coroutines/DispatchedTask;->resumeMode:I

    const/4 v9, 0x1

    if-eq v2, v9, :cond_1c

    if-ne v2, v10, :cond_1b

    goto :goto_9

    :cond_1b
    const/4 v6, 0x0

    goto :goto_a

    :cond_1c
    :goto_9
    move v6, v9

    :goto_a
    if-eqz v6, :cond_1e

    iget-object v2, v1, Lkotlinx/coroutines/CancellableContinuationImpl;->context:Lkotlin/coroutines/CoroutineContext;

    invoke-interface {v2, v4}, Lkotlin/coroutines/CoroutineContext;->get(Lkotlin/coroutines/CoroutineContext$Key;)Lkotlin/coroutines/CoroutineContext$Element;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/Job;

    if-eqz v2, :cond_1e

    invoke-interface {v2}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v4

    if-eqz v4, :cond_1d

    goto :goto_b

    :cond_1d
    check-cast v2, Lkotlinx/coroutines/JobSupport;

    invoke-virtual {v2}, Lkotlinx/coroutines/JobSupport;->getCancellationException()Ljava/util/concurrent/CancellationException;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lkotlinx/coroutines/CancellableContinuationImpl;->cancelCompletedResult$kotlinx_coroutines_core(Ljava/lang/Object;Ljava/util/concurrent/CancellationException;)V

    throw v2

    :cond_1e
    :goto_b
    invoke-virtual {v1, v0}, Lkotlinx/coroutines/CancellableContinuationImpl;->getSuccessfulResult$kotlinx_coroutines_core(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_c
    sget-object v1, Lkotlin/coroutines/intrinsics/CoroutineSingletons;->COROUTINE_SUSPENDED:Lkotlin/coroutines/intrinsics/CoroutineSingletons;

    if-ne v0, v1, :cond_1f

    goto :goto_d

    :cond_1f
    move-object v0, v5

    :goto_d
    if-ne v0, v1, :cond_20

    goto :goto_f

    :cond_20
    :goto_e
    move-object v0, v5

    :goto_f
    if-ne v0, v3, :cond_21

    return-object v3

    :cond_21
    move-wide v2, v7

    :goto_10
    move-wide v7, v2

    goto :goto_11

    :cond_22
    check-cast v0, Lkotlinx/coroutines/CompletedExceptionally;

    iget-object v0, v0, Lkotlinx/coroutines/CompletedExceptionally;->cause:Ljava/lang/Throwable;

    throw v0

    :cond_23
    const/4 v6, 0x1

    const/4 v9, 0x0

    goto/16 :goto_3

    :cond_24
    move-object v6, v15

    invoke-static {v2, v6}, Lkotlinx/coroutines/CancellableContinuationImpl;->multipleHandlersError(Lkotlinx/coroutines/CancelHandler;Ljava/lang/Object;)V

    throw v11

    :cond_25
    :goto_11
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "end awaitConfigUpdate, total time = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v7

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CloudConfigManager"

    invoke-static {v1, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-object v5
.end method

.method public final checkCloudConfigVersion(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6

    const-string v0, "checkCloudConfigVersion, cloud version: "

    instance-of v1, p1, Lcom/transsion/dualapp/utils/CloudConfigManager$checkCloudConfigVersion$1;

    if-eqz v1, :cond_0

    move-object v1, p1

    check-cast v1, Lcom/transsion/dualapp/utils/CloudConfigManager$checkCloudConfigVersion$1;

    iget v2, v1, Lcom/transsion/dualapp/utils/CloudConfigManager$checkCloudConfigVersion$1;->label:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/transsion/dualapp/utils/CloudConfigManager$checkCloudConfigVersion$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/transsion/dualapp/utils/CloudConfigManager$checkCloudConfigVersion$1;

    invoke-direct {v1, p0, p1}, Lcom/transsion/dualapp/utils/CloudConfigManager$checkCloudConfigVersion$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v1, Lcom/transsion/dualapp/utils/CloudConfigManager$checkCloudConfigVersion$1;->result:Ljava/lang/Object;

    sget-object v2, Lkotlin/coroutines/intrinsics/CoroutineSingletons;->COROUTINE_SUSPENDED:Lkotlin/coroutines/intrinsics/CoroutineSingletons;

    iget v3, v1, Lcom/transsion/dualapp/utils/CloudConfigManager$checkCloudConfigVersion$1;->label:I

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    if-ne v3, v4, :cond_1

    iget-object p0, v1, Lcom/transsion/dualapp/utils/CloudConfigManager$checkCloudConfigVersion$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Loneid/c;->throwOnFailure(Ljava/lang/Object;)V

    iput-object p0, v1, Lcom/transsion/dualapp/utils/CloudConfigManager$checkCloudConfigVersion$1;->L$0:Lcom/transsion/dualapp/utils/CloudConfigManager;

    iput v4, v1, Lcom/transsion/dualapp/utils/CloudConfigManager$checkCloudConfigVersion$1;->label:I

    invoke-virtual {p0, v1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getCloudConfig(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v2, :cond_3

    return-object v2

    :cond_3
    :goto_1
    check-cast p1, Ljava/lang/String;

    const-string v1, "CloudConfigManager"

    if-nez p1, :cond_4

    const-string p0, "initConfig, get config is null"

    invoke-static {v1, p0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    :cond_4
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "version"

    const/4 v5, -0x1

    invoke-virtual {v3, p1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iget-object p0, p0, Lcom/transsion/dualapp/utils/CloudConfigManager;->mContext:Landroid/content/Context;

    if-eqz p0, :cond_6

    const-string v3, "cloud_version"

    invoke-static {p0}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", cache version = "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-le p1, p0, :cond_5

    goto :goto_2

    :cond_5
    move v4, v2

    :goto_2
    move v2, v4

    goto :goto_3

    :cond_6
    const-string p0, "mContext"

    invoke-static {p0}, Loneid/c;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "checkCloudConfigVersion parse error: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public final getCloudArrayPkg(Ljava/lang/String;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 6

    iget-object v0, p0, Lcom/transsion/dualapp/utils/CloudConfigManager;->mArrayCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "CloudConfigManager"

    if-eqz v1, :cond_0

    const-string p0, "get \""

    const-string v1, "\" from array cache"

    invoke-static {p0, p1, v1}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "start get \""

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\" from cache json"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    iget-object p0, p0, Lcom/transsion/dualapp/utils/CloudConfigManager;->mContext:Landroid/content/Context;

    if-eqz p0, :cond_3

    invoke-static {p0}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v3, "cloud_json"

    invoke-interface {p0, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "cacheJson is null, get \""

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" from default list"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "cacheJson is not null, get \""

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\" from cache"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "put \""

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\" into array cache, size = "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "getCloudArrayPkg error "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-static {v2, p0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "getOrDefault(...)"

    invoke-static {p0, p1}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/util/ArrayList;

    return-object p0

    :cond_3
    const-string p0, "mContext"

    invoke-static {p0}, Loneid/c;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    throw v1
.end method

.method public final getCloudConfig(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    sget-object v0, Lkotlinx/coroutines/Dispatchers;->IO:Lkotlinx/coroutines/scheduling/DefaultIoScheduler;

    new-instance v1, Lcom/transsion/dualapp/utils/CloudConfigManager$getCloudConfig$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/transsion/dualapp/utils/CloudConfigManager$getCloudConfig$2;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1, p1}, Loneid/c;->withContext(Lkotlinx/coroutines/scheduling/DefaultIoScheduler;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getCloudSetPkg(Ljava/lang/String;Ljava/util/TreeSet;)Ljava/util/Set;
    .locals 6

    iget-object v0, p0, Lcom/transsion/dualapp/utils/CloudConfigManager;->mSetCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "CloudConfigManager"

    if-eqz v1, :cond_0

    const-string p0, "get \""

    const-string v1, "\" from set cache"

    invoke-static {p0, p1, v1}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "start get \""

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\" from cache json"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    iget-object p0, p0, Lcom/transsion/dualapp/utils/CloudConfigManager;->mContext:Landroid/content/Context;

    if-eqz p0, :cond_3

    invoke-static {p0}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v3, "cloud_json"

    invoke-interface {p0, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "cacheJson is null, get \""

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" from default list"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "cacheJson is not null, get \""

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\" from cache"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/util/TreeSet;

    invoke-direct {v1}, Ljava/util/TreeSet;-><init>()V

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "put \""

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\" into set cache, size = "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/util/TreeSet;->size()I

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "getCloudSetPkg error "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-static {v2, p0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "getOrDefault(...)"

    invoke-static {p0, p1}, Loneid/c;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/util/Set;

    return-object p0

    :cond_3
    const-string p0, "mContext"

    invoke-static {p0}, Loneid/c;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    throw v1
.end method

.method public final getDualMaybeSupportListBlocking()Ljava/util/Set;
    .locals 2

    new-instance v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualMaybeSupportListBlocking$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualMaybeSupportListBlocking$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Loneid/c;->runBlocking$default(Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method public final getDualNotSupportedListBlocking()Ljava/util/ArrayList;
    .locals 2

    new-instance v0, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualNotSupportedListBlocking$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/transsion/dualapp/utils/CloudConfigManager$getDualNotSupportedListBlocking$1;-><init>(Lcom/transsion/dualapp/utils/CloudConfigManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Loneid/c;->runBlocking$default(Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public final hasNetwork()Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    iget-object p0, p0, Lcom/transsion/dualapp/utils/CloudConfigManager;->mContext:Landroid/content/Context;

    if-eqz p0, :cond_3

    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v1, "null cannot be cast to non-null type android.net.ConnectivityManager"

    invoke-static {p0, v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/net/ConnectivityManager;

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v2

    if-nez v2, :cond_2

    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_2
    move v0, v1

    goto :goto_0

    :cond_3
    const-string p0, "mContext"

    invoke-static {p0}, Loneid/c;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "hasNetwork check error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "CloudConfigManager"

    invoke-static {v1, p0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return v0
.end method
