.class public final Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;
.super Lkotlin/jvm/internal/Lambda;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;->this$0:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/widget/TextView;
    .locals 1

    iget v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;->this$0:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const v0, 0x7f0902b0

    .line 1
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    return-object p0

    :goto_0
    const v0, 0x7f0902b1

    .line 2
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Lcom/transsion/widgetsliquid/view/OSLiquidButton;
    .locals 1

    iget v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;->this$0:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const v0, 0x7f0902ad

    .line 3
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    return-object p0

    :goto_0
    const v0, 0x7f0902ae

    .line 4
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke$1()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;->$r8$classId:I

    iget-object v1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;->this$0:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;->invoke()Landroid/widget/TextView;

    move-result-object p0

    return-object p0

    :pswitch_1
    const p0, 0x7f0902ac

    invoke-virtual {v1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    return-object p0

    :pswitch_2
    const p0, 0x7f0902af

    invoke-virtual {v1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/transsion/widgetsliquid/effect/OSLiquidContainerRootLayout;

    return-object p0

    :pswitch_3
    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;->invoke()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p0

    return-object p0

    :pswitch_4
    const p0, 0x7f0901d0

    invoke-virtual {v1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/transsion/widgetsliquid/effect/OSMaskConstraintLayout;

    return-object p0

    :pswitch_5
    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;->invoke()Lcom/transsion/widgetsliquid/view/OSLiquidButton;

    move-result-object p0

    return-object p0

    :goto_0
    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$leftIcon$2;->invoke()Landroid/widget/TextView;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
