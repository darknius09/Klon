.class public final synthetic Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/dynamicanimation/animation/DynamicAnimation$OnAnimationUpdateListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda4;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda4;->f$0:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroidx/dynamicanimation/animation/SpringAnimation;FF)V
    .locals 0

    iget p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda4;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda4;->f$0:Landroid/view/View;

    const-string p3, "$hostView"

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    sget p1, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->$r8$clinit:I

    invoke-static {p0, p3}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setScaleY(F)V

    return-void

    :goto_0
    sget p1, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->$r8$clinit:I

    invoke-static {p0, p3}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setScaleY(F)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
