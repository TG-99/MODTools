.class public final synthetic Ljx;
.super Ljava/lang/Object;
.source "r8-map-id-1bff7581625143effd57ac0798e0b9b336d7bf32101928a795c6093adf9a91d0"

# interfaces
.implements Lbt3;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Ljx;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 27

    move-object/from16 v0, p0

    iget v0, v0, Ljx;->a:I

    const/4 v1, 0x1

    sget-object v2, Lbe8;->a:Lbe8;

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    packed-switch v0, :pswitch_data_0

    invoke-static {}, Lorg/swiftapps/swiftbackup/common/V;->a()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_0
    new-instance v0, Lba5;

    new-instance v1, Lea5;

    sget-object v2, Lgt7;->a:Lgt7;

    sget-object v2, Lgt7;->c:Lgv7;

    invoke-virtual {v2}, Lgv7;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lokhttp3/OkHttpClient;

    invoke-direct {v1, v2}, Lea5;-><init>(Lokhttp3/OkHttpClient;)V

    invoke-direct {v0, v1}, Lba5;-><init>(Lea5;)V

    return-object v0

    :pswitch_1
    :try_start_0
    sget-object v0, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->e()[Landroid/content/pm/Signature;

    move-result-object v0

    if-eqz v0, :cond_1

    array-length v1, v0

    if-nez v1, :cond_0

    move-object v0, v5

    goto :goto_0

    :cond_0
    aget-object v0, v0, v4

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/content/pm/Signature;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    :cond_1
    const-string v0, "566270172"

    invoke-static {v5, v0}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v0

    new-instance v1, Lorg/swiftapps/swiftbackup/common/IgnoredException;

    invoke-direct {v1, v0}, Lorg/swiftapps/swiftbackup/common/IgnoredException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :pswitch_2
    sget-object v0, Lmk7;->a:Lgv7;

    const-string v0, "ANDROID_SECURE_DATA"

    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    if-eqz v0, :cond_2

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const-string v0, "/data/secure"

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_1
    return-object v1

    :pswitch_3
    sget-object v0, Lorg/swiftapps/swiftbackup/home/schedule/ScheduleService;->p:Ljava/lang/String;

    sget-object v0, Ltb1;->a:Ltb1;

    sget-object v0, Lorg/swiftapps/swiftbackup/home/schedule/ScheduleService;->p:Ljava/lang/String;

    invoke-static {}, Lqb1;->c()Ltb1;

    move-result-object v1

    invoke-virtual {v1, v4}, Ltb1;->a(Z)Lorg/swiftapps/swiftbackup/cloud/model/CloudResult;

    move-result-object v1

    instance-of v2, v1, Lsi1;

    sget-object v3, Lvr6;->INSTANCE:Lvr6;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "checkConnection (caller:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") - CloudResult="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x4

    const/4 v8, 0x0

    const-string v4, "CloudClient"

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_4
    sget-object v0, Lmz6;->a:Ljava/util/HashSet;

    const-string v0, "create"

    invoke-static {v0}, Lmz6;->u(Ljava/lang/String;)Lz84;

    move-result-object v0

    return-object v0

    :pswitch_5
    invoke-static {}, Lvr6;->b()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    return-object v0

    :pswitch_6
    sget-boolean v0, Lg42;->a:Z

    const-string v0, "AQLtx28gNYXpyMRmKyV9Yo5p9AR04Uvnp5UkmkR5i39N5ky9ky6+MqOz0sCqR1c="

    invoke-static {v0}, Lg42;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_7
    new-instance v0, Lix6;

    invoke-direct {v0}, Lix6;-><init>()V

    return-object v0

    :pswitch_8
    const-string v0, "android.permission.READ_SMS"

    invoke-static {v0}, Lsz8;->Y(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    return-object v0

    :pswitch_9
    sget-object v0, Lnq5;->i:Ljq5;

    const-string v0, "onedrive_access_token"

    :try_start_1
    sget-object v1, Lcz4;->f:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_3

    invoke-interface {v1, v0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_3
    const-string v0, "prefs"

    invoke-static {v0}, Lpe4;->F(Ljava/lang/String;)V

    throw v5
    :try_end_1
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :goto_2
    return-object v5

    :pswitch_a
    new-instance v0, Lq63;

    sget-object v1, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "chunked_downloads"

    invoke-direct {v0, v1, v2, v3}, Lq63;-><init>(Ljava/io/File;Ljava/lang/String;I)V

    return-object v0

    :pswitch_b
    sget-object v0, Lnb5;->a:Lnb5;

    return-object v0

    :pswitch_c
    invoke-static {}, Lre3;->k()Lzc2;

    move-result-object v0

    const-string v1, "labelsData"

    invoke-virtual {v0, v1}, Lzc2;->d(Ljava/lang/String;)Lzc2;

    move-result-object v0

    return-object v0

    :pswitch_d
    sget-object v0, Lc64;->l:Lix6;

    invoke-static {}, Lre3;->l()Lzc2;

    move-result-object v0

    return-object v0

    :pswitch_e
    sget-object v0, Lv53;->a:Lv53;

    invoke-virtual {v0}, Lv53;->b()Ljava/util/Map;

    return-object v2

    :pswitch_f
    sget-boolean v0, Lg42;->a:Z

    const-string v0, "AQJlIWzlh8srP0CxJ+ReT+fjvZCJy+rbFq8vUWzVVsc/RNCJ++HP+tZlqAWpnzPHPVQzg4PhMWOxZqdRl5M23hdG35znYC8NG19DWTXKGzzL2Q=="

    invoke-static {v0}, Lg42;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_10
    sget-boolean v0, Lg42;->a:Z

    const-string v0, "AQIr46gruUTxBkeEaMZbSwog9SkLdUwWdtas6Ukgy9DBQ/Tz5mWHIE3HgOwAV1GqOoX0sXO2oZrFz7CiTIP2djl4ieXHLeGx/ze4ukDl1g=="

    invoke-static {v0}, Lg42;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_11
    sget-boolean v0, Lg42;->a:Z

    const-string v0, "AQJJ7BL8tmWv4RdC8T7cnuiyRRwrWPlpTvFYy1OMi++hx/dCJExsQXJbwbQqfUiG0zzC10nuPoUDa80eng=="

    invoke-static {v0}, Lg42;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_12
    invoke-static {}, Ldd1;->e()Ltb1;

    move-result-object v0

    return-object v0

    :pswitch_13
    invoke-static {}, Ldd1;->E()Ltb1;

    move-result-object v0

    return-object v0

    :pswitch_14
    const v0, 0x7f08010e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v6, Lwq0;->c:Lex6;

    sget-object v7, Lpq0;->a:Lpq0;

    invoke-virtual {v6, v7}, Lex6;->k(Ljava/lang/Object;)V

    sget-object v7, Lwq0;->a:Lwq0;

    sget-object v8, Lwq0;->g:Ldq0;

    invoke-virtual {v8}, Ldq0;->v()Z

    move-result v8

    if-nez v8, :cond_4

    invoke-virtual {v7}, Lwq0;->f()V

    sget-object v0, Lmq0;->a:Lmq0;

    goto/16 :goto_40

    :cond_4
    invoke-static {}, Lre3;->b()Lzc2;

    move-result-object v7

    const-string v8, "activeSkus"

    invoke-virtual {v7, v8}, Lzc2;->d(Ljava/lang/String;)Lzc2;

    move-result-object v7

    invoke-static {v7, v4}, Lcf3;->a(Lzc2;Z)Ll73;

    move-result-object v7

    instance-of v8, v7, Lxe3;

    if-eqz v8, :cond_9

    check-cast v7, Lxe3;

    iget-object v7, v7, Lxe3;->n:Leb2;

    invoke-virtual {v7}, Leb2;->b()Ldb2;

    move-result-object v7

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iget-object v9, v7, Ldb2;->b:Ljava/lang/Object;

    check-cast v9, Ljava/util/Iterator;

    :cond_5
    :goto_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_7

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lhk5;

    iget-object v11, v7, Ldb2;->c:Ljava/lang/Object;

    check-cast v11, Leb2;

    iget-object v11, v11, Leb2;->b:Lzc2;

    iget-object v12, v10, Lhk5;->a:Lm61;

    iget-object v12, v12, Lm61;->a:Ljava/lang/String;

    invoke-virtual {v11, v12}, Lzc2;->d(Ljava/lang/String;)Lzc2;

    iget-object v10, v10, Lhk5;->b:Lqn5;

    invoke-static {v10}, Lsb4;->d(Lqn5;)Lsb4;

    move-result-object v10

    iget-object v10, v10, Lsb4;->a:Lqn5;

    invoke-interface {v10}, Lqn5;->getValue()Ljava/lang/Object;

    move-result-object v10

    instance-of v11, v10, Ljava/lang/String;

    if-eqz v11, :cond_6

    check-cast v10, Ljava/lang/String;

    goto :goto_4

    :cond_6
    move-object v10, v5

    :goto_4
    if-eqz v10, :cond_5

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_7
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_8

    goto :goto_6

    :cond_8
    :goto_5
    move-object v8, v5

    goto :goto_6

    :cond_9
    instance-of v8, v7, Lwe3;

    if-eqz v8, :cond_69

    sget-object v9, Lvr6;->INSTANCE:Lvr6;

    check-cast v7, Lwe3;

    iget-object v7, v7, Lwe3;->n:Lwc2;

    iget-object v7, v7, Lwc2;->b:Ljava/lang/String;

    const-string v8, "getActiveSkusFromServer: "

    invoke-static {v8, v7}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v13, 0x4

    const/4 v14, 0x0

    const-string v10, "BillingManager"

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    goto :goto_5

    :goto_6
    if-eqz v8, :cond_68

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_a

    goto/16 :goto_3f

    :cond_a
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_b
    :goto_7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_c

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Ljava/lang/String;

    const-string v12, "subs:"

    invoke-static {v11, v12, v4}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_b

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_c
    new-instance v9, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v7, v10}, Lhl1;->G0(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v9, v11}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_8
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const-string v12, ""

    const-string v13, ".*"

    const-string v14, ":"

    if-eqz v11, :cond_d

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v13, v14}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v13, v11}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_d
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_9
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_f

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v15, v11

    check-cast v15, Ljava/lang/String;

    const-string v5, "inapp:"

    invoke-static {v15, v5, v4}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_e
    const/4 v5, 0x0

    goto :goto_9

    :cond_f
    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v7, v10}, Lhl1;->G0(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v5, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_a
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_10

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v13, v14}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v10, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_10
    sget-object v15, Lvr6;->INSTANCE:Lvr6;

    invoke-static {v9, v5}, Lel1;->g1(Ljava/util/Collection;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "skusFromServer: "

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    const/16 v19, 0x4

    const/16 v20, 0x0

    const-string v16, "BillingManager"

    const/16 v18, 0x0

    invoke-static/range {v15 .. v20}, Lvr6;->d$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    move v7, v4

    :goto_b
    const-string v8, "subs"

    const-string v10, "inapp"

    const/4 v11, 0x3

    if-ge v7, v11, :cond_23

    if-lez v7, :cond_11

    const-wide/16 v12, 0x3e8

    :try_start_2
    invoke-static {v12, v13}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_11
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v12

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v13

    invoke-static {v12, v13}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_22

    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_13

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_12

    goto :goto_d

    :cond_12
    const-string v0, "Empty SKUs!!!"

    invoke-static {v0}, Lg84;->h(Ljava/lang/String;)V

    :goto_c
    const/4 v2, 0x0

    goto/16 :goto_41

    :cond_13
    :goto_d
    new-instance v12, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v12, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_14

    invoke-virtual {v12}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    goto :goto_e

    :cond_14
    new-instance v14, Liq0;

    invoke-direct {v14, v13, v12}, Liq0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v8, v9, v14}, Lwq0;->b(Ljava/lang/String;Ljava/util/ArrayList;Lw76;)V

    :goto_e
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_15

    invoke-virtual {v12}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    goto :goto_f

    :cond_15
    new-instance v14, Ljq0;

    invoke-direct {v14, v4, v13, v12}, Ljq0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v10, v5, v14}, Lwq0;->b(Ljava/lang/String;Ljava/util/ArrayList;Lw76;)V

    :goto_f
    const-wide/16 v14, 0xa

    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v12, v14, v15, v4}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v4

    if-nez v4, :cond_16

    sget-object v17, Lvr6;->INSTANCE:Lvr6;

    const/16 v21, 0x4

    const/16 v22, 0x0

    const-string v18, "BillingManager"

    const-string v19, "_queryProductDetailsFromGooglePlay: timed out waiting for Play callbacks"

    const/16 v20, 0x0

    invoke-static/range {v17 .. v22}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    :cond_16
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_17

    goto :goto_11

    :cond_17
    invoke-virtual {v13}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_18

    goto :goto_12

    :cond_18
    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_19
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lv76;

    if-eqz v12, :cond_1a

    iget-object v12, v12, Lv76;->d:Ljava/lang/String;

    goto :goto_10

    :cond_1a
    const/4 v12, 0x0

    :goto_10
    invoke-static {v12, v8}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_19

    :goto_11
    move v4, v1

    goto :goto_13

    :cond_1b
    :goto_12
    const/4 v4, 0x0

    :goto_13
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_1c

    goto :goto_15

    :cond_1c
    invoke-virtual {v13}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_1d

    goto :goto_16

    :cond_1d
    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_1e
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_20

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lv76;

    if-eqz v14, :cond_1f

    iget-object v14, v14, Lv76;->d:Ljava/lang/String;

    goto :goto_14

    :cond_1f
    const/4 v14, 0x0

    :goto_14
    invoke-static {v14, v10}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1e

    :goto_15
    move v12, v1

    goto :goto_17

    :cond_20
    :goto_16
    const/4 v12, 0x0

    :goto_17
    if-eqz v4, :cond_21

    if-eqz v12, :cond_21

    goto :goto_18

    :cond_21
    add-int/lit8 v7, v7, 0x1

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "queryProductDetailsFromGooglePlay: Incomplete results on attempt "

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " \u2014 gotSubs="

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", gotInApp="

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ". Retrying..."

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v8, "BillingManager"

    invoke-static {v8, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x0

    goto/16 :goto_b

    :cond_22
    invoke-static {}, Ld6;->o()V

    goto/16 :goto_c

    :cond_23
    sget-object v13, Lov2;->a:Lov2;

    :goto_18
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_24

    const-string v0, "productDetailList"

    const-string v1, "Unable to get purchase plans from Google Play Store.\n\nPlease check if Google Play is installed and does not have certification issues."

    invoke-static {v0, v1}, Lwq0;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Loq0;

    invoke-direct {v0, v1}, Loq0;-><init>(Ljava/lang/String;)V

    goto/16 :goto_40

    :cond_24
    invoke-static {}, Lwq0;->c()Ljava/util/List;

    move-result-object v4

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_25
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_27

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v9, v7

    check-cast v9, Lv76;

    if-eqz v9, :cond_26

    iget-object v9, v9, Lv76;->d:Ljava/lang/String;

    goto :goto_19

    :cond_26
    const/4 v9, 0x0

    :goto_19
    invoke-static {v9, v10}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_25

    goto :goto_1a

    :cond_27
    const/4 v7, 0x0

    :goto_1a
    check-cast v7, Lv76;

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_28
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lv76;

    if-eqz v10, :cond_29

    iget-object v10, v10, Lv76;->d:Ljava/lang/String;

    goto :goto_1b

    :cond_29
    const/4 v10, 0x0

    :goto_1b
    invoke-static {v10, v8}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_28

    goto :goto_1c

    :cond_2a
    const/4 v9, 0x0

    :goto_1c
    check-cast v9, Lv76;

    const v12, 0x7f060023

    const v13, 0x7f130407

    if-eqz v7, :cond_42

    if-eqz v4, :cond_31

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :cond_2b
    :goto_1d
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_2c

    const v26, 0x7f080101

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v17, v5

    check-cast v17, Lwb6;

    invoke-virtual/range {v17 .. v17}, Lwb6;->getSku()Ljava/lang/String;

    move-result-object v8

    iget-object v10, v7, Lv76;->c:Ljava/lang/String;

    invoke-static {v8, v10}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2b

    invoke-virtual {v14, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :cond_2c
    const v26, 0x7f080101

    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_2d

    const/4 v8, 0x0

    goto :goto_1e

    :cond_2d
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_2e

    goto :goto_1e

    :cond_2e
    move-object v10, v8

    check-cast v10, Lwb6;

    invoke-virtual {v10}, Lwb6;->getPurchaseTime()Ljava/lang/Long;

    move-result-object v10

    invoke-static {v10}, Lio4;->h(Ljava/lang/Long;)J

    move-result-wide v14

    :cond_2f
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object/from16 v17, v10

    check-cast v17, Lwb6;

    invoke-virtual/range {v17 .. v17}, Lwb6;->getPurchaseTime()Ljava/lang/Long;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Lio4;->h(Ljava/lang/Long;)J

    move-result-wide v17

    cmp-long v19, v14, v17

    if-gez v19, :cond_30

    move-object v8, v10

    move-wide/from16 v14, v17

    :cond_30
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_2f

    :goto_1e
    check-cast v8, Lwb6;

    goto :goto_1f

    :cond_31
    const v26, 0x7f080101

    const/4 v8, 0x0

    :goto_1f
    if-eqz v8, :cond_32

    invoke-virtual {v8}, Lwb6;->getPurchaseStateEnum()Lwb6$b;

    move-result-object v5

    goto :goto_20

    :cond_32
    const/4 v5, 0x0

    :goto_20
    :try_start_3
    sget-object v8, Ld45;->b:Ld45;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ld45;->a()Lorg/swiftapps/swiftbackup/anonymous/MFirebaseUser;

    move-result-object v8

    if-eqz v8, :cond_33

    invoke-virtual {v8}, Lorg/swiftapps/swiftbackup/anonymous/MFirebaseUser;->isAnonymous()Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_21

    :catch_3
    :cond_33
    const/4 v8, 0x0

    :goto_21
    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v8, v10}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_34

    goto :goto_22

    :cond_34
    const/4 v5, 0x0

    :goto_22
    if-nez v5, :cond_35

    sget-object v5, Lwb6$b;->UNSPECIFIED_STATE:Lwb6$b;

    :cond_35
    sget-object v8, Lsq0;->a:[I

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    aget v10, v8, v10

    if-eq v10, v1, :cond_38

    if-eq v10, v3, :cond_37

    if-ne v10, v11, :cond_36

    move/from16 v22, v13

    goto :goto_24

    :cond_36
    invoke-static {}, Lq;->j()V

    goto/16 :goto_c

    :cond_37
    const v10, 0x7f130436

    :goto_23
    move/from16 v22, v10

    goto :goto_24

    :cond_38
    const v10, 0x7f130434

    goto :goto_23

    :goto_24
    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    aget v10, v8, v10

    if-eq v10, v1, :cond_3b

    if-eq v10, v3, :cond_3a

    if-ne v10, v11, :cond_39

    move v10, v12

    goto :goto_25

    :cond_39
    invoke-static {}, Lq;->j()V

    goto/16 :goto_c

    :cond_3a
    const v10, 0x7f0600da

    goto :goto_25

    :cond_3b
    const v10, 0x7f060047

    :goto_25
    sget-object v14, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v14

    invoke-virtual {v14, v10}, Landroid/content/Context;->getColor(I)I

    move-result v23

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    aget v8, v8, v10

    if-eq v8, v1, :cond_3e

    if-eq v8, v3, :cond_3d

    if-ne v8, v11, :cond_3c

    move-object/from16 v24, v0

    goto :goto_26

    :cond_3c
    invoke-static {}, Lq;->j()V

    goto/16 :goto_c

    :cond_3d
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object/from16 v24, v8

    goto :goto_26

    :cond_3e
    const/16 v24, 0x0

    :goto_26
    new-instance v8, Llx;

    invoke-direct {v8, v5, v7}, Llx;-><init>(Lwb6$b;Lv76;)V

    new-instance v17, Lxa4;

    sget-object v10, Lwb6$b;->PURCHASED:Lwb6$b;

    if-ne v5, v10, :cond_3f

    move/from16 v19, v1

    goto :goto_27

    :cond_3f
    const/16 v19, 0x0

    :goto_27
    sget-object v10, Lwb6$b;->PENDING:Lwb6$b;

    if-ne v5, v10, :cond_40

    move/from16 v20, v1

    goto :goto_28

    :cond_40
    const/16 v20, 0x0

    :goto_28
    sget-object v10, Lwb6$b;->UNSPECIFIED_STATE:Lwb6$b;

    if-ne v5, v10, :cond_41

    move/from16 v21, v1

    :goto_29
    move-object/from16 v18, v7

    move-object/from16 v25, v8

    goto :goto_2a

    :cond_41
    const/16 v21, 0x0

    goto :goto_29

    :goto_2a
    invoke-direct/range {v17 .. v25}, Lxa4;-><init>(Lv76;ZZZIILjava/lang/Integer;Lbt3;)V

    move-object/from16 v5, v17

    goto :goto_2b

    :cond_42
    const v26, 0x7f080101

    const/4 v5, 0x0

    :goto_2b
    if-eqz v9, :cond_5d

    if-eqz v4, :cond_49

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_43
    :goto_2c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_44

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v10, v8

    check-cast v10, Lwb6;

    invoke-virtual {v10}, Lwb6;->getSku()Ljava/lang/String;

    move-result-object v10

    iget-object v14, v9, Lv76;->c:Ljava/lang/String;

    invoke-static {v10, v14}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_43

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    :cond_44
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_45

    const/4 v7, 0x0

    goto :goto_2d

    :cond_45
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_46

    goto :goto_2d

    :cond_46
    move-object v8, v7

    check-cast v8, Lwb6;

    invoke-virtual {v8}, Lwb6;->getPurchaseTime()Ljava/lang/Long;

    move-result-object v8

    invoke-static {v8}, Lio4;->h(Ljava/lang/Long;)J

    move-result-wide v14

    :cond_47
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v10, v8

    check-cast v10, Lwb6;

    invoke-virtual {v10}, Lwb6;->getPurchaseTime()Ljava/lang/Long;

    move-result-object v10

    invoke-static {v10}, Lio4;->h(Ljava/lang/Long;)J

    move-result-wide v17

    cmp-long v10, v14, v17

    if-gez v10, :cond_48

    move-object v7, v8

    move-wide/from16 v14, v17

    :cond_48
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_47

    :goto_2d
    check-cast v7, Lwb6;

    goto :goto_2e

    :cond_49
    const/4 v7, 0x0

    :goto_2e
    if-eqz v7, :cond_4a

    invoke-virtual {v7}, Lwb6;->getPurchaseStateEnum()Lwb6$b;

    move-result-object v4

    goto :goto_2f

    :cond_4a
    const/4 v4, 0x0

    :goto_2f
    :try_start_4
    sget-object v8, Ld45;->b:Ld45;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ld45;->a()Lorg/swiftapps/swiftbackup/anonymous/MFirebaseUser;

    move-result-object v8

    if-eqz v8, :cond_4b

    invoke-virtual {v8}, Lorg/swiftapps/swiftbackup/anonymous/MFirebaseUser;->isAnonymous()Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_30

    :catch_4
    :cond_4b
    const/4 v8, 0x0

    :goto_30
    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v8, v10}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4c

    goto :goto_31

    :cond_4c
    const/4 v4, 0x0

    :goto_31
    if-nez v4, :cond_4d

    sget-object v4, Lwb6$b;->UNSPECIFIED_STATE:Lwb6$b;

    :cond_4d
    if-eqz v7, :cond_4e

    invoke-virtual {v7}, Lwb6;->getAutoRenewing()Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v7, v10}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    goto :goto_32

    :cond_4e
    const/4 v7, 0x0

    :goto_32
    sget-object v8, Lsq0;->a:[I

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    aget v10, v8, v10

    if-eq v10, v1, :cond_52

    if-eq v10, v3, :cond_50

    if-ne v10, v11, :cond_4f

    :goto_33
    move/from16 v22, v13

    goto :goto_34

    :cond_4f
    invoke-static {}, Lq;->j()V

    goto/16 :goto_c

    :cond_50
    if-eqz v7, :cond_51

    const v13, 0x7f1300f1

    goto :goto_33

    :cond_51
    const v13, 0x7f130549

    goto :goto_33

    :cond_52
    const v13, 0x7f130547

    goto :goto_33

    :goto_34
    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    aget v10, v8, v10

    if-eq v10, v1, :cond_56

    if-eq v10, v3, :cond_54

    if-ne v10, v11, :cond_53

    move v10, v12

    goto :goto_35

    :cond_53
    invoke-static {}, Lq;->j()V

    goto/16 :goto_c

    :cond_54
    if-eqz v7, :cond_55

    const v10, 0x7f0604ae

    goto :goto_35

    :cond_55
    const v10, 0x7f0600da

    goto :goto_35

    :cond_56
    const v10, 0x7f060047

    :goto_35
    sget-object v12, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v12

    invoke-virtual {v12, v10}, Landroid/content/Context;->getColor(I)I

    move-result v23

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    aget v8, v8, v10

    if-eq v8, v1, :cond_5a

    if-eq v8, v3, :cond_58

    if-ne v8, v11, :cond_57

    :goto_36
    move-object/from16 v24, v0

    goto :goto_38

    :cond_57
    invoke-static {}, Lq;->j()V

    goto/16 :goto_c

    :cond_58
    if-eqz v7, :cond_59

    const v0, 0x7f080177

    goto :goto_37

    :cond_59
    move/from16 v0, v26

    :goto_37
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_36

    :cond_5a
    const/16 v24, 0x0

    :goto_38
    new-instance v0, Lrm;

    invoke-direct {v0, v4, v9}, Lrm;-><init>(Lwb6$b;Lv76;)V

    new-instance v17, Lxa4;

    sget-object v3, Lwb6$b;->PURCHASED:Lwb6$b;

    if-ne v4, v3, :cond_5b

    move/from16 v19, v1

    goto :goto_39

    :cond_5b
    const/16 v19, 0x0

    :goto_39
    sget-object v3, Lwb6$b;->PENDING:Lwb6$b;

    if-ne v4, v3, :cond_5c

    move/from16 v20, v1

    goto :goto_3a

    :cond_5c
    const/16 v20, 0x0

    :goto_3a
    const/16 v21, 0x1

    move-object/from16 v25, v0

    move-object/from16 v18, v9

    invoke-direct/range {v17 .. v25}, Lxa4;-><init>(Lv76;ZZZIILjava/lang/Integer;Lbt3;)V

    move-object/from16 v0, v17

    goto :goto_3b

    :cond_5d
    const/4 v0, 0x0

    :goto_3b
    filled-new-array {v5, v0}, [Lxa4;

    move-result-object v0

    invoke-static {v0}, Lx50;->p0([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    move-object v0, v8

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5e

    sget-object v9, Lvr6;->INSTANCE:Lvr6;

    const/4 v13, 0x4

    const/4 v14, 0x0

    const-string v10, "BillingManager"

    const-string v11, "Empty in-app items!"

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    new-instance v0, Loq0;

    invoke-direct {v0, v11}, Loq0;-><init>(Ljava/lang/String;)V

    goto/16 :goto_40

    :cond_5e
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_60

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lxa4;

    invoke-virtual {v5}, Lxa4;->isPurchased()Z

    move-result v5

    if-eqz v5, :cond_5f

    goto :goto_3c

    :cond_60
    const/4 v4, 0x0

    :goto_3c
    check-cast v4, Lxa4;

    if-nez v4, :cond_63

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_61
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_62

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lxa4;

    invoke-virtual {v5}, Lxa4;->isLifetime()Z

    const/4 v5, 0x1

    if-eqz v5, :cond_61

    move-object v5, v4

    goto :goto_3d

    :cond_62
    const/4 v5, 0x0

    :goto_3d
    move-object v4, v5

    check-cast v4, Lxa4;

    if-nez v4, :cond_63

    invoke-static {v8}, Lel1;->S0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lxa4;

    :cond_63
    new-instance v7, Lfm7;

    invoke-virtual {v4}, Lxa4;->getItemId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lsz8;->Y(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v9

    const/4 v11, 0x0

    const/16 v12, 0x1c

    const/4 v10, 0x0

    invoke-direct/range {v7 .. v12}, Lfm7;-><init>(Ljava/util/List;Ljava/util/Set;ZLjava/lang/String;I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_65

    :cond_64
    const/4 v1, 0x0

    goto :goto_3e

    :cond_65
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_66
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_64

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lxa4;

    invoke-virtual {v3}, Lxa4;->isPurchased()Z

    move-result v3

    if-eqz v3, :cond_66

    :goto_3e
    if-nez v1, :cond_67

    sget-object v8, Lvr6;->INSTANCE:Lvr6;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const-string v9, "BillingManager"

    const-string v10, "None of the items purchased"

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    sget-object v0, Lwb6;->Companion:Lwb6$a;

    invoke-virtual {v0}, Lwb6$a;->default()Lwb6;

    move-result-object v0

    invoke-static {}, Lre3;->k()Lzc2;

    move-result-object v3

    const-string v4, "transactions"

    invoke-virtual {v3, v4}, Lzc2;->d(Ljava/lang/String;)Lzc2;

    move-result-object v3

    const-string v4, "premium"

    invoke-virtual {v3, v4}, Lzc2;->d(Ljava/lang/String;)Lzc2;

    move-result-object v3

    invoke-virtual {v3, v0}, Lzc2;->i(Ljava/lang/Object;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_67
    new-instance v0, Lnq0;

    invoke-direct {v0, v7, v1}, Lnq0;-><init>(Lfm7;Z)V

    goto :goto_40

    :cond_68
    :goto_3f
    const-string v0, "SKUs"

    const-string v1, "Unable to get purchase plans from Firebase server.\n\nPlease disable your ad-blocker or try using a VPN."

    invoke-static {v0, v1}, Lwq0;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Loq0;

    invoke-direct {v0, v1}, Loq0;-><init>(Ljava/lang/String;)V

    :goto_40
    invoke-virtual {v6, v0}, Lex6;->k(Ljava/lang/Object;)V

    goto :goto_41

    :cond_69
    invoke-static {}, Lq;->j()V

    goto/16 :goto_c

    :goto_41
    return-object v2

    :pswitch_15
    new-instance v0, Lij0;

    invoke-direct {v0}, Lr35;-><init>()V

    return-object v0

    :pswitch_16
    sget-object v0, Ldz5;->a:Ldz5;

    invoke-static {}, Ldz5;->n()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_17
    sget-object v0, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v0

    const-class v2, Landroid/os/UserManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    if-eqz v0, :cond_6a

    invoke-virtual {v0}, Landroid/os/UserManager;->isSystemUser()Z

    move-result v0

    if-nez v0, :cond_6a

    goto :goto_42

    :cond_6a
    const/4 v1, 0x0

    :goto_42
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_18
    new-instance v0, Lai6;

    const-string v1, "\\W"

    invoke-direct {v0, v1}, Lai6;-><init>(Ljava/lang/String;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
