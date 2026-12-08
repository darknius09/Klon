.class public final synthetic Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p2, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 15

    iget v0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->$r8$classId:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    invoke-static {p0}, Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;->$r8$lambda$xaie15YSvBhXJTJ6xsYnIBrVjkk(Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;)V

    return-void

    :pswitch_1
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mInputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mIsEditing:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/transsion/widgetslib/widget/timepicker/wheel/WheelView;->mInputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0, p0, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_0
    return-void

    :pswitch_2
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/settings/SameHorizontalTitleSummaryLayout;

    sget v0, Lcom/transsion/settings/SameHorizontalTitleSummaryLayout;->$r8$clinit:I

    invoke-virtual {p0}, Lcom/transsion/settings/SameHorizontalTitleSummaryLayout;->adjustTitleAndSummaryWidth()V

    return-void

    :pswitch_3
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/athena/enatha/athena;

    :try_start_0
    new-instance v4, Landroid/content/IntentFilter;

    invoke-direct {v4}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v4, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.location.PROVIDERS_CHANGED"

    invoke-virtual {v4, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    sget-object v2, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    new-instance v3, Lcom/transsion/ga/anehat;

    invoke-direct {v3, v1}, Lcom/transsion/ga/anehat;-><init>(I)V

    const/4 v5, 0x0

    iget-object p0, p0, Lcom/transsion/athena/enatha/athena;->b:Ljava/lang/Object;

    move-object v6, p0

    check-cast v6, Landroid/os/Handler;

    const/4 v7, 0x4

    invoke-virtual/range {v2 .. v7}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/athena/taaneh/aethna;->b(Ljava/lang/String;)V

    :goto_0
    return-void

    :pswitch_4
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/dynamicanimation/AnimationHandler;

    iget-object p0, p0, Lcom/transsion/dynamicanimation/AnimationHandler;->mCallbackDispatcher:Lcom/transsion/dynamicanimation/AnimationHandler$AnimationCallbackDispatcher;

    invoke-virtual {p0}, Lcom/transsion/dynamicanimation/AnimationHandler$AnimationCallbackDispatcher;->dispatchAnimationFrame()V

    return-void

    :pswitch_5
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;

    iget-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v1, :cond_1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v1, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p0, p0, Lcom/transsion/dualapp/ui/moredualapp/MoreDualAppFragment;->mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_1
    return-void

    :pswitch_6
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSLiquidToolBar:Lcom/transsion/widgetsliquid/view/OSLiquidToolBar;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v1, :cond_2

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragment;->mOSMaskFrameLayout:Lcom/transsion/widgetsliquid/effect/OSMaskFrameLayout;

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_2
    return-void

    :pswitch_7
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;

    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/dualapp/utils/Athena;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/Athena;

    move-result-object p0

    invoke-virtual {p0}, Lcom/transsion/dualapp/utils/Athena;->trackDualAppToggle()V

    return-void

    :pswitch_8
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;

    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog$DeletePackageTask;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/transsion/dualapp/utils/Athena;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/Athena;

    move-result-object p0

    invoke-virtual {p0}, Lcom/transsion/dualapp/utils/Athena;->trackDualAppToggle()V

    return-void

    :pswitch_9
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;

    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mDialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setCancelable(Z)V

    iget-object v0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mDialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    iget-object p0, p0, Lcom/transsion/dualapp/ui/dialog/fulldialog/FullDialog;->mDialog:Lcom/transsion/widgetslib/dialog/PromptDialog;

    invoke-static {p0, v2, v2}, Lcom/transsion/widgetslib/util/Utils;->overrideDialogDecorViewTouchEvent(Lcom/transsion/widgetslib/dialog/PromptDialog;ZZ)V

    :cond_3
    return-void

    :pswitch_a
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/dualapp/DualAppApplication$1;

    iget-object p0, p0, Lcom/transsion/dualapp/DualAppApplication$1;->this$0:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;

    iget-object p0, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;->mFingerprintStartState:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerprintStartState;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    const/4 v1, 0x5

    invoke-direct {v0, v1, p0}, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Landroid/os/AsyncTask;->execute(Ljava/lang/Runnable;)V

    return-void

    :pswitch_b
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerprintStartState;

    sget v0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerprintStartState;->$r8$clinit:I

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/lifecycle/LiveData;->postValue(Ljava/lang/Object;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.category.LAUNCHER"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v3, p0, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerprintStartState;->this$0:Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;

    iget-object v4, v3, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;->mPackageManager:Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;

    const/16 v5, 0x3e7

    invoke-virtual {v4, v1, v5, v2}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;->queryIntentActivitiesAsUser(IILandroid/content/Intent;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    move v6, v1

    :goto_1
    if-ge v6, v4, :cond_9

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/pm/ResolveInfo;

    iget-object v7, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const-string v8, "com.android.settings"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    goto :goto_3

    :cond_4
    :try_start_1
    iget-object v8, v3, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel;->mPackageManager:Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v7, :cond_8

    sget-object v9, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33161:Ljava/lang/String;

    invoke-virtual {v8, v9}, Lcom/transsion/hubsdk/api/content/pm/TranPackageManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;

    move-result-object v8

    invoke-interface {v8, v7}, Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;->getApplicationInfoAsUser(Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;

    move-result-object v7
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-nez v7, :cond_5

    goto :goto_3

    :cond_5
    new-instance v8, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;

    invoke-direct {v8}, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;-><init>()V

    iput-object v7, v8, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;->mInfo:Landroid/content/pm/ApplicationInfo;

    new-instance v9, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;

    invoke-direct {v9}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;-><init>()V

    invoke-virtual {v9}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;->getEnrolledFingerprints()Ljava/util/List;

    move-result-object v10

    move v11, v1

    :goto_2
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v12

    if-ge v11, v12, :cond_7

    invoke-interface {v10, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;

    iget v12, v12, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;->mBiometricId:I

    sget-object v13, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33161:Ljava/lang/String;

    invoke-virtual {v9, v13}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;

    move-result-object v14

    invoke-interface {v14, v12}, Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;->getAppPackagename(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v13}, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;

    move-result-object v13

    invoke-interface {v13, v12}, Lcom/transsion/hubsdk/interfaces/hardware/fingerprint/ITranFingerprintManagerAdapter;->getAppUserId(I)I

    move-result v12

    if-ne v12, v5, :cond_6

    iget-object v12, v7, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    iget-object v12, v8, Lcom/transsion/dualapp/fingerprint/FingerprintStartActivityViewModel$FingerStartApp;->mFingerprints:Ljava/util/ArrayList;

    invoke-interface {v10, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/transsion/hubsdk/api/hardware/fingerprint/TranFingerprintInfo;

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_7
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_8
    :try_start_2
    new-instance v7, Ljava/lang/IllegalArgumentException;

    const-string v8, "package name should not be null"

    invoke-direct {v7, v8}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v7
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-exception v7

    invoke-virtual {v7}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_1

    :cond_9
    new-instance v1, Lcom/airbnb/lottie/PerformanceTracker$1;

    const/4 v2, 0x3

    invoke-direct {v1, v2, v3}, Lcom/airbnb/lottie/PerformanceTracker$1;-><init>(ILjava/lang/Object;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {p0, v0}, Landroidx/lifecycle/LiveData;->postValue(Ljava/lang/Object;)V

    return-void

    :pswitch_c
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Lcom/transsion/athena/hatnea/atenha;

    iget-object p0, p0, Lcom/transsion/athena/hatnea/atenha;->d:Lcom/transsion/athena/anateh/aethna;

    if-eqz p0, :cond_a

    invoke-virtual {p0, v1, v1}, Lcom/transsion/athena/anateh/aethna;->a(IZ)V

    :cond_a
    return-void

    :pswitch_d
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Ljava/io/InputStream;

    sget-object v0, Lcom/airbnb/lottie/LottieCompositionFactory;->taskCache:Ljava/util/HashMap;

    invoke-static {p0}, Lcom/airbnb/lottie/utils/Utils;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :pswitch_e
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Landroidx/activity/OnBackPressedDispatcher;

    invoke-virtual {p0}, Landroidx/activity/OnBackPressedDispatcher;->onBackPressed()V

    return-void

    :pswitch_f
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Landroidx/activity/ComponentActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->invalidateOptionsMenu()V

    return-void

    :pswitch_10
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Lcom/airbnb/lottie/LottieTask;

    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieTask;->notifyListenersInternal()V

    return-void

    :goto_4
    iget-object p0, p0, Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;

    iget-object p0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoOfor:Loneid/h;

    iget-object v0, p0, Loneid/h;->a:Ljava/lang/Object;

    check-cast v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iput-wide v3, v0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoOtry:J

    iget-object p0, p0, Loneid/h;->a:Ljava/lang/Object;

    check-cast p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;

    iget-wide v3, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoOtry:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    move v0, v1

    :goto_5
    iget-object v7, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoOif:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v0, v8, :cond_11

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo$z1OoOfor;

    if-nez v7, :cond_b

    goto/16 :goto_9

    :cond_b
    iget-object v8, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoOdo:Landroid/util/ArrayMap;

    invoke-virtual {v8, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    if-nez v9, :cond_c

    goto :goto_6

    :cond_c
    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    cmp-long v9, v9, v5

    if-gez v9, :cond_d

    invoke-virtual {v8, v7}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_6
    move v8, v2

    goto :goto_7

    :cond_d
    move v8, v1

    :goto_7
    if-eqz v8, :cond_10

    check-cast v7, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;

    iget-wide v8, v7, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mLastFrameTime:J

    const-wide/16 v10, 0x0

    cmp-long v10, v8, v10

    const v11, -0x800001

    const v12, 0x7f7fffff    # Float.MAX_VALUE

    if-nez v10, :cond_f

    iput-wide v3, v7, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mLastFrameTime:J

    iget v8, v7, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mValue:F

    const/4 v9, 0x0

    cmpl-float v9, v8, v9

    if-nez v9, :cond_e

    sget v8, Lcom/transsion/effectengine/bounceeffect/BounceEdgeEffect;->mCurrentRefreshRate:F

    const/high16 v9, 0x447a0000    # 1000.0f

    div-float/2addr v9, v8

    float-to-long v8, v9

    invoke-virtual {v7, v8, v9}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->updateValueAndVelocity(J)Z

    move-result v8

    iget v9, v7, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mValue:F

    invoke-static {v9, v12}, Ljava/lang/Math;->min(FF)F

    move-result v9

    iput v9, v7, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mValue:F

    invoke-static {v9, v11}, Ljava/lang/Math;->max(FF)F

    move-result v9

    iput v9, v7, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mValue:F

    invoke-virtual {v7, v9}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->setPropertyValue(F)V

    if-eqz v8, :cond_10

    goto :goto_8

    :cond_e
    invoke-virtual {v7, v8}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->setPropertyValue(F)V

    goto :goto_9

    :cond_f
    sub-long v8, v3, v8

    iput-wide v3, v7, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mLastFrameTime:J

    invoke-virtual {v7, v8, v9}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->updateValueAndVelocity(J)Z

    move-result v8

    iget v9, v7, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mValue:F

    invoke-static {v9, v12}, Ljava/lang/Math;->min(FF)F

    move-result v9

    iput v9, v7, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mValue:F

    invoke-static {v9, v11}, Ljava/lang/Math;->max(FF)F

    move-result v9

    iput v9, v7, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->mValue:F

    invoke-virtual {v7, v9}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->setPropertyValue(F)V

    if-eqz v8, :cond_10

    :goto_8
    invoke-virtual {v7, v1}, Lcom/transsion/effectengine/bounceeffect/dynamicanimation/SpringAnimation;->endAnimationInternal(Z)V

    :cond_10
    :goto_9
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_5

    :cond_11
    iget-boolean v0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoObyte:Z

    if-eqz v0, :cond_14

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v2

    :goto_a
    if-ltz v0, :cond_13

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_12

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_12
    add-int/lit8 v0, v0, -0x1

    goto :goto_a

    :cond_13
    iput-boolean v1, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoObyte:Z

    :cond_14
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_15

    iget-object v0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoOint:Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;

    iget-object p0, p0, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo;->z1OoOnew:Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo$z1OoOtry;

    invoke-interface {p0, v0}, Lz1OoOdo/z1OoOdo/z1OoOdo/z1OoOdo/z1OoOcase/z1OoOdo$z1OoOtry;->z1OoOdo(Lcom/airbnb/lottie/LottieTask$$ExternalSyntheticLambda0;)V

    :cond_15
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
