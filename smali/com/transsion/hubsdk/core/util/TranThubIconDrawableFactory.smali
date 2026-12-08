.class public final Lcom/transsion/hubsdk/core/util/TranThubIconDrawableFactory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/util/ITranIconDrawableFactoryAdapter;


# instance fields
.field public final mIconDrawableFactory:Lcom/transsion/hubsdk/util/TranIconDrawableFactory;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/transsion/hubsdk/core/util/TranThubIconDrawableFactory;->mIconDrawableFactory:Lcom/transsion/hubsdk/util/TranIconDrawableFactory;

    invoke-static {}, Lokhttp3/Cookie$Companion;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Lcom/transsion/hubsdk/util/TranIconDrawableFactory;

    invoke-direct {v1, v0}, Lcom/transsion/hubsdk/util/TranIconDrawableFactory;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/transsion/hubsdk/core/util/TranThubIconDrawableFactory;->mIconDrawableFactory:Lcom/transsion/hubsdk/util/TranIconDrawableFactory;

    return-void
.end method


# virtual methods
.method public final getBadgedIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/util/TranThubIconDrawableFactory;->mIconDrawableFactory:Lcom/transsion/hubsdk/util/TranIconDrawableFactory;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/transsion/hubsdk/util/TranIconDrawableFactory;->getBadgedIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method
