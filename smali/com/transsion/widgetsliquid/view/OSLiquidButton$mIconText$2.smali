.class public final Lcom/transsion/widgetsliquid/view/OSLiquidButton$mIconText$2;
.super Lkotlin/jvm/internal/Lambda;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic $context:Landroid/content/Context;

.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetsliquid/view/OSLiquidButton$mIconText$2;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidButton$mIconText$2;->$context:Landroid/content/Context;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke$1()Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidButton$mIconText$2;->$context:Landroid/content/Context;

    iget p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidButton$mIconText$2;->$r8$classId:I

    const/4 v1, 0x0

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance p0, Lcom/transsion/widgetslib/widget/OSIconTextView;

    const/4 v2, 0x0

    const/16 v3, 0xe

    invoke-direct {p0, v0, v2, v3}, Lcom/transsion/widgetslib/widget/OSIconTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setClickable(Z)V

    return-object p0

    :goto_0
    new-instance p0, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;

    invoke-direct {p0, v0}, Lcom/transsion/widgetslib/widget/OsPressSmoothCornerDrawable;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setClickable(Z)V

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
