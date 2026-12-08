.class public final Lcom/transsion/gslb/ListenerBean;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final domains:[Ljava/lang/String;

.field public final initListener:Lcom/transsion/gslb/GslbSdk$InitListener;

.field public final resultListener:Landroidx/transition/ViewUtilsBase;

.field public final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroidx/transition/ViewUtilsBase;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/gslb/ListenerBean;->url:Ljava/lang/String;

    iput-object p2, p0, Lcom/transsion/gslb/ListenerBean;->resultListener:Landroidx/transition/ViewUtilsBase;

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;Lcom/transsion/gslb/GslbSdk$InitListener;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/gslb/ListenerBean;->domains:[Ljava/lang/String;

    iput-object p2, p0, Lcom/transsion/gslb/ListenerBean;->initListener:Lcom/transsion/gslb/GslbSdk$InitListener;

    return-void
.end method
