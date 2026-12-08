.class public final Lcom/transsion/hubsdk/api/os/storage/TranStorageManager;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public mAospService:Lcom/transsion/hubsdk/aosp/os/storage/TranAospStorageManager;

.field public mThubService:Lcom/transsion/hubsdk/core/os/storage/TranThubStorageManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p0, Landroid/util/ArrayMap;

    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    return-void
.end method
