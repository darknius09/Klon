.class public Lcom/transsion/dualapp/provider/SearchIndexProvider;
.super Landroid/content/ContentProvider;
.source "SourceFile"


# instance fields
.field public mAuthority:Ljava/lang/String;

.field public mMatcher:Landroid/content/UriMatcher;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public final bridge synthetic attachInfo(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/transsion/dualapp/provider/SearchIndexProvider;->attachInfo$com$transsion$hubsdk$api$provider$TranSearchIndexablesProvider(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V

    return-void
.end method

.method public final attachInfo$com$transsion$hubsdk$api$provider$TranSearchIndexablesProvider(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V
    .locals 4

    iget-object v0, p2, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    iput-object v0, p0, Lcom/transsion/dualapp/provider/SearchIndexProvider;->mAuthority:Ljava/lang/String;

    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    iput-object v0, p0, Lcom/transsion/dualapp/provider/SearchIndexProvider;->mMatcher:Landroid/content/UriMatcher;

    iget-object v1, p0, Lcom/transsion/dualapp/provider/SearchIndexProvider;->mAuthority:Ljava/lang/String;

    const-string v2, "settings/indexables_xml_res"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/transsion/dualapp/provider/SearchIndexProvider;->mMatcher:Landroid/content/UriMatcher;

    iget-object v1, p0, Lcom/transsion/dualapp/provider/SearchIndexProvider;->mAuthority:Ljava/lang/String;

    const-string v2, "settings/indexables_raw"

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/transsion/dualapp/provider/SearchIndexProvider;->mMatcher:Landroid/content/UriMatcher;

    iget-object v1, p0, Lcom/transsion/dualapp/provider/SearchIndexProvider;->mAuthority:Ljava/lang/String;

    const-string v2, "settings/non_indexables_key"

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/transsion/dualapp/provider/SearchIndexProvider;->mMatcher:Landroid/content/UriMatcher;

    iget-object v1, p0, Lcom/transsion/dualapp/provider/SearchIndexProvider;->mAuthority:Ljava/lang/String;

    const-string v2, "settings/site_map_pairs"

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/transsion/dualapp/provider/SearchIndexProvider;->mMatcher:Landroid/content/UriMatcher;

    iget-object v1, p0, Lcom/transsion/dualapp/provider/SearchIndexProvider;->mAuthority:Ljava/lang/String;

    const-string v2, "settings/slice_uri_pairs"

    const/4 v3, 0x5

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/transsion/dualapp/provider/SearchIndexProvider;->mMatcher:Landroid/content/UriMatcher;

    iget-object v1, p0, Lcom/transsion/dualapp/provider/SearchIndexProvider;->mAuthority:Ljava/lang/String;

    const-string v2, "settings/dynamic_indexables_raw"

    const/4 v3, 0x6

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-boolean v0, p2, Landroid/content/pm/ProviderInfo;->exported:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p2, Landroid/content/pm/ProviderInfo;->grantUriPermissions:Z

    if-eqz v0, :cond_1

    const-string v0, "android.permission.READ_SEARCH_INDEXABLES"

    iget-object v1, p2, Landroid/content/pm/ProviderInfo;->readPermission:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2}, Landroid/content/ContentProvider;->attachInfo(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Provider must be protected by READ_SEARCH_INDEXABLES"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Provider must grantUriPermissions"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Provider must be exported"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final bridge synthetic delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    invoke-virtual {p0, p1, p2, p3}, Lcom/transsion/dualapp/provider/SearchIndexProvider;->delete$com$transsion$hubsdk$api$provider$TranSearchIndexablesProvider(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public final delete$com$transsion$hubsdk$api$provider$TranSearchIndexablesProvider(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Delete not supported"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final bridge synthetic getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/transsion/dualapp/provider/SearchIndexProvider;->getType$com$transsion$hubsdk$api$provider$TranSearchIndexablesProvider(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getType$com$transsion$hubsdk$api$provider$TranSearchIndexablesProvider(Landroid/net/Uri;)Ljava/lang/String;
    .locals 2

    iget-object p0, p0, Lcom/transsion/dualapp/provider/SearchIndexProvider;->mMatcher:Landroid/content/UriMatcher;

    invoke-virtual {p0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x6

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown URI "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    const-string p0, "vnd.android.cursor.dir/non_indexables_key"

    return-object p0

    :cond_2
    :goto_0
    const-string p0, "vnd.android.cursor.dir/indexables_raw"

    return-object p0

    :cond_3
    const-string p0, "vnd.android.cursor.dir/indexables_xml_res"

    return-object p0
.end method

.method public final bridge synthetic insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/transsion/dualapp/provider/SearchIndexProvider;->insert$com$transsion$hubsdk$api$provider$TranSearchIndexablesProvider(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public final insert$com$transsion$hubsdk$api$provider$TranSearchIndexablesProvider(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 0

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Insert not supported"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final onCreate()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 0

    invoke-virtual/range {p0 .. p5}, Lcom/transsion/dualapp/provider/SearchIndexProvider;->query$com$transsion$hubsdk$api$provider$TranSearchIndexablesProvider(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    return-object p0
.end method

.method public final query$com$transsion$hubsdk$api$provider$TranSearchIndexablesProvider(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 0

    const-string p2, "Unknown Uri "

    const/4 p3, 0x0

    :try_start_0
    iget-object p4, p0, Lcom/transsion/dualapp/provider/SearchIndexProvider;->mMatcher:Landroid/content/UriMatcher;

    invoke-virtual {p4, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p4

    packed-switch p4, :pswitch_data_0

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    goto :goto_0

    :pswitch_0
    return-object p3

    :pswitch_1
    invoke-virtual {p0}, Lcom/transsion/dualapp/provider/SearchIndexProvider;->queryRawData()Landroid/database/MatrixCursor;

    move-result-object p0

    return-object p0

    :pswitch_2
    return-object p3

    :goto_0
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    sget-boolean p1, Lcom/transsion/hubsdk/common/util/TranSdkLog;->DEBUG:Z

    const-string p1, "IndexablesProvider"

    const-string p2, "Provider querying exception:"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object p3

    :catch_1
    move-exception p0

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final queryRawData()Landroid/database/MatrixCursor;
    .locals 6

    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v1, Loneid/a;->INDEXABLES_RAW_COLUMNS:[Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    new-instance v2, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;

    invoke-direct {v2}, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;-><init>()V

    const v3, 0x7f11001f

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const v4, 0x7f110020

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4, v3}, Lcom/transsion/dualapp/utils/Utils;->choiceByOSType(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;->mTitle:Ljava/lang/String;

    iput-object p0, v2, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;->mKeywords:Ljava/lang/String;

    const v3, 0x7f0800e3

    iput v3, v2, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;->mIconResId:I

    const-class v3, Lcom/transsion/dualapp/MainActivity;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;->mClassName:Ljava/lang/String;

    iput-object p0, v2, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;->mScreenTitle:Ljava/lang/String;

    const-string p0, "key_dualapp"

    iput-object p0, v2, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;->mKey:Ljava/lang/String;

    const-string p0, "transsion.intent.action.SETTINGS_SEARCH"

    iput-object p0, v2, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;->mIntentAction:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;

    const/16 v2, 0x10

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, v1, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;->mTitle:Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const/4 v3, 0x2

    const/4 v4, 0x0

    aput-object v4, v2, v3

    const/4 v3, 0x3

    aput-object v4, v2, v3

    const/4 v3, 0x4

    aput-object v4, v2, v3

    const/4 v3, 0x5

    iget-object v5, v1, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;->mKeywords:Ljava/lang/String;

    aput-object v5, v2, v3

    const/4 v3, 0x6

    iget-object v5, v1, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;->mScreenTitle:Ljava/lang/String;

    aput-object v5, v2, v3

    const/4 v3, 0x7

    iget-object v5, v1, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;->mClassName:Ljava/lang/String;

    aput-object v5, v2, v3

    iget v3, v1, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;->mIconResId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v5, 0x8

    aput-object v3, v2, v5

    const/16 v3, 0x9

    iget-object v5, v1, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;->mIntentAction:Ljava/lang/String;

    aput-object v5, v2, v3

    const/16 v3, 0xa

    aput-object v4, v2, v3

    const/16 v3, 0xb

    aput-object v4, v2, v3

    const/16 v3, 0xc

    iget-object v1, v1, Lcom/transsion/dualapp/provider/SearchIndexProvider$SearchIndexableRaw;->mKey:Ljava/lang/String;

    aput-object v1, v2, v3

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v3, 0xd

    aput-object v1, v2, v3

    invoke-virtual {v0, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public final bridge synthetic update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/transsion/dualapp/provider/SearchIndexProvider;->update$com$transsion$hubsdk$api$provider$TranSearchIndexablesProvider(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public final update$com$transsion$hubsdk$api$provider$TranSearchIndexablesProvider(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Update not supported"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
