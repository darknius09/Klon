.class public abstract Lcom/transsion/effectengine/bounceeffect/OverScrollDecorHelper;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final BOUNCEEFFECT_SUPPORT:Z

.field public static final HORIZONTAL_SCROLLVIEW_CLASS:Ljava/lang/Class;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    const-string v0, "persist.sys.traneffect.enable"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    sput-boolean v1, Lcom/transsion/effectengine/bounceeffect/OverScrollDecorHelper;->BOUNCEEFFECT_SUPPORT:Z

    :try_start_0
    const-string v0, "android.widget.AbsListView"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const-string v0, "android.widget.HorizontalScrollView"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/transsion/effectengine/bounceeffect/OverScrollDecorHelper;->HORIZONTAL_SCROLLVIEW_CLASS:Ljava/lang/Class;

    const-string v0, "android.widget.ScrollView"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string v0, "OverScrollDecorHelper"

    const-string v1, "class not found."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public static setBounceEdgeEffect(Ljava/lang/Class;Landroid/view/View;)Z
    .locals 3

    const-string v0, "enableTranBounceEffect"

    const/4 v1, 0x0

    :try_start_0
    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p0, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "setBounceEdgeEffect not found."

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "OverScrollDecorHelper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public static setUpOverScroll(Landroidx/recyclerview/widget/RecyclerView;)Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    const-string p0, "OverScrollDecorHelper"

    const-string v1, "exception recyclerView = null"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_0
    sget-boolean v1, Lcom/transsion/effectengine/bounceeffect/OverScrollDecorHelper;->BOUNCEEFFECT_SUPPORT:Z

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    new-instance v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;

    invoke-direct {v0}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;-><init>()V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->setEdgeEffectFactory(Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;)V

    new-instance v1, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;

    new-instance v2, Lcom/google/gson/internal/ConstructorConstructor;

    invoke-direct {v2, p0}, Lcom/google/gson/internal/ConstructorConstructor;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    const/4 p0, 0x1

    invoke-direct {v1, v2, p0}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;-><init>(Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoObyte/z1OoOfor;I)V

    iput-object v0, v1, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOnew;->z1OoOdouble:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOfor;

    iput-object v1, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOif;

    return-object v1
.end method
