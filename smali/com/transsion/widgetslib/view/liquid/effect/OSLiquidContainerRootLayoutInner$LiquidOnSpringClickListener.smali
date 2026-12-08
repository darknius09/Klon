.class public final Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner$LiquidOnSpringClickListener;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$OnSpringClickListner;


# instance fields
.field public final mListenerWR:Ljava/lang/ref/WeakReference;


# direct methods
.method public constructor <init>(Lkotlin/jvm/functions/Function0;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner$LiquidOnSpringClickListener;->mListenerWR:Ljava/lang/ref/WeakReference;

    return-void
.end method
