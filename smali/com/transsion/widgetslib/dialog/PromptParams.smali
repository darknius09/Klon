.class public final Lcom/transsion/widgetslib/dialog/PromptParams;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public mCancelOutSide:Z

.field public mCancelable:Z

.field public final mContext:Landroid/content/Context;

.field public mIsInputDialog:Z

.field public mItems:[Ljava/lang/CharSequence;

.field public mMessage:Ljava/lang/CharSequence;

.field public mNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

.field public mNegativeButtonText:Ljava/lang/CharSequence;

.field public mNeutralButtonText:Ljava/lang/String;

.field public mOnCancelListener:Landroid/content/DialogInterface$OnCancelListener;

.field public mPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

.field public mPositiveButtonText:Ljava/lang/CharSequence;

.field public mSingleCheckedText:Ljava/lang/String;

.field public mTitle:Ljava/lang/CharSequence;

.field public mView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/ContextThemeWrapper;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mContext:Landroid/content/Context;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mCancelable:Z

    iput-boolean p1, p0, Lcom/transsion/widgetslib/dialog/PromptParams;->mCancelOutSide:Z

    return-void
.end method
