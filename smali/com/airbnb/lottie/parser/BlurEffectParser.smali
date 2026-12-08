.class public abstract Lcom/airbnb/lottie/parser/BlurEffectParser;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final BLUR_EFFECT_NAMES:Lcom/transsion/athena/aethna/anehat/athena;

.field public static final INNER_BLUR_EFFECT_NAMES:Lcom/transsion/athena/aethna/anehat/athena;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    const-string v0, "ef"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/aethna/anehat/athena;->of([Ljava/lang/String;)Lcom/transsion/athena/aethna/anehat/athena;

    move-result-object v0

    sput-object v0, Lcom/airbnb/lottie/parser/BlurEffectParser;->BLUR_EFFECT_NAMES:Lcom/transsion/athena/aethna/anehat/athena;

    const-string v0, "ty"

    const-string v1, "v"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/aethna/anehat/athena;->of([Ljava/lang/String;)Lcom/transsion/athena/aethna/anehat/athena;

    move-result-object v0

    sput-object v0, Lcom/airbnb/lottie/parser/BlurEffectParser;->INNER_BLUR_EFFECT_NAMES:Lcom/transsion/athena/aethna/anehat/athena;

    return-void
.end method
