.class public final Lcom/transsion/hubsdk/api/graphics/TranCanvas;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public mAospService:Lokhttp3/Cookie$Companion;

.field public mThubService:Lcom/transsion/hubsdk/core/graphics/TranThubCanvas;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    invoke-static {}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->_values$1()[I

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/4 v2, 0x1

    aput v2, v0, v1

    const/4 v1, 0x2

    aput v1, v0, v2

    const/4 v2, 0x4

    aput v2, v0, v1

    const/4 v1, 0x3

    const/16 v3, 0x8

    aput v3, v0, v1

    const/16 v4, 0x9

    aput v4, v0, v2

    const/4 v2, 0x5

    aput v1, v0, v2

    const/4 v1, 0x6

    aput v1, v0, v1

    const/16 v1, 0xc

    const/4 v2, 0x7

    aput v1, v0, v2

    const/16 v1, 0xf

    aput v1, v0, v3

    return-void
.end method


# virtual methods
.method public final getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/graphics/ITranCanvasAdapter;
    .locals 0

    invoke-static {p1}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/transsion/hubsdk/api/graphics/TranCanvas;->mThubService:Lcom/transsion/hubsdk/core/graphics/TranThubCanvas;

    if-nez p1, :cond_0

    new-instance p1, Lcom/transsion/hubsdk/core/graphics/TranThubCanvas;

    invoke-direct {p1}, Lcom/transsion/hubsdk/core/graphics/TranThubCanvas;-><init>()V

    iput-object p1, p0, Lcom/transsion/hubsdk/api/graphics/TranCanvas;->mThubService:Lcom/transsion/hubsdk/core/graphics/TranThubCanvas;

    :cond_0
    return-object p1

    :cond_1
    iget-object p1, p0, Lcom/transsion/hubsdk/api/graphics/TranCanvas;->mAospService:Lokhttp3/Cookie$Companion;

    if-nez p1, :cond_2

    new-instance p1, Lokhttp3/Cookie$Companion;

    invoke-direct {p1}, Lokhttp3/Cookie$Companion;-><init>()V

    iput-object p1, p0, Lcom/transsion/hubsdk/api/graphics/TranCanvas;->mAospService:Lokhttp3/Cookie$Companion;

    :cond_2
    return-object p1
.end method
