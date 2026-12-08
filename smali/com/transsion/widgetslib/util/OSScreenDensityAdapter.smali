.class public abstract Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final BASE_DENSITY:F

.field public static final CONFIG:Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;

.field public static final IS_DISPLAY_RESOLUTION:Z

.field public static final TranDisplayGetDensityMethod:Ljava/lang/reflect/Method;

.field public static final TranDisplayManagerGlobalInstance:Ljava/lang/Object;

.field public static glScaleRatio:F

.field public static sFontScale:F


# direct methods
.method public static constructor <clinit>()V
    .locals 8

    sget-object v0, Lcom/transsion/widgetslib/util/Utils;->mOsType:[Ljava/lang/String;

    const-string v0, "ro.tran.display.resolution.switch.support"

    invoke-static {v0}, Lcom/transsion/widgetscore/utils/CoreUtils;->getSystemProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-static {v1, v0}, Loneid/c;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_1

    const-string v0, "ro.tr_display.resolution.switch.support"

    invoke-static {v0}, Lcom/transsion/widgetscore/utils/CoreUtils;->getSystemProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Loneid/c;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v3

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    :goto_1
    sput-boolean v0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->IS_DISPLAY_RESOLUTION:Z

    const-string v0, "ScreenDensityAdapter"

    const/4 v1, 0x0

    :try_start_0
    const-string v4, "android.os.SystemProperties"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "get"

    new-array v6, v2, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v3

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v2, [Ljava/lang/Object;

    const-string v7, "ro.sf.lcd_density"

    aput-object v7, v6, v3

    invoke-virtual {v5, v4, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type kotlin.String"

    invoke-static {v4, v5}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v5, 0xa0

    int-to-float v5, v5

    div-float/2addr v4, v5

    goto :goto_2

    :catch_0
    move-exception v4

    invoke-virtual {v4}, Ljava/lang/Throwable;->printStackTrace()V

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "getSystemProperties Exception "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4, v1}, Loneid/c;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/high16 v4, 0x40400000    # 3.0f

    :goto_2
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "getSystemBaseDensity: value = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Loneid/c;->d$1(Ljava/lang/String;Ljava/lang/String;)V

    sput v4, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->BASE_DENSITY:F

    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->glScaleRatio:F

    new-instance v0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;

    invoke-direct {v0}, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;-><init>()V

    sput-object v0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->CONFIG:Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;

    sget-boolean v0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->IS_DISPLAY_RESOLUTION:Z

    if-eqz v0, :cond_3

    const-string v0, "com.transsion.hubsdk.hardware.display.TranDisplayManagerGlobal"

    :try_start_1
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    move-object v0, v1

    :goto_3
    new-array v4, v2, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v3

    const-string v5, "getDensityDpi"

    :try_start_2
    invoke-virtual {v0, v5, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    :try_start_3
    invoke-virtual {v4, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_5

    :catch_2
    move-exception v2

    goto :goto_4

    :catch_3
    move-exception v2

    move-object v4, v1

    :goto_4
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_5
    sput-object v4, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->TranDisplayGetDensityMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_2

    new-array v2, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    if-eqz v0, :cond_2

    new-array v1, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :cond_2
    sput-object v1, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->TranDisplayManagerGlobalInstance:Ljava/lang/Object;

    :cond_3
    return-void
.end method

.method public static getDisplayResolutionBaseDensity()F
    .locals 5

    :try_start_0
    sget-object v0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->TranDisplayManagerGlobalInstance:Ljava/lang/Object;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->TranDisplayGetDensityMethod:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {v0, v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    int-to-float v0, v0

    const/16 v1, 0xa0

    int-to-float v1, v1

    div-float/2addr v0, v1

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getDisplayResolutionBaseDensity Exception "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "ScreenDensityAdapter"

    invoke-static {v2, v0, v1}, Loneid/c;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    const/high16 v0, 0x40500000    # 3.25f

    :goto_0
    return v0
.end method

.method public static getPhysicsRealScreenWidth(Landroid/content/Context;)I
    .locals 5

    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v1, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {p0, v1}, Loneid/c;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/WindowManager;

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    iget p0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v1, p0

    iget p0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double v3, p0

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    double-to-int p0, v0

    return p0
.end method

.method public static final setCustomDensity(Landroid/content/Context;)V
    .locals 1

    .line 1
    const-string v0, "context"

    invoke-static {p0, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->setCustomDensity$1(Landroid/content/Context;)V

    return-void
.end method

.method public static final setCustomDensity(Landroid/content/Context;Landroid/app/Application;)V
    .locals 1

    .line 2
    const-string v0, "context"

    invoke-static {p0, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "application"

    invoke-static {p1, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->setCustomDensity$1(Landroid/content/Context;)V

    return-void
.end method

.method public static final setCustomDensity$1(Landroid/content/Context;)V
    .locals 12

    const-string v0, "context"

    invoke-static {p0, v0}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->IS_TRAN_DEVICE:Z

    const/16 v1, 0x168

    sget v2, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->BASE_DENSITY:F

    sget-boolean v3, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->IS_DISPLAY_RESOLUTION:Z

    const-string v4, "ScreenDensityAdapter"

    if-nez v0, :cond_0

    const-string v0, "setCustomDensity: isn\'t tran devices, don\'t need adapt."

    goto :goto_1

    :cond_0
    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->OS_FOLD_FLIP_SCREEN_SUPPORT:Z

    if-eqz v0, :cond_1

    const-string v0, "setCustomDensity: isFlipScreen, don\'t need adapt."

    goto :goto_1

    :cond_1
    sget-boolean v0, Lcom/transsion/widgetslib/util/Utils;->OS_FOLD_SCREEN_SUPPORT:Z

    if-eqz v0, :cond_2

    const-string v0, "setCustomDensity: isFoldScreen, don\'t need adapt."

    goto :goto_1

    :cond_2
    if-eqz v3, :cond_3

    invoke-static {}, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->getDisplayResolutionBaseDensity()F

    move-result v0

    goto :goto_0

    :cond_3
    move v0, v2

    :goto_0
    invoke-static {p0}, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->getPhysicsRealScreenWidth(Landroid/content/Context;)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v0

    float-to-int v5, v5

    const/16 v6, 0x258

    if-le v5, v6, :cond_4

    const-string v0, "setCustomDensity: is large screen, don\'t need adapt."

    :goto_1
    invoke-static {v4, v0}, Loneid/c;->i$1(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    if-ne v5, v1, :cond_5

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "setCustomDensity: baseWidthDp == realWidthDp, don\'t need adapt. baseDensity = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Loneid/c;->v(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    const/4 v0, 0x0

    goto :goto_3

    :cond_5
    const/4 v0, 0x1

    :goto_3
    if-nez v0, :cond_6

    return-void

    :cond_6
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v5, v0, Landroid/content/res/Configuration;->densityDpi:I

    int-to-float v5, v5

    const/high16 v6, 0x43200000    # 160.0f

    div-float/2addr v5, v6

    iget v6, v0, Landroid/content/res/Configuration;->fontScale:F

    sput v6, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->sFontScale:F

    if-eqz v3, :cond_7

    invoke-static {}, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->getDisplayResolutionBaseDensity()F

    move-result v2

    :cond_7
    sget v6, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->sFontScale:F

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "setCustomDensity: before density = "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v8, " scaledDensity = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v6, " baseWidthDp = 360 IS_DISPLAY_RESOLUTION = "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Loneid/c;->v(Ljava/lang/String;Ljava/lang/String;)V

    div-float v3, v5, v2

    invoke-static {p0}, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->getPhysicsRealScreenWidth(Landroid/content/Context;)I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v3

    int-to-float v1, v1

    div-float/2addr v6, v1

    div-float v1, v6, v5

    sput v1, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->glScaleRatio:F

    sget v1, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->sFontScale:F

    mul-float/2addr v1, v6

    const/16 v5, 0xa0

    int-to-float v5, v5

    mul-float/2addr v5, v6

    float-to-int v5, v5

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iput v6, v7, Landroid/util/DisplayMetrics;->density:F

    iput v1, v7, Landroid/util/DisplayMetrics;->scaledDensity:F

    iput v5, v7, Landroid/util/DisplayMetrics;->densityDpi:I

    sget-object v8, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->CONFIG:Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;

    invoke-virtual {v8, v6}, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->setDensity(F)V

    iget v9, v7, Landroid/util/DisplayMetrics;->scaledDensity:F

    invoke-virtual {v8, v9}, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->setScaledDensity(F)V

    iget v9, v7, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-virtual {v8, v9}, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->setDensityDpi(I)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v9

    iget v10, v7, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v10, v10

    iget v11, v7, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v10, v11

    float-to-int v10, v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    iput v10, v9, Landroid/content/res/Configuration;->screenWidthDp:I

    iget v10, v7, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v10, v10

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v10, v7

    float-to-int v7, v10

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    iput v7, v9, Landroid/content/res/Configuration;->screenHeightDp:I

    iget v7, v9, Landroid/content/res/Configuration;->screenWidthDp:I

    invoke-virtual {v8, v7}, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->setScreenWidthDp(I)V

    iget v7, v9, Landroid/content/res/Configuration;->screenHeightDp:I

    invoke-virtual {v8, v7}, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->setScreenHeightDp(I)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {p0, v7}, Loneid/c;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iput v6, p0, Landroid/util/DisplayMetrics;->density:F

    iput v1, p0, Landroid/util/DisplayMetrics;->scaledDensity:F

    iput v5, p0, Landroid/util/DisplayMetrics;->densityDpi:I

    iget v7, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v7, v7

    div-float/2addr v7, v6

    float-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    iput v7, v0, Landroid/content/res/Configuration;->screenWidthDp:I

    iget v7, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v7, v7

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v7, p0

    float-to-int p0, v7

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    iput p0, v0, Landroid/content/res/Configuration;->screenHeightDp:I

    :cond_8
    sget p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->sFontScale:F

    sget v0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->glScaleRatio:F

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "setCustomDensity: apply targetDensity = "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v6, " targetScaledDensity = "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " targetDensityDpi = "

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " sFontScale = "

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, " BaseDensity = "

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, " cusScaleFactor = "

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, " glScaleRatio = "

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Loneid/c;->v(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
