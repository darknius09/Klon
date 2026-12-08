.class public final Lcom/google/android/material/datepicker/MaterialCalendar$10;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final this$0:Ljava/lang/Object;

.field public final val$position:I


# direct methods
.method public constructor <init>(Landroidx/viewpager2/widget/ViewPager2$RecyclerViewImpl;I)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lcom/google/android/material/datepicker/MaterialCalendar$10;->$r8$classId:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/google/android/material/datepicker/MaterialCalendar$10;->val$position:I

    iput-object p1, p0, Lcom/google/android/material/datepicker/MaterialCalendar$10;->this$0:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/material/datepicker/MaterialCalendar;I)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/material/datepicker/MaterialCalendar$10;->$r8$classId:I

    .line 2
    iput-object p1, p0, Lcom/google/android/material/datepicker/MaterialCalendar$10;->this$0:Ljava/lang/Object;

    iput p2, p0, Lcom/google/android/material/datepicker/MaterialCalendar$10;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lcom/google/android/material/datepicker/MaterialCalendar$10;->$r8$classId:I

    iget v1, p0, Lcom/google/android/material/datepicker/MaterialCalendar$10;->val$position:I

    iget-object p0, p0, Lcom/google/android/material/datepicker/MaterialCalendar$10;->this$0:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/google/android/material/datepicker/MaterialCalendar;

    iget-object p0, p0, Lcom/google/android/material/datepicker/MaterialCalendar;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    return-void

    :goto_0
    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
