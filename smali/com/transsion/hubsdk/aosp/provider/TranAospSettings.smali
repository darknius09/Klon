.class public final Lcom/transsion/hubsdk/aosp/provider/TranAospSettings;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/provider/ITranSettingsAdapter;


# static fields
.field public static final sClassName:Ljava/lang/Class;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "android.provider.Settings$Secure"

    invoke-static {v0}, Loneid/c;->getClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/transsion/hubsdk/aosp/provider/TranAospSettings;->sClassName:Ljava/lang/Class;

    const-string v0, "android.provider.Settings$System"

    invoke-static {v0}, Loneid/c;->getClass(Ljava/lang/String;)Ljava/lang/Class;

    const-string v0, "android.provider.Settings$Global"

    invoke-static {v0}, Loneid/c;->getClass(Ljava/lang/String;)Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public final putSecureIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    .locals 7

    const/4 p0, 0x4

    new-array v0, p0, [Ljava/lang/Class;

    const/4 v1, 0x0

    const-class v2, Landroid/content/ContentResolver;

    aput-object v2, v0, v1

    const-class v2, Ljava/lang/String;

    const/4 v3, 0x1

    aput-object v2, v0, v3

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x2

    aput-object v2, v0, v4

    const/4 v5, 0x3

    aput-object v2, v0, v5

    sget-object v2, Lcom/transsion/hubsdk/aosp/provider/TranAospSettings;->sClassName:Ljava/lang/Class;

    const-string v6, "putIntForUser"

    invoke-static {v2, v6, v0}, Loneid/c;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    :try_start_0
    invoke-virtual {v0, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    new-array p0, p0, [Ljava/lang/Object;

    aput-object p1, p0, v1

    aput-object p2, p0, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p0, v4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p0, v5

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    instance-of p1, p0, Ljava/lang/Boolean;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "putSecureIntForUser fail "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-boolean p1, Lcom/transsion/hubsdk/common/util/TranSdkLog;->DEBUG:Z

    const-string p1, "TranAospSettings"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return v1
.end method
