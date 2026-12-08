.class public Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager$TranPackageDeleteObserver;
.super Lcom/transsion/hubsdk/content/pm/ITranPackageDeleteObserver$Stub;
.source "SourceFile"


# instance fields
.field private mObserver:Lcom/transsion/hubsdk/aosp/content/pm/TranAospPackageManagerExt$ITranPackageDeleteObserver;

.field final synthetic this$0:Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;


# direct methods
.method public constructor <init>(Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;Lcom/transsion/hubsdk/aosp/content/pm/TranAospPackageManagerExt$ITranPackageDeleteObserver;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager$TranPackageDeleteObserver;->this$0:Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager;

    invoke-direct {p0}, Lcom/transsion/hubsdk/content/pm/ITranPackageDeleteObserver$Stub;-><init>()V

    iput-object p2, p0, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager$TranPackageDeleteObserver;->mObserver:Lcom/transsion/hubsdk/aosp/content/pm/TranAospPackageManagerExt$ITranPackageDeleteObserver;

    return-void
.end method


# virtual methods
.method public packageDeleted(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object p0, p0, Lcom/transsion/hubsdk/core/content/pm/TranThubPackageManager$TranPackageDeleteObserver;->mObserver:Lcom/transsion/hubsdk/aosp/content/pm/TranAospPackageManagerExt$ITranPackageDeleteObserver;

    if-eqz p0, :cond_0

    check-cast p0, Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;

    iget-object p0, p0, Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    invoke-static {p0}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
