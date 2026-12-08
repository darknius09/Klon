.class public abstract Lcom/transsion/dualapp/Constants;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static IS_FPSTART_SUPPORT:Z

.field public static final IS_ITEL:Z

.field public static final IS_LITE:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "userdebug"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "eng"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    :cond_0
    const-string v0, "ro.os_dualapp_fp_start_support"

    invoke-static {v0}, Loneid/c;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "ro.os_fingerprint_quickapp_support"

    invoke-static {v1}, Loneid/c;->getInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1

    if-ne v1, v3, :cond_1

    goto :goto_0

    :cond_1
    move v3, v2

    :goto_0
    sput-boolean v3, Lcom/transsion/dualapp/Constants;->IS_FPSTART_SUPPORT:Z

    const-string v0, "ro.tranos.type"

    invoke-static {v0}, Loneid/c;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "itel"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/transsion/dualapp/Constants;->IS_ITEL:Z

    :try_start_0
    sget-object v0, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33181:Ljava/lang/String;

    invoke-static {v0}, Loneid/c;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/os/ITranSystemPropertiesAdapter;

    move-result-object v0

    invoke-interface {v0}, Lcom/transsion/hubsdk/interfaces/os/ITranSystemPropertiesAdapter;->getBoolean()Z

    move-result v2
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "getBooleanMethod:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-boolean v1, Lcom/transsion/hubsdk/common/util/TranSdkLog;->DEBUG:Z

    const-string v1, "TranSystemProperties"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    sput-boolean v2, Lcom/transsion/dualapp/Constants;->IS_LITE:Z

    return-void
.end method
