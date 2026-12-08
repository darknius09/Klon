.class public final Lcom/transsion/hubsdk/aosp/view/TranAospView;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/view/ITranViewAdapter;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "android.view.View"

    invoke-static {v0}, Loneid/c;->getClass(Ljava/lang/String;)Ljava/lang/Class;

    const-string v0, "android.view.View$ListenerInfo"

    invoke-static {v0}, Loneid/c;->getClass(Ljava/lang/String;)Ljava/lang/Class;

    const-string v0, "android.view.Window"

    invoke-static {v0}, Loneid/c;->getClass(Ljava/lang/String;)Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public final getUnionRenderEffect(Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;)Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;
    .locals 0

    sget-boolean p0, Lcom/transsion/hubsdk/common/util/TranSdkLog;->DEBUG:Z

    const-string p0, "TranAospView"

    const-string p1, "getUnionRenderEffect not support"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public final setUnionRenderEffect(Landroid/view/View;Lcom/transsion/hubsdk/api/view/TranUnionRenderEffectProxy;)V
    .locals 0

    sget-boolean p0, Lcom/transsion/hubsdk/common/util/TranSdkLog;->DEBUG:Z

    const-string p0, "TranAospView"

    const-string p1, "setUnionRenderEffect not support"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
