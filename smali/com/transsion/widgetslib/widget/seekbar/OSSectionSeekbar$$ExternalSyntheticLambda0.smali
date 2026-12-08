.class public final synthetic Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget v0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$$ExternalSyntheticLambda0;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;

    const-string v1, "this$0"

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    sget v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->$r8$clinit:I

    invoke-static {p0, v1}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/transsion/widgetslib/util/VibrateUtils;->METHOD_VIBRATE:Ljava/lang/reflect/Method;

    const-string v0, "context"

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->mContext:Landroid/content/Context;

    invoke-static {p0, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "Cam_mode_sw.he"

    :try_start_0
    sget-object v1, Lcom/transsion/widgetslib/util/VibrateUtils;->instance:Ljava/lang/Object;

    if-eqz v1, :cond_0

    sget-object v2, Lcom/transsion/widgetslib/util/VibrateUtils;->BUNDLE_VIBRATE:Landroid/os/Bundle;

    invoke-virtual {v2}, Landroid/os/Bundle;->clear()V

    const-string v3, "tran_vibrate_package"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, v3, p0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p0, Lcom/transsion/widgetslib/util/VibrateUtils;->METHOD_VIBRATE:Ljava/lang/reflect/Method;

    if-eqz p0, :cond_0

    filled-new-array {v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to invoke vibrate "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    const-string v1, "VibrateUtils"

    invoke-static {v1, p0, v0}, Loneid/c;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void

    :goto_1
    sget v0, Lcom/transsion/widgetslib/widget/seekbar/OSSectionSeekbar;->$r8$clinit:I

    invoke-static {p0, v1}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
