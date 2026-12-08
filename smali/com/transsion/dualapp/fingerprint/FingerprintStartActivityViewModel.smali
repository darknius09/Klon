.class public final Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;
.super Landroidx/lifecycle/AndroidViewModel;
.source "SourceFile"


# instance fields
.field public final mFingerprintStartState:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerprintStartState;

.field public final mMainHandler:Landroid/os/Handler;

.field public final mPackageBroadcastReceiver:Lcom/transsion/dualapp/DualAppApplication$1;

.field public final mPackageManager:Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;


# direct methods
.method public constructor <init>(Landroid/app/Application;)V
    .locals 1

    invoke-direct {p0, p1}, Landroidx/lifecycle/AndroidViewModel;-><init>(Landroid/app/Application;)V

    new-instance p1, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerprintStartState;

    invoke-direct {p1, p0}, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerprintStartState;-><init>(Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;)V

    iput-object p1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;->mFingerprintStartState:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerprintStartState;

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;->mMainHandler:Landroid/os/Handler;

    new-instance p1, Lcom/transsion/dualapp/DualAppApplication$1;

    invoke-direct {p1, p0}, Lcom/transsion/dualapp/DualAppApplication$1;-><init>(Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;)V

    iput-object p1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;->mPackageBroadcastReceiver:Lcom/transsion/dualapp/DualAppApplication$1;

    new-instance p1, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;

    invoke-direct {p1}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;-><init>()V

    iput-object p1, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;->mPackageManager:Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;

    return-void
.end method
