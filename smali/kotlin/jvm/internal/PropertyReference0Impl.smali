.class public abstract Lkotlin/jvm/internal/PropertyReference0Impl;
.super Lkotlin/jvm/internal/PropertyReference;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# virtual methods
.method public final invoke$1()Ljava/lang/Object;
    .locals 0

    check-cast p0, Lkotlinx/coroutines/internal/LockFreeLinkedListNode$toString$1;

    iget-object p0, p0, Lkotlin/jvm/internal/PropertyReference;->receiver:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
