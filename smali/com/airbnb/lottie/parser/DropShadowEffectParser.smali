.class public final Lcom/airbnb/lottie/parser/DropShadowEffectParser;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final DROP_SHADOW_EFFECT_NAMES:Lcom/transsion/athena/aethna/anehat/athena;

.field public static final INNER_EFFECT_NAMES:Lcom/transsion/athena/aethna/anehat/athena;


# instance fields
.field public color:Lcom/airbnb/lottie/model/animatable/AnimatableTextFrame;

.field public direction:Lcom/airbnb/lottie/model/animatable/AnimatableFloatValue;

.field public distance:Lcom/airbnb/lottie/model/animatable/AnimatableFloatValue;

.field public opacity:Lcom/airbnb/lottie/model/animatable/AnimatableFloatValue;

.field public radius:Lcom/airbnb/lottie/model/animatable/AnimatableFloatValue;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    const-string v0, "ef"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/aethna/anehat/athena;->of([Ljava/lang/String;)Lcom/transsion/athena/aethna/anehat/athena;

    move-result-object v0

    sput-object v0, Lcom/airbnb/lottie/parser/DropShadowEffectParser;->DROP_SHADOW_EFFECT_NAMES:Lcom/transsion/athena/aethna/anehat/athena;

    const-string v0, "nm"

    const-string v1, "v"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/athena/aethna/anehat/athena;->of([Ljava/lang/String;)Lcom/transsion/athena/aethna/anehat/athena;

    move-result-object v0

    sput-object v0, Lcom/airbnb/lottie/parser/DropShadowEffectParser;->INNER_EFFECT_NAMES:Lcom/transsion/athena/aethna/anehat/athena;

    return-void
.end method
