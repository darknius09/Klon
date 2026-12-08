.class public final Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final mFingerprints:Ljava/util/ArrayList;

.field public mInfo:Landroid/content/pm/ApplicationInfo;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;->mFingerprints:Ljava/util/ArrayList;

    return-void
.end method
