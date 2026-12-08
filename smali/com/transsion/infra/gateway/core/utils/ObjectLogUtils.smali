.class public final Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final FILE_SEP:Ljava/lang/String;

.field public static final LINE_SEP:Ljava/lang/String;

.field public static final T:[C


# instance fields
.field public final FORMAT:Ljava/text/SimpleDateFormat;

.field public final builder:Lcom/transsion/core/log/ObjectLogUtils$Builder;

.field public executor:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x6

    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->T:[C

    const-string v0, "file.separator"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->FILE_SEP:Ljava/lang/String;

    const-string v0, "line.separator"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->LINE_SEP:Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 2
        0x56s
        0x44s
        0x49s
        0x57s
        0x45s
        0x41s
    .end array-data
.end method

.method public constructor <init>(Lcom/transsion/core/log/ObjectLogUtils$Builder;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM-dd HH:mm:ss.SSS "

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->FORMAT:Ljava/text/SimpleDateFormat;

    new-instance v0, Lcom/transsion/core/log/ObjectLogUtils$Builder;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/transsion/core/log/ObjectLogUtils$Builder;-><init>(I)V

    iput-object v0, p0, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->builder:Lcom/transsion/core/log/ObjectLogUtils$Builder;

    iput-object p1, p0, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->builder:Lcom/transsion/core/log/ObjectLogUtils$Builder;

    return-void
.end method

.method public static getExternalCacheDir(Landroid/content/Context;)Ljava/io/File;
    .locals 3

    const/4 v0, 0x1

    :try_start_0
    const-class v1, Landroid/os/Environment;

    const-string v2, "sUserRequired"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    new-instance v2, Landroid/os/Environment;

    invoke-direct {v2}, Landroid/os/Environment;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v1, 0x0

    if-nez v0, :cond_0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-object v1
.end method


# virtual methods
.method public final d(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->builder:Lcom/transsion/core/log/ObjectLogUtils$Builder;

    iget-object v0, v0, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sGlobalTag:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x3

    invoke-virtual {p0, v1, v0, p1}, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->log(ILjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final varargs log(ILjava/lang/String;[Ljava/lang/Object;)V
    .locals 16

    move-object/from16 v2, p0

    move/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v3, p3

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    const/16 v6, 0x17

    if-le v4, v6, :cond_0

    invoke-virtual {v1, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_0
    move-object v4, v1

    :goto_0
    const/4 v6, 0x3

    invoke-static {v4, v6}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v4

    iget-object v6, v2, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->builder:Lcom/transsion/core/log/ObjectLogUtils$Builder;

    if-nez v4, :cond_2

    iget-boolean v4, v6, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sLogSwitch:Z

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    return-void

    :cond_2
    :goto_1
    and-int/lit8 v4, v0, 0xf

    and-int/lit16 v7, v0, 0xf0

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v8, 0x2

    if-ge v4, v8, :cond_3

    if-ge v4, v8, :cond_3

    return-void

    :cond_3
    iget-boolean v0, v6, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sTagIsSpace:Z

    const/4 v9, 0x5

    const/4 v10, 0x1

    sget-object v11, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->LINE_SEP:Ljava/lang/String;

    if-nez v0, :cond_4

    iget-boolean v0, v6, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sLogHeadSwitch:Z

    if-nez v0, :cond_4

    iget-object v0, v6, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sGlobalTag:Ljava/lang/String;

    goto/16 :goto_4

    :cond_4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    aget-object v0, v0, v9

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v9

    const-string v12, "\\."

    invoke-virtual {v9, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    array-length v13, v12

    if-lez v13, :cond_5

    array-length v9, v12

    add-int/lit8 v9, v9, -0x1

    aget-object v9, v12, v9

    :cond_5
    const-string v12, "$"

    invoke-virtual {v9, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_6

    const-string v12, "\\$"

    invoke-virtual {v9, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    aget-object v9, v9, v5

    :cond_6
    iget-boolean v12, v6, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sTagIsSpace:Z

    if-eqz v12, :cond_9

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v12

    move v13, v5

    :goto_2
    if-ge v13, v12, :cond_8

    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v14

    invoke-static {v14}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v14

    if-nez v14, :cond_7

    move v12, v5

    goto :goto_3

    :cond_7
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_8
    move v12, v10

    :goto_3
    if-eqz v12, :cond_9

    move-object v1, v9

    :cond_9
    iget-boolean v12, v6, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sLogHeadSwitch:Z

    if-eqz v12, :cond_a

    new-instance v12, Ljava/util/Formatter;

    invoke-direct {v12}, Ljava/util/Formatter;-><init>()V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v13, v14, v9, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v9, "%s, %s(%s.java:%d)"

    invoke-virtual {v12, v9, v0}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v11}, Landroidx/constraintlayout/core/ArrayRow$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v12, " ["

    const-string v13, "]: "

    invoke-static {v12, v0, v13}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v9, v0}, [Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :cond_a
    move-object v0, v1

    :goto_4
    const-string v1, ""

    const-string v9, ": "

    filled-new-array {v0, v1, v9}, [Ljava/lang/String;

    move-result-object v0

    :goto_5
    move-object v1, v0

    array-length v0, v3

    const-string v9, "null"

    if-ne v0, v10, :cond_e

    aget-object v0, v3, v5

    if-nez v0, :cond_b

    goto :goto_6

    :cond_b
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_6
    const/16 v0, 0x20

    if-ne v7, v0, :cond_d

    :try_start_0
    const-string v0, "{"

    invoke-virtual {v9, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x4

    if-eqz v0, :cond_c

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v0

    :goto_7
    move-object v9, v0

    goto/16 :goto_a

    :cond_c
    const-string v0, "["

    invoke-virtual {v9, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, v9}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->toString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_7

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto/16 :goto_a

    :cond_d
    const/16 v0, 0x30

    if-ne v7, v0, :cond_11

    const-string v0, ">"

    :try_start_1
    new-instance v3, Ljavax/xml/transform/stream/StreamSource;

    new-instance v12, Ljava/io/StringReader;

    invoke-direct {v12, v9}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v12}, Ljavax/xml/transform/stream/StreamSource;-><init>(Ljava/io/Reader;)V

    new-instance v12, Ljavax/xml/transform/stream/StreamResult;

    new-instance v13, Ljava/io/StringWriter;

    invoke-direct {v13}, Ljava/io/StringWriter;-><init>()V

    invoke-direct {v12, v13}, Ljavax/xml/transform/stream/StreamResult;-><init>(Ljava/io/Writer;)V

    invoke-static {}, Ljavax/xml/transform/TransformerFactory;->newInstance()Ljavax/xml/transform/TransformerFactory;

    move-result-object v13

    invoke-virtual {v13}, Ljavax/xml/transform/TransformerFactory;->newTransformer()Ljavax/xml/transform/Transformer;

    move-result-object v13

    const-string v14, "indent"

    const-string v15, "yes"

    invoke-virtual {v13, v14, v15}, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v14, "{http://xml.apache.org/xslt}indent-amount"

    const-string v15, "4"

    invoke-virtual {v13, v14, v15}, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v13, v3, v12}, Ljavax/xml/transform/Transformer;->transform(Ljavax/xml/transform/Source;Ljavax/xml/transform/Result;)V

    invoke-virtual {v12}, Ljavax/xml/transform/stream/StreamResult;->getWriter()Ljava/io/Writer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v0, v12}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_7

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_a

    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    array-length v12, v3

    move v13, v5

    :goto_8
    if-ge v13, v12, :cond_10

    aget-object v14, v3, v13

    const-string v15, "args["

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, "] = "

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v14, :cond_f

    move-object v14, v9

    goto :goto_9

    :cond_f
    invoke-virtual {v14}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v14

    :goto_9
    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v13, v13, 0x1

    goto :goto_8

    :cond_10
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :cond_11
    :goto_a
    if-lt v4, v8, :cond_19

    aget-object v0, v1, v5

    aget-object v3, v1, v10

    iget-boolean v8, v6, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sLogHeadSwitch:Z

    if-eqz v8, :cond_12

    const-string v8, "\n"

    invoke-static {v8, v3}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_b

    :cond_12
    const-string v3, " \n"

    :goto_b
    invoke-static {v4, v0, v3}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    iget-boolean v3, v6, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sLogBorderSwitch:Z

    const-string v8, "|---------------------------------------------------------------------------------------------------"

    const-string v10, "| "

    if-eqz v3, :cond_15

    invoke-static {v4, v0, v8}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    iget-boolean v3, v6, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sLogBorderSwitch:Z

    if-nez v3, :cond_13

    goto :goto_d

    :cond_13
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    array-length v13, v12

    move v14, v5

    :goto_c
    if-ge v14, v13, :cond_14

    aget-object v15, v12, v14

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v14, v14, 0x1

    goto :goto_c

    :cond_14
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_e

    :cond_15
    :goto_d
    move-object v3, v9

    :goto_e
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v12

    div-int/lit16 v13, v12, 0xfa0

    if-lez v13, :cond_18

    const/16 v14, 0xfa0

    invoke-virtual {v3, v5, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v0, v5}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    const/4 v5, 0x1

    :goto_f
    if-ge v5, v13, :cond_17

    add-int/lit16 v15, v14, 0xfa0

    invoke-virtual {v3, v14, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    move/from16 p1, v13

    iget-boolean v13, v6, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sLogBorderSwitch:Z

    if-eqz v13, :cond_16

    invoke-static {v10, v14}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    :cond_16
    invoke-static {v4, v0, v14}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v5, v5, 0x1

    move/from16 v13, p1

    move v14, v15

    goto :goto_f

    :cond_17
    invoke-virtual {v3, v14, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    iget-boolean v5, v6, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sLogBorderSwitch:Z

    if-eqz v5, :cond_18

    invoke-static {v10, v3}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_18
    invoke-static {v4, v0, v3}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    iget-boolean v3, v6, Lcom/transsion/core/log/ObjectLogUtils$Builder;->sLogBorderSwitch:Z

    if-eqz v3, :cond_19

    invoke-static {v4, v0, v8}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    :cond_19
    const/16 v0, 0x10

    if-ne v7, v0, :cond_22

    const/4 v0, 0x2

    if-lt v4, v0, :cond_22

    const/4 v3, 0x0

    aget-object v5, v1, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v0, v1, v0

    invoke-static {v3, v0, v9}, Landroidx/constraintlayout/core/ArrayRow$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v0, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-direct {v0, v7, v8}, Ljava/util/Date;-><init>(J)V

    iget-object v3, v2, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->FORMAT:Ljava/text/SimpleDateFormat;

    invoke-virtual {v3, v0}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x5

    const/4 v7, 0x0

    invoke-virtual {v0, v7, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/4 v8, 0x6

    invoke-virtual {v0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    iget-object v0, v6, Lcom/transsion/core/log/ObjectLogUtils$Builder;->defaultDir:Ljava/lang/String;

    if-nez v0, :cond_1b

    const-string v0, "mounted"

    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {}, Loneid/a;->getContext$1()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->getExternalCacheDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Loneid/a;->getContext$1()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9}, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->getExternalCacheDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v9

    goto :goto_10

    :cond_1a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Loneid/a;->getContext$1()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v9

    :goto_10
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v9, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->FILE_SEP:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "log"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/transsion/core/log/ObjectLogUtils$Builder;->defaultDir:Ljava/lang/String;

    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v6, Lcom/transsion/core/log/ObjectLogUtils$Builder;->defaultDir:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".txt"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_1c

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v7

    goto :goto_13

    :cond_1c
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    if-eqz v6, :cond_1e

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_1d

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_1e

    goto :goto_11

    :cond_1d
    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    move-result v6

    if-eqz v6, :cond_1e

    :goto_11
    const/4 v6, 0x1

    goto :goto_12

    :cond_1e
    move v6, v7

    :goto_12
    if-nez v6, :cond_1f

    goto :goto_13

    :cond_1f
    :try_start_2
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    move-result v7
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_13

    :catch_2
    move-exception v0

    move-object v6, v0

    invoke-virtual {v6}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_13
    if-nez v7, :cond_20

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "log to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " failed!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_14

    :cond_20
    invoke-static {v8}, Landroidx/constraintlayout/core/ArrayRow$$ExternalSyntheticOutline0;->m(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v6, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->T:[C

    add-int/lit8 v4, v4, -0x2

    aget-char v4, v6, v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v0, v2, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->executor:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_21

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, v2, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->executor:Ljava/util/concurrent/ExecutorService;

    :cond_21
    iget-object v0, v2, Lcom/transsion/infra/gateway/core/utils/ObjectLogUtils;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Lcom/transsion/core/log/ObjectLogUtils$1;

    const/4 v6, 0x3

    move-object v1, v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/transsion/core/log/ObjectLogUtils$1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-interface {v0, v7}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_22
    :goto_14
    return-void
.end method
