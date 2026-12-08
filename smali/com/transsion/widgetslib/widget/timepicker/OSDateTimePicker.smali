.class public Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public final mCalendar:Ljava/util/Calendar;

.field public mChangedWheelFlags:I

.field public final mContext:Landroid/content/Context;

.field public mDayMinDisplayed:I

.field public final mDeferHandler:Landroid/os/Handler;

.field public final mDeferRunnable:Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;

.field public mDeferringUpdates:Z

.field public final mEndYear:I

.field public mLastChangedWheelType:I

.field public mLimitType:I

.field public final mNowTime:Ljava/util/Calendar;

.field public mRequireRelayout:Z

.field public final mStartYear:I

.field public final mVibrateRunnable:Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p2

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mCalendar:Ljava/util/Calendar;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const/16 p2, 0x76c

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mStartYear:I

    const/16 p2, 0x834

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mEndYear:I

    new-instance p2, Loneid/g;

    const/16 v0, 0x1b

    invoke-direct {p2, v0, p0}, Loneid/g;-><init>(ILjava/lang/Object;)V

    const/4 p2, 0x1

    iput p2, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mDayMinDisplayed:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mLimitType:I

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    iput-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mNowTime:Ljava/util/Calendar;

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mDeferringUpdates:Z

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mLastChangedWheelType:I

    iput v0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mChangedWheelFlags:I

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mDeferHandler:Landroid/os/Handler;

    new-instance v1, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;

    invoke-direct {v1, p0, v0}, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;-><init>(Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;I)V

    iput-object v1, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mDeferRunnable:Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;

    iput-boolean p2, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mRequireRelayout:Z

    new-instance v0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;

    invoke-direct {v0, p0, p2}, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;-><init>(Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;I)V

    iput-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mVibrateRunnable:Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mContext:Landroid/content/Context;

    return-void
.end method

.method private getSelectedHourOfDay()I
    .locals 2

    const/16 v0, 0xa

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mCalendar:Ljava/util/Calendar;

    invoke-virtual {p0, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const/16 v1, 0x9

    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    add-int/lit8 v0, v0, 0xc

    rem-int/lit8 v0, v0, 0x18

    :cond_0
    return v0
.end method


# virtual methods
.method public getDayWheel()Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getEndYear()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mEndYear:I

    return p0
.end method

.method public getFormatWheel()Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getHourWheel()Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getMinuteWheel()Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getMonthDayWheel()Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getMonthWheel()Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getStartYear()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mStartYear:I

    return p0
.end method

.method public getYearWheelView()Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final onDetachedFromWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method public final onGlobalLayout()V
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-boolean p0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mRequireRelayout:Z

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 p0, 0x0

    throw p0
.end method

.method public final onMeasure(II)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method

.method public final onVibrate()V
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    sget-boolean v1, Lcom/transsion/widgetslib/util/Utils;->IS_4D_VIBRATE_SUPPORT:Z

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mVibrateRunnable:Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v1

    if-nez v1, :cond_0

    const-wide/16 v1, 0x32

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public setOnDateChangeListener(Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$OnDateTimeChangeListener;)V
    .locals 0

    return-void
.end method

.method public setOnDialogDismissListener(Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnDialogDismissListener;)V
    .locals 0

    return-void
.end method

.method public setOnWheelInvalidInputListener(Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$OnWheelInvalidInputListener;)V
    .locals 0

    return-void
.end method

.method public setRequireRelayout(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mRequireRelayout:Z

    return-void
.end method

.method public setSoundEffect(Z)V
    .locals 0

    return-void
.end method

.method public setSoundEffectResource(I)V
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ResourceType"
        }
    .end annotation

    return-void
.end method

.method public setTimeLimitType(I)V
    .locals 5

    iget v0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mLimitType:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mLimitType:I

    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mCalendar:Ljava/util/Calendar;

    const/4 v4, 0x0

    if-ne p1, v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mNowTime:Ljava/util/Calendar;

    if-ne p1, v2, :cond_2

    invoke-virtual {v3, p0}, Ljava/util/Calendar;->before(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_2
    if-ne p1, v1, :cond_3

    invoke-virtual {v3, p0}, Ljava/util/Calendar;->after(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    :goto_0
    invoke-virtual {p0}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Calendar;

    move p1, v2

    goto :goto_2

    :cond_3
    :goto_1
    const/4 p0, 0x0

    move p1, v4

    :goto_2
    if-eqz p1, :cond_4

    if-eqz p0, :cond_4

    invoke-virtual {p0, v2}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {v3, v2, p1}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {v3, v1, p1}, Ljava/util/Calendar;->set(II)V

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v3, p1, v0}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xb

    invoke-virtual {p0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v3, p1, v0}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xc

    invoke-virtual {p0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-virtual {v3, p1, p0}, Ljava/util/Calendar;->set(II)V

    const/16 p0, 0xd

    invoke-virtual {v3, p0, v4}, Ljava/util/Calendar;->set(II)V

    const/16 p0, 0xe

    invoke-virtual {v3, p0, v4}, Ljava/util/Calendar;->set(II)V

    :cond_4
    return-void
.end method

.method public setWheelBackgroundColor(I)V
    .locals 0

    return-void
.end method

.method public setWheelBackgroundColorRes(I)V
    .locals 2

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-object v1, Landroidx/core/app/ActivityCompat;->sLock:Ljava/lang/Object;

    invoke-static {v0, p1}, Landroidx/core/content/ContextCompat$Api23Impl;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->setWheelBackgroundColor(I)V

    :cond_0
    return-void
.end method
