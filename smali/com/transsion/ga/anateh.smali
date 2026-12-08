.class public final Lcom/transsion/ga/anateh;
.super Ljava/lang/Exception;
.source "SourceFile"


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public final b:Ljava/lang/String;

.field public final c:Landroid/os/Bundle;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iput-object p1, p0, Lcom/transsion/ga/anateh;->b:Ljava/lang/String;

    iput-object p2, p0, Lcom/transsion/ga/anateh;->c:Landroid/os/Bundle;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iput-object p1, p0, Lcom/transsion/ga/anateh;->b:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/transsion/ga/anateh;->c:Landroid/os/Bundle;

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 2

    sget-object v0, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    new-instance v1, Lcom/transsion/ga/anateh;

    invoke-direct {v1, p0, p1}, Lcom/transsion/ga/anateh;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    invoke-virtual {v0, v1}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V

    return-void
.end method
