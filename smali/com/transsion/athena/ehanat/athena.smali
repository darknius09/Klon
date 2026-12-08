.class public abstract Lcom/transsion/athena/ehanat/athena;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Loneid/k$b;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Loneid/k$b;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Loneid/k$b;-><init>(I)V

    sput-object v0, Lcom/transsion/athena/ehanat/athena;->a:Loneid/k$b;

    return-void
.end method

.method public static a()Ljavax/net/ssl/SSLContext;
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "TLS"

    invoke-static {v1}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v2, 0x1

    :try_start_1
    new-array v3, v2, [Ljavax/net/ssl/TrustManager;

    new-instance v4, Loneid/k$a;

    invoke-direct {v4, v2}, Loneid/k$a;-><init>(I)V

    const/4 v2, 0x0

    aput-object v4, v3, v2

    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v1, v0, v3, v2}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-object v0, v1

    :catch_1
    move-object v1, v0

    :goto_0
    return-object v1
.end method
