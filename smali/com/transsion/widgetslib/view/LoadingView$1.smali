.class public final Lcom/transsion/widgetslib/view/LoadingView$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic this$0:Lcom/transsion/widgetslib/view/LoadingView;

.field public final synthetic val$darkMode:Z


# direct methods
.method public constructor <init>(Lcom/transsion/widgetslib/view/LoadingView;Z)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/widgetslib/view/LoadingView$1;->this$0:Lcom/transsion/widgetslib/view/LoadingView;

    iput-boolean p2, p0, Lcom/transsion/widgetslib/view/LoadingView$1;->val$darkMode:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    sget v0, Lcom/transsion/widgetslib/view/LoadingView;->$r8$clinit:I

    iget-object v0, p0, Lcom/transsion/widgetslib/view/LoadingView$1;->this$0:Lcom/transsion/widgetslib/view/LoadingView;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "loading_medium.json"

    if-eqz v2, :cond_5

    const v4, 0x7f0702b9

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    iget-boolean p0, p0, Lcom/transsion/widgetslib/view/LoadingView$1;->val$darkMode:Z

    if-gt v1, v4, :cond_2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p0, :cond_0

    const-string p0, "loading_small_night.json"

    goto :goto_0

    :cond_0
    const-string p0, "loading_small.json"

    :goto_0
    move-object v3, p0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_1

    :cond_2
    const v4, 0x7f0702b7

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-gt v1, v2, :cond_3

    if-eqz p0, :cond_1

    const-string p0, "loading_medium_night.json"

    goto :goto_0

    :cond_3
    if-eqz p0, :cond_4

    const-string p0, "loading_large_night.json"

    goto :goto_0

    :cond_4
    const-string p0, "loading_large.json"

    goto :goto_0

    :cond_5
    :goto_1
    const/4 p0, 0x0

    :try_start_0
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    iget-object v1, v0, Lcom/transsion/widgetslib/view/LoadingView;->mAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v1, v3}, Lcom/airbnb/lottie/LottieAnimationView;->setAnimation(Ljava/lang/String;)V

    iget-boolean v1, v0, Lcom/transsion/widgetslib/view/LoadingView;->mIsAutoAnim:Z

    if-eqz v1, :cond_6

    iget-object v0, v0, Lcom/transsion/widgetslib/view/LoadingView;->mAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->playAnimation()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_6
    if-eqz p0, :cond_7

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_0
    move-exception v0

    :try_start_2
    const-string v1, "LoadingView"

    const-string v2, "open asset file error"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p0, :cond_7

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_2

    :catch_1
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_7
    :goto_2
    return-void

    :goto_3
    if-eqz p0, :cond_8

    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_4

    :catch_2
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_8
    :goto_4
    throw v0
.end method
