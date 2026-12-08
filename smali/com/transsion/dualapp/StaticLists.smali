.class public abstract Lcom/transsion/dualapp/StaticLists;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final DISABLE_ICON_PKG:Ljava/util/ArrayList;

.field public static final DUAL_MAYBE_SUPPORT_LIST:Ljava/util/TreeSet;

.field public static final DUAL_NOT_SUPPORTED_LIST:Ljava/util/ArrayList;

.field public static final DUAL_SUPPORT_LIST:Ljava/util/TreeSet;

.field public static final GMS_RELATED_APPS:Ljava/util/ArrayList;

.field public static final REQUIRED_APP_LIST:Ljava/util/ArrayList;

.field public static final REQUIRE_GMS_APPS:Ljava/util/TreeSet;


# direct methods
.method public static constructor <clinit>()V
    .locals 24

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/transsion/dualapp/StaticLists;->DUAL_NOT_SUPPORTED_LIST:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/TreeSet;

    invoke-direct {v1}, Ljava/util/TreeSet;-><init>()V

    sput-object v1, Lcom/transsion/dualapp/StaticLists;->DUAL_SUPPORT_LIST:Ljava/util/TreeSet;

    new-instance v2, Ljava/util/TreeSet;

    invoke-direct {v2}, Ljava/util/TreeSet;-><init>()V

    sput-object v2, Lcom/transsion/dualapp/StaticLists;->DUAL_MAYBE_SUPPORT_LIST:Ljava/util/TreeSet;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    sput-object v3, Lcom/transsion/dualapp/StaticLists;->REQUIRED_APP_LIST:Ljava/util/ArrayList;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    sput-object v4, Lcom/transsion/dualapp/StaticLists;->GMS_RELATED_APPS:Ljava/util/ArrayList;

    new-instance v5, Ljava/util/TreeSet;

    invoke-direct {v5}, Ljava/util/TreeSet;-><init>()V

    sput-object v5, Lcom/transsion/dualapp/StaticLists;->REQUIRE_GMS_APPS:Ljava/util/TreeSet;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    sput-object v6, Lcom/transsion/dualapp/StaticLists;->DISABLE_ICON_PKG:Ljava/util/ArrayList;

    const-string v6, "com.transsion"

    const-string v7, "android"

    const-string v8, "com.google"

    const-string v9, "com.android"

    invoke-static {v5, v6, v7, v8, v9}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "com.transsion.smartpanel"

    const-string v6, "com.transsion.kolun.assistant"

    const-string v8, "com.transsion.magazineservice.hios"

    const-string v9, "com.transsion.healthlife"

    invoke-static {v0, v5, v6, v8, v9}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "com.transsion.wallet.infinix"

    const-string v6, "com.transsion.wallet.tecno"

    const-string v8, "com.transsion.hilauncher.upgrade"

    const-string v9, "com.transtech.geniex"

    invoke-static {v0, v5, v6, v8, v9}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "com.sh.smart.caller"

    const-string v6, "com.transsion.smartmessage"

    const-string v8, "com.transsion.tranfansfeedback"

    const-string v9, "com.infinix.xshare"

    invoke-static {v0, v5, v6, v8, v9}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "com.transsion.compass"

    const-string v6, "com.idea.questionnaire"

    const-string v8, "com.dti.millicom"

    const-string v9, "com.android.vending"

    invoke-static {v0, v5, v6, v8, v9}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "com.transsion.magicshow"

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v5, "com.debug.loggerui"

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v8, "com.transsion.tranengine"

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isAtLeastU()Z

    move-result v6

    const-string v8, "com.android.printspooler"

    if-eqz v6, :cond_0

    const-string v6, "com.android.providers.media.module"

    const-string v9, "com.google.android.providers.media.module"

    const-string v10, "com.transsion.hilauncher"

    const-string v11, "com.transsion.XOSLauncher"

    invoke-static {v0, v6, v9, v10, v11}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "com.transsion.itel.launcher"

    const-string v9, "com.transsion.XOSLauncher.upgrade"

    const-string v10, "tech.palm.find"

    const-string v11, "com.transsion.batterylab"

    invoke-static {v0, v6, v9, v10, v11}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "com.transsion.systemupdate"

    const-string v9, "com.transsion.childmode"

    invoke-static {v0, v8, v6, v9, v5}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "com.rlk.weathers"

    const-string v6, "com.transsion.dualapp"

    const-string v9, "com.transsion.applock"

    const-string v10, "com.transsion.folax"

    invoke-static {v0, v5, v6, v9, v10}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "com.transsion.ella"

    const-string v6, "com.transsion.aivana"

    const-string v9, "com.transsion.aivoiceassistant"

    const-string v10, "com.transsion.aicoreservice"

    invoke-static {v0, v5, v6, v9, v10}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "com.google.android.apps.tachyon"

    const-string v6, "com.google.android.apps.healthdata"

    const-string v9, "com.transsion.tele.settings"

    const-string v10, "com.xui.xhide"

    invoke-static {v0, v5, v6, v9, v10}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "com.transsion.livewallpaper.page"

    const-string v6, "com.transsion.keyguardtheme"

    const-string v9, "com.android.wallpaper"

    const-string v10, "com.android.wallpaperpicker"

    invoke-static {v0, v5, v6, v9, v10}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "com.transsion.aiwallpaper"

    const-string v6, "com.mediatek.schpwronoff"

    const-string v9, "cn.wps.moffice.lite.abroad.transsion"

    const-string v10, "com.transsion.overlaysuw"

    invoke-static {v0, v5, v6, v9, v10}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "com.transsion.phonemanager"

    const-string v6, "com.funbase.xradio"

    const-string v9, "com.transsion.zahooc"

    const-string v10, "com.transsion.sk"

    invoke-static {v0, v5, v6, v9, v10}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "com.transsion.thunderback"

    const-string v6, "com.transsion.screenrecorder"

    const-string v9, "com.transsion.aod"

    const-string v10, "com.transsion.screencapture"

    invoke-static {v0, v5, v6, v9, v10}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "com.transsion.manualguide"

    const-string v6, "com.goodix.gftest"

    const-string v9, "com.android.providers.calendar"

    const-string v10, "com.transsion.scanningrecharger"

    invoke-static {v0, v5, v6, v9, v10}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "com.transsion.mediapipefilters"

    const-string v6, "com.transsion.statisticalsales"

    const-string v9, "com.transsion.quicktools"

    const-string v10, "com.google.android.apps.setupwizard.searchselector"

    invoke-static {v0, v5, v6, v9, v10}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "com.google.android.partnersetup"

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v5, "com.transsion.airtransfer"

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v5, "com.scorpio.securitycom"

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    const-string v5, "com.zaz.translate"

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "com.android.keychain"

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "com.google.android.webview"

    const-string v5, "com.google.android.packageinstaller"

    const-string v6, "com.android.packageinstaller"

    const-string v7, "com.android.permissioncontroller"

    invoke-static {v3, v0, v5, v6, v7}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.google.android.permissioncontroller"

    const-string v5, "com.android.systemui"

    const-string v6, "com.android.settings"

    invoke-static {v3, v0, v5, v6, v8}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.google.android.overlay.modules.permissioncontroller"

    const-string v5, "com.facebook.appmanager"

    const-string v7, "com.facebook.services"

    const-string v8, "com.facebook.system"

    invoke-static {v3, v0, v5, v7, v8}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.transsion.resolver"

    const-string v5, "com.android.nfc"

    const-string v7, "com.android.providers.downloads"

    const-string v8, "com.android.phone"

    invoke-static {v3, v0, v5, v7, v8}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.android.managedprovisioning"

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "com.android.soundpicker"

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "com.android.providers.settings"

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isAtLeastU()Z

    move-result v0

    const-string v5, "com.transsion.camera"

    const-string v7, "com.google.android.apps.maps"

    if-eqz v0, :cond_1

    const-string v0, "com.android.providers.contacts"

    const-string v8, "com.google.android.apps.wellbeing"

    invoke-static {v3, v0, v8, v7, v5}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.android.bluetooth"

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    const-string v0, "com.google.android.gms"

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "com.google.android.gsf"

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "com.google.android.gms.persistent"

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v3, "com.facebook.katana"

    invoke-virtual {v1, v3}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v4, "com.instagram.android"

    invoke-virtual {v1, v4}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v8, "com.facebook.orca"

    invoke-virtual {v1, v8}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v9, "com.snapchat.android"

    invoke-virtual {v1, v9}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v10, "com.whatsapp"

    invoke-virtual {v1, v10}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v11, "com.tencent.mm"

    invoke-virtual {v1, v11}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v12, "jp.naver.line.android"

    invoke-virtual {v1, v12}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isTabletDevice()Z

    move-result v0

    const-string v13, "com.viber.voip"

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v1, v13}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :goto_0
    const-string v14, "com.vkontakte.android"

    invoke-virtual {v1, v14}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v15, "org.telegram.messenger"

    invoke-virtual {v1, v15}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v0, "org.telegram.messenger.web"

    invoke-virtual {v1, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    move-object/from16 v16, v7

    const-string v7, "com.imo.android.imoim"

    invoke-virtual {v1, v7}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    move-object/from16 v17, v5

    const-string v5, "com.skype.raider"

    invoke-virtual {v1, v5}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    move-object/from16 v18, v6

    const-string v6, "com.zing.zalo"

    invoke-virtual {v1, v6}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    move-object/from16 v19, v6

    const-string v6, "com.microsoft.office.outlook"

    invoke-virtual {v1, v6}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v0, "com.facebook.lite"

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v0, "com.zhiliaoapp.musically"

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v0, "com.ss.android.ugc.trill"

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v0, "com.zhiliaoapp.musically.go"

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v0, "com.whatsapp.w4b"

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v0, "com.ayoba.ayoba"

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v0, "com.twitter.android"

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v0, "in.mohalla.video"

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v0, "com.next.innovation.takatak"

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v1, "in.mohalla.video.lite"

    invoke-virtual {v2, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v0, "com.eterno.shortvideos"

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v0, "video.like"

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v0, "com.buluappsugandahryddz"

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v0, "com.instagram.lite"

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    sget-boolean v0, Lcom/transsion/dualapp/Constants;->IS_FPSTART_SUPPORT:Z

    const-string v0, ""

    const-string v2, "[^0-9]"

    const-string v20, "ro.tranos.version"

    move-object/from16 v21, v6

    invoke-static/range {v20 .. v20}, Loneid/c;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v20, v5

    const-string v5, "14.5.0"

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v22

    const/16 v23, 0x0

    if-nez v22, :cond_4

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v22

    if-eqz v22, :cond_3

    goto :goto_3

    :cond_3
    :try_start_0
    invoke-virtual {v5, v2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {v6, v2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    move/from16 v5, v23

    :goto_1
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    move/from16 v0, v23

    :goto_2
    if-gt v5, v0, :cond_4

    const/16 v23, 0x1

    :cond_4
    :goto_3
    if-eqz v23, :cond_5

    const-string v0, "TAG"

    const-string v2, "addSupportList ... "

    invoke-static {v0, v2}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/transsion/dualapp/StaticLists;->DUAL_MAYBE_SUPPORT_LIST:Ljava/util/TreeSet;

    const-string v2, "com.zenithBank.eazymoney"

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v2, "team.opay.pay"

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v2, "com.zong.customercare"

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v2, "com.UCMobile.intl"

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v2, "com.cardfeed.video_public"

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v2, "com.blockchainvault"

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v2, "com.imo.android.imoimbeta"

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v2, "com.imo.android.imoimhd"

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v2, "com.opera.browser"

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v2, "com.imo.android.imoimlite"

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v2, "com.discord"

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v2, "video.like.lite"

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    const-string v1, "org.telegram.plus"

    invoke-virtual {v0, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_5
    sget-object v0, Lcom/transsion/dualapp/StaticLists;->REQUIRE_GMS_APPS:Ljava/util/TreeSet;

    invoke-virtual {v0, v10}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v3}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v4}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v8}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v9}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v11}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v12}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isTabletDevice()Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {v0, v13}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :goto_4
    invoke-virtual {v0, v14}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v15}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v7}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    sget-object v1, Lcom/transsion/dualapp/StaticLists;->DUAL_MAYBE_SUPPORT_LIST:Ljava/util/TreeSet;

    invoke-virtual {v0, v1}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    sget-object v0, Lcom/transsion/dualapp/StaticLists;->DISABLE_ICON_PKG:Ljava/util/ArrayList;

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
