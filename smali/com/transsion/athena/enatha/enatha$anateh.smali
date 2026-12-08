.class public final Lcom/transsion/athena/enatha/enatha$anateh;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/gslb/GslbSdk$InitListener;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:I

.field public final synthetic c:Lcom/transsion/athena/config/data/model/athena;

.field public final synthetic d:Lcom/transsion/athena/enatha/enatha;


# direct methods
.method public constructor <init>(Lcom/transsion/athena/enatha/enatha;Ljava/lang/String;ILcom/transsion/athena/config/data/model/athena;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/athena/enatha/enatha$anateh;->d:Lcom/transsion/athena/enatha/enatha;

    iput-object p2, p0, Lcom/transsion/athena/enatha/enatha$anateh;->a:Ljava/lang/String;

    iput p3, p0, Lcom/transsion/athena/enatha/enatha$anateh;->b:I

    iput-object p4, p0, Lcom/transsion/athena/enatha/enatha$anateh;->c:Lcom/transsion/athena/config/data/model/athena;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onInitFail()V
    .locals 0

    return-void
.end method

.method public final onInitSuccess(Ljava/util/HashMap;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/transsion/athena/enatha/enatha$anateh;->d:Lcom/transsion/athena/enatha/enatha;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lcom/transsion/athena/enatha/enatha$anateh;->a:Ljava/lang/String;

    iget v1, p0, Lcom/transsion/athena/enatha/enatha$anateh;->b:I

    iget-object p0, p0, Lcom/transsion/athena/enatha/enatha$anateh;->c:Lcom/transsion/athena/config/data/model/athena;

    invoke-static {v0, v1, p0, p1}, Lcom/transsion/athena/enatha/enatha;->a(Ljava/lang/String;ILcom/transsion/athena/config/data/model/athena;Ljava/lang/String;)V

    return-void
.end method
