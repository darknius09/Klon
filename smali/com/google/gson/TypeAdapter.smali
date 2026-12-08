.class public abstract Lcom/google/gson/TypeAdapter;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public final nullSafe()Lcom/google/gson/Gson$4;
    .locals 2

    new-instance v0, Lcom/google/gson/Gson$4;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lcom/google/gson/Gson$4;-><init>(Lcom/google/gson/TypeAdapter;I)V

    return-object v0
.end method

.method public abstract read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
.end method

.method public abstract write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
.end method
