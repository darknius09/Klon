.class public final Lcom/transsion/hubsdk/core/os/TranThubSystemProperties;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/os/ITranSystemPropertiesAdapter;


# virtual methods
.method public final get(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const-string p0, ""

    invoke-static {p1, p0}, Lcom/transsion/hubsdk/os/TranSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getBoolean()Z
    .locals 1

    const-string p0, "ro.config.low_ram"

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/transsion/hubsdk/os/TranSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public final getInt(Ljava/lang/String;)I
    .locals 0

    const/4 p0, 0x0

    invoke-static {p1, p0}, Lcom/transsion/hubsdk/os/TranSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method
