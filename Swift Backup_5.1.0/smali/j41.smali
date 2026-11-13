.class public final Lj41;
.super Lws7;
.source "r8-map-id-1bff7581625143effd57ac0798e0b9b336d7bf32101928a795c6093adf9a91d0"

# interfaces
.implements Lqt3;


# instance fields
.field public final synthetic a:I

.field public b:I

.field public synthetic c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lil0;Lwa;Lyf3;Ljv1;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lj41;->a:I

    iput-object p1, p0, Lj41;->c:Ljava/lang/Object;

    iput-object p2, p0, Lj41;->d:Ljava/lang/Object;

    iput-object p3, p0, Lj41;->e:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lws7;-><init>(ILjv1;)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljv1;I)V
    .locals 0

    iput p3, p0, Lj41;->a:I

    iput-object p1, p0, Lj41;->e:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lws7;-><init>(ILjv1;)V

    return-void
.end method

.method public constructor <init>(Lli3;Ll41;Ljv1;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lj41;->a:I

    iput-object p1, p0, Lj41;->d:Ljava/lang/Object;

    iput-object p2, p0, Lj41;->e:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lws7;-><init>(ILjv1;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Ljv1;)Ljv1;
    .locals 2

    iget v0, p0, Lj41;->a:I

    iget-object v1, p0, Lj41;->e:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    new-instance p0, Lj41;

    check-cast v1, Lmb8;

    const/4 v0, 0x3

    invoke-direct {p0, v1, p2, v0}, Lj41;-><init>(Ljava/lang/Object;Ljv1;I)V

    iput-object p1, p0, Lj41;->c:Ljava/lang/Object;

    return-object p0

    :pswitch_0
    new-instance p0, Lj41;

    check-cast v1, Ljava/io/File;

    const/4 v0, 0x2

    invoke-direct {p0, v1, p2, v0}, Lj41;-><init>(Ljava/lang/Object;Ljv1;I)V

    iput-object p1, p0, Lj41;->c:Ljava/lang/Object;

    return-object p0

    :pswitch_1
    new-instance p1, Lj41;

    iget-object v0, p0, Lj41;->c:Ljava/lang/Object;

    check-cast v0, Lil0;

    iget-object p0, p0, Lj41;->d:Ljava/lang/Object;

    check-cast p0, Lwa;

    check-cast v1, Lyf3;

    invoke-direct {p1, v0, p0, v1, p2}, Lj41;-><init>(Lil0;Lwa;Lyf3;Ljv1;)V

    return-object p1

    :pswitch_2
    new-instance v0, Lj41;

    iget-object p0, p0, Lj41;->d:Ljava/lang/Object;

    check-cast p0, Lli3;

    check-cast v1, Ll41;

    invoke-direct {v0, p0, v1, p2}, Lj41;-><init>(Lli3;Ll41;Ljv1;)V

    iput-object p1, v0, Lj41;->c:Ljava/lang/Object;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lj41;->a:I

    sget-object v1, Lbe8;->a:Lbe8;

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lg98;

    check-cast p2, Ljv1;

    invoke-virtual {p0, p1, p2}, Lj41;->create(Ljava/lang/Object;Ljv1;)Ljv1;

    move-result-object p0

    check-cast p0, Lj41;

    invoke-virtual {p0, v1}, Lj41;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_0
    check-cast p1, Lr76;

    check-cast p2, Ljv1;

    invoke-virtual {p0, p1, p2}, Lj41;->create(Ljava/lang/Object;Ljv1;)Ljv1;

    move-result-object p0

    check-cast p0, Lj41;

    invoke-virtual {p0, v1}, Lj41;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast p1, Lxx1;

    check-cast p2, Ljv1;

    invoke-virtual {p0, p1, p2}, Lj41;->create(Ljava/lang/Object;Ljv1;)Ljv1;

    move-result-object p0

    check-cast p0, Lj41;

    invoke-virtual {p0, v1}, Lj41;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_2
    check-cast p1, Lxx1;

    check-cast p2, Ljv1;

    invoke-virtual {p0, p1, p2}, Lj41;->create(Ljava/lang/Object;Ljv1;)Ljv1;

    move-result-object p0

    check-cast p0, Lj41;

    invoke-virtual {p0, v1}, Lj41;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v1, p0

    iget v0, v1, Lj41;->a:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    packed-switch v0, :pswitch_data_0

    sget-object v0, Lbe8;->a:Lbe8;

    sget-object v6, Lyx1;->a:Lyx1;

    iget v7, v1, Lj41;->b:I

    if-eqz v7, :cond_2

    if-eq v7, v4, :cond_1

    if-ne v7, v3, :cond_0

    iget-object v3, v1, Lj41;->d:Ljava/lang/Object;

    check-cast v3, Ljava/util/concurrent/locks/ReentrantLock;

    iget-object v1, v1, Lj41;->c:Ljava/lang/Object;

    check-cast v1, Lds5;

    :try_start_0
    invoke-static/range {p1 .. p1}, Llg7;->H(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_8

    :catchall_0
    move-exception v0

    goto/16 :goto_a

    :cond_0
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {v0}, Ll0;->e(Ljava/lang/String;)V

    goto/16 :goto_c

    :cond_1
    iget-object v7, v1, Lj41;->c:Ljava/lang/Object;

    check-cast v7, Lg98;

    invoke-static/range {p1 .. p1}, Llg7;->H(Ljava/lang/Object;)V

    move-object/from16 v8, p1

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, Llg7;->H(Ljava/lang/Object;)V

    iget-object v7, v1, Lj41;->c:Ljava/lang/Object;

    check-cast v7, Lg98;

    iput-object v7, v1, Lj41;->c:Ljava/lang/Object;

    iput v4, v1, Lj41;->b:I

    invoke-interface {v7, v1}, Lg98;->b(Ljv1;)Ljava/lang/Boolean;

    move-result-object v8

    if-ne v8, v6, :cond_3

    goto/16 :goto_7

    :cond_3
    :goto_0
    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_4

    :goto_1
    move-object v5, v0

    goto/16 :goto_c

    :cond_4
    iget-object v8, v1, Lj41;->e:Ljava/lang/Object;

    check-cast v8, Lmb8;

    iget-object v9, v8, Lmb8;->h:Lds5;

    iget-object v10, v9, Lds5;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v10}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_1
    iput-boolean v4, v9, Lds5;->f:Z

    iget-object v11, v9, Lds5;->a:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v11}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    iget-boolean v12, v9, Lds5;->d:Z

    if-nez v12, :cond_6

    :cond_5
    move-object v13, v5

    goto :goto_6

    :cond_6
    iput-boolean v2, v9, Lds5;->d:Z

    iget-object v12, v9, Lds5;->b:[J

    array-length v12, v12

    new-array v13, v12, [Lcs5;

    move v14, v2

    move v15, v14

    :goto_2
    if-ge v14, v12, :cond_a

    iget-object v4, v9, Lds5;->b:[J

    aget-wide v16, v4, v14

    const-wide/16 v18, 0x0

    cmp-long v4, v16, v18

    if-lez v4, :cond_7

    const/4 v4, 0x1

    goto :goto_3

    :cond_7
    move v4, v2

    :goto_3
    iget-object v2, v9, Lds5;->c:[Z

    aget-boolean v3, v2, v14

    if-eq v4, v3, :cond_9

    aput-boolean v4, v2, v14

    if-eqz v4, :cond_8

    sget-object v2, Lcs5;->b:Lcs5;

    :goto_4
    const/4 v15, 0x1

    goto :goto_5

    :catchall_1
    move-exception v0

    goto :goto_d

    :cond_8
    sget-object v2, Lcs5;->c:Lcs5;

    goto :goto_4

    :cond_9
    sget-object v2, Lcs5;->a:Lcs5;

    :goto_5
    aput-object v2, v13, v14
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    add-int/lit8 v14, v14, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    goto :goto_2

    :cond_a
    if-eqz v15, :cond_5

    :goto_6
    :try_start_3
    invoke-virtual {v11}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz v13, :cond_d

    :try_start_4
    array-length v2, v13

    if-nez v2, :cond_b

    goto :goto_9

    :cond_b
    sget-object v2, Lf98;->b:Lf98;

    new-instance v3, Llb8;

    invoke-direct {v3, v13, v8, v7, v5}, Llb8;-><init>([Lcs5;Lmb8;Lg98;Ljv1;)V

    iput-object v9, v1, Lj41;->c:Ljava/lang/Object;

    iput-object v10, v1, Lj41;->d:Ljava/lang/Object;

    const/4 v4, 0x2

    iput v4, v1, Lj41;->b:I

    invoke-interface {v7, v2, v3, v1}, Lg98;->a(Lf98;Lqt3;Lws7;)Ljava/lang/Object;

    move-result-object v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-ne v1, v6, :cond_c

    :goto_7
    move-object v5, v6

    goto :goto_c

    :cond_c
    move-object v1, v9

    move-object v3, v10

    :goto_8
    move-object v9, v1

    move-object v10, v3

    :cond_d
    :goto_9
    const/4 v2, 0x0

    goto :goto_b

    :catchall_2
    move-exception v0

    move-object v1, v9

    move-object v3, v10

    const/4 v2, 0x0

    :goto_a
    :try_start_5
    iput-boolean v2, v1, Lds5;->f:Z

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    move-exception v0

    move-object v10, v3

    goto :goto_e

    :goto_b
    :try_start_6
    iput-boolean v2, v9, Lds5;->f:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    invoke-virtual {v10}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto/16 :goto_1

    :goto_c
    return-object v5

    :catchall_4
    move-exception v0

    goto :goto_e

    :goto_d
    :try_start_7
    invoke-virtual {v11}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :goto_e
    invoke-virtual {v10}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    :pswitch_0
    sget-object v0, Lyx1;->a:Lyx1;

    iget v2, v1, Lj41;->b:I

    if-eqz v2, :cond_10

    const/4 v3, 0x1

    if-eq v2, v3, :cond_f

    const/4 v4, 0x2

    if-ne v2, v4, :cond_e

    invoke-static/range {p1 .. p1}, Llg7;->H(Ljava/lang/Object;)V

    goto/16 :goto_12

    :cond_e
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {v0}, Ll0;->e(Ljava/lang/String;)V

    goto/16 :goto_13

    :cond_f
    iget-object v2, v1, Lj41;->d:Ljava/lang/Object;

    check-cast v2, Lqi5;

    iget-object v3, v1, Lj41;->c:Ljava/lang/Object;

    check-cast v3, Lr76;

    invoke-static/range {p1 .. p1}, Llg7;->H(Ljava/lang/Object;)V

    const/4 v9, 0x1

    goto :goto_10

    :cond_10
    invoke-static/range {p1 .. p1}, Llg7;->H(Ljava/lang/Object;)V

    iget-object v2, v1, Lj41;->c:Ljava/lang/Object;

    move-object v3, v2

    check-cast v3, Lr76;

    new-instance v2, Lri5;

    iget-object v4, v1, Lj41;->e:Ljava/lang/Object;

    check-cast v4, Ljava/io/File;

    invoke-direct {v2, v4, v3}, Lri5;-><init>(Ljava/io/File;Lr76;)V

    sget-object v6, Lsi5;->b:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    sget-object v6, Lsi5;->b:Ljava/lang/Object;

    monitor-enter v6

    :try_start_8
    sget-object v7, Lsi5;->c:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v7, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_11

    new-instance v8, Lsi5;

    invoke-direct {v8, v4}, Lsi5;-><init>(Ljava/lang/String;)V

    invoke-interface {v7, v4, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    :catchall_5
    move-exception v0

    goto :goto_14

    :cond_11
    :goto_f
    check-cast v8, Lsi5;

    iget-object v7, v8, Lsi5;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v7, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    iget-object v7, v8, Lsi5;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v7}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v7

    const/4 v9, 0x1

    if-ne v7, v9, :cond_12

    invoke-virtual {v8}, Landroid/os/FileObserver;->startWatching()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    :cond_12
    monitor-exit v6

    new-instance v6, Lqi5;

    invoke-direct {v6, v4, v2}, Lqi5;-><init>(Ljava/lang/String;Lri5;)V

    sget-object v2, Lbe8;->a:Lbe8;

    iput-object v3, v1, Lj41;->c:Ljava/lang/Object;

    iput-object v6, v1, Lj41;->d:Ljava/lang/Object;

    const/4 v9, 0x1

    iput v9, v1, Lj41;->b:I

    iget-object v4, v3, Lr76;->f:Luw0;

    invoke-interface {v4, v1, v2}, Lc77;->c(Ljv1;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_13

    goto :goto_11

    :cond_13
    move-object v2, v6

    :goto_10
    new-instance v4, Lw93;

    invoke-direct {v4, v2, v9}, Lw93;-><init>(Ljava/lang/Object;I)V

    iput-object v5, v1, Lj41;->c:Ljava/lang/Object;

    iput-object v5, v1, Lj41;->d:Ljava/lang/Object;

    const/4 v2, 0x2

    iput v2, v1, Lj41;->b:I

    invoke-static {v3, v4, v1}, Lzv1;->a(Lr76;Lw93;Lkv1;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_14

    :goto_11
    move-object v5, v0

    goto :goto_13

    :cond_14
    :goto_12
    sget-object v5, Lbe8;->a:Lbe8;

    :goto_13
    return-object v5

    :goto_14
    monitor-exit v6

    throw v0

    :pswitch_1
    sget-object v2, Lyx1;->a:Lyx1;

    iget v0, v1, Lj41;->b:I

    if-eqz v0, :cond_16

    const/4 v9, 0x1

    if-ne v0, v9, :cond_15

    invoke-static/range {p1 .. p1}, Llg7;->H(Ljava/lang/Object;)V

    goto/16 :goto_1c

    :cond_15
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {v0}, Ll0;->e(Ljava/lang/String;)V

    goto/16 :goto_1d

    :cond_16
    invoke-static/range {p1 .. p1}, Llg7;->H(Ljava/lang/Object;)V

    sget-object v0, Lgg3;->a:Lgg3;

    :try_start_9
    sget-object v0, Lmp6;->a:Lmp6;

    sget-boolean v3, Lmp6;->g:Z

    if-nez v3, :cond_17

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v9, 0x1

    invoke-static {v0, v9, v3, v4}, Lmp6;->d(Lmp6;ZZI)Z

    move-result v0

    if-nez v0, :cond_17

    new-instance v0, Lag3;

    sget-object v3, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f130258

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v0, v3}, Lag3;-><init>(Ljava/lang/String;)V

    goto/16 :goto_1b

    :catch_0
    move-exception v0

    goto/16 :goto_1a

    :cond_17
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v3
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    :try_start_a
    const-string v0, "swiftbackup-rir18-default-rtdb.firebaseio.com"

    invoke-static {v0}, Ljava/net/InetAddress;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    array-length v6, v0

    const/4 v7, 0x0

    :goto_15
    if-ge v7, v6, :cond_1a

    aget-object v8, v0, v7

    invoke-virtual {v8}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_18

    invoke-static {v8}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_18

    goto :goto_16

    :cond_18
    move-object v8, v5

    goto :goto_16

    :catchall_6
    move-exception v0

    goto :goto_17

    :goto_16
    if-eqz v8, :cond_19

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_19
    add-int/lit8 v7, v7, 0x1

    goto :goto_15

    :cond_1a
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0, v4}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Lel1;->v1(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    goto :goto_18

    :goto_17
    :try_start_b
    new-instance v4, Lbn6;

    invoke-direct {v4, v0}, Lbn6;-><init>(Ljava/lang/Throwable;)V

    move-object v0, v4

    :goto_18
    sget-object v4, Lov2;->a:Lov2;

    instance-of v6, v0, Lbn6;

    if-eqz v6, :cond_1b

    move-object v0, v4

    :cond_1b
    move-object v6, v0

    check-cast v6, Ljava/util/List;

    sget-object v0, Lmp6;->a:Lmp6;

    const-string v0, "iptables -S OUTPUT"

    const-string v4, "ip6tables -S OUTPUT"

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lmp6;->i([Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0, v3, v6}, Lgg3;->e(Ljava/util/List;ILjava/util/List;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v10, 0x0

    const/16 v11, 0x3f

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lel1;->Y0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lmt3;I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1c

    move-object v5, v4

    :cond_1c
    if-nez v5, :cond_1d

    const-string v5, "-"

    :cond_1d
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1e

    sget-object v0, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v0

    const v4, 0x7f130253

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Lag3;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    const v5, 0x7f130252

    invoke-virtual {v6, v5, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v4, v3, v0}, Lag3;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_19

    :cond_1e
    new-instance v4, Lag3;

    sget-object v0, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    const v5, 0x7f130257

    invoke-virtual {v0, v5, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v4, v0}, Lag3;-><init>(Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0

    :goto_19
    move-object v0, v4

    goto :goto_1b

    :goto_1a
    sget-object v3, Lvr6;->INSTANCE:Lvr6;

    const-string v4, "FCW"

    invoke-static {v0}, Lio4;->b(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "Root/firewall diagnostic failed: "

    invoke-virtual {v6, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lvr6;->w$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    new-instance v3, Lag3;

    sget-object v4, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v4

    invoke-static {v0}, Lio4;->b(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v5, 0x7f130254

    invoke-virtual {v4, v5, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v3, v0}, Lag3;-><init>(Ljava/lang/String;)V

    move-object v0, v3

    :goto_1b
    sget-object v3, Lzn4;->a:Lzn4;

    iget-object v3, v1, Lj41;->c:Ljava/lang/Object;

    check-cast v3, Lil0;

    iget-object v4, v1, Lj41;->d:Ljava/lang/Object;

    check-cast v4, Lwa;

    iget-object v5, v1, Lj41;->e:Ljava/lang/Object;

    check-cast v5, Lyf3;

    new-instance v6, Leg3;

    invoke-direct {v6, v3, v4, v5, v0}, Leg3;-><init>(Lil0;Lwa;Lyf3;Lag3;)V

    const/4 v9, 0x1

    iput v9, v1, Lj41;->b:I

    invoke-static {v6, v1}, Lzn4;->g(Lbt3;Ljv1;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_1f

    move-object v5, v2

    goto :goto_1d

    :cond_1f
    :goto_1c
    sget-object v5, Lbe8;->a:Lbe8;

    :goto_1d
    return-object v5

    :pswitch_2
    sget-object v0, Lbe8;->a:Lbe8;

    iget-object v2, v1, Lj41;->c:Ljava/lang/Object;

    check-cast v2, Lxx1;

    sget-object v3, Lyx1;->a:Lyx1;

    iget v4, v1, Lj41;->b:I

    if-eqz v4, :cond_22

    const/4 v9, 0x1

    if-ne v4, v9, :cond_21

    invoke-static/range {p1 .. p1}, Llg7;->H(Ljava/lang/Object;)V

    :cond_20
    move-object v5, v0

    goto :goto_1f

    :cond_21
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {v0}, Ll0;->e(Ljava/lang/String;)V

    goto :goto_1f

    :cond_22
    invoke-static/range {p1 .. p1}, Llg7;->H(Ljava/lang/Object;)V

    iget-object v4, v1, Lj41;->d:Ljava/lang/Object;

    check-cast v4, Lli3;

    iget-object v6, v1, Lj41;->e:Ljava/lang/Object;

    check-cast v6, Ll41;

    iget-object v7, v6, Ll41;->a:Lox1;

    iget v8, v6, Ll41;->b:I

    const/4 v9, -0x3

    if-ne v8, v9, :cond_23

    const/4 v8, -0x2

    :cond_23
    iget-object v9, v6, Ll41;->c:Lpw0;

    sget-object v10, Lay1;->b:Lay1;

    new-instance v11, Lk41;

    const/4 v12, 0x0

    invoke-direct {v11, v6, v5, v12}, Lk41;-><init>(Ljava/lang/Object;Ljv1;I)V

    const/4 v6, 0x4

    invoke-static {v8, v9, v6}, Lms8;->c(ILpw0;I)Luw0;

    move-result-object v6

    invoke-static {v2, v7}, Lw13;->p(Lxx1;Lox1;)Lox1;

    move-result-object v2

    new-instance v7, Lr76;

    invoke-direct {v7, v2, v6}, Lr76;-><init>(Lox1;Luw0;)V

    invoke-virtual {v7, v10, v7, v11}, Lo3;->a0(Lay1;Lo3;Lqt3;)V

    iput-object v5, v1, Lj41;->c:Ljava/lang/Object;

    const/4 v9, 0x1

    iput v9, v1, Lj41;->b:I

    invoke-static {v4, v7, v9, v1}, Ljd4;->m(Lli3;Lr76;ZLkv1;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_24

    goto :goto_1e

    :cond_24
    move-object v1, v0

    :goto_1e
    if-ne v1, v3, :cond_20

    move-object v5, v3

    :goto_1f
    return-object v5

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
