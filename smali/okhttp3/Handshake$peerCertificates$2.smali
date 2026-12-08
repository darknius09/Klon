.class public final Lokhttp3/Handshake$peerCertificates$2;
.super Lkotlin/jvm/internal/Lambda;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic $peerCertificatesFn:Ljava/lang/Object;

.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lokhttp3/Handshake$peerCertificates$2;->$r8$classId:I

    iput-object p2, p0, Lokhttp3/Handshake$peerCertificates$2;->$peerCertificatesFn:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/util/List;
    .locals 3

    iget v0, p0, Lokhttp3/Handshake$peerCertificates$2;->$r8$classId:I

    iget-object p0, p0, Lokhttp3/Handshake$peerCertificates$2;->$peerCertificatesFn:Ljava/lang/Object;

    sparse-switch v0, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    check-cast p0, Ljava/util/List;

    return-object p0

    :sswitch_1
    :try_start_0
    check-cast p0, Lkotlin/jvm/functions/Function0;

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke$1()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catch Ljavax/net/ssl/SSLPeerUnverifiedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    sget-object p0, Lkotlin/collections/EmptyList;->INSTANCE:Lkotlin/collections/EmptyList;

    :goto_0
    return-object p0

    :goto_1
    check-cast p0, Lokhttp3/internal/connection/RealConnection;

    iget-object p0, p0, Lokhttp3/internal/connection/RealConnection;->handshake:Lokhttp3/Handshake;

    invoke-static {p0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lokhttp3/Handshake;->peerCertificates()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p0}, Lkotlin/collections/MapsKt___MapsJvmKt;->collectionSizeOrDefault(Ljava/lang/Iterable;)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/Certificate;

    const-string v2, "null cannot be cast to non-null type java.security.cert.X509Certificate"

    invoke-static {v1, v2}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/security/cert/X509Certificate;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_0
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_1
        0x5 -> :sswitch_0
    .end sparse-switch
.end method

.method public final invoke$1()Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lokhttp3/Handshake$peerCertificates$2;->$r8$classId:I

    const/4 v1, 0x1

    iget-object v2, p0, Lokhttp3/Handshake$peerCertificates$2;->$peerCertificatesFn:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    invoke-virtual {p0}, Lokhttp3/Handshake$peerCertificates$2;->invoke()Ljava/util/List;

    move-result-object p0

    return-object p0

    :pswitch_1
    new-instance p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$Builder;

    invoke-direct {p0}, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$Builder;-><init>()V

    const v0, 0x3f866666    # 1.05f

    iput v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$Builder;->finalValue:F

    new-instance v0, Landroidx/dynamicanimation/animation/FloatValueHolder;

    invoke-direct {v0}, Landroidx/dynamicanimation/animation/FloatValueHolder;-><init>()V

    iput-object v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$Builder;->floatValueHolder:Landroidx/dynamicanimation/animation/FloatValueHolder;

    check-cast v2, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$Builder;->viewHolder:Ljava/lang/ref/WeakReference;

    iput-boolean v1, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$Builder;->liquidEffect:Z

    iget-object v0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$Builder;->floatValueHolder:Landroidx/dynamicanimation/animation/FloatValueHolder;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;

    invoke-direct {v0, p0}, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;-><init>(Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$Builder;)V

    return-object v0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "property == null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_2
    check-cast v2, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;

    invoke-virtual {v2}, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->getTranView()Lcom/transsion/hubsdk/api/view/TranView;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33411:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/transsion/hubsdk/api/view/TranView;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/view/ITranViewAdapter;

    move-result-object p0

    invoke-interface {p0, v2}, Lcom/transsion/hubsdk/interfaces/view/ITranViewAdapter;->getUnionRenderEffect(Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;)Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;

    move-result-object p0

    if-nez p0, :cond_1

    new-instance p0, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;

    invoke-direct {p0}, Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;-><init>()V

    :cond_1
    return-object p0

    :pswitch_3
    check-cast v2, Landroidx/window/embedding/ExtensionEmbeddingBackend;

    iget-object p0, v2, Landroidx/window/embedding/ExtensionEmbeddingBackend;->embeddingExtension:Landroidx/window/embedding/EmbeddingInterfaceCompat;

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_3

    sget-object p0, Landroidx/window/embedding/SplitController$SplitSupportStatus;->SPLIT_UNAVAILABLE:Landroidx/window/embedding/SplitController$SplitSupportStatus;

    goto :goto_1

    :cond_3
    sget-object p0, Landroidx/window/embedding/ExtensionEmbeddingBackend$Api31Impl;->INSTANCE:Landroidx/window/embedding/ExtensionEmbeddingBackend$Api31Impl;

    iget-object v0, v2, Landroidx/window/embedding/ExtensionEmbeddingBackend;->applicationContext:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroidx/window/embedding/ExtensionEmbeddingBackend$Api31Impl;->isSplitPropertyEnabled(Landroid/content/Context;)Landroidx/window/embedding/SplitController$SplitSupportStatus;

    move-result-object p0

    :goto_1
    return-object p0

    :pswitch_4
    check-cast v2, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-static {v2}, Landroidx/lifecycle/SavedStateHandleSupport;->getSavedStateHandlesVM(Landroidx/lifecycle/ViewModelStoreOwner;)Landroidx/lifecycle/SavedStateHandlesVM;

    move-result-object p0

    return-object p0

    :pswitch_5
    invoke-virtual {p0}, Lokhttp3/Handshake$peerCertificates$2;->invoke()Ljava/util/List;

    move-result-object p0

    return-object p0

    :goto_2
    invoke-virtual {p0}, Lokhttp3/Handshake$peerCertificates$2;->invoke()Ljava/util/List;

    move-result-object p0

    return-object p0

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
