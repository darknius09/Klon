.class public final Lcom/transsion/hubsdk/core/os/TranThubUserManager;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;


# instance fields
.field public final mService:Lcom/transsion/hubsdk/os/ITranUserManager;


# direct methods
.method public static synthetic $r8$lambda$0imVebxixwIkpcFi8QEJ7IEMK3I(Lcom/transsion/hubsdk/core/os/TranThubUserManager;I)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1}, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->lambda$getProfiles$4(I)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static synthetic $r8$lambda$X33eqDzV-_3lDNTwtZ054tP-kNg(Lcom/transsion/hubsdk/core/os/TranThubUserManager;)Ljava/util/List;
    .locals 0

    invoke-direct {p0}, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->lambda$getUsers$7()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static synthetic $r8$lambda$fV50L_OhFYR5wEv1kP8YbliqKvY(Lcom/transsion/hubsdk/core/os/TranThubUserManager;I)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->lambda$getUserInfo$6(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$t-o9q624ANgzWVk3paU_vJBTxUM(Lcom/transsion/hubsdk/core/os/TranThubUserManager;Z)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1}, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->lambda$getUsers$10(Z)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static synthetic $r8$lambda$u2V1IgPR2dsADn1nKDuS0nuZLPk(Lcom/transsion/hubsdk/core/os/TranThubUserManager;Ljava/lang/String;Ljava/lang/String;II[Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->lambda$createProfileForUserEvenWhenDisallowed$0(Ljava/lang/String;Ljava/lang/String;II[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "user_manager"

    invoke-static {v0}, Lcom/transsion/hubsdk/TranServiceManager;->getServiceIBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/hubsdk/os/ITranUserManager$Stub;->asInterface(Landroid/os/IBinder;)Lcom/transsion/hubsdk/os/ITranUserManager;

    move-result-object v0

    iput-object v0, p0, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->mService:Lcom/transsion/hubsdk/os/ITranUserManager;

    return-void
.end method

.method private synthetic lambda$canAddMoreProfilesToUser$2(Ljava/lang/String;I)Ljava/lang/Boolean;
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->mService:Lcom/transsion/hubsdk/os/ITranUserManager;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lcom/transsion/hubsdk/os/ITranUserManager;->canAddMoreProfilesToUser(Ljava/lang/String;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method

.method private synthetic lambda$createProfileForUserEvenWhenDisallowed$0(Ljava/lang/String;Ljava/lang/String;II[Ljava/lang/String;)Ljava/lang/Object;
    .locals 6

    iget-object v0, p0, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->mService:Lcom/transsion/hubsdk/os/ITranUserManager;

    if-eqz v0, :cond_0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-interface/range {v0 .. v5}, Lcom/transsion/hubsdk/os/ITranUserManager;->createProfileForUserEvenWhenDisallowed(Ljava/lang/String;Ljava/lang/String;II[Ljava/lang/String;)Lcom/transsion/hubsdk/content/pm/TranUserInfo;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$getProfiles$4(I)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->mService:Lcom/transsion/hubsdk/os/ITranUserManager;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/transsion/hubsdk/os/ITranUserManager;->getProfiles(I)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$getUserInfo$6(I)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->mService:Lcom/transsion/hubsdk/os/ITranUserManager;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/transsion/hubsdk/os/ITranUserManager;->getUserInfo(I)Lcom/transsion/hubsdk/content/pm/TranUserInfo;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$getUsers$10(Z)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->mService:Lcom/transsion/hubsdk/os/ITranUserManager;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/transsion/hubsdk/os/ITranUserManager;->getUsersExt(Z)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$getUsers$7()Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->mService:Lcom/transsion/hubsdk/os/ITranUserManager;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/transsion/hubsdk/os/ITranUserManager;->getUsers()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$removeUserEvenWhenDisallowed$1(I)Ljava/lang/Boolean;
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->mService:Lcom/transsion/hubsdk/os/ITranUserManager;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/transsion/hubsdk/os/ITranUserManager;->removeUserEvenWhenDisallowed(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method

.method private synthetic lambda$setUserRestriction$8(Ljava/lang/String;ZLandroid/os/UserHandle;)V
    .locals 0

    iget-object p0, p0, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->mService:Lcom/transsion/hubsdk/os/ITranUserManager;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2, p3}, Lcom/transsion/hubsdk/os/ITranUserManager;->setUserRestriction(Ljava/lang/String;ZLandroid/os/UserHandle;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final canAddMoreProfilesToUser(I)Z
    .locals 6

    const-string v0, "android.os.usertype.profile.DUAL"

    const-string v1, "user_manager"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    :try_start_0
    invoke-direct {p0, v0, p1}, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->lambda$canAddMoreProfilesToUser$2(Ljava/lang/String;I)Ljava/lang/Boolean;

    move-result-object p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-static {v1, p0}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->recordException(Ljava/lang/String;Landroid/os/RemoteException;)V

    const/4 p0, 0x0

    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    const-wide/16 v2, 0xc8

    cmp-long p1, v4, v2

    if-ltz p1, :cond_0

    invoke-static {v4, v5, v1}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->recordTimeout(JLjava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "canAddMoreProfilesToUser result:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TranThubUserManager"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    return p0
.end method

.method public final createProfile(Ljava/lang/String;[Ljava/lang/String;)Landroid/os/UserHandle;
    .locals 1

    const-string v0, "android.os.usertype.profile.CLONE"

    :try_start_0
    iget-object p0, p0, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->mService:Lcom/transsion/hubsdk/os/ITranUserManager;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, v0, p2}, Lcom/transsion/hubsdk/os/ITranUserManager;->createProfile(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/os/UserHandle;

    move-result-object p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "createProfile fail: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TranThubUserManager"

    invoke-static {p1, p0}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final createProfileForUserEvenWhenDisallowed(Ljava/lang/String;I[Ljava/lang/String;)Lcom/transsion/hubsdk/api/os/TranUserInfo;
    .locals 1

    new-instance v0, Lcom/transsion/hubsdk/core/os/TranThubUserManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/transsion/hubsdk/core/os/TranThubUserManager$$ExternalSyntheticLambda1;-><init>(Lcom/transsion/hubsdk/core/os/TranThubUserManager;Ljava/lang/String;I[Ljava/lang/String;)V

    invoke-static {v0}, Loneid/a;->timeOutAndExceptionRun(Lcom/transsion/hubsdk/common/bp/TranTimeOutOrExceptionExecute$TimeOutAndExceptionRunnable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "createProfileForUserEvenWhenDisallowed tranUserInfo:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TranThubUserManager"

    invoke-static {p2, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance p1, Lcom/transsion/hubsdk/api/os/TranUserInfo;

    invoke-direct {p1}, Lcom/transsion/hubsdk/api/os/TranUserInfo;-><init>()V

    iget p2, p0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->id:I

    iput p2, p1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mId:I

    iget p2, p0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->flags:I

    iput p2, p1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mFlags:I

    iget-object p2, p0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->name:Ljava/lang/String;

    iput-object p2, p1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mName:Ljava/lang/String;

    iget-object p2, p0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->iconPath:Ljava/lang/String;

    iput-object p2, p1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mIconPath:Ljava/lang/String;

    iget-object p2, p0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->userType:Ljava/lang/String;

    iput-object p2, p1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mUserType:Ljava/lang/String;

    iget p2, p0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->serialNumber:I

    iput p2, p1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mSerialNumber:I

    iget-wide p2, p0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->creationTime:J

    iput-wide p2, p1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mCreationTime:J

    iget-boolean p2, p0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->partial:Z

    iput-boolean p2, p1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mPartial:Z

    iget-boolean p2, p0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->preCreated:Z

    iput-boolean p2, p1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mPreCreated:Z

    iget-object p2, p0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->lastLoggedInFingerprint:Ljava/lang/String;

    iput-object p2, p1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mLastLoggedInFingerprint:Ljava/lang/String;

    iget p2, p0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->profileBadge:I

    iput p2, p1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mProfileBadge:I

    iget p2, p0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->restrictedProfileParentId:I

    iput p2, p1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mRestrictedProfileParentId:I

    invoke-virtual {p0}, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->isDualProfile()Z

    move-result p0

    invoke-virtual {p1, p0}, Lcom/transsion/hubsdk/api/os/TranUserInfo;->setDualProfile(Z)V

    return-object p1
.end method

.method public final getProfiles(I)Ljava/util/ArrayList;
    .locals 4

    new-instance v0, Lcom/transsion/hubsdk/core/os/TranThubUserManager$$ExternalSyntheticLambda0;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1, p0}, Lcom/transsion/hubsdk/core/os/TranThubUserManager$$ExternalSyntheticLambda0;-><init>(IILjava/lang/Object;)V

    invoke-static {v0}, Loneid/a;->timeOutAndExceptionRun(Lcom/transsion/hubsdk/common/bp/TranTimeOutOrExceptionExecute$TimeOutAndExceptionRunnable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "getProfiles mTranUserInfo:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TranThubUserManager"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;

    new-instance v1, Lcom/transsion/hubsdk/api/os/TranUserInfo;

    invoke-direct {v1}, Lcom/transsion/hubsdk/api/os/TranUserInfo;-><init>()V

    iget v2, v0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->id:I

    iput v2, v1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mId:I

    iget v2, v0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->flags:I

    iput v2, v1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mFlags:I

    iget-object v2, v0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->name:Ljava/lang/String;

    iput-object v2, v1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mName:Ljava/lang/String;

    iget-object v2, v0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->iconPath:Ljava/lang/String;

    iput-object v2, v1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mIconPath:Ljava/lang/String;

    iget-object v2, v0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->userType:Ljava/lang/String;

    iput-object v2, v1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mUserType:Ljava/lang/String;

    iget v2, v0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->profileGroupId:I

    iput v2, v1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mProfileGroupId:I

    iget v2, v0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->serialNumber:I

    iput v2, v1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mSerialNumber:I

    iget-wide v2, v0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->creationTime:J

    iput-wide v2, v1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mCreationTime:J

    iget-boolean v2, v0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->partial:Z

    iput-boolean v2, v1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mPartial:Z

    iget-boolean v2, v0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->preCreated:Z

    iput-boolean v2, v1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mPreCreated:Z

    iget-object v2, v0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->lastLoggedInFingerprint:Ljava/lang/String;

    iput-object v2, v1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mLastLoggedInFingerprint:Ljava/lang/String;

    iget v2, v0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->profileBadge:I

    iput v2, v1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mProfileBadge:I

    iget v2, v0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->restrictedProfileParentId:I

    iput v2, v1, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mRestrictedProfileParentId:I

    invoke-virtual {v0}, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->isDualProfile()Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/transsion/hubsdk/api/os/TranUserInfo;->setDualProfile(Z)V

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method public final getUserInfo(I)Lcom/transsion/hubsdk/api/os/TranUserInfo;
    .locals 2

    new-instance v0, Lcom/transsion/hubsdk/core/os/TranThubUserManager$$ExternalSyntheticLambda0;

    const/4 v1, 0x2

    invoke-direct {v0, p1, v1, p0}, Lcom/transsion/hubsdk/core/os/TranThubUserManager$$ExternalSyntheticLambda0;-><init>(IILjava/lang/Object;)V

    invoke-static {v0}, Loneid/a;->timeOutAndExceptionRun(Lcom/transsion/hubsdk/common/bp/TranTimeOutOrExceptionExecute$TimeOutAndExceptionRunnable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "getUserInfo tranUserInfo:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TranThubUserManager"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance p1, Lcom/transsion/hubsdk/api/os/TranUserInfo;

    invoke-direct {p1}, Lcom/transsion/hubsdk/api/os/TranUserInfo;-><init>()V

    invoke-virtual {p0}, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/transsion/hubsdk/api/os/TranUserInfo;->setId(I)V

    invoke-virtual {p0}, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->getFlags()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/transsion/hubsdk/api/os/TranUserInfo;->setFlags(I)V

    iget-object p0, p0, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->name:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lcom/transsion/hubsdk/api/os/TranUserInfo;->setName(Ljava/lang/String;)V

    return-object p1
.end method

.method public final getUsers()Ljava/util/ArrayList;
    .locals 5

    new-instance v0, Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;

    const/16 v1, 0x8

    invoke-direct {v0, v1, p0}, Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Loneid/a;->timeOutAndExceptionRun(Lcom/transsion/hubsdk/common/bp/TranTimeOutOrExceptionExecute$TimeOutAndExceptionRunnable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getUsers mTranUserInfo:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TranThubUserManager"

    invoke-static {v1, v0}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;

    new-instance v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;

    invoke-direct {v2}, Lcom/transsion/hubsdk/api/os/TranUserInfo;-><init>()V

    iget-object v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->name:Ljava/lang/String;

    iput-object v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mName:Ljava/lang/String;

    iget-object v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->iconPath:Ljava/lang/String;

    iput-object v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mIconPath:Ljava/lang/String;

    iget v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->id:I

    iput v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mId:I

    iget v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->flags:I

    iput v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mFlags:I

    iget-object v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->userType:Ljava/lang/String;

    iput-object v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mUserType:Ljava/lang/String;

    iget v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->serialNumber:I

    iput v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mSerialNumber:I

    iget-wide v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->creationTime:J

    iput-wide v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mCreationTime:J

    iget-object v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->lastLoggedInFingerprint:Ljava/lang/String;

    iput-object v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mLastLoggedInFingerprint:Ljava/lang/String;

    iget-boolean v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->partial:Z

    iput-boolean v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mPartial:Z

    iget-boolean v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->preCreated:Z

    iput-boolean v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mPreCreated:Z

    iget-wide v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->lastLoggedInTime:J

    iget-boolean v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->convertedFromPreCreated:Z

    iget v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->profileGroupId:I

    iput v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mProfileGroupId:I

    iget v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->restrictedProfileParentId:I

    iput v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mRestrictedProfileParentId:I

    iget-boolean v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->guestToRemove:Z

    iget v1, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->profileBadge:I

    iput v1, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mProfileBadge:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public final getUsers$1()Ljava/util/ArrayList;
    .locals 5

    new-instance v0, Lcom/transsion/hubsdk/core/os/TranThubUserManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/transsion/hubsdk/core/os/TranThubUserManager$$ExternalSyntheticLambda2;-><init>(Lcom/transsion/hubsdk/core/os/TranThubUserManager;)V

    invoke-static {v0}, Loneid/a;->timeOutAndExceptionRun(Lcom/transsion/hubsdk/common/bp/TranTimeOutOrExceptionExecute$TimeOutAndExceptionRunnable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    const-string v0, "TranThubUserManager"

    const-string v1, "getUsers"

    invoke-static {v0, v1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;

    new-instance v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;

    invoke-direct {v2}, Lcom/transsion/hubsdk/api/os/TranUserInfo;-><init>()V

    iget-object v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->name:Ljava/lang/String;

    iput-object v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mName:Ljava/lang/String;

    iget-object v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->iconPath:Ljava/lang/String;

    iput-object v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mIconPath:Ljava/lang/String;

    iget v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->id:I

    iput v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mId:I

    iget v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->flags:I

    iput v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mFlags:I

    iget-object v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->userType:Ljava/lang/String;

    iput-object v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mUserType:Ljava/lang/String;

    iget v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->serialNumber:I

    iput v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mSerialNumber:I

    iget-wide v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->creationTime:J

    iput-wide v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mCreationTime:J

    iget-object v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->lastLoggedInFingerprint:Ljava/lang/String;

    iput-object v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mLastLoggedInFingerprint:Ljava/lang/String;

    iget-boolean v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->partial:Z

    iput-boolean v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mPartial:Z

    iget-boolean v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->preCreated:Z

    iput-boolean v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mPreCreated:Z

    iget-wide v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->lastLoggedInTime:J

    iget-boolean v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->convertedFromPreCreated:Z

    iget v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->profileGroupId:I

    iput v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mProfileGroupId:I

    iget v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->restrictedProfileParentId:I

    iput v3, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mRestrictedProfileParentId:I

    iget-boolean v3, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->guestToRemove:Z

    iget v1, v1, Lcom/transsion/hubsdk/content/pm/TranUserInfo;->profileBadge:I

    iput v1, v2, Lcom/transsion/hubsdk/api/os/TranUserInfo;->mProfileBadge:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public final removeUserEvenWhenDisallowed(I)Z
    .locals 5

    const-string v0, "user_manager"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    :try_start_0
    invoke-direct {p0, p1}, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->lambda$removeUserEvenWhenDisallowed$1(I)Ljava/lang/Boolean;

    move-result-object p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-static {v0, p0}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->recordException(Ljava/lang/String;Landroid/os/RemoteException;)V

    const/4 p0, 0x0

    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    const-wide/16 v1, 0xc8

    cmp-long p1, v3, v1

    if-ltz p1, :cond_0

    invoke-static {v3, v4, v0}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->recordTimeout(JLjava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "removeUserEvenWhenDisallowed result:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TranThubUserManager"

    invoke-static {v0, p1}, Lcom/transsion/hubsdk/common/util/TranSdkLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    return p0
.end method

.method public final setUserRestriction(Ljava/lang/String;ZLandroid/os/UserHandle;)V
    .locals 3

    const-string v0, "user_manager"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    :try_start_0
    invoke-direct {p0, p1, p2, p3}, Lcom/transsion/hubsdk/core/os/TranThubUserManager;->lambda$setUserRestriction$8(Ljava/lang/String;ZLandroid/os/UserHandle;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-static {v0, p0}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->recordException(Ljava/lang/String;Landroid/os/RemoteException;)V

    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sub-long/2addr p0, v1

    const-wide/16 p2, 0xc8

    cmp-long p2, p0, p2

    if-ltz p2, :cond_0

    invoke-static {p0, p1, v0}, Lcom/transsion/hubsdk/common/bp/TranThubBpManager;->recordTimeout(JLjava/lang/String;)V

    :cond_0
    return-void
.end method
