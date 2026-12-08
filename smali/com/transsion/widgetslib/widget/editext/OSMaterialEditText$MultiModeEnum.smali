.class public final enum Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final synthetic $VALUES:[Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;

    const-string v1, "NORMAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;

    const-string v2, "TOP"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;-><init>(Ljava/lang/String;I)V

    new-instance v2, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;

    const-string v3, "MIDDLE"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;-><init>(Ljava/lang/String;I)V

    new-instance v3, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;

    const-string v4, "BOTTOM"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;-><init>(Ljava/lang/String;I)V

    filled-new-array {v0, v1, v2, v3}, [Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;

    move-result-object v0

    sput-object v0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;->$VALUES:[Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;
    .locals 1

    const-class v0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;

    return-object p0
.end method

.method public static values()[Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;
    .locals 1

    sget-object v0, Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;->$VALUES:[Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;

    invoke-virtual {v0}, [Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/transsion/widgetslib/widget/editext/OSMaterialEditText$MultiModeEnum;

    return-object v0
.end method
