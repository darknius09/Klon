.class public abstract Lcom/transsion/athena/config/data/model/ehanat;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static B:Z = false

.field public static final L:Lorg/json/JSONObject;

.field public static final M:Lorg/json/JSONObject;

.field public static final N:Lorg/json/JSONObject;

.field public static final O:Lorg/json/JSONObject;

.field public static final P:Lorg/json/JSONObject;

.field public static final Q:Landroid/util/ArrayMap;

.field public static final R:Z

.field public static b:Ljava/lang/String; = null

.field public static c:Ljava/lang/String; = null

.field public static d:Ljava/lang/String; = null

.field public static e:Ljava/lang/String; = null

.field public static f:Ljava/lang/String; = null

.field public static g:Ljava/lang/String; = null

.field public static h:Ljava/lang/String; = null

.field public static i:Ljava/lang/String; = null

.field public static j:Ljava/lang/String; = null

.field public static k:Ljava/lang/String; = null

.field public static l:Ljava/lang/String; = null

.field public static m:[B = null

.field public static n:[B = null

.field public static o:[B = null

.field public static p:Z = false

.field public static r:J = 0x7530L

.field public static s:Ljava/lang/String; = ""

.field public static t:Ljava/lang/String; = ""

.field public static u:Z = true


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lcom/transsion/athena/config/data/model/ehanat;->L:Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lcom/transsion/athena/config/data/model/ehanat;->M:Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lcom/transsion/athena/config/data/model/ehanat;->N:Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lcom/transsion/athena/config/data/model/ehanat;->O:Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lcom/transsion/athena/config/data/model/ehanat;->P:Lorg/json/JSONObject;

    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/transsion/athena/config/data/model/ehanat;->Q:Landroid/util/ArrayMap;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/transsion/athena/config/data/model/ehanat;->R:Z

    return-void
.end method

.method public static a(Z)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_0

    sget-object v0, Lcom/transsion/athena/config/data/model/ehanat;->d:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/transsion/athena/config/data/model/ehanat;->e:Ljava/lang/String;

    :goto_0
    :try_start_0
    sget-object v1, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-static {v1}, Loneid/c;->a(Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_2

    if-eqz p0, :cond_1

    sget-object p0, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    :goto_1
    move-object v0, p0

    goto :goto_2

    :cond_1
    sget-object p0, Lcom/transsion/athena/config/data/model/ehanat;->c:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_2
    const-string p0, "https://"

    invoke-static {p0, v0}, L_COROUTINE/_BOUNDARY$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Landroidx/constraintlayout/core/ArrayRow$$ExternalSyntheticOutline0;->m(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lcom/transsion/athena/config/data/model/ehanat;->i:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c(Ljava/lang/String;)V
    .locals 4

    const-string v0, "athena_def"

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "d"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    const-string p0, "tu"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/transsion/athena/config/data/model/ehanat;->b:Ljava/lang/String;

    const-string p0, "tc"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/transsion/athena/config/data/model/ehanat;->c:Ljava/lang/String;

    const-string p0, "ou"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/transsion/athena/config/data/model/ehanat;->d:Ljava/lang/String;

    const-string p0, "oc"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/transsion/athena/config/data/model/ehanat;->e:Ljava/lang/String;

    const-string p0, "c"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "v6"

    const-string v3, "v7"

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/transsion/athena/config/data/model/ehanat;->f:Ljava/lang/String;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "g"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "v2"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/transsion/athena/config/data/model/ehanat;->g:Ljava/lang/String;

    const-string p0, "u"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/transsion/athena/config/data/model/ehanat;->h:Ljava/lang/String;

    const-string v3, "v3"

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/transsion/athena/config/data/model/ehanat;->i:Ljava/lang/String;

    const-string p0, "fc"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/transsion/athena/config/data/model/ehanat;->j:Ljava/lang/String;

    const-string p0, "fd"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/transsion/athena/config/data/model/ehanat;->k:Ljava/lang/String;

    const-string p0, "fe"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/transsion/athena/config/data/model/ehanat;->l:Ljava/lang/String;

    const-string p0, "w"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    sput-object p0, Lcom/transsion/athena/config/data/model/ehanat;->n:[B

    const-string p0, "iv"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    sput-object p0, Lcom/transsion/athena/config/data/model/ehanat;->o:[B

    sget-object p0, Lcom/transsion/ga/AthenaAnalytics;->i:Landroid/content/Context;

    invoke-static {p0}, Lathena/athena/athena/athena/aethna;->a(Landroid/content/Context;)Lathena/athena/athena/athena/aethna;

    move-result-object p0

    :try_start_0
    invoke-virtual {p0, v0}, Lathena/athena/athena/athena/aethna;->b(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lathena/athena/athena/athena/aethna;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v1, "AES"

    invoke-static {v1}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object v1

    const/16 v2, 0x80

    invoke-virtual {v1, v2}, Ljavax/crypto/KeyGenerator;->init(I)V

    invoke-virtual {v1}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object v1

    invoke-interface {v1}, Ljava/security/Key;->getEncoded()[B

    move-result-object v1

    invoke-static {v1}, Loneid/c;->c([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lathena/athena/athena/athena/aethna;->a(Ljava/lang/String;)V

    :cond_0
    invoke-static {v1}, Loneid/c;->a(Ljava/lang/String;)[B

    move-result-object v1

    sput-object v1, Lcom/transsion/athena/config/data/model/ehanat;->m:[B

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/transsion/athena/config/data/model/ehanat;->n:[B

    sput-object v1, Lcom/transsion/athena/config/data/model/ehanat;->m:[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lathena/athena/athena/athena/aethna;->a(Ljava/lang/String;I)V

    sget-object p0, Lcom/transsion/athena/config/data/model/ehanat;->n:[B

    sput-object p0, Lcom/transsion/athena/config/data/model/ehanat;->m:[B

    :cond_2
    :goto_0
    return-void
.end method

.method public static o()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x1

    invoke-static {v1}, Lcom/transsion/athena/config/data/model/ehanat;->a(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/transsion/athena/config/data/model/ehanat;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static r()Z
    .locals 1

    sget-boolean v0, Lcom/transsion/athena/config/data/model/ehanat;->u:Z

    return v0
.end method
