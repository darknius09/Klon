.class public final Lcom/transsion/dualapp/utils/ResolveInstallUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static volatile mInstalledAppTreeSet:Ljava/util/TreeSet;

.field public static final mResolveInstallUtils:Lcom/transsion/dualapp/utils/ResolveInstallUtils;


# instance fields
.field public final mutableLiveDataMap:Ljava/util/HashMap;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/transsion/dualapp/utils/ResolveInstallUtils;

    invoke-direct {v0}, Lcom/transsion/dualapp/utils/ResolveInstallUtils;-><init>()V

    sput-object v0, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mResolveInstallUtils:Lcom/transsion/dualapp/utils/ResolveInstallUtils;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mutableLiveDataMap:Ljava/util/HashMap;

    return-void
.end method

.method public static getBadgedIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    sget-object p1, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33141:Ljava/lang/String;

    invoke-static {p1}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result p1

    const-string v0, "TranIconDrawableFactory"

    if-eqz p1, :cond_0

    const-string p1, "TranThubIconDrawableFactory"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/transsion/hubsdk/core/util/TranThubIconDrawableFactory;

    invoke-direct {p1}, Lcom/transsion/hubsdk/core/util/TranThubIconDrawableFactory;-><init>()V

    goto :goto_0

    :cond_0
    const-string p1, "TranAospIconDrawableFactory"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/transsion/hubsdk/aosp/util/TranAospIconDrawableFactory;

    invoke-direct {p1}, Lcom/transsion/hubsdk/aosp/util/TranAospIconDrawableFactory;-><init>()V

    :goto_0
    invoke-interface {p1, p0}, Lcom/transsion/hubsdk/interfaces/util/ITranIconDrawableFactoryAdapter;->getBadgedIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method
