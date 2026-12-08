.class public final Lcom/transsion/hubsdk/aosp/view/TranAospWindowManager;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/view/ITranWindowManagerAdapter;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "android.view.IWindowManager$Stub"

    invoke-static {v0}, Loneid/c;->getClass(Ljava/lang/String;)Ljava/lang/Class;

    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Loneid/c;->getClass(Ljava/lang/String;)Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public final getUltraSmallAppMode(Ljava/lang/String;)I
    .locals 4

    const-string p0, "android.view.WindowManagerGlobal"

    invoke-static {p0}, Loneid/c;->getClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    const-string v2, "getWindowManagerService"

    invoke-static {p0, v2, v1}, Loneid/c;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    const/4 v1, 0x0

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, p0, v2}, Loneid/c;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v0

    const-string v3, "getUltraSmallAppMode"

    invoke-static {v1, v3, v2}, Loneid/c;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-eqz v1, :cond_1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v1, p1}, Loneid/c;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_1
    return v0
.end method
