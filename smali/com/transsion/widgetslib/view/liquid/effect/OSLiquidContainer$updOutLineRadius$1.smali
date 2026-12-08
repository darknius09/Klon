.class public final Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer$updOutLineRadius$1;
.super Landroid/view/ViewOutlineProvider;
.source "SourceFile"


# instance fields
.field public final synthetic $cornerRadius:F

.field public final synthetic this$0:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;


# direct methods
.method public constructor <init>(Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;F)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer$updOutLineRadius$1;->this$0:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;

    iput p2, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer$updOutLineRadius$1;->$cornerRadius:F

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public final getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 7

    const-string v0, "view"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "outline"

    invoke-static {p2, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer$updOutLineRadius$1;->this$0:Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;

    iget-boolean v0, v0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer;->isDialog:Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v5

    iget v6, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainer$updOutLineRadius$1;->$cornerRadius:F

    move-object v1, p2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
