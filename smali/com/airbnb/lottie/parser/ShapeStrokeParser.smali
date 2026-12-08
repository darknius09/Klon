.class public abstract Lcom/airbnb/lottie/parser/ShapeStrokeParser;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final DASH_PATTERN_NAMES:Lcom/transsion/athena/aethna/anehat/athena;

.field public static final NAMES:Lcom/transsion/athena/aethna/anehat/athena;


# direct methods
.method public static constructor <clinit>()V
    .locals 9

    const-string v0, "nm"

    const-string v1, "c"

    const-string v2, "w"

    const-string v3, "o"

    const-string v4, "lc"

    const-string v5, "lj"

    const-string v6, "ml"

    const-string v7, "hd"

    const-string v8, "d"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/aethna/anehat/athena;->of([Ljava/lang/String;)Lcom/transsion/athena/aethna/anehat/athena;

    move-result-object v0

    sput-object v0, Lcom/airbnb/lottie/parser/ShapeStrokeParser;->NAMES:Lcom/transsion/athena/aethna/anehat/athena;

    const-string v0, "n"

    const-string v1, "v"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/aethna/anehat/athena;->of([Ljava/lang/String;)Lcom/transsion/athena/aethna/anehat/athena;

    move-result-object v0

    sput-object v0, Lcom/airbnb/lottie/parser/ShapeStrokeParser;->DASH_PATTERN_NAMES:Lcom/transsion/athena/aethna/anehat/athena;

    return-void
.end method
