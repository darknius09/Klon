.class public final Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic this$1:Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;

.field public final synthetic val$position:I


# direct methods
.method public constructor <init>(Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;I)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$2;->this$1:Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;

    iput p2, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$2;->val$position:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    iget p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$2;->val$position:I

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$2;->this$1:Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;

    iput p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->selectedPosition:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->selectionOffset:F

    return-void
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$2;->this$1:Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;

    iget p0, p0, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator$2;->val$position:I

    iput p0, p1, Lcom/transsion/widgetslib/widget/tablayout/TabLayout$SlidingTabIndicator;->selectedPosition:I

    return-void
.end method
