.class public final Lfu3;
.super Ltb1;
.source "r8-map-id-1bff7581625143effd57ac0798e0b9b336d7bf32101928a795c6093adf9a91d0"


# instance fields
.field public final g:Ldd1;

.field public final h:Ld04;

.field public i:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Ldd1;->GoogleDrive:Ldd1;

    iput-object v0, p0, Lfu3;->g:Ldd1;

    new-instance v8, Ld04;

    new-instance v0, Lq02;

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v1, 0x0

    const-class v3, Lfu3;

    const-string v4, "restAccessToken"

    const-string v5, "restAccessToken()Ljava/lang/String;"

    move-object v2, p0

    invoke-direct/range {v0 .. v7}, Lq02;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    move-object v9, v0

    new-instance v0, Lrk;

    const/4 v7, 0x2

    const-class v3, Lfu3;

    const-string v4, "refreshRestAccessToken"

    const-string v5, "refreshRestAccessToken()Z"

    invoke-direct/range {v0 .. v7}, Lrk;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-direct {v8, v9, v0}, Ld04;-><init>(Lq02;Lrk;)V

    iput-object v8, p0, Lfu3;->h:Ld04;

    return-void
.end method

.method public static final q(Lfu3;Ljava/lang/String;)Ljava/util/List;
    .locals 5

    sget-object v0, Ld04;->i:Lokhttp3/OkHttpClient;

    invoke-static {p1}, Ljm1;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "application/vnd.google-apps.folder"

    invoke-static {v1}, Ljm1;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, " and mimeType = "

    const-string v3, " and trashed = false"

    const-string v4, "name = "

    invoke-static {v4, v0, v2, v1, v3}, Leq3;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lfu3;->h:Ld04;

    const-string v1, "files(id, name, createdTime)"

    invoke-static {p0, v0, v1}, Ld04;->k(Ld04;Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lyz3;

    iget-object v2, v2, Lyz3;->b:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance p0, Lxg;

    const/4 p1, 0x6

    invoke-direct {p0, p1}, Lxg;-><init>(I)V

    invoke-static {v0, p0}, Lel1;->n1(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final b(Lzv1;)Lxh2;
    .locals 1

    new-instance v0, Lju3;

    iget-object p0, p0, Lfu3;->h:Ld04;

    invoke-direct {v0, p0, p1}, Lju3;-><init>(Ld04;Lzv1;)V

    return-object v0
.end method

.method public final c(Lfo2;)Lno2;
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Llu3;

    iget-object v1, p0, Lfu3;->h:Ld04;

    invoke-direct {v0, p0, v1, p1}, Llu3;-><init>(Lfu3;Ld04;Lfo2;)V

    return-object v0
.end method

.method public final d(Lrf8;)Lag8;
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lpu3;

    iget-object v1, p0, Lfu3;->h:Ld04;

    invoke-direct {v0, p0, v1, p1}, Lpu3;-><init>(Lfu3;Ld04;Lrf8;)V

    return-object v0
.end method

.method public final e(Ljava/lang/String;)Z
    .locals 9

    const-string v0, "files(id, name)"

    sget-object v1, Ld04;->i:Lokhttp3/OkHttpClient;

    const-string v1, "tag"

    invoke-static {v1}, Ljm1;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Ljm1;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "properties has { key="

    const-string v4, " and value="

    const-string v5, " }"

    invoke-static {v3, v1, v4, v2, v5}, Leq3;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lvr6;->INSTANCE:Lvr6;

    const-string v3, "GClient"

    const-string v4, "deleteTaggedBackups: Querying cloud for files tagged with "

    invoke-virtual {v4, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    invoke-static {}, Lqb1;->j()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lfu3;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lui1;

    move-result-object p0

    iget-object p1, p0, Lui1;->b:Ljava/lang/Exception;

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-nez p1, :cond_b

    const-string v3, "GClient"

    iget-object p1, p0, Lui1;->a:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const-string v4, "deleteTaggedBackups: Cloud files to be deleted = "

    invoke-static {p1, v4}, Lfz5;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    iget-object p1, p0, Lui1;->a:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p0, p0, Lui1;->a:Ljava/util/List;

    new-instance p1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p0, v2}, Lhl1;->G0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {p1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lpg1;

    iget-object v2, v2, Lpg1;->b:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    sget-object v3, Lvr6;->INSTANCE:Lvr6;

    const-string v4, "GClient"

    const-string v5, "deleteTaggedBackups: Deleting cloud files"

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    :try_start_0
    sget-object p0, Ld45;->b:Ld45;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ld45;->a()Lorg/swiftapps/swiftbackup/anonymous/MFirebaseUser;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/anonymous/MFirebaseUser;->isAnonymous()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    :cond_1
    move-object p0, v1

    :goto_1
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0, v2}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lkv2;->i:Lkv2;

    goto :goto_5

    :cond_2
    sget-object p0, Ltb1;->a:Ltb1;

    if-nez p0, :cond_4

    const-class p0, Lqb1;

    monitor-enter p0

    :try_start_1
    sget-object v2, Ltb1;->a:Ltb1;

    if-nez v2, :cond_3

    invoke-static {}, Lqb1;->f()Ldd1;

    move-result-object v2

    invoke-virtual {v2}, Ldd1;->getClient()Ltb1;

    move-result-object v2

    sput-object v2, Ltb1;->a:Ltb1;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_3

    :cond_3
    :goto_2
    monitor-exit p0

    goto :goto_4

    :goto_3
    monitor-exit p0

    throw p1

    :cond_4
    :goto_4
    sget-object p0, Ltb1;->a:Ltb1;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_5
    new-instance v2, Ljd1;

    invoke-static {p1}, Leq3;->p(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v2, p1}, Ljd1;-><init>(Ljava/util/List;)V

    invoke-virtual {p0, v2}, Ltb1;->b(Lzv1;)Lxh2;

    move-result-object p0

    invoke-virtual {p0}, Lxh2;->c()Ljq6;

    move-result-object p0

    invoke-virtual {p0}, Ljq6;->q()Z

    move-result p1

    if-nez p1, :cond_7

    const-string v4, "GClient"

    iget-object p1, p0, Ljq6;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Exception;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    :cond_5
    if-nez v1, :cond_6

    const-string v1, ""

    :cond_6
    const-string p1, "deleteTaggedBackups: "

    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    :cond_7
    invoke-virtual {p0}, Ljq6;->q()Z

    move-result p0

    if-eqz p0, :cond_9

    :cond_8
    const/4 v0, 0x1

    :cond_9
    if-eqz v0, :cond_a

    sget-object v1, Lvr6;->INSTANCE:Lvr6;

    const-string v2, "GClient"

    const-string v3, "deleteTaggedBackups: Successful"

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    :cond_a
    return v0

    :cond_b
    const-string v3, "GClient"

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    :cond_c
    if-nez v1, :cond_d

    const-string v1, ""

    :cond_d
    const-string p0, "deleteTaggedBackups:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    return v0
.end method

.method public final f()Lui1;
    .locals 3

    sget-object v0, Ld04;->i:Lokhttp3/OkHttpClient;

    invoke-static {}, Lqb1;->e()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ".cls ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljm1;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "name contains "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lqb1;->j()Ljava/lang/String;

    move-result-object v1

    const-string v2, "files(id, name, size)"

    invoke-virtual {p0, v2, v0, v1}, Lfu3;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lui1;

    move-result-object p0

    return-object p0
.end method

.method public final g()Ldd1;
    .locals 0

    iget-object p0, p0, Lfu3;->g:Ldd1;

    return-object p0
.end method

.method public final h()Ljava/lang/String;
    .locals 0

    const-string p0, "GClient"

    return-object p0
.end method

.method public final j()Lui1;
    .locals 3

    sget-object v0, Ld04;->i:Lokhttp3/OkHttpClient;

    invoke-static {}, Lqb1;->e()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ".msg ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljm1;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "name contains "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lqb1;->j()Ljava/lang/String;

    move-result-object v1

    const-string v2, "files(id, name, size)"

    invoke-virtual {p0, v2, v0, v1}, Lfu3;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lui1;

    move-result-object p0

    return-object p0
.end method

.method public final k()Lui1;
    .locals 3

    sget-object v0, Ld04;->i:Lokhttp3/OkHttpClient;

    const-string v0, ".wal"

    invoke-static {v0}, Ljm1;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "name contains "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lqb1;->j()Ljava/lang/String;

    move-result-object v1

    const-string v2, "files(id, name, size, createdTime, modifiedTime, thumbnailLink)"

    invoke-virtual {p0, v2, v0, v1}, Lfu3;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lui1;

    move-result-object p0

    return-object p0
.end method

.method public final l()Lui1;
    .locals 3

    sget-object v0, Ld04;->i:Lokhttp3/OkHttpClient;

    const-string v0, ".wfi"

    invoke-static {v0}, Ljm1;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "name contains "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lqb1;->j()Ljava/lang/String;

    move-result-object v1

    const-string v2, "files(id, name, size, createdTime, modifiedTime, thumbnailLink)"

    invoke-virtual {p0, v2, v0, v1}, Lfu3;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lui1;

    move-result-object p0

    return-object p0
.end method

.method public final m()Ljm1;
    .locals 4

    const-string v0, " in parents and trashed = false"

    :try_start_0
    invoke-static {}, Lqb1;->j()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-static {v1}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    if-eqz v1, :cond_1

    sget-object v2, Ld04;->i:Lokhttp3/OkHttpClient;

    invoke-static {v1}, Ljm1;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lfu3;->h:Ld04;

    const-string v1, "files(id, name, size, createdTime, modifiedTime, mimeType)"

    invoke-static {p0, v0, v1}, Ld04;->k(Ld04;Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-static {p0}, Log1;->b(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p0

    sget-object v0, Lqf1;->OPAQUE:Lqf1;

    invoke-static {p0, v0}, Lk55;->h(Ljava/util/ArrayList;Lqf1;)Ljm1;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, "Google Drive main folder id is not initialized"

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    new-instance v0, Lxa1;

    invoke-direct {v0, p0}, Lxa1;-><init>(Ljava/lang/Exception;)V

    return-object v0
.end method

.method public final n()Lorg/swiftapps/swiftbackup/cloud/model/CloudResult;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lfu3;->w(I)Lorg/swiftapps/swiftbackup/cloud/model/CloudResult;

    move-result-object p0

    return-object p0
.end method

.method public final o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 6

    const-string v0, "doQueryRest called"

    const-string v1, "GClient"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p3}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    sget-object v0, Ld04;->i:Lokhttp3/OkHttpClient;

    invoke-static {p3}, Ljm1;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v0, " in parents and trashed = false"

    invoke-virtual {p3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {p2}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, " and "

    invoke-static {p3, v0, p2}, Ldj7;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :cond_3
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "doQueryRest: Querying cloud with fields = "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", query = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lfu3;->h:Ld04;

    invoke-static {p0, p3, p1}, Ld04;->k(Ld04;Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :cond_4
    :goto_1
    sget-object v0, Lvr6;->INSTANCE:Lvr6;

    const/4 v4, 0x4

    const/4 v5, 0x0

    const-string v1, "GClient"

    const-string v2, "doQueryRest: Cloud main folder id is null! Clearing cloud connection."

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    invoke-static {}, Lqb1;->a()V

    invoke-static {}, Lqb1;->c()Ltb1;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ltb1;->a(Z)Lorg/swiftapps/swiftbackup/cloud/model/CloudResult;

    sget-object p0, Lov2;->a:Lov2;

    return-object p0
.end method

.method public final declared-synchronized p(Z)Lyz3;
    .locals 12

    const-string v0, "Main folder creation failed ("

    const-string v1, "Main folder created: "

    const-string v2, "Main folder already exists: "

    const-string v3, "getMainFolderRest(createIfNeeded: "

    monitor-enter p0

    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v3, p0, Lfu3;->g:Ldd1;

    invoke-virtual {v3}, Ldd1;->getMainCloudFolderName()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lfu3;->q(Lfu3;Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-static {v4}, Lel1;->S0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lyz3;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto/16 :goto_3

    :cond_0
    sget-object v5, Lvr6;->INSTANCE:Lvr6;

    const-string v7, "More than 1 main folders found!"

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lvr6;->w$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    invoke-static {v4}, Lel1;->S0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lyz3;

    invoke-static {v0, v4}, Lel1;->N0(ILjava/util/List;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {p0, p1, v0}, Lfu3;->s(Lyz3;Ljava/util/List;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v8, v0

    :try_start_2
    sget-object v5, Lvr6;->INSTANCE:Lvr6;

    const-string v7, "Error while merging folders"

    const/16 v10, 0x8

    const/4 v11, 0x0

    const/4 v9, 0x0

    invoke-static/range {v5 .. v11}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lvr6$a;ILjava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    monitor-exit p0

    return-object p1

    :cond_1
    if-nez p1, :cond_2

    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :cond_2
    :try_start_3
    const-string p1, "Main folder not found, Creating folder"

    invoke-static {v6, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lfu3;->h:Ld04;

    invoke-virtual {p1, v3}, Ld04;->c(Ljava/lang/String;)Lyz3;

    move-result-object p1

    iget-object v2, p1, Lyz3;->a:Ljava/lang/String;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_4

    :cond_3
    move-object v1, v0

    goto :goto_1

    :cond_4
    sget-object v5, Lvr6;->INSTANCE:Lvr6;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    goto :goto_2

    :goto_1
    sget-object v0, Lvr6;->INSTANCE:Lvr6;

    move-object v2, v1

    const-string v1, "GClient"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_2
    monitor-exit p0

    return-object p1

    :goto_3
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method

.method public final r(Ljava/lang/Exception;)Z
    .locals 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lvz3;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p1, Lvz3;

    iget p1, p1, Lvz3;->b:I

    const/16 v0, 0x191

    if-ne p1, v0, :cond_0

    invoke-virtual {p0, v1}, Lfu3;->w(I)Lorg/swiftapps/swiftbackup/cloud/model/CloudResult;

    move-result-object p0

    sget-object v0, Lvr6;->INSTANCE:Lvr6;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "handleUnauthorizedStatus: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x4

    const/4 v5, 0x0

    const-string v1, "GClient"

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    instance-of p0, p0, Lsi1;

    return p0

    :cond_0
    return v1
.end method

.method public final s(Lyz3;Ljava/util/List;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lvr6;->INSTANCE:Lvr6;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mergeFoldersRest() called with: mainFolder = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", duplicateFolders = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v8, p2

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x4

    const/4 v7, 0x0

    const-string v3, "GClient"

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    iget-object v2, v1, Lyz3;->a:Ljava/lang/String;

    if-nez v2, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lyz3;

    iget-object v5, v4, Lyz3;->a:Ljava/lang/String;

    if-nez v5, :cond_1

    goto :goto_0

    :cond_1
    sget-object v6, Lvr6;->INSTANCE:Lvr6;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Merging duplicate folder \'"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, "\' into original folder \'"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, "\'"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x4

    const/4 v11, 0x0

    const-string v13, "GClient: mergeFoldersRest"

    const/4 v9, 0x0

    move-object v7, v13

    invoke-static/range {v6 .. v11}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    const-string v7, "files(id, name, size)"

    const/4 v8, 0x0

    invoke-virtual {v0, v7, v8, v5}, Lfu3;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v10

    const-string v12, "Deleted "

    const-string v11, "Duplicate folder \'"

    iget-object v14, v0, Lfu3;->h:Ld04;

    if-eqz v10, :cond_2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, "\' is empty, deleting it."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v9, 0x0

    move-object v7, v13

    invoke-static/range {v6 .. v11}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    new-instance v7, Lju3;

    invoke-static {v5}, Lnc8;->I(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    new-instance v8, Ljd1;

    new-instance v9, Ljava/util/LinkedHashSet;

    invoke-direct {v9, v5}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v9}, Lel1;->v1(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5

    invoke-direct {v8, v5}, Ljd1;-><init>(Ljava/util/List;)V

    invoke-direct {v7, v14, v8}, Lju3;-><init>(Ld04;Lzv1;)V

    invoke-virtual {v7}, Lxh2;->c()Ljq6;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    move-object v7, v13

    invoke-static/range {v6 .. v11}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    goto/16 :goto_0

    :cond_2
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lyz3;

    iget-object v9, v9, Lyz3;->a:Ljava/lang/String;

    if-eqz v9, :cond_3

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v10, Lokhttp3/Request$Builder;

    invoke-direct {v10}, Lokhttp3/Request$Builder;-><init>()V

    const-string v15, "/drive/v3/files/"

    invoke-virtual {v15, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget-object v15, v14, Ld04;->d:Ljava/lang/String;

    invoke-static {v15, v9}, Ld04;->u(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl;

    move-result-object v9

    invoke-virtual {v9}, Lokhttp3/HttpUrl;->g()Lokhttp3/HttpUrl$Builder;

    move-result-object v9

    const-string v15, "addParents"

    invoke-virtual {v9, v15, v2}, Lokhttp3/HttpUrl$Builder;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v15, "removeParents"

    invoke-virtual {v9, v15, v5}, Lokhttp3/HttpUrl$Builder;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v15, "fields"

    const-string v8, "id"

    invoke-virtual {v9, v15, v8}, Lokhttp3/HttpUrl$Builder;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v8, "supportsAllDrives"

    const-string v15, "true"

    invoke-virtual {v9, v8, v15}, Lokhttp3/HttpUrl$Builder;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9}, Lokhttp3/HttpUrl$Builder;->e()Lokhttp3/HttpUrl;

    move-result-object v8

    iput-object v8, v10, Lokhttp3/Request$Builder;->a:Lokhttp3/HttpUrl;

    new-instance v8, Lfl4;

    invoke-direct {v8}, Lfl4;-><init>()V

    sget-object v9, Lokhttp3/RequestBody;->a:Lokhttp3/RequestBody$Companion$toRequestBody$1;

    invoke-virtual {v8}, Lqj4;->toString()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ld04;->j:Lokhttp3/MediaType;

    invoke-static {v8, v9}, Lokhttp3/RequestBody$Companion;->a(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody$Companion$toRequestBody$3;

    move-result-object v8

    const-string v9, "PATCH"

    invoke-virtual {v10, v9, v8}, Lokhttp3/Request$Builder;->c(Ljava/lang/String;Lokhttp3/RequestBody;)V

    new-instance v8, Lokhttp3/Request;

    invoke-direct {v8, v10}, Lokhttp3/Request;-><init>(Lokhttp3/Request$Builder;)V

    invoke-virtual {v14, v8}, Ld04;->e(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v8

    invoke-virtual {v8}, Lokhttp3/Response;->close()V

    :cond_3
    const/4 v8, 0x0

    goto :goto_1

    :cond_4
    invoke-virtual {v0, v7, v8, v5}, Lfu3;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_5

    move-object v7, v12

    sget-object v12, Lvr6;->INSTANCE:Lvr6;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, "\' cleaned, deleting it."

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/16 v16, 0x4

    const/16 v17, 0x0

    const/4 v15, 0x0

    move-object/from16 v18, v14

    move-object v14, v6

    move-object/from16 v6, v18

    invoke-static/range {v12 .. v17}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    new-instance v8, Lju3;

    invoke-static {v5}, Lnc8;->I(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    new-instance v9, Ljd1;

    new-instance v10, Ljava/util/LinkedHashSet;

    invoke-direct {v10, v5}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v10}, Lel1;->v1(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5

    invoke-direct {v9, v5}, Ljd1;-><init>(Ljava/util/List;)V

    invoke-direct {v8, v6, v9}, Lju3;-><init>(Ld04;Lzv1;)V

    invoke-virtual {v8}, Lxh2;->c()Ljq6;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static/range {v12 .. v17}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    goto/16 :goto_0

    :cond_5
    sget-object v12, Lvr6;->INSTANCE:Lvr6;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Failed moving "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " files from duplicate folder \'"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "\'!"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    const/16 v16, 0x4

    const/16 v17, 0x0

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    goto/16 :goto_0

    :cond_6
    :goto_2
    return-void
.end method

.method public final t(Ljava/lang/String;Z)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Ld45;->b:Ld45;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ld45;->a()Lorg/swiftapps/swiftbackup/anonymous/MFirebaseUser;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_15

    invoke-virtual {v2}, Lorg/swiftapps/swiftbackup/anonymous/MFirebaseUser;->getEmail()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    invoke-static {v2, v1, v4}, Luq7;->P(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object v4, v0, Lfu3;->g:Ldd1;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lre3;->a:Lzc2;

    invoke-static {v4, v2}, Lqb1;->h(Ldd1;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lre3;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4, v1}, Lqb1;->h(Ldd1;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lre3;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ldw;

    const/4 v7, 0x2

    invoke-direct {v6, v7, v2, v1, v0}, Ldw;-><init>(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v2, Ldq;

    const/4 v7, 0x6

    invoke-direct {v2, v7}, Ldq;-><init>(I)V

    sget-object v7, Ljf1;->i:Ljf1;

    sget-object v8, Lkf1;->i:Lkf1;

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    sget-object v10, Lse3;->a:Lse3;

    sget-object v11, Lte3;->a:Lte3;

    if-eqz v9, :cond_1

    goto/16 :goto_1

    :cond_1
    invoke-virtual {v2, v4}, Ldq;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lw13;

    instance-of v12, v9, Llf1;

    if-eqz v12, :cond_2

    goto :goto_0

    :cond_2
    instance-of v12, v9, Lmf1;

    if-eqz v12, :cond_3

    check-cast v9, Lmf1;

    iget-boolean v9, v9, Lmf1;->g:Z

    if-eqz v9, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v2, v5}, Ldq;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lw13;

    instance-of v9, v2, Llf1;

    if-eqz v9, :cond_4

    goto :goto_0

    :cond_4
    instance-of v9, v2, Lmf1;

    if-eqz v9, :cond_b

    check-cast v2, Lmf1;

    iget-boolean v9, v2, Lmf1;->g:Z

    if-nez v9, :cond_5

    goto :goto_1

    :cond_5
    iget-object v2, v2, Lmf1;->h:Ljava/lang/Object;

    if-nez v2, :cond_6

    goto :goto_1

    :cond_6
    invoke-virtual {v6, v2}, Ldw;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-nez v6, :cond_7

    goto :goto_1

    :cond_7
    invoke-static {}, Lre3;->k()Lzc2;

    move-result-object v6

    const-string v9, "cloud_v1"

    invoke-virtual {v6, v9}, Lzc2;->d(Ljava/lang/String;)Lzc2;

    move-result-object v6

    invoke-virtual {v6, v4}, Lzc2;->d(Ljava/lang/String;)Lzc2;

    move-result-object v6

    new-instance v9, Lox;

    const/16 v12, 0xc

    invoke-direct {v9, v2, v12}, Lox;-><init>(Ljava/lang/Object;I)V

    invoke-static {v6, v9}, Lcf3;->b(Lzc2;Lmt3;)Lve3;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    new-instance v6, Lif1;

    invoke-direct {v6, v2}, Lif1;-><init>(Ljava/lang/Object;)V

    goto :goto_2

    :cond_8
    invoke-virtual {v6, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    goto :goto_1

    :cond_9
    instance-of v2, v6, Lue3;

    if-eqz v2, :cond_a

    :goto_0
    move-object v6, v7

    goto :goto_2

    :cond_a
    invoke-static {}, Lq;->j()V

    return-void

    :cond_b
    :goto_1
    move-object v6, v8

    :goto_2
    instance-of v2, v6, Lif1;

    if-eqz v2, :cond_12

    sget-object v12, Lvr6;->INSTANCE:Lvr6;

    const/16 v16, 0x4

    const/16 v17, 0x0

    const-string v13, "GClient"

    const-string v14, "Migrated Google Drive backup metadata after account email change"

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    check-cast v6, Lif1;

    iget-object v2, v6, Lif1;->i:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5}, Lre3;->e(Ljava/lang/String;)Lzc2;

    move-result-object v5

    new-instance v6, Lhj;

    const/16 v7, 0xf

    invoke-direct {v6, v2, v7}, Lhj;-><init>(Ljava/lang/Object;I)V

    invoke-static {v5, v6}, Lcf3;->b(Lzc2;Lmt3;)Lve3;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    const/16 v16, 0x4

    const/16 v17, 0x0

    const-string v13, "GClient"

    const-string v14, "Deleted old Google Drive backup metadata after account email change"

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    return-void

    :cond_c
    invoke-virtual {v5, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_10

    const/16 v16, 0x4

    const/16 v17, 0x0

    const-string v13, "GClient"

    const-string v14, "Skipped old Google Drive backup metadata cleanup because source changed during migration"

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Lvr6;->w$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    invoke-static {v4}, Lre3;->e(Ljava/lang/String;)Lzc2;

    move-result-object v4

    new-instance v5, Lhj;

    invoke-direct {v5, v2, v7}, Lhj;-><init>(Ljava/lang/Object;I)V

    invoke-static {v4, v5}, Lcf3;->b(Lzc2;Lmt3;)Lve3;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    const/16 v16, 0x4

    const/16 v17, 0x0

    const-string v13, "GClient"

    const-string v14, "Rolled back Google Drive backup metadata migration because source changed during migration"

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Lvr6;->w$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    if-eqz p2, :cond_14

    const/16 v16, 0x4

    const/16 v17, 0x0

    const-string v13, "GClient"

    const-string v14, "Retrying Google Drive backup metadata migration after source changed"

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    invoke-virtual {v0, v1, v3}, Lfu3;->t(Ljava/lang/String;Z)V

    return-void

    :cond_d
    invoke-virtual {v2, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/16 v16, 0x4

    const/16 v17, 0x0

    const-string v13, "GClient"

    const-string v14, "Skipped Google Drive backup metadata migration rollback because destination changed"

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Lvr6;->w$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    return-void

    :cond_e
    instance-of v0, v2, Lue3;

    if-eqz v0, :cond_f

    check-cast v2, Lue3;

    iget-object v0, v2, Lue3;->a:Lwc2;

    iget-object v0, v0, Lwc2;->b:Ljava/lang/String;

    const-string v1, "Unable to roll back Google Drive backup metadata migration after source changed: "

    invoke-static {v1, v0}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/16 v16, 0x4

    const/16 v17, 0x0

    const-string v13, "GClient"

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Lvr6;->w$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    return-void

    :cond_f
    invoke-static {}, Lq;->j()V

    return-void

    :cond_10
    instance-of v0, v5, Lue3;

    if-eqz v0, :cond_11

    check-cast v5, Lue3;

    iget-object v0, v5, Lue3;->a:Lwc2;

    iget-object v0, v0, Lwc2;->b:Ljava/lang/String;

    const-string v1, "Unable to delete old Google Drive backup metadata after account email change: "

    invoke-static {v1, v0}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/16 v16, 0x4

    const/16 v17, 0x0

    const-string v13, "GClient"

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Lvr6;->w$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    return-void

    :cond_11
    invoke-static {}, Lq;->j()V

    return-void

    :cond_12
    invoke-virtual {v6, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    sget-object v1, Lvr6;->INSTANCE:Lvr6;

    const/4 v5, 0x4

    const/4 v6, 0x0

    const-string v2, "GClient"

    const-string v3, "Unable to migrate Google Drive backup metadata after account email change"

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lvr6;->w$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    return-void

    :cond_13
    invoke-static {}, Lq;->j()V

    :cond_14
    :goto_3
    return-void

    :cond_15
    const-string v0, "System.exit returned normally, while it was supposed to halt JVM."

    invoke-static {v3, v0}, Ldj7;->f(ILjava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public final u()Z
    .locals 29

    move-object/from16 v1, p0

    sget-object v0, Lorg/swiftapps/swiftbackup/common/V;->INSTANCE:Lorg/swiftapps/swiftbackup/common/V;

    invoke-virtual {v0}, Lorg/swiftapps/swiftbackup/common/V;->getG()Z

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v10, 0x0

    if-eqz v0, :cond_0

    goto/16 :goto_6

    :cond_0
    sget-object v0, Llz3;->d:Llz3;

    sget-object v4, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v4

    sget v5, Lmz3;->a:I

    invoke-virtual {v0, v4, v5}, Lmz3;->c(Landroid/content/Context;I)I

    move-result v0

    if-nez v0, :cond_4

    invoke-static {}, Lhz3;->a()Landroid/accounts/Account;

    move-result-object v4

    if-nez v4, :cond_1

    sget-object v11, Lvr6;->INSTANCE:Lvr6;

    const-string v12, "GClient"

    const-string v13, "Failed to refresh Google Drive GMS access token: signed-in Google account is missing"

    const/4 v15, 0x4

    const/16 v16, 0x0

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    goto/16 :goto_12

    :cond_1
    iget-object v0, v1, Lfu3;->i:Ljava/lang/String;

    if-eqz v0, :cond_3

    invoke-static {v0}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_0

    :cond_2
    move-object v0, v10

    :goto_0
    if-eqz v0, :cond_3

    :try_start_0
    sget-object v5, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v0}, Lsz3;->a(Landroid/content/Context;Ljava/lang/String;)V

    sget-object v0, Lbe8;->a:Lbe8;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    new-instance v5, Lbn6;

    invoke-direct {v5, v0}, Lbn6;-><init>(Ljava/lang/Throwable;)V

    move-object v0, v5

    :goto_1
    invoke-static {v0}, Len6;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v14

    if-eqz v14, :cond_3

    sget-object v11, Lvr6;->INSTANCE:Lvr6;

    const-string v12, "GClient"

    const-string v13, "Failed to clear stale Google Drive token"

    const/16 v16, 0x8

    const/16 v17, 0x0

    const/4 v15, 0x0

    invoke-static/range {v11 .. v17}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lvr6$a;ILjava/lang/Object;)V

    :cond_3
    :try_start_1
    sget-object v0, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v4}, Lsz3;->b(Landroid/content/Context;Landroid/accounts/Account;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v0, v1, Lfu3;->i:Ljava/lang/String;

    invoke-static {v0}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_1
    .catch Lcom/google/android/gms/auth/UserRecoverableAuthException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Lrz3; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    xor-int/lit8 v3, v0, 0x1

    goto/16 :goto_12

    :catch_0
    move-exception v0

    move-object v14, v0

    goto :goto_2

    :catch_1
    move-exception v0

    move-object v14, v0

    goto :goto_3

    :catch_2
    move-exception v0

    move-object v14, v0

    goto :goto_4

    :catch_3
    move-exception v0

    goto :goto_5

    :goto_2
    sget-object v11, Lvr6;->INSTANCE:Lvr6;

    const-string v12, "GClient"

    const-string v13, "Failed to refresh Google Drive GMS access token"

    const/16 v16, 0x8

    const/16 v17, 0x0

    const/4 v15, 0x0

    invoke-static/range {v11 .. v17}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lvr6$a;ILjava/lang/Object;)V

    iput-object v10, v1, Lfu3;->i:Ljava/lang/String;

    goto/16 :goto_12

    :goto_3
    sget-object v11, Lvr6;->INSTANCE:Lvr6;

    const-string v12, "GClient"

    const-string v13, "Failed to refresh Google Drive GMS access token"

    const/16 v16, 0x8

    const/16 v17, 0x0

    const/4 v15, 0x0

    invoke-static/range {v11 .. v17}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lvr6$a;ILjava/lang/Object;)V

    iput-object v10, v1, Lfu3;->i:Ljava/lang/String;

    goto/16 :goto_12

    :goto_4
    sget-object v11, Lvr6;->INSTANCE:Lvr6;

    const-string v12, "GClient"

    const-string v13, "Failed to refresh Google Drive GMS access token"

    const/16 v16, 0x8

    const/16 v17, 0x0

    const/4 v15, 0x0

    invoke-static/range {v11 .. v17}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lvr6$a;ILjava/lang/Object;)V

    iput-object v10, v1, Lfu3;->i:Ljava/lang/String;

    goto/16 :goto_12

    :goto_5
    iput-object v10, v1, Lfu3;->i:Ljava/lang/String;

    throw v0

    :cond_4
    :goto_6
    sget-object v0, Lgn5;->a:Ljava/lang/String;

    sget-object v4, Lvr6;->INSTANCE:Lvr6;

    const-string v5, "NoGmsClient"

    const-string v6, "refreshToken"

    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    const-string v0, "nogms_auth_state"

    const/4 v1, 0x0

    :try_start_2
    sget-object v4, Lcz4;->f:Landroid/content/SharedPreferences;

    if-eqz v4, :cond_5

    invoke-interface {v4, v0, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    :cond_5
    const-string v0, "prefs"

    invoke-static {v0}, Lpe4;->F(Ljava/lang/String;)V

    throw v1
    :try_end_2
    .catch Ljava/lang/ClassCastException; {:try_start_2 .. :try_end_2} :catch_4

    :catch_4
    move-object v0, v10

    :goto_7
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_6

    goto/16 :goto_a

    :cond_6
    const-string v4, "jsonStr cannot be null or empty"

    invoke-static {v0, v4}, Ljb9;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "lastRegistrationResponse"

    const-string v5, "configuration"

    const-string v6, "request"

    const-string v7, "additionalParameters"

    const-string v8, "mLastTokenResponse"

    const-string v9, "lastAuthorizationResponse"

    const-string v11, "mAuthorizationException"

    const-string v12, "json cannot be null"

    new-instance v13, Lf80;

    invoke-direct {v13}, Lf80;-><init>()V

    const-string v14, "refreshToken"

    invoke-static {v4, v14}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lf80;->a:Ljava/lang/Object;

    const-string v15, "scope"

    invoke-static {v4, v15}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v13, Lf80;->b:Ljava/lang/Object;

    const-string v1, "config"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_7

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v1}, Ll90;->e(Lorg/json/JSONObject;)Ll90;

    move-result-object v1

    iput-object v1, v13, Lf80;->c:Ljava/lang/Object;

    :cond_7
    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v1}, Lz80;->f(Lorg/json/JSONObject;)Lz80;

    move-result-object v1

    iput-object v1, v13, Lf80;->g:Ljava/lang/Object;

    :cond_8
    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v1}, Lg90;->K(Lorg/json/JSONObject;)Lg90;

    move-result-object v1

    iput-object v1, v13, Lf80;->d:Ljava/lang/Object;

    :cond_9
    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    sget-object v8, Ln58;->i:Ljava/util/HashSet;

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_a

    new-instance v16, Ln58;

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    sget-object v9, Ll58;->k:Ljava/util/Set;

    const-string v9, "json object cannot be null"

    invoke-static {v8, v9}, Ljb9;->j(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v17, Ll58;

    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    invoke-static {v9}, Ll90;->e(Lorg/json/JSONObject;)Ll90;

    move-result-object v18

    const-string v9, "clientId"

    invoke-static {v8, v9}, Ljm1;->t(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const-string v9, "nonce"

    invoke-static {v8, v9}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    const-string v9, "grantType"

    invoke-static {v8, v9}, Ljm1;->t(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    const-string v9, "redirectUri"

    invoke-static {v8, v9}, Ljm1;->y(Lorg/json/JSONObject;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v22

    invoke-static {v8, v15}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    const-string v9, "authorizationCode"

    invoke-static {v8, v9}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    invoke-static {v8, v14}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const-string v9, "codeVerifier"

    invoke-static {v8, v9}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    invoke-static {v8, v7}, Ljm1;->w(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/LinkedHashMap;

    move-result-object v27

    invoke-direct/range {v17 .. v27}, Ll58;-><init>(Ll90;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    const-string v8, "token_type"

    invoke-static {v1, v8}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    const-string v8, "access_token"

    invoke-static {v1, v8}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const-string v8, "expires_at"

    invoke-static {v1, v8}, Ljm1;->p(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v20

    const-string v8, "id_token"

    invoke-static {v1, v8}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    const-string v8, "refresh_token"

    invoke-static {v1, v8}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    invoke-static {v1, v15}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    invoke-static {v1, v7}, Ljm1;->w(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/LinkedHashMap;

    move-result-object v24

    invoke-direct/range {v16 .. v24}, Ln58;-><init>(Ll58;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    move-object/from16 v1, v16

    iput-object v1, v13, Lf80;->e:Ljava/lang/Object;

    goto :goto_8

    :cond_a
    const-string v0, "token request not provided and not found in JSON"

    invoke-static {v0}, Lc6;->f(Ljava/lang/String;)V

    return v3

    :cond_b
    :goto_8
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    sget v1, Lfi6;->j:I

    const-string v1, "token_endpoint_auth_method"

    invoke-static {v0, v12}, Ljb9;->j(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_f

    new-instance v14, Lfi6;

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    sget v6, Lei6;->j:I

    const-string v6, "json must not be null"

    invoke-static {v4, v6}, Ljb9;->j(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v15, Lei6;

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v5}, Ll90;->e(Lorg/json/JSONObject;)Ll90;

    move-result-object v16

    const-string v5, "redirect_uris"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_e

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    if-eqz v5, :cond_c

    move v8, v3

    :goto_9
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_c

    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_9

    :cond_c
    const-string v5, "response_types"

    invoke-static {v4, v5}, Ljm1;->v(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v18

    const-string v5, "grant_types"

    invoke-static {v4, v5}, Ljm1;->v(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v19

    const-string v5, "subject_type"

    invoke-static {v4, v5}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    const-string v5, "jwks_uri"

    invoke-static {v4, v5}, Ljm1;->y(Lorg/json/JSONObject;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v21

    const-string v5, "jwks"

    invoke-static {v4, v5}, Ljm1;->o(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v22

    invoke-static {v4, v1}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    invoke-static {v4, v7}, Ljm1;->w(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/LinkedHashMap;

    move-result-object v24

    move-object/from16 v17, v6

    invoke-direct/range {v15 .. v24}, Lei6;-><init>(Ll90;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;Landroid/net/Uri;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/LinkedHashMap;)V

    const-string v4, "client_id"

    invoke-static {v0, v4}, Ljm1;->t(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    const-string v4, "client_id_issued_at"

    invoke-static {v0, v4}, Ljm1;->p(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v17

    const-string v4, "client_secret"

    invoke-static {v0, v4}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    const-string v4, "client_secret_expires_at"

    invoke-static {v0, v4}, Ljm1;->p(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v19

    const-string v4, "registration_access_token"

    invoke-static {v0, v4}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    const-string v4, "registration_client_uri"

    invoke-static {v0, v4}, Ljm1;->y(Lorg/json/JSONObject;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v21

    invoke-static {v0, v1}, Ljm1;->u(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    invoke-static {v0, v7}, Ljm1;->w(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/LinkedHashMap;

    move-result-object v23

    invoke-direct/range {v14 .. v23}, Lfi6;-><init>(Lei6;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/util/LinkedHashMap;)V

    iput-object v14, v13, Lf80;->f:Ljava/lang/Object;

    :cond_d
    move-object v0, v13

    goto :goto_b

    :cond_e
    new-instance v0, Lorg/json/JSONException;

    const-string v1, "field \"redirect_uris\" not found in json object"

    invoke-direct {v0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_f
    const-string v0, "registration request not found in JSON"

    invoke-static {v0}, Lc6;->f(Ljava/lang/String;)V

    return v3

    :cond_10
    :goto_a
    move-object v0, v10

    :goto_b
    if-nez v0, :cond_11

    sget-object v4, Lvr6;->INSTANCE:Lvr6;

    const-string v5, "NoGmsClient"

    const-string v6, "refreshNoGmsToken: Null auth state!"

    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    goto/16 :goto_12

    :cond_11
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-instance v2, Lih6;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    new-instance v15, Lk90;

    sget-object v4, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v15, v4}, Lk90;-><init>(Landroid/content/Context;)V

    new-instance v4, Lcn5;

    invoke-direct {v4, v2, v0, v1}, Lcn5;-><init>(Lih6;Lf80;Ljava/util/concurrent/CountDownLatch;)V

    sget-object v5, Lq34;->d:Lq34;

    sget-object v6, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    const-string v7, "additional params cannot be null"

    invoke-static {v6, v7}, Ljb9;->j(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v7, v0, Lf80;->g:Ljava/lang/Object;

    check-cast v7, Lz80;

    if-eqz v7, :cond_13

    :cond_12
    const/4 v8, 0x0

    goto :goto_c

    :cond_13
    iget-object v8, v0, Lf80;->e:Ljava/lang/Object;

    check-cast v8, Ln58;

    if-eqz v8, :cond_14

    iget-object v9, v8, Ln58;->c:Ljava/lang/String;

    if-eqz v9, :cond_14

    iget-object v8, v8, Ln58;->d:Ljava/lang/Long;

    goto :goto_c

    :cond_14
    iget-object v8, v0, Lf80;->d:Ljava/lang/Object;

    check-cast v8, Lg90;

    if-eqz v8, :cond_12

    iget-object v9, v8, Lg90;->A:Ljava/lang/String;

    if-eqz v9, :cond_12

    iget-object v8, v8, Lg90;->B:Ljava/lang/Long;

    :goto_c
    if-nez v8, :cond_15

    invoke-virtual {v0}, Lf80;->a()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_1f

    goto :goto_e

    :cond_15
    if-eqz v7, :cond_17

    :cond_16
    const/4 v7, 0x0

    goto :goto_d

    :cond_17
    iget-object v7, v0, Lf80;->e:Ljava/lang/Object;

    check-cast v7, Ln58;

    if-eqz v7, :cond_18

    iget-object v8, v7, Ln58;->c:Ljava/lang/String;

    if-eqz v8, :cond_18

    iget-object v7, v7, Ln58;->d:Ljava/lang/Long;

    goto :goto_d

    :cond_18
    iget-object v7, v0, Lf80;->d:Ljava/lang/Object;

    check-cast v7, Lg90;

    if-eqz v7, :cond_16

    iget-object v8, v7, Lg90;->A:Ljava/lang/String;

    if-eqz v8, :cond_16

    iget-object v7, v7, Lg90;->B:Ljava/lang/Long;

    :goto_d
    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    const-wide/32 v13, 0xea60

    add-long/2addr v11, v13

    cmp-long v7, v7, v11

    if-gtz v7, :cond_1f

    :goto_e
    iget-object v7, v0, Lf80;->a:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_19

    sget-object v0, Lw80;->b:Lz80;

    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v5, "No refresh token available and token have expired"

    invoke-direct {v3, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v3}, Lz80;->g(Lz80;Ljava/lang/Exception;)Lz80;

    move-result-object v0

    invoke-virtual {v4, v10, v10, v0}, Lcn5;->a(Ljava/lang/String;Ljava/lang/String;Lz80;)V

    goto/16 :goto_11

    :cond_19
    iget-object v7, v0, Lf80;->h:Ljava/lang/Object;

    monitor-enter v7

    :try_start_3
    iget-object v8, v0, Lf80;->i:Ljava/io/Serializable;

    check-cast v8, Ljava/util/ArrayList;

    if-eqz v8, :cond_1a

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v7

    goto/16 :goto_11

    :catchall_1
    move-exception v0

    goto/16 :goto_f

    :cond_1a
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iput-object v8, v0, Lf80;->i:Ljava/io/Serializable;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    iget-object v4, v0, Lf80;->a:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_1e

    iget-object v4, v0, Lf80;->d:Ljava/lang/Object;

    check-cast v4, Lg90;

    if-eqz v4, :cond_1d

    iget-object v3, v4, Lg90;->w:Le90;

    move-object v4, v5

    iget-object v5, v3, Le90;->a:Ll90;

    iget-object v3, v3, Le90;->b:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v7, "clientId cannot be null or empty"

    invoke-static {v3, v7}, Ljb9;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v8, "refresh_token"

    const-string v7, "grantType cannot be null or empty"

    invoke-static {v8, v7}, Ljb9;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1c

    iget-object v7, v0, Lf80;->a:Ljava/lang/Object;

    move-object v12, v7

    check-cast v12, Ljava/lang/String;

    if-eqz v12, :cond_1b

    const-string v7, "refresh token cannot be empty if defined"

    invoke-static {v12, v7}, Ljb9;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1b
    sget-object v7, Ll58;->k:Ljava/util/Set;

    invoke-static {v6, v7}, Lji8;->e(Ljava/util/Map;Ljava/util/Set;)Ljava/util/Map;

    move-result-object v6

    const-string v7, "refresh token must be specified for grant_type = refresh_token"

    invoke-static {v12, v7}, Ljb9;->j(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v7, v4

    new-instance v4, Ll58;

    invoke-static {v6}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v14

    move-object v6, v7

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    move-object/from16 v28, v6

    move-object v6, v3

    move-object/from16 v3, v28

    invoke-direct/range {v4 .. v14}, Ll58;-><init>(Ll90;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    new-instance v5, Lz28;

    const/4 v6, 0x6

    invoke-direct {v5, v0, v6}, Lz28;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v15, v4, v3, v5}, Lk90;->c(Ll58;Lt91;Lj90;)V

    goto :goto_11

    :cond_1c
    throw v10

    :cond_1d
    const-string v0, "No authorization configuration available for refresh request"

    invoke-static {v0}, Ll0;->e(Ljava/lang/String;)V

    return v3

    :cond_1e
    const-string v0, "No refresh token available for refresh request"

    invoke-static {v0}, Ll0;->e(Ljava/lang/String;)V

    return v3

    :goto_f
    :try_start_4
    monitor-exit v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0

    :cond_1f
    invoke-virtual {v0}, Lf80;->a()Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Lf80;->g:Ljava/lang/Object;

    check-cast v5, Lz80;

    if-eqz v5, :cond_21

    :cond_20
    const/4 v0, 0x0

    goto :goto_10

    :cond_21
    iget-object v5, v0, Lf80;->e:Ljava/lang/Object;

    check-cast v5, Ln58;

    if-eqz v5, :cond_22

    iget-object v5, v5, Ln58;->e:Ljava/lang/String;

    if-eqz v5, :cond_22

    move-object v0, v5

    goto :goto_10

    :cond_22
    iget-object v0, v0, Lf80;->d:Ljava/lang/Object;

    check-cast v0, Lg90;

    if-eqz v0, :cond_20

    iget-object v0, v0, Lg90;->C:Ljava/lang/String;

    :goto_10
    invoke-virtual {v4, v3, v0, v10}, Lcn5;->a(Ljava/lang/String;Ljava/lang/String;Lz80;)V

    :goto_11
    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->await()V

    iget-boolean v3, v2, Lih6;->a:Z

    :goto_12
    return v3
.end method

.method public final v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lui1;
    .locals 9

    const-string v1, "GClient"

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, Lfu3;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p0, v0

    const-string p1, "searchRest: "

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    instance-of p1, p0, Lvz3;

    if-eqz p1, :cond_0

    sget-object v3, Lvr6;->INSTANCE:Lvr6;

    move-object v0, p0

    check-cast v0, Lvz3;

    invoke-static {v0}, Lrs9;->w(Lvz3;)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x4

    const/4 v8, 0x0

    const-string v4, "GClient"

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "searchRest: Total drive files = "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    sget-object p1, Lov2;->a:Lov2;

    goto :goto_1

    :cond_1
    invoke-static {v2}, Log1;->b(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p1

    :goto_1
    new-instance p2, Lui1;

    invoke-direct {p2, p0, p1}, Lui1;-><init>(Ljava/lang/Exception;Ljava/util/List;)V

    return-object p2
.end method

.method public final w(I)Lorg/swiftapps/swiftbackup/cloud/model/CloudResult;
    .locals 14

    const-string v0, "GClient"

    const-string v1, "startCheckAccessRest()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lai8;->i(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object p0, Lqi1;->a:Lqi1;

    return-object p0

    :cond_0
    invoke-static {}, Lqb1;->j()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Error: "

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {}, Lqb1;->j()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_2
    :goto_0
    :try_start_0
    invoke-virtual {p0, v3}, Lfu3;->p(Z)Lyz3;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, v0, Lyz3;->a:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/VerifyError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    move-object v7, v0

    goto :goto_2

    :catch_1
    move-exception v0

    move-object p0, v0

    goto/16 :goto_c

    :cond_3
    :goto_1
    move-object v0, v2

    goto :goto_3

    :goto_2
    sget-object v0, Lnf1;->a:Lai6;

    instance-of v0, v7, Lcom/google/android/gms/auth/UserRecoverableAuthException;

    if-nez v0, :cond_e

    instance-of v0, v7, Lt04;

    if-eqz v0, :cond_4

    goto/16 :goto_b

    :cond_4
    sget-object v4, Lvr6;->INSTANCE:Lvr6;

    const/16 v9, 0x8

    const/4 v10, 0x0

    const-string v5, "GClient"

    const-string v6, "getMainFolderRest(createIfNeeded: true)"

    const/4 v8, 0x0

    invoke-static/range {v4 .. v10}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lvr6$a;ILjava/lang/Object;)V

    instance-of v0, v7, Lvz3;

    if-eqz v0, :cond_3

    check-cast v7, Lvz3;

    invoke-static {v7}, Lrs9;->w(Lvz3;)Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x4

    const/4 v13, 0x0

    const-string v9, "GClient"

    const/4 v11, 0x0

    move-object v8, v4

    invoke-static/range {v8 .. v13}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    goto :goto_1

    :goto_3
    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_a

    :cond_5
    invoke-static {v0}, Lqb1;->s(Ljava/lang/String;)V

    :try_start_1
    iget-object v0, p0, Lfu3;->h:Ld04;

    invoke-virtual {v0}, Ld04;->h()Ltz3;

    move-result-object v0

    iget-object v4, v0, Ltz3;->a:La04;

    new-instance v5, Lni1;

    if-eqz v4, :cond_6

    iget-object v6, v4, La04;->a:Ljava/lang/Long;

    goto :goto_4

    :cond_6
    move-object v6, v2

    :goto_4
    if-eqz v4, :cond_7

    iget-object v4, v4, La04;->b:Ljava/lang/Long;

    goto :goto_5

    :cond_7
    move-object v4, v2

    :goto_5
    invoke-direct {v5, v6, v4}, Lni1;-><init>(Ljava/lang/Long;Ljava/lang/Long;)V

    iget-object v0, v0, Ltz3;->b:Ljava/lang/String;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_8

    invoke-static {v0}, Lqb1;->q(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v3}, Lfu3;->t(Ljava/lang/String;Z)V

    new-instance v4, Lsi1;

    invoke-direct {v4, v5, v0}, Lsi1;-><init>(Lni1;Ljava/lang/String;)V

    return-object v4

    :catch_2
    move-exception v0

    move-object v7, v0

    goto :goto_6

    :catch_3
    move-exception v0

    move-object p0, v0

    goto/16 :goto_9

    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v4, "Email address not received to uniquely identify the cloud drive!"

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Ljava/lang/VerifyError; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    :goto_6
    sget-object v8, Lvr6;->INSTANCE:Lvr6;

    const/16 v9, 0x8

    const/4 v10, 0x0

    const-string v5, "GClient"

    const-string v6, "startCheckAccessRest: Error while checking access"

    move-object v4, v8

    const/4 v8, 0x0

    invoke-static/range {v4 .. v10}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lvr6$a;ILjava/lang/Object;)V

    move-object v8, v4

    instance-of v0, v7, Lvz3;

    if-eqz v0, :cond_9

    move-object v1, v7

    check-cast v1, Lvz3;

    invoke-static {v1}, Lrs9;->w(Lvz3;)Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x4

    const/4 v13, 0x0

    const-string v9, "GClient"

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    :cond_9
    if-eqz v0, :cond_b

    move-object v0, v7

    check-cast v0, Lvz3;

    iget v0, v0, Lvz3;->b:I

    const/16 v1, 0x191

    if-ne v0, v1, :cond_b

    const/4 v12, 0x4

    const/4 v13, 0x0

    const-string v9, "GClient"

    const-string v10, "Retrying authentication"

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    if-ge p1, v3, :cond_a

    invoke-virtual {p0}, Lfu3;->u()Z

    move-result v0

    if-eqz v0, :cond_a

    add-int/2addr p1, v3

    invoke-virtual {p0, p1}, Lfu3;->w(I)Lorg/swiftapps/swiftbackup/cloud/model/CloudResult;

    move-result-object p0

    goto :goto_7

    :cond_a
    new-instance p0, Lti1;

    invoke-direct {p0, v7}, Lti1;-><init>(Ljava/lang/Exception;)V

    :goto_7
    return-object p0

    :cond_b
    instance-of p0, v7, Lcom/google/android/gms/auth/UserRecoverableAuthException;

    if-eqz p0, :cond_c

    new-instance p0, Loi1;

    invoke-direct {p0, v7, v3}, Loi1;-><init>(Ljava/lang/Exception;Z)V

    goto :goto_8

    :cond_c
    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x4

    const/4 v13, 0x0

    const-string v9, "GClient"

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    new-instance p0, Loi1;

    const/4 p1, 0x0

    invoke-direct {p0, v7, p1}, Loi1;-><init>(Ljava/lang/Exception;Z)V

    :goto_8
    return-object p0

    :goto_9
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v3}, Lorg/swiftapps/swiftbackup/common/Const;->g(Ljava/lang/String;Z)V

    throw v2

    :cond_d
    :goto_a
    sget-object v4, Lvr6;->INSTANCE:Lvr6;

    const/4 v8, 0x4

    const/4 v9, 0x0

    const-string v5, "GClient"

    const-string v6, "Null folder id!"

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    sget-object p0, Lpi1;->a:Lpi1;

    return-object p0

    :cond_e
    :goto_b
    new-instance p0, Loi1;

    invoke-direct {p0, v7, v3}, Loi1;-><init>(Ljava/lang/Exception;Z)V

    return-object p0

    :goto_c
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v3}, Lorg/swiftapps/swiftbackup/common/Const;->g(Ljava/lang/String;Z)V

    throw v2
.end method
