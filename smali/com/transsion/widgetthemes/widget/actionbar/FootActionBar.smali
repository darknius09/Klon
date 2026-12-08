.class public Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# static fields
.field private static final OVAL_OUTLINE_PROVIDER:Landroid/view/ViewOutlineProvider;

.field private static final TAG:Ljava/lang/String; = "ActionBar"


# instance fields
.field private mCenterBtn:Landroid/widget/ImageButton;

.field private mMenuContent:Landroid/widget/LinearLayout;

.field private mOverflowMenu:Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar$1;

    invoke-direct {v0}, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar$1;-><init>()V

    sput-object v0, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;->OVAL_OUTLINE_PROVIDER:Landroid/view/ViewOutlineProvider;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 2
    const v0, 0x7f120173

    invoke-direct {p0, p1, p2, v0}, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 3
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 2

    .line 4
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    sget-object v0, Lcom/transsion/widgetsThemes/R$styleable;->FooterMenuView:[I

    invoke-virtual {p1, p2, v0, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    const-string p3, "layout_inflater"

    invoke-virtual {p1, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    const p3, 0x7f0c0074

    const/4 p4, 0x1

    invoke-virtual {p1, p3, p0, p4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    const/4 p1, 0x4

    const/high16 p3, 0x42800000    # 64.0f

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setMinimumHeight(I)V

    const p1, 0x7f0901dd

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;

    iput-object p1, p0, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;->mOverflowMenu:Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;

    const p1, 0x7f0901de

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;->mCenterBtn:Landroid/widget/ImageButton;

    const/4 p1, 0x3

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    const/4 p1, 0x7

    const/4 p3, -0x1

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iget-object v0, p0, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;->mOverflowMenu:Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    if-eq p1, p3, :cond_0

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget-object p3, p0, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;->mOverflowMenu:Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;

    invoke-virtual {p3, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget p3, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-direct {p0, p3}, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;->updateAnim(I)V

    :cond_0
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "ActionBar, lp = "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", overflowMenuGravity = "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "os_menu"

    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x5

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p3, p0, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;->mOverflowMenu:Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;

    invoke-virtual {p3, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    const/4 p1, 0x6

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_2

    const-class p3, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p3, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    iget-object p3, p0, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;->mOverflowMenu:Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;

    check-cast p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result p1

    invoke-virtual {p3, p1}, Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;->setOverMenuColor(I)V

    :cond_2
    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p3, p0, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;->mCenterBtn:Landroid/widget/ImageButton;

    invoke-virtual {p3, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_3
    invoke-virtual {p2, p4}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p0, p0, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;->mCenterBtn:Landroid/widget/ImageButton;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_4
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method public static setupViewFab(Landroid/view/View;Landroid/content/res/Resources;)V
    .locals 1

    sget-object v0, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;->OVAL_OUTLINE_PROVIDER:Landroid/view/ViewOutlineProvider;

    invoke-virtual {p0, v0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    const v0, 0x7f07009d

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationZ(F)V

    return-void
.end method

.method private updateAnim(I)V
    .locals 0

    return-void
.end method


# virtual methods
.method public getCenterBtn()Landroid/widget/ImageButton;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;->mCenterBtn:Landroid/widget/ImageButton;

    return-object p0
.end method

.method public getOverflowMenu()Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;->mOverflowMenu:Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;

    return-object p0
.end method

.method public onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    const-string p0, "os_menu"

    const-string v0, "ActionBar, onAttachedToWindow()"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;->mOverflowMenu:Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;

    const-string p0, "os_menu"

    const-string v0, "ActionBar, onDetachedFromWindow()"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setOverMenuColor(I)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetthemes/widget/actionbar/FootActionBar;->mOverflowMenu:Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;

    invoke-virtual {p0, p1}, Lcom/transsion/widgetthemes/widget/actionbar/OverflowMenu;->setOverMenuColor(I)V

    return-void
.end method

.method public setVisibility(I)V
    .locals 2

    invoke-super {p0, p1}, Landroid/view/View;->setVisibility(I)V

    if-nez p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f01003b

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_0
    const/16 v0, 0x8

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f01003c

    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_1
    return-void
.end method
