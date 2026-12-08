.class public final Lcom/google/gson/internal/bind/NumberTypeAdapter$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/gson/TypeAdapterFactory;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic val$adapter:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lcom/google/gson/internal/bind/NumberTypeAdapter$1;->$r8$classId:I

    iput-object p2, p0, Lcom/google/gson/internal/bind/NumberTypeAdapter$1;->val$adapter:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final create(Lcom/google/gson/Gson;Lcom/google/gson/reflect/TypeToken;)Lcom/google/gson/TypeAdapter;
    .locals 2

    iget v0, p0, Lcom/google/gson/internal/bind/NumberTypeAdapter$1;->$r8$classId:I

    iget-object p0, p0, Lcom/google/gson/internal/bind/NumberTypeAdapter$1;->val$adapter:Ljava/lang/Object;

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p1, p2, Lcom/google/gson/reflect/TypeToken;->rawType:Ljava/lang/Class;

    const-class p2, Ljava/lang/Number;

    if-ne p1, p2, :cond_0

    move-object v1, p0

    check-cast v1, Lcom/google/gson/internal/bind/NumberTypeAdapter;

    :cond_0
    return-object v1

    :goto_0
    iget-object p2, p2, Lcom/google/gson/reflect/TypeToken;->rawType:Ljava/lang/Class;

    const-class v0, Ljava/lang/Object;

    if-ne p2, v0, :cond_1

    new-instance v1, Lcom/google/gson/internal/bind/ObjectTypeAdapter;

    check-cast p0, Lcom/google/gson/ToNumberStrategy;

    invoke-direct {v1, p1, p0}, Lcom/google/gson/internal/bind/ObjectTypeAdapter;-><init>(Lcom/google/gson/Gson;Lcom/google/gson/ToNumberStrategy;)V

    :cond_1
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
