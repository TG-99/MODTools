.class public abstract Lzh8;
.super Ljava/lang/Object;
.source "r8-map-id-1bff7581625143effd57ac0798e0b9b336d7bf32101928a795c6093adf9a91d0"


# static fields
.field public static b:Lsh8; = null

.field public static c:Z = false

.field public static final d:Lge;

.field public static final e:[Ljava/security/cert/X509Certificate;

.field public static final f:[I


# instance fields
.field public final synthetic a:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lge;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lzh8;->d:Lge;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/security/cert/X509Certificate;

    sput-object v0, Lzh8;->e:[Ljava/security/cert/X509Certificate;

    const/16 v0, 0xe

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lzh8;->f:[I

    return-void

    :array_0
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x2
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lzh8;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static A(Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources;)Loq3;
    .locals 26

    move-object/from16 v0, p1

    sget-object v1, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    :goto_0
    invoke-interface/range {p0 .. p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eq v2, v4, :cond_0

    if-eq v2, v3, :cond_0

    goto :goto_0

    :cond_0
    if-ne v2, v4, :cond_21

    const/4 v2, 0x0

    const-string v5, "font-family"

    move-object/from16 v6, p0

    invoke-interface {v6, v4, v2, v5}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_20

    invoke-static {v6}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v5

    sget-object v7, Lae6;->b:[I

    invoke-virtual {v0, v5, v7}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v5

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    const/4 v8, 0x5

    invoke-virtual {v5, v8}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x6

    invoke-virtual {v5, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v5, v4}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v16

    invoke-virtual {v5, v3, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v12

    const/4 v13, 0x3

    invoke-virtual {v5, v13, v3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v14

    move-object/from16 v17, v2

    const/16 v2, 0x1f4

    const/4 v8, 0x4

    invoke-virtual {v5, v8, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v2

    const/4 v8, 0x7

    invoke-virtual {v5, v8}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz v9, :cond_14

    if-eqz v10, :cond_14

    invoke-static {v0, v12}, Lzh8;->D(Landroid/content/res/Resources;I)Ljava/util/List;

    move-result-object v12

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    :goto_1
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v8

    if-eq v8, v13, :cond_10

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v8

    if-eq v8, v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v11, "fallback"

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    invoke-static {v6}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v8

    sget-object v11, Lae6;->d:[I

    invoke-virtual {v0, v8, v11}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v8

    move/from16 v18, v14

    :try_start_0
    invoke-virtual {v8, v7}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/4 v13, 0x1

    invoke-virtual {v8, v13}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object v13, v14

    invoke-virtual {v8, v4}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v14

    if-eqz v11, :cond_9

    :goto_2
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/4 v4, 0x3

    if-eq v7, v4, :cond_2

    :try_start_1
    invoke-static {v6}, Lzh8;->J(Lorg/xmlpull/v1/XmlPullParser;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v4, 0x2

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v5, v0

    move-object v4, v8

    const-wide/16 v2, 0x1

    goto/16 :goto_7

    :cond_2
    move-object v7, v8

    :try_start_2
    new-instance v8, Lfq3;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object/from16 v20, v3

    move-object v4, v7

    move/from16 v7, v18

    move/from16 v18, v2

    const-wide/16 v2, 0x1

    :try_start_3
    invoke-direct/range {v8 .. v14}, Lfq3;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    instance-of v11, v4, Ljava/lang/AutoCloseable;

    if-eqz v11, :cond_3

    move-object v2, v4

    check-cast v2, Ljava/lang/AutoCloseable;

    invoke-interface {v2}, Ljava/lang/AutoCloseable;->close()V

    goto :goto_4

    :cond_3
    instance-of v11, v4, Ljava/util/concurrent/ExecutorService;

    if-eqz v11, :cond_7

    check-cast v4, Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ljava/util/concurrent/ForkJoinPool;->commonPool()Ljava/util/concurrent/ForkJoinPool;

    move-result-object v11

    if-ne v4, v11, :cond_4

    goto :goto_4

    :cond_4
    invoke-interface {v4}, Ljava/util/concurrent/ExecutorService;->isTerminated()Z

    move-result v11

    if-nez v11, :cond_8

    invoke-interface {v4}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    const/4 v13, 0x0

    :cond_5
    :goto_3
    if-nez v11, :cond_6

    :try_start_4
    invoke-interface {v4, v2, v3, v1}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v11
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    :catch_0
    if-nez v13, :cond_5

    invoke-interface {v4}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    const/4 v13, 0x1

    goto :goto_3

    :cond_6
    if-eqz v13, :cond_8

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    goto :goto_4

    :cond_7
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V

    :cond_8
    :goto_4
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_a

    :catchall_1
    move-exception v0

    :goto_5
    move-object v5, v0

    goto :goto_7

    :catchall_2
    move-exception v0

    move-object v4, v7

    :goto_6
    const-wide/16 v2, 0x1

    goto :goto_5

    :catchall_3
    move-exception v0

    move-object v4, v8

    goto :goto_6

    :cond_9
    move-object v4, v8

    const-wide/16 v2, 0x1

    :try_start_5
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v5, "query attribute must be set in fallback element"

    invoke-direct {v0, v5}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :goto_7
    if-eqz v4, :cond_e

    :try_start_6
    instance-of v0, v4, Ljava/lang/AutoCloseable;

    if-nez v0, :cond_d

    instance-of v0, v4, Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_c

    move-object v8, v4

    check-cast v8, Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ljava/util/concurrent/ForkJoinPool;->commonPool()Ljava/util/concurrent/ForkJoinPool;

    move-result-object v0

    if-eq v8, v0, :cond_e

    invoke-interface {v8}, Ljava/util/concurrent/ExecutorService;->isTerminated()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-interface {v8}, Ljava/util/concurrent/ExecutorService;->shutdown()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    const/4 v7, 0x0

    :cond_a
    :goto_8
    if-nez v0, :cond_b

    :try_start_7
    invoke-interface {v8, v2, v3, v1}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_8

    :catch_1
    if-nez v7, :cond_a

    :try_start_8
    invoke-interface {v8}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    const/4 v7, 0x1

    goto :goto_8

    :cond_b
    if-eqz v7, :cond_e

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_9

    :cond_c
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_9

    :cond_d
    move-object v8, v4

    check-cast v8, Ljava/lang/AutoCloseable;

    invoke-interface {v8}, Ljava/lang/AutoCloseable;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_9

    :catchall_4
    move-exception v0

    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e
    :goto_9
    throw v5

    :cond_f
    move/from16 v18, v2

    move-object/from16 v20, v3

    move v7, v14

    invoke-static {v6}, Lzh8;->J(Lorg/xmlpull/v1/XmlPullParser;)V

    :goto_a
    move v14, v7

    move/from16 v2, v18

    move-object/from16 v3, v20

    const/4 v4, 0x2

    const/4 v7, 0x0

    const/4 v13, 0x3

    goto/16 :goto_1

    :cond_10
    move/from16 v18, v2

    move-object/from16 v20, v3

    move v7, v14

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    new-instance v0, Lrq3;

    move/from16 v1, v18

    move-object/from16 v2, v20

    invoke-direct {v0, v5, v7, v1, v2}, Lrq3;-><init>(Ljava/util/ArrayList;IILjava/lang/String;)V

    goto :goto_b

    :cond_11
    move/from16 v1, v18

    move-object/from16 v2, v20

    if-eqz v15, :cond_13

    new-instance v8, Lfq3;

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v11, v15

    invoke-direct/range {v8 .. v14}, Lfq3;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz v16, :cond_12

    new-instance v8, Lfq3;

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v11, v16

    invoke-direct/range {v8 .. v14}, Lfq3;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_12
    new-instance v0, Lrq3;

    invoke-direct {v0, v5, v7, v1, v2}, Lrq3;-><init>(Ljava/util/ArrayList;IILjava/lang/String;)V

    :goto_b
    return-object v0

    :cond_13
    const-string v0, "The provider font XML requires query attribute or fallback children."

    invoke-static {v0}, Lc6;->f(Ljava/lang/String;)V

    return-object v17

    :cond_14
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_c
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    const/4 v4, 0x3

    if-eq v2, v4, :cond_1e

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_15

    goto :goto_c

    :cond_15
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "font"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-static {v6}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v2

    sget-object v4, Lae6;->c:[I

    invoke-virtual {v0, v2, v4}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v2

    const/16 v13, 0x8

    invoke-virtual {v2, v13}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v4

    if-eqz v4, :cond_16

    goto :goto_d

    :cond_16
    const/4 v13, 0x1

    :goto_d
    const/16 v4, 0x190

    invoke-virtual {v2, v13, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v20

    invoke-virtual {v2, v11}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v4

    if-eqz v4, :cond_17

    move v4, v11

    :goto_e
    const/4 v5, 0x0

    goto :goto_f

    :cond_17
    move v4, v3

    goto :goto_e

    :goto_f
    invoke-virtual {v2, v4, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v4

    const/4 v13, 0x1

    if-ne v13, v4, :cond_18

    move/from16 v25, v13

    goto :goto_10

    :cond_18
    const/16 v25, 0x0

    :goto_10
    const/16 v4, 0x9

    invoke-virtual {v2, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v5

    if-eqz v5, :cond_19

    goto :goto_11

    :cond_19
    const/4 v4, 0x3

    :goto_11
    invoke-virtual {v2, v8}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v5

    if-eqz v5, :cond_1a

    move v5, v8

    goto :goto_12

    :cond_1a
    const/4 v5, 0x4

    :goto_12
    invoke-virtual {v2, v5}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v24

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v21

    const/4 v4, 0x5

    invoke-virtual {v2, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v7

    if-eqz v7, :cond_1b

    move v7, v4

    goto :goto_13

    :cond_1b
    move v7, v5

    :goto_13
    invoke-virtual {v2, v7, v5}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v22

    invoke-virtual {v2, v7}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v23

    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    :goto_14
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    const/4 v5, 0x3

    if-eq v2, v5, :cond_1c

    invoke-static {v6}, Lzh8;->J(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_14

    :cond_1c
    new-instance v19, Lqq3;

    invoke-direct/range {v19 .. v25}, Lqq3;-><init>(IIILjava/lang/String;Ljava/lang/String;Z)V

    move-object/from16 v2, v19

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_c

    :cond_1d
    const/4 v4, 0x5

    const/4 v5, 0x3

    const/4 v13, 0x1

    invoke-static {v6}, Lzh8;->J(Lorg/xmlpull/v1/XmlPullParser;)V

    goto/16 :goto_c

    :cond_1e
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1f

    return-object v17

    :cond_1f
    new-instance v0, Lpq3;

    const/4 v5, 0x0

    new-array v2, v5, [Lqq3;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lqq3;

    invoke-direct {v0, v1}, Lpq3;-><init>([Lqq3;)V

    return-object v0

    :cond_20
    move-object/from16 v17, v2

    invoke-static {v6}, Lzh8;->J(Lorg/xmlpull/v1/XmlPullParser;)V

    return-object v17

    :cond_21
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "No start tag found"

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final B(Lf77;Z)Ljava/util/ArrayList;
    .locals 13

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Lf77;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    move v2, v1

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lnq7;->H0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    const-string v4, "[release-summary]"

    invoke-static {v3, v4, v1}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v5

    :cond_2
    invoke-interface {v5}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ld41;

    iget-boolean v6, v6, Ld41;->c:Z

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/ListIterator;->nextIndex()I

    move-result v5

    goto :goto_1

    :cond_3
    const/4 v5, -0x1

    :goto_1
    if-ltz v5, :cond_0

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v6, Ld41;

    invoke-static {v3, v4}, Lnq7;->q0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lnq7;->H0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    iget-object v8, v6, Ld41;->a:Ljava/lang/String;

    iget-boolean v9, v6, Ld41;->b:Z

    iget-boolean v10, v6, Ld41;->c:Z

    iget-boolean v11, v6, Ld41;->d:Z

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Ld41;

    invoke-direct/range {v7 .. v12}, Ld41;-><init>(Ljava/lang/String;ZZZLjava/lang/String;)V

    invoke-virtual {v0, v5, v7}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_4
    invoke-static {v3}, Lnq7;->H0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u2022"

    invoke-static {v3, v4, v1}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_6

    const-string v4, "-"

    invoke-static {v3, v4, v1}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_2

    :cond_5
    move v10, v1

    goto :goto_3

    :cond_6
    :goto_2
    move v10, v5

    :goto_3
    if-nez v10, :cond_7

    const-string v4, "**"

    invoke-static {v3, v4, v1}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-static {v3, v4, v1}, Luq7;->O(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_7

    goto :goto_4

    :cond_7
    if-nez v10, :cond_8

    const-string v4, "__"

    invoke-static {v3, v4, v1}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-static {v3, v4, v1}, Luq7;->O(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_8

    goto :goto_4

    :cond_8
    const/4 v4, 0x0

    :goto_4
    const-string v6, "\u2022 "

    invoke-static {v3, v6}, Lnq7;->q0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "- "

    invoke-static {v3, v6}, Lnq7;->q0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v4, :cond_9

    :goto_5
    move-object v7, v3

    goto :goto_6

    :cond_9
    invoke-static {v3, v4}, Lnq7;->q0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v4}, Lnq7;->r0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_5

    :goto_6
    new-instance v6, Ld41;

    if-eqz v4, :cond_a

    move v8, v5

    goto :goto_7

    :cond_a
    move v8, v1

    :goto_7
    if-eqz v4, :cond_b

    const-string v3, "v"

    invoke-static {v7, v3, v1}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_b

    move v9, v5

    goto :goto_8

    :cond_b
    move v9, v1

    :goto_8
    const/4 v11, 0x0

    invoke-direct/range {v6 .. v11}, Ld41;-><init>(Ljava/lang/String;ZZZLjava/lang/String;)V

    if-eqz v2, :cond_c

    if-eqz v9, :cond_c

    move v2, v1

    :cond_c
    const-string v3, "Test Options:"

    invoke-static {v7, v3, v5}, Lnq7;->Z(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_d

    move v2, v5

    :cond_d
    if-eqz p1, :cond_e

    if-eqz v2, :cond_e

    goto/16 :goto_0

    :cond_e
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_f
    return-object v0
.end method

.method public static C(Ljava/lang/String;Lfw6;)Lqw7;
    .locals 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "PRAGMA table_info(`"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "`)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lfw6;->p0(Ljava/lang/String;)Lnw6;

    move-result-object v2

    :try_start_0
    invoke-interface {v2}, Lnw6;->i0()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v7, 0x0

    const-string v9, "name"

    const/4 v10, 0x0

    if-nez v4, :cond_0

    :try_start_1
    sget-object v4, Lpv2;->a:Lpv2;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {v2, v10}, Lk55;->d(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v1, v0

    goto/16 :goto_c

    :cond_0
    :try_start_2
    invoke-static {v2, v9}, Lbb9;->o(Lnw6;Ljava/lang/String;)I

    move-result v4

    const-string v11, "type"

    invoke-static {v2, v11}, Lbb9;->o(Lnw6;Ljava/lang/String;)I

    move-result v11

    const-string v12, "notnull"

    invoke-static {v2, v12}, Lbb9;->o(Lnw6;Ljava/lang/String;)I

    move-result v12

    const-string v13, "pk"

    invoke-static {v2, v13}, Lbb9;->o(Lnw6;Ljava/lang/String;)I

    move-result v13

    const-string v14, "dflt_value"

    invoke-static {v2, v14}, Lbb9;->o(Lnw6;Ljava/lang/String;)I

    move-result v14

    new-instance v15, Ld65;

    invoke-direct {v15}, Ld65;-><init>()V

    :cond_1
    invoke-interface {v2, v4}, Lnw6;->R(I)Ljava/lang/String;

    move-result-object v17

    invoke-interface {v2, v11}, Lnw6;->R(I)Ljava/lang/String;

    move-result-object v18

    invoke-interface {v2, v12}, Lnw6;->getLong(I)J

    move-result-wide v19

    cmp-long v16, v19, v7

    if-eqz v16, :cond_2

    const/16 v19, 0x1

    goto :goto_0

    :cond_2
    const/16 v19, 0x0

    :goto_0
    invoke-interface {v2, v13}, Lnw6;->getLong(I)J

    move-result-wide v5

    long-to-int v5, v5

    invoke-interface {v2, v14}, Lnw6;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_3

    move-object/from16 v21, v10

    goto :goto_1

    :cond_3
    invoke-interface {v2, v14}, Lnw6;->R(I)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v21, v6

    :goto_1
    new-instance v16, Lnw7;

    const/16 v22, 0x2

    move/from16 v20, v5

    invoke-direct/range {v16 .. v22}, Lnw7;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    move-object/from16 v6, v16

    move-object/from16 v5, v17

    invoke-virtual {v15, v5, v6}, Ld65;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v2}, Lnw6;->i0()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v15}, Ld65;->b()Ld65;

    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-static {v2, v10}, Lk55;->d(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "PRAGMA foreign_key_list(`"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lfw6;->p0(Ljava/lang/String;)Lnw6;

    move-result-object v2

    :try_start_3
    const-string v5, "id"

    invoke-static {v2, v5}, Lbb9;->o(Lnw6;Ljava/lang/String;)I

    move-result v5

    const-string v6, "seq"

    invoke-static {v2, v6}, Lbb9;->o(Lnw6;Ljava/lang/String;)I

    move-result v6

    const-string v11, "table"

    invoke-static {v2, v11}, Lbb9;->o(Lnw6;Ljava/lang/String;)I

    move-result v11

    const-string v12, "on_delete"

    invoke-static {v2, v12}, Lbb9;->o(Lnw6;Ljava/lang/String;)I

    move-result v12

    const-string v13, "on_update"

    invoke-static {v2, v13}, Lbb9;->o(Lnw6;Ljava/lang/String;)I

    move-result v13

    invoke-static {v2}, Lho6;->M(Lnw6;)Ljava/util/List;

    move-result-object v14

    invoke-interface {v2}, Lnw6;->reset()V

    new-instance v15, Lw97;

    invoke-direct {v15}, Lw97;-><init>()V

    :goto_3
    invoke-interface {v2}, Lnw6;->i0()Z

    move-result v16

    if-eqz v16, :cond_8

    invoke-interface {v2, v6}, Lnw6;->getLong(I)J

    move-result-wide v16

    cmp-long v16, v16, v7

    if-eqz v16, :cond_4

    goto :goto_3

    :cond_4
    invoke-interface {v2, v5}, Lnw6;->getLong(I)J

    move-result-wide v7

    long-to-int v7, v7

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    move/from16 v19, v5

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_4
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_6

    move/from16 v21, v6

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object/from16 v22, v14

    move-object v14, v6

    check-cast v14, Luq3;

    iget v14, v14, Luq3;->a:I

    if-ne v14, v7, :cond_5

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    move/from16 v6, v21

    move-object/from16 v14, v22

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object v1, v0

    goto/16 :goto_b

    :cond_6
    move/from16 v21, v6

    move-object/from16 v22, v14

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Luq3;

    iget-object v7, v6, Luq3;->c:Ljava/lang/String;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v6, v6, Luq3;->d:Ljava/lang/String;

    invoke-virtual {v10, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_7
    new-instance v23, Low7;

    invoke-interface {v2, v11}, Lnw6;->R(I)Ljava/lang/String;

    move-result-object v24

    invoke-interface {v2, v12}, Lnw6;->R(I)Ljava/lang/String;

    move-result-object v25

    invoke-interface {v2, v13}, Lnw6;->R(I)Ljava/lang/String;

    move-result-object v26

    move-object/from16 v27, v8

    move-object/from16 v28, v10

    invoke-direct/range {v23 .. v28}, Low7;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    move-object/from16 v5, v23

    invoke-virtual {v15, v5}, Lw97;->add(Ljava/lang/Object;)Z

    move/from16 v5, v19

    move/from16 v6, v21

    move-object/from16 v14, v22

    const-wide/16 v7, 0x0

    const/4 v10, 0x0

    goto/16 :goto_3

    :cond_8
    invoke-static {v15}, Lsz8;->e(Lw97;)Lw97;

    move-result-object v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const/4 v6, 0x0

    invoke-static {v2, v6}, Lk55;->d(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "PRAGMA index_list(`"

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lfw6;->p0(Ljava/lang/String;)Lnw6;

    move-result-object v2

    :try_start_4
    invoke-static {v2, v9}, Lbb9;->o(Lnw6;Ljava/lang/String;)I

    move-result v3

    const-string v6, "origin"

    invoke-static {v2, v6}, Lbb9;->o(Lnw6;Ljava/lang/String;)I

    move-result v6

    const-string v7, "unique"

    invoke-static {v2, v7}, Lbb9;->o(Lnw6;Ljava/lang/String;)I

    move-result v7

    const/4 v8, -0x1

    if-eq v3, v8, :cond_9

    if-eq v6, v8, :cond_9

    if-ne v7, v8, :cond_a

    :cond_9
    const/4 v6, 0x0

    goto :goto_8

    :cond_a
    new-instance v8, Lw97;

    invoke-direct {v8}, Lw97;-><init>()V

    :goto_6
    invoke-interface {v2}, Lnw6;->i0()Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-interface {v2, v6}, Lnw6;->R(I)Ljava/lang/String;

    move-result-object v9

    const-string v10, "c"

    invoke-virtual {v10, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_b

    goto :goto_6

    :cond_b
    invoke-interface {v2, v3}, Lnw6;->R(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v2, v7}, Lnw6;->getLong(I)J

    move-result-wide v10

    const-wide/16 v12, 0x1

    cmp-long v10, v10, v12

    if-nez v10, :cond_c

    const/4 v10, 0x1

    goto :goto_7

    :cond_c
    const/4 v10, 0x0

    :goto_7
    invoke-static {v1, v9, v10}, Lho6;->N(Lfw6;Ljava/lang/String;Z)Lpw7;

    move-result-object v9
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-nez v9, :cond_d

    const/4 v10, 0x0

    invoke-static {v2, v10}, Lk55;->d(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    const/4 v10, 0x0

    goto :goto_9

    :cond_d
    :try_start_5
    invoke-virtual {v8, v9}, Lw97;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :catchall_2
    move-exception v0

    move-object v1, v0

    goto :goto_a

    :cond_e
    invoke-static {v8}, Lsz8;->e(Lw97;)Lw97;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    const/4 v6, 0x0

    invoke-static {v2, v6}, Lk55;->d(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    move-object v10, v1

    goto :goto_9

    :goto_8
    invoke-static {v2, v6}, Lk55;->d(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    move-object v10, v6

    :goto_9
    new-instance v1, Lqw7;

    invoke-direct {v1, v0, v4, v5, v10}, Lqw7;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    return-object v1

    :goto_a
    :try_start_6
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    move-exception v0

    invoke-static {v2, v1}, Lk55;->d(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v0

    :goto_b
    :try_start_7
    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :catchall_4
    move-exception v0

    invoke-static {v2, v1}, Lk55;->d(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v0

    :goto_c
    :try_start_8
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    :catchall_5
    move-exception v0

    invoke-static {v2, v1}, Lk55;->d(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static D(Landroid/content/res/Resources;I)Ljava/util/List;
    .locals 8

    if-nez p1, :cond_0

    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    :cond_0
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object v0

    :try_start_0
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->length()I

    move-result v1

    if-nez v1, :cond_1

    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    return-object p0

    :catchall_0
    move-exception p0

    goto :goto_3

    :cond_1
    :try_start_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/content/res/TypedArray;->getType(I)I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_4

    move p1, v2

    :goto_0
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->length()I

    move-result v3

    if-ge p1, v3, :cond_6

    invoke-virtual {v0, p1, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {p0, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    array-length v5, v3

    move v6, v2

    :goto_1
    if-ge v6, v5, :cond_2

    aget-object v7, v3, v6

    invoke-static {v7, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_2
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_4
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    array-length v3, p0

    move v4, v2

    :goto_2
    if-ge v4, v3, :cond_5

    aget-object v5, p0, v4

    invoke-static {v5, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_5
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_6
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    return-object v1

    :goto_3
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    throw p0
.end method

.method public static E([II)V
    .locals 13

    const/16 v0, 0xf

    aget v1, p0, v0

    const v2, 0xfffffff

    and-int v3, v1, v2

    const/16 v4, 0x1c

    ushr-int/2addr v1, v4

    add-int/2addr v1, p1

    int-to-long v5, v1

    const/4 p1, 0x0

    move-wide v7, v5

    :goto_0
    const-wide v9, 0xffffffffL

    const/16 v1, 0x8

    if-ge p1, v1, :cond_0

    aget v1, p0, p1

    int-to-long v11, v1

    and-long/2addr v9, v11

    add-long/2addr v7, v9

    long-to-int v1, v7

    and-int/2addr v1, v2

    aput v1, p0, p1

    shr-long/2addr v7, v4

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    add-long/2addr v7, v5

    :goto_1
    if-ge v1, v0, :cond_1

    aget p1, p0, v1

    int-to-long v5, p1

    and-long/2addr v5, v9

    add-long/2addr v7, v5

    long-to-int p1, v7

    and-int/2addr p1, v2

    aput p1, p0, v1

    shr-long/2addr v7, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    long-to-int p1, v7

    add-int/2addr v3, p1

    aput v3, p0, v0

    return-void
.end method

.method public static final F(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "SLF4J: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public static final G(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v0, "Reported exception:"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static H(Landroid/app/Activity;[Ljava/lang/String;I)V
    .locals 6

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_2

    aget-object v3, p1, v2

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-ge v3, v4, :cond_0

    aget-object v3, p1, v2

    const-string v4, "android.permission.POST_NOTIFICATIONS"

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Permission request for permissions "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, " must not contain null or empty values"

    invoke-static {p0, p1, p2}, Ldj7;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lc6;->f(Ljava/lang/String;)V

    return-void

    :cond_2
    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v2

    if-lez v2, :cond_3

    array-length v3, p1

    sub-int/2addr v3, v2

    new-array v3, v3, [Ljava/lang/String;

    goto :goto_1

    :cond_3
    move-object v3, p1

    :goto_1
    if-lez v2, :cond_6

    array-length v4, p1

    if-ne v2, v4, :cond_4

    return-void

    :cond_4
    move v2, v1

    :goto_2
    array-length v4, p1

    if-ge v1, v4, :cond_6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    add-int/lit8 v4, v2, 0x1

    aget-object v5, p1, v1

    aput-object v5, v3, v2

    move v2, v4

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_6
    invoke-virtual {p0, p1, p2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method public static final I(Lqt3;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    new-instance v0, Loe4;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2, v1}, Loe4;-><init>(Lyt3;Ljv1;I)V

    sget-object p0, Llv2;->a:Llv2;

    invoke-static {p0, v0}, Ll73;->B(Lox1;Lqt3;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static J(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 3

    const/4 v0, 0x1

    :goto_0
    if-lez v0, :cond_2

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static K(I[I[I)V
    .locals 0

    invoke-static {p1, p2}, Lzh8;->L([I[I)V

    :goto_0
    add-int/lit8 p0, p0, -0x1

    if-lez p0, :cond_0

    invoke-static {p2, p2}, Lzh8;->L([I[I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static L([I[I)V
    .locals 119

    const/4 v0, 0x0

    aget v1, p0, v0

    const/4 v2, 0x1

    aget v3, p0, v2

    const/4 v4, 0x2

    aget v5, p0, v4

    const/4 v6, 0x3

    aget v7, p0, v6

    const/4 v8, 0x4

    aget v9, p0, v8

    const/4 v10, 0x5

    aget v11, p0, v10

    const/4 v12, 0x6

    aget v13, p0, v12

    const/4 v14, 0x7

    aget v15, p0, v14

    const/16 v16, 0x8

    move/from16 v17, v0

    aget v0, p0, v16

    const/16 v18, 0x9

    move/from16 v19, v2

    aget v2, p0, v18

    const/16 v20, 0xa

    move/from16 v21, v4

    aget v4, p0, v20

    const/16 v22, 0xb

    move/from16 v23, v6

    aget v6, p0, v22

    const/16 v24, 0xc

    move/from16 v25, v8

    aget v8, p0, v24

    const/16 v26, 0xd

    move/from16 v27, v10

    aget v10, p0, v26

    const/16 v28, 0xe

    move/from16 v29, v12

    aget v12, p0, v28

    const/16 v30, 0xf

    move/from16 v31, v14

    aget v14, p0, v30

    move/from16 v32, v6

    mul-int/lit8 v6, v1, 0x2

    move/from16 v33, v7

    mul-int/lit8 v7, v3, 0x2

    move/from16 v34, v4

    mul-int/lit8 v4, v5, 0x2

    move/from16 v35, v5

    mul-int/lit8 v5, v33, 0x2

    move/from16 v36, v2

    mul-int/lit8 v2, v9, 0x2

    move/from16 p0, v2

    mul-int/lit8 v2, v11, 0x2

    move/from16 v37, v2

    mul-int/lit8 v2, v13, 0x2

    move/from16 v38, v2

    mul-int/lit8 v2, v0, 0x2

    move/from16 v39, v2

    mul-int/lit8 v2, v36, 0x2

    move/from16 v40, v6

    mul-int/lit8 v6, v34, 0x2

    move/from16 v41, v3

    mul-int/lit8 v3, v32, 0x2

    move/from16 v42, v8

    mul-int/lit8 v8, v42, 0x2

    move/from16 v43, v8

    mul-int/lit8 v8, v10, 0x2

    move/from16 v44, v8

    mul-int/lit8 v8, v12, 0x2

    move/from16 v45, v8

    add-int v8, v1, v0

    move/from16 v46, v8

    add-int v8, v41, v36

    move/from16 v47, v8

    add-int v8, v35, v34

    move/from16 v48, v8

    add-int v8, v33, v32

    move/from16 v49, v8

    add-int v8, v9, v42

    move/from16 v50, v8

    add-int v8, v11, v10

    move/from16 v51, v8

    add-int v8, v13, v12

    move/from16 v52, v8

    add-int v8, v15, v14

    move/from16 v53, v8

    mul-int/lit8 v8, v46, 0x2

    move/from16 v54, v8

    mul-int/lit8 v8, v47, 0x2

    move/from16 v55, v8

    mul-int/lit8 v8, v48, 0x2

    move/from16 v56, v8

    mul-int/lit8 v8, v49, 0x2

    move/from16 v57, v8

    mul-int/lit8 v8, v50, 0x2

    move/from16 v58, v8

    mul-int/lit8 v8, v51, 0x2

    move/from16 v59, v8

    mul-int/lit8 v8, v52, 0x2

    move/from16 v60, v2

    int-to-long v1, v1

    mul-long/2addr v1, v1

    move-wide/from16 v61, v1

    int-to-long v1, v15

    move-wide/from16 v63, v1

    int-to-long v1, v7

    mul-long v65, v63, v1

    move-wide/from16 v67, v1

    int-to-long v1, v13

    move-wide/from16 v69, v1

    int-to-long v1, v4

    mul-long v71, v69, v1

    add-long v71, v71, v65

    move-wide/from16 v65, v1

    int-to-long v1, v11

    int-to-long v4, v5

    mul-long v73, v1, v4

    add-long v73, v73, v71

    move-wide/from16 v71, v1

    int-to-long v1, v9

    mul-long v75, v1, v1

    add-long v75, v75, v73

    move-wide/from16 v73, v1

    int-to-long v0, v0

    mul-long/2addr v0, v0

    int-to-long v13, v14

    move-wide/from16 v77, v0

    move/from16 v2, v60

    int-to-long v0, v2

    mul-long v79, v13, v0

    int-to-long v11, v12

    int-to-long v6, v6

    mul-long v81, v11, v6

    add-long v81, v81, v79

    int-to-long v9, v10

    int-to-long v2, v3

    mul-long v79, v9, v2

    add-long v79, v79, v81

    move-wide/from16 v81, v0

    move/from16 v15, v42

    int-to-long v0, v15

    mul-long v83, v0, v0

    add-long v83, v83, v79

    move-wide/from16 v79, v0

    move/from16 v15, v46

    int-to-long v0, v15

    mul-long/2addr v0, v0

    move-wide/from16 v85, v0

    move/from16 v15, v53

    int-to-long v0, v15

    move-wide/from16 v87, v0

    move/from16 v15, v55

    int-to-long v0, v15

    const-wide v89, 0xffffffffL

    and-long v0, v0, v89

    mul-long v91, v87, v0

    move/from16 v15, v52

    move-wide/from16 v52, v0

    int-to-long v0, v15

    move/from16 v15, v56

    move-wide/from16 v55, v0

    int-to-long v0, v15

    and-long v0, v0, v89

    mul-long v93, v55, v0

    add-long v93, v93, v91

    move-wide/from16 v91, v0

    move/from16 v15, v51

    int-to-long v0, v15

    move-wide/from16 v95, v0

    move/from16 v15, v57

    int-to-long v0, v15

    and-long v0, v0, v89

    mul-long v97, v95, v0

    add-long v97, v97, v93

    move/from16 v15, v50

    move-wide/from16 v50, v0

    int-to-long v0, v15

    mul-long v93, v0, v0

    add-long v93, v93, v97

    add-long v77, v61, v77

    add-long v77, v77, v93

    move-wide/from16 v97, v0

    sub-long v0, v77, v75

    long-to-int v15, v0

    const v42, 0xfffffff

    and-int v15, v15, v42

    const/16 v46, 0x1c

    ushr-long v0, v0, v46

    add-long v83, v83, v85

    sub-long v83, v83, v61

    move-wide/from16 v60, v0

    add-long v0, v83, v93

    move-wide/from16 v75, v2

    long-to-int v2, v0

    and-int v2, v2, v42

    ushr-long v0, v0, v46

    move-wide/from16 v77, v0

    move/from16 v3, v41

    int-to-long v0, v3

    move/from16 v3, v40

    move-wide/from16 v40, v0

    int-to-long v0, v3

    mul-long v83, v40, v0

    mul-long v85, v63, v65

    mul-long v93, v69, v4

    add-long v93, v93, v85

    move/from16 v3, p0

    move-wide/from16 v85, v0

    int-to-long v0, v3

    mul-long v99, v71, v0

    add-long v99, v99, v93

    move-wide/from16 v93, v0

    move/from16 v3, v36

    int-to-long v0, v3

    move-wide/from16 v101, v0

    move/from16 v3, v39

    int-to-long v0, v3

    mul-long v103, v101, v0

    mul-long v105, v13, v6

    mul-long v107, v11, v75

    add-long v107, v107, v105

    move-wide/from16 v105, v0

    move/from16 v3, v43

    int-to-long v0, v3

    mul-long v109, v9, v0

    add-long v109, v109, v107

    move-wide/from16 v107, v0

    move/from16 v3, v47

    int-to-long v0, v3

    move-wide/from16 v111, v0

    move/from16 v3, v54

    int-to-long v0, v3

    and-long v0, v0, v89

    mul-long v113, v111, v0

    mul-long v115, v87, v91

    mul-long v117, v55, v50

    add-long v117, v117, v115

    move/from16 v3, v58

    move-wide/from16 v57, v0

    int-to-long v0, v3

    and-long v0, v0, v89

    mul-long v115, v95, v0

    add-long v115, v115, v117

    add-long v103, v83, v103

    add-long v103, v103, v115

    sub-long v103, v103, v99

    move-wide/from16 v99, v0

    add-long v0, v103, v60

    long-to-int v3, v0

    and-int v3, v3, v42

    ushr-long v0, v0, v46

    add-long v109, v109, v113

    sub-long v109, v109, v83

    add-long v109, v109, v115

    move-wide/from16 v60, v0

    add-long v0, v109, v77

    move/from16 p0, v3

    long-to-int v3, v0

    and-int v3, v3, v42

    ushr-long v0, v0, v46

    move-wide/from16 v77, v0

    move/from16 v0, v35

    int-to-long v0, v0

    mul-long v35, v0, v85

    mul-long v39, v40, v40

    add-long v39, v39, v35

    mul-long v35, v63, v4

    mul-long v83, v69, v93

    add-long v83, v83, v35

    mul-long v35, v71, v71

    add-long v35, v35, v83

    move-wide/from16 v83, v0

    move/from16 v0, v34

    int-to-long v0, v0

    mul-long v103, v0, v105

    mul-long v101, v101, v101

    add-long v101, v101, v103

    mul-long v103, v13, v75

    mul-long v109, v11, v107

    add-long v109, v109, v103

    mul-long v103, v9, v9

    add-long v103, v103, v109

    move-wide/from16 v109, v0

    move/from16 v0, v48

    int-to-long v0, v0

    mul-long v47, v0, v57

    mul-long v111, v111, v111

    add-long v111, v111, v47

    mul-long v47, v87, v50

    mul-long v113, v55, v99

    add-long v113, v113, v47

    mul-long v47, v95, v95

    add-long v47, v47, v113

    add-long v101, v39, v101

    add-long v101, v101, v47

    sub-long v101, v101, v35

    move-wide/from16 v34, v0

    add-long v0, v101, v60

    move/from16 v36, v3

    long-to-int v3, v0

    and-int v3, v3, v42

    ushr-long v0, v0, v46

    add-long v103, v103, v111

    sub-long v103, v103, v39

    add-long v103, v103, v47

    move-wide/from16 v39, v0

    add-long v0, v103, v77

    move/from16 v41, v3

    long-to-int v3, v0

    and-int v3, v3, v42

    ushr-long v0, v0, v46

    move-wide/from16 v47, v0

    move/from16 v0, v33

    int-to-long v0, v0

    mul-long v60, v0, v85

    mul-long v77, v83, v67

    add-long v77, v77, v60

    mul-long v60, v63, v93

    move-wide/from16 v93, v0

    move/from16 v0, v37

    int-to-long v0, v0

    mul-long v101, v69, v0

    add-long v101, v101, v60

    move-wide/from16 v60, v0

    move/from16 v0, v32

    int-to-long v0, v0

    mul-long v32, v0, v105

    mul-long v103, v109, v81

    add-long v103, v103, v32

    mul-long v32, v13, v107

    move-wide/from16 v107, v0

    move/from16 v0, v44

    int-to-long v0, v0

    mul-long v43, v11, v0

    add-long v43, v43, v32

    move-wide/from16 v32, v0

    move/from16 v0, v49

    int-to-long v0, v0

    mul-long v111, v0, v57

    mul-long v113, v34, v52

    add-long v113, v113, v111

    mul-long v99, v99, v87

    move-wide/from16 v111, v0

    move/from16 v0, v59

    int-to-long v0, v0

    and-long v0, v0, v89

    mul-long v115, v55, v0

    add-long v115, v115, v99

    add-long v103, v77, v103

    add-long v103, v103, v115

    sub-long v103, v103, v101

    move-wide/from16 v99, v0

    add-long v0, v103, v39

    move/from16 v37, v3

    long-to-int v3, v0

    and-int v3, v3, v42

    ushr-long v0, v0, v46

    add-long v43, v43, v113

    sub-long v43, v43, v77

    add-long v43, v43, v115

    move-wide/from16 v39, v0

    add-long v0, v43, v47

    move/from16 v43, v3

    long-to-int v3, v0

    and-int v3, v3, v42

    ushr-long v0, v0, v46

    mul-long v47, v73, v85

    mul-long v77, v93, v67

    add-long v77, v77, v47

    mul-long v47, v83, v83

    add-long v47, v47, v77

    mul-long v59, v63, v60

    mul-long v61, v69, v69

    add-long v61, v61, v59

    mul-long v59, v79, v105

    mul-long v77, v107, v81

    add-long v77, v77, v59

    mul-long v59, v109, v109

    add-long v59, v59, v77

    mul-long v32, v32, v13

    mul-long v77, v11, v11

    add-long v77, v77, v32

    mul-long v32, v97, v57

    mul-long v83, v111, v52

    add-long v83, v83, v32

    mul-long v32, v34, v34

    add-long v32, v32, v83

    mul-long v34, v87, v99

    mul-long v83, v55, v55

    add-long v83, v83, v34

    add-long v59, v47, v59

    add-long v59, v59, v83

    sub-long v59, v59, v61

    move-wide/from16 v34, v0

    add-long v0, v59, v39

    move/from16 v39, v3

    long-to-int v3, v0

    and-int v3, v3, v42

    ushr-long v0, v0, v46

    add-long v77, v77, v32

    sub-long v77, v77, v47

    add-long v77, v77, v83

    move-wide/from16 v32, v0

    add-long v0, v77, v34

    move/from16 v34, v3

    long-to-int v3, v0

    and-int v3, v3, v42

    ushr-long v0, v0, v46

    mul-long v47, v71, v85

    mul-long v59, v73, v67

    add-long v59, v59, v47

    mul-long v47, v93, v65

    add-long v47, v47, v59

    move-wide/from16 v59, v0

    move/from16 v0, v38

    int-to-long v0, v0

    mul-long v0, v0, v63

    mul-long v61, v9, v105

    mul-long v77, v79, v81

    add-long v77, v77, v61

    mul-long v61, v107, v6

    add-long v61, v61, v77

    move-wide/from16 v77, v0

    move/from16 v0, v45

    int-to-long v0, v0

    mul-long/2addr v0, v13

    mul-long v44, v95, v57

    mul-long v83, v97, v52

    add-long v83, v83, v44

    mul-long v44, v111, v91

    add-long v44, v44, v83

    move-wide/from16 v83, v0

    int-to-long v0, v8

    and-long v0, v0, v89

    mul-long v0, v0, v87

    add-long v61, v47, v61

    add-long v61, v61, v0

    sub-long v61, v61, v77

    move-wide/from16 v77, v0

    add-long v0, v61, v32

    long-to-int v8, v0

    and-int v8, v8, v42

    ushr-long v0, v0, v46

    add-long v32, v83, v44

    sub-long v32, v32, v47

    add-long v32, v32, v77

    move-wide/from16 v44, v0

    add-long v0, v32, v59

    move/from16 v32, v3

    long-to-int v3, v0

    and-int v3, v3, v42

    ushr-long v0, v0, v46

    mul-long v47, v69, v85

    mul-long v59, v71, v67

    add-long v59, v59, v47

    mul-long v47, v73, v65

    add-long v47, v47, v59

    mul-long v59, v93, v93

    add-long v59, v59, v47

    mul-long v47, v63, v63

    mul-long v61, v11, v105

    mul-long v77, v9, v81

    add-long v77, v77, v61

    mul-long v61, v79, v6

    add-long v61, v61, v77

    mul-long v77, v107, v107

    add-long v77, v77, v61

    mul-long v61, v13, v13

    mul-long v83, v55, v57

    mul-long v89, v95, v52

    add-long v89, v89, v83

    mul-long v83, v97, v91

    add-long v83, v83, v89

    mul-long v89, v111, v111

    add-long v89, v89, v83

    mul-long v83, v87, v87

    add-long v77, v59, v77

    add-long v77, v77, v83

    sub-long v77, v77, v47

    move-wide/from16 v47, v0

    add-long v0, v77, v44

    move/from16 v33, v3

    long-to-int v3, v0

    and-int v3, v3, v42

    ushr-long v0, v0, v46

    add-long v61, v61, v89

    sub-long v61, v61, v59

    add-long v61, v61, v83

    move-wide/from16 v44, v0

    add-long v0, v61, v47

    move/from16 v35, v3

    long-to-int v3, v0

    and-int v3, v3, v42

    ushr-long v0, v0, v46

    mul-long v47, v63, v85

    mul-long v59, v69, v67

    add-long v59, v59, v47

    mul-long v47, v71, v65

    add-long v47, v47, v59

    mul-long v4, v4, v73

    add-long v4, v4, v47

    mul-long v13, v13, v105

    mul-long v11, v11, v81

    add-long/2addr v11, v13

    mul-long/2addr v9, v6

    add-long/2addr v9, v11

    mul-long v6, v79, v75

    add-long/2addr v6, v9

    mul-long v9, v87, v57

    mul-long v11, v55, v52

    add-long/2addr v11, v9

    mul-long v9, v95, v91

    add-long/2addr v9, v11

    mul-long v11, v97, v50

    add-long/2addr v11, v9

    add-long/2addr v6, v4

    add-long v6, v6, v44

    long-to-int v9, v6

    and-int v9, v9, v42

    ushr-long v6, v6, v46

    sub-long/2addr v11, v4

    add-long/2addr v11, v0

    long-to-int v0, v11

    and-int v0, v0, v42

    ushr-long v4, v11, v46

    add-long/2addr v6, v4

    int-to-long v1, v2

    add-long/2addr v6, v1

    long-to-int v1, v6

    and-int v1, v1, v42

    ushr-long v6, v6, v46

    int-to-long v10, v15

    add-long/2addr v4, v10

    long-to-int v2, v4

    and-int v2, v2, v42

    ushr-long v4, v4, v46

    long-to-int v6, v6

    add-int v6, v36, v6

    long-to-int v4, v4

    add-int v4, p0, v4

    aput v2, p1, v17

    aput v4, p1, v19

    aput v41, p1, v21

    aput v43, p1, v23

    aput v34, p1, v25

    aput v8, p1, v27

    aput v35, p1, v29

    aput v9, p1, v31

    aput v1, p1, v16

    aput v6, p1, v18

    aput v37, p1, v20

    aput v39, p1, v22

    aput v32, p1, v24

    aput v33, p1, v26

    aput v3, p1, v28

    aput v0, p1, v30

    return-void
.end method

.method public static M([I[I[I)V
    .locals 49

    const/4 v0, 0x0

    aget v1, p0, v0

    const/4 v2, 0x1

    aget v3, p0, v2

    const/4 v4, 0x2

    aget v5, p0, v4

    const/4 v6, 0x3

    aget v7, p0, v6

    const/4 v8, 0x4

    aget v9, p0, v8

    const/4 v10, 0x5

    aget v11, p0, v10

    const/4 v12, 0x6

    aget v13, p0, v12

    const/4 v14, 0x7

    aget v15, p0, v14

    const/16 v16, 0x8

    aget v17, p0, v16

    const/16 v18, 0x9

    aget v19, p0, v18

    const/16 v20, 0xa

    aget v21, p0, v20

    const/16 v22, 0xb

    aget v23, p0, v22

    const/16 v24, 0xc

    aget v25, p0, v24

    const/16 v26, 0xd

    aget v27, p0, v26

    const/16 v28, 0xe

    aget v29, p0, v28

    const/16 v30, 0xf

    aget v31, p0, v30

    aget v32, p1, v0

    aget v33, p1, v2

    aget v34, p1, v4

    aget v35, p1, v6

    aget v36, p1, v8

    aget v37, p1, v10

    aget v38, p1, v12

    aget v39, p1, v14

    aget v40, p1, v16

    aget v41, p1, v18

    aget v42, p1, v20

    aget v43, p1, v22

    aget v44, p1, v24

    aget v45, p1, v26

    aget v46, p1, v28

    aget v47, p1, v30

    const v48, 0x1ffffffe

    add-int v1, v1, v48

    sub-int v1, v1, v32

    add-int v3, v3, v48

    sub-int v3, v3, v33

    add-int v5, v5, v48

    sub-int v5, v5, v34

    add-int v7, v7, v48

    sub-int v7, v7, v35

    add-int v9, v9, v48

    sub-int v9, v9, v36

    add-int v11, v11, v48

    sub-int v11, v11, v37

    add-int v13, v13, v48

    sub-int v13, v13, v38

    add-int v15, v15, v48

    sub-int v15, v15, v39

    const v32, 0x1ffffffc

    add-int v17, v17, v32

    sub-int v17, v17, v40

    add-int v19, v19, v48

    sub-int v19, v19, v41

    add-int v21, v21, v48

    sub-int v21, v21, v42

    add-int v23, v23, v48

    sub-int v23, v23, v43

    add-int v25, v25, v48

    sub-int v25, v25, v44

    add-int v27, v27, v48

    sub-int v27, v27, v45

    add-int v29, v29, v48

    sub-int v29, v29, v46

    add-int v31, v31, v48

    sub-int v31, v31, v47

    ushr-int/lit8 v32, v3, 0x1c

    add-int v5, v5, v32

    const v32, 0xfffffff

    and-int v3, v3, v32

    ushr-int/lit8 v33, v11, 0x1c

    add-int v13, v13, v33

    and-int v11, v11, v32

    ushr-int/lit8 v33, v19, 0x1c

    add-int v21, v21, v33

    and-int v19, v19, v32

    ushr-int/lit8 v33, v27, 0x1c

    add-int v29, v29, v33

    and-int v27, v27, v32

    ushr-int/lit8 v33, v5, 0x1c

    add-int v7, v7, v33

    and-int v5, v5, v32

    ushr-int/lit8 v33, v13, 0x1c

    add-int v15, v15, v33

    and-int v13, v13, v32

    ushr-int/lit8 v33, v21, 0x1c

    add-int v23, v23, v33

    and-int v21, v21, v32

    ushr-int/lit8 v33, v29, 0x1c

    add-int v31, v31, v33

    and-int v29, v29, v32

    ushr-int/lit8 v33, v31, 0x1c

    and-int v31, v31, v32

    add-int v1, v1, v33

    add-int v17, v17, v33

    ushr-int/lit8 v33, v7, 0x1c

    add-int v9, v9, v33

    and-int v7, v7, v32

    ushr-int/lit8 v33, v15, 0x1c

    add-int v17, v17, v33

    and-int v15, v15, v32

    ushr-int/lit8 v33, v23, 0x1c

    add-int v25, v25, v33

    and-int v23, v23, v32

    ushr-int/lit8 v33, v1, 0x1c

    add-int v3, v3, v33

    and-int v1, v1, v32

    ushr-int/lit8 v33, v9, 0x1c

    add-int v11, v11, v33

    and-int v9, v9, v32

    ushr-int/lit8 v33, v17, 0x1c

    add-int v19, v19, v33

    and-int v17, v17, v32

    ushr-int/lit8 v33, v25, 0x1c

    add-int v27, v27, v33

    and-int v25, v25, v32

    aput v1, p2, v0

    aput v3, p2, v2

    aput v5, p2, v4

    aput v7, p2, v6

    aput v9, p2, v8

    aput v11, p2, v10

    aput v13, p2, v12

    aput v15, p2, v14

    aput v17, p2, v16

    aput v19, p2, v18

    aput v21, p2, v20

    aput v23, p2, v22

    aput v25, p2, v24

    aput v27, p2, v26

    aput v29, p2, v28

    aput v31, p2, v30

    return-void
.end method

.method public static N(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "No error message: "

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    :try_start_0
    new-instance v1, Ldu9;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Ldu9;-><init>(I)V

    invoke-virtual {v1, p0}, Ldu9;->zza(Ljava/lang/String;)Lf59;

    iget-object v2, v1, Ldu9;->b:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object p0, v1, Ldu9;->b:Ljava/lang/String;

    return-object p0

    :cond_0
    new-instance v1, Ld49;

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    new-instance v0, Ld49;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Json conversion failed! "

    invoke-static {v2, v1}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static O(Ljava/lang/String;Lf59;)Lf59;
    .locals 2

    :try_start_0
    invoke-interface {p1, p0}, Lf59;->zza(Ljava/lang/String;)Lf59;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Ld49;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Json conversion failed! "

    invoke-static {v1, v0}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static final a(Ljava/util/List;Lib2;Lkv1;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p2, Lva2;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lva2;

    iget v1, v0, Lva2;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lva2;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lva2;

    invoke-direct {v0, p2}, Lkv1;-><init>(Ljv1;)V

    :goto_0
    iget-object p2, v0, Lva2;->c:Ljava/lang/Object;

    iget v1, v0, Lva2;->d:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    sget-object v5, Lyx1;->a:Lyx1;

    if-eqz v1, :cond_3

    if-eq v1, v4, :cond_2

    if-ne v1, v3, :cond_1

    iget-object p0, v0, Lva2;->b:Ljava/util/Iterator;

    check-cast p0, Ljava/util/Iterator;

    iget-object p1, v0, Lva2;->a:Ljava/io/Serializable;

    check-cast p1, Llh6;

    :try_start_0
    invoke-static {p2}, Llg7;->H(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p2

    goto :goto_3

    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {p0}, Ll0;->e(Ljava/lang/String;)V

    return-object v2

    :cond_2
    iget-object p0, v0, Lva2;->a:Ljava/io/Serializable;

    check-cast p0, Ljava/util/List;

    invoke-static {p2}, Llg7;->H(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p2}, Llg7;->H(Ljava/lang/Object;)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lxa2;

    invoke-direct {v1, p0, p2, v2}, Lxa2;-><init>(Ljava/util/List;Ljava/util/ArrayList;Ljv1;)V

    iput-object p2, v0, Lva2;->a:Ljava/io/Serializable;

    iput v4, v0, Lva2;->d:I

    invoke-virtual {p1, v1, v0}, Lib2;->a(Lxa2;Lkv1;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v5, :cond_4

    goto :goto_4

    :cond_4
    move-object p0, p2

    :goto_1
    new-instance p1, Llh6;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_5
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lmt3;

    :try_start_1
    iput-object p1, v0, Lva2;->a:Ljava/io/Serializable;

    move-object v1, p0

    check-cast v1, Ljava/util/Iterator;

    iput-object v1, v0, Lva2;->b:Ljava/util/Iterator;

    iput v3, v0, Lva2;->d:I

    invoke-interface {p2, v0}, Lmt3;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p2, v5, :cond_5

    goto :goto_4

    :goto_3
    iget-object v1, p1, Llh6;->a:Ljava/lang/Object;

    if-nez v1, :cond_6

    iput-object p2, p1, Llh6;->a:Ljava/lang/Object;

    goto :goto_2

    :cond_6
    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v1, p2}, Lyc9;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_7
    iget-object p0, p1, Llh6;->a:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Throwable;

    if-nez p0, :cond_8

    sget-object v5, Lbe8;->a:Lbe8;

    :goto_4
    return-object v5

    :cond_8
    throw p0
.end method

.method public static b([I[I[I)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    aget v1, p0, v0

    aget v2, p1, v0

    add-int/2addr v1, v2

    aput v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static c(II)I
    .locals 1

    const v0, 0xffffff

    and-int/2addr p0, v0

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method

.method public static d([I)V
    .locals 34

    const/4 v0, 0x0

    aget v1, p0, v0

    const/4 v2, 0x1

    aget v3, p0, v2

    const/4 v4, 0x2

    aget v5, p0, v4

    const/4 v6, 0x3

    aget v7, p0, v6

    const/4 v8, 0x4

    aget v9, p0, v8

    const/4 v10, 0x5

    aget v11, p0, v10

    const/4 v12, 0x6

    aget v13, p0, v12

    const/4 v14, 0x7

    aget v15, p0, v14

    const/16 v16, 0x8

    aget v17, p0, v16

    const/16 v18, 0x9

    aget v19, p0, v18

    const/16 v20, 0xa

    aget v21, p0, v20

    const/16 v22, 0xb

    aget v23, p0, v22

    const/16 v24, 0xc

    aget v25, p0, v24

    const/16 v26, 0xd

    aget v27, p0, v26

    const/16 v28, 0xe

    aget v29, p0, v28

    const/16 v30, 0xf

    aget v31, p0, v30

    ushr-int/lit8 v32, v1, 0x1c

    add-int v3, v3, v32

    const v32, 0xfffffff

    and-int v1, v1, v32

    ushr-int/lit8 v33, v9, 0x1c

    add-int v11, v11, v33

    and-int v9, v9, v32

    ushr-int/lit8 v33, v17, 0x1c

    add-int v19, v19, v33

    and-int v17, v17, v32

    ushr-int/lit8 v33, v25, 0x1c

    add-int v27, v27, v33

    and-int v25, v25, v32

    ushr-int/lit8 v33, v3, 0x1c

    add-int v5, v5, v33

    and-int v3, v3, v32

    ushr-int/lit8 v33, v11, 0x1c

    add-int v13, v13, v33

    and-int v11, v11, v32

    ushr-int/lit8 v33, v19, 0x1c

    add-int v21, v21, v33

    and-int v19, v19, v32

    ushr-int/lit8 v33, v27, 0x1c

    add-int v29, v29, v33

    and-int v27, v27, v32

    ushr-int/lit8 v33, v5, 0x1c

    add-int v7, v7, v33

    and-int v5, v5, v32

    ushr-int/lit8 v33, v13, 0x1c

    add-int v15, v15, v33

    and-int v13, v13, v32

    ushr-int/lit8 v33, v21, 0x1c

    add-int v23, v23, v33

    and-int v21, v21, v32

    ushr-int/lit8 v33, v29, 0x1c

    add-int v31, v31, v33

    and-int v29, v29, v32

    ushr-int/lit8 v33, v31, 0x1c

    and-int v31, v31, v32

    add-int v1, v1, v33

    add-int v17, v17, v33

    ushr-int/lit8 v33, v7, 0x1c

    add-int v9, v9, v33

    and-int v7, v7, v32

    ushr-int/lit8 v33, v15, 0x1c

    add-int v17, v17, v33

    and-int v15, v15, v32

    ushr-int/lit8 v33, v23, 0x1c

    add-int v25, v25, v33

    and-int v23, v23, v32

    ushr-int/lit8 v33, v1, 0x1c

    add-int v3, v3, v33

    and-int v1, v1, v32

    ushr-int/lit8 v33, v9, 0x1c

    add-int v11, v11, v33

    and-int v9, v9, v32

    ushr-int/lit8 v33, v17, 0x1c

    add-int v19, v19, v33

    and-int v17, v17, v32

    ushr-int/lit8 v33, v25, 0x1c

    add-int v27, v27, v33

    and-int v25, v25, v32

    aput v1, p0, v0

    aput v3, p0, v2

    aput v5, p0, v4

    aput v7, p0, v6

    aput v9, p0, v8

    aput v11, p0, v10

    aput v13, p0, v12

    aput v15, p0, v14

    aput v17, p0, v16

    aput v19, p0, v18

    aput v21, p0, v20

    aput v23, p0, v22

    aput v25, p0, v24

    aput v27, p0, v26

    aput v29, p0, v28

    aput v31, p0, v30

    return-void
.end method

.method public static e(Landroid/content/Context;Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-ge v1, v2, :cond_1

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-static {v1, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance p1, Lzo5;

    invoke-direct {p1, p0}, Lzo5;-><init>(Landroid/content/Context;)V

    iget-object p0, p1, Lzo5;->a:Landroid/app/NotificationManager;

    invoke-virtual {p0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result p0

    if-eqz p0, :cond_0

    return v0

    :cond_0
    const/4 p0, -0x1

    return p0

    :cond_1
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p0

    return p0

    :cond_2
    const-string p0, "permission must be non-null"

    invoke-static {p0}, Lf6;->n(Ljava/lang/String;)V

    return v0
.end method

.method public static f(II[I[I)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    aget v1, p3, v0

    add-int v2, p1, v0

    aget v2, p2, v2

    xor-int/2addr v2, v1

    and-int/2addr v2, p0

    xor-int/2addr v1, v2

    aput v1, p3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static g(II[I[I)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    add-int v1, p1, v0

    add-int v2, p0, v0

    aget v2, p2, v2

    aput v2, p3, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static h(I[I[I)V
    .locals 4

    const/4 v0, 0x0

    rsub-int/lit8 p0, p0, 0x0

    :goto_0
    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    aget v1, p1, v0

    aget v2, p2, v0

    xor-int v3, v1, v2

    and-int/2addr v3, p0

    xor-int/2addr v1, v3

    aput v1, p1, v0

    xor-int v1, v2, v3

    aput v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static i(II[I[I)V
    .locals 8

    aget v0, p2, p0

    add-int/lit8 v1, p0, 0x1

    aget v1, p2, v1

    add-int/lit8 v2, p0, 0x2

    aget v2, p2, v2

    add-int/lit8 v3, p0, 0x3

    aget v3, p2, v3

    add-int/lit8 v4, p0, 0x4

    aget v4, p2, v4

    add-int/lit8 v5, p0, 0x5

    aget v5, p2, v5

    add-int/lit8 p0, p0, 0x6

    aget p0, p2, p0

    const p2, 0xfffffff

    and-int v6, v0, p2

    aput v6, p3, p1

    add-int/lit8 v6, p1, 0x1

    ushr-int/lit8 v0, v0, 0x1c

    shl-int/lit8 v7, v1, 0x4

    or-int/2addr v0, v7

    and-int/2addr v0, p2

    aput v0, p3, v6

    add-int/lit8 v0, p1, 0x2

    ushr-int/lit8 v1, v1, 0x18

    shl-int/lit8 v6, v2, 0x8

    or-int/2addr v1, v6

    and-int/2addr v1, p2

    aput v1, p3, v0

    add-int/lit8 v0, p1, 0x3

    ushr-int/lit8 v1, v2, 0x14

    shl-int/lit8 v2, v3, 0xc

    or-int/2addr v1, v2

    and-int/2addr v1, p2

    aput v1, p3, v0

    add-int/lit8 v0, p1, 0x4

    ushr-int/lit8 v1, v3, 0x10

    shl-int/lit8 v2, v4, 0x10

    or-int/2addr v1, v2

    and-int/2addr v1, p2

    aput v1, p3, v0

    add-int/lit8 v0, p1, 0x5

    ushr-int/lit8 v1, v4, 0xc

    shl-int/lit8 v2, v5, 0x14

    or-int/2addr v1, v2

    and-int/2addr v1, p2

    aput v1, p3, v0

    add-int/lit8 v0, p1, 0x6

    ushr-int/lit8 v1, v5, 0x8

    shl-int/lit8 v2, p0, 0x18

    or-int/2addr v1, v2

    and-int/2addr p2, v1

    aput p2, p3, v0

    add-int/lit8 p1, p1, 0x7

    ushr-int/lit8 p0, p0, 0x4

    aput p0, p3, p1

    return-void
.end method

.method public static j(II[B[I)V
    .locals 3

    aget-byte v0, p2, p0

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p0, 0x1

    aget-byte v1, p2, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p0, 0x2

    aget-byte v1, p2, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 v1, p0, 0x3

    aget-byte v1, p2, v1

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    add-int/lit8 v1, p0, 0x4

    aget-byte v1, p2, v1

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v2, p0, 0x5

    aget-byte v2, p2, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    add-int/lit8 p0, p0, 0x6

    aget-byte p0, p2, p0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v1

    const p2, 0xfffffff

    and-int/2addr p2, v0

    aput p2, p3, p1

    add-int/lit8 p1, p1, 0x1

    ushr-int/lit8 p2, v0, 0x1c

    shl-int/lit8 p0, p0, 0x4

    or-int/2addr p0, p2

    aput p0, p3, p1

    return-void
.end method

.method public static final k(Lvi1;)Loq8;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lvi1;->f:Ljava/lang/String;

    iget-object p0, p0, Lvi1;->a:Ldd1;

    sget-object v1, Ldd1;->WebDav:Ldd1;

    if-eq p0, v1, :cond_0

    sget-object p0, Loq8;->i:Loq8;

    return-object p0

    :cond_0
    const-string p0, "Nextcloud"

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Lnq7;->Z(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Loq8;->j:Loq8;

    return-object p0

    :cond_1
    const-string p0, "ownCloud"

    invoke-static {v0, p0, v1}, Lnq7;->Z(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Loq8;->k:Loq8;

    return-object p0

    :cond_2
    sget-object p0, Loq8;->i:Loq8;

    return-object p0
.end method

.method public static l([B[I)V
    .locals 3

    const/4 v0, 0x0

    invoke-static {v0, v0, p0, p1}, Lzh8;->n(II[B[I)V

    const/4 v0, 0x2

    const/4 v1, 0x7

    invoke-static {v0, v1, p0, p1}, Lzh8;->n(II[B[I)V

    const/4 v0, 0x4

    const/16 v1, 0xe

    invoke-static {v0, v1, p0, p1}, Lzh8;->n(II[B[I)V

    const/4 v0, 0x6

    const/16 v2, 0x15

    invoke-static {v0, v2, p0, p1}, Lzh8;->n(II[B[I)V

    const/16 v0, 0x8

    const/16 v2, 0x1c

    invoke-static {v0, v2, p0, p1}, Lzh8;->n(II[B[I)V

    const/16 v0, 0xa

    const/16 v2, 0x23

    invoke-static {v0, v2, p0, p1}, Lzh8;->n(II[B[I)V

    const/16 v0, 0xc

    const/16 v2, 0x2a

    invoke-static {v0, v2, p0, p1}, Lzh8;->n(II[B[I)V

    const/16 v0, 0x31

    invoke-static {v1, v0, p0, p1}, Lzh8;->n(II[B[I)V

    return-void
.end method

.method public static m(II[I[I)V
    .locals 7

    aget v0, p2, p0

    add-int/lit8 v1, p0, 0x1

    aget v1, p2, v1

    add-int/lit8 v2, p0, 0x2

    aget v2, p2, v2

    add-int/lit8 v3, p0, 0x3

    aget v3, p2, v3

    add-int/lit8 v4, p0, 0x4

    aget v4, p2, v4

    add-int/lit8 v5, p0, 0x5

    aget v5, p2, v5

    add-int/lit8 v6, p0, 0x6

    aget v6, p2, v6

    add-int/lit8 p0, p0, 0x7

    aget p0, p2, p0

    shl-int/lit8 p2, v1, 0x1c

    or-int/2addr p2, v0

    aput p2, p3, p1

    add-int/lit8 p2, p1, 0x1

    ushr-int/lit8 v0, v1, 0x4

    shl-int/lit8 v1, v2, 0x18

    or-int/2addr v0, v1

    aput v0, p3, p2

    add-int/lit8 p2, p1, 0x2

    ushr-int/lit8 v0, v2, 0x8

    shl-int/lit8 v1, v3, 0x14

    or-int/2addr v0, v1

    aput v0, p3, p2

    add-int/lit8 p2, p1, 0x3

    ushr-int/lit8 v0, v3, 0xc

    shl-int/lit8 v1, v4, 0x10

    or-int/2addr v0, v1

    aput v0, p3, p2

    add-int/lit8 p2, p1, 0x4

    ushr-int/lit8 v0, v4, 0x10

    shl-int/lit8 v1, v5, 0xc

    or-int/2addr v0, v1

    aput v0, p3, p2

    add-int/lit8 p2, p1, 0x5

    ushr-int/lit8 v0, v5, 0x14

    shl-int/lit8 v1, v6, 0x8

    or-int/2addr v0, v1

    aput v0, p3, p2

    add-int/lit8 p1, p1, 0x6

    ushr-int/lit8 p2, v6, 0x18

    shl-int/lit8 p0, p0, 0x4

    or-int/2addr p0, p2

    aput p0, p3, p1

    return-void
.end method

.method public static n(II[B[I)V
    .locals 2

    aget v0, p3, p0

    add-int/lit8 p0, p0, 0x1

    aget p0, p3, p0

    shl-int/lit8 p3, p0, 0x1c

    or-int/2addr p3, v0

    int-to-byte v0, p3

    aput-byte v0, p2, p1

    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p3, 0x8

    int-to-byte v1, v1

    aput-byte v1, p2, v0

    add-int/lit8 v0, p1, 0x2

    ushr-int/lit8 v1, p3, 0x10

    int-to-byte v1, v1

    aput-byte v1, p2, v0

    add-int/lit8 v0, p1, 0x3

    ushr-int/lit8 p3, p3, 0x18

    int-to-byte p3, p3

    aput-byte p3, p2, v0

    ushr-int/lit8 p3, p0, 0x4

    add-int/lit8 v0, p1, 0x4

    int-to-byte p3, p3

    aput-byte p3, p2, v0

    add-int/lit8 p3, p1, 0x5

    ushr-int/lit8 v0, p0, 0xc

    int-to-byte v0, v0

    aput-byte v0, p2, p3

    add-int/lit8 p1, p1, 0x6

    ushr-int/lit8 p0, p0, 0x14

    int-to-byte p0, p0

    aput-byte p0, p2, p1

    return-void
.end method

.method public static final o(ILandroid/content/Context;Ljava/util/List;)Landroid/text/SpannableStringBuilder;
    .locals 9

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float v0, v0

    const/high16 v1, 0x43200000    # 160.0f

    div-float/2addr v0, v1

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ltu0;->v(F)I

    move-result v0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float p1, p1

    div-float/2addr p1, v1

    const/high16 v1, 0x3fc00000    # 1.5f

    mul-float/2addr p1, v1

    invoke-static {p1}, Ltu0;->v(F)I

    move-result p1

    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1}, Landroid/text/SpannableStringBuilder;-><init>()V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v5, v3, 0x1

    if-ltz v3, :cond_2

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1c

    if-lt v4, v7, :cond_0

    invoke-static {v0, p0, p1}, Lqs1;->b(III)Landroid/text/style/BulletSpan;

    move-result-object v4

    goto :goto_1

    :cond_0
    new-instance v4, Landroid/text/style/BulletSpan;

    invoke-direct {v4, v0, p0}, Landroid/text/style/BulletSpan;-><init>(II)V

    :goto_1
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    const/16 v8, 0x21

    invoke-virtual {v1, v4, v6, v7, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ge v3, v4, :cond_1

    const-string v3, "\n\n"

    invoke-virtual {v1, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_1
    move v3, v5

    goto :goto_0

    :cond_2
    invoke-static {}, Lfl1;->F0()V

    const/4 p0, 0x0

    throw p0

    :cond_3
    return-object v1
.end method

.method public static p(Ljava/lang/Object;)Lz1;
    .locals 4

    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-instance v2, Lz1;

    const/4 v3, 0x1

    invoke-direct {v2, v1, v0, v3, p0}, Lz1;-><init>(Ljava/lang/Object;IILjava/lang/Object;)V

    return-object v2
.end method

.method public static q(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    .locals 8

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    new-instance v1, Ldm6;

    invoke-direct {v1, v0, p0}, Ldm6;-><init>(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;)V

    sget-object v2, Lfm6;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    sget-object v3, Lfm6;->b:Ljava/util/WeakHashMap;

    invoke-virtual {v3, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/SparseArray;

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v5

    if-lez v5, :cond_3

    invoke-virtual {v3, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcm6;

    if-eqz v5, :cond_3

    iget-object v6, v5, Lcm6;->b:Landroid/content/res/Configuration;

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/res/Configuration;->equals(Landroid/content/res/Configuration;)Z

    move-result v6

    if-eqz v6, :cond_2

    if-nez p0, :cond_0

    iget v6, v5, Lcm6;->c:I

    if-eqz v6, :cond_1

    goto :goto_0

    :catchall_0
    move-exception p0

    goto/16 :goto_6

    :cond_0
    :goto_0
    if-eqz p0, :cond_2

    iget v6, v5, Lcm6;->c:I

    invoke-virtual {p0}, Landroid/content/res/Resources$Theme;->hashCode()I

    move-result v7

    if-ne v6, v7, :cond_2

    :cond_1
    iget-object v3, v5, Lcm6;->a:Landroid/content/res/ColorStateList;

    monitor-exit v2

    goto :goto_1

    :cond_2
    invoke-virtual {v3, p1}, Landroid/util/SparseArray;->remove(I)V

    :cond_3
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v3, v4

    :goto_1
    if-eqz v3, :cond_4

    return-object v3

    :cond_4
    sget-object v2, Lfm6;->a:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/TypedValue;

    if-nez v3, :cond_5

    new-instance v3, Landroid/util/TypedValue;

    invoke-direct {v3}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_5
    const/4 v2, 0x1

    invoke-virtual {v0, p1, v3, v2}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    iget v2, v3, Landroid/util/TypedValue;->type:I

    const/16 v3, 0x1c

    if-lt v2, v3, :cond_6

    const/16 v3, 0x1f

    if-gt v2, v3, :cond_6

    goto :goto_2

    :cond_6
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v2

    :try_start_1
    invoke-static {v0, v2, p0}, Lwl1;->a(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v2

    const-string v3, "ResourcesCompat"

    const-string v5, "Failed to inflate ColorStateList, leaving it to the framework"

    invoke-static {v3, v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2
    if-eqz v4, :cond_8

    sget-object v2, Lfm6;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_2
    sget-object v0, Lfm6;->b:Ljava/util/WeakHashMap;

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/SparseArray;

    if-nez v3, :cond_7

    new-instance v3, Landroid/util/SparseArray;

    invoke-direct {v3}, Landroid/util/SparseArray;-><init>()V

    invoke-virtual {v0, v1, v3}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :catchall_1
    move-exception p0

    goto :goto_4

    :cond_7
    :goto_3
    new-instance v0, Lcm6;

    iget-object v1, v1, Ldm6;->a:Landroid/content/res/Resources;

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v4, v1, p0}, Lcm6;-><init>(Landroid/content/res/ColorStateList;Landroid/content/res/Configuration;Landroid/content/res/Resources$Theme;)V

    invoke-virtual {v3, p1, v0}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    monitor-exit v2

    goto :goto_5

    :goto_4
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    :cond_8
    invoke-virtual {v0, p1, p0}, Landroid/content/res/Resources;->getColorStateList(ILandroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object v4

    :goto_5
    return-object v4

    :goto_6
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method public static r(Lhl2;)Lff9;
    .locals 2

    new-instance v0, Lff9;

    invoke-interface {p0}, Lhl2;->c()I

    invoke-interface {p0}, Lhl2;->f()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lff9;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method

.method public static s()Ljava/util/Set;
    .locals 3

    :try_start_0
    const-string v0, "android.text.EmojiConsistency"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getEmojiConsistencySet"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object v0

    :cond_0
    check-cast v0, Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, [I

    if-nez v2, :cond_1

    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    return-object v0

    :catchall_0
    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object v0
.end method

.method public static final t(Lp77;[Lp77;)I
    .locals 7

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p0}, Lp77;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    invoke-static {p1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result p1

    add-int/2addr v0, p1

    invoke-interface {p0}, Lp77;->f()I

    move-result p1

    const/4 v1, 0x1

    move v2, v1

    :goto_0
    const/4 v3, 0x0

    if-lez p1, :cond_0

    move v4, v1

    goto :goto_1

    :cond_0
    move v4, v3

    :goto_1
    if-eqz v4, :cond_2

    invoke-interface {p0}, Lp77;->f()I

    move-result v4

    add-int/lit8 v5, p1, -0x1

    sub-int/2addr v4, p1

    invoke-interface {p0, v4}, Lp77;->i(I)Lp77;

    move-result-object p1

    mul-int/lit8 v2, v2, 0x1f

    invoke-interface {p1}, Lp77;->a()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v3

    :cond_1
    add-int/2addr v2, v3

    move p1, v5

    goto :goto_0

    :cond_2
    invoke-interface {p0}, Lp77;->f()I

    move-result p1

    move v4, v1

    :goto_2
    if-lez p1, :cond_3

    move v5, v1

    goto :goto_3

    :cond_3
    move v5, v3

    :goto_3
    if-eqz v5, :cond_5

    invoke-interface {p0}, Lp77;->f()I

    move-result v5

    add-int/lit8 v6, p1, -0x1

    sub-int/2addr v5, p1

    invoke-interface {p0, v5}, Lp77;->i(I)Lp77;

    move-result-object p1

    mul-int/lit8 v4, v4, 0x1f

    invoke-interface {p1}, Lp77;->e()Lzh8;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lzh8;->hashCode()I

    move-result p1

    goto :goto_4

    :cond_4
    move p1, v3

    :goto_4
    add-int/2addr v4, p1

    move p1, v6

    goto :goto_2

    :cond_5
    mul-int/lit8 v0, v0, 0x1f

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    add-int/2addr v0, v4

    return v0
.end method

.method public static u([I[I)V
    .locals 4

    const/16 v0, 0x10

    new-array v0, v0, [I

    const/16 v1, 0xe

    new-array v1, v1, [I

    const/4 v2, 0x0

    invoke-static {v2, v2, p0, v0}, Lzh8;->g(II[I[I)V

    const/4 p0, 0x1

    invoke-static {v0, p0}, Lzh8;->E([II)V

    const/4 p0, -0x1

    invoke-static {v0, p0}, Lzh8;->E([II)V

    invoke-static {v2, v2, v0, v1}, Lzh8;->m(II[I[I)V

    const/16 p0, 0x8

    const/4 v3, 0x7

    invoke-static {p0, v3, v0, v1}, Lzh8;->m(II[I[I)V

    sget-object v0, Lzh8;->f:[I

    invoke-static {v0, v1, v1}, Llg7;->y([I[I[I)V

    invoke-static {v2, v2, v1, p1}, Lzh8;->i(II[I[I)V

    invoke-static {v3, p0, v1, p1}, Lzh8;->i(II[I[I)V

    return-void
.end method

.method public static v(Landroid/view/MotionEvent;I)Z
    .locals 0

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getSource()I

    move-result p0

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static w([I)I
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x10

    if-ge v0, v2, :cond_0

    aget v2, p0, v0

    or-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    ushr-int/lit8 p0, v1, 0x1

    and-int/lit8 v0, v1, 0x1

    or-int/2addr p0, v0

    add-int/lit8 p0, p0, -0x1

    shr-int/lit8 p0, p0, 0x1f

    return p0
.end method

.method public static final x(Lvi1;)Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lvi1;->b:Lfd1;

    iget-object v1, p0, Lvi1;->a:Ldd1;

    invoke-static {p0}, Lzh8;->k(Lvi1;)Loq8;

    move-result-object v2

    sget-object v3, Loq8;->i:Loq8;

    invoke-static {v2, v3}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object p0, v2, Loq8;->b:Ljava/lang/String;

    return-object p0

    :cond_0
    iget-object p0, p0, Lvi1;->f:Ljava/lang/String;

    new-instance v2, Lcv4;

    invoke-direct {v2, p0}, Lcv4;-><init>(Ljava/lang/CharSequence;)V

    :cond_1
    invoke-virtual {v2}, Lcv4;->hasNext()Z

    move-result p0

    const/4 v3, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {v2}, Lcv4;->next()Ljava/lang/Object;

    move-result-object p0

    move-object v4, p0

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    :cond_2
    move-object p0, v3

    :goto_0
    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_3

    invoke-static {p0}, Lnq7;->H0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    const-string v2, "\\s+"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, " "

    invoke-virtual {v2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_1

    :cond_3
    move-object p0, v3

    :goto_1
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    const/16 v2, 0x50

    invoke-static {v2, p0}, Lnq7;->G0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    :cond_5
    move-object p0, v3

    goto :goto_2

    :cond_6
    const/16 v2, 0x3c

    invoke-static {p0, v2}, Lnq7;->a0(Ljava/lang/CharSequence;C)Z

    move-result v2

    if-nez v2, :cond_5

    const/16 v2, 0x3e

    invoke-static {p0, v2}, Lnq7;->a0(Ljava/lang/CharSequence;C)Z

    move-result v2

    if-nez v2, :cond_5

    :goto_2
    if-nez p0, :cond_7

    return-object v3

    :cond_7
    sget-object v2, Ldd1;->WebDav:Ldd1;

    const/4 v3, 0x1

    if-ne v1, v2, :cond_8

    const-string v4, "DAV:"

    invoke-static {p0, v4, v3}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-virtual {v1}, Ldd1;->getDisplayNameEn()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_8
    if-ne v1, v2, :cond_9

    const-string v2, "SabreDAV"

    invoke-static {p0, v2, v3}, Lnq7;->Z(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-virtual {v1}, Ldd1;->getDisplayNameEn()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_9
    sget-object v2, Ldd1;->SMB:Ldd1;

    if-ne v1, v2, :cond_a

    const-string v2, "tcp-open"

    invoke-virtual {p0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-virtual {v0}, Lfd1;->getDisplayName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a
    sget-object v2, Ldd1;->SFTP:Ldd1;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_b

    const-string v2, "SSH-"

    invoke-static {p0, v2, v3}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-virtual {v0}, Lfd1;->getDisplayName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b
    sget-object v2, Ldd1;->FTP:Ldd1;

    if-ne v1, v2, :cond_d

    const-string v1, "220"

    invoke-static {p0, v1, v3}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_c

    const-string v1, "234"

    invoke-static {p0, v1, v3}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_c

    const-string v1, "AUTH TLS"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    :cond_c
    invoke-virtual {v0}, Lfd1;->getDisplayName()Ljava/lang/String;

    move-result-object p0

    :cond_d
    return-object p0
.end method

.method public static y(I[I[I)V
    .locals 44

    const/4 v0, 0x0

    aget v1, p1, v0

    const/4 v2, 0x1

    aget v3, p1, v2

    const/4 v4, 0x2

    aget v5, p1, v4

    const/4 v6, 0x3

    aget v7, p1, v6

    const/4 v8, 0x4

    aget v9, p1, v8

    const/4 v10, 0x5

    aget v11, p1, v10

    const/4 v12, 0x6

    aget v13, p1, v12

    const/4 v14, 0x7

    aget v15, p1, v14

    const/16 v16, 0x8

    move/from16 v17, v0

    aget v0, p1, v16

    const/16 v18, 0x9

    move/from16 v19, v2

    aget v2, p1, v18

    const/16 v20, 0xa

    move/from16 v21, v4

    aget v4, p1, v20

    const/16 v22, 0xb

    move/from16 v23, v6

    aget v6, p1, v22

    const/16 v24, 0xc

    move/from16 v25, v8

    aget v8, p1, v24

    const/16 v26, 0xd

    move/from16 v27, v10

    aget v10, p1, v26

    const/16 v28, 0xe

    move/from16 v29, v12

    aget v12, p1, v28

    const/16 v30, 0xf

    move/from16 v31, v14

    aget v14, p1, v30

    move/from16 v33, v0

    move/from16 v32, v1

    int-to-long v0, v3

    move/from16 v3, p0

    move-wide/from16 v34, v0

    int-to-long v0, v3

    move-wide/from16 p0, v0

    mul-long v0, v34, p0

    long-to-int v3, v0

    const v34, 0xfffffff

    and-int v3, v3, v34

    const/16 v35, 0x1c

    ushr-long v0, v0, v35

    move-wide/from16 v36, v0

    int-to-long v0, v11

    mul-long v0, v0, p0

    long-to-int v11, v0

    and-int v11, v11, v34

    ushr-long v0, v0, v35

    move-wide/from16 v38, v0

    int-to-long v0, v2

    mul-long v0, v0, p0

    long-to-int v2, v0

    and-int v2, v2, v34

    ushr-long v0, v0, v35

    move-wide/from16 v40, v0

    int-to-long v0, v10

    mul-long v0, v0, p0

    long-to-int v10, v0

    and-int v10, v10, v34

    ushr-long v0, v0, v35

    move-wide/from16 v42, v0

    int-to-long v0, v5

    mul-long v0, v0, p0

    add-long v0, v0, v36

    long-to-int v5, v0

    and-int v5, v5, v34

    aput v5, p2, v21

    ushr-long v0, v0, v35

    move-wide/from16 v36, v0

    int-to-long v0, v13

    mul-long v0, v0, p0

    add-long v0, v0, v38

    long-to-int v5, v0

    and-int v5, v5, v34

    aput v5, p2, v29

    ushr-long v0, v0, v35

    int-to-long v4, v4

    mul-long v4, v4, p0

    add-long v4, v4, v40

    long-to-int v13, v4

    and-int v13, v13, v34

    aput v13, p2, v20

    ushr-long v4, v4, v35

    int-to-long v12, v12

    mul-long v12, v12, p0

    add-long v12, v12, v42

    move-wide/from16 v20, v0

    long-to-int v0, v12

    and-int v0, v0, v34

    aput v0, p2, v28

    ushr-long v0, v12, v35

    int-to-long v12, v7

    mul-long v12, v12, p0

    add-long v12, v12, v36

    long-to-int v7, v12

    and-int v7, v7, v34

    aput v7, p2, v23

    ushr-long v12, v12, v35

    move-wide/from16 v28, v0

    int-to-long v0, v15

    mul-long v0, v0, p0

    add-long v0, v0, v20

    long-to-int v7, v0

    and-int v7, v7, v34

    aput v7, p2, v31

    ushr-long v0, v0, v35

    int-to-long v6, v6

    mul-long v6, v6, p0

    add-long/2addr v6, v4

    long-to-int v4, v6

    and-int v4, v4, v34

    aput v4, p2, v22

    ushr-long v4, v6, v35

    int-to-long v6, v14

    mul-long v6, v6, p0

    add-long v6, v6, v28

    long-to-int v14, v6

    and-int v14, v14, v34

    aput v14, p2, v30

    ushr-long v6, v6, v35

    add-long/2addr v0, v6

    int-to-long v14, v9

    mul-long v14, v14, p0

    add-long/2addr v14, v12

    long-to-int v9, v14

    and-int v9, v9, v34

    aput v9, p2, v25

    ushr-long v12, v14, v35

    move/from16 v9, v33

    int-to-long v14, v9

    mul-long v14, v14, p0

    add-long/2addr v14, v0

    long-to-int v0, v14

    and-int v0, v0, v34

    aput v0, p2, v16

    ushr-long v0, v14, v35

    int-to-long v8, v8

    mul-long v8, v8, p0

    add-long/2addr v8, v4

    long-to-int v4, v8

    and-int v4, v4, v34

    aput v4, p2, v24

    ushr-long v4, v8, v35

    move/from16 v8, v32

    int-to-long v8, v8

    mul-long v8, v8, p0

    add-long/2addr v8, v6

    long-to-int v6, v8

    and-int v6, v6, v34

    aput v6, p2, v17

    ushr-long v6, v8, v35

    long-to-int v6, v6

    add-int/2addr v3, v6

    aput v3, p2, v19

    long-to-int v3, v12

    add-int/2addr v11, v3

    aput v11, p2, v27

    long-to-int v0, v0

    add-int/2addr v2, v0

    aput v2, p2, v18

    long-to-int v0, v4

    add-int/2addr v10, v0

    aput v10, p2, v26

    return-void
.end method

.method public static z([I[I[I)V
    .locals 140

    const/4 v0, 0x0

    aget v1, p0, v0

    const/4 v2, 0x1

    aget v3, p0, v2

    const/4 v4, 0x2

    aget v5, p0, v4

    const/4 v6, 0x3

    aget v7, p0, v6

    const/4 v8, 0x4

    aget v9, p0, v8

    const/4 v10, 0x5

    aget v11, p0, v10

    const/4 v12, 0x6

    aget v13, p0, v12

    const/4 v14, 0x7

    aget v15, p0, v14

    const/16 v16, 0x8

    move/from16 v17, v0

    aget v0, p0, v16

    const/16 v18, 0x9

    move/from16 v19, v2

    aget v2, p0, v18

    const/16 v20, 0xa

    move/from16 v21, v4

    aget v4, p0, v20

    const/16 v22, 0xb

    move/from16 v23, v6

    aget v6, p0, v22

    const/16 v24, 0xc

    move/from16 v25, v8

    aget v8, p0, v24

    const/16 v26, 0xd

    move/from16 v27, v10

    aget v10, p0, v26

    const/16 v28, 0xe

    move/from16 v29, v12

    aget v12, p0, v28

    const/16 v30, 0xf

    move/from16 v31, v14

    aget v14, p0, v30

    move/from16 v32, v2

    aget v2, p1, v17

    move/from16 v33, v4

    aget v4, p1, v19

    move/from16 v34, v6

    aget v6, p1, v21

    move/from16 v35, v8

    aget v8, p1, v23

    move/from16 v36, v10

    aget v10, p1, v25

    move/from16 v37, v12

    aget v12, p1, v27

    move/from16 p0, v14

    aget v14, p1, v29

    move/from16 v38, v0

    aget v0, p1, v31

    move/from16 v39, v0

    aget v0, p1, v16

    move/from16 v40, v0

    aget v0, p1, v18

    move/from16 v41, v0

    aget v0, p1, v20

    move/from16 v42, v0

    aget v0, p1, v22

    move/from16 v43, v0

    aget v0, p1, v24

    move/from16 v44, v0

    aget v0, p1, v26

    move/from16 v45, v0

    aget v0, p1, v28

    move/from16 v46, v0

    aget v0, p1, v30

    move/from16 p1, v0

    add-int v0, v1, v38

    move/from16 v47, v0

    add-int v0, v3, v32

    move/from16 v48, v0

    add-int v0, v5, v33

    move/from16 v49, v0

    add-int v0, v7, v34

    move/from16 v50, v0

    add-int v0, v9, v35

    move/from16 v51, v0

    add-int v0, v11, v36

    move/from16 v52, v0

    add-int v0, v13, v37

    move/from16 v53, v0

    add-int v0, v15, p0

    move/from16 v54, v0

    add-int v0, v2, v40

    move/from16 v55, v0

    add-int v0, v4, v41

    move/from16 v56, v0

    add-int v0, v6, v42

    move/from16 v57, v0

    add-int v0, v8, v43

    move/from16 v58, v0

    add-int v0, v10, v44

    move/from16 v59, v0

    add-int v0, v12, v45

    move/from16 v60, v0

    add-int v0, v14, v46

    move/from16 v61, v0

    add-int v0, v39, p1

    move/from16 v62, v0

    int-to-long v0, v1

    move-wide/from16 v63, v0

    int-to-long v0, v2

    mul-long v65, v63, v0

    move-wide/from16 v67, v0

    int-to-long v0, v15

    move-wide/from16 v69, v0

    int-to-long v0, v4

    mul-long v71, v69, v0

    move-wide/from16 v73, v0

    int-to-long v0, v13

    move-wide/from16 v75, v0

    int-to-long v0, v6

    mul-long v77, v75, v0

    add-long v77, v77, v71

    move-wide/from16 v71, v0

    int-to-long v0, v11

    move-wide/from16 v79, v0

    int-to-long v0, v8

    mul-long v81, v79, v0

    add-long v81, v81, v77

    int-to-long v8, v9

    int-to-long v10, v10

    mul-long v77, v8, v10

    add-long v77, v77, v81

    int-to-long v6, v7

    int-to-long v12, v12

    mul-long v81, v6, v12

    add-long v81, v81, v77

    int-to-long v4, v5

    int-to-long v14, v14

    mul-long v77, v4, v14

    add-long v77, v77, v81

    int-to-long v2, v3

    move-wide/from16 v81, v0

    move/from16 v0, v39

    int-to-long v0, v0

    mul-long v83, v2, v0

    add-long v83, v83, v77

    move-wide/from16 v77, v0

    move/from16 v0, v38

    int-to-long v0, v0

    move-wide/from16 v38, v0

    move/from16 v0, v40

    int-to-long v0, v0

    mul-long v85, v38, v0

    move-wide/from16 v87, v0

    move/from16 v0, p0

    int-to-long v0, v0

    move-wide/from16 v89, v0

    move/from16 v0, v41

    int-to-long v0, v0

    mul-long v40, v89, v0

    move-wide/from16 v91, v0

    move/from16 v0, v37

    int-to-long v0, v0

    move-wide/from16 v93, v0

    move/from16 v0, v42

    int-to-long v0, v0

    mul-long v95, v93, v0

    add-long v95, v95, v40

    move-wide/from16 v40, v0

    move/from16 v0, v36

    int-to-long v0, v0

    move-wide/from16 v36, v0

    move/from16 v0, v43

    int-to-long v0, v0

    mul-long v42, v36, v0

    add-long v42, v42, v95

    move-wide/from16 v95, v0

    move/from16 v0, v35

    int-to-long v0, v0

    move-wide/from16 v97, v0

    move/from16 v0, v44

    int-to-long v0, v0

    mul-long v99, v97, v0

    add-long v99, v99, v42

    move-wide/from16 v42, v0

    move/from16 v0, v34

    int-to-long v0, v0

    move-wide/from16 v34, v0

    move/from16 v0, v45

    int-to-long v0, v0

    mul-long v44, v34, v0

    add-long v44, v44, v99

    move-wide/from16 v99, v0

    move/from16 v0, v33

    int-to-long v0, v0

    move-wide/from16 v101, v0

    move/from16 v0, v46

    int-to-long v0, v0

    mul-long v103, v101, v0

    add-long v103, v103, v44

    move-wide/from16 v44, v0

    move/from16 v0, v32

    int-to-long v0, v0

    move-wide/from16 v32, v0

    move/from16 v0, p1

    int-to-long v0, v0

    mul-long v105, v32, v0

    add-long v105, v105, v103

    move-wide/from16 v103, v0

    move/from16 v0, v47

    int-to-long v0, v0

    move-wide/from16 v46, v0

    move/from16 v0, v55

    int-to-long v0, v0

    mul-long v107, v46, v0

    move-wide/from16 p0, v0

    move/from16 v0, v54

    int-to-long v0, v0

    move-wide/from16 v54, v0

    move/from16 v0, v56

    int-to-long v0, v0

    mul-long v109, v54, v0

    move-wide/from16 v111, v0

    move/from16 v0, v53

    int-to-long v0, v0

    move-wide/from16 v113, v0

    move/from16 v0, v57

    int-to-long v0, v0

    mul-long v56, v113, v0

    add-long v56, v56, v109

    move-wide/from16 v109, v0

    move/from16 v0, v52

    int-to-long v0, v0

    move-wide/from16 v52, v0

    move/from16 v0, v58

    int-to-long v0, v0

    mul-long v115, v52, v0

    add-long v115, v115, v56

    move-wide/from16 v56, v0

    move/from16 v0, v51

    int-to-long v0, v0

    move-wide/from16 v117, v0

    move/from16 v0, v59

    int-to-long v0, v0

    mul-long v58, v117, v0

    add-long v58, v58, v115

    move-wide/from16 v115, v0

    move/from16 v0, v50

    int-to-long v0, v0

    move-wide/from16 v50, v0

    move/from16 v0, v60

    int-to-long v0, v0

    mul-long v119, v50, v0

    add-long v119, v119, v58

    move-wide/from16 v58, v0

    move/from16 v0, v49

    int-to-long v0, v0

    move-wide/from16 v121, v0

    move/from16 v0, v61

    int-to-long v0, v0

    mul-long v60, v121, v0

    add-long v60, v60, v119

    move-wide/from16 v119, v0

    move/from16 v0, v48

    int-to-long v0, v0

    move-wide/from16 v48, v0

    move/from16 v0, v62

    int-to-long v0, v0

    mul-long v123, v48, v0

    add-long v123, v123, v60

    add-long v85, v65, v85

    add-long v85, v85, v123

    move-wide/from16 v60, v0

    sub-long v0, v85, v83

    move-wide/from16 v83, v2

    long-to-int v2, v0

    const v3, 0xfffffff

    and-int/2addr v2, v3

    const/16 v62, 0x1c

    ushr-long v0, v0, v62

    add-long v105, v105, v107

    sub-long v105, v105, v65

    move-wide/from16 v65, v4

    move v5, v3

    add-long v3, v105, v123

    move/from16 v85, v5

    long-to-int v5, v3

    and-int v5, v5, v85

    ushr-long v3, v3, v62

    mul-long v105, v83, v67

    mul-long v107, v63, v73

    add-long v107, v107, v105

    mul-long v105, v69, v71

    mul-long v123, v75, v81

    add-long v123, v123, v105

    mul-long v105, v79, v10

    add-long v105, v105, v123

    mul-long v123, v8, v12

    add-long v123, v123, v105

    mul-long v105, v6, v14

    add-long v105, v105, v123

    mul-long v123, v65, v77

    add-long v123, v123, v105

    mul-long v105, v32, v87

    mul-long v125, v38, v91

    add-long v125, v125, v105

    mul-long v105, v89, v40

    mul-long v127, v93, v95

    add-long v127, v127, v105

    mul-long v105, v36, v42

    add-long v105, v105, v127

    mul-long v127, v97, v99

    add-long v127, v127, v105

    mul-long v105, v34, v44

    add-long v105, v105, v127

    mul-long v127, v101, v103

    add-long v127, v127, v105

    mul-long v105, v48, p0

    mul-long v129, v46, v111

    add-long v129, v129, v105

    mul-long v105, v54, v109

    mul-long v131, v113, v56

    add-long v131, v131, v105

    mul-long v105, v52, v115

    add-long v105, v105, v131

    mul-long v131, v117, v58

    add-long v131, v131, v105

    mul-long v105, v50, v119

    add-long v105, v105, v131

    mul-long v131, v121, v60

    add-long v131, v131, v105

    add-long v125, v107, v125

    add-long v125, v125, v131

    sub-long v125, v125, v123

    add-long v0, v125, v0

    move-wide/from16 v105, v3

    long-to-int v3, v0

    and-int v3, v3, v85

    ushr-long v0, v0, v62

    add-long v127, v127, v129

    sub-long v127, v127, v107

    add-long v127, v127, v131

    move-wide/from16 v107, v0

    add-long v0, v127, v105

    long-to-int v4, v0

    and-int v4, v4, v85

    ushr-long v0, v0, v62

    mul-long v105, v65, v67

    mul-long v123, v83, v73

    add-long v123, v123, v105

    mul-long v105, v63, v71

    add-long v105, v105, v123

    mul-long v123, v69, v81

    mul-long v125, v75, v10

    add-long v125, v125, v123

    mul-long v123, v79, v12

    add-long v123, v123, v125

    mul-long v125, v8, v14

    add-long v125, v125, v123

    mul-long v123, v6, v77

    add-long v123, v123, v125

    mul-long v125, v101, v87

    mul-long v127, v32, v91

    add-long v127, v127, v125

    mul-long v125, v38, v40

    add-long v125, v125, v127

    mul-long v127, v89, v95

    mul-long v129, v93, v42

    add-long v129, v129, v127

    mul-long v127, v36, v99

    add-long v127, v127, v129

    mul-long v129, v97, v44

    add-long v129, v129, v127

    mul-long v127, v34, v103

    add-long v127, v127, v129

    mul-long v129, v121, p0

    mul-long v131, v48, v111

    add-long v131, v131, v129

    mul-long v129, v46, v109

    add-long v129, v129, v131

    mul-long v131, v54, v56

    mul-long v133, v113, v115

    add-long v133, v133, v131

    mul-long v131, v52, v58

    add-long v131, v131, v133

    mul-long v133, v117, v119

    add-long v133, v133, v131

    mul-long v131, v50, v60

    add-long v131, v131, v133

    add-long v125, v105, v125

    add-long v125, v125, v131

    sub-long v125, v125, v123

    move-wide/from16 v123, v0

    add-long v0, v125, v107

    move/from16 v86, v3

    long-to-int v3, v0

    and-int v3, v3, v85

    ushr-long v0, v0, v62

    add-long v127, v127, v129

    sub-long v127, v127, v105

    add-long v127, v127, v131

    move-wide/from16 v105, v0

    add-long v0, v127, v123

    move/from16 v107, v3

    long-to-int v3, v0

    and-int v3, v3, v85

    ushr-long v0, v0, v62

    mul-long v123, v6, v67

    mul-long v125, v65, v73

    add-long v125, v125, v123

    mul-long v123, v83, v71

    add-long v123, v123, v125

    mul-long v125, v63, v81

    add-long v125, v125, v123

    mul-long v123, v69, v10

    mul-long v127, v75, v12

    add-long v127, v127, v123

    mul-long v123, v79, v14

    add-long v123, v123, v127

    mul-long v127, v8, v77

    add-long v127, v127, v123

    mul-long v123, v34, v87

    mul-long v129, v101, v91

    add-long v129, v129, v123

    mul-long v123, v32, v40

    add-long v123, v123, v129

    mul-long v129, v38, v95

    add-long v129, v129, v123

    mul-long v123, v89, v42

    mul-long v131, v93, v99

    add-long v131, v131, v123

    mul-long v123, v36, v44

    add-long v123, v123, v131

    mul-long v131, v97, v103

    add-long v131, v131, v123

    mul-long v123, v50, p0

    mul-long v133, v121, v111

    add-long v133, v133, v123

    mul-long v123, v48, v109

    add-long v123, v123, v133

    mul-long v133, v46, v56

    add-long v133, v133, v123

    mul-long v123, v54, v115

    mul-long v135, v113, v58

    add-long v135, v135, v123

    mul-long v123, v52, v119

    add-long v123, v123, v135

    mul-long v135, v117, v60

    add-long v135, v135, v123

    add-long v129, v125, v129

    add-long v129, v129, v135

    sub-long v129, v129, v127

    move-wide/from16 v123, v0

    add-long v0, v129, v105

    move/from16 v105, v3

    long-to-int v3, v0

    and-int v3, v3, v85

    ushr-long v0, v0, v62

    add-long v131, v131, v133

    sub-long v131, v131, v125

    add-long v131, v131, v135

    move-wide/from16 v125, v0

    add-long v0, v131, v123

    move/from16 v106, v3

    long-to-int v3, v0

    and-int v3, v3, v85

    ushr-long v0, v0, v62

    mul-long v123, v8, v67

    mul-long v127, v6, v73

    add-long v127, v127, v123

    mul-long v123, v65, v71

    add-long v123, v123, v127

    mul-long v127, v83, v81

    add-long v127, v127, v123

    mul-long v123, v63, v10

    add-long v123, v123, v127

    mul-long v127, v69, v12

    mul-long v129, v75, v14

    add-long v129, v129, v127

    mul-long v127, v79, v77

    add-long v127, v127, v129

    mul-long v129, v97, v87

    mul-long v131, v34, v91

    add-long v131, v131, v129

    mul-long v129, v101, v40

    add-long v129, v129, v131

    mul-long v131, v32, v95

    add-long v131, v131, v129

    mul-long v129, v38, v42

    add-long v129, v129, v131

    mul-long v131, v89, v99

    mul-long v133, v93, v44

    add-long v133, v133, v131

    mul-long v131, v36, v103

    add-long v131, v131, v133

    mul-long v133, v117, p0

    mul-long v135, v50, v111

    add-long v135, v135, v133

    mul-long v133, v121, v109

    add-long v133, v133, v135

    mul-long v135, v48, v56

    add-long v135, v135, v133

    mul-long v133, v46, v115

    add-long v133, v133, v135

    mul-long v135, v54, v58

    mul-long v137, v113, v119

    add-long v137, v137, v135

    mul-long v135, v52, v60

    add-long v135, v135, v137

    add-long v129, v123, v129

    add-long v129, v129, v135

    sub-long v129, v129, v127

    move-wide/from16 v127, v0

    add-long v0, v129, v125

    move/from16 v108, v3

    long-to-int v3, v0

    and-int v3, v3, v85

    ushr-long v0, v0, v62

    add-long v131, v131, v133

    sub-long v131, v131, v123

    add-long v131, v131, v135

    move-wide/from16 v123, v0

    add-long v0, v131, v127

    move/from16 v125, v3

    long-to-int v3, v0

    and-int v3, v3, v85

    ushr-long v0, v0, v62

    mul-long v126, v79, v67

    mul-long v128, v8, v73

    add-long v128, v128, v126

    mul-long v126, v6, v71

    add-long v126, v126, v128

    mul-long v128, v65, v81

    add-long v128, v128, v126

    mul-long v126, v83, v10

    add-long v126, v126, v128

    mul-long v128, v63, v12

    add-long v128, v128, v126

    mul-long v126, v69, v14

    mul-long v130, v75, v77

    add-long v130, v130, v126

    mul-long v126, v36, v87

    mul-long v132, v97, v91

    add-long v132, v132, v126

    mul-long v126, v34, v40

    add-long v126, v126, v132

    mul-long v132, v101, v95

    add-long v132, v132, v126

    mul-long v126, v32, v42

    add-long v126, v126, v132

    mul-long v132, v38, v99

    add-long v132, v132, v126

    mul-long v126, v89, v44

    mul-long v134, v93, v103

    add-long v134, v134, v126

    mul-long v126, v52, p0

    mul-long v136, v117, v111

    add-long v136, v136, v126

    mul-long v126, v50, v109

    add-long v126, v126, v136

    mul-long v136, v121, v56

    add-long v136, v136, v126

    mul-long v126, v48, v115

    add-long v126, v126, v136

    mul-long v136, v46, v58

    add-long v136, v136, v126

    mul-long v126, v54, v119

    mul-long v138, v113, v60

    add-long v138, v138, v126

    add-long v132, v128, v132

    add-long v132, v132, v138

    sub-long v132, v132, v130

    move-wide/from16 v126, v0

    add-long v0, v132, v123

    move/from16 v123, v3

    long-to-int v3, v0

    and-int v3, v3, v85

    ushr-long v0, v0, v62

    add-long v134, v134, v136

    sub-long v134, v134, v128

    add-long v134, v134, v138

    move-wide/from16 v128, v0

    add-long v0, v134, v126

    move/from16 v124, v3

    long-to-int v3, v0

    and-int v3, v3, v85

    ushr-long v0, v0, v62

    mul-long v126, v75, v67

    mul-long v130, v79, v73

    add-long v130, v130, v126

    mul-long v126, v8, v71

    add-long v126, v126, v130

    mul-long v130, v6, v81

    add-long v130, v130, v126

    mul-long v126, v65, v10

    add-long v126, v126, v130

    mul-long v130, v83, v12

    add-long v130, v130, v126

    mul-long v126, v63, v14

    add-long v126, v126, v130

    mul-long v130, v69, v77

    mul-long v132, v93, v87

    mul-long v134, v36, v91

    add-long v134, v134, v132

    mul-long v132, v97, v40

    add-long v132, v132, v134

    mul-long v134, v34, v95

    add-long v134, v134, v132

    mul-long v132, v101, v42

    add-long v132, v132, v134

    mul-long v134, v32, v99

    add-long v134, v134, v132

    mul-long v132, v38, v44

    add-long v132, v132, v134

    mul-long v134, v89, v103

    mul-long v136, v113, p0

    mul-long v138, v52, v111

    add-long v138, v138, v136

    mul-long v136, v117, v109

    add-long v136, v136, v138

    mul-long v138, v50, v56

    add-long v138, v138, v136

    mul-long v136, v121, v115

    add-long v136, v136, v138

    mul-long v138, v48, v58

    add-long v138, v138, v136

    mul-long v136, v46, v119

    add-long v136, v136, v138

    mul-long v138, v54, v60

    add-long v132, v126, v132

    add-long v132, v132, v138

    sub-long v132, v132, v130

    move-wide/from16 v130, v0

    add-long v0, v132, v128

    move/from16 v128, v3

    long-to-int v3, v0

    and-int v3, v3, v85

    ushr-long v0, v0, v62

    add-long v134, v134, v136

    sub-long v134, v134, v126

    add-long v134, v134, v138

    move-wide/from16 v126, v0

    add-long v0, v134, v130

    move/from16 v129, v3

    long-to-int v3, v0

    and-int v3, v3, v85

    ushr-long v0, v0, v62

    mul-long v67, v67, v69

    mul-long v69, v75, v73

    add-long v69, v69, v67

    mul-long v67, v79, v71

    add-long v67, v67, v69

    mul-long v8, v8, v81

    add-long v8, v8, v67

    mul-long/2addr v6, v10

    add-long/2addr v6, v8

    mul-long v8, v65, v12

    add-long/2addr v8, v6

    mul-long v6, v83, v14

    add-long/2addr v6, v8

    mul-long v8, v63, v77

    add-long/2addr v8, v6

    mul-long v6, v89, v87

    mul-long v10, v93, v91

    add-long/2addr v10, v6

    mul-long v6, v36, v40

    add-long/2addr v6, v10

    mul-long v10, v97, v95

    add-long/2addr v10, v6

    mul-long v6, v34, v42

    add-long/2addr v6, v10

    mul-long v10, v101, v99

    add-long/2addr v10, v6

    mul-long v6, v32, v44

    add-long/2addr v6, v10

    mul-long v10, v38, v103

    add-long/2addr v10, v6

    mul-long v6, v54, p0

    mul-long v12, v113, v111

    add-long/2addr v12, v6

    mul-long v6, v52, v109

    add-long/2addr v6, v12

    mul-long v12, v117, v56

    add-long/2addr v12, v6

    mul-long v6, v50, v115

    add-long/2addr v6, v12

    mul-long v12, v121, v58

    add-long/2addr v12, v6

    mul-long v6, v48, v119

    add-long/2addr v6, v12

    mul-long v12, v46, v60

    add-long/2addr v12, v6

    add-long/2addr v10, v8

    add-long v10, v10, v126

    long-to-int v6, v10

    and-int v6, v6, v85

    ushr-long v10, v10, v62

    sub-long/2addr v12, v8

    add-long/2addr v12, v0

    long-to-int v0, v12

    and-int v0, v0, v85

    ushr-long v7, v12, v62

    add-long/2addr v10, v7

    int-to-long v12, v5

    add-long/2addr v10, v12

    long-to-int v1, v10

    and-int v1, v1, v85

    ushr-long v9, v10, v62

    int-to-long v11, v2

    add-long/2addr v7, v11

    long-to-int v2, v7

    and-int v2, v2, v85

    ushr-long v7, v7, v62

    long-to-int v5, v9

    add-int/2addr v4, v5

    long-to-int v5, v7

    add-int v5, v86, v5

    aput v2, p2, v17

    aput v5, p2, v19

    aput v107, p2, v21

    aput v106, p2, v23

    aput v125, p2, v25

    aput v124, p2, v27

    aput v129, p2, v29

    aput v6, p2, v31

    aput v1, p2, v16

    aput v4, p2, v18

    aput v105, p2, v20

    aput v108, p2, v22

    aput v123, p2, v24

    aput v128, p2, v26

    aput v3, p2, v28

    aput v0, p2, v30

    return-void
.end method


# virtual methods
.method public abstract P(Ljr9;Ljr9;)V
.end method

.method public abstract Q(Ljr9;Ljava/lang/Thread;)V
.end method

.method public abstract R(Lks9;Lhl9;Lhl9;)Z
.end method

.method public abstract S(Lks9;Ljava/lang/Object;Ljava/lang/Object;)Z
.end method

.method public abstract T(Lks9;Ljr9;Ljr9;)Z
.end method

.method public hashCode()I
    .locals 1

    iget v0, p0, Lzh8;->a:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0

    :pswitch_0
    invoke-virtual {p0}, Lzh8;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_0
    .end packed-switch
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget v0, p0, Lzh8;->a:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0}, Lph6;->a(Ljava/lang/Class;)Ln81;

    move-result-object p0

    invoke-virtual {p0}, Ln81;->c()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_0
    .end packed-switch
.end method
