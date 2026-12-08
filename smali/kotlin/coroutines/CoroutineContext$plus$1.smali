.class public final Lkotlin/coroutines/CoroutineContext$plus$1;
.super Lkotlin/jvm/internal/Lambda;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# static fields
.field public static final INSTANCE:Lkotlin/coroutines/CoroutineContext$plus$1;

.field public static final INSTANCE$1:Lkotlin/coroutines/CoroutineContext$plus$1;

.field public static final INSTANCE$2:Lkotlin/coroutines/CoroutineContext$plus$1;

.field public static final INSTANCE$3:Lkotlin/coroutines/CoroutineContext$plus$1;

.field public static final INSTANCE$4:Lkotlin/coroutines/CoroutineContext$plus$1;

.field public static final INSTANCE$5:Lkotlin/coroutines/CoroutineContext$plus$1;

.field public static final INSTANCE$6:Lkotlin/coroutines/CoroutineContext$plus$1;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lkotlin/coroutines/CoroutineContext$plus$1;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lkotlin/coroutines/CoroutineContext$plus$1;-><init>(I)V

    sput-object v0, Lkotlin/coroutines/CoroutineContext$plus$1;->INSTANCE$1:Lkotlin/coroutines/CoroutineContext$plus$1;

    new-instance v0, Lkotlin/coroutines/CoroutineContext$plus$1;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lkotlin/coroutines/CoroutineContext$plus$1;-><init>(I)V

    sput-object v0, Lkotlin/coroutines/CoroutineContext$plus$1;->INSTANCE:Lkotlin/coroutines/CoroutineContext$plus$1;

    new-instance v0, Lkotlin/coroutines/CoroutineContext$plus$1;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lkotlin/coroutines/CoroutineContext$plus$1;-><init>(I)V

    sput-object v0, Lkotlin/coroutines/CoroutineContext$plus$1;->INSTANCE$2:Lkotlin/coroutines/CoroutineContext$plus$1;

    new-instance v0, Lkotlin/coroutines/CoroutineContext$plus$1;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lkotlin/coroutines/CoroutineContext$plus$1;-><init>(I)V

    sput-object v0, Lkotlin/coroutines/CoroutineContext$plus$1;->INSTANCE$3:Lkotlin/coroutines/CoroutineContext$plus$1;

    new-instance v0, Lkotlin/coroutines/CoroutineContext$plus$1;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lkotlin/coroutines/CoroutineContext$plus$1;-><init>(I)V

    sput-object v0, Lkotlin/coroutines/CoroutineContext$plus$1;->INSTANCE$4:Lkotlin/coroutines/CoroutineContext$plus$1;

    new-instance v0, Lkotlin/coroutines/CoroutineContext$plus$1;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lkotlin/coroutines/CoroutineContext$plus$1;-><init>(I)V

    sput-object v0, Lkotlin/coroutines/CoroutineContext$plus$1;->INSTANCE$5:Lkotlin/coroutines/CoroutineContext$plus$1;

    new-instance v0, Lkotlin/coroutines/CoroutineContext$plus$1;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lkotlin/coroutines/CoroutineContext$plus$1;-><init>(I)V

    sput-object v0, Lkotlin/coroutines/CoroutineContext$plus$1;->INSTANCE$6:Lkotlin/coroutines/CoroutineContext$plus$1;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lkotlin/coroutines/CoroutineContext$plus$1;->$r8$classId:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lkotlin/coroutines/CoroutineContext$plus$1;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    goto :goto_2

    .line 1
    :pswitch_0
    invoke-static {p1}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/Object;)V

    check-cast p2, Lkotlin/coroutines/CoroutineContext$Element;

    const/4 p0, 0x0

    return-object p0

    .line 2
    :pswitch_1
    check-cast p2, Lkotlin/coroutines/CoroutineContext$Element;

    return-object p1

    .line 3
    :pswitch_2
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    check-cast p2, Lkotlin/coroutines/CoroutineContext$Element;

    .line 4
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 5
    :pswitch_3
    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    check-cast p2, Lkotlin/coroutines/CoroutineContext$Element;

    invoke-virtual {p0, p2, p1}, Lkotlin/coroutines/CoroutineContext$plus$1;->invoke(Lkotlin/coroutines/CoroutineContext$Element;Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object p0

    return-object p0

    .line 6
    :pswitch_4
    check-cast p1, Ljava/lang/String;

    check-cast p2, Lkotlin/coroutines/CoroutineContext$Element;

    const-string p0, "acc"

    .line 7
    invoke-static {p1, p0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "element"

    invoke-static {p2, p0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1
    return-object p0

    .line 8
    :pswitch_5
    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    check-cast p2, Lkotlin/coroutines/CoroutineContext$Element;

    invoke-virtual {p0, p2, p1}, Lkotlin/coroutines/CoroutineContext$plus$1;->invoke(Lkotlin/coroutines/CoroutineContext$Element;Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object p0

    return-object p0

    .line 9
    :goto_2
    check-cast p1, Lkotlinx/coroutines/internal/ThreadState;

    check-cast p2, Lkotlin/coroutines/CoroutineContext$Element;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Lkotlin/coroutines/CoroutineContext$Element;Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;
    .locals 2

    iget p0, p0, Lkotlin/coroutines/CoroutineContext$plus$1;->$r8$classId:I

    packed-switch p0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    const-string p0, "acc"

    .line 10
    invoke-static {p2, p0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "element"

    invoke-static {p1, p0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lkotlin/coroutines/CoroutineContext$Element;->getKey()Lkotlin/coroutines/CoroutineContext$Key;

    move-result-object p0

    invoke-interface {p2, p0}, Lkotlin/coroutines/CoroutineContext;->minusKey(Lkotlin/coroutines/CoroutineContext$Key;)Lkotlin/coroutines/CoroutineContext;

    move-result-object p0

    sget-object p2, Lkotlin/coroutines/EmptyCoroutineContext;->INSTANCE:Lkotlin/coroutines/EmptyCoroutineContext;

    if-ne p0, p2, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lokhttp3/Cookie$Companion;->$$INSTANCE$1:Lokhttp3/Cookie$Companion;

    invoke-interface {p0, v0}, Lkotlin/coroutines/CoroutineContext;->get(Lkotlin/coroutines/CoroutineContext$Key;)Lkotlin/coroutines/CoroutineContext$Element;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/ContinuationInterceptor;

    if-nez v1, :cond_1

    new-instance p2, Lkotlin/coroutines/CombinedContext;

    invoke-direct {p2, p1, p0}, Lkotlin/coroutines/CombinedContext;-><init>(Lkotlin/coroutines/CoroutineContext$Element;Lkotlin/coroutines/CoroutineContext;)V

    :goto_0
    move-object p1, p2

    goto :goto_1

    :cond_1
    invoke-interface {p0, v0}, Lkotlin/coroutines/CoroutineContext;->minusKey(Lkotlin/coroutines/CoroutineContext$Key;)Lkotlin/coroutines/CoroutineContext;

    move-result-object p0

    if-ne p0, p2, :cond_2

    new-instance p0, Lkotlin/coroutines/CombinedContext;

    invoke-direct {p0, v1, p1}, Lkotlin/coroutines/CombinedContext;-><init>(Lkotlin/coroutines/CoroutineContext$Element;Lkotlin/coroutines/CoroutineContext;)V

    move-object p1, p0

    goto :goto_1

    :cond_2
    new-instance p2, Lkotlin/coroutines/CombinedContext;

    new-instance v0, Lkotlin/coroutines/CombinedContext;

    invoke-direct {v0, p1, p0}, Lkotlin/coroutines/CombinedContext;-><init>(Lkotlin/coroutines/CoroutineContext$Element;Lkotlin/coroutines/CoroutineContext;)V

    invoke-direct {p2, v1, v0}, Lkotlin/coroutines/CombinedContext;-><init>(Lkotlin/coroutines/CoroutineContext$Element;Lkotlin/coroutines/CoroutineContext;)V

    goto :goto_0

    :goto_1
    return-object p1

    .line 11
    :goto_2
    invoke-interface {p2, p1}, Lkotlin/coroutines/CoroutineContext;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
