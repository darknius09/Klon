.class public Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;
.super Landroid/widget/RelativeLayout;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.implements Landroid/text/TextWatcher;
.implements Landroid/view/View$OnFocusChangeListener;


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public final LEFT:I

.field public final LEFT_BIG_IMAGE_TYPE_1:I

.field public final LEFT_BIG_IMAGE_TYPE_2:I

.field public final RIGHT:I

.field public final RIGHT_BIG_IMAGE:I

.field public mActiveColor:I

.field public final mBackgroundColor:I

.field public final mContext:Landroid/content/Context;

.field public mDeleteButton:Landroid/widget/ImageView;

.field public mDialogMode:Z

.field public mEditText:Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;

.field public mEditTextPaddingStart:I

.field public mErrorColor:I

.field public mErrorText:Landroid/widget/TextView;

.field public mErrorTextString:Ljava/lang/String;

.field public mGradientDrawable:Landroid/graphics/drawable/GradientDrawable;

.field public mHasContent:Z

.field public mHasFocus:Z

.field public mHelpText:Landroid/widget/TextView;

.field public final mHelpTextString:Ljava/lang/String;

.field public mHiOSBackgroundMultiMode:I

.field public final mHintTextString:Ljava/lang/String;

.field public final mIsHiOSLayout:Z

.field public mLabel:Landroid/widget/TextView;

.field public final mLabelText:Ljava/lang/String;

.field public final mLeftDrawable:Landroid/graphics/drawable/Drawable;

.field public mLeftImage:Landroid/widget/ImageView;

.field public final mLeftSecondDrawable:Landroid/graphics/drawable/Drawable;

.field public mLeftSecondImage:Landroid/widget/ImageView;

.field public final mLeftText:Ljava/lang/String;

.field public mLeftTextView:Landroid/widget/TextView;

.field public mLeftlayout:Landroid/view/View;

.field public mNormalColor:I

.field public mNumText:Landroid/widget/TextView;

.field public final mRightButtonText:Ljava/lang/String;

.field public mRightDivider:Landroid/view/View;

.field public mRightImage:Landroid/widget/ImageView;

.field public final mRightImageDrawable:Landroid/graphics/drawable/Drawable;

.field public final mRightText:Ljava/lang/String;

.field public mRightTextButton:Landroid/widget/TextView;

.field public mRightTextView:Landroid/widget/TextView;

.field public mRightlayout:Landroid/view/View;

.field public mRootEditTextLayout:Landroid/view/View;

.field public mRootLayout:Landroid/view/View;

.field public mShowDelete:Z

.field public final mShowDivider:Z

.field public mShowError:Z

.field public mShowHelp:Z

.field public final mTextNum:I

.field public mType:I

.field public mUnderLineMarginLeft:I

.field public mUnderLineMarginRight:I

.field public final mUnderLinePadding:I

.field public mUnderlineView:Landroid/view/View;

.field public osSmoothCornerDrawable:Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;

.field public width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 13

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v1, 0x1

    iput v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->RIGHT:I

    const/4 v2, 0x2

    iput v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->RIGHT_BIG_IMAGE:I

    const/4 v3, 0x3

    iput v3, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->LEFT:I

    const/4 v4, 0x4

    iput v4, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->LEFT_BIG_IMAGE_TYPE_1:I

    const/4 v5, 0x5

    iput v5, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->LEFT_BIG_IMAGE_TYPE_2:I

    const-string v6, ""

    iput-object v6, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorTextString:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    const/16 v8, 0x10

    invoke-static {v7, v8}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result v7

    iput v7, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLinePadding:I

    const/4 v7, -0x1

    iput v7, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mTextNum:I

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mIsHiOSLayout:Z

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mContext:Landroid/content/Context;

    sget-object v7, Landroidx/core/app/ActivityCompat;->sLock:Ljava/lang/Object;

    const v7, 0x7f0601bd

    invoke-static {p1, v7}, Landroidx/core/content/ContextCompat$Api23Impl;->getColor(Landroid/content/Context;I)I

    move-result v7

    iput v7, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mBackgroundColor:I

    sget-object v7, Lcom/transsion/widgetslib/R$styleable;->OSMaterialEditText:[I

    invoke-virtual {p1, p2, v7}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    move v7, v0

    :goto_0
    const/16 v9, 0x8

    const/4 v10, 0x7

    if-ge v7, p2, :cond_14

    invoke-virtual {p1, v7}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v11

    const/4 v12, 0x6

    if-ne v11, v12, :cond_0

    invoke-virtual {p1, v11, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    iput v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mType:I

    goto/16 :goto_1

    :cond_0
    const/16 v12, 0xd

    if-ne v11, v12, :cond_1

    invoke-virtual {p1, v11, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v9

    iput-boolean v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowDelete:Z

    goto/16 :goto_1

    :cond_1
    const/16 v12, 0xc

    if-ne v11, v12, :cond_2

    invoke-virtual {p1, v11}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    iput-object v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightImageDrawable:Landroid/graphics/drawable/Drawable;

    goto/16 :goto_1

    :cond_2
    if-ne v11, v5, :cond_3

    invoke-virtual {p1, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLabelText:Ljava/lang/String;

    goto/16 :goto_1

    :cond_3
    const/16 v12, 0xf

    if-ne v11, v12, :cond_4

    invoke-virtual {p1, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightText:Ljava/lang/String;

    goto/16 :goto_1

    :cond_4
    const/16 v12, 0xe

    if-ne v11, v12, :cond_5

    invoke-virtual {p1, v11, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v9

    iput-boolean v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowDivider:Z

    goto/16 :goto_1

    :cond_5
    if-ne v11, v10, :cond_6

    invoke-virtual {p1, v11}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    iput-object v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftDrawable:Landroid/graphics/drawable/Drawable;

    goto/16 :goto_1

    :cond_6
    if-ne v11, v9, :cond_7

    invoke-virtual {p1, v11}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    iput-object v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftSecondDrawable:Landroid/graphics/drawable/Drawable;

    goto/16 :goto_1

    :cond_7
    const/16 v9, 0xa

    if-ne v11, v9, :cond_8

    invoke-virtual {p1, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftText:Ljava/lang/String;

    goto/16 :goto_1

    :cond_8
    const/16 v9, 0xb

    if-ne v11, v9, :cond_9

    invoke-virtual {p1, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightButtonText:Ljava/lang/String;

    goto/16 :goto_1

    :cond_9
    if-ne v11, v8, :cond_a

    invoke-virtual {p1, v11, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v9

    iput-boolean v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowError:Z

    goto/16 :goto_1

    :cond_a
    const/16 v9, 0x12

    if-ne v11, v9, :cond_b

    invoke-virtual {p1, v11, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v9

    iput-boolean v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowHelp:Z

    goto :goto_1

    :cond_b
    const/16 v9, 0x11

    if-ne v11, v9, :cond_c

    invoke-virtual {p1, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorTextString:Ljava/lang/String;

    goto :goto_1

    :cond_c
    const/16 v9, 0x13

    if-ne v11, v9, :cond_d

    invoke-virtual {p1, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHelpTextString:Ljava/lang/String;

    goto :goto_1

    :cond_d
    if-nez v11, :cond_e

    iget-object v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mContext:Landroid/content/Context;

    const v10, 0x7f06031f

    invoke-static {v9, v10}, Landroidx/core/content/ContextCompat$Api23Impl;->getColor(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {p1, v11, v9}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v9

    iput v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mBackgroundColor:I

    goto :goto_1

    :cond_e
    if-ne v11, v2, :cond_f

    invoke-virtual {p1, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHintTextString:Ljava/lang/String;

    goto :goto_1

    :cond_f
    const/16 v9, 0x9

    if-ne v11, v9, :cond_10

    iget v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLinePadding:I

    int-to-float v9, v9

    invoke-virtual {p1, v11, v9}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v9

    float-to-int v9, v9

    iput v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLinePadding:I

    goto :goto_1

    :cond_10
    if-ne v11, v4, :cond_11

    invoke-virtual {p1, v11, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    iput v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHiOSBackgroundMultiMode:I

    goto :goto_1

    :cond_11
    if-ne v11, v1, :cond_12

    invoke-virtual {p1, v11, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v9

    iput-boolean v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mDialogMode:Z

    goto :goto_1

    :cond_12
    if-ne v11, v3, :cond_13

    invoke-virtual {p1, v11, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v9

    iput-boolean v9, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mIsHiOSLayout:Z

    :cond_13
    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    :cond_14
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    iget-boolean p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mIsHiOSLayout:Z

    if-eqz p1, :cond_15

    const p2, 0x7f0c00a8

    goto :goto_2

    :cond_15
    const p2, 0x7f0c00a7

    :goto_2
    iget-object v3, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mContext:Landroid/content/Context;

    invoke-static {v3, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const p2, 0x7f1101ce

    invoke-virtual {v3, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    const p2, 0x7f090197

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditText:Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;

    const p2, 0x7f0901b5

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftlayout:Landroid/view/View;

    const p2, 0x7f0901b8

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightlayout:Landroid/view/View;

    const p2, 0x7f0901be

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    const p2, 0x7f0901bf

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderlineView:Landroid/view/View;

    const p2, 0x7f0901bb

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootEditTextLayout:Landroid/view/View;

    const p2, 0x7f0901b2

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorText:Landroid/widget/TextView;

    const p2, 0x7f0901b3

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHelpText:Landroid/widget/TextView;

    const p2, 0x7f0901b7

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mNumText:Landroid/widget/TextView;

    const p2, 0x7f0901af

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mDeleteButton:Landroid/widget/ImageView;

    const p2, 0x7f0901b6

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftTextView:Landroid/widget/TextView;

    const p2, 0x7f0901bc

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftImage:Landroid/widget/ImageView;

    const p2, 0x7f0901bd

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftSecondImage:Landroid/widget/ImageView;

    const p2, 0x7f0901b0

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightImage:Landroid/widget/ImageView;

    const p2, 0x7f0901b1

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightDivider:Landroid/view/View;

    const p2, 0x7f0901ba

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightTextButton:Landroid/widget/TextView;

    const p2, 0x7f0901b9

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightTextView:Landroid/widget/TextView;

    sget-object p2, Landroidx/core/app/ActivityCompat;->sLock:Ljava/lang/Object;

    const p2, 0x7f060308

    invoke-static {v3, p2}, Landroidx/core/content/ContextCompat$Api23Impl;->getColor(Landroid/content/Context;I)I

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorColor:I

    const p2, 0x7f0600cf

    invoke-virtual {v3, p2}, Landroid/content/Context;->getColor(I)I

    move-result p2

    const v5, 0x7f040349

    invoke-static {v5, p2, v3}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mNormalColor:I

    const p2, 0x7f0600d3

    invoke-virtual {v3, p2}, Landroid/content/Context;->getColor(I)I

    move-result p2

    const v5, 0x7f04034b

    invoke-static {v5, p2, v3}, Lcom/transsion/widgetslib/util/Utils;->getAttrColor(IILandroid/content/Context;)I

    move-result p2

    iput p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mActiveColor:I

    invoke-static {v3}, Lcom/transsion/widgetslib/util/Utils;->isInUltraSmallMode(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_16

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorText:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout$LayoutParams;

    iget v5, p2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    invoke-static {v3, v10}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result v7

    iget v8, p2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget v10, p2, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p2, v5, v7, v8, v10}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object v5, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorText:Landroid/widget/TextView;

    invoke-virtual {v5, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_16
    if-eqz p1, :cond_17

    iget p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHiOSBackgroundMultiMode:I

    invoke-virtual {p0, p2}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->setBackgroundMultiModeOnlyHiOS(I)V

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    new-instance v5, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda3;

    invoke-direct {v5, v2, p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar$$ExternalSyntheticLambda3;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p2, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, v0}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;I)V

    invoke-virtual {p0, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_17
    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHintTextString:Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->setHint(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->updateType()V

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLabelText:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_18

    const v2, 0x7f0901b4

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLabel:Landroid/widget/TextView;

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLabel:Landroid/widget/TextView;

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_18
    iget-boolean p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowError:Z

    iget-object v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHelpTextString:Ljava/lang/String;

    if-eqz p2, :cond_1b

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorText:Landroid/widget/TextView;

    invoke-virtual {p2, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorTextString:Ljava/lang/String;

    iput-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorTextString:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_19

    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowError:Z

    iget-object v5, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mNumText:Landroid/widget/TextView;

    invoke-virtual {v5, v9}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorText:Landroid/widget/TextView;

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorText:Landroid/widget/TextView;

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHelpText:Landroid/widget/TextView;

    invoke-virtual {p2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHasFocus:Z

    invoke-virtual {p0, p2, v1}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->updateUnderlineView(ZZ)V

    goto :goto_3

    :cond_19
    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHelpText:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorText:Landroid/widget/TextView;

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorText:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowError:Z

    if-eqz v1, :cond_1a

    move v9, v4

    :cond_1a
    invoke-virtual {p2, v9}, Landroid/view/View;->setVisibility(I)V

    iget-boolean p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHasFocus:Z

    invoke-virtual {p0, p2, v0}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->updateUnderlineView(ZZ)V

    :cond_1b
    :goto_3
    iget-boolean p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowHelp:Z

    if-eqz p2, :cond_1c

    if-eqz p1, :cond_1c

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHelpText:Landroid/widget/TextView;

    invoke-virtual {p2, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v2}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->setHelpText(Ljava/lang/String;)V

    :cond_1c
    iget-boolean p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowDelete:Z

    invoke-virtual {p0, p2}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->setShowDelete(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p2

    invoke-virtual {p2, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-boolean p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mDialogMode:Z

    if-eqz p2, :cond_1d

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v1, 0x7f07021b

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    invoke-virtual {p0, p2}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->setRootLayoutPaddingOnlyHiOS(I)V

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    if-eqz p2, :cond_1d

    if-nez p1, :cond_1d

    invoke-virtual {p2}, Landroid/view/View;->getPaddingTop()I

    move-result p1

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getPaddingBottom()I

    move-result p2

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    invoke-virtual {p0, v0, p1, v0, p2}, Landroid/view/View;->setPaddingRelative(IIII)V

    :cond_1d
    return-void
.end method


# virtual methods
.method public final afterTextChanged(Landroid/text/Editable;)V
    .locals 3

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    const/4 v0, 0x0

    if-lez p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    iput-boolean v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHasContent:Z

    iget-boolean v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHasFocus:Z

    invoke-virtual {p0, v1, v2}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->updateDeleteButton(ZZ)V

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorText:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, ""

    if-nez v1, :cond_1

    invoke-virtual {p0, v2}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->setHelpText(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHelpTextString:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->setHelpText(Ljava/lang/String;)V

    :goto_1
    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mNumText:Landroid/widget/TextView;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorText:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHelpText:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    iget v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mTextNum:I

    if-lez v1, :cond_3

    iget-object v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mNumText:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mNumText:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    :cond_3
    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mNumText:Landroid/widget/TextView;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3

    :cond_4
    :goto_2
    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mNumText:Landroid/widget/TextView;

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    :goto_3
    return-void
.end method

.method public final beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public final createSmoothCornerDrawable()V
    .locals 8

    iget v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->width:I

    if-lez v0, :cond_2

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result v0

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    int-to-float v1, v0

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v3, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    sub-int/2addr v3, v0

    iget-boolean v4, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mDialogMode:Z

    iget-object v5, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mContext:Landroid/content/Context;

    if-eqz v4, :cond_1

    new-instance v4, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;

    new-instance v6, Landroid/graphics/RectF;

    iget v7, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->width:I

    sub-int/2addr v7, v0

    int-to-float v0, v7

    int-to-float v3, v3

    invoke-direct {v6, v1, v1, v0, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0702e5

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-direct {v4, v5, v6, v0, v2}, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;-><init>(Landroid/content/Context;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_1
    new-instance v4, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;

    new-instance v6, Landroid/graphics/RectF;

    iget v7, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->width:I

    sub-int/2addr v7, v0

    int-to-float v0, v7

    int-to-float v3, v3

    invoke-direct {v6, v1, v1, v0, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0702e2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-direct {v4, v5, v6, v0, v2}, Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;-><init>(Landroid/content/Context;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    :goto_0
    iput-object v4, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->osSmoothCornerDrawable:Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;

    :cond_2
    :goto_1
    return-void
.end method

.method public getDeleteButton()Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mDeleteButton:Landroid/widget/ImageView;

    return-object p0
.end method

.method public getDialogMode()Z
    .locals 0

    iget-boolean p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mDialogMode:Z

    return p0
.end method

.method public getEditText()Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditText:Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;

    return-object p0
.end method

.method public getEditTextLabel()Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLabel:Landroid/widget/TextView;

    return-object p0
.end method

.method public getEditTextPaddingStart()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditTextPaddingStart:I

    return p0
.end method

.method public getErrorText()Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorText:Landroid/widget/TextView;

    return-object p0
.end method

.method public getLeftImage()Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftImage:Landroid/widget/ImageView;

    return-object p0
.end method

.method public getLeftSecondImage()Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftSecondImage:Landroid/widget/ImageView;

    return-object p0
.end method

.method public getLeftTextView()Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method public getLeftlayout()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftlayout:Landroid/view/View;

    return-object p0
.end method

.method public getNumTextView()Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mNumText:Landroid/widget/TextView;

    return-object p0
.end method

.method public getRightDivider()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightDivider:Landroid/view/View;

    return-object p0
.end method

.method public getRightImage()Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightImage:Landroid/widget/ImageView;

    return-object p0
.end method

.method public getRightText()Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method public getRightTextButton()Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightTextButton:Landroid/widget/TextView;

    return-object p0
.end method

.method public getRightlayout()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightlayout:Landroid/view/View;

    return-object p0
.end method

.method public getRootEditTextLayout()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootEditTextLayout:Landroid/view/View;

    return-object p0
.end method

.method public getRootLayout()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    return-object p0
.end method

.method public getType()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mType:I

    return p0
.end method

.method public getUnderLineMarginLeft()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLineMarginLeft:I

    return p0
.end method

.method public getUnderLineMarginRight()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLineMarginRight:I

    return p0
.end method

.method public getUnderLinePadding()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLinePadding:I

    return p0
.end method

.method public getUnderlineView()Landroid/view/View;
    .locals 1

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mIsHiOSLayout:Z

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderlineView:Landroid/view/View;

    return-object p0
.end method

.method public final onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditText:Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;

    invoke-virtual {v0, p0}, Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;->setSelfOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditText:Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;

    invoke-virtual {v0, p0}, Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditText:Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->afterTextChanged(Landroid/text/Editable;)V

    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 2

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditText:Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditText:Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;

    invoke-virtual {v0, p0}, Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;->removeTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method

.method public final onFocusChange(Landroid/view/View;Z)V
    .locals 2

    iput-boolean p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHasFocus:Z

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorText:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, 0x1

    invoke-virtual {p0, p1, p1}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->updateUnderlineView(ZZ)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->updateUnderlineView(ZZ)V

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHelpTextString:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->setHelpText(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorText:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mNumText:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mNumText:Landroid/widget/TextView;

    sget-object v0, Landroidx/core/app/ActivityCompat;->sLock:Ljava/lang/Object;

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mContext:Landroid/content/Context;

    const v1, 0x7f060358

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat$Api23Impl;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_2
    :goto_0
    iget-boolean p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHasContent:Z

    invoke-virtual {p0, p1, p2}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->updateDeleteButton(ZZ)V

    return-void
.end method

.method public final onGlobalLayout()V
    .locals 1

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->updateTextPadding()V

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method public final onSizeChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iput p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->width:I

    iget-boolean p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mIsHiOSLayout:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->createSmoothCornerDrawable()V

    :cond_0
    return-void
.end method

.method public final onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorText:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorText:Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorText:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorTextString:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mNumText:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1, p1}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->updateUnderlineView(ZZ)V

    :cond_0
    return-void
.end method

.method public setBackgroundMultiModeOnlyHiOS(I)V
    .locals 6

    .line 1
    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mIsHiOSLayout:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHiOSBackgroundMultiMode:I

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mGradientDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mBackgroundColor:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget-boolean p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowError:Z

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mGradientDrawable:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result v2

    const v3, 0xffffff

    and-int/2addr v0, v3

    invoke-virtual {p1, v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_1
    const/16 p1, 0x8

    new-array p1, p1, [F

    fill-array-data p1, :array_0

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070217

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    iget-boolean v3, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mDialogMode:Z

    if-eqz v3, :cond_2

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f070218

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    :cond_2
    iget v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHiOSBackgroundMultiMode:I

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eq v0, v1, :cond_3

    if-nez v0, :cond_4

    :cond_3
    aput v2, p1, v3

    aput v2, p1, v4

    aput v2, p1, v1

    aput v2, p1, v5

    :cond_4
    if-eq v0, v3, :cond_5

    if-nez v0, :cond_6

    :cond_5
    const/4 v0, 0x7

    aput v2, p1, v0

    const/4 v0, 0x6

    aput v2, p1, v0

    const/4 v0, 0x5

    aput v2, p1, v0

    const/4 v0, 0x4

    aput v2, p1, v0

    :cond_6
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mGradientDrawable:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mGradientDrawable:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHiOSBackgroundMultiMode:I

    if-eq p1, v1, :cond_7

    if-ne p1, v4, :cond_8

    :cond_7
    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderlineView:Landroid/view/View;

    invoke-virtual {p0, v5}, Landroid/view/View;->setVisibility(I)V

    :cond_8
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method public setBackgroundMultiModeOnlyHiOS(Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;)V
    .locals 0

    .line 2
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->setBackgroundMultiModeOnlyHiOS(I)V

    return-void
.end method

.method public setDialogMode(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mDialogMode:Z

    return-void
.end method

.method public setEditTextPaddingStart(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditTextPaddingStart:I

    return-void
.end method

.method public final setHelpText(Ljava/lang/String;)V
    .locals 2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v1, 0x8

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowHelp:Z

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHelpText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHelpText:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mNumText:Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHelpText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHelpText:Landroid/widget/TextView;

    iget-boolean p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowHelp:Z

    if-eqz p0, :cond_1

    const/4 v1, 0x4

    :cond_1
    move-object p0, p1

    :goto_0
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public setHint(Ljava/lang/CharSequence;)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditText:Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setRootLayoutPaddingOnlyHiOS(I)V
    .locals 2

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mIsHiOSLayout:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p0

    invoke-virtual {v0, v1, p1, p0, p1}, Landroid/view/View;->setPadding(IIII)V

    :cond_0
    return-void
.end method

.method public setShowDelete(Z)V
    .locals 3

    iput-boolean p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowDelete:Z

    const/16 v0, 0x8

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightlayout:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mDeleteButton:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditText:Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;

    invoke-virtual {v2}, Landroid/view/View;->hasFocus()Z

    move-result v2

    if-eqz v2, :cond_0

    move v0, v1

    :cond_0
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mDeleteButton:Landroid/widget/ImageView;

    new-instance v0, Landroidx/preference/Preference$1;

    const/4 v1, 0x7

    invoke-direct {v0, v1, p0}, Landroidx/preference/Preference$1;-><init>(ILjava/lang/Object;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mDeleteButton:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mDeleteButton:Landroid/widget/ImageView;

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->updateTextPadding()V

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mType:I

    invoke-virtual {p0}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->updateType()V

    return-void
.end method

.method public setType(Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$TypeLayoutEnum;)V
    .locals 0

    .line 2
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->setType(I)V

    return-void
.end method

.method public final updateDeleteButton(ZZ)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditText:Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;

    invoke-virtual {p2}, Landroid/view/View;->hasFocus()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    move p2, v0

    goto :goto_1

    :cond_1
    :goto_0
    move p2, v1

    :goto_1
    iput-boolean p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mHasFocus:Z

    iget-object v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mDeleteButton:Landroid/widget/ImageView;

    if-eqz v2, :cond_3

    iget-boolean v3, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowDelete:Z

    if-eqz v3, :cond_3

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    new-instance p1, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, v1}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;I)V

    goto :goto_2

    :cond_2
    const/16 p1, 0x8

    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    new-instance p1, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$$ExternalSyntheticLambda0;

    const/4 p2, 0x2

    invoke-direct {p1, p0, p2}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$$ExternalSyntheticLambda0;-><init>(Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;I)V

    :goto_2
    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return-void
.end method

.method public final updateTextPadding()V
    .locals 4

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootEditTextLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mType:I

    iget v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->LEFT_BIG_IMAGE_TYPE_2:I

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftlayout:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    iget v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditTextPaddingStart:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootEditTextLayout:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditText:Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightlayout:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    invoke-virtual {v0, v3, v3, v1, v3}, Landroid/view/View;->setPaddingRelative(IIII)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootEditTextLayout:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditText:Lcom/transsion/widgetslib/widget/editext/ExtendedEditText;

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftlayout:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    iget v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mEditTextPaddingStart:I

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightlayout:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {v0, v1, v3, v2, v3}, Landroid/view/View;->setPaddingRelative(IIII)V

    :goto_0
    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mIsHiOSLayout:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLineMarginLeft:I

    iget v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLineMarginRight:I

    iput v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLineMarginLeft:I

    iput v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLineMarginRight:I

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderlineView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLineMarginLeft:I

    iget v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderLineMarginRight:I

    invoke-virtual {v0, v1, v3, v2, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderlineView:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return-void
.end method

.method public final updateType()V
    .locals 8

    iget v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mType:I

    const/4 v1, 0x1

    iget v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->RIGHT:I

    const v3, 0x7f070348

    iget v4, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->RIGHT_BIG_IMAGE:I

    const v5, 0x7f07038c

    const/4 v6, 0x0

    if-eq v0, v2, :cond_9

    if-ne v0, v4, :cond_0

    goto/16 :goto_1

    :cond_0
    iget v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->LEFT:I

    if-eq v0, v2, :cond_1

    iget v4, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->LEFT_BIG_IMAGE_TYPE_1:I

    if-eq v0, v4, :cond_1

    iget v4, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->LEFT_BIG_IMAGE_TYPE_2:I

    if-ne v0, v4, :cond_11

    :cond_1
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftlayout:Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftTextView:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftTextView:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_3

    iget-object v4, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftImage:Landroid/widget/ImageView;

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v4, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftImage:Landroid/widget/ImageView;

    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_3
    iget-object v4, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftSecondDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v4, :cond_4

    iget-object v7, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftSecondImage:Landroid/widget/ImageView;

    invoke-virtual {v7, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v7, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftSecondImage:Landroid/widget/ImageView;

    invoke-virtual {v7, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_4
    iget v7, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mType:I

    if-eq v7, v2, :cond_11

    sget-object v2, Lcom/transsion/widgetslib/util/Utils;->mOsType:[Ljava/lang/String;

    aget-object v2, v2, v1

    sget-object v7, Lcom/transsion/widgetslib/util/Utils;->OS_TYPE:Ljava/lang/String;

    invoke-static {v2, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    sget-boolean v2, Lcom/transsion/widgetslib/util/Utils;->IS_ITEL:Z

    if-eqz v2, :cond_5

    goto :goto_0

    :cond_5
    move v1, v6

    :cond_6
    :goto_0
    if-eqz v1, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iget-object v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    iget-object v3, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getPaddingEnd()I

    move-result v3

    iget-object v6, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getPaddingBottom()I

    move-result v6

    iget-object v7, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    invoke-virtual {v7, v1, v2, v3, v6}, Landroid/view/View;->setPaddingRelative(IIII)V

    :cond_7
    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftImage:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftImage:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_8
    if-eqz v4, :cond_11

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftSecondImage:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mLeftSecondImage:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_3

    :cond_9
    :goto_1
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightlayout:Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightImageDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_a

    iget-object v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightImage:Landroid/widget/ImageView;

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightImage:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_a
    iget v2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mType:I

    if-ne v2, v4, :cond_e

    if-eqz v0, :cond_e

    sget-object v0, Lcom/transsion/widgetslib/util/Utils;->mOsType:[Ljava/lang/String;

    aget-object v0, v0, v1

    sget-object v2, Lcom/transsion/widgetslib/util/Utils;->OS_TYPE:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->IS_ITEL:Z

    if-eqz v0, :cond_b

    goto :goto_2

    :cond_b
    move v1, v6

    :cond_c
    :goto_2
    if-eqz v1, :cond_d

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getPaddingStart()I

    move-result v0

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iget-object v3, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    iget-object v4, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    invoke-virtual {v4, v0, v1, v2, v3}, Landroid/view/View;->setPaddingRelative(IIII)V

    :cond_d
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightImage:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mContext:Landroid/content/Context;

    const/16 v2, 0x10

    invoke-static {v1, v2}, Lcom/transsion/widgetslib/util/Utils;->dp2px(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightImage:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_e
    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowDivider:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightDivider:Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_f
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightButtonText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_10

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightTextButton:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightTextButton:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_10
    iget-object v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_11

    iget-object v1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRightTextView:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_11
    :goto_3
    return-void
.end method

.method public final updateUnderlineView(ZZ)V
    .locals 1

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mIsHiOSLayout:Z

    if-eqz p2, :cond_1

    if-eqz v0, :cond_0

    iget-boolean p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowError:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->osSmoothCornerDrawable:Lcom/transsion/widgetslib/drawable/OsSmoothCornerDrawable;

    invoke-virtual {p1, p2}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderlineView:Landroid/view/View;

    iget p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mErrorColor:I

    :goto_0
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_1

    :cond_1
    if-eqz v0, :cond_2

    iget-boolean p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mShowError:Z

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mRootLayout:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderlineView:Landroid/view/View;

    iget p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mActiveColor:I

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mUnderlineView:Landroid/view/View;

    iget p0, p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText;->mNormalColor:I

    goto :goto_0

    :goto_1
    return-void
.end method
