.class public interface abstract Lcom/transsion/hubsdk/interfaces/os/ITranUserManagerAdapter;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract canAddMoreProfilesToUser(I)Z
.end method

.method public abstract createProfile(Ljava/lang/String;[Ljava/lang/String;)Landroid/os/UserHandle;
.end method

.method public abstract createProfileForUserEvenWhenDisallowed(Ljava/lang/String;I[Ljava/lang/String;)Lcom/transsion/hubsdk/api/os/TranUserInfo;
.end method

.method public abstract getProfiles(I)Ljava/util/ArrayList;
.end method

.method public abstract getUserInfo(I)Lcom/transsion/hubsdk/api/os/TranUserInfo;
.end method

.method public abstract getUsers()Ljava/util/ArrayList;
.end method

.method public abstract getUsers$1()Ljava/util/ArrayList;
.end method

.method public abstract removeUserEvenWhenDisallowed(I)Z
.end method

.method public abstract setUserRestriction(Ljava/lang/String;ZLandroid/os/UserHandle;)V
.end method
