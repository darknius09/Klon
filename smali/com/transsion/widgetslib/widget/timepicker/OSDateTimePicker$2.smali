.class public final Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;->this$0:Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;->$r8$classId:I

    const/4 v1, 0x0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;->this$0:Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;

    packed-switch v0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mDeferringUpdates:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mDeferringUpdates:Z

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mChangedWheelFlags:I

    iput v1, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mChangedWheelFlags:I

    and-int/lit8 v1, v0, 0x2

    const/4 v2, 0x7

    const/4 v3, 0x6

    const/4 v4, 0x5

    const/4 v5, 0x3

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_2

    const/4 v0, 0x2

    goto :goto_0

    :cond_2
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_3

    move v0, v5

    goto :goto_0

    :cond_3
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_4

    const/4 v0, 0x4

    goto :goto_0

    :cond_4
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_5

    move v0, v4

    goto :goto_0

    :cond_5
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_6

    move v0, v3

    goto :goto_0

    :cond_6
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_7

    move v0, v2

    goto :goto_0

    :cond_7
    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mLastChangedWheelType:I

    :goto_0
    if-eq v0, v5, :cond_9

    if-eq v0, v4, :cond_8

    if-eq v0, v3, :cond_8

    if-eq v0, v2, :cond_8

    goto :goto_1

    :cond_8
    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->onVibrate()V

    :cond_9
    :goto_1
    return-void

    :goto_2
    sget v0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->$r8$clinit:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "haptic_feedback_enabled"

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
