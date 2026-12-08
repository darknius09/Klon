.class public final synthetic Lcom/transsion/widgetslib/widget/OSPopupWindow$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Lcom/transsion/widgetslib/widget/OSPopupWindow;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetslib/widget/OSPopupWindow;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/widgetslib/widget/OSPopupWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget v0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow$$ExternalSyntheticLambda0;->$r8$classId:I

    const/4 v1, 0x0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow$$ExternalSyntheticLambda0;->f$0:Lcom/transsion/widgetslib/widget/OSPopupWindow;

    const-string v2, "this$0"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAnchor:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->popupDirection(Landroid/view/View;)V

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->isUp:Z

    return-void

    :pswitch_1
    invoke-static {p0, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAnchor:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->popupDirection(Landroid/view/View;)V

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->isUp:Z

    return-void

    :pswitch_2
    invoke-static {p0, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAnchor:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->popupDirection(Landroid/view/View;)V

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->isUp:Z

    return-void

    :goto_0
    invoke-static {p0, v2}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->mAnchor:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/OSPopupWindow;->popupDirection(Landroid/view/View;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
