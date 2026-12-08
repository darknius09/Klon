.class public interface abstract Lcom/transsion/hubsdk/interfaces/content/pm/ITranPackageManagerAdapter;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract deletePackageAsUser(Ljava/lang/String;Lcom/airbnb/lottie/L$$ExternalSyntheticLambda0;I)V
.end method

.method public abstract getApplicationInfoAsUser(Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;
.end method

.method public abstract getInstalledApplicationsAsUser(I)Ljava/util/List;
.end method

.method public abstract getInstalledPackagesAsUser(I)Ljava/util/List;
.end method

.method public abstract installExistingPackageAsUser(Ljava/lang/String;I)I
.end method

.method public abstract queryIntentActivitiesAsUser(IILandroid/content/Intent;)Ljava/util/List;
.end method

.method public abstract setComponentEnabledSetting(Landroid/content/ComponentName;II)V
.end method
