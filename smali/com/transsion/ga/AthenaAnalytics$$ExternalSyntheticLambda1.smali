.class public final synthetic Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/transsion/athena/data/anateh/enatha;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;->$r8$classId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .locals 6

    iget p0, p0, Lcom/transsion/ga/AthenaAnalytics$$ExternalSyntheticLambda1;->$r8$classId:I

    const-string v0, "v"

    const/4 v1, 0x0

    packed-switch p0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p1, Ljava/lang/String;

    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p0, v0, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/transsion/ga/anateh;

    const-string v1, "cleanupEvents_off"

    invoke-direct {v0, v1, p0}, Lcom/transsion/ga/anateh;-><init>(Ljava/lang/String;Landroid/os/Bundle;)V

    sget-object p0, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    invoke-virtual {p0, v0}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "handleTidChange cleanupList : %s"

    invoke-static {p1, p0}, Lcom/transsion/athena/taaneh/aethna;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :pswitch_1
    check-cast p1, Ljava/lang/String;

    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p0, v0, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/transsion/ga/anateh;

    const-string v0, "cleanupEvents_oom"

    invoke-direct {p1, v0, p0}, Lcom/transsion/ga/anateh;-><init>(Ljava/lang/String;Landroid/os/Bundle;)V

    sget-object p0, Lcom/transsion/ga/enatha;->a:Lcom/transsion/ga/enatha;

    invoke-virtual {p0, p1}, Lcom/transsion/ga/enatha;->a(Lcom/transsion/ga/anateh;)V

    return-void

    :pswitch_2
    check-cast p1, Landroid/util/SparseArray;

    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    :goto_0
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/athena/config/data/model/athena;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/transsion/athena/aethna/athena;->c()Lcom/transsion/athena/aethna/athena;

    move-result-object p1

    iget-object p1, p1, Lcom/transsion/athena/aethna/athena;->c:Lcom/transsion/athena/aethna/anehat/athena;

    iget-object p1, p1, Lcom/transsion/athena/aethna/anehat/athena;->c:Ljava/lang/Object;

    check-cast p1, Lathena/athena/athena/athena/athena;

    iget-object v0, p1, Lathena/athena/athena/athena/athena;->c:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object p1, p1, Lathena/athena/athena/athena/athena;->c:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-interface {p1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void

    :goto_1
    check-cast p1, Landroid/util/SparseArray;

    move p0, v1

    :goto_2
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge p0, v0, :cond_2

    invoke-virtual {p1, p0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/transsion/athena/data/enatha;

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    iget v3, v0, Lcom/transsion/athena/data/enatha;->a:I

    const-string v4, "appid"

    invoke-virtual {v2, v4, v3}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget-object v3, v0, Lcom/transsion/athena/data/enatha;->b:Ljava/lang/String;

    const-string v4, "date"

    invoke-virtual {v2, v4, v3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget v3, v0, Lcom/transsion/athena/data/enatha;->c:I

    const-string v4, "count"

    invoke-virtual {v2, v4, v3}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget v0, v0, Lcom/transsion/athena/data/enatha;->d:I

    const-string v3, "packet"

    invoke-virtual {v2, v3, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    new-instance v0, Lcom/transsion/athenacust/AthenaCust;

    const/16 v3, 0x270f

    const-string v4, "day_up_record"

    invoke-direct {v0, v4, v3}, Lcom/transsion/athenacust/AthenaCust;-><init>(Ljava/lang/String;I)V

    iget-object v3, v0, Lcom/transsion/athenacust/AthenaCust;->a:Ljava/lang/Object;

    check-cast v3, Lcom/transsion/athena/data/TrackData;

    const-string v5, "eparam"

    invoke-virtual {v3, v5, v1, v2}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;ILandroid/os/Bundle;)V

    invoke-virtual {v0}, Lcom/transsion/athenacust/AthenaCust;->submit()V

    sget v0, Lcom/transsion/athena/data/athena;->a:I

    if-lez v0, :cond_1

    new-instance v3, Lcom/transsion/athenacust/AthenaCust;

    invoke-direct {v3, v4, v0}, Lcom/transsion/athenacust/AthenaCust;-><init>(Ljava/lang/String;I)V

    iget-object v0, v3, Lcom/transsion/athenacust/AthenaCust;->a:Ljava/lang/Object;

    check-cast v0, Lcom/transsion/athena/data/TrackData;

    invoke-virtual {v0, v5, v1, v2}, Lcom/transsion/athena/data/TrackData;->add(Ljava/lang/String;ILandroid/os/Bundle;)V

    invoke-virtual {v3}, Lcom/transsion/athenacust/AthenaCust;->submit()V

    :cond_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    :cond_2
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
