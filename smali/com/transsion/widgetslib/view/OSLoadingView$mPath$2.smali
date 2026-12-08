.class public final Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;
.super Lkotlin/jvm/internal/Lambda;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# static fields
.field public static final INSTANCE:Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

.field public static final INSTANCE$1:Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

.field public static final INSTANCE$2:Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

.field public static final INSTANCE$3:Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

.field public static final INSTANCE$4:Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;-><init>(I)V

    sput-object v0, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;->INSTANCE$1:Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

    new-instance v0, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;-><init>(I)V

    sput-object v0, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;->INSTANCE$2:Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

    new-instance v0, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;-><init>(I)V

    sput-object v0, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;->INSTANCE:Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

    new-instance v0, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;-><init>(I)V

    sput-object v0, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;->INSTANCE$3:Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

    new-instance v0, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;-><init>(I)V

    sput-object v0, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;->INSTANCE$4:Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;->$r8$classId:I

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke$1()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x1

    iget p0, p0, Lcom/transsion/widgetslib/view/OSLoadingView$mPath$2;->$r8$classId:I

    packed-switch p0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    new-instance p0, Lcom/transsion/hubsdk/api/view/TranView;

    invoke-direct {p0}, Lcom/transsion/hubsdk/api/view/TranView;-><init>()V

    return-object p0

    :pswitch_1
    packed-switch p0, :pswitch_data_1

    goto :goto_0

    :pswitch_2
    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0}, Landroid/graphics/Paint;-><init>()V

    goto :goto_1

    :goto_0
    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    :goto_1
    return-object p0

    :pswitch_3
    const/4 p0, 0x2

    new-array p0, p0, [F

    fill-array-data p0, :array_0

    invoke-static {p0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p0

    return-object p0

    :pswitch_4
    new-instance p0, Landroid/graphics/Path;

    invoke-direct {p0}, Landroid/graphics/Path;-><init>()V

    return-object p0

    :goto_2
    packed-switch p0, :pswitch_data_2

    goto :goto_3

    :pswitch_5
    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0}, Landroid/graphics/Paint;-><init>()V

    goto :goto_4

    :goto_3
    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    :goto_4
    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x2
        :pswitch_2
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x2
        :pswitch_5
    .end packed-switch

    :array_0
    .array-data 4
        0x0
        0x40c90fdb
    .end array-data
.end method
