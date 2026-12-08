.class public final Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "SourceFile"


# instance fields
.field public mContainerLeft:I

.field public mContainerRight:I

.field public mGroupTag:Ljava/lang/String;

.field public final mHorizontalEdge:I

.field public final mIconIds:[Landroid/util/Pair;

.field public final mLineHorizontalEdge:I

.field public final mLinePaint:Landroid/graphics/Paint;

.field public final mNoPosition:Ljava/lang/Exception;

.field public final mPaint:Landroid/graphics/Paint;

.field public final mPath:Landroid/graphics/Path;

.field public final mRadiiBottom:[F

.field public final mRadiiTop:[F

.field public final mRadius:I

.field public final mVerticalEdge:I

.field public final mVerticalGroupSpace:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 12

    invoke-static {}, Loneid/a;->getProp()Ljava/lang/String;

    move-result-object v0

    const-string v1, "hios"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    invoke-static {}, Loneid/a;->getProp()Ljava/lang/String;

    move-result-object v0

    const-string v3, "hios_lite"

    invoke-static {v0, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    :goto_1
    if-eqz v0, :cond_2

    const v0, 0x7f0600cf

    goto :goto_2

    :cond_2
    const v0, 0x7f0600d0

    :goto_2
    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput v1, p0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mContainerLeft:I

    iput v1, p0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mContainerRight:I

    const/4 v4, 0x4

    new-array v5, v4, [Landroid/util/Pair;

    const v6, 0x102003e

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v6, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v6

    aput-object v6, v5, v1

    const v6, 0x7f09010a

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v6, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    aput-object v3, v5, v2

    const v3, 0x1020006

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v6, 0x10

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    const/4 v7, 0x2

    aput-object v3, v5, v7

    const v3, 0x7f090108

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3, v6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    const/4 v6, 0x3

    aput-object v3, v5, v6

    iput-object v5, p0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mIconIds:[Landroid/util/Pair;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    iput-object v3, p0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const v5, 0x7f06002e

    invoke-virtual {p1, v5}, Landroid/content/Context;->getColor(I)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mLinePaint:Landroid/graphics/Paint;

    const/high16 v5, 0x3f000000    # 0.5f

    invoke-static {p1, v5}, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->dip2px(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {p1, v0}, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->dip2px(Landroid/content/Context;F)I

    move-result v3

    iput v3, p0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mHorizontalEdge:I

    const/4 v3, 0x0

    invoke-static {p1, v3}, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->dip2px(Landroid/content/Context;F)I

    move-result v5

    iput v5, p0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mVerticalEdge:I

    invoke-static {p1, v3}, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->dip2px(Landroid/content/Context;F)I

    move-result v5

    iput v5, p0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mVerticalGroupSpace:I

    invoke-static {p1, v0}, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->dip2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mRadius:I

    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    iput-object v5, p0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mPath:Landroid/graphics/Path;

    const/16 v5, 0x8

    new-array v8, v5, [F

    int-to-float v0, v0

    aput v0, v8, v1

    aput v0, v8, v2

    aput v0, v8, v7

    aput v0, v8, v6

    aput v3, v8, v4

    const/4 v9, 0x5

    aput v3, v8, v9

    const/4 v10, 0x6

    aput v3, v8, v10

    const/4 v11, 0x7

    aput v3, v8, v11

    iput-object v8, p0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mRadiiTop:[F

    new-array v5, v5, [F

    aput v3, v5, v1

    aput v3, v5, v2

    aput v3, v5, v7

    aput v3, v5, v6

    aput v0, v5, v4

    aput v0, v5, v9

    aput v0, v5, v10

    aput v0, v5, v11

    iput-object v5, p0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mRadiiBottom:[F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030001

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    const-string v0, ""

    iput-object v0, p0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mGroupTag:Ljava/lang/String;

    const/high16 v0, 0x42000000    # 32.0f

    invoke-static {p1, v0}, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->dip2px(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mLineHorizontalEdge:I

    new-instance p1, Ljava/lang/Exception;

    const-string v0, "no position"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mNoPosition:Ljava/lang/Exception;

    new-instance p0, Ljava/lang/Exception;

    const-string p1, "preference is null"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static dip2px(Landroid/content/Context;F)I
    .locals 0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method


# virtual methods
.method public final onDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v11

    if-nez v11, :cond_0

    return-void

    :cond_0
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getLeft()I

    move-result v1

    iput v1, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mContainerLeft:I

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getRight()I

    move-result v1

    iput v1, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mContainerRight:I

    invoke-virtual/range {p2 .. p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v12

    const/4 v14, 0x0

    :goto_0
    if-ge v14, v12, :cond_b

    invoke-virtual {v10, v14}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v10, v7}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    iget-object v1, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mNoPosition:Ljava/lang/Exception;

    const-string v2, "RoundGroupCardItemDecoration"

    const-string v3, "onDraw: "

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_4

    :cond_1
    invoke-virtual {v10, v7}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    iget-object v2, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mGroupTag:Ljava/lang/String;

    const-string v3, "no_round_card"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_4

    :cond_2
    invoke-virtual {v11}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v2

    iget-object v8, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mPaint:Landroid/graphics/Paint;

    const/4 v3, 0x1

    iget v4, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mVerticalGroupSpace:I

    iget v5, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mHorizontalEdge:I

    if-eq v2, v3, :cond_a

    iget-object v2, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mGroupTag:Ljava/lang/String;

    const-string v3, "group_round"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto/16 :goto_6

    :cond_3
    iget-object v2, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mIconIds:[Landroid/util/Pair;

    array-length v3, v2

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v3, :cond_5

    aget-object v15, v2, v6

    iget-object v13, v15, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-virtual {v7, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    if-eqz v13, :cond_4

    invoke-virtual {v13}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v6, v15, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    int-to-float v6, v6

    invoke-static {v3, v6}, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->dip2px(Landroid/content/Context;F)I

    move-result v3

    add-int/2addr v2, v3

    move v13, v2

    goto :goto_2

    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_5
    const/4 v13, 0x0

    :goto_2
    iget-object v15, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mLinePaint:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mPath:Landroid/graphics/Path;

    iget v6, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mLineHorizontalEdge:I

    iget v3, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mVerticalEdge:I

    if-eqz v1, :cond_9

    move/from16 v17, v6

    iget-object v6, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mGroupTag:Ljava/lang/String;

    const-string v10, "group_start"

    invoke-static {v6, v10}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_6

    move v10, v3

    move/from16 v24, v17

    goto/16 :goto_5

    :cond_6
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v11}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v6

    if-eq v1, v6, :cond_8

    iget-object v1, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mGroupTag:Ljava/lang/String;

    const-string v6, "group_end"

    invoke-static {v1, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_3

    :cond_7
    iget v1, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mContainerLeft:I

    add-int/2addr v1, v5

    int-to-float v2, v1

    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v1

    sub-int/2addr v1, v3

    int-to-float v4, v1

    iget v1, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mContainerRight:I

    sub-int/2addr v1, v5

    int-to-float v5, v1

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v1

    add-int/2addr v1, v3

    int-to-float v6, v1

    move-object/from16 v1, p1

    move v10, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move/from16 v24, v17

    move-object v6, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget v1, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mContainerLeft:I

    const/4 v2, 0x0

    add-int/2addr v1, v2

    add-int v1, v1, v24

    add-int/2addr v1, v13

    int-to-float v2, v1

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v1

    sub-int/2addr v1, v10

    int-to-float v3, v1

    iget v1, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mContainerRight:I

    sub-int v1, v1, v24

    int-to-float v4, v1

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v1

    sub-int/2addr v1, v10

    int-to-float v5, v1

    move-object/from16 v1, p1

    move-object v6, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_4

    :cond_8
    :goto_3
    move v10, v3

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    iget v1, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mContainerLeft:I

    add-int/2addr v1, v5

    int-to-float v1, v1

    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int/2addr v3, v10

    int-to-float v3, v3

    iget v6, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mContainerRight:I

    sub-int/2addr v6, v5

    int-to-float v5, v6

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v6

    add-int/2addr v6, v4

    int-to-float v4, v6

    iget-object v6, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mRadiiBottom:[F

    sget-object v23, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object/from16 v17, v2

    move/from16 v18, v1

    move/from16 v19, v3

    move/from16 v20, v5

    move/from16 v21, v4

    move-object/from16 v22, v6

    invoke-virtual/range {v17 .. v23}, Landroid/graphics/Path;->addRoundRect(FFFF[FLandroid/graphics/Path$Direction;)V

    invoke-virtual {v9, v2, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :goto_4
    const/16 v16, 0x0

    goto/16 :goto_7

    :cond_9
    move v10, v3

    move/from16 v24, v6

    :goto_5
    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    iget v1, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mContainerLeft:I

    add-int/2addr v1, v5

    int-to-float v1, v1

    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget v4, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mContainerRight:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v5

    add-int/2addr v5, v10

    int-to-float v5, v5

    iget-object v6, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mRadiiTop:[F

    sget-object v23, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object/from16 v17, v2

    move/from16 v18, v1

    move/from16 v19, v3

    move/from16 v20, v4

    move/from16 v21, v5

    move-object/from16 v22, v6

    invoke-virtual/range {v17 .. v23}, Landroid/graphics/Path;->addRoundRect(FFFF[FLandroid/graphics/Path$Direction;)V

    invoke-virtual {v9, v2, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget v1, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mContainerLeft:I

    const/16 v16, 0x0

    add-int/lit8 v1, v1, 0x0

    add-int v1, v1, v24

    add-int/2addr v1, v13

    int-to-float v2, v1

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v1

    sub-int/2addr v1, v10

    int-to-float v3, v1

    iget v1, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mContainerRight:I

    sub-int v1, v1, v24

    int-to-float v4, v1

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v1

    sub-int/2addr v1, v10

    int-to-float v5, v1

    move-object/from16 v1, p1

    move-object v6, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_7

    :cond_a
    :goto_6
    const/16 v16, 0x0

    iget v1, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mContainerLeft:I

    add-int/2addr v1, v5

    int-to-float v2, v1

    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v1

    sub-int/2addr v1, v4

    int-to-float v3, v1

    iget v1, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mContainerRight:I

    sub-int/2addr v1, v5

    int-to-float v5, v1

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v1

    add-int/2addr v1, v4

    int-to-float v6, v1

    iget v1, v0, Lcom/transsion/settings/roundui/RoundGroupCardItemDecoration;->mRadius:I

    int-to-float v7, v1

    move-object/from16 v1, p1

    move v4, v5

    move v5, v6

    move v6, v7

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    :goto_7
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v10, p2

    goto/16 :goto_0

    :cond_b
    return-void
.end method

.method public final onDrawOver(Landroid/graphics/Canvas;)V
    .locals 0

    return-void
.end method
