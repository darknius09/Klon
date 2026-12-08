.class public Lcom/transsion/widgetthemes/util/Utils;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final APPCOMPAT:I = 0x1

.field public static final GESTURE_ON:I = 0x2

.field public static final HIOS:I = 0x0

.field public static final ITE:I = 0x2

.field private static final KEY_OLED:Ljava/lang/String; = "ro.transsion.lcd.type"

.field public static final METERIAL:I = 0x0

.field private static OLED_SCREEN_STATE:I = 0x0

.field private static final OLED_SCREEN_STATE_NO:I = 0x0

.field private static final OLED_SCREEN_STATE_NO_INIT:I = -0x1

.field private static final OLED_SCREEN_STATE_YES:I = 0x1

.field public static OS_TYPE:Ljava/lang/String; = null

.field public static final PLATFORM_MTK:I = 0x1

.field public static final PLATFORM_SPRD:I = 0x2

.field private static final TAG:Ljava/lang/String; = "widgetslib.Utils"

.field private static final VALUE_OLED:Ljava/lang/String; = "1"

.field private static WATERFALL_SCREEN_STATE:I = 0x0

.field private static final WATERFALL_SCREEN_STATE_NO:I = 0x0

.field private static final WATERFALL_SCREEN_STATE_NO_INIT:I = -0x1

.field private static final WATERFALL_SCREEN_STATE_YES:I = 0x1

.field public static final XOS:I = 0x1

.field public static final mOsType:[Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    const-string v0, "xos"

    const-string v1, "itel"

    const-string v2, "hios"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/transsion/widgetthemes/util/Utils;->mOsType:[Ljava/lang/String;

    const/4 v0, -0x1

    sput v0, Lcom/transsion/widgetthemes/util/Utils;->WATERFALL_SCREEN_STATE:I

    sput v0, Lcom/transsion/widgetthemes/util/Utils;->OLED_SCREEN_STATE:I

    const-string v0, "ro.tranos.type"

    invoke-static {v0}, Lcom/transsion/widgetthemes/util/Utils;->getSystemProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/transsion/widgetthemes/util/Utils;->OS_TYPE:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cancelViewShadowStyle(Landroid/view/View;)V
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/ViewGroup;

    const v1, 0x7f0901d1

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/lang/Boolean;

    if-eqz v2, :cond_0

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setElevation(F)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setOutlineSpotShadowColor(I)V

    :cond_0
    return-void
.end method

.method public static executeViewShadowStyle(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getClipToPadding()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const v3, 0x7f0901d1

    invoke-virtual {p0, v3, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0702b0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setElevation(F)V

    sget-object v0, Landroidx/core/app/ActivityCompat;->sLock:Ljava/lang/Object;

    const v0, 0x7f060250

    invoke-static {v1, v0}, Landroidx/core/content/ContextCompat$Api23Impl;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setOutlineSpotShadowColor(I)V

    :cond_0
    return-void
.end method

.method private static getAppTheme(III)I
    .locals 3

    .line 1
    invoke-static {}, Lcom/transsion/widgetthemes/util/Utils;->getOsType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return p0

    :cond_0
    sget-object v1, Lcom/transsion/widgetthemes/util/Utils;->mOsType:[Ljava/lang/String;

    const/4 v2, 0x2

    aget-object v2, v1, v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    return p2

    :cond_1
    const/4 p2, 0x1

    aget-object p2, v1, p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    return p1

    :cond_2
    return p0
.end method

.method private static getAppTheme(ZI)I
    .locals 4

    .line 2
    invoke-static {}, Lcom/transsion/widgetthemes/util/Utils;->getOsType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const v2, 0x7f120108

    if-eqz v1, :cond_0

    return v2

    :cond_0
    sget-object v1, Lcom/transsion/widgetthemes/util/Utils;->mOsType:[Ljava/lang/String;

    const/4 v3, 0x0

    aget-object v3, v1, v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    if-eqz p0, :cond_2

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const v2, 0x7f1200fc

    goto :goto_0

    :cond_2
    if-nez p1, :cond_3

    const v2, 0x7f120109

    goto :goto_0

    :cond_3
    const v2, 0x7f1200fd

    goto :goto_0

    :cond_4
    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    if-eqz p0, :cond_6

    if-nez p1, :cond_5

    const v2, 0x7f120110

    goto :goto_0

    :cond_5
    const v2, 0x7f120102

    goto :goto_0

    :cond_6
    if-nez p1, :cond_7

    const v2, 0x7f120111

    goto :goto_0

    :cond_7
    const v2, 0x7f120103

    goto :goto_0

    :cond_8
    if-eqz p0, :cond_a

    if-nez p1, :cond_9

    const v2, 0x7f12010c

    goto :goto_0

    :cond_9
    const v2, 0x7f1200ff

    goto :goto_0

    :cond_a
    if-nez p1, :cond_b

    const v2, 0x7f12010d

    goto :goto_0

    :cond_b
    const v2, 0x7f120100

    :goto_0
    return v2
.end method

.method public static getOsType()Ljava/lang/String;
    .locals 6

    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "ro.tranos.type"

    aput-object v3, v2, v5

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public static getSystemProperties(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getSystemProperties Exception "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "widgetslib.Utils"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method public static isGestureNavigationBarOn(Landroid/content/Context;)Z
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "navigation_mode"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public static isOLED()Z
    .locals 4

    sget v0, Lcom/transsion/widgetthemes/util/Utils;->OLED_SCREEN_STATE:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_1

    const-string v0, "ro.transsion.lcd.type"

    invoke-static {v0}, Lcom/transsion/widgetthemes/util/Utils;->getSystemProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sput v3, Lcom/transsion/widgetthemes/util/Utils;->OLED_SCREEN_STATE:I

    return v3

    :cond_0
    sput v2, Lcom/transsion/widgetthemes/util/Utils;->OLED_SCREEN_STATE:I

    return v2

    :cond_1
    if-ne v0, v3, :cond_2

    move v2, v3

    :cond_2
    return v2
.end method

.method public static isRtl()Z
    .locals 2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static isWaterfallScreen(Landroid/content/Context;)Z
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    sget v1, Lcom/transsion/widgetthemes/util/Utils;->WATERFALL_SCREEN_STATE:I

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne v1, v2, :cond_2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "waterfall_display_left_edge_size"

    const-string v4, "dimen"

    const-string v5, "android"

    invoke-virtual {v1, v2, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    goto :goto_0

    :cond_0
    move p0, v0

    :goto_0
    if-lez p0, :cond_1

    sput v3, Lcom/transsion/widgetthemes/util/Utils;->WATERFALL_SCREEN_STATE:I

    return v3

    :cond_1
    sput v0, Lcom/transsion/widgetthemes/util/Utils;->WATERFALL_SCREEN_STATE:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :cond_2
    if-ne v1, v3, :cond_3

    move v0, v3

    :cond_3
    return v0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public static setAppTheme(Landroid/content/Context;III)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, p3, v0}, Lcom/transsion/widgetthemes/util/Utils;->setAppTheme(Landroid/content/Context;IIIZ)V

    return-void
.end method

.method public static setAppTheme(Landroid/content/Context;IIIZ)V
    .locals 6

    .line 2
    const/4 v5, 0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-static/range {v0 .. v5}, Lcom/transsion/widgetthemes/util/Utils;->setAppTheme(Landroid/content/Context;IIIZZ)V

    return-void
.end method

.method public static setAppTheme(Landroid/content/Context;IIIZZ)V
    .locals 1

    .line 3
    invoke-static {p1, p2, p3}, Lcom/transsion/widgetthemes/util/Utils;->getAppTheme(III)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->setTheme(I)V

    instance-of p1, p0, Landroid/view/ContextThemeWrapper;

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    invoke-static {p0}, Lcom/transsion/widgetthemes/util/Utils;->isWaterfallScreen(Landroid/content/Context;)Z

    move-result p2

    invoke-static {}, Lcom/transsion/widgetthemes/util/Utils;->isOLED()Z

    move-result p3

    const/4 v0, 0x1

    if-eqz p3, :cond_0

    const p3, 0x7f120157

    invoke-virtual {p1, p3, v0}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_0
    if-eqz p2, :cond_2

    const p2, 0x7f12017f

    invoke-virtual {p1, p2, v0}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    if-eqz p4, :cond_1

    const p2, 0x7f1203d6

    invoke-virtual {p1, p2, v0}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_1
    invoke-static {p0, p1, p4}, Lcom/transsion/widgetthemes/util/Utils;->setCustomStylesValues(Landroid/content/Context;Landroid/content/res/Resources$Theme;Z)V

    if-eqz p5, :cond_2

    invoke-static {p0}, Lcom/transsion/widgetthemes/util/Utils;->setWindowInset(Landroid/content/Context;)V

    :cond_2
    return-void
.end method

.method public static setAppTheme(Landroid/content/Context;ZI)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4
    invoke-static {p1, p2}, Lcom/transsion/widgetthemes/util/Utils;->getAppTheme(ZI)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->setTheme(I)V

    return-void
.end method

.method private static setCustomStylesValues(Landroid/content/Context;Landroid/content/res/Resources$Theme;Z)V
    .locals 2

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_7

    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_4

    const/4 v1, 0x3

    if-eq p0, v1, :cond_1

    if-nez p2, :cond_0

    const p0, 0x7f12015a

    goto :goto_0

    :cond_0
    const p0, 0x7f12015b

    :goto_0
    invoke-virtual {p1, p0, v0}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    const p0, 0x7f1203eb

    goto :goto_3

    :cond_1
    if-nez p2, :cond_3

    invoke-static {}, Lcom/transsion/widgetthemes/util/Utils;->isRtl()Z

    move-result p0

    if-eqz p0, :cond_2

    const p0, 0x7f12015d

    goto :goto_1

    :cond_2
    const p0, 0x7f12015c

    goto :goto_1

    :cond_3
    const p0, 0x7f12015e

    :goto_1
    invoke-virtual {p1, p0, v0}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    const p0, 0x7f1203ec

    goto :goto_3

    :cond_4
    if-nez p2, :cond_6

    invoke-static {}, Lcom/transsion/widgetthemes/util/Utils;->isRtl()Z

    move-result p0

    if-eqz p0, :cond_5

    const p0, 0x7f120160

    goto :goto_2

    :cond_5
    const p0, 0x7f12015f

    goto :goto_2

    :cond_6
    const p0, 0x7f120161

    :goto_2
    invoke-virtual {p1, p0, v0}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    const p0, 0x7f1203ed

    :goto_3
    invoke-virtual {p1, p0, v0}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_7
    return-void
.end method

.method public static setWindowInset(Landroid/content/Context;)V
    .locals 2

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/transsion/widgetthemes/util/Utils$1;

    invoke-direct {v1, p0}, Lcom/transsion/widgetthemes/util/Utils$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    :cond_0
    return-void
.end method
