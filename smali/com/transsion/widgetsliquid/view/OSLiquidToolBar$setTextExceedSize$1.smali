.class public final Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# instance fields
.field public final synthetic $currentLanguage:Ljava/lang/String;

.field public final synthetic $size:F

.field public final synthetic $textView:Landroid/widget/TextView;

.field public final synthetic this$0:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;


# direct methods
.method public constructor <init>(Landroid/widget/TextView;Ljava/lang/String;Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;F)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1;->$textView:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1;->$currentLanguage:Ljava/lang/String;

    iput-object p3, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1;->this$0:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    iput p4, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1;->$size:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .locals 3

    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1;->$textView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v1, "ru"

    iget-object v2, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1;->$currentLanguage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    iget v2, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1;->$size:F

    if-eqz v1, :cond_0

    iget-object p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1;->this$0:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    invoke-static {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->access$getSubtitleTextView(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->access$getTitleTextView(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;)Landroid/widget/TextView;

    move-result-object p0

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    new-instance p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1$$ExternalSyntheticLambda0;

    invoke-direct {p0, v0, v2}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$setTextExceedSize$1$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;F)V

    invoke-virtual {v0, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result p0

    if-lez p0, :cond_1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_1
    :goto_0
    return-void
.end method
