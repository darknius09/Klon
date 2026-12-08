.class public final Lcom/transsion/widgetslib/widget/OSSmoothCornerLinearLayout;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# instance fields
.field public final mCanvas:Lcom/transsion/hubsdk/api/graphics/TranCanvas;

.field public final mCorner:F

.field public final mDrawable:Landroid/graphics/drawable/Drawable;

.field public final mFillColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p2, Lcom/transsion/hubsdk/api/graphics/TranCanvas;

    invoke-direct {p2}, Lcom/transsion/hubsdk/api/graphics/TranCanvas;-><init>()V

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/OSSmoothCornerLinearLayout;->mCanvas:Lcom/transsion/hubsdk/api/graphics/TranCanvas;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0702e2

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/OSSmoothCornerLinearLayout;->mCorner:F

    const p2, 0x7f060128

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/OSSmoothCornerLinearLayout;->mFillColor:I

    const v0, 0x7f080217

    invoke-virtual {p1, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/OSSmoothCornerLinearLayout;->mDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_0

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    :cond_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method public final onLayout(ZIIII)V
    .locals 1

    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/OSSmoothCornerLinearLayout;->mCanvas:Lcom/transsion/hubsdk/api/graphics/TranCanvas;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p2, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33431:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/transsion/hubsdk/api/graphics/TranCanvas;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/graphics/ITranCanvasAdapter;

    move-result-object p1

    invoke-interface {p1}, Lcom/transsion/hubsdk/interfaces/graphics/ITranCanvasAdapter;->smoothcornerCubicEdgeEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    new-instance p3, Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p4

    int-to-float p4, p4

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p5

    int-to-float p5, p5

    const/4 v0, 0x0

    invoke-direct {p3, v0, v0, p4, p5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget p4, p0, Lcom/transsion/widgetslib/widget/OSSmoothCornerLinearLayout;->mFillColor:I

    iget p5, p0, Lcom/transsion/widgetslib/widget/OSSmoothCornerLinearLayout;->mCorner:F

    invoke-direct {p1, p2, p3, p4, p5}, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;-><init>(Landroid/content/Context;Landroid/graphics/RectF;IF)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method
