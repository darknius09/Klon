.class public final Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller$1;
.super Loneid/a;
.source "SourceFile"


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller$1;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller$1;->this$0:Ljava/lang/Object;

    invoke-direct {p0}, Loneid/a;-><init>()V

    return-void
.end method


# virtual methods
.method public final getValue(Ljava/lang/Object;)F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller$1;->$r8$classId:I

    packed-switch p0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p1, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget p0, p1, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrY:I

    :goto_0
    int-to-float p0, p0

    return p0

    :goto_1
    check-cast p1, Lcom/transsion/widgetslib/view/swipmenu/OverScroller$SplineOverScroller;

    iget p0, p1, Lcom/transsion/widgetslib/view/swipmenu/OverScroller$SplineOverScroller;->mCurrentPosition:I

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final setValue(Ljava/lang/Object;F)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller$1;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller$1;->this$0:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    float-to-int p1, p2

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->mCurrY:I

    return-void

    :goto_0
    check-cast p1, Lcom/transsion/widgetslib/view/swipmenu/OverScroller$SplineOverScroller;

    sget-object p0, Lcom/transsion/widgetslib/view/swipmenu/OverScroller$SplineOverScroller;->SPLINE_POSITION:[F

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    float-to-int p0, p2

    iput p0, p1, Lcom/transsion/widgetslib/view/swipmenu/OverScroller$SplineOverScroller;->mCurrentPosition:I

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "setValue: \u5361\u987f\u8fc7\u6ee4 SPRING_PROPERTY value = "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "OverScroller"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
