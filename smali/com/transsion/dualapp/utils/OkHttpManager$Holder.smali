.class public abstract Lcom/transsion/dualapp/utils/OkHttpManager$Holder;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final CLIENT:Lokhttp3/OkHttpClient;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-string v2, "unit"

    invoke-static {v1, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v2, 0x5

    invoke-static {v2, v3, v1}, Lokhttp3/internal/Util;->checkDuration(JLjava/util/concurrent/TimeUnit;)I

    move-result v2

    iput v2, v0, Lokhttp3/OkHttpClient$Builder;->connectTimeout:I

    const-wide/16 v2, 0xa

    invoke-static {v2, v3, v1}, Lokhttp3/internal/Util;->checkDuration(JLjava/util/concurrent/TimeUnit;)I

    move-result v4

    iput v4, v0, Lokhttp3/OkHttpClient$Builder;->readTimeout:I

    invoke-static {v2, v3, v1}, Lokhttp3/internal/Util;->checkDuration(JLjava/util/concurrent/TimeUnit;)I

    move-result v1

    iput v1, v0, Lokhttp3/OkHttpClient$Builder;->writeTimeout:I

    const/4 v1, 0x1

    iput-boolean v1, v0, Lokhttp3/OkHttpClient$Builder;->retryOnConnectionFailure:Z

    new-instance v1, Lokhttp3/OkHttpClient;

    invoke-direct {v1, v0}, Lokhttp3/OkHttpClient;-><init>(Lokhttp3/OkHttpClient$Builder;)V

    sput-object v1, Lcom/transsion/dualapp/utils/OkHttpManager$Holder;->CLIENT:Lokhttp3/OkHttpClient;

    return-void
.end method
