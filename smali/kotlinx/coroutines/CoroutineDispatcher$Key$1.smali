.class public final Lkotlinx/coroutines/CoroutineDispatcher$Key$1;
.super Lkotlin/jvm/internal/Lambda;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# static fields
.field public static final INSTANCE:Lkotlinx/coroutines/CoroutineDispatcher$Key$1;

.field public static final INSTANCE$1:Lkotlinx/coroutines/CoroutineDispatcher$Key$1;

.field public static final INSTANCE$2:Lkotlinx/coroutines/CoroutineDispatcher$Key$1;

.field public static final INSTANCE$3:Lkotlinx/coroutines/CoroutineDispatcher$Key$1;

.field public static final INSTANCE$4:Lkotlinx/coroutines/CoroutineDispatcher$Key$1;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;-><init>(I)V

    sput-object v0, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;->INSTANCE$1:Lkotlinx/coroutines/CoroutineDispatcher$Key$1;

    new-instance v0, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;-><init>(I)V

    sput-object v0, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;->INSTANCE$2:Lkotlinx/coroutines/CoroutineDispatcher$Key$1;

    new-instance v0, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;-><init>(I)V

    sput-object v0, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;->INSTANCE$3:Lkotlinx/coroutines/CoroutineDispatcher$Key$1;

    new-instance v0, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;-><init>(I)V

    sput-object v0, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;->INSTANCE:Lkotlinx/coroutines/CoroutineDispatcher$Key$1;

    new-instance v0, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;-><init>(I)V

    sput-object v0, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;->INSTANCE$4:Lkotlinx/coroutines/CoroutineDispatcher$Key$1;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;->$r8$classId:I

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget p0, p0, Lkotlinx/coroutines/CoroutineDispatcher$Key$1;->$r8$classId:I

    const/4 v0, 0x0

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Lkotlin/coroutines/CoroutineContext$Element;

    instance-of p0, p1, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    if-eqz p0, :cond_0

    move-object v0, p1

    check-cast v0, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    :cond_0
    return-object v0

    :pswitch_1
    check-cast p1, Ljava/lang/String;

    const-string p0, "line"

    invoke-static {p1, p0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    :pswitch_2
    check-cast p1, Landroidx/window/embedding/EmbeddingBackend;

    const-string p0, "it"

    invoke-static {p1, p0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    :pswitch_3
    check-cast p1, Landroidx/lifecycle/viewmodel/CreationExtras;

    const-string p0, "$this$initializer"

    invoke-static {p1, p0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Landroidx/lifecycle/SavedStateHandlesVM;

    invoke-direct {p0}, Landroidx/lifecycle/SavedStateHandlesVM;-><init>()V

    return-object p0

    :pswitch_4
    check-cast p1, Lkotlin/coroutines/CoroutineContext$Element;

    instance-of p0, p1, Lkotlinx/coroutines/CoroutineDispatcher;

    if-eqz p0, :cond_1

    move-object v0, p1

    check-cast v0, Lkotlinx/coroutines/CoroutineDispatcher;

    :cond_1
    return-object v0

    :goto_0
    check-cast p1, Ljava/lang/Throwable;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
