.class public final Landroidx/lifecycle/MethodCallsLogger;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final mCalledMethods:Ljava/util/HashMap;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroidx/lifecycle/MethodCallsLogger;->mCalledMethods:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final with(Ljava/lang/String;)Landroidx/lifecycle/MutableLiveData;
    .locals 2

    iget-object p0, p0, Landroidx/lifecycle/MethodCallsLogger;->mCalledMethods:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/transsion/dualapp/utils/LiveDataBus$BusMutableLiveData;-><init>(I)V

    invoke-virtual {p0, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/lifecycle/MutableLiveData;

    return-object p0
.end method
