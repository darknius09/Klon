.class public Lcom/transsion/widgetslib/view/OSCheckedTextView;
.super Landroid/widget/CheckedTextView;
.source "SourceFile"


# instance fields
.field public mCheckedDrawableBottom:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

.field public mCheckedDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

.field public mCheckedDrawableEnd:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

.field public mCheckedDrawableStart:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

.field public mCheckedDrawableTop:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

.field public mCurrentDrawableBottom:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

.field public mCurrentDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

.field public mCurrentDrawableEnd:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

.field public mCurrentDrawableStart:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

.field public mCurrentDrawableTop:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

.field public mDrawableStyle:I

.field public mListDrawableBottom:Landroid/graphics/drawable/StateListDrawable;

.field public mListDrawableCheckMark:Landroid/graphics/drawable/StateListDrawable;

.field public mListDrawableEnd:Landroid/graphics/drawable/StateListDrawable;

.field public mListDrawableStart:Landroid/graphics/drawable/StateListDrawable;

.field public mListDrawableTop:Landroid/graphics/drawable/StateListDrawable;

.field public mNormalDrawableBottom:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

.field public mNormalDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

.field public mNormalDrawableEnd:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

.field public mNormalDrawableStart:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

.field public mNormalDrawableTop:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    invoke-direct {p0, p1, p2}, Landroid/widget/CheckedTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mDrawableStyle:I

    if-eqz p2, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/transsion/widgetslib/R$styleable;->OSCheckedTextView:[I

    invoke-virtual {v0, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result v0

    move v1, p1

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p2, v1}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p2, v2, p1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mDrawableStyle:I

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    :cond_2
    invoke-virtual {p0}, Landroid/widget/CheckedTextView;->getCheckMarkDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_9

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->getReverseDrawableBean()Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;

    move-result-object p1

    if-nez p1, :cond_4

    iget p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mDrawableStyle:I

    const/4 p2, 0x1

    if-ne p1, p2, :cond_3

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->getDefaultSingleDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->setCheckMarkDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_3
    iget p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mDrawableStyle:I

    const/4 p2, 0x2

    if-ne p1, p2, :cond_9

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->getDefaultCheckDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->setCheckMarkDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    :cond_4
    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getStateListDrawable()Landroid/graphics/drawable/StateListDrawable;

    move-result-object p2

    if-eqz p2, :cond_5

    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getStateListDrawable()Landroid/graphics/drawable/StateListDrawable;

    move-result-object p2

    iput-object p2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mListDrawableCheckMark:Landroid/graphics/drawable/StateListDrawable;

    invoke-virtual {p0, p2}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->setCheckMarkDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_5
    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getCheckedDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object p2

    if-eqz p2, :cond_6

    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getCheckedDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object p2

    iput-object p2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :cond_6
    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getNormalDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object p2

    if-eqz p2, :cond_7

    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getNormalDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :cond_7
    invoke-virtual {p0}, Landroid/widget/CheckedTextView;->isChecked()Z

    move-result p1

    iget-object p2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    iget-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz p1, :cond_8

    goto :goto_1

    :cond_8
    move-object p2, v0

    :goto_1
    iput-object p2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :cond_9
    :goto_2
    return-void
.end method

.method private getDefaultCheckDrawable()Landroid/graphics/drawable/Drawable;
    .locals 4

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x101021a

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/transsion/widgetslib/util/Utils;->isInUltraSmallMode(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    if-eqz v1, :cond_0

    const v0, 0x7f080233

    invoke-static {p0, v0}, Loneid/a;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    sget-object v1, Landroidx/core/app/ActivityCompat;->sLock:Ljava/lang/Object;

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat$Api21Impl;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private getDefaultSingleDrawable()Landroid/graphics/drawable/Drawable;
    .locals 4

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x1010219

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/transsion/widgetslib/util/Utils;->isInUltraSmallMode(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    if-eqz v1, :cond_0

    const v0, 0x7f080234

    invoke-static {p0, v0}, Loneid/a;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    sget-object v1, Landroidx/core/app/ActivityCompat;->sLock:Ljava/lang/Object;

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat$Api21Impl;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private getReverseDrawableBean()Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;
    .locals 7

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->VERSION_T_GO:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    iget v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mDrawableStyle:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    sget v0, Lcom/transsion/widgetslib/view/OSCheckBox;->$r8$clinit:I

    new-instance v1, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;

    invoke-direct {v1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;-><init>()V

    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    new-instance v2, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;-><init>(Landroid/content/Context;Z)V

    const v3, 0x101009e

    const v4, 0x10100a0

    filled-new-array {v4, v3}, [I

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const v3, -0x101009e

    filled-new-array {v4, v3}, [I

    move-result-object v4

    sget-object v5, Landroidx/core/app/ActivityCompat;->sLock:Ljava/lang/Object;

    const v5, 0x7f08015d

    invoke-static {p0, v5}, Landroidx/core/content/ContextCompat$Api21Impl;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-instance v4, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;

    const/4 v5, 0x0

    invoke-direct {v4, p0, v5}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;-><init>(Landroid/content/Context;Z)V

    invoke-virtual {v4, v5, v5}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;->setPictureMode(ZZ)V

    const v6, -0x10100a0

    filled-new-array {v6, v3}, [I

    move-result-object v3

    invoke-virtual {v0, v3, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-instance v3, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;

    invoke-direct {v3, p0, v5}, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;-><init>(Landroid/content/Context;Z)V

    new-array p0, v5, [I

    invoke-virtual {v0, p0, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v0}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->setStateListDrawable(Landroid/graphics/drawable/StateListDrawable;)V

    invoke-virtual {v1, v2}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->setCheckedDrawable(Lcom/transsion/widgetslib/drawable/ReversibleDrawable;)V

    invoke-virtual {v1, v3}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->setNormalDrawable(Lcom/transsion/widgetslib/drawable/ReversibleDrawable;)V

    invoke-virtual {v1, v4}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->setDisabledDrawable(Lcom/transsion/widgetslib/drawable/ReversibleDrawable;)V

    :cond_1
    return-object v1
.end method


# virtual methods
.method public final onDetachedFromWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/transsion/widgetslib/drawable/ReversibleDrawable;->stop()V

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableStart:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/transsion/widgetslib/drawable/ReversibleDrawable;->stop()V

    :cond_1
    iget-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableEnd:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/transsion/widgetslib/drawable/ReversibleDrawable;->stop()V

    :cond_2
    iget-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableTop:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lcom/transsion/widgetslib/drawable/ReversibleDrawable;->stop()V

    :cond_3
    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableBottom:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz p0, :cond_4

    invoke-interface {p0}, Lcom/transsion/widgetslib/drawable/ReversibleDrawable;->stop()V

    :cond_4
    return-void
.end method

.method public setCheckMarkDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/widget/CheckedTextView;->setCheckMarkDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mListDrawableCheckMark:Landroid/graphics/drawable/StateListDrawable;

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    iput-object p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :cond_0
    return-void
.end method

.method public setChecked(Z)V
    .locals 4

    invoke-super {p0, p1}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setChecked, checked: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", getParent: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", obj: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OSCheckedTextView"

    invoke-static {v1, v0}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v0, :cond_3

    iget-object v2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v2, :cond_3

    iget-object v3, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v3, :cond_3

    if-eqz p1, :cond_0

    if-ne v0, v2, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "setChecked, 111111: mCurrentDrawableCheckMark: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :goto_0
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    if-nez p1, :cond_1

    if-ne v0, v3, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "setChecked, 222222: mCurrentDrawableCheckMark: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move-object v2, v3

    :goto_1
    iput-object v2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableCheckMark:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    invoke-interface {v2, v0}, Lcom/transsion/widgetslib/drawable/ReversibleDrawable;->start(Lcom/transsion/widgetslib/drawable/ReversibleDrawable;)V

    :cond_3
    iget-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableStart:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v0, :cond_7

    iget-object v2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableStart:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v2, :cond_7

    iget-object v3, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableStart:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v3, :cond_7

    if-eqz p1, :cond_4

    if-ne v0, v2, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "setChecked, 111111: mCurrentDrawableStart: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableStart:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    goto :goto_0

    :cond_4
    if-nez p1, :cond_5

    if-ne v0, v3, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "setChecked, 222222: mCurrentDrawableStart: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableStart:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    goto :goto_0

    :cond_5
    if-eqz p1, :cond_6

    goto :goto_2

    :cond_6
    move-object v2, v3

    :goto_2
    iput-object v2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableStart:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableStart:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    invoke-interface {v2, v0}, Lcom/transsion/widgetslib/drawable/ReversibleDrawable;->start(Lcom/transsion/widgetslib/drawable/ReversibleDrawable;)V

    :cond_7
    iget-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableEnd:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v0, :cond_b

    iget-object v2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableEnd:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v2, :cond_b

    iget-object v3, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableEnd:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v3, :cond_b

    if-eqz p1, :cond_8

    if-ne v0, v2, :cond_8

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "setChecked, 111111: mCurrentDrawableEnd: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableEnd:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    goto :goto_0

    :cond_8
    if-nez p1, :cond_9

    if-ne v0, v3, :cond_9

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "setChecked, 222222: mCurrentDrawableEnd: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableEnd:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    goto/16 :goto_0

    :cond_9
    if-eqz p1, :cond_a

    goto :goto_3

    :cond_a
    move-object v2, v3

    :goto_3
    iput-object v2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableEnd:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_b

    iget-object v2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableEnd:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    invoke-interface {v2, v0}, Lcom/transsion/widgetslib/drawable/ReversibleDrawable;->start(Lcom/transsion/widgetslib/drawable/ReversibleDrawable;)V

    :cond_b
    iget-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableTop:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v0, :cond_f

    iget-object v2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableTop:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v2, :cond_f

    iget-object v3, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableTop:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v3, :cond_f

    if-eqz p1, :cond_c

    if-ne v0, v2, :cond_c

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "setChecked, 111111: mCurrentDrawableTop: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableTop:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    goto/16 :goto_0

    :cond_c
    if-nez p1, :cond_d

    if-ne v0, v3, :cond_d

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "setChecked, 222222: mCurrentDrawableTop: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableTop:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    goto/16 :goto_0

    :cond_d
    if-eqz p1, :cond_e

    goto :goto_4

    :cond_e
    move-object v2, v3

    :goto_4
    iput-object v2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableTop:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_f

    iget-object v2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableTop:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    invoke-interface {v2, v0}, Lcom/transsion/widgetslib/drawable/ReversibleDrawable;->start(Lcom/transsion/widgetslib/drawable/ReversibleDrawable;)V

    :cond_f
    iget-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableBottom:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v0, :cond_13

    iget-object v2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableBottom:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v2, :cond_13

    iget-object v3, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableBottom:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz v3, :cond_13

    if-eqz p1, :cond_10

    if-ne v0, v2, :cond_10

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "setChecked, 111111: mCurrentDrawableBottom: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableBottom:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    goto/16 :goto_0

    :cond_10
    if-nez p1, :cond_11

    if-ne v0, v3, :cond_11

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "setChecked, 222222: mCurrentDrawableBottom: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableBottom:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    goto/16 :goto_0

    :cond_11
    if-eqz p1, :cond_12

    goto :goto_5

    :cond_12
    move-object v2, v3

    :goto_5
    iput-object v2, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableBottom:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_13

    iget-object p0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableBottom:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    invoke-interface {p0, v0}, Lcom/transsion/widgetslib/drawable/ReversibleDrawable;->start(Lcom/transsion/widgetslib/drawable/ReversibleDrawable;)V

    :cond_13
    return-void
.end method

.method public final setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->toReverseDrawableStart(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p3}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->toReverseDrawableEnd(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p0, p2}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->toReverseDrawableTop(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p0, p4}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->toReverseDrawableBottom(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->toReverseDrawableStart(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p3}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->toReverseDrawableEnd(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p0, p2}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->toReverseDrawableTop(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p0, p4}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->toReverseDrawableBottom(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final toReverseDrawableBottom(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 2

    instance-of v0, p1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;

    if-eqz v0, :cond_6

    sget-boolean p1, Lcom/transsion/widgetslib/util/Utils;->VERSION_T_GO:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->getDefaultCheckDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_2

    :cond_0
    const/4 p1, 0x2

    iput p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mDrawableStyle:I

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->getReverseDrawableBean()Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getStateListDrawable()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getStateListDrawable()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mListDrawableBottom:Landroid/graphics/drawable/StateListDrawable;

    :cond_2
    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getCheckedDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getCheckedDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableBottom:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :cond_3
    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getNormalDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getNormalDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableBottom:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :cond_4
    invoke-virtual {p0}, Landroid/widget/CheckedTextView;->isChecked()Z

    move-result p1

    iget-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableBottom:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    iget-object v1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableBottom:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz p1, :cond_5

    goto :goto_0

    :cond_5
    move-object v0, v1

    :goto_0
    iput-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableBottom:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :goto_1
    iget-object p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mListDrawableBottom:Landroid/graphics/drawable/StateListDrawable;

    goto :goto_2

    :cond_6
    instance-of v0, p1, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->getDefaultSingleDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    :cond_7
    :goto_2
    return-object p1
.end method

.method public final toReverseDrawableEnd(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 2

    instance-of v0, p1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;

    if-eqz v0, :cond_6

    sget-boolean p1, Lcom/transsion/widgetslib/util/Utils;->VERSION_T_GO:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->getDefaultCheckDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_2

    :cond_0
    const/4 p1, 0x2

    iput p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mDrawableStyle:I

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->getReverseDrawableBean()Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getStateListDrawable()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getStateListDrawable()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mListDrawableEnd:Landroid/graphics/drawable/StateListDrawable;

    :cond_2
    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getCheckedDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getCheckedDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableEnd:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :cond_3
    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getNormalDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getNormalDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableEnd:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :cond_4
    invoke-virtual {p0}, Landroid/widget/CheckedTextView;->isChecked()Z

    move-result p1

    iget-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableEnd:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    iget-object v1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableEnd:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz p1, :cond_5

    goto :goto_0

    :cond_5
    move-object v0, v1

    :goto_0
    iput-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableEnd:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :goto_1
    iget-object p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mListDrawableEnd:Landroid/graphics/drawable/StateListDrawable;

    goto :goto_2

    :cond_6
    instance-of v0, p1, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->getDefaultSingleDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    :cond_7
    :goto_2
    return-object p1
.end method

.method public final toReverseDrawableStart(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 2

    instance-of v0, p1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;

    if-eqz v0, :cond_6

    sget-boolean p1, Lcom/transsion/widgetslib/util/Utils;->VERSION_T_GO:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->getDefaultCheckDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_2

    :cond_0
    const/4 p1, 0x2

    iput p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mDrawableStyle:I

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->getReverseDrawableBean()Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getStateListDrawable()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getStateListDrawable()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mListDrawableStart:Landroid/graphics/drawable/StateListDrawable;

    :cond_2
    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getCheckedDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getCheckedDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableStart:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :cond_3
    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getNormalDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getNormalDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableStart:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :cond_4
    invoke-virtual {p0}, Landroid/widget/CheckedTextView;->isChecked()Z

    move-result p1

    iget-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableStart:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    iget-object v1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableStart:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz p1, :cond_5

    goto :goto_0

    :cond_5
    move-object v0, v1

    :goto_0
    iput-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableStart:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :goto_1
    iget-object p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mListDrawableStart:Landroid/graphics/drawable/StateListDrawable;

    goto :goto_2

    :cond_6
    instance-of v0, p1, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->getDefaultSingleDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    :cond_7
    :goto_2
    return-object p1
.end method

.method public final toReverseDrawableTop(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 2

    instance-of v0, p1, Lcom/transsion/widgetslib/drawable/OSCheckedDrawable;

    if-eqz v0, :cond_6

    sget-boolean p1, Lcom/transsion/widgetslib/util/Utils;->VERSION_T_GO:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->getDefaultCheckDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_2

    :cond_0
    const/4 p1, 0x2

    iput p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mDrawableStyle:I

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->getReverseDrawableBean()Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getStateListDrawable()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getStateListDrawable()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mListDrawableTop:Landroid/graphics/drawable/StateListDrawable;

    :cond_2
    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getCheckedDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getCheckedDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableTop:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :cond_3
    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getNormalDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/transsion/widgetslib/drawable/ReverseDrawableBean;->getNormalDrawable()Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    move-result-object p1

    iput-object p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableTop:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :cond_4
    invoke-virtual {p0}, Landroid/widget/CheckedTextView;->isChecked()Z

    move-result p1

    iget-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCheckedDrawableTop:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    iget-object v1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mNormalDrawableTop:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    if-eqz p1, :cond_5

    goto :goto_0

    :cond_5
    move-object v0, v1

    :goto_0
    iput-object v0, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mCurrentDrawableTop:Lcom/transsion/widgetslib/drawable/ReversibleDrawable;

    :goto_1
    iget-object p1, p0, Lcom/transsion/widgetslib/view/OSCheckedTextView;->mListDrawableTop:Landroid/graphics/drawable/StateListDrawable;

    goto :goto_2

    :cond_6
    instance-of v0, p1, Lcom/transsion/widgetslib/drawable/OSRadioDrawable;

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/transsion/widgetslib/view/OSCheckedTextView;->getDefaultSingleDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    :cond_7
    :goto_2
    return-object p1
.end method
