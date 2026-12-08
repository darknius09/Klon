.class public final Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field public final mAppName:Ljava/lang/CharSequence;

.field public final mAppState:I

.field public final mPackageName:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;->mAppName:Ljava/lang/CharSequence;

    iput-object p2, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;->mPackageName:Ljava/lang/CharSequence;

    iput p3, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;->mAppState:I

    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;->mAppName:Ljava/lang/CharSequence;

    check-cast p0, Ljava/lang/String;

    iget-object p1, p1, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;->mAppName:Ljava/lang/CharSequence;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/transsion/dualapp/ui/main/SettingsFragmentViewModel$InstalledApp;->mPackageName:Ljava/lang/CharSequence;

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
