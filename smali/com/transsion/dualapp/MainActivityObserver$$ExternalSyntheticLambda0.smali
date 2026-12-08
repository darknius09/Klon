.class public final synthetic Lcom/transsion/dualapp/MainActivityObserver$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, Lcom/transsion/dualapp/MainActivityObserver$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/transsion/dualapp/MainActivityObserver$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    iput-object p3, p0, Lcom/transsion/dualapp/MainActivityObserver$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 16

    move-object/from16 v0, p0

    iget v1, v0, Lcom/transsion/dualapp/MainActivityObserver$$ExternalSyntheticLambda0;->$r8$classId:I

    const/16 v2, 0x3e7

    iget-object v3, v0, Lcom/transsion/dualapp/MainActivityObserver$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    iget-object v0, v0, Lcom/transsion/dualapp/MainActivityObserver$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    const/4 v4, 0x1

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_c

    :pswitch_0
    check-cast v0, Lcom/transsion/widgetslib/widget/OSPopupWindow;

    check-cast v3, Landroid/view/View;

    sget v1, Lcom/transsion/widgetslib/widget/OSPopupWindow;->$r8$clinit:I

    const-string v1, "this$0"

    invoke-static {v0, v1}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$content"

    invoke-static {v3, v1}, Loneid/c;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v2

    iget-boolean v5, v0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->isRight:Z

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    if-nez v5, :cond_0

    move v1, v6

    goto :goto_0

    :cond_0
    int-to-float v1, v1

    div-float/2addr v1, v7

    :goto_0
    invoke-virtual {v3, v1}, Landroid/view/View;->setPivotX(F)V

    iget-boolean v1, v0, Lcom/transsion/widgetslib/widget/OSPopupWindow;->isUp:Z

    if-eqz v1, :cond_1

    int-to-float v1, v2

    div-float/2addr v1, v7

    goto :goto_1

    :cond_1
    move v1, v6

    :goto_1
    invoke-virtual {v3, v1}, Landroid/view/View;->setPivotY(F)V

    new-instance v1, Lcom/transsion/dynamicanimation/SpringAnimation;

    sget-object v2, Lcom/transsion/dynamicanimation/SpringAnimation;->SCALE_X:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    invoke-direct {v1, v3, v2}, Lcom/transsion/dynamicanimation/SpringAnimation;-><init>(Landroid/view/View;Lcom/transsion/dynamicanimation/DynamicAnimation$1;)V

    new-instance v2, Lcom/transsion/dynamicanimation/SpringForce;

    invoke-direct {v2}, Lcom/transsion/dynamicanimation/SpringForce;-><init>()V

    const/high16 v5, 0x43480000    # 200.0f

    invoke-virtual {v2, v5}, Lcom/transsion/dynamicanimation/SpringForce;->setStiffness(F)V

    const/high16 v5, 0x3f400000    # 0.75f

    invoke-virtual {v2, v5}, Lcom/transsion/dynamicanimation/SpringForce;->setDampingRatio(F)V

    float-to-double v7, v7

    iput-wide v7, v2, Lcom/transsion/dynamicanimation/SpringForce;->mFinalPosition:D

    iput-object v2, v1, Lcom/transsion/dynamicanimation/SpringAnimation;->mSpring:Lcom/transsion/dynamicanimation/SpringForce;

    iput v6, v1, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    iput-boolean v4, v1, Lcom/transsion/dynamicanimation/SpringAnimation;->mStartValueIsSet:Z

    invoke-virtual {v1}, Lcom/transsion/dynamicanimation/SpringAnimation;->setMinimumVisibleChange()V

    invoke-virtual {v1}, Lcom/transsion/dynamicanimation/SpringAnimation;->start()V

    new-instance v1, Lcom/transsion/dynamicanimation/SpringAnimation;

    sget-object v2, Lcom/transsion/dynamicanimation/SpringAnimation;->SCALE_Y:Lcom/transsion/dynamicanimation/DynamicAnimation$1;

    invoke-direct {v1, v3, v2}, Lcom/transsion/dynamicanimation/SpringAnimation;-><init>(Landroid/view/View;Lcom/transsion/dynamicanimation/DynamicAnimation$1;)V

    new-instance v2, Lcom/transsion/dynamicanimation/SpringForce;

    invoke-direct {v2}, Lcom/transsion/dynamicanimation/SpringForce;-><init>()V

    const/high16 v9, 0x43960000    # 300.0f

    invoke-virtual {v2, v9}, Lcom/transsion/dynamicanimation/SpringForce;->setStiffness(F)V

    invoke-virtual {v2, v5}, Lcom/transsion/dynamicanimation/SpringForce;->setDampingRatio(F)V

    iput-wide v7, v2, Lcom/transsion/dynamicanimation/SpringForce;->mFinalPosition:D

    iput-object v2, v1, Lcom/transsion/dynamicanimation/SpringAnimation;->mSpring:Lcom/transsion/dynamicanimation/SpringForce;

    iput v6, v1, Lcom/transsion/dynamicanimation/SpringAnimation;->mValue:F

    iput-boolean v4, v1, Lcom/transsion/dynamicanimation/SpringAnimation;->mStartValueIsSet:Z

    invoke-virtual {v1}, Lcom/transsion/dynamicanimation/SpringAnimation;->setMinimumVisibleChange()V

    invoke-virtual {v1}, Lcom/transsion/dynamicanimation/SpringAnimation;->start()V

    invoke-virtual {v3, v6}, Landroid/view/View;->setAlpha(F)V

    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_0

    invoke-static {v3, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    const-wide/16 v2, 0x64

    invoke-virtual {v1, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    new-instance v2, Lcom/transsion/widgetslib/widget/OSPopupWindow$dismiss$1;

    invoke-direct {v2, v0, v4}, Lcom/transsion/widgetslib/widget/OSPopupWindow$dismiss$1;-><init>(Lcom/transsion/widgetslib/widget/OSPopupWindow;I)V

    invoke-virtual {v1, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v1}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :pswitch_1
    check-cast v0, Landroidx/recyclerview/widget/ChildHelper$Bucket;

    check-cast v3, Ljava/lang/Runnable;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J

    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    return-void

    :pswitch_2
    move-object v1, v0

    check-cast v1, Lcom/transsion/dualapp/service/CloudEventService;

    check-cast v3, Ljava/lang/String;

    sget-boolean v0, Lcom/transsion/dualapp/service/CloudEventService;->sCloudRefresh:Z

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "deleteNotSup: value = "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " ,start..."

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "CloudEventService"

    invoke-static {v5, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->alreadyHasDualProfile()I

    move-result v6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "onEvent profileId: "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-ne v6, v2, :cond_2

    invoke-static {v1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getDualNotSupportedListBlocking()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-wide/16 v7, 0x7d0

    :try_start_0
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    move-object v2, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "deleteNotSupApp  InterruptedException\uff1a"

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Loneid/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    invoke-static {v3, v6}, Lcom/transsion/dualapp/utils/Utils;->deletePackageAsUser(Ljava/lang/CharSequence;I)Z

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ,end..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_3
    check-cast v0, Loneid/a;

    check-cast v3, Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Loneid/a;->onFontRetrieved(Landroid/graphics/Typeface;)V

    return-void

    :pswitch_4
    check-cast v0, Lcom/transsion/dualapp/MainActivityObserver;

    check-cast v3, Landroidx/lifecycle/LifecycleOwner;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v3, Lcom/transsion/dualapp/MainActivity;

    const-string v1, "provisioning"

    invoke-static {v3, v1}, Loneid/a;->getBoolean(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x0

    const-string v7, "mistake_manager"

    const-string v8, "profile_user_id"

    const-string v9, "MainActivityObserver"

    const/4 v10, -0x1

    if-eqz v5, :cond_4

    const-class v2, Lcom/transsion/dualapp/service/ProvisioningService;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/transsion/dualapp/utils/Utils;->isServiceWorked(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v1, "It is creating Profile, do nothing"

    invoke-static {v9, v1}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_a

    :cond_3
    const-string v2, "creating profile stop by exception"

    invoke-static {v9, v2}, Loneid/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->alreadyHasDualProfile()I

    move-result v2

    iget-object v5, v0, Lcom/transsion/dualapp/MainActivityObserver;->mUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

    invoke-virtual {v5, v2}, Lcom/transsion/hubsdk/api/os/TranUserManager;->removeUserEvenWhenDisallowed(I)Z

    invoke-static {v10, v3, v8}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    invoke-static {v10, v3, v7}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->getSupportApps()Ljava/util/Set;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/transsion/dualapp/MainActivityObserver;->resetDualStatus(Lcom/transsion/dualapp/MainActivity;Ljava/util/Set;)V

    invoke-static {v3, v1, v6}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    goto/16 :goto_a

    :cond_4
    invoke-static {v3}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5, v8, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "onResume begin profileUserId: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v11}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->isAtLeastU()Z

    move-result v11

    if-eqz v11, :cond_5

    iget-object v11, v0, Lcom/transsion/dualapp/MainActivityObserver;->mUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v12, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33171:Ljava/lang/String;

    invoke-virtual {v11, v12}, Lcom/transsion/hubsdk/api/os/TranUserManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;

    move-result-object v11

    invoke-interface {v11}, Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;->getUsers()Ljava/util/ArrayList;

    move-result-object v11

    goto :goto_3

    :cond_5
    iget-object v11, v0, Lcom/transsion/dualapp/MainActivityObserver;->mUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v12, Lcom/transsion/hubsdk/common/version/TranVersion$Core;->VERSION_33211:Ljava/lang/String;

    invoke-virtual {v11, v12}, Lcom/transsion/hubsdk/api/os/TranUserManager;->getService(Ljava/lang/String;)Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;

    move-result-object v11

    invoke-interface {v11}, Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;->getUsers$1()Ljava/util/ArrayList;

    move-result-object v11

    :goto_3
    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->getSupportApps()Ljava/util/Set;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "supportApps: "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v9, v13}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    move v13, v6

    :goto_4
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v14

    if-ge v13, v14, :cond_d

    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/transsion/hubsdk/api/os/TranUserInfo;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v15, v14, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mId:I

    if-ne v15, v2, :cond_6

    move v2, v4

    goto :goto_5

    :cond_6
    move v2, v6

    :goto_5
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "userId: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " isDualProfile: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v2, :cond_c

    if-eq v15, v5, :cond_7

    invoke-static {v15, v3, v8}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    :cond_7
    iget v2, v14, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mFlags:I

    const/16 v4, 0x40

    and-int/2addr v2, v4

    if-eq v2, v4, :cond_8

    const/4 v2, 0x1

    goto :goto_6

    :cond_8
    const/4 v2, 0x0

    :goto_6
    if-eqz v2, :cond_a

    move-object v1, v12

    check-cast v1, Ljava/util/TreeSet;

    invoke-virtual {v1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v4, "dual_app"

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v15, v2}, Lcom/transsion/dualapp/utils/Utils;->isAppInstalled(ILjava/lang/String;)Z

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2, v5}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_7

    :cond_9
    sget-object v1, Lcom/transsion/dualapp/utils/Utils;->sSupportAppsCache:Ljava/util/TreeSet;

    invoke-static {v3}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/CloudConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/transsion/dualapp/utils/CloudConfigManager;->getDualMaybeSupportListBlocking()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v15, v2}, Lcom/transsion/dualapp/utils/Utils;->isAppInstalled(ILjava/lang/String;)Z

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2, v5}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_8

    :cond_a
    invoke-static {}, Lcom/transsion/dualapp/utils/Utils;->alreadyHasDualProfile()I

    move-result v2

    iget-object v4, v0, Lcom/transsion/dualapp/MainActivityObserver;->mUserManager:Lcom/transsion/hubsdk/api/os/TranUserManager;

    invoke-virtual {v4, v2}, Lcom/transsion/hubsdk/api/os/TranUserManager;->removeUserEvenWhenDisallowed(I)Z

    invoke-static {v10, v3, v8}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    invoke-static {v10, v3, v7}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    invoke-static {v3, v12}, Lcom/transsion/dualapp/MainActivityObserver;->resetDualStatus(Lcom/transsion/dualapp/MainActivity;Ljava/util/Set;)V

    const/4 v2, 0x0

    invoke-static {v3, v1, v2}, Loneid/a;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_b
    const/4 v2, 0x1

    goto :goto_9

    :cond_c
    add-int/lit8 v13, v13, 0x1

    const/16 v2, 0x3e7

    const/4 v4, 0x1

    const/4 v6, 0x0

    goto/16 :goto_4

    :cond_d
    const/4 v2, 0x0

    :goto_9
    if-eqz v2, :cond_e

    goto :goto_a

    :cond_e
    invoke-static {v10, v3, v8}, Loneid/a;->putInt(ILandroid/content/Context;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onResume end profileUserId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2, v8, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Loneid/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v3, v12}, Lcom/transsion/dualapp/MainActivityObserver;->resetDualStatus(Lcom/transsion/dualapp/MainActivity;Ljava/util/Set;)V

    :goto_a
    iget-boolean v1, v0, Lcom/transsion/dualapp/MainActivityObserver;->mInited:Z

    if-nez v1, :cond_f

    iget-object v1, v0, Lcom/transsion/dualapp/MainActivityObserver;->mMainActivity:Lcom/transsion/dualapp/MainActivity;

    iget-object v1, v1, Lcom/transsion/dualapp/MainActivity;->mViewModel:Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel;

    iget-object v2, v1, Landroidx/lifecycle/AndroidViewModel;->mApplication:Landroid/app/Application;

    invoke-static {v2}, Loneid/a;->get(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    :cond_f
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/transsion/dualapp/MainActivityObserver;->mInited:Z

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/dualapp/utils/Athena;->getInstance(Landroid/content/Context;)Lcom/transsion/dualapp/utils/Athena;

    move-result-object v0

    iget-boolean v0, v0, Lcom/transsion/dualapp/utils/Athena;->mIsUserExperienceOn:Z

    if-nez v0, :cond_10

    goto :goto_b

    :cond_10
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "os_v"

    invoke-static {}, Lcom/transsion/dualapp/utils/Athena;->getOsVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/transsion/athena/data/TrackData;

    invoke-direct {v1}, Lcom/transsion/athena/data/TrackData;-><init>()V

    const-string v2, "eparam"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v0}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;ILandroid/os/Bundle;)V

    const-wide v2, 0xc75d12b902L

    invoke-static {v2, v3}, Lcom/transsion/ga/AthenaAnalytics;->getInstance(J)Lcom/transsion/ga/AthenaAnalytics;

    move-result-object v0

    const-string v4, "app_db_open"

    invoke-virtual {v0, v4, v1, v2, v3}, Lcom/transsion/ga/AthenaAnalytics;->track(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V

    :goto_b
    return-void

    :goto_c
    check-cast v0, Landroidx/recyclerview/widget/ChildHelper$Bucket;

    check-cast v3, Ljava/lang/Runnable;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J

    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
