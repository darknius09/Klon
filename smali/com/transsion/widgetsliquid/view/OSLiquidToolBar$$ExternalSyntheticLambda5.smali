.class public final synthetic Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;


# direct methods
.method public synthetic constructor <init>(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda5;->f$0:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2

    sget p1, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->$r8$clinit:I

    const-string p1, "this$0"

    iget-object p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda5;->f$0:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    invoke-static {p0, p1}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->stringArray:Ljava/util/ArrayList;

    const/4 p2, 0x0

    if-eqz p1, :cond_4

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iget-object p3, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->menu:Landroid/view/Menu;

    if-eqz p3, :cond_3

    invoke-interface {p3}, Landroid/view/Menu;->size()I

    move-result p3

    const/4 p4, 0x0

    move p5, p4

    :goto_0
    if-ge p5, p3, :cond_3

    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->menu:Landroid/view/Menu;

    invoke-static {v0}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v0, p5}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->menuItem:Landroid/view/MenuItem;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_1

    :cond_0
    move-object v0, p2

    :goto_1
    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->menuItem:Landroid/view/MenuItem;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_2

    :cond_1
    move-object v0, p2

    :goto_2
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Loneid/c;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {v0, v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->menuItem:Landroid/view/MenuItem;

    invoke-static {v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, p4, v1}, Landroid/app/Activity;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    :cond_2
    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->dismissPopupWindow()V

    return-void

    :cond_4
    const-string p0, "stringArray"

    invoke-static {p0}, Loneid/c;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    throw p2
.end method
