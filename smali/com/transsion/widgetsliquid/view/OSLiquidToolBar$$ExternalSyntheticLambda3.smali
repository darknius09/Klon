.class public final synthetic Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda3;->$r8$classId:I

    iput-object p2, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    iget v0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda3;->$r8$classId:I

    iget-object p0, p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditText:Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;

    sget-object p1, Lcom/transsion/widgetslib/util/Utils;->mOsType:[Ljava/lang/String;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "input_method"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_0
    return-void

    :pswitch_1
    check-cast p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;

    iget-object p0, p0, Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation;->mClickListener:Lcom/transsion/widgetslib/anim/OSSpringPressSealAnimation$OnSpringClickListner;

    if-eqz p0, :cond_1

    check-cast p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner$LiquidOnSpringClickListener;

    iget-object p0, p0, Lcom/transsion/widgetslib/view/liquid/effect/OSLiquidContainerRootLayoutInner$LiquidOnSpringClickListener;->mListenerWR:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlin/jvm/functions/Function0;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke$1()Ljava/lang/Object;

    :cond_1
    return-void

    :pswitch_2
    check-cast p0, Lkotlin/jvm/functions/Function1;

    sget v0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->$r8$clinit:I

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :goto_0
    check-cast p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    invoke-static {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->$r8$lambda$e2IePjPXolExTAomr3llFNN6bDY(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
