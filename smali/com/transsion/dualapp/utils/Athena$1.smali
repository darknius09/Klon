.class public final Lcom/transsion/dualapp/utils/Athena$1;
.super Landroid/database/ContentObserver;
.source "SourceFile"


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroidx/cursoradapter/widget/CursorAdapter;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lcom/transsion/dualapp/utils/Athena$1;->$r8$classId:I

    .line 1
    iput-object p1, p0, Lcom/transsion/dualapp/utils/Athena$1;->this$0:Ljava/lang/Object;

    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Landroid/os/Handler;I)V
    .locals 0

    .line 2
    iput p3, p0, Lcom/transsion/dualapp/utils/Athena$1;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/dualapp/utils/Athena$1;->this$0:Ljava/lang/Object;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public final deliverSelfNotifications()Z
    .locals 1

    iget v0, p0, Lcom/transsion/dualapp/utils/Athena$1;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Landroid/database/ContentObserver;->deliverSelfNotifications()Z

    move-result p0

    return p0

    :pswitch_0
    const/4 p0, 0x1

    return p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public final onChange(Z)V
    .locals 2

    iget v0, p0, Lcom/transsion/dualapp/utils/Athena$1;->$r8$classId:I

    iget-object v1, p0, Lcom/transsion/dualapp/utils/Athena$1;->this$0:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    return-void

    .line 1
    :pswitch_0
    check-cast v1, Landroidx/cursoradapter/widget/CursorAdapter;

    .line 2
    iget-boolean p0, v1, Landroidx/cursoradapter/widget/CursorAdapter;->mAutoRequery:Z

    if-eqz p0, :cond_0

    .line 3
    iget-object p0, v1, Landroidx/cursoradapter/widget/CursorAdapter;->mCursor:Landroid/database/Cursor;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Landroid/database/Cursor;->isClosed()Z

    move-result p0

    if-nez p0, :cond_0

    iget-object p0, v1, Landroidx/cursoradapter/widget/CursorAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {p0}, Landroid/database/Cursor;->requery()Z

    move-result p0

    iput-boolean p0, v1, Landroidx/cursoradapter/widget/CursorAdapter;->mDataValid:Z

    :cond_0
    return-void

    .line 4
    :pswitch_1
    check-cast v1, Lcom/transsion/dualapp/utils/Athena;

    .line 5
    invoke-virtual {v1}, Lcom/transsion/dualapp/utils/Athena;->toggleAthena()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onChange(ZLandroid/net/Uri;)V
    .locals 1

    iget v0, p0, Lcom/transsion/dualapp/utils/Athena$1;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1, p2}, Landroid/database/ContentObserver;->onChange(ZLandroid/net/Uri;)V

    return-void

    .line 6
    :pswitch_0
    iget-object p0, p0, Lcom/transsion/dualapp/utils/Athena$1;->this$0:Ljava/lang/Object;

    check-cast p0, Landroidx/emoji2/text/FontRequestEmojiCompatConfig$FontRequestMetadataLoader;

    invoke-virtual {p0}, Landroidx/emoji2/text/FontRequestEmojiCompatConfig$FontRequestMetadataLoader;->loadInternal()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method
