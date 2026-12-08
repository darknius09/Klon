.class public final Lcom/transsion/hubsdk/core/graphics/TranThubCanvas;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/graphics/ITranCanvasAdapter;


# instance fields
.field public final mService:Lcom/transsion/hubsdk/graphics/TranCanvas;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/transsion/hubsdk/graphics/TranCanvas;

    invoke-direct {v0}, Lcom/transsion/hubsdk/graphics/TranCanvas;-><init>()V

    iput-object v0, p0, Lcom/transsion/hubsdk/core/graphics/TranThubCanvas;->mService:Lcom/transsion/hubsdk/graphics/TranCanvas;

    return-void
.end method


# virtual methods
.method public final drawSmoothRoundRect(Landroid/graphics/Canvas;FFFFFLandroid/graphics/Paint;)V
    .locals 8

    iget-object v0, p0, Lcom/transsion/hubsdk/core/graphics/TranThubCanvas;->mService:Lcom/transsion/hubsdk/graphics/TranCanvas;

    if-eqz v0, :cond_0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move-object v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/transsion/hubsdk/graphics/TranCanvas;->drawSmoothRoundRect(Landroid/graphics/Canvas;FFFFFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    const-string p0, "TranThubCanvas"

    const-string p1, "cannot get core"

    invoke-static {p0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public final smoothcornerCubicEdgeEnabled()Z
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/graphics/TranThubCanvas;->mService:Lcom/transsion/hubsdk/graphics/TranCanvas;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/transsion/hubsdk/graphics/TranCanvas;->smoothcornerCubicEdgeEnabled()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
