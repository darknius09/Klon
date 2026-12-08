.class public final Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerprintStartState;
.super Landroidx/lifecycle/LiveData;
.source "SourceFile"


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public final synthetic this$0:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;


# direct methods
.method public constructor <init>(Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerprintStartState;->this$0:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;

    invoke-direct {p0}, Landroidx/lifecycle/LiveData;-><init>()V

    return-void
.end method


# virtual methods
.method public final onActive()V
    .locals 5

    new-instance v0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    const/4 v1, 0x5

    invoke-direct {v0, v1, p0}, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Landroid/os/AsyncTask;->execute(Ljava/lang/Runnable;)V

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    const/16 v1, 0x3e7

    invoke-static {v1}, Lcom/transsion/hubsdk/api/os/TranUserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    iget-object p0, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerprintStartState;->this$0:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;

    iget-object v2, p0, Landroidx/lifecycle/AndroidViewModel;->mApplication:Landroid/app/Application;

    sget-object v3, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33141:Ljava/lang/String;

    invoke-static {v3}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Lcom/transsion/hubsdk/core/content/TranThubContext;

    invoke-direct {v3}, Lcom/transsion/hubsdk/core/content/TranThubContext;-><init>()V

    goto :goto_0

    :cond_0
    new-instance v3, Lokio/Segment$Companion;

    const/16 v4, 0x1d

    invoke-direct {v3, v4}, Lokio/Segment$Companion;-><init>(I)V

    :goto_0
    iget-object p0, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;->mPackageBroadcastReceiver:Lcom/transsion/dualapp/DualAppApplication$1;

    invoke-interface {v3, v2, p0, v1, v0}, Lcom/transsion/hubsdk/interfaces/content/ITranContextAdapter;->registerReceiverAsUser(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public final onInactive()V
    .locals 1

    iget-object p0, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerprintStartState;->this$0:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;

    iget-object v0, p0, Landroidx/lifecycle/AndroidViewModel;->mApplication:Landroid/app/Application;

    iget-object p0, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;->mPackageBroadcastReceiver:Lcom/transsion/dualapp/DualAppApplication$1;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method
