.class public final Lcom/transsion/json/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public final c:Lcom/transsion/json/b;

.field public d:Ljava/lang/Class;

.field public final e:Ljava/lang/reflect/Field;

.field public f:Ljava/lang/reflect/Method;

.field public g:Ljava/lang/reflect/Method;

.field public final h:Ljava/util/HashMap;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/transsion/json/b;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/transsion/json/c;->h:Ljava/util/HashMap;

    iput-object p1, p0, Lcom/transsion/json/c;->b:Ljava/lang/String;

    iput-object p1, p0, Lcom/transsion/json/c;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/transsion/json/c;->c:Lcom/transsion/json/b;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    :try_start_0
    iget-object p2, p2, Lcom/transsion/json/b;->b:Ljava/lang/Class;

    invoke-virtual {p2, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 2
    :goto_0
    iput-object p1, p0, Lcom/transsion/json/c;->e:Ljava/lang/reflect/Field;

    if-eqz p1, :cond_0

    const-class p2, Lcom/transsion/json/annotations/TserializedName;

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p1

    check-cast p1, Lcom/transsion/json/annotations/TserializedName;

    invoke-virtual {p0, p1}, Lcom/transsion/json/c;->a(Lcom/transsion/json/annotations/TserializedName;)V

    :cond_0
    return-void
.end method

.method public constructor <init>(Ljava/lang/reflect/Field;Lcom/transsion/json/b;)V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/transsion/json/c;->h:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/json/c;->b:Ljava/lang/String;

    iput-object v0, p0, Lcom/transsion/json/c;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/transsion/json/c;->c:Lcom/transsion/json/b;

    iput-object p1, p0, Lcom/transsion/json/c;->e:Ljava/lang/reflect/Field;

    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object p2

    iput-object p2, p0, Lcom/transsion/json/c;->d:Ljava/lang/Class;

    const-class p2, Lcom/transsion/json/annotations/TserializedName;

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p1

    check-cast p1, Lcom/transsion/json/annotations/TserializedName;

    invoke-virtual {p0, p1}, Lcom/transsion/json/c;->a(Lcom/transsion/json/annotations/TserializedName;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final a(Lcom/transsion/json/annotations/TserializedName;)V
    .locals 1

    invoke-interface {p1}, Lcom/transsion/json/annotations/TserializedName;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    invoke-interface {p1}, Lcom/transsion/json/annotations/TserializedName;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/transsion/json/c;->a:Ljava/lang/String;

    :goto_0
    iput-object v0, p0, Lcom/transsion/json/c;->b:Ljava/lang/String;

    invoke-interface {p1}, Lcom/transsion/json/annotations/TserializedName;->transformer()Ljava/lang/Class;

    move-result-object p0

    const-class v0, Lcom/transsion/json/b/n;

    if-ne p0, v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {p1}, Lcom/transsion/json/annotations/TserializedName;->transformer()Ljava/lang/Class;

    :goto_1
    invoke-interface {p1}, Lcom/transsion/json/annotations/TserializedName;->objectFactory()Ljava/lang/Class;

    move-result-object p0

    const-class v0, Lcom/transsion/json/p;

    if-ne p0, v0, :cond_2

    goto :goto_2

    :cond_2
    invoke-interface {p1}, Lcom/transsion/json/annotations/TserializedName;->objectFactory()Ljava/lang/Class;

    :goto_2
    invoke-interface {p1}, Lcom/transsion/json/annotations/TserializedName;->include()Z

    return-void
.end method

.method public final e()Ljava/lang/reflect/Method;
    .locals 3

    iget-object v0, p0, Lcom/transsion/json/c;->f:Ljava/lang/reflect/Method;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/transsion/json/c;->c:Lcom/transsion/json/b;

    iget-object v1, v0, Lcom/transsion/json/b;->c:Lcom/transsion/json/b;

    if-eqz v1, :cond_2

    iget-object v2, p0, Lcom/transsion/json/c;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/transsion/json/b;->c(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object p0, v0, Lcom/transsion/json/b;->c:Lcom/transsion/json/b;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_0
    if-eqz p0, :cond_1

    iget-object v0, p0, Lcom/transsion/json/b;->d:Ljava/util/TreeMap;

    invoke-virtual {v0, v2}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/json/c;

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object p0, p0, Lcom/transsion/json/b;->c:Lcom/transsion/json/b;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {v0}, Lcom/transsion/json/c;->e()Ljava/lang/reflect/Method;

    move-result-object p0

    return-object p0

    :cond_2
    iget-object p0, p0, Lcom/transsion/json/c;->f:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method public final g()Ljava/lang/reflect/Method;
    .locals 3

    iget-object v0, p0, Lcom/transsion/json/c;->g:Ljava/lang/reflect/Method;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/transsion/json/c;->h:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/transsion/json/c;->d:Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Method;

    iput-object v0, p0, Lcom/transsion/json/c;->g:Ljava/lang/reflect/Method;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/transsion/json/c;->c:Lcom/transsion/json/b;

    iget-object v1, v0, Lcom/transsion/json/b;->c:Lcom/transsion/json/b;

    if-eqz v1, :cond_2

    iget-object v2, p0, Lcom/transsion/json/c;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/transsion/json/b;->c(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object p0, v0, Lcom/transsion/json/b;->c:Lcom/transsion/json/b;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_0
    if-eqz p0, :cond_1

    iget-object v0, p0, Lcom/transsion/json/b;->d:Ljava/util/TreeMap;

    invoke-virtual {v0, v2}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/json/c;

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object p0, p0, Lcom/transsion/json/b;->c:Lcom/transsion/json/b;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {v0}, Lcom/transsion/json/c;->g()Ljava/lang/reflect/Method;

    move-result-object p0

    return-object p0

    :cond_2
    iget-object p0, p0, Lcom/transsion/json/c;->g:Ljava/lang/reflect/Method;

    return-object p0
.end method
