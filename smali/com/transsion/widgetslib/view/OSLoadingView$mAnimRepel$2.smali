.class public final Lcom/transsion/widgetslib/view/OSLoadingView$mAnimRepel$2;
.super Lkotlin/jvm/internal/Lambda;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Lcom/transsion/widgetslib/view/OSLoadingView;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetslib/view/OSLoadingView;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/view/OSLoadingView$mAnimRepel$2;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/view/OSLoadingView$mAnimRepel$2;->this$0:Lcom/transsion/widgetslib/view/OSLoadingView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/animation/ValueAnimator;
    .locals 5

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView$mAnimRepel$2;->$r8$classId:I

    const/4 v1, 0x1

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSLoadingView$mAnimRepel$2;->this$0:Lcom/transsion/widgetslib/view/OSLoadingView;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x2

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-array v0, v4, [F

    aput v2, v0, v3

    iget p0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOutCircleRadiusStatic:F

    aput p0, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p0

    return-object p0

    :goto_0
    new-array v0, v4, [F

    iget p0, p0, Lcom/transsion/widgetslib/view/OSLoadingView;->mOutCircleRadiusStatic:F

    aput p0, v0, v3

    aput v2, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke$1()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lcom/transsion/widgetslib/view/OSLoadingView$mAnimRepel$2;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OSLoadingView$mAnimRepel$2;->invoke()Landroid/animation/ValueAnimator;

    move-result-object p0

    return-object p0

    :goto_0
    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OSLoadingView$mAnimRepel$2;->invoke()Landroid/animation/ValueAnimator;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
