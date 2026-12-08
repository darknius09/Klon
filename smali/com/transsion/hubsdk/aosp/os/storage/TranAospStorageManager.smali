.class public final Lcom/transsion/hubsdk/aosp/os/storage/TranAospStorageManager;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/os/storage/ITranStorageManagerAdapter;


# static fields
.field public static final sClassName:Ljava/lang/Class;


# instance fields
.field public final mContext:Landroid/content/Context;

.field public mStorageManager:Landroid/os/storage/StorageManager;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "android.os.storage.StorageManager"

    invoke-static {v0}, Loneid/c;->getClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/transsion/hubsdk/aosp/os/storage/TranAospStorageManager;->sClassName:Ljava/lang/Class;

    const-string v0, "android.os.storage.VolumeInfo"

    invoke-static {v0}, Loneid/c;->getClass(Ljava/lang/String;)Ljava/lang/Class;

    const-string v0, "android.os.storage.DiskInfo"

    invoke-static {v0}, Loneid/c;->getClass(Ljava/lang/String;)Ljava/lang/Class;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sget-object v0, Lokhttp3/Cookie$Companion;->sContext:Landroid/content/Context;

    iput-object v0, p0, Lcom/transsion/hubsdk/aosp/os/storage/TranAospStorageManager;->mContext:Landroid/content/Context;

    new-instance p0, Lcom/transsion/athena/data/anateh/anehat;

    const/4 v1, 0x3

    invoke-direct {p0, v0, v1}, Lcom/transsion/athena/data/anateh/anehat;-><init>(Landroid/content/Context;I)V

    return-void
.end method


# virtual methods
.method public final getStorageLowBytes()J
    .locals 3

    iget-object v0, p0, Lcom/transsion/hubsdk/aosp/os/storage/TranAospStorageManager;->mStorageManager:Landroid/os/storage/StorageManager;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/transsion/hubsdk/aosp/os/storage/TranAospStorageManager;->mContext:Landroid/content/Context;

    const-class v1, Landroid/os/storage/StorageManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/storage/StorageManager;

    iput-object v0, p0, Lcom/transsion/hubsdk/aosp/os/storage/TranAospStorageManager;->mStorageManager:Landroid/os/storage/StorageManager;

    :cond_0
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    const-class v2, Ljava/io/File;

    aput-object v2, v0, v1

    sget-object v1, Lcom/transsion/hubsdk/aosp/os/storage/TranAospStorageManager;->sClassName:Ljava/lang/Class;

    const-string v2, "getStorageLowBytes"

    invoke-static {v1, v2, v0}, Loneid/c;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object p0, p0, Lcom/transsion/hubsdk/aosp/os/storage/TranAospStorageManager;->mStorageManager:Landroid/os/storage/StorageManager;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0, v0, v1}, Loneid/c;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_1

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method
