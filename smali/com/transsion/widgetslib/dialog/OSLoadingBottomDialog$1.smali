.class public final Lcom/transsion/widgetslib/dialog/OSLoadingBottomDialog$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic this$0:Landroidx/emoji2/text/EmojiProcessor;


# direct methods
.method public constructor <init>(Landroidx/emoji2/text/EmojiProcessor;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/dialog/OSLoadingBottomDialog$1;->this$0:Landroidx/emoji2/text/EmojiProcessor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/widgetslib/dialog/OSLoadingBottomDialog$1;->this$0:Landroidx/emoji2/text/EmojiProcessor;

    iget-object p0, p0, Landroidx/emoji2/text/EmojiProcessor;->mEmojiAsDefaultStyleExceptions:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Lcom/transsion/widgetslib/view/OSLoadingView;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/transsion/widgetslib/view/OSLoadingView;

    invoke-virtual {p0}, Lcom/transsion/widgetslib/view/OSLoadingView;->release()V

    :cond_0
    return-void
.end method
