.class public final Lcom/transsion/athena/hatnea/hatnea$athena;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$OnWheelChangedListener;
.implements Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOif;


# instance fields
.field public final a:Ljava/lang/Object;

.field public b:I

.field public final c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Lcom/transsion/hubsdk/api/os/TranUserManager;

    invoke-direct {p1}, Lcom/transsion/hubsdk/api/os/TranUserManager;-><init>()V

    iput-object p1, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->a:Ljava/lang/Object;

    new-instance p1, Lcom/transsion/hubsdk/api/os/storage/TranStorageManager;

    invoke-direct {p1}, Lcom/transsion/hubsdk/api/os/storage/TranStorageManager;-><init>()V

    iput-object p1, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->c:Ljava/lang/Object;

    .line 1
    sget-object p1, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33111:Ljava/lang/String;

    .line 2
    invoke-static {p1}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result p1

    const-string v0, "TranUserHandleManager"

    if-eqz p1, :cond_0

    const-string p1, "TranThubUserHandleManager"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/transsion/hubsdk/core/os/TranThubUserHandleManager;

    invoke-direct {p1}, Lcom/transsion/hubsdk/core/os/TranThubUserHandleManager;-><init>()V

    goto :goto_0

    :cond_0
    const-string p1, "TranAospUserHandleManager"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lokhttp3/Cookie$Companion;

    invoke-direct {p1}, Lokhttp3/Cookie$Companion;-><init>()V

    .line 3
    :goto_0
    invoke-interface {p1}, Lcom/transsion/hubsdk/interfaces/os/ITranUserHandleManagerAdapter;->getIdentifier()I

    move-result p1

    .line 4
    iput p1, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->b:I

    return-void
.end method

.method public constructor <init>(Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;)V
    .locals 0

    .line 5
    iput-object p1, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;->z1OoOif()Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif$z1OoOdo;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->a:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>([BILjava/util/LinkedList;)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->a:Ljava/lang/Object;

    iput p2, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->b:I

    iput-object p3, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final isMemoryLow()Z
    .locals 5

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v0

    iget-object p0, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->c:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/hubsdk/api/os/storage/TranStorageManager;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33161:Ljava/lang/String;

    invoke-static {v2}, Lcom/transsion/hubsdk/common/version/TranVersion;->isIntegratedThubCore(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "TranStorageManager"

    if-eqz v2, :cond_0

    const-string v2, "TranThubStorageManager"

    invoke-static {v3, v2}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/transsion/hubsdk/api/os/storage/TranStorageManager;->mThubService:Lcom/transsion/hubsdk/core/os/storage/TranThubStorageManager;

    if-nez v2, :cond_1

    new-instance v2, Lcom/transsion/hubsdk/core/os/storage/TranThubStorageManager;

    invoke-direct {v2}, Lcom/transsion/hubsdk/core/os/storage/TranThubStorageManager;-><init>()V

    iput-object v2, p0, Lcom/transsion/hubsdk/api/os/storage/TranStorageManager;->mThubService:Lcom/transsion/hubsdk/core/os/storage/TranThubStorageManager;

    goto :goto_0

    :cond_0
    const-string v2, "TranAospStorageManager"

    invoke-static {v3, v2}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/transsion/hubsdk/api/os/storage/TranStorageManager;->mAospService:Lcom/transsion/hubsdk/aosp/os/storage/TranAospStorageManager;

    if-nez v2, :cond_1

    new-instance v2, Lcom/transsion/hubsdk/aosp/os/storage/TranAospStorageManager;

    invoke-direct {v2}, Lcom/transsion/hubsdk/aosp/os/storage/TranAospStorageManager;-><init>()V

    iput-object v2, p0, Lcom/transsion/hubsdk/api/os/storage/TranStorageManager;->mAospService:Lcom/transsion/hubsdk/aosp/os/storage/TranAospStorageManager;

    :cond_1
    :goto_0
    invoke-interface {v2}, Lcom/transsion/hubsdk/interfaces/os/storage/ITranStorageManagerAdapter;->getStorageLowBytes()J

    move-result-wide v2

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v4, "usableSpace: "

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " storageLowBytes: "

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v4, "CreateProfileFailManager"

    invoke-static {v4, p0}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    cmp-long p0, v0, v2

    if-gez p0, :cond_2

    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public final onWheelItemChanged(I)V
    .locals 2

    iget-object p0, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->c:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mDeferringUpdates:Z

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mCalendar:Ljava/util/Calendar;

    iget v1, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mDayMinDisplayed:I

    add-int/2addr v1, p1

    const/4 p1, 0x5

    invoke-virtual {v0, p1, v1}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->onVibrate()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x3

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mLastChangedWheelType:I

    iget p1, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mChangedWheelFlags:I

    const/16 v0, 0x8

    or-int/2addr p1, v0

    iput p1, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mChangedWheelFlags:I

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mDeferHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker;->mDeferRunnable:Lcom/transsion/widgetslib/widget/timepicker/OSDateTimePicker$2;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v0, 0x96

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final z1OoOdo()I
    .locals 0

    .line 1
    iget p0, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->b:I

    return p0
.end method

.method public final z1OoOdo(Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOif;)V
    .locals 0

    .line 2
    iget-object p1, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->c:Ljava/lang/Object;

    check-cast p1, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;

    iget-object p1, p1, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOdo:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOnew;

    iget-boolean p1, p1, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOnew;->z1OoOfor:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    :goto_0
    iput p1, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->b:I

    return-void
.end method

.method public final z1OoOdo(Landroid/view/MotionEvent;)Z
    .locals 8

    iget-object v0, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->c:Ljava/lang/Object;

    check-cast v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;

    iget-object v1, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOdo:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOnew;

    iget v1, v1, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOnew;->z1OoOdo:I

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    const/4 v4, 0x1

    if-eq v1, v3, :cond_0

    invoke-virtual {v0}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOnew()V

    iget-object p0, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOdo;

    invoke-virtual {v0, p0}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOdo(Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOif;)V

    return v4

    .line 3
    :cond_0
    iget-object v1, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOfloat:Landroid/view/VelocityTracker;

    if-nez v1, :cond_1

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v1

    iput-object v1, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOfloat:Landroid/view/VelocityTracker;

    .line 4
    :cond_1
    iget-object v1, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOfloat:Landroid/view/VelocityTracker;

    invoke-virtual {v1, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    iget-boolean v1, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoObyte:Z

    if-eqz v1, :cond_2

    iget-object p0, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOif:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoObyte/z1OoOfor;

    invoke-interface {p0}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoObyte/z1OoOfor;->getView()Landroid/view/View;

    move-result-object p0

    const/4 v1, 0x2

    new-array v1, v1, [I

    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result p0

    aget v3, v1, v2

    int-to-float v3, v3

    add-float/2addr p0, v3

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr p0, v3

    float-to-int p0, p0

    iput p0, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOcatch:I

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p0

    aget p1, v1, v4

    int-to-float p1, p1

    add-float/2addr p0, p1

    add-float/2addr p0, v3

    float-to-int p0, p0

    iput p0, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOclass:I

    return v2

    :cond_2
    iget-object v1, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOif:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoObyte/z1OoOfor;

    invoke-interface {v1}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoObyte/z1OoOfor;->getView()Landroid/view/View;

    move-result-object v1

    iget-object p0, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->a:Ljava/lang/Object;

    check-cast p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOint;

    iget-object v3, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOint:Lcom/transsion/athena/hatnea/hatnea$athena;

    invoke-virtual {p0, v1, p1, v3}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOint;->z1OoOdo(Landroid/view/View;Landroid/view/MotionEvent;Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOif;)Z

    iget p1, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOint;->z1OoOdo:F

    iget v3, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOint;->z1OoOif:F

    iget-boolean v5, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOint;->z1OoOint:Z

    iget-object v6, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOdo:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOnew;

    iget-boolean v6, v6, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOnew;->z1OoOfor:Z

    if-ne v5, v6, :cond_3

    move v5, v4

    goto :goto_0

    :cond_3
    move v5, v2

    :goto_0
    iget v6, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOint;->z1OoOnew:F

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-lez v6, :cond_4

    move v6, v4

    goto :goto_1

    :cond_4
    move v6, v2

    :goto_1
    invoke-virtual {v0, p1, v3, v5, v6}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOdo(FFZZ)F

    move-result p1

    iget v3, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOint;->z1OoOif:F

    mul-float/2addr v3, p1

    iget p1, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOint;->z1OoOdo:F

    add-float/2addr p1, v3

    iget-object v3, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOfor:Lathena/athena/athena/athena/athena;

    iget-object v5, v3, Lathena/athena/athena/athena/athena;->b:Ljava/lang/Object;

    move-object v6, v5

    check-cast v6, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOint;

    iput-boolean v2, v6, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOint;->z1OoOtry:Z

    iget-object v2, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOdo:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOnew;

    iget-boolean v2, v2, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOnew;->z1OoOfor:Z

    if-eqz v2, :cond_5

    iget-boolean v6, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOint;->z1OoOint:Z

    if-nez v6, :cond_5

    cmpg-float v6, p1, v7

    if-lez v6, :cond_6

    :cond_5
    if-nez v2, :cond_7

    iget-boolean v2, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOint;->z1OoOint:Z

    if-eqz v2, :cond_7

    cmpl-float v2, p1, v7

    if-ltz v2, :cond_7

    :cond_6
    check-cast v5, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOint;

    iput-boolean v4, v5, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOint;->z1OoOtry:Z

    iget-boolean p0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOint;->z1OoOint:Z

    iput-boolean p0, v5, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOint;->z1OoObyte:Z

    invoke-virtual {v0, v3}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOdo(Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOif;)V

    iget-object p0, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOdo:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOnew;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_2

    :cond_7
    move v7, p1

    :goto_2
    invoke-virtual {v0, v1, v7}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOdo(Landroid/view/View;F)V

    return v4
.end method

.method public final z1OoOfor(Landroid/view/MotionEvent;)Z
    .locals 4

    iget-object p0, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->c:Ljava/lang/Object;

    check-cast p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;

    iget-object v0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOif:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoObyte/z1OoOfor;

    invoke-interface {v0}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoObyte/z1OoOfor;->getView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [I

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    aget v3, v1, v0

    int-to-float v3, v3

    add-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOcatch:I

    iput v2, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOvoid:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    const/4 v2, 0x1

    aget v1, v1, v2

    int-to-float v1, v1

    add-float/2addr v0, v1

    add-float/2addr v0, v3

    float-to-int v0, v0

    iput v0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOclass:I

    iput v0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoObreak:I

    const-string v0, "BounceEffect"

    const-string v1, "touch down overscroll"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOfloat:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOfloat:Landroid/view/VelocityTracker;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    :goto_0
    iget-object p0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOfloat:Landroid/view/VelocityTracker;

    invoke-virtual {p0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    return v2
.end method

.method public final z1OoOif(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object p0, p0, Lcom/transsion/athena/hatnea/hatnea$athena;->c:Ljava/lang/Object;

    check-cast p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;

    iget-object p1, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOdo;

    invoke-virtual {p0, p1}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOdo(Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew$z1OoOif;)V

    iget-object p1, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOfloat:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->recycle()V

    const/4 p1, 0x0

    iput-object p1, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOfloat:Landroid/view/VelocityTracker;

    :cond_0
    const-string p1, "BounceEffect"

    const-string v0, "touch up overscroll"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean p1, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoObyte:Z

    iget-object p1, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOif:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoObyte/z1OoOfor;

    invoke-interface {p1}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoObyte/z1OoOfor;->getView()Landroid/view/View;

    iget-object p1, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOif:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoObyte/z1OoOfor;

    invoke-interface {p1}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoObyte/z1OoOfor;->getView()Landroid/view/View;

    move-result-object p1

    instance-of p1, p1, Landroidx/viewpager2/widget/ViewPager2;

    if-eqz p1, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    iget-object p1, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOif:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoObyte/z1OoOfor;

    invoke-interface {p1}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoObyte/z1OoOfor;->getView()Landroid/view/View;

    move-result-object p1

    instance-of p1, p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_2

    iget-object p0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOif:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoObyte/z1OoOfor;

    invoke-interface {p0}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoObyte/z1OoOfor;->getView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->stopScroll()V

    :cond_2
    const/4 p0, 0x1

    return p0
.end method
