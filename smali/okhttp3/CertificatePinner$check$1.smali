.class public final Lokhttp3/CertificatePinner$check$1;
.super Lkotlin/jvm/internal/Lambda;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic $hostname:Ljava/lang/Object;

.field public final synthetic $peerCertificates:Ljava/lang/Object;

.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Lokhttp3/CertificatePinner;


# direct methods
.method public synthetic constructor <init>(Lokhttp3/CertificatePinner;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p4, p0, Lokhttp3/CertificatePinner$check$1;->$r8$classId:I

    iput-object p1, p0, Lokhttp3/CertificatePinner$check$1;->this$0:Lokhttp3/CertificatePinner;

    iput-object p2, p0, Lokhttp3/CertificatePinner$check$1;->$peerCertificates:Ljava/lang/Object;

    iput-object p3, p0, Lokhttp3/CertificatePinner$check$1;->$hostname:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/util/List;
    .locals 3

    iget v0, p0, Lokhttp3/CertificatePinner$check$1;->$r8$classId:I

    iget-object v1, p0, Lokhttp3/CertificatePinner$check$1;->$hostname:Ljava/lang/Object;

    iget-object v2, p0, Lokhttp3/CertificatePinner$check$1;->$peerCertificates:Ljava/lang/Object;

    iget-object p0, p0, Lokhttp3/CertificatePinner$check$1;->this$0:Lokhttp3/CertificatePinner;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object p0, p0, Lokhttp3/CertificatePinner;->certificateChainCleaner:Loneid/c;

    if-eqz p0, :cond_0

    move-object v0, v2

    check-cast v0, Ljava/util/List;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, Loneid/c;->clean(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_1

    :cond_0
    move-object p0, v2

    check-cast p0, Ljava/util/List;

    :cond_1
    check-cast p0, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p0}, Lkotlin/collections/MapsKt___MapsJvmKt;->collectionSizeOrDefault(Ljava/lang/Iterable;)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/Certificate;

    const-string v2, "null cannot be cast to non-null type java.security.cert.X509Certificate"

    invoke-static {v1, v2}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/security/cert/X509Certificate;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0

    :goto_1
    iget-object p0, p0, Lokhttp3/CertificatePinner;->certificateChainCleaner:Loneid/c;

    invoke-static {p0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    check-cast v2, Lokhttp3/Handshake;

    invoke-virtual {v2}, Lokhttp3/Handshake;->peerCertificates()Ljava/util/List;

    move-result-object v0

    check-cast v1, Lokhttp3/Address;

    iget-object v1, v1, Lokhttp3/Address;->url:Lokhttp3/HttpUrl;

    iget-object v1, v1, Lokhttp3/HttpUrl;->host:Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, Loneid/c;->clean(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke$1()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lokhttp3/CertificatePinner$check$1;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lokhttp3/CertificatePinner$check$1;->invoke()Ljava/util/List;

    move-result-object p0

    return-object p0

    :goto_0
    invoke-virtual {p0}, Lokhttp3/CertificatePinner$check$1;->invoke()Ljava/util/List;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
