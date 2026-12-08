.class public final Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/os/ITranSystemPropertiesAdapter;


# static fields
.field public static final sClassName:Ljava/lang/Class;


# instance fields
.field public mMethodNameGet:Ljava/lang/reflect/Method;

.field public mMethodNameGetBoolean:Ljava/lang/reflect/Method;

.field public mMethodNameGetInt:Ljava/lang/reflect/Method;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Loneid/c;->getClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->sClassName:Ljava/lang/Class;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->mMethodNameGet:Ljava/lang/reflect/Method;

    iput-object v0, p0, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->mMethodNameGetInt:Ljava/lang/reflect/Method;

    iput-object v0, p0, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->mMethodNameGetBoolean:Ljava/lang/reflect/Method;

    return-void
.end method


# virtual methods
.method public final get(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const-string v0, ""

    iget-object v1, p0, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->mMethodNameGet:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    sget-object v3, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->sClassName:Ljava/lang/Class;

    if-nez v1, :cond_0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Ljava/lang/String;

    aput-object v5, v1, v4

    aput-object v5, v1, v2

    const-string v4, "get"

    invoke-static {v3, v4, v1}, Loneid/c;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->mMethodNameGet:Ljava/lang/reflect/Method;

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->mMethodNameGet:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    iget-object p0, p0, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->mMethodNameGet:Ljava/lang/reflect/Method;

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v3, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_1

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :catchall_0
    :cond_1
    return-object v0
.end method

.method public final getBoolean()Z
    .locals 7

    const-string v0, "ro.config.low_ram"

    iget-object v1, p0, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->mMethodNameGetBoolean:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    const/4 v3, 0x2

    sget-object v4, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->sClassName:Ljava/lang/Class;

    const/4 v5, 0x1

    if-nez v1, :cond_0

    new-array v1, v3, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v1, v2

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v1, v5

    const-string v6, "getBoolean"

    invoke-static {v4, v6, v1}, Loneid/c;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->mMethodNameGetBoolean:Ljava/lang/reflect/Method;

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->mMethodNameGetBoolean:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v5}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    iget-object p0, p0, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->mMethodNameGetBoolean:Ljava/lang/reflect/Method;

    new-array v1, v3, [Ljava/lang/Object;

    aput-object v0, v1, v2

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v0, v1, v5

    invoke-virtual {p0, v4, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return v2
.end method

.method public final getInt(Ljava/lang/String;)I
    .locals 6

    iget-object v0, p0, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->mMethodNameGetInt:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    const/4 v2, 0x2

    sget-object v3, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->sClassName:Ljava/lang/Class;

    const/4 v4, 0x1

    if-nez v0, :cond_0

    new-array v0, v2, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v0, v1

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v0, v4

    const-string v5, "getInt"

    invoke-static {v3, v5, v0}, Loneid/c;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->mMethodNameGetInt:Ljava/lang/reflect/Method;

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->mMethodNameGetInt:Ljava/lang/reflect/Method;

    invoke-virtual {v0, v4}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    iget-object p0, p0, Lcom/transsion/hubsdk/aosp/os/TranAospSystemProperties;->mMethodNameGetInt:Ljava/lang/reflect/Method;

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p1, v0, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v4

    invoke-virtual {p0, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    instance-of p1, p0, Ljava/lang/Integer;

    if-eqz p1, :cond_1

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return v1
.end method
