.class public final Lcom/transsion/hubsdk/core/provider/TranThubSettings;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/provider/ITranSettingsAdapter;


# instance fields
.field public mTranSettings:Lcom/transsion/hubsdk/provider/TranSettings;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p0, "settings_provider"

    invoke-static {p0}, Lcom/transsion/hubsdk/TranServiceManager;->getServiceIBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/hubsdk/provider/ITranSettings$Stub;->asInterface(Landroid/os/IBinder;)Lcom/transsion/hubsdk/provider/ITranSettings;

    return-void
.end method


# virtual methods
.method public final getTranSettingsImpl()Lcom/transsion/hubsdk/provider/TranSettings;
    .locals 1

    iget-object v0, p0, Lcom/transsion/hubsdk/core/provider/TranThubSettings;->mTranSettings:Lcom/transsion/hubsdk/provider/TranSettings;

    if-nez v0, :cond_0

    new-instance v0, Lcom/transsion/hubsdk/provider/TranSettings;

    invoke-direct {v0}, Lcom/transsion/hubsdk/provider/TranSettings;-><init>()V

    iput-object v0, p0, Lcom/transsion/hubsdk/core/provider/TranThubSettings;->mTranSettings:Lcom/transsion/hubsdk/provider/TranSettings;

    :cond_0
    iget-object p0, p0, Lcom/transsion/hubsdk/core/provider/TranThubSettings;->mTranSettings:Lcom/transsion/hubsdk/provider/TranSettings;

    return-object p0
.end method

.method public final putSecureIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/transsion/hubsdk/core/provider/TranThubSettings;->getTranSettingsImpl()Lcom/transsion/hubsdk/provider/TranSettings;

    move-result-object p0

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/transsion/hubsdk/provider/TranSettings;->putSecureIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)Z

    move-result p0

    return p0
.end method
