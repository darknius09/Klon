.class public abstract Lokio/-Base64;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final BASE64:[B


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lokio/ByteString;->EMPTY:Lokio/ByteString;

    const-string v0, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

    invoke-static {v0}, Lokio/Segment$Companion;->encodeUtf8(Ljava/lang/String;)Lokio/ByteString;

    move-result-object v0

    iget-object v0, v0, Lokio/ByteString;->data:[B

    sput-object v0, Lokio/-Base64;->BASE64:[B

    const-string v0, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"

    invoke-static {v0}, Lokio/Segment$Companion;->encodeUtf8(Ljava/lang/String;)Lokio/ByteString;

    return-void
.end method
