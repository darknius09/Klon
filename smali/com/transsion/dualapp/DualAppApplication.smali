.class public Lcom/transsion/dualapp/DualAppApplication;
.super Landroid/app/Application;
.source "SourceFile"


# static fields
.field public static sContext:Lcom/transsion/dualapp/DualAppApplication;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCreate()V
    .locals 3

    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    const-string v0, "DualAppApplication"

    const-string v1, "DualAppApplication onCreate"

    invoke-static {v0, v1}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lokhttp3/Cookie$Companion;->sInstance$1:Lokhttp3/Cookie$Companion;

    if-nez v0, :cond_0

    new-instance v0, Lokhttp3/Cookie$Companion;

    invoke-direct {v0}, Lokhttp3/Cookie$Companion;-><init>()V

    sput-object v0, Lokhttp3/Cookie$Companion;->sInstance$1:Lokhttp3/Cookie$Companion;

    :cond_0
    sget-object v0, Lokhttp3/Cookie$Companion;->sInstance$1:Lokhttp3/Cookie$Companion;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lokhttp3/Cookie$Companion;->sContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/transsion/hubsdk/common/verifykey/TranVerifyKeyManager;->verify(Landroid/content/Context;)V

    sget-boolean v0, Lcom/transsion/hubsdk/common/util/TranSdkLog;->DEBUG:Z

    sput-object p0, Lcom/transsion/dualapp/DualAppApplication;->sContext:Lcom/transsion/dualapp/DualAppApplication;

    invoke-static {p0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    sget-boolean v0, Lcom/transsion/dualapp/Constants;->IS_FPSTART_SUPPORT:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v2, "android.hardware.fingerprint"

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    sput-boolean v0, Lcom/transsion/dualapp/Constants;->IS_FPSTART_SUPPORT:Z

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Loneid/a;->createAll(Landroid/content/Context;)V

    new-instance v0, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.LOCALE_CHANGED"

    invoke-direct {v0, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcom/transsion/dualapp/DualAppApplication$1;

    invoke-direct {v2, v1, p0}, Lcom/transsion/dualapp/DualAppApplication$1;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    new-instance v0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;

    invoke-direct {v0, p0, v1}, Lcom/hoffnung/tpms_sdk/TPMSDelegator;-><init>(Landroid/content/Context;I)V

    sput-object v0, Lcom/hoffnung/tpms_sdk/TPMSDelegator;->INSTANCE:Lcom/hoffnung/tpms_sdk/TPMSDelegator;

    return-void
.end method
