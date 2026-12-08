.class public final Lcom/transsion/dualapp/utils/UiOffloadThread;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final mUiOffloadThread:Lcom/transsion/dualapp/utils/UiOffloadThread;


# instance fields
.field public final mExecutorService:Ljava/util/concurrent/ExecutorService;

.field public final mPSExecutorService:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/transsion/dualapp/utils/UiOffloadThread;

    invoke-direct {v0}, Lcom/transsion/dualapp/utils/UiOffloadThread;-><init>()V

    sput-object v0, Lcom/transsion/dualapp/utils/UiOffloadThread;->mUiOffloadThread:Lcom/transsion/dualapp/utils/UiOffloadThread;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/dualapp/utils/UiOffloadThread;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/dualapp/utils/UiOffloadThread;->mPSExecutorService:Ljava/util/concurrent/ExecutorService;

    return-void
.end method


# virtual methods
.method public final submit(Ljava/lang/Runnable;)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/dualapp/utils/UiOffloadThread;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method
