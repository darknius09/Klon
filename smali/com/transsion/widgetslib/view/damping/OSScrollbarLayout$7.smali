.class public final Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOconst;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;->this$0:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final z1OoOdo(F)V
    .locals 3

    iget v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout$7;->this$0:Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarBottom:I

    int-to-float v1, v1

    sub-float/2addr v1, p1

    float-to-int p1, v1

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mRect:Landroid/graphics/Rect;

    iput p1, v1, Landroid/graphics/Rect;->bottom:I

    iget v2, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarPullMinLen:I

    iget p0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mBarTop:I

    add-int/2addr v2, p0

    if-gt p1, v2, :cond_1

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    :cond_1
    iget p0, v1, Landroid/graphics/Rect;->left:I

    iget p1, v1, Landroid/graphics/Rect;->top:I

    iget v2, v1, Landroid/graphics/Rect;->right:I

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v0, p0, p1, v2, v1}, Landroid/view/View;->layout(IIII)V

    :goto_0
    return-void

    :goto_1
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->updateScrollBarTop(I)V

    iget-object p1, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/OSScrollbarLayout;->mRect:Landroid/graphics/Rect;

    iget v0, p0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Landroid/graphics/Rect;->top:I

    iget v2, p0, Landroid/graphics/Rect;->right:I

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p1, v0, v1, v2, p0}, Landroid/view/View;->layout(IIII)V

    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
