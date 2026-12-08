.class public final synthetic Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/dualapp/utils/ResolveInstallUtils$InstalledCallBack;


# virtual methods
.method public final onSuccess(Ljava/util/Set;)V
    .locals 1

    sget-object p0, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mResolveInstallUtils:Lcom/transsion/dualapp/utils/ResolveInstallUtils;

    iget-object p0, p0, Lcom/transsion/dualapp/utils/ResolveInstallUtils;->mutableLiveDataMap:Ljava/util/HashMap;

    const-string v0, "MAYBE_SUPPORT"

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    return-void
.end method
