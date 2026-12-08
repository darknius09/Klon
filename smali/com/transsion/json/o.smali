.class public final Lcom/transsion/json/o;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;

.field public final d:Ljava/lang/Object;

.field public final e:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/transsion/json/o;->a:Ljava/lang/Object;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/transsion/json/o;->b:Ljava/lang/Object;

    new-instance v0, Lcom/transsion/json/r;

    invoke-direct {v0}, Lcom/transsion/json/r;-><init>()V

    iput-object v0, p0, Lcom/transsion/json/o;->c:Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/transsion/json/o;->e:Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/transsion/json/o;->d:Ljava/lang/Object;

    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    const/4 v1, 0x1

    const-class v2, Ljava/lang/Object;

    .line 1
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 2
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    const/16 v1, 0xa

    const-class v2, Ljava/util/Collection;

    .line 3
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 4
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    const-class v2, Ljava/util/List;

    .line 5
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 6
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    const/16 v1, 0xd

    const-class v2, Ljava/util/Set;

    .line 7
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 8
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    const/16 v1, 0xc

    const-class v2, Ljava/util/Map;

    .line 9
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 10
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    const/16 v1, 0x8

    const-class v2, Ljava/lang/Integer;

    .line 11
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 12
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 13
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 14
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    const/4 v1, 0x7

    const-class v2, Ljava/lang/Float;

    .line 15
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 16
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    .line 17
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 18
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    const/4 v1, 0x5

    const-class v2, Ljava/lang/Double;

    .line 19
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 20
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    sget-object v2, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    .line 21
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 22
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    const/16 v1, 0xb

    const-class v2, Ljava/lang/Long;

    .line 23
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 24
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    .line 25
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 26
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    const/4 v1, 0x3

    const-class v2, Ljava/lang/Byte;

    .line 27
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 28
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    sget-object v2, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    .line 29
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 30
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    const/4 v1, 0x2

    const-class v2, Ljava/lang/Boolean;

    .line 31
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 32
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 33
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 34
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    const/4 v1, 0x4

    const-class v2, Ljava/lang/Character;

    .line 35
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 36
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    sget-object v2, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    .line 37
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 38
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    const/4 v1, 0x6

    const-class v2, Ljava/lang/Enum;

    .line 39
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 40
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    const/16 v1, 0xe

    const-class v2, Ljava/lang/String;

    .line 41
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 42
    move-object p0, v0

    check-cast p0, Ljava/util/Map;

    const/4 v1, 0x0

    const-class v2, Ljava/lang/reflect/Array;

    .line 43
    invoke-static {v1, p0, v2}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    .line 44
    check-cast v0, Ljava/util/Map;

    const/16 p0, 0x9

    const-class v1, Lcom/transsion/json/n;

    .line 45
    invoke-static {p0, v0, v1}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/util/Map;Ljava/lang/Class;)V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/airbnb/lottie/model/animatable/AnimatableTextFrame;Landroidx/lifecycle/Lifecycle;Lcom/airbnb/lottie/model/animatable/AnimatableFloatValue;Lcom/airbnb/lottie/model/animatable/AnimatableFloatValue;Landroidx/lifecycle/Lifecycle;)V
    .locals 0

    .line 181
    iput-object p1, p0, Lcom/transsion/json/o;->a:Ljava/lang/Object;

    iput-object p2, p0, Lcom/transsion/json/o;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/transsion/json/o;->c:Ljava/lang/Object;

    iput-object p4, p0, Lcom/transsion/json/o;->d:Ljava/lang/Object;

    iput-object p5, p0, Lcom/transsion/json/o;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(Ljava/lang/Class;)Lcom/transsion/json/p;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/transsion/json/o;->d:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/json/p;

    if-nez v0, :cond_3

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {p0, v3}, Lcom/transsion/json/o;->a(Ljava/lang/Class;)Lcom/transsion/json/p;

    move-result-object v3

    if-eqz v3, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/transsion/json/o;->a(Ljava/lang/Class;)Lcom/transsion/json/p;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0

    :cond_3
    return-object v0
.end method

.method public final a(Ljava/lang/reflect/Type;)Ljava/lang/Class;
    .locals 2

    .line 2
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    instance-of v1, p1, Ljava/lang/Class;

    if-eqz v1, :cond_1

    check-cast p1, Ljava/lang/Class;

    return-object p1

    :cond_1
    instance-of v1, p1, Ljava/lang/reflect/ParameterizedType;

    if-eqz v1, :cond_2

    check-cast p1, Ljava/lang/reflect/ParameterizedType;

    invoke-interface {p1}, Ljava/lang/reflect/ParameterizedType;->getRawType()Ljava/lang/reflect/Type;

    move-result-object p0

    check-cast p0, Ljava/lang/Class;

    return-object p0

    :cond_2
    instance-of v1, p1, Ljava/lang/reflect/GenericArrayType;

    if-eqz v1, :cond_3

    const-class p0, Ljava/lang/reflect/Array;

    return-object p0

    :cond_3
    instance-of v1, p1, Ljava/lang/reflect/WildcardType;

    if-eqz v1, :cond_4

    return-object v0

    :cond_4
    instance-of v1, p1, Ljava/lang/reflect/TypeVariable;

    if-eqz v1, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Lcom/transsion/json/k;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/transsion/json/o;->c:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/json/r;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ":  Unknown type "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/transsion/json/k;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final a(Ljava/lang/Object;Ljava/lang/reflect/Type;)Ljava/lang/Object;
    .locals 5

    iget-object v0, p0, Lcom/transsion/json/o;->c:Ljava/lang/Object;

    iget-object v1, p0, Lcom/transsion/json/o;->b:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Ljava/util/LinkedList;

    invoke-virtual {v2, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    if-nez p1, :cond_0

    check-cast v1, Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    const/4 p0, 0x0

    return-object p0

    :cond_0
    :try_start_0
    invoke-virtual {p0, p2}, Lcom/transsion/json/o;->a(Ljava/lang/reflect/Type;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Lcom/transsion/json/o;->c(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v2

    .line 3
    iget-object v3, p0, Lcom/transsion/json/o;->e:Ljava/lang/Object;

    check-cast v3, Ljava/util/Map;

    move-object v4, v0

    check-cast v4, Lcom/transsion/json/r;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/json/p;

    if-nez v3, :cond_2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Class;->isArray()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/transsion/json/o;->d:Ljava/lang/Object;

    check-cast v3, Ljava/util/Map;

    const-class v4, Ljava/lang/reflect/Array;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/json/p;

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v2}, Lcom/transsion/json/o;->a(Ljava/lang/Class;)Lcom/transsion/json/p;

    move-result-object v3

    :cond_2
    :goto_0
    if-eqz v3, :cond_3

    .line 4
    check-cast v3, Lcom/transsion/json/a/a;

    invoke-virtual {v3, p0, p1, p2, v2}, Lcom/transsion/json/a/a;->a(Lcom/transsion/json/o;Ljava/lang/Object;Ljava/lang/reflect/Type;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    check-cast v1, Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    return-object p0

    :cond_3
    :try_start_1
    new-instance p0, Lcom/transsion/json/k;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    check-cast v0, Lcom/transsion/json/r;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string p2, ": + Could not find a suitable ObjectFactory for "

    :try_start_2
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/transsion/json/k;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p0

    check-cast v1, Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    throw p0
.end method

.method public final a(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/reflect/Type;)Ljava/lang/Object;
    .locals 10

    iget-object v0, p0, Lcom/transsion/json/o;->a:Ljava/lang/Object;

    iget-object v1, p0, Lcom/transsion/json/o;->c:Ljava/lang/Object;

    :try_start_0
    move-object v2, v0

    check-cast v2, Ljava/util/LinkedList;

    invoke-virtual {v2, p2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2}, Lcom/transsion/json/b;->a(Ljava/lang/Class;)Lcom/transsion/json/b;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/transsion/json/b;->a()Ljava/util/Collection;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/transsion/json/c;

    .line 5
    iget-object v4, v3, Lcom/transsion/json/c;->b:Ljava/lang/String;

    .line 6
    invoke-interface {p1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v4, :cond_3

    .line 7
    iget-object v4, v3, Lcom/transsion/json/c;->b:Ljava/lang/String;

    .line 8
    invoke-static {v4}, Lcom/transsion/json/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    move v4, v5

    goto :goto_3

    :cond_3
    :goto_2
    move v4, v6

    :goto_3
    if-eqz v4, :cond_1

    .line 9
    iget-object v4, v3, Lcom/transsion/json/c;->b:Ljava/lang/String;

    .line 10
    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_4

    .line 11
    iget-object v4, v3, Lcom/transsion/json/c;->b:Ljava/lang/String;

    .line 12
    invoke-static {v4}, Lcom/transsion/json/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 13
    :cond_4
    invoke-virtual {v3}, Lcom/transsion/json/c;->g()Ljava/lang/reflect/Method;

    move-result-object v7
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v8, v3, Lcom/transsion/json/c;->e:Ljava/lang/reflect/Field;

    if-nez v7, :cond_6

    if-eqz v8, :cond_5

    :try_start_1
    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isPublic(I)Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isTransient(I)Z

    move-result v7

    if-nez v7, :cond_5

    goto :goto_4

    :cond_5
    move v7, v5

    goto :goto_5

    :cond_6
    :goto_4
    move v7, v6

    :goto_5
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    .line 14
    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_1

    move-object v7, v1

    check-cast v7, Lcom/transsion/json/r;

    .line 15
    iget-object v9, v3, Lcom/transsion/json/c;->a:Ljava/lang/String;

    .line 16
    iget-object v7, v7, Lcom/transsion/json/r;->a:Ljava/util/LinkedList;

    .line 17
    invoke-virtual {v7, v9}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 18
    invoke-virtual {v3}, Lcom/transsion/json/c;->g()Ljava/lang/reflect/Method;

    move-result-object v3

    if-eqz v3, :cond_8

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getGenericParameterTypes()[Ljava/lang/reflect/Type;

    move-result-object v7

    array-length v8, v7

    if-ne v8, v6, :cond_7

    aget-object v7, v7, v5

    move-object v8, v0

    check-cast v8, Ljava/util/LinkedList;

    invoke-virtual {v8}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v8

    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {p0, v7, p3}, Lcom/transsion/json/o;->a(Ljava/lang/reflect/Type;Ljava/lang/reflect/Type;)Ljava/lang/reflect/Type;

    move-result-object v7

    invoke-virtual {p0, v4, v7}, Lcom/transsion/json/o;->a(Ljava/lang/Object;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v4

    aput-object v4, v6, v5

    invoke-virtual {v3, v8, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_7
    new-instance p0, Lcom/transsion/json/k;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    move-object p3, v1

    check-cast p3, Lcom/transsion/json/r;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_0

    const-string p3, ":  Expected a single parameter for method "

    :try_start_2
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_2 .. :try_end_2} :catch_0

    const-string p3, "."

    :try_start_3
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3
    .catch Ljava/lang/IllegalAccessException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_3 .. :try_end_3} :catch_0

    const-string p3, " but got "

    :try_start_4
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p3, v7

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/transsion/json/k;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    if-eqz v8, :cond_9

    invoke-virtual {v8, v6}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getGenericType()Ljava/lang/reflect/Type;

    move-result-object v3

    invoke-virtual {p0, v4, v3}, Lcom/transsion/json/o;->a(Ljava/lang/Object;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v8, p2, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_9
    :goto_6
    move-object v3, v1

    check-cast v3, Lcom/transsion/json/r;

    invoke-virtual {v3}, Lcom/transsion/json/r;->c()V

    goto/16 :goto_1

    :catch_0
    move-exception p0

    goto :goto_7

    :catch_1
    move-exception p0

    goto :goto_8

    :cond_a
    check-cast v0, Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_4 .. :try_end_4} :catch_0

    return-object p0

    :goto_7
    new-instance p1, Lcom/transsion/json/k;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    check-cast v1, Lcom/transsion/json/r;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, ":  Exception while trying to invoke setter method."

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Lcom/transsion/json/k;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :goto_8
    new-instance p1, Lcom/transsion/json/k;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    check-cast v1, Lcom/transsion/json/r;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ":  Could not access the no-arg constructor for "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Lcom/transsion/json/k;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public final a(Ljava/lang/reflect/Type;Ljava/lang/reflect/Type;)Ljava/lang/reflect/Type;
    .locals 1

    .line 20
    instance-of v0, p1, Ljava/lang/Class;

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    instance-of v0, p1, Ljava/lang/reflect/ParameterizedType;

    if-eqz v0, :cond_1

    return-object p1

    :cond_1
    instance-of v0, p1, Ljava/lang/reflect/TypeVariable;

    if-eqz v0, :cond_2

    return-object p2

    :cond_2
    instance-of v0, p1, Ljava/lang/reflect/WildcardType;

    if-eqz v0, :cond_3

    return-object p2

    :cond_3
    instance-of p2, p1, Ljava/lang/reflect/GenericArrayType;

    if-eqz p2, :cond_4

    check-cast p1, Ljava/lang/reflect/GenericArrayType;

    invoke-interface {p1}, Ljava/lang/reflect/GenericArrayType;->getGenericComponentType()Ljava/lang/reflect/Type;

    move-result-object p0

    return-object p0

    :cond_4
    new-instance p2, Lcom/transsion/json/k;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/transsion/json/o;->c:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/json/r;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ":  Unknown generic type "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Lcom/transsion/json/k;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final a(Ljava/util/Collection;Ljava/util/AbstractCollection;Ljava/lang/reflect/Type;)V
    .locals 5

    instance-of v0, p3, Ljava/lang/reflect/ParameterizedType;

    if-eqz v0, :cond_0

    check-cast p3, Ljava/lang/reflect/ParameterizedType;

    invoke-interface {p3}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object p3

    const/4 v0, 0x0

    aget-object p3, p3, v0

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    iget-object v0, p0, Lcom/transsion/json/o;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/transsion/json/o;->a:Ljava/lang/Object;

    check-cast v1, Ljava/util/LinkedList;

    invoke-virtual {v1, p2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 21
    iget-object v2, p0, Lcom/transsion/json/o;->c:Ljava/lang/Object;

    check-cast v2, Lcom/transsion/json/r;

    .line 22
    iget-object v3, v2, Lcom/transsion/json/r;->a:Ljava/util/LinkedList;

    const-string v4, "values"

    .line 23
    invoke-virtual {v3, v4}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 24
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v3, p3}, Lcom/transsion/json/o;->a(Ljava/lang/Object;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Lcom/transsion/json/r;->c()V

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    return-void
.end method

.method public final a(Ljava/util/Map;Ljava/util/HashMap;Ljava/lang/reflect/Type;Ljava/lang/reflect/Type;)V
    .locals 8

    iget-object v0, p0, Lcom/transsion/json/o;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/transsion/json/o;->a:Ljava/lang/Object;

    check-cast v1, Ljava/util/LinkedList;

    invoke-virtual {v1, p2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    iget-object v4, p0, Lcom/transsion/json/o;->c:Ljava/lang/Object;

    check-cast v4, Lcom/transsion/json/r;

    .line 25
    iget-object v5, v4, Lcom/transsion/json/r;->a:Ljava/util/LinkedList;

    const-string v6, "keys"

    .line 26
    invoke-virtual {v5, v6}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 27
    invoke-virtual {p0, v3, p3}, Lcom/transsion/json/o;->a(Ljava/lang/Object;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4}, Lcom/transsion/json/r;->c()V

    .line 28
    iget-object v6, v4, Lcom/transsion/json/r;->a:Ljava/util/LinkedList;

    const-string v7, "values"

    .line 29
    invoke-virtual {v6, v7}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 30
    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v3, p4}, Lcom/transsion/json/o;->a(Ljava/lang/Object;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4}, Lcom/transsion/json/r;->c()V

    invoke-virtual {p2, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    return-void
.end method

.method public final b(Ljava/lang/Object;Ljava/lang/Class;)Lcom/transsion/json/k;
    .locals 1

    new-instance v0, Lcom/transsion/json/k;

    iget-object p0, p0, Lcom/transsion/json/o;->c:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/json/r;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%s:  Can not convert %s into %s"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/transsion/json/k;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public final c(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Class;
    .locals 3

    iget-object v0, p0, Lcom/transsion/json/o;->e:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object p0, p0, Lcom/transsion/json/o;->c:Ljava/lang/Object;

    move-object v1, p0

    check-cast v1, Lcom/transsion/json/r;

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_7

    instance-of v0, p1, Ljava/util/Map;

    if-eqz v0, :cond_1

    move-object v0, p1

    check-cast v0, Ljava/util/Map;

    const-string v2, "class"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2, v0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Lcom/transsion/json/k;

    check-cast p0, Lcom/transsion/json/r;

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%s:  Could not load %s"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0, p1}, Lcom/transsion/json/k;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :cond_1
    move-object p0, v1

    :goto_0
    if-eqz p0, :cond_2

    if-eqz p2, :cond_2

    invoke-virtual {p2, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_5

    :goto_1
    move-object p2, p0

    goto :goto_2

    :cond_2
    if-eqz p2, :cond_3

    goto :goto_2

    :cond_3
    if-eqz p0, :cond_4

    goto :goto_1

    :cond_4
    move-object p2, v1

    :cond_5
    :goto_2
    if-nez p2, :cond_6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    return-object p0

    :cond_6
    return-object p2

    :cond_7
    return-object v1
.end method
