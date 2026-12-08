.class public final Lokhttp3/internal/http/RealResponseBody;
.super Lokhttp3/ResponseBody;
.source "SourceFile"


# instance fields
.field public final synthetic $r8$classId:I

.field public final contentLength:J

.field public final contentTypeString:Ljava/lang/Object;

.field public final source:Lokio/BufferedSource;


# direct methods
.method public constructor <init>(JLokhttp3/MediaType;Lokio/Buffer;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lokhttp3/internal/http/RealResponseBody;->$r8$classId:I

    .line 1
    iput-object p3, p0, Lokhttp3/internal/http/RealResponseBody;->contentTypeString:Ljava/lang/Object;

    iput-wide p1, p0, Lokhttp3/internal/http/RealResponseBody;->contentLength:J

    iput-object p4, p0, Lokhttp3/internal/http/RealResponseBody;->source:Lokio/BufferedSource;

    invoke-direct {p0}, Lokhttp3/ResponseBody;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;JLokio/RealBufferedSource;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lokhttp3/internal/http/RealResponseBody;->$r8$classId:I

    .line 2
    invoke-direct {p0}, Lokhttp3/ResponseBody;-><init>()V

    iput-object p1, p0, Lokhttp3/internal/http/RealResponseBody;->contentTypeString:Ljava/lang/Object;

    iput-wide p2, p0, Lokhttp3/internal/http/RealResponseBody;->contentLength:J

    iput-object p4, p0, Lokhttp3/internal/http/RealResponseBody;->source:Lokio/BufferedSource;

    return-void
.end method
