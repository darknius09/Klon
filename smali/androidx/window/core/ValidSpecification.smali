.class public final Landroidx/window/core/ValidSpecification;
.super Loneid/a;
.source "SourceFile"


# instance fields
.field public final logger:Landroidx/window/core/Logger;

.field public final tag:Ljava/lang/String;

.field public final value:Ljava/lang/Object;

.field public final verificationMode:I


# direct methods
.method public constructor <init>(Ljava/lang/Float;ILandroidx/window/core/Logger;)V
    .locals 1

    const-string v0, "verificationMode"

    invoke-static {p2, v0}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(ILjava/lang/String;)V

    invoke-direct {p0}, Loneid/a;-><init>()V

    iput-object p1, p0, Landroidx/window/core/ValidSpecification;->value:Ljava/lang/Object;

    const-string p1, "SplitAttributes"

    iput-object p1, p0, Landroidx/window/core/ValidSpecification;->tag:Ljava/lang/String;

    iput p2, p0, Landroidx/window/core/ValidSpecification;->verificationMode:I

    iput-object p3, p0, Landroidx/window/core/ValidSpecification;->logger:Landroidx/window/core/Logger;

    return-void
.end method


# virtual methods
.method public final compute()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Landroidx/window/core/ValidSpecification;->value:Ljava/lang/Object;

    return-object p0
.end method
