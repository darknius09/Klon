.class public final Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/animation/Interpolator;


# instance fields
.field public final synthetic $r8$classId:I

.field public final mControlPoint1:Landroid/graphics/PointF;

.field public final mControlPoint2:Landroid/graphics/PointF;

.field public mLastI:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->$r8$classId:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->mLastI:I

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->mControlPoint1:Landroid/graphics/PointF;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    iput-object v1, p0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->mControlPoint2:Landroid/graphics/PointF;

    const p0, 0x3ea8f5c3    # 0.33f

    iput p0, v0, Landroid/graphics/PointF;->x:F

    const/4 p0, 0x0

    iput p0, v0, Landroid/graphics/PointF;->y:F

    const p0, 0x3f28f5c3    # 0.66f

    iput p0, v1, Landroid/graphics/PointF;->x:F

    const/high16 p0, 0x3f800000    # 1.0f

    iput p0, v1, Landroid/graphics/PointF;->y:F

    return-void
.end method

.method public constructor <init>(FF)V
    .locals 2

    const/4 v0, 0x1

    iput v0, p0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->$r8$classId:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->mLastI:I

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->mControlPoint1:Landroid/graphics/PointF;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    iput-object v1, p0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->mControlPoint2:Landroid/graphics/PointF;

    iput p1, v0, Landroid/graphics/PointF;->x:F

    const/4 p0, 0x0

    iput p0, v0, Landroid/graphics/PointF;->y:F

    iput p2, v1, Landroid/graphics/PointF;->x:F

    const/high16 p0, 0x3f800000    # 1.0f

    iput p0, v1, Landroid/graphics/PointF;->y:F

    return-void
.end method


# virtual methods
.method public final getInterpolation(F)F
    .locals 28

    move-object/from16 v0, p0

    iget v1, v0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->$r8$classId:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual/range {p0 .. p1}, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->getInterpolation$com$transsion$widgetscore$utils$EaseCubicInterpolator(F)F

    move-result v0

    return v0

    :goto_0
    iget v1, v0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->mLastI:I

    move/from16 v2, p1

    :goto_1
    iget-object v3, v0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->mControlPoint2:Landroid/graphics/PointF;

    iget-object v4, v0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->mControlPoint1:Landroid/graphics/PointF;

    const/16 v5, 0x1000

    const-wide/16 v8, 0x0

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    if-ge v1, v5, :cond_1

    const/high16 v2, 0x3f800000    # 1.0f

    int-to-float v5, v1

    mul-float/2addr v5, v2

    const/high16 v2, 0x45800000    # 4096.0f

    div-float v2, v5, v2

    float-to-double v12, v2

    iget v5, v4, Landroid/graphics/PointF;->x:F

    float-to-double v14, v5

    iget v5, v3, Landroid/graphics/PointF;->x:F

    float-to-double v6, v5

    sub-double v18, v10, v12

    mul-double v20, v12, v12

    mul-double v22, v18, v18

    mul-double v24, v22, v18

    mul-double v26, v20, v12

    mul-double v24, v24, v8

    const-wide/high16 v16, 0x4008000000000000L    # 3.0

    mul-double v22, v22, v16

    mul-double v22, v22, v12

    mul-double v22, v22, v14

    add-double v22, v22, v24

    mul-double v18, v18, v16

    mul-double v18, v18, v20

    mul-double v18, v18, v6

    add-double v18, v18, v22

    mul-double v26, v26, v10

    add-double v26, v26, v18

    move/from16 v5, p1

    float-to-double v6, v5

    cmpl-double v6, v26, v6

    if-ltz v6, :cond_0

    iput v1, v0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->mLastI:I

    goto :goto_2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    float-to-double v1, v2

    iget v4, v4, Landroid/graphics/PointF;->y:F

    float-to-double v4, v4

    iget v3, v3, Landroid/graphics/PointF;->y:F

    float-to-double v6, v3

    sub-double v12, v10, v1

    mul-double v14, v1, v1

    mul-double v18, v12, v12

    mul-double v20, v18, v12

    mul-double v22, v14, v1

    mul-double v20, v20, v8

    const-wide/high16 v8, 0x4008000000000000L    # 3.0

    mul-double v18, v18, v8

    mul-double v18, v18, v1

    mul-double v18, v18, v4

    add-double v18, v18, v20

    mul-double/2addr v12, v8

    mul-double/2addr v12, v14

    mul-double/2addr v12, v6

    add-double v12, v12, v18

    mul-double v22, v22, v10

    add-double v22, v22, v12

    const-wide v1, 0x3feff7ced916872bL    # 0.999

    cmpl-double v1, v22, v1

    if-lez v1, :cond_2

    const/4 v1, 0x0

    iput v1, v0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->mLastI:I

    goto :goto_3

    :cond_2
    move-wide/from16 v10, v22

    :goto_3
    double-to-float v0, v10

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final getInterpolation$com$transsion$widgetscore$utils$EaseCubicInterpolator(F)F
    .locals 27

    move-object/from16 v0, p0

    iget v1, v0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->mLastI:I

    move/from16 v2, p1

    :goto_0
    iget-object v3, v0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->mControlPoint2:Landroid/graphics/PointF;

    iget-object v4, v0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->mControlPoint1:Landroid/graphics/PointF;

    const-wide/16 v7, 0x0

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    const/16 v11, 0x1000

    if-ge v1, v11, :cond_1

    const/high16 v2, 0x3f800000    # 1.0f

    int-to-float v11, v1

    mul-float/2addr v11, v2

    const/high16 v2, 0x45800000    # 4096.0f

    div-float v2, v11, v2

    float-to-double v11, v2

    iget v13, v4, Landroid/graphics/PointF;->x:F

    float-to-double v13, v13

    iget v15, v3, Landroid/graphics/PointF;->x:F

    float-to-double v5, v15

    sub-double v17, v9, v11

    mul-double v19, v11, v11

    mul-double v21, v17, v17

    mul-double v23, v21, v17

    mul-double v25, v19, v11

    mul-double v23, v23, v7

    const-wide/high16 v15, 0x4008000000000000L    # 3.0

    mul-double v21, v21, v15

    mul-double v21, v21, v11

    mul-double v21, v21, v13

    add-double v21, v21, v23

    mul-double v17, v17, v15

    mul-double v17, v17, v19

    mul-double v17, v17, v5

    add-double v17, v17, v21

    mul-double v25, v25, v9

    add-double v25, v25, v17

    move/from16 v5, p1

    float-to-double v11, v5

    cmpl-double v6, v25, v11

    if-ltz v6, :cond_0

    iput v1, v0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->mLastI:I

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    float-to-double v1, v2

    iget v4, v4, Landroid/graphics/PointF;->y:F

    float-to-double v4, v4

    iget v3, v3, Landroid/graphics/PointF;->y:F

    float-to-double v11, v3

    sub-double v13, v9, v1

    mul-double v17, v1, v1

    mul-double v19, v13, v13

    mul-double v21, v19, v13

    mul-double v23, v17, v1

    mul-double v21, v21, v7

    const-wide/high16 v6, 0x4008000000000000L    # 3.0

    mul-double v19, v19, v6

    mul-double v19, v19, v1

    mul-double v19, v19, v4

    add-double v19, v19, v21

    mul-double/2addr v13, v6

    mul-double v13, v13, v17

    mul-double/2addr v13, v11

    add-double v13, v13, v19

    mul-double v23, v23, v9

    add-double v23, v23, v13

    const-wide v1, 0x3feff7ced916872bL    # 0.999

    cmpl-double v1, v23, v1

    if-lez v1, :cond_2

    const/4 v1, 0x0

    iput v1, v0, Lcom/transsion/widgetslib/view/interpolators/OSSharpCurveInterpolator;->mLastI:I

    goto :goto_2

    :cond_2
    move-wide/from16 v9, v23

    :goto_2
    double-to-float v0, v9

    return v0
.end method
