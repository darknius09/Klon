.class public abstract Lcom/transsion/dualapp/utils/LiveDataBus$SingletonHolder;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final DEFAULT_BUS:Landroidx/lifecycle/MethodCallsLogger;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/lifecycle/MethodCallsLogger;

    invoke-direct {v0}, Landroidx/lifecycle/MethodCallsLogger;-><init>()V

    sput-object v0, Lcom/transsion/dualapp/utils/LiveDataBus$SingletonHolder;->DEFAULT_BUS:Landroidx/lifecycle/MethodCallsLogger;

    return-void
.end method
