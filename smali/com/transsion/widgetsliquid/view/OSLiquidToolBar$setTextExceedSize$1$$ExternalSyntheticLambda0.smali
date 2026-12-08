.class public final synthetic Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:F


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;F)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1$$ExternalSyntheticLambda0;->f$0:Landroid/widget/TextView;

    iput p2, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1$$ExternalSyntheticLambda0;->f$1:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    const-string v0, "$textView"

    iget-object v1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1$$ExternalSyntheticLambda0;->f$0:Landroid/widget/TextView;

    invoke-static {v1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Landroid/widget/TextView;->getLineCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v3}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-lez v0, :cond_1

    iget p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1$$ExternalSyntheticLambda0;->f$1:F

    invoke-virtual {v1, v2, p0}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_1
    return-void
.end method
