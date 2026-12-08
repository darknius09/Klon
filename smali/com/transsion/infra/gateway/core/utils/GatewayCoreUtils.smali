.class public abstract Lcom/transsion/infra/gateway/core/utils/GatewayCoreUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final L:Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/transsion/core/log/ObjectLogUtils$Builder;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/transsion/core/log/ObjectLogUtils$Builder;-><init>(I)V

    sget-object v2, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->T:[C

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const-string v4, "gateway_core"

    const/16 v5, 0xc

    if-ge v3, v5, :cond_1

    invoke-virtual {v4, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v5

    if-nez v5, :cond_0

    move v3, v2

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    move v3, v1

    :goto_1
    if-eqz v3, :cond_2

    const-string v3, ""

    iput-object v3, v0, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sGlobalTag:Ljava/lang/String;

    goto :goto_2

    :cond_2
    iput-object v4, v0, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sGlobalTag:Ljava/lang/String;

    move v1, v2

    :goto_2
    iput-boolean v1, v0, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sTagIsSpace:Z

    iput-boolean v2, v0, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sLogSwitch:Z

    iput-boolean v2, v0, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sLogHeadSwitch:Z

    iput-boolean v2, v0, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sLogBorderSwitch:Z

    new-instance v1, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;

    invoke-direct {v1, v0}, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;-><init>(Lcom/transsion/core/log/ObjectLogUtils$Builder;)V

    sput-object v1, Lcom/transsion/infra/gateway/core/utils/GatewayCoreUtils;->L:Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;

    return-void
.end method
