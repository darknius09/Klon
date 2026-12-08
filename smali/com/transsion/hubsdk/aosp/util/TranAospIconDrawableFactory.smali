.class public final Lcom/transsion/hubsdk/aosp/util/TranAospIconDrawableFactory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/util/ITranIconDrawableFactoryAdapter;


# static fields
.field public static final sClassName:Ljava/lang/Class;


# instance fields
.field public final mContext:Landroid/content/Context;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "android.util.IconDrawableFactory"

    invoke-static {v0}, Loneid/c;->getClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/transsion/hubsdk/aosp/util/TranAospIconDrawableFactory;->sClassName:Ljava/lang/Class;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lokhttp3/Cookie$Companion;->sContext:Landroid/content/Context;

    iput-object v0, p0, Lcom/transsion/hubsdk/aosp/util/TranAospIconDrawableFactory;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final getBadgedIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;
    .locals 5

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Class;

    const-class v2, Landroid/content/pm/ApplicationInfo;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lcom/transsion/hubsdk/aosp/util/TranAospIconDrawableFactory;->sClassName:Ljava/lang/Class;

    const-string v4, "getBadgedIcon"

    invoke-static {v2, v4, v1}, Loneid/c;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    aput-object v4, v0, v3

    const-string v3, "newInstance"

    invoke-static {v2, v3, v0}, Loneid/c;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object p0, p0, Lcom/transsion/hubsdk/aosp/util/TranAospIconDrawableFactory;->mContext:Landroid/content/Context;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x0

    invoke-static {v2, v0, p0}, Loneid/c;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v1, p1}, Loneid/c;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_0

    move-object v2, p0

    check-cast v2, Landroid/graphics/drawable/Drawable;

    :cond_0
    return-object v2
.end method
