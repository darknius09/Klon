.class public final Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public density:F

.field public densityDpi:I

.field public scaledDensity:F

.field public screenHeightDp:I

.field public screenWidthDp:I


# direct methods
.method public constructor <init>()V
    .locals 2

    sget v0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter;->BASE_DENSITY:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->density:F

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->scaledDensity:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->densityDpi:I

    const/16 v1, 0x168

    iput v1, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->screenWidthDp:I

    iput v0, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->screenHeightDp:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;

    iget v1, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->density:F

    iget v3, p1, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->density:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->scaledDensity:F

    iget v3, p1, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->scaledDensity:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->densityDpi:I

    iget v3, p1, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->densityDpi:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->screenWidthDp:I

    iget v3, p1, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->screenWidthDp:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget p0, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->screenHeightDp:I

    iget p1, p1, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->screenHeightDp:I

    if-eq p0, p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getDensity()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->density:F

    return p0
.end method

.method public final getDensityDpi()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->densityDpi:I

    return p0
.end method

.method public final getScaledDensity()F
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->scaledDensity:F

    return p0
.end method

.method public final getScreenHeightDp()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->screenHeightDp:I

    return p0
.end method

.method public final getScreenWidthDp()I
    .locals 0

    iget p0, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->screenWidthDp:I

    return p0
.end method

.method public final hashCode()I
    .locals 2

    iget v0, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->density:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->scaledDensity:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->densityDpi:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->screenWidthDp:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget p0, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->screenHeightDp:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v1

    return p0
.end method

.method public final setDensity(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->density:F

    return-void
.end method

.method public final setDensityDpi(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->densityDpi:I

    return-void
.end method

.method public final setScaledDensity(F)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->scaledDensity:F

    return-void
.end method

.method public final setScreenHeightDp(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->screenHeightDp:I

    return-void
.end method

.method public final setScreenWidthDp(I)V
    .locals 0

    iput p1, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->screenWidthDp:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->density:F

    iget v1, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->scaledDensity:F

    iget v2, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->densityDpi:I

    iget v3, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->screenWidthDp:I

    iget p0, p0, Lcom/transsion/widgetslib/util/OSScreenDensityAdapter$Config;->screenHeightDp:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Config(density="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", scaledDensity="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", densityDpi="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", screenWidthDp="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", screenHeightDp="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
