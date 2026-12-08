.class public final Lcom/transsion/athenacust/AthenaCust;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Ljava/lang/String;

.field public c:J


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    int-to-long v0, p2

    iput-wide v0, p0, Lcom/transsion/athenacust/AthenaCust;->c:J

    iput-object p1, p0, Lcom/transsion/athenacust/AthenaCust;->b:Ljava/lang/String;

    new-instance p1, Lcom/transsion/athena/data/TrackData;

    invoke-direct {p1}, Lcom/transsion/athena/data/TrackData;-><init>()V

    iput-object p1, p0, Lcom/transsion/athenacust/AthenaCust;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final submit()V
    .locals 5

    iget-wide v0, p0, Lcom/transsion/athenacust/AthenaCust;->c:J

    invoke-static {v0, v1}, Lcom/transsion/ga/AthenaAnalytics;->getInstance(J)Lcom/transsion/ga/AthenaAnalytics;

    move-result-object v0

    iget-object v1, p0, Lcom/transsion/athenacust/AthenaCust;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/transsion/athenacust/AthenaCust;->a:Ljava/lang/Object;

    check-cast v2, Lcom/transsion/athena/data/TrackData;

    iget-wide v3, p0, Lcom/transsion/athenacust/AthenaCust;->c:J

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/transsion/ga/AthenaAnalytics;->track(Ljava/lang/String;Lcom/transsion/athena/data/TrackData;J)V

    return-void
.end method
