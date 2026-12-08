.class public final Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public mPlayVolume:F

.field public mSoundId:I

.field public mSoundPool:Landroid/media/SoundPool;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/media/SoundPool$Builder;

    invoke-direct {v0}, Landroid/media/SoundPool$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/media/SoundPool$Builder;->build()Landroid/media/SoundPool;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView$SoundHelper;->mSoundPool:Landroid/media/SoundPool;

    return-void
.end method
