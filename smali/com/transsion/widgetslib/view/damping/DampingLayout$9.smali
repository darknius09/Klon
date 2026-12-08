.class public final Lcom/transsion/widgetslib/view/damping/DampingLayout$9;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/effectengine/bounceeffect/dynamicanimation/DynamicAnimation$z1OoOconst;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Lcom/transsion/widgetslib/view/damping/DampingLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetslib/view/damping/DampingLayout;I)V
    .locals 0

    iput p2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout$9;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout$9;->this$0:Lcom/transsion/widgetslib/view/damping/DampingLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final z1OoOdo(F)V
    .locals 3

    iget v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout$9;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout$9;->this$0:Lcom/transsion/widgetslib/view/damping/DampingLayout;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    int-to-float v0, v0

    sub-float/2addr v0, p1

    float-to-int p1, v0

    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mRect:Landroid/graphics/Rect;

    iput p1, v0, Landroid/graphics/Rect;->bottom:I

    iget v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarPullMinLen:I

    if-gt p1, v1, :cond_1

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    :cond_1
    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    iget p1, v0, Landroid/graphics/Rect;->left:I

    iget v1, v0, Landroid/graphics/Rect;->top:I

    iget v2, v0, Landroid/graphics/Rect;->right:I

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0, p1, v1, v2, v0}, Landroid/view/View;->layout(IIII)V

    :goto_0
    return-void

    :goto_1
    iget-object v0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    float-to-int p1, p1

    iget-object v1, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mRect:Landroid/graphics/Rect;

    iput p1, v1, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mBarPullMinLen:I

    add-int/2addr p1, v2

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lt p1, v0, :cond_3

    sub-int/2addr v0, v2

    iput v0, v1, Landroid/graphics/Rect;->top:I

    :cond_3
    iget-object p0, p0, Lcom/transsion/widgetslib/view/damping/DampingLayout;->mViewScrollBar:Lcom/transsion/widgetslib/view/damping/DampingLayout$ScrollBarView;

    iget p1, v1, Landroid/graphics/Rect;->left:I

    iget v0, v1, Landroid/graphics/Rect;->top:I

    iget v2, v1, Landroid/graphics/Rect;->right:I

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0, p1, v0, v2, v1}, Landroid/view/View;->layout(IIII)V

    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
