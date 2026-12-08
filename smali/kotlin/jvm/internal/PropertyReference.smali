.class public abstract Lkotlin/jvm/internal/PropertyReference;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/reflect/KProperty;
.implements Ljava/io/Serializable;


# instance fields
.field public final isTopLevel:Z

.field public final name:Ljava/lang/String;

.field public final owner:Ljava/lang/Class;

.field public final receiver:Ljava/lang/Object;

.field public transient reflected:Lkotlin/jvm/internal/PropertyReference0Impl;

.field public final signature:Ljava/lang/String;

.field public final syntheticJavaProperty:Z


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkotlin/jvm/internal/PropertyReference;->receiver:Ljava/lang/Object;

    const-class p1, Loneid/a;

    iput-object p1, p0, Lkotlin/jvm/internal/PropertyReference;->owner:Ljava/lang/Class;

    const-string p1, "classSimpleName"

    iput-object p1, p0, Lkotlin/jvm/internal/PropertyReference;->name:Ljava/lang/String;

    const-string p1, "getClassSimpleName(Ljava/lang/Object;)Ljava/lang/String;"

    iput-object p1, p0, Lkotlin/jvm/internal/PropertyReference;->signature:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lkotlin/jvm/internal/PropertyReference;->isTopLevel:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lkotlin/jvm/internal/PropertyReference;->syntheticJavaProperty:Z

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lkotlin/jvm/internal/PropertyReference;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    check-cast p1, Lkotlin/jvm/internal/PropertyReference;

    invoke-virtual {p0}, Lkotlin/jvm/internal/PropertyReference;->getOwner()Lkotlin/jvm/internal/ClassBasedDeclarationContainer;

    move-result-object v1

    invoke-virtual {p1}, Lkotlin/jvm/internal/PropertyReference;->getOwner()Lkotlin/jvm/internal/ClassBasedDeclarationContainer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lkotlin/jvm/internal/PropertyReference;->name:Ljava/lang/String;

    iget-object v3, p1, Lkotlin/jvm/internal/PropertyReference;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lkotlin/jvm/internal/PropertyReference;->signature:Ljava/lang/String;

    iget-object v3, p1, Lkotlin/jvm/internal/PropertyReference;->signature:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, p0, Lkotlin/jvm/internal/PropertyReference;->receiver:Ljava/lang/Object;

    iget-object p1, p1, Lkotlin/jvm/internal/PropertyReference;->receiver:Ljava/lang/Object;

    invoke-static {p0, p1}, Loneid/c;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v2

    :goto_0
    return v0

    :cond_2
    instance-of v0, p1, Lkotlin/reflect/KProperty;

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lkotlin/jvm/internal/PropertyReference;->syntheticJavaProperty:Z

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lkotlin/jvm/internal/PropertyReference;->reflected:Lkotlin/jvm/internal/PropertyReference0Impl;

    if-nez v0, :cond_4

    move-object v0, p0

    check-cast v0, Lkotlin/jvm/internal/PropertyReference0Impl;

    sget-object v1, Lkotlin/jvm/internal/Reflection;->factory:Lkotlin/jvm/internal/ReflectionFactory;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v0, p0, Lkotlin/jvm/internal/PropertyReference;->reflected:Lkotlin/jvm/internal/PropertyReference0Impl;

    :cond_4
    move-object p0, v0

    :goto_1
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_5
    return v2
.end method

.method public final getOwner()Lkotlin/jvm/internal/ClassBasedDeclarationContainer;
    .locals 1

    iget-object v0, p0, Lkotlin/jvm/internal/PropertyReference;->owner:Ljava/lang/Class;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-boolean p0, p0, Lkotlin/jvm/internal/PropertyReference;->isTopLevel:Z

    if-eqz p0, :cond_1

    sget-object p0, Lkotlin/jvm/internal/Reflection;->factory:Lkotlin/jvm/internal/ReflectionFactory;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Lkotlin/jvm/internal/PackageReference;

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/PackageReference;-><init>(Ljava/lang/Class;)V

    goto :goto_0

    :cond_1
    invoke-static {v0}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/jvm/internal/ClassReference;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public final hashCode()I
    .locals 2

    invoke-virtual {p0}, Lkotlin/jvm/internal/PropertyReference;->getOwner()Lkotlin/jvm/internal/ClassBasedDeclarationContainer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lkotlin/jvm/internal/PropertyReference;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object p0, p0, Lkotlin/jvm/internal/PropertyReference;->signature:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    add-int/2addr p0, v1

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    iget-boolean v0, p0, Lkotlin/jvm/internal/PropertyReference;->syntheticJavaProperty:Z

    if-eqz v0, :cond_0

    move-object v0, p0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lkotlin/jvm/internal/PropertyReference;->reflected:Lkotlin/jvm/internal/PropertyReference0Impl;

    if-nez v0, :cond_1

    move-object v0, p0

    check-cast v0, Lkotlin/jvm/internal/PropertyReference0Impl;

    sget-object v1, Lkotlin/jvm/internal/Reflection;->factory:Lkotlin/jvm/internal/ReflectionFactory;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v0, p0, Lkotlin/jvm/internal/PropertyReference;->reflected:Lkotlin/jvm/internal/PropertyReference0Impl;

    :cond_1
    :goto_0
    if-eq v0, p0, :cond_2

    invoke-virtual {v0}, Lkotlin/jvm/internal/PropertyReference;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "property "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lkotlin/jvm/internal/PropertyReference;->name:Ljava/lang/String;

    const-string v1, " (Kotlin reflection is not available)"

    invoke-static {v0, p0, v1}, Landroidx/constraintlayout/core/ArrayRow$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
