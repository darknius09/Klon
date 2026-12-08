.class public Lcom/transsion/settings/SwitchInterceptorLinearLayout;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# static fields
.field public static final synthetic $r8$clinit:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public final onViewAdded(Landroid/view/View;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onViewAdded(Landroid/view/View;)V

    instance-of p0, p1, Landroid/widget/Switch;

    if-nez p0, :cond_0

    instance-of p0, p1, Landroidx/appcompat/widget/SwitchCompat;

    if-eqz p0, :cond_1

    :cond_0
    check-cast p1, Landroid/widget/CompoundButton;

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    new-instance p0, Lcom/transsion/settings/SwitchInterceptorLinearLayout$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/transsion/settings/SwitchInterceptorLinearLayout$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    return-void
.end method
