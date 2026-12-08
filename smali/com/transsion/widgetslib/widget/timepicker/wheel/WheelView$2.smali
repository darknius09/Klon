.class public final Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/dynamicanimation/animation/DynamicAnimation$OnAnimationUpdateListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$2;->$r8$classId:I

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$2;->this$0:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroidx/dynamicanimation/animation/SpringAnimation;FF)V
    .locals 0

    iget p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$2;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$2;->this$0:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScroller:Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;

    invoke-virtual {p1}, Lcom/transsion/widgetslib/widget/timepicker/wheel/FixedScroller;->getFixedFlingValue()F

    move-result p1

    add-float/2addr p1, p2

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mScrollOffsetY:F

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->invalidateIfYChanged()V

    return-void

    :goto_0
    check-cast p0, Lcom/transsion/widgetslib/view/swipmenu/OverScroller$SplineOverScroller;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
