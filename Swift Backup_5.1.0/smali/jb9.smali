.class public abstract Ljb9;
.super Ljava/lang/Object;
.source "r8-map-id-1bff7581625143effd57ac0798e0b9b336d7bf32101928a795c6093adf9a91d0"

# interfaces
.implements Lom8;


# static fields
.field public static G:[Ll22; = null

.field public static H:[I = null

.field public static final I:Lb05;

.field public static final J:Ly53;

.field public static final K:Ly53;

.field public static final L:[Ly53;

.field public static a:Landroid/os/UserManager; = null

.field public static volatile b:Z = false

.field public static final c:[I

.field public static final d:[I

.field public static final e:[I

.field public static final f:[I

.field public static final k:[I

.field public static final n:[I

.field public static final p:[I

.field public static final q:[I

.field public static final r:[I

.field public static final t:[I

.field public static final x:Ljava/lang/Object;

.field public static y:[Ll22;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 15

    const/16 v0, 0x8

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Ljb9;->c:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_1

    sput-object v1, Ljb9;->d:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Ljb9;->e:[I

    const/16 v0, 0xa

    new-array v1, v0, [I

    fill-array-data v1, :array_3

    sput-object v1, Ljb9;->f:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_4

    sput-object v1, Ljb9;->k:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_5

    sput-object v1, Ljb9;->n:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_6

    sput-object v1, Ljb9;->p:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_7

    sput-object v1, Ljb9;->q:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_8

    sput-object v1, Ljb9;->r:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_9

    sput-object v0, Ljb9;->t:[I

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ljb9;->x:Ljava/lang/Object;

    const/4 v0, 0x0

    sput-object v0, Ljb9;->y:[Ll22;

    sput-object v0, Ljb9;->G:[Ll22;

    sput-object v0, Ljb9;->H:[I

    new-instance v0, Lb05;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ljb9;->I:Lb05;

    new-instance v1, Ly53;

    const-string v0, "auth_blockstore"

    const-wide/16 v2, 0x3

    invoke-direct {v1, v0, v2, v3}, Ly53;-><init>(Ljava/lang/String;J)V

    move-wide v3, v2

    new-instance v2, Ly53;

    const-string v0, "blockstore_data_transfer"

    const-wide/16 v5, 0x1

    invoke-direct {v2, v0, v5, v6}, Ly53;-><init>(Ljava/lang/String;J)V

    move-wide v7, v3

    new-instance v3, Ly53;

    const-string v0, "blockstore_notify_app_restore"

    invoke-direct {v3, v0, v5, v6}, Ly53;-><init>(Ljava/lang/String;J)V

    new-instance v4, Ly53;

    const-string v0, "blockstore_store_bytes_with_options"

    const-wide/16 v9, 0x2

    invoke-direct {v4, v0, v9, v10}, Ly53;-><init>(Ljava/lang/String;J)V

    move-wide v11, v5

    new-instance v5, Ly53;

    const-string v0, "blockstore_is_end_to_end_encryption_available"

    invoke-direct {v5, v0, v11, v12}, Ly53;-><init>(Ljava/lang/String;J)V

    new-instance v6, Ly53;

    const-string v0, "blockstore_enable_cloud_backup"

    invoke-direct {v6, v0, v11, v12}, Ly53;-><init>(Ljava/lang/String;J)V

    move-wide v13, v7

    new-instance v7, Ly53;

    const-string v0, "blockstore_delete_bytes"

    invoke-direct {v7, v0, v9, v10}, Ly53;-><init>(Ljava/lang/String;J)V

    new-instance v8, Ly53;

    const-string v0, "blockstore_retrieve_bytes_with_options"

    invoke-direct {v8, v0, v13, v14}, Ly53;-><init>(Ljava/lang/String;J)V

    new-instance v9, Ly53;

    const-string v0, "auth_clear_restore_credential"

    invoke-direct {v9, v0, v11, v12}, Ly53;-><init>(Ljava/lang/String;J)V

    sput-object v9, Ljb9;->J:Ly53;

    new-instance v10, Ly53;

    const-string v0, "auth_create_restore_credential"

    invoke-direct {v10, v0, v11, v12}, Ly53;-><init>(Ljava/lang/String;J)V

    move-wide v12, v11

    new-instance v11, Ly53;

    const-string v0, "auth_get_restore_credential"

    invoke-direct {v11, v0, v12, v13}, Ly53;-><init>(Ljava/lang/String;J)V

    sput-object v11, Ljb9;->K:Ly53;

    filled-new-array/range {v1 .. v11}, [Ly53;

    move-result-object v0

    sput-object v0, Ljb9;->L:[Ly53;

    return-void

    :array_0
    .array-data 4
        -0x13
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        0x7fffffff
    .end array-data

    :array_1
    .array-data 4
        0x706a17c7
        0x4fd84d3d
        0x760b3cba
        0xf67100d
        -0x5acdfd6
        -0x3933c6d4
        0x77fdc74e
        0x7a03ac92
    .end array-data

    :array_2
    .array-data 4
        -0x706a17da
        -0x4fd84d3e
        -0x760b3cbb
        -0xf67100e
        0x5acdfd5
        0x3933c6d3
        -0x77fdc74f
        0x5fc536d
    .end array-data

    :array_3
    .array-data 4
        0x325d51a
        0x18b5823
        0x7b2c95
        0x304a92d
        0xd2598e
        0x1d6dc5c
        0x1388c7f
        0x13fec0a
        0x29e6b72
        0x42d26d
    .end array-data

    :array_4
    .array-data 4
        0x2666658
        0x1999999
        0x666666
        0x3333333
        0xcccccc
        0x2666666
        0x1999999
        0x666666
        0x3333333
        0xcccccc
    .end array-data

    :array_5
    .array-data 4
        0xb7e824
        0x11eb98
        0x3e5fc8
        0x24e1739
        0x131cd0b
        0x14e29a0
        0x34e6138
        0x132c952
        0x3f9e22f
        0x984f5f
    .end array-data

    :array_6
    .array-data 4
        0x3f5a66b
        0x2af4452
        0x49e5bb
        0xf28d26
        0x121a17c
        0x2c29c3a
        0x47ad89
        0x87d95f
        0x332936e
        0xbe5933
    .end array-data

    :array_7
    .array-data 4
        0x35978a3
        0x2d37284
        0x18ab75e
        0x26a0a0e
        0xe014
        0x379e898
        0x1d01e5d
        0x1e738cc
        0x3715b7f
        0xa406d9
    .end array-data

    :array_8
    .array-data 4
        0x2b2f159
        0x1a6e509
        0x1156ebd
        0xd4141d
        0x1c029
        0x2f3d130
        0x3a03cbb
        0x1ce7198
        0x2e2b6ff
        0x480db3
    .end array-data

    :array_9
    .array-data 4
        0x165e2b2
        0x34dca13
        0x2add7a
        0x1a8283b
        0x38052
        0x1e7a260
        0x3407977
        0x19ce331
        0x1c56dff
        0x901b67
    .end array-data
.end method

.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static E([BLke;B[BI)Z
    .locals 73

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Liz1;->c:[I

    const/4 v3, 0x0

    if-nez p2, :cond_24

    const/16 v4, 0x20

    new-array v5, v4, [B

    invoke-static {v0, v3, v5, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-array v6, v4, [B

    invoke-static {v0, v4, v6, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v0, 0x1c

    invoke-static {v5, v0}, Lg67;->l([BI)I

    move-result v7

    const v8, 0x7fffffff

    and-int/2addr v7, v8

    sget-object v9, Ljb9;->c:[I

    const/4 v10, 0x7

    aget v11, v9, v10

    const/high16 v12, -0x80000000

    const/16 v13, 0x8

    const/4 v14, 0x1

    if-ge v7, v11, :cond_0

    move v7, v14

    goto :goto_3

    :cond_0
    new-array v7, v13, [I

    invoke-static {v5, v13, v7}, Lg67;->m([BI[I)V

    aget v11, v7, v10

    and-int/2addr v8, v11

    aput v8, v7, v10

    move v8, v10

    :goto_0
    if-ltz v8, :cond_3

    aget v11, v7, v8

    xor-int/2addr v11, v12

    aget v15, v9, v8

    xor-int/2addr v15, v12

    if-ge v11, v15, :cond_1

    move v7, v3

    goto :goto_2

    :cond_1
    if-le v11, v15, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v8, v8, -0x1

    goto :goto_0

    :cond_3
    :goto_1
    move v7, v14

    :goto_2
    xor-int/2addr v7, v14

    :goto_3
    if-nez v7, :cond_5

    :cond_4
    :goto_4
    move/from16 v26, v3

    goto/16 :goto_17

    :cond_5
    new-array v7, v13, [I

    invoke-static {v6, v7}, Liz1;->i([B[I)V

    move v6, v10

    :goto_5
    if-ltz v6, :cond_4

    aget v8, v7, v6

    xor-int/2addr v8, v12

    aget v9, v2, v6

    xor-int/2addr v9, v12

    if-ge v8, v9, :cond_22

    new-instance v11, Lix0;

    const/4 v15, 0x2

    invoke-direct {v11, v15}, Lix0;-><init>(I)V

    invoke-static {v5, v14, v11}, Ljb9;->v([BZLix0;)Z

    move-result v6

    if-nez v6, :cond_6

    goto :goto_4

    :cond_6
    new-instance v6, Lix0;

    invoke-direct {v6, v15}, Lix0;-><init>(I)V

    iget-object v8, v1, Lke;->b:Ljava/lang/Object;

    check-cast v8, [I

    iget-object v9, v6, Lix0;->b:Ljava/lang/Object;

    check-cast v9, [I

    invoke-static {v8, v9}, Lnc8;->L([I[I)V

    iget-object v8, v1, Lke;->b:Ljava/lang/Object;

    check-cast v8, [I

    iget-object v9, v6, Lix0;->c:Ljava/lang/Object;

    check-cast v9, [I

    move/from16 p0, v12

    const/16 v12, 0xa

    invoke-static {v12, v3, v8, v9}, Lnc8;->n(II[I[I)V

    new-array v8, v4, [B

    invoke-static {v1, v8}, Ljb9;->w(Lke;[B)V

    new-instance v1, Lkr6;

    invoke-direct {v1}, Lkr6;-><init>()V

    const/16 v9, 0x40

    move/from16 p2, v14

    new-array v14, v9, [B

    invoke-virtual {v1, v5, v3, v4}, Lq15;->update([BII)V

    invoke-virtual {v1, v8, v3, v4}, Lq15;->update([BII)V

    move-object/from16 v5, p3

    move/from16 v8, p4

    invoke-virtual {v1, v5, v3, v8}, Lq15;->update([BII)V

    invoke-virtual {v1, v14, v3}, Lkr6;->doFinal([BI)I

    invoke-static {v14}, Liz1;->y([B)[B

    move-result-object v1

    new-array v14, v13, [I

    invoke-static {v1, v14}, Liz1;->i([B[I)V

    const/4 v1, 0x4

    new-array v5, v1, [I

    new-array v8, v1, [I

    move/from16 v16, v15

    const/16 v15, 0x10

    move/from16 v17, v12

    new-array v12, v15, [I

    sget-object v9, Liz1;->d:[I

    invoke-static {v9, v3, v12, v3, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-array v9, v15, [I

    move/from16 v18, v4

    aget v4, v14, v3

    move/from16 v19, v10

    move-object/from16 v20, v11

    int-to-long v10, v4

    const-wide v21, 0xffffffffL

    and-long v10, v10, v21

    move/from16 v24, v3

    move/from16 v23, v15

    move/from16 v4, v19

    :goto_6
    add-int/lit8 v25, v4, -0x1

    aget v4, v14, v4

    move/from16 v26, v3

    int-to-long v3, v4

    and-long v3, v3, v21

    mul-long/2addr v3, v3

    add-int/lit8 v27, v23, -0x1

    shl-int/lit8 v24, v24, 0x1f

    const/16 v28, 0x21

    move/from16 p3, v1

    ushr-long v0, v3, v28

    long-to-int v0, v0

    or-int v0, v24, v0

    aput v0, v9, v27

    add-int/lit8 v23, v23, -0x2

    ushr-long v0, v3, p2

    long-to-int v0, v0

    aput v0, v9, v23

    long-to-int v0, v3

    if-gtz v25, :cond_21

    mul-long v3, v10, v10

    shl-int/lit8 v0, v0, 0x1f

    int-to-long v0, v0

    and-long v0, v0, v21

    ushr-long v23, v3, v28

    or-long v0, v0, v23

    move/from16 v24, v13

    long-to-int v13, v3

    aput v13, v9, v26

    ushr-long v3, v3, v18

    long-to-int v3, v3

    and-int/lit8 v3, v3, 0x1

    aget v4, v14, p2

    move-wide/from16 v27, v0

    int-to-long v0, v4

    and-long v32, v0, v21

    aget v0, v9, v16

    int-to-long v0, v0

    and-long v0, v0, v21

    mul-long v30, v32, v10

    move-wide/from16 v34, v0

    add-long v0, v30, v27

    long-to-int v4, v0

    shl-int/lit8 v23, v4, 0x1

    or-int v3, v23, v3

    aput v3, v9, p2

    ushr-int/lit8 v3, v4, 0x1f

    ushr-long v0, v0, v18

    add-long v0, v34, v0

    aget v4, v14, v16

    move-wide/from16 v27, v0

    int-to-long v0, v4

    and-long v36, v0, v21

    const/4 v0, 0x3

    aget v1, v9, v0

    move/from16 p4, v0

    int-to-long v0, v1

    and-long v0, v0, v21

    aget v4, v9, p3

    move-wide/from16 v30, v0

    int-to-long v0, v4

    and-long v0, v0, v21

    mul-long v34, v36, v10

    move-wide/from16 v38, v0

    add-long v0, v34, v27

    long-to-int v4, v0

    shl-int/lit8 v23, v4, 0x1

    or-int v3, v23, v3

    aput v3, v9, v16

    ushr-int/lit8 v3, v4, 0x1f

    ushr-long v34, v0, v18

    move-wide/from16 v71, v36

    move-wide/from16 v36, v30

    move-wide/from16 v30, v71

    invoke-static/range {v30 .. v37}, Ldj7;->d(JJJJ)J

    move-result-wide v0

    move-wide/from16 v27, v30

    ushr-long v30, v0, v18

    add-long v30, v38, v30

    and-long v0, v0, v21

    aget v4, v14, p4

    move-wide/from16 v34, v0

    int-to-long v0, v4

    and-long v38, v0, v21

    const/4 v0, 0x5

    aget v1, v9, v0

    move v4, v0

    int-to-long v0, v1

    and-long v0, v0, v21

    ushr-long v36, v30, v18

    add-long v0, v0, v36

    and-long v36, v30, v21

    move/from16 v23, v4

    const/16 v25, 0x6

    aget v4, v9, v25

    move-wide/from16 v30, v0

    int-to-long v0, v4

    and-long v0, v0, v21

    ushr-long v40, v30, v18

    add-long v0, v0, v40

    and-long v40, v30, v21

    mul-long v30, v38, v10

    move-wide/from16 v42, v0

    add-long v0, v30, v34

    long-to-int v4, v0

    shl-int/lit8 v30, v4, 0x1

    or-int v3, v30, v3

    aput v3, v9, p4

    ushr-int/lit8 v3, v4, 0x1f

    ushr-long v34, v0, v18

    move-wide/from16 v30, v38

    invoke-static/range {v30 .. v37}, Ldj7;->d(JJJJ)J

    move-result-wide v0

    ushr-long v30, v0, v18

    move-wide/from16 v36, v27

    move-wide/from16 v34, v38

    move-wide/from16 v38, v30

    invoke-static/range {v34 .. v41}, Ldj7;->d(JJJJ)J

    move-result-wide v27

    move-wide/from16 v44, v34

    move-wide/from16 v38, v36

    and-long v0, v0, v21

    ushr-long v30, v27, v18

    add-long v30, v42, v30

    and-long v36, v27, v21

    aget v4, v14, p3

    move-wide/from16 v27, v0

    int-to-long v0, v4

    and-long v48, v0, v21

    aget v0, v9, v19

    int-to-long v0, v0

    and-long v0, v0, v21

    ushr-long v34, v30, v18

    add-long v0, v0, v34

    and-long v40, v30, v21

    aget v4, v9, v24

    move-wide/from16 v30, v0

    int-to-long v0, v4

    and-long v0, v0, v21

    ushr-long v34, v30, v18

    add-long v0, v0, v34

    and-long v42, v30, v21

    mul-long v30, v48, v10

    move-wide/from16 v46, v0

    add-long v0, v30, v27

    long-to-int v4, v0

    shl-int/lit8 v27, v4, 0x1

    or-int v3, v27, v3

    aput v3, v9, p3

    ushr-int/lit8 v3, v4, 0x1f

    ushr-long v34, v0, v18

    move-wide/from16 v30, v48

    invoke-static/range {v30 .. v37}, Ldj7;->d(JJJJ)J

    move-result-wide v0

    move-wide/from16 v36, v38

    ushr-long v38, v0, v18

    move-wide/from16 v34, v48

    invoke-static/range {v34 .. v41}, Ldj7;->d(JJJJ)J

    move-result-wide v27

    move-wide/from16 v30, v34

    move-wide/from16 v48, v36

    and-long v0, v0, v21

    ushr-long v40, v27, v18

    move-wide/from16 v36, v30

    move-wide/from16 v38, v44

    invoke-static/range {v36 .. v43}, Ldj7;->d(JJJJ)J

    move-result-wide v30

    move-wide/from16 v38, v48

    move-wide/from16 v48, v36

    and-long v36, v27, v21

    ushr-long v27, v30, v18

    add-long v27, v46, v27

    and-long v40, v30, v21

    aget v4, v14, v23

    move-wide/from16 v30, v0

    int-to-long v0, v4

    and-long v52, v0, v21

    const/16 v0, 0x9

    aget v1, v9, v0

    move v4, v0

    int-to-long v0, v1

    and-long v0, v0, v21

    ushr-long v34, v27, v18

    add-long v0, v0, v34

    and-long v42, v27, v21

    move/from16 v27, v4

    aget v4, v9, v17

    move-wide/from16 v34, v0

    int-to-long v0, v4

    and-long v0, v0, v21

    ushr-long v46, v34, v18

    add-long v0, v0, v46

    and-long v46, v34, v21

    mul-long v34, v52, v10

    move-wide/from16 v54, v0

    add-long v0, v34, v30

    long-to-int v4, v0

    shl-int/lit8 v28, v4, 0x1

    or-int v3, v28, v3

    aput v3, v9, v23

    ushr-int/lit8 v3, v4, 0x1f

    ushr-long v34, v0, v18

    move-wide/from16 v30, v52

    invoke-static/range {v30 .. v37}, Ldj7;->d(JJJJ)J

    move-result-wide v0

    move-wide/from16 v36, v38

    ushr-long v38, v0, v18

    move-wide/from16 v34, v52

    invoke-static/range {v34 .. v41}, Ldj7;->d(JJJJ)J

    move-result-wide v30

    move-wide/from16 v56, v36

    and-long v0, v0, v21

    ushr-long v40, v30, v18

    move-wide/from16 v38, v44

    move-wide/from16 v36, v52

    invoke-static/range {v36 .. v43}, Ldj7;->d(JJJJ)J

    move-result-wide v34

    and-long v36, v30, v21

    ushr-long v50, v34, v18

    move-wide/from16 v71, v52

    move-wide/from16 v52, v46

    move-wide/from16 v46, v71

    invoke-static/range {v46 .. v53}, Ldj7;->d(JJJJ)J

    move-result-wide v30

    move-wide/from16 v58, v46

    and-long v40, v34, v21

    ushr-long v34, v30, v18

    add-long v34, v54, v34

    and-long v42, v30, v21

    aget v4, v14, v25

    move-wide/from16 v30, v0

    int-to-long v0, v4

    and-long v46, v0, v21

    const/16 v0, 0xb

    aget v1, v9, v0

    move v4, v0

    int-to-long v0, v1

    and-long v0, v0, v21

    ushr-long v38, v34, v18

    add-long v0, v0, v38

    and-long v52, v34, v21

    move/from16 v28, v4

    const/16 v68, 0xc

    aget v4, v9, v68

    move-wide/from16 v34, v0

    int-to-long v0, v4

    and-long v0, v0, v21

    ushr-long v38, v34, v18

    add-long v0, v0, v38

    and-long v54, v34, v21

    mul-long v34, v46, v10

    move-wide/from16 v60, v0

    add-long v0, v34, v30

    long-to-int v4, v0

    shl-int/lit8 v30, v4, 0x1

    or-int v3, v30, v3

    aput v3, v9, v25

    ushr-int/lit8 v3, v4, 0x1f

    ushr-long v34, v0, v18

    move-wide/from16 v30, v46

    invoke-static/range {v30 .. v37}, Ldj7;->d(JJJJ)J

    move-result-wide v0

    ushr-long v38, v0, v18

    move-wide/from16 v34, v30

    move-wide/from16 v36, v56

    invoke-static/range {v34 .. v41}, Ldj7;->d(JJJJ)J

    move-result-wide v30

    move-wide/from16 v46, v34

    move-wide/from16 v62, v36

    and-long v0, v0, v21

    ushr-long v40, v30, v18

    move-wide/from16 v38, v44

    move-wide/from16 v36, v46

    invoke-static/range {v36 .. v43}, Ldj7;->d(JJJJ)J

    move-result-wide v34

    and-long v36, v30, v21

    ushr-long v50, v34, v18

    invoke-static/range {v46 .. v53}, Ldj7;->d(JJJJ)J

    move-result-wide v30

    and-long v40, v34, v21

    move-wide/from16 v56, v54

    ushr-long v54, v30, v18

    move-wide/from16 v50, v46

    move-wide/from16 v52, v58

    invoke-static/range {v50 .. v57}, Ldj7;->d(JJJJ)J

    move-result-wide v34

    move-wide/from16 v38, v62

    move-wide/from16 v62, v50

    and-long v42, v30, v21

    ushr-long v30, v34, v18

    add-long v30, v60, v30

    and-long v52, v34, v21

    aget v4, v14, v19

    move-wide/from16 v34, v0

    int-to-long v0, v4

    and-long v60, v0, v21

    const/16 v0, 0xd

    aget v1, v9, v0

    move v4, v0

    int-to-long v0, v1

    and-long v0, v0, v21

    ushr-long v46, v30, v18

    add-long v0, v0, v46

    and-long v56, v30, v21

    move/from16 v69, v4

    const/16 v70, 0xe

    aget v4, v9, v70

    move-wide/from16 v30, v0

    int-to-long v0, v4

    and-long v0, v0, v21

    ushr-long v46, v30, v18

    add-long v0, v0, v46

    and-long v66, v30, v21

    mul-long v10, v10, v60

    add-long v10, v10, v34

    long-to-int v4, v10

    shl-int/lit8 v30, v4, 0x1

    or-int v3, v30, v3

    aput v3, v9, v19

    ushr-int/lit8 v3, v4, 0x1f

    ushr-long v34, v10, v18

    move-wide/from16 v30, v60

    invoke-static/range {v30 .. v37}, Ldj7;->d(JJJJ)J

    move-result-wide v10

    move-wide/from16 v36, v38

    ushr-long v38, v10, v18

    move-wide/from16 v30, v0

    move-wide/from16 v34, v60

    invoke-static/range {v34 .. v41}, Ldj7;->d(JJJJ)J

    move-result-wide v0

    ushr-long v40, v0, v18

    move/from16 v32, v3

    move-wide/from16 v38, v44

    move-wide/from16 v36, v60

    invoke-static/range {v36 .. v43}, Ldj7;->d(JJJJ)J

    move-result-wide v3

    ushr-long v50, v3, v18

    move-object/from16 v33, v12

    move/from16 v34, v13

    move-wide/from16 v46, v60

    invoke-static/range {v46 .. v53}, Ldj7;->d(JJJJ)J

    move-result-wide v12

    ushr-long v54, v12, v18

    move-object/from16 v36, v6

    move-object/from16 v35, v7

    move-wide/from16 v52, v58

    move-wide/from16 v50, v60

    invoke-static/range {v50 .. v57}, Ldj7;->d(JJJJ)J

    move-result-wide v6

    ushr-long v64, v6, v18

    move-object/from16 v37, v8

    move-object/from16 v38, v9

    invoke-static/range {v60 .. v67}, Ldj7;->d(JJJJ)J

    move-result-wide v8

    ushr-long v39, v8, v18

    move-object/from16 v41, v14

    add-long v14, v30, v39

    long-to-int v10, v10

    shl-int/lit8 v11, v10, 0x1

    or-int v11, v11, v32

    aput v11, v38, v24

    ushr-int/lit8 v10, v10, 0x1f

    long-to-int v0, v0

    shl-int/lit8 v1, v0, 0x1

    or-int/2addr v1, v10

    aput v1, v38, v27

    ushr-int/lit8 v0, v0, 0x1f

    long-to-int v1, v3

    shl-int/lit8 v3, v1, 0x1

    or-int/2addr v0, v3

    aput v0, v38, v17

    ushr-int/lit8 v0, v1, 0x1f

    long-to-int v1, v12

    shl-int/lit8 v3, v1, 0x1

    or-int/2addr v0, v3

    aput v0, v38, v28

    ushr-int/lit8 v0, v1, 0x1f

    long-to-int v1, v6

    shl-int/lit8 v3, v1, 0x1

    or-int/2addr v0, v3

    aput v0, v38, v68

    ushr-int/lit8 v0, v1, 0x1f

    long-to-int v1, v8

    shl-int/lit8 v3, v1, 0x1

    or-int/2addr v0, v3

    aput v0, v38, v69

    ushr-int/lit8 v0, v1, 0x1f

    long-to-int v1, v14

    shl-int/lit8 v3, v1, 0x1

    or-int/2addr v0, v3

    aput v0, v38, v70

    ushr-int/lit8 v0, v1, 0x1f

    const/16 v1, 0xf

    aget v3, v38, v1

    ushr-long v6, v14, v18

    long-to-int v4, v6

    add-int/2addr v3, v4

    shl-int/lit8 v3, v3, 0x1

    or-int/2addr v0, v3

    aput v0, v38, v1

    add-int/lit8 v13, v34, 0x1

    aput v13, v38, v26

    const/16 v0, 0x10

    new-array v10, v0, [I

    aget v0, v41, v26

    int-to-long v3, v0

    and-long v3, v3, v21

    aget v0, v41, p2

    int-to-long v6, v0

    and-long v6, v6, v21

    aget v0, v41, v16

    int-to-long v8, v0

    and-long v8, v8, v21

    aget v0, v41, p4

    int-to-long v11, v0

    and-long v11, v11, v21

    aget v0, v41, p3

    int-to-long v13, v0

    and-long v13, v13, v21

    aget v0, v41, v23

    move-object v15, v2

    int-to-long v1, v0

    and-long v0, v1, v21

    aget v2, v41, v25

    move-wide/from16 v31, v0

    int-to-long v0, v2

    and-long v0, v0, v21

    aget v2, v41, v19

    move-wide/from16 v39, v0

    int-to-long v0, v2

    and-long v0, v0, v21

    aget v2, v15, v26

    move-wide/from16 v43, v0

    int-to-long v0, v2

    and-long v0, v0, v21

    move-wide/from16 v45, v0

    mul-long v0, v45, v3

    long-to-int v2, v0

    aput v2, v10, v26

    ushr-long v0, v0, v18

    mul-long v47, v45, v6

    add-long v0, v47, v0

    long-to-int v2, v0

    aput v2, v10, p2

    ushr-long v0, v0, v18

    mul-long v47, v45, v8

    add-long v0, v47, v0

    long-to-int v2, v0

    aput v2, v10, v16

    ushr-long v0, v0, v18

    mul-long v47, v45, v11

    add-long v0, v47, v0

    long-to-int v2, v0

    aput v2, v10, p4

    ushr-long v0, v0, v18

    mul-long v47, v45, v13

    add-long v0, v47, v0

    long-to-int v2, v0

    aput v2, v10, p3

    ushr-long v0, v0, v18

    mul-long v47, v45, v31

    add-long v0, v47, v0

    long-to-int v2, v0

    aput v2, v10, v23

    ushr-long v0, v0, v18

    mul-long v47, v45, v39

    add-long v0, v47, v0

    long-to-int v2, v0

    aput v2, v10, v25

    ushr-long v0, v0, v18

    mul-long v45, v45, v43

    add-long v0, v45, v0

    long-to-int v2, v0

    aput v2, v10, v19

    ushr-long v0, v0, v18

    long-to-int v0, v0

    aput v0, v10, v24

    move/from16 v0, p2

    move/from16 v1, v24

    :goto_7
    if-ge v0, v1, :cond_7

    aget v1, v15, v0

    int-to-long v1, v1

    and-long v1, v1, v21

    mul-long v45, v1, v3

    move/from16 v34, v0

    aget v0, v10, v34

    move-wide/from16 v47, v1

    int-to-long v0, v0

    and-long v0, v0, v21

    add-long v0, v45, v0

    long-to-int v2, v0

    aput v2, v10, v34

    ushr-long v0, v0, v18

    mul-long v45, v47, v6

    add-int/lit8 v2, v34, 0x1

    move-wide/from16 v49, v0

    aget v0, v10, v2

    int-to-long v0, v0

    and-long v0, v0, v21

    add-long v45, v45, v0

    add-long v0, v45, v49

    move/from16 v45, v2

    long-to-int v2, v0

    aput v2, v10, v45

    ushr-long v0, v0, v18

    mul-long v49, v47, v8

    add-int/lit8 v2, v34, 0x2

    move-wide/from16 v51, v0

    aget v0, v10, v2

    int-to-long v0, v0

    and-long v0, v0, v21

    add-long v49, v49, v0

    add-long v0, v49, v51

    move/from16 v46, v2

    long-to-int v2, v0

    aput v2, v10, v46

    ushr-long v0, v0, v18

    mul-long v49, v47, v11

    add-int/lit8 v2, v34, 0x3

    move-wide/from16 v51, v0

    aget v0, v10, v2

    int-to-long v0, v0

    and-long v0, v0, v21

    add-long v49, v49, v0

    add-long v0, v49, v51

    move/from16 v46, v2

    long-to-int v2, v0

    aput v2, v10, v46

    ushr-long v0, v0, v18

    mul-long v49, v47, v13

    add-int/lit8 v2, v34, 0x4

    move-wide/from16 v51, v0

    aget v0, v10, v2

    int-to-long v0, v0

    and-long v0, v0, v21

    add-long v49, v49, v0

    add-long v0, v49, v51

    move/from16 v46, v2

    long-to-int v2, v0

    aput v2, v10, v46

    ushr-long v0, v0, v18

    mul-long v49, v47, v31

    add-int/lit8 v2, v34, 0x5

    move-wide/from16 v51, v0

    aget v0, v10, v2

    int-to-long v0, v0

    and-long v0, v0, v21

    add-long v49, v49, v0

    add-long v0, v49, v51

    move/from16 v46, v2

    long-to-int v2, v0

    aput v2, v10, v46

    ushr-long v0, v0, v18

    mul-long v49, v47, v39

    add-int/lit8 v2, v34, 0x6

    move-wide/from16 v51, v0

    aget v0, v10, v2

    int-to-long v0, v0

    and-long v0, v0, v21

    add-long v49, v49, v0

    add-long v0, v49, v51

    move/from16 v46, v2

    long-to-int v2, v0

    aput v2, v10, v46

    ushr-long v0, v0, v18

    mul-long v46, v47, v43

    add-int/lit8 v2, v34, 0x7

    move-wide/from16 v48, v0

    aget v0, v10, v2

    int-to-long v0, v0

    and-long v0, v0, v21

    add-long v46, v46, v0

    add-long v0, v46, v48

    move/from16 v46, v2

    long-to-int v2, v0

    aput v2, v10, v46

    ushr-long v0, v0, v18

    add-int/lit8 v2, v34, 0x8

    long-to-int v0, v0

    aput v0, v10, v2

    move/from16 v0, v45

    const/16 v1, 0x8

    goto/16 :goto_7

    :cond_7
    const/16 v2, 0x10

    new-array v11, v2, [I

    move/from16 v0, p3

    new-array v1, v0, [I

    move/from16 v2, v26

    invoke-static {v15, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-array v3, v0, [I

    new-array v4, v0, [I

    move-object/from16 v7, v41

    invoke-static {v7, v2, v4, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-array v6, v0, [I

    aput p2, v6, v2

    move-object/from16 v8, v38

    const/16 v0, 0xf

    invoke-static {v8, v0}, Lzm5;->n([II)I

    move-result v2

    const/16 v7, 0x3f8

    move-object/from16 v40, v1

    move-object/from16 v41, v3

    move-object/from16 v42, v4

    move-object/from16 v43, v6

    move-object v9, v8

    move-object/from16 v8, v33

    move v6, v0

    :goto_8
    const/16 v0, 0xfe

    if-le v2, v0, :cond_d

    add-int/lit8 v0, v7, -0x1

    if-ltz v0, :cond_c

    invoke-static {v10, v6}, Lzm5;->m([II)I

    move-result v1

    sub-int/2addr v1, v2

    shr-int/lit8 v3, v1, 0x1f

    not-int v3, v3

    and-int v7, v1, v3

    aget v1, v10, v6

    if-gez v1, :cond_8

    invoke-static/range {v6 .. v11}, Lzm5;->c(II[I[I[I[I)V

    const/16 v38, 0x3

    move/from16 v39, v7

    invoke-static/range {v38 .. v43}, Lzm5;->d(II[I[I[I[I)V

    :goto_9
    move-object/from16 v4, v42

    move-object/from16 v1, v43

    goto :goto_a

    :cond_8
    invoke-static/range {v6 .. v11}, Lzm5;->F(II[I[I[I[I)V

    const/16 v38, 0x3

    move/from16 v39, v7

    invoke-static/range {v38 .. v43}, Lzm5;->G(II[I[I[I[I)V

    goto :goto_9

    :goto_a
    move v3, v6

    :cond_9
    aget v7, v8, v3

    add-int v7, v7, p0

    aget v12, v9, v3

    add-int v12, v12, p0

    if-ge v7, v12, :cond_a

    ushr-int/lit8 v2, v2, 0x5

    invoke-static {v8, v2}, Lzm5;->n([II)I

    move-result v3

    move-object v6, v9

    move-object v9, v8

    move-object v8, v6

    move v6, v2

    move v2, v3

    move-object/from16 v42, v40

    move-object/from16 v43, v41

    move-object/from16 v41, v1

    move-object/from16 v40, v4

    goto :goto_c

    :cond_a
    if-le v7, v12, :cond_b

    goto :goto_b

    :cond_b
    add-int/lit8 v3, v3, -0x1

    if-gez v3, :cond_9

    :goto_b
    move-object/from16 v43, v1

    move-object/from16 v42, v4

    :goto_c
    move v7, v0

    goto :goto_8

    :cond_c
    invoke-static {}, Lg84;->c()V

    const/4 v2, 0x0

    return v2

    :cond_d
    move-object/from16 v4, v42

    move-object/from16 v1, v43

    const/4 v0, 0x4

    const/4 v2, 0x0

    invoke-static {v4, v2, v5, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object/from16 v3, v37

    invoke-static {v1, v2, v3, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move/from16 v0, v68

    new-array v1, v0, [I

    aget v0, v35, v2

    int-to-long v6, v0

    and-long v6, v6, v21

    aget v0, v35, p2

    int-to-long v8, v0

    and-long v8, v8, v21

    aget v0, v35, v16

    int-to-long v10, v0

    and-long v10, v10, v21

    aget v0, v35, p4

    int-to-long v12, v0

    and-long v12, v12, v21

    const/4 v0, 0x4

    aget v2, v35, v0

    move-wide/from16 v30, v6

    int-to-long v6, v2

    and-long v6, v6, v21

    aget v0, v35, v23

    move-wide/from16 v32, v6

    int-to-long v6, v0

    and-long v6, v6, v21

    aget v0, v35, v25

    move-wide/from16 v37, v6

    int-to-long v6, v0

    and-long v6, v6, v21

    aget v0, v35, v19

    move-wide/from16 v39, v6

    int-to-long v6, v0

    and-long v6, v6, v21

    const/16 v26, 0x0

    aget v0, v3, v26

    move-wide/from16 v41, v6

    int-to-long v6, v0

    and-long v6, v6, v21

    move-wide/from16 v43, v6

    mul-long v6, v43, v30

    long-to-int v0, v6

    aput v0, v1, v26

    ushr-long v6, v6, v18

    mul-long v45, v43, v8

    add-long v6, v45, v6

    long-to-int v0, v6

    aput v0, v1, p2

    ushr-long v6, v6, v18

    mul-long v45, v43, v10

    add-long v6, v45, v6

    long-to-int v0, v6

    aput v0, v1, v16

    ushr-long v6, v6, v18

    mul-long v45, v43, v12

    add-long v6, v45, v6

    long-to-int v0, v6

    aput v0, v1, p4

    ushr-long v6, v6, v18

    mul-long v45, v43, v32

    add-long v6, v45, v6

    long-to-int v0, v6

    const/4 v2, 0x4

    aput v0, v1, v2

    ushr-long v6, v6, v18

    mul-long v45, v43, v37

    add-long v6, v45, v6

    long-to-int v0, v6

    aput v0, v1, v23

    ushr-long v6, v6, v18

    mul-long v45, v43, v39

    add-long v6, v45, v6

    long-to-int v0, v6

    aput v0, v1, v25

    ushr-long v6, v6, v18

    mul-long v43, v43, v41

    add-long v6, v43, v6

    long-to-int v0, v6

    aput v0, v1, v19

    ushr-long v6, v6, v18

    long-to-int v0, v6

    const/16 v24, 0x8

    aput v0, v1, v24

    move/from16 v0, p2

    :goto_d
    const/4 v2, 0x4

    if-ge v0, v2, :cond_e

    aget v2, v3, v0

    int-to-long v6, v2

    and-long v6, v6, v21

    mul-long v43, v6, v30

    aget v2, v1, v0

    move-wide/from16 v45, v6

    int-to-long v6, v2

    and-long v6, v6, v21

    add-long v6, v43, v6

    long-to-int v2, v6

    aput v2, v1, v0

    ushr-long v6, v6, v18

    mul-long v43, v45, v8

    add-int/lit8 v2, v0, 0x1

    aget v4, v1, v2

    move-wide/from16 v47, v6

    int-to-long v6, v4

    and-long v6, v6, v21

    add-long v43, v43, v6

    add-long v6, v43, v47

    long-to-int v4, v6

    aput v4, v1, v2

    ushr-long v6, v6, v18

    mul-long v43, v45, v10

    add-int/lit8 v4, v0, 0x2

    aget v14, v1, v4

    move-wide/from16 v47, v6

    int-to-long v6, v14

    and-long v6, v6, v21

    add-long v43, v43, v6

    add-long v6, v43, v47

    long-to-int v14, v6

    aput v14, v1, v4

    ushr-long v6, v6, v18

    mul-long v43, v45, v12

    add-int/lit8 v4, v0, 0x3

    aget v14, v1, v4

    move-wide/from16 v47, v6

    int-to-long v6, v14

    and-long v6, v6, v21

    add-long v43, v43, v6

    add-long v6, v43, v47

    long-to-int v14, v6

    aput v14, v1, v4

    ushr-long v6, v6, v18

    mul-long v43, v45, v32

    add-int/lit8 v4, v0, 0x4

    aget v14, v1, v4

    move-wide/from16 v47, v6

    int-to-long v6, v14

    and-long v6, v6, v21

    add-long v43, v43, v6

    add-long v6, v43, v47

    long-to-int v14, v6

    aput v14, v1, v4

    ushr-long v6, v6, v18

    mul-long v43, v45, v37

    add-int/lit8 v4, v0, 0x5

    aget v14, v1, v4

    move-wide/from16 v47, v6

    int-to-long v6, v14

    and-long v6, v6, v21

    add-long v43, v43, v6

    add-long v6, v43, v47

    long-to-int v14, v6

    aput v14, v1, v4

    ushr-long v6, v6, v18

    mul-long v43, v45, v39

    add-int/lit8 v4, v0, 0x6

    aget v14, v1, v4

    move-wide/from16 v47, v6

    int-to-long v6, v14

    and-long v6, v6, v21

    add-long v43, v43, v6

    add-long v6, v43, v47

    long-to-int v14, v6

    aput v14, v1, v4

    ushr-long v6, v6, v18

    mul-long v43, v45, v41

    add-int/lit8 v4, v0, 0x7

    aget v14, v1, v4

    move-wide/from16 v45, v6

    int-to-long v6, v14

    and-long v6, v6, v21

    add-long v43, v43, v6

    add-long v6, v43, v45

    long-to-int v14, v6

    aput v14, v1, v4

    ushr-long v6, v6, v18

    add-int/lit8 v0, v0, 0x8

    long-to-int v4, v6

    aput v4, v1, v0

    move v0, v2

    goto/16 :goto_d

    :cond_e
    aget v0, v3, p4

    if-gez v0, :cond_f

    const/16 v26, 0x0

    aget v0, v15, v26

    int-to-long v6, v0

    and-long v6, v6, v21

    const/4 v0, 0x4

    aget v2, v1, v0

    int-to-long v8, v2

    and-long v8, v8, v21

    add-long/2addr v6, v8

    long-to-int v2, v6

    aput v2, v1, v0

    ushr-long v6, v6, v18

    aget v0, v15, p2

    int-to-long v8, v0

    and-long v8, v8, v21

    aget v0, v1, v23

    int-to-long v10, v0

    and-long v10, v10, v21

    add-long/2addr v8, v10

    add-long/2addr v8, v6

    long-to-int v0, v8

    aput v0, v1, v23

    ushr-long v6, v8, v18

    aget v4, v15, v16

    int-to-long v8, v4

    and-long v8, v8, v21

    aget v4, v1, v25

    int-to-long v10, v4

    and-long v10, v10, v21

    add-long/2addr v8, v10

    add-long/2addr v8, v6

    long-to-int v4, v8

    aput v4, v1, v25

    ushr-long v6, v8, v18

    aget v8, v15, p4

    int-to-long v8, v8

    and-long v8, v8, v21

    aget v10, v1, v19

    int-to-long v10, v10

    and-long v10, v10, v21

    add-long/2addr v8, v10

    add-long/2addr v8, v6

    long-to-int v6, v8

    aput v6, v1, v19

    ushr-long v7, v8, v18

    const/4 v9, 0x4

    aget v10, v15, v9

    int-to-long v9, v10

    and-long v9, v9, v21

    const/16 v24, 0x8

    aget v11, v1, v24

    int-to-long v11, v11

    and-long v11, v11, v21

    add-long/2addr v9, v11

    add-long/2addr v9, v7

    long-to-int v7, v9

    aput v7, v1, v24

    ushr-long v8, v9, v18

    aget v10, v15, v23

    int-to-long v10, v10

    and-long v10, v10, v21

    aget v12, v1, v27

    int-to-long v12, v12

    and-long v12, v12, v21

    add-long/2addr v10, v12

    add-long/2addr v10, v8

    long-to-int v8, v10

    aput v8, v1, v27

    ushr-long v9, v10, v18

    aget v11, v15, v25

    int-to-long v11, v11

    and-long v11, v11, v21

    aget v13, v1, v17

    int-to-long v13, v13

    and-long v13, v13, v21

    add-long/2addr v11, v13

    add-long/2addr v11, v9

    long-to-int v9, v11

    aput v9, v1, v17

    ushr-long v10, v11, v18

    aget v12, v15, v19

    int-to-long v12, v12

    and-long v12, v12, v21

    aget v14, v1, v28

    int-to-long v14, v14

    and-long v14, v14, v21

    add-long/2addr v12, v14

    add-long/2addr v12, v10

    long-to-int v10, v12

    aput v10, v1, v28

    int-to-long v11, v2

    and-long v11, v11, v21

    const/16 v26, 0x0

    aget v2, v35, v26

    int-to-long v13, v2

    and-long v13, v13, v21

    sub-long/2addr v11, v13

    long-to-int v2, v11

    const/4 v13, 0x4

    aput v2, v1, v13

    shr-long v11, v11, v18

    int-to-long v13, v0

    and-long v13, v13, v21

    aget v0, v35, p2

    move-wide/from16 v30, v11

    int-to-long v11, v0

    and-long v11, v11, v21

    sub-long/2addr v13, v11

    add-long v13, v13, v30

    long-to-int v0, v13

    aput v0, v1, v23

    shr-long v11, v13, v18

    int-to-long v13, v4

    and-long v13, v13, v21

    aget v0, v35, v16

    move-wide/from16 v30, v11

    int-to-long v11, v0

    and-long v11, v11, v21

    sub-long/2addr v13, v11

    add-long v13, v13, v30

    long-to-int v0, v13

    aput v0, v1, v25

    shr-long v11, v13, v18

    int-to-long v13, v6

    and-long v13, v13, v21

    aget v0, v35, p4

    move-wide v15, v11

    int-to-long v11, v0

    and-long v11, v11, v21

    sub-long/2addr v13, v11

    add-long/2addr v13, v15

    long-to-int v0, v13

    aput v0, v1, v19

    shr-long v11, v13, v18

    int-to-long v6, v7

    and-long v6, v6, v21

    const/4 v0, 0x4

    aget v2, v35, v0

    int-to-long v13, v2

    and-long v13, v13, v21

    sub-long/2addr v6, v13

    add-long/2addr v6, v11

    long-to-int v0, v6

    const/16 v24, 0x8

    aput v0, v1, v24

    shr-long v6, v6, v18

    int-to-long v11, v8

    and-long v11, v11, v21

    aget v0, v35, v23

    int-to-long v13, v0

    and-long v13, v13, v21

    sub-long/2addr v11, v13

    add-long/2addr v11, v6

    long-to-int v0, v11

    aput v0, v1, v27

    shr-long v6, v11, v18

    int-to-long v8, v9

    and-long v8, v8, v21

    aget v0, v35, v25

    int-to-long v11, v0

    and-long v11, v11, v21

    sub-long/2addr v8, v11

    add-long/2addr v8, v6

    long-to-int v0, v8

    aput v0, v1, v17

    shr-long v6, v8, v18

    int-to-long v8, v10

    and-long v8, v8, v21

    aget v0, v35, v19

    int-to-long v10, v0

    and-long v10, v10, v21

    sub-long/2addr v8, v10

    add-long/2addr v8, v6

    long-to-int v0, v8

    aput v0, v1, v28

    :cond_f
    const/16 v0, 0x30

    new-array v0, v0, [B

    const/16 v2, 0xc

    invoke-static {v0, v2, v1}, Lg67;->o([BI[I)V

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lg67;->l([BI)I

    move-result v1

    int-to-long v1, v1

    and-long v1, v1, v21

    const/4 v13, 0x4

    invoke-static {v0, v13}, Lg67;->k([BI)I

    move-result v4

    shl-int/2addr v4, v13

    int-to-long v6, v4

    and-long v6, v6, v21

    move/from16 v4, v19

    invoke-static {v0, v4}, Lg67;->l([BI)I

    move-result v8

    int-to-long v8, v8

    and-long v8, v8, v21

    move/from16 v4, v28

    invoke-static {v0, v4}, Lg67;->k([BI)I

    move-result v4

    shl-int/2addr v4, v13

    int-to-long v10, v4

    and-long v10, v10, v21

    move/from16 v4, v70

    invoke-static {v0, v4}, Lg67;->l([BI)I

    move-result v12

    int-to-long v14, v12

    and-long v14, v14, v21

    const/16 v4, 0x12

    invoke-static {v0, v4}, Lg67;->k([BI)I

    move-result v4

    shl-int/2addr v4, v13

    move/from16 p3, v13

    move-wide/from16 v27, v14

    int-to-long v13, v4

    and-long v12, v13, v21

    const/16 v4, 0x15

    invoke-static {v0, v4}, Lg67;->l([BI)I

    move-result v14

    int-to-long v14, v14

    and-long v14, v14, v21

    const/16 v4, 0x19

    invoke-static {v0, v4}, Lg67;->k([BI)I

    move-result v4

    shl-int/lit8 v4, v4, 0x4

    move-wide/from16 v30, v1

    int-to-long v1, v4

    and-long v1, v1, v21

    move-wide/from16 v32, v1

    const/16 v4, 0x1c

    invoke-static {v0, v4}, Lg67;->l([BI)I

    move-result v1

    int-to-long v1, v1

    and-long v1, v1, v21

    move/from16 v4, v18

    invoke-static {v0, v4}, Lg67;->k([BI)I

    move-result v4

    shl-int/lit8 v4, v4, 0x4

    move-wide/from16 v37, v1

    int-to-long v1, v4

    and-long v39, v1, v21

    const/16 v4, 0x23

    invoke-static {v0, v4}, Lg67;->l([BI)I

    move-result v4

    move-wide/from16 v41, v1

    int-to-long v1, v4

    and-long v43, v1, v21

    const/16 v4, 0x27

    invoke-static {v0, v4}, Lg67;->k([BI)I

    move-result v4

    shl-int/lit8 v4, v4, 0x4

    move-wide/from16 v45, v1

    int-to-long v1, v4

    and-long v47, v1, v21

    const/16 v4, 0x2a

    invoke-static {v0, v4}, Lg67;->l([BI)I

    move-result v4

    move-object/from16 v16, v0

    move-wide/from16 v49, v1

    int-to-long v0, v4

    and-long v51, v0, v21

    const/16 v2, 0x2e

    aget-byte v2, v16, v2

    and-int/lit16 v2, v2, 0xff

    const/16 v4, 0x2f

    aget-byte v4, v16, v4

    and-int/lit16 v4, v4, 0xff

    const/16 v24, 0x8

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v2, v4

    const/4 v4, 0x4

    shl-int/2addr v2, v4

    move-wide/from16 v53, v0

    int-to-long v0, v2

    and-long v0, v0, v21

    const/16 v29, 0x1c

    shr-long v21, v51, v29

    add-long v0, v0, v21

    const-wide/32 v21, 0xfffffff

    and-long v51, v53, v21

    const-wide/32 v53, -0x30a2c13

    mul-long v55, v0, v53

    sub-long v27, v27, v55

    const-wide/32 v55, 0x12631a6

    mul-long v57, v0, v55

    sub-long v12, v12, v57

    const-wide/32 v57, 0x79cd658

    mul-long v59, v0, v57

    sub-long v14, v14, v59

    const-wide/32 v59, -0x6215d1

    mul-long v61, v0, v59

    sub-long v32, v32, v61

    const-wide/16 v61, 0x14df

    mul-long v0, v0, v61

    sub-long v1, v37, v0

    const/16 v29, 0x1c

    shr-long v37, v47, v29

    add-long v51, v51, v37

    and-long v37, v49, v21

    mul-long v47, v51, v53

    sub-long v10, v10, v47

    mul-long v47, v51, v55

    sub-long v27, v27, v47

    mul-long v47, v51, v57

    sub-long v12, v12, v47

    mul-long v47, v51, v59

    sub-long v14, v14, v47

    mul-long v51, v51, v61

    sub-long v32, v32, v51

    const/16 v29, 0x1c

    shr-long v43, v43, v29

    add-long v37, v37, v43

    and-long v43, v45, v21

    mul-long v45, v37, v53

    sub-long v8, v8, v45

    mul-long v45, v37, v55

    sub-long v10, v10, v45

    mul-long v45, v37, v57

    sub-long v27, v27, v45

    mul-long v45, v37, v59

    sub-long v12, v12, v45

    mul-long v37, v37, v61

    sub-long v14, v14, v37

    const/16 v29, 0x1c

    shr-long v37, v39, v29

    add-long v43, v43, v37

    and-long v37, v41, v21

    mul-long v39, v43, v53

    sub-long v6, v6, v39

    mul-long v39, v43, v55

    sub-long v8, v8, v39

    mul-long v39, v43, v57

    sub-long v10, v10, v39

    mul-long v39, v43, v59

    sub-long v27, v27, v39

    mul-long v43, v43, v61

    sub-long v12, v12, v43

    const/16 v29, 0x1c

    shr-long v39, v32, v29

    add-long v1, v1, v39

    and-long v32, v32, v21

    shr-long v39, v1, v29

    add-long v37, v37, v39

    and-long v0, v1, v21

    const/16 v2, 0x1b

    ushr-long v39, v0, v2

    add-long v37, v37, v39

    mul-long v41, v37, v53

    sub-long v30, v30, v41

    mul-long v41, v37, v55

    sub-long v6, v6, v41

    mul-long v41, v37, v57

    sub-long v8, v8, v41

    mul-long v41, v37, v59

    sub-long v10, v10, v41

    mul-long v37, v37, v61

    sub-long v27, v27, v37

    const/16 v29, 0x1c

    shr-long v37, v30, v29

    add-long v6, v6, v37

    and-long v30, v30, v21

    shr-long v37, v6, v29

    add-long v8, v8, v37

    and-long v6, v6, v21

    shr-long v37, v8, v29

    add-long v10, v10, v37

    and-long v8, v8, v21

    shr-long v37, v10, v29

    add-long v27, v27, v37

    and-long v10, v10, v21

    shr-long v37, v27, v29

    add-long v12, v12, v37

    and-long v27, v27, v21

    shr-long v37, v12, v29

    add-long v14, v14, v37

    and-long v12, v12, v21

    shr-long v37, v14, v29

    add-long v32, v32, v37

    and-long v14, v14, v21

    shr-long v37, v32, v29

    add-long v0, v0, v37

    and-long v32, v32, v21

    shr-long v37, v0, v29

    and-long v0, v0, v21

    sub-long v37, v37, v39

    and-long v39, v37, v53

    add-long v30, v30, v39

    and-long v39, v37, v55

    add-long v6, v6, v39

    and-long v39, v37, v57

    add-long v8, v8, v39

    and-long v39, v37, v59

    add-long v10, v10, v39

    and-long v37, v37, v61

    add-long v27, v27, v37

    const/16 v2, 0x1c

    shr-long v37, v30, v2

    add-long v6, v6, v37

    and-long v29, v30, v21

    shr-long v37, v6, v2

    add-long v8, v8, v37

    and-long v6, v6, v21

    shr-long v37, v8, v2

    add-long v10, v10, v37

    and-long v8, v8, v21

    shr-long v37, v10, v2

    add-long v27, v27, v37

    and-long v10, v10, v21

    shr-long v37, v27, v2

    add-long v12, v12, v37

    and-long v27, v27, v21

    shr-long v37, v12, v2

    add-long v14, v14, v37

    and-long v12, v12, v21

    shr-long v37, v14, v2

    add-long v32, v32, v37

    and-long v14, v14, v21

    shr-long v37, v32, v2

    add-long v0, v0, v37

    and-long v21, v32, v21

    const/16 v4, 0x40

    new-array v4, v4, [B

    shl-long/2addr v6, v2

    or-long v6, v29, v6

    move/from16 v29, v2

    const/4 v2, 0x0

    invoke-static {v2, v6, v7, v4}, Lg67;->p(IJ[B)V

    shl-long v6, v10, v29

    or-long/2addr v6, v8

    const/4 v9, 0x7

    invoke-static {v9, v6, v7, v4}, Lg67;->p(IJ[B)V

    shl-long v6, v12, v29

    or-long v6, v27, v6

    const/16 v2, 0xe

    invoke-static {v2, v6, v7, v4}, Lg67;->p(IJ[B)V

    shl-long v6, v21, v29

    or-long/2addr v6, v14

    const/16 v2, 0x15

    invoke-static {v2, v6, v7, v4}, Lg67;->p(IJ[B)V

    long-to-int v0, v0

    move/from16 v2, v29

    invoke-static {v4, v0, v2}, Lg67;->n([BII)V

    move-object/from16 v12, v35

    invoke-static {v4, v12}, Liz1;->i([B[I)V

    new-instance v0, Las2;

    invoke-direct {v0}, Las2;-><init>()V

    invoke-static {}, Ljb9;->S()V

    const/16 v1, 0x100

    new-array v1, v1, [B

    const/16 v2, 0x80

    new-array v4, v2, [B

    new-array v6, v2, [B

    move/from16 v7, v25

    invoke-static {v1, v7, v12}, Ll73;->p([BI[I)V

    const/4 v13, 0x4

    invoke-static {v4, v13, v5}, Ll73;->p([BI[I)V

    invoke-static {v6, v13, v3}, Ll73;->p([BI[I)V

    new-array v3, v13, [Lbs2;

    new-array v5, v13, [Lbs2;

    new-instance v7, Lot9;

    move/from16 v8, v23

    invoke-direct {v7, v8}, Lot9;-><init>(I)V

    move-object/from16 v14, v36

    invoke-static {v14, v3, v7}, Ljb9;->R(Lix0;[Lbs2;Lot9;)V

    move-object/from16 v8, v20

    invoke-static {v8, v5, v7}, Ljb9;->R(Lix0;[Lbs2;Lot9;)V

    iget-object v8, v0, Las2;->a:Ljava/lang/Object;

    check-cast v8, [I

    move/from16 v10, v17

    const/4 v9, 0x0

    :goto_e
    if-ge v9, v10, :cond_10

    const/16 v26, 0x0

    aput v26, v8, v9

    add-int/lit8 v9, v9, 0x1

    const/16 v10, 0xa

    goto :goto_e

    :cond_10
    iget-object v8, v0, Las2;->b:Ljava/lang/Object;

    check-cast v8, [I

    invoke-static {v8}, Lnc8;->T([I)V

    iget-object v8, v0, Las2;->c:Ljava/io/Serializable;

    check-cast v8, [I

    invoke-static {v8}, Lnc8;->T([I)V

    iget-object v8, v0, Las2;->d:Ljava/lang/Object;

    check-cast v8, [I

    const/4 v9, 0x0

    :goto_f
    const/16 v10, 0xa

    if-ge v9, v10, :cond_11

    const/16 v26, 0x0

    aput v26, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_f

    :cond_11
    iget-object v8, v0, Las2;->e:Ljava/lang/Object;

    check-cast v8, [I

    invoke-static {v8}, Lnc8;->T([I)V

    :goto_10
    add-int/lit8 v8, v2, -0x1

    if-ltz v8, :cond_13

    aget-byte v9, v1, v8

    add-int/lit8 v2, v2, 0x7f

    aget-byte v2, v1, v2

    or-int/2addr v2, v9

    aget-byte v9, v4, v8

    or-int/2addr v2, v9

    aget-byte v9, v6, v8

    or-int/2addr v2, v9

    if-eqz v2, :cond_12

    goto :goto_11

    :cond_12
    move v2, v8

    goto :goto_10

    :cond_13
    :goto_11
    if-ltz v8, :cond_1c

    aget-byte v2, v1, v8

    if-eqz v2, :cond_15

    shr-int/lit8 v9, v2, 0x1

    shr-int/lit8 v10, v2, 0x1f

    xor-int/2addr v9, v10

    if-gez v2, :cond_14

    move/from16 v2, p2

    goto :goto_12

    :cond_14
    const/4 v2, 0x0

    :goto_12
    sget-object v10, Ljb9;->y:[Ll22;

    aget-object v9, v10, v9

    invoke-static {v2, v9, v0, v7}, Ljb9;->N(ZLl22;Las2;Lot9;)V

    :cond_15
    add-int/lit16 v2, v8, 0x80

    aget-byte v2, v1, v2

    if-eqz v2, :cond_17

    shr-int/lit8 v9, v2, 0x1

    shr-int/lit8 v10, v2, 0x1f

    xor-int/2addr v9, v10

    if-gez v2, :cond_16

    move/from16 v2, p2

    goto :goto_13

    :cond_16
    const/4 v2, 0x0

    :goto_13
    sget-object v10, Ljb9;->G:[Ll22;

    aget-object v9, v10, v9

    invoke-static {v2, v9, v0, v7}, Ljb9;->N(ZLl22;Las2;Lot9;)V

    :cond_17
    aget-byte v2, v4, v8

    if-eqz v2, :cond_19

    shr-int/lit8 v9, v2, 0x1

    shr-int/lit8 v10, v2, 0x1f

    xor-int/2addr v9, v10

    if-gez v2, :cond_18

    move/from16 v2, p2

    goto :goto_14

    :cond_18
    const/4 v2, 0x0

    :goto_14
    aget-object v9, v3, v9

    invoke-static {v2, v9, v0, v7}, Ljb9;->O(ZLbs2;Las2;Lot9;)V

    :cond_19
    aget-byte v2, v6, v8

    if-eqz v2, :cond_1b

    shr-int/lit8 v9, v2, 0x1

    shr-int/lit8 v10, v2, 0x1f

    xor-int/2addr v9, v10

    if-gez v2, :cond_1a

    move/from16 v2, p2

    goto :goto_15

    :cond_1a
    const/4 v2, 0x0

    :goto_15
    aget-object v9, v5, v9

    invoke-static {v2, v9, v0, v7}, Ljb9;->O(ZLbs2;Las2;Lot9;)V

    :cond_1b
    invoke-static {v0}, Ljb9;->Q(Las2;)V

    add-int/lit8 v8, v8, -0x1

    goto :goto_11

    :cond_1c
    invoke-static {v0}, Ljb9;->Q(Las2;)V

    invoke-static {v0}, Ljb9;->Q(Las2;)V

    iget-object v1, v0, Las2;->a:Ljava/lang/Object;

    check-cast v1, [I

    invoke-static {v1}, Lnc8;->M([I)V

    iget-object v1, v0, Las2;->b:Ljava/lang/Object;

    check-cast v1, [I

    invoke-static {v1}, Lnc8;->M([I)V

    iget-object v2, v0, Las2;->c:Ljava/io/Serializable;

    check-cast v2, [I

    invoke-static {v2}, Lnc8;->M([I)V

    iget-object v0, v0, Las2;->a:Ljava/lang/Object;

    check-cast v0, [I

    invoke-static {v0}, Lnc8;->H([I)I

    move-result v0

    if-eqz v0, :cond_20

    invoke-static {v1}, Lnc8;->H([I)I

    move-result v0

    if-eqz v0, :cond_1d

    const/16 v26, 0x0

    return v26

    :cond_1d
    const/4 v0, 0x0

    const/4 v3, 0x0

    const/16 v6, 0xa

    :goto_16
    if-ge v0, v6, :cond_1e

    aget v4, v1, v0

    aget v5, v2, v0

    xor-int/2addr v4, v5

    or-int/2addr v3, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    :cond_1e
    ushr-int/lit8 v0, v3, 0x1

    and-int/lit8 v1, v3, 0x1

    or-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    shr-int/lit8 v0, v0, 0x1f

    if-eqz v0, :cond_1f

    return p2

    :cond_1f
    const/16 v26, 0x0

    goto :goto_17

    :cond_20
    const/16 v26, 0x0

    return v26

    :cond_21
    move v3, v15

    move-object v15, v2

    move v2, v3

    move-object v3, v8

    move-object/from16 v33, v12

    const/16 v29, 0x1c

    move-object v12, v7

    move-object v1, v15

    move v15, v2

    move-object v2, v1

    move/from16 v1, p3

    move/from16 v24, v0

    move/from16 v4, v25

    move/from16 v3, v26

    move/from16 v0, v29

    move-object/from16 v12, v33

    goto/16 :goto_6

    :cond_22
    move/from16 v29, v0

    move-object v15, v2

    move/from16 v26, v3

    move/from16 v19, v10

    move/from16 p0, v12

    move/from16 v24, v13

    move/from16 p2, v14

    move-object v12, v7

    if-le v8, v9, :cond_23

    goto :goto_17

    :cond_23
    add-int/lit8 v6, v6, -0x1

    move/from16 v14, p2

    move-object v7, v12

    move-object v2, v15

    move/from16 v10, v19

    move/from16 v13, v24

    move/from16 v3, v26

    move/from16 v0, v29

    move/from16 v12, p0

    goto/16 :goto_5

    :goto_17
    return v26

    :cond_24
    move/from16 v26, v3

    const-string v0, "ctx"

    invoke-static {v0}, Lc6;->f(Ljava/lang/String;)V

    return v26
.end method

.method public static F([Lkb2;)V
    .locals 9

    array-length v0, p0

    mul-int/lit8 v1, v0, 0xa

    new-array v1, v1, [I

    const/16 v2, 0xa

    new-array v3, v2, [I

    const/4 v4, 0x0

    aget-object v5, p0, v4

    iget-object v5, v5, Lkb2;->c:Ljava/lang/Object;

    check-cast v5, [I

    invoke-static {v4, v4, v5, v3}, Lnc8;->n(II[I[I)V

    invoke-static {v4, v4, v3, v1}, Lnc8;->n(II[I[I)V

    move v5, v4

    :goto_0
    add-int/lit8 v6, v5, 0x1

    if-ge v6, v0, :cond_0

    aget-object v5, p0, v6

    iget-object v5, v5, Lkb2;->c:Ljava/lang/Object;

    check-cast v5, [I

    invoke-static {v3, v5, v3}, Lnc8;->K([I[I[I)V

    mul-int/lit8 v5, v6, 0xa

    invoke-static {v4, v5, v3, v1}, Lnc8;->n(II[I[I)V

    move v5, v6

    goto :goto_0

    :cond_0
    invoke-static {v3, v3, v3}, Lnc8;->b([I[I[I)V

    new-array v0, v2, [I

    const/16 v6, 0x8

    new-array v6, v6, [I

    invoke-static {v4, v4, v3, v0}, Lnc8;->n(II[I[I)V

    invoke-static {v0}, Lnc8;->M([I)V

    invoke-static {v4, v4, v0, v6}, Lnc8;->y(II[I[I)V

    const/4 v7, 0x5

    const/4 v8, 0x4

    invoke-static {v7, v8, v0, v6}, Lnc8;->y(II[I[I)V

    sget-object v0, Lnc8;->c:[I

    invoke-static {v0, v6, v6}, Llg7;->z([I[I[I)V

    invoke-static {v4, v4, v6, v3}, Lnc8;->t(II[I[I)V

    invoke-static {v8, v7, v6, v3}, Lnc8;->t(II[I[I)V

    const/16 v0, 0x9

    aget v6, v3, v0

    const v7, 0xffffff

    and-int/2addr v6, v7

    aput v6, v3, v0

    new-array v0, v2, [I

    :goto_1
    if-lez v5, :cond_1

    add-int/lit8 v2, v5, -0x1

    mul-int/lit8 v6, v2, 0xa

    invoke-static {v6, v4, v1, v0}, Lnc8;->n(II[I[I)V

    invoke-static {v0, v3, v0}, Lnc8;->K([I[I[I)V

    aget-object v6, p0, v5

    iget-object v6, v6, Lkb2;->c:Ljava/lang/Object;

    check-cast v6, [I

    invoke-static {v3, v6, v3}, Lnc8;->K([I[I[I)V

    aget-object v5, p0, v5

    iget-object v5, v5, Lkb2;->c:Ljava/lang/Object;

    check-cast v5, [I

    invoke-static {v4, v4, v0, v5}, Lnc8;->n(II[I[I)V

    move v5, v2

    goto :goto_1

    :cond_1
    aget-object p0, p0, v4

    iget-object p0, p0, Lkb2;->c:Ljava/lang/Object;

    check-cast p0, [I

    invoke-static {v4, v4, v3, p0}, Lnc8;->n(II[I[I)V

    return-void
.end method

.method public static H(II[I[I)I
    .locals 11

    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    const-wide/16 v4, 0x0

    const/4 p0, 0x0

    :cond_0
    aget v6, p2, p0

    int-to-long v6, v6

    and-long/2addr v6, v2

    mul-long/2addr v6, v0

    add-int v8, p1, p0

    aget v9, p3, v8

    int-to-long v9, v9

    and-long/2addr v9, v2

    add-long/2addr v6, v9

    add-long/2addr v6, v4

    long-to-int v4, v6

    aput v4, p3, v8

    const/16 v4, 0x20

    ushr-long v4, v6, v4

    add-int/lit8 p0, p0, 0x1

    const/16 v6, 0xe

    if-lt p0, v6, :cond_0

    long-to-int p0, v4

    return p0
.end method

.method public static I(Landroid/content/pm/PackageInfo;Ljava/io/File;)V
    .locals 2

    new-instance v0, Ljava/io/File;

    const-string v1, "profileinstaller_profileWrittenFor_lastUpdateTime.dat"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    new-instance p1, Ljava/io/DataOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p1, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-wide v0, p0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    invoke-virtual {p1, v0, v1}, Ljava/io/DataOutputStream;->writeLong(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return-void
.end method

.method public static L(Ljava/lang/String;)Ljava/util/HashMap;
    .locals 1

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljb9;->j0(Lorg/json/JSONObject;)Ljava/util/HashMap;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static M(Lkb2;Lkb2;Lkb2;Lot9;)V
    .locals 5

    iget-object v0, p2, Lkb2;->a:Ljava/lang/Object;

    check-cast v0, [I

    iget-object v1, p2, Lkb2;->b:Ljava/lang/Object;

    check-cast v1, [I

    iget-object v2, p3, Lot9;->a:Ljava/lang/Object;

    check-cast v2, [I

    iget-object p3, p3, Lot9;->b:Ljava/lang/Object;

    check-cast p3, [I

    iget-object v3, p0, Lkb2;->b:Ljava/lang/Object;

    check-cast v3, [I

    iget-object v4, p0, Lkb2;->a:Ljava/lang/Object;

    check-cast v4, [I

    invoke-static {v3, v4, v1, v0}, Lnc8;->c([I[I[I[I)V

    iget-object v3, p1, Lkb2;->b:Ljava/lang/Object;

    check-cast v3, [I

    iget-object v4, p1, Lkb2;->a:Ljava/lang/Object;

    check-cast v4, [I

    invoke-static {v3, v4, p3, v2}, Lnc8;->c([I[I[I[I)V

    invoke-static {v0, v2, v0}, Lnc8;->K([I[I[I)V

    invoke-static {v1, p3, v1}, Lnc8;->K([I[I[I)V

    iget-object v3, p0, Lkb2;->d:Ljava/lang/Object;

    check-cast v3, [I

    iget-object v4, p1, Lkb2;->d:Ljava/lang/Object;

    check-cast v4, [I

    invoke-static {v3, v4, v2}, Lnc8;->K([I[I[I)V

    sget-object v3, Ljb9;->r:[I

    invoke-static {v2, v3, v2}, Lnc8;->K([I[I[I)V

    iget-object p0, p0, Lkb2;->c:Ljava/lang/Object;

    check-cast p0, [I

    invoke-static {p0, p0, p3}, Lnc8;->b([I[I[I)V

    iget-object p0, p1, Lkb2;->c:Ljava/lang/Object;

    check-cast p0, [I

    invoke-static {p3, p0, p3}, Lnc8;->K([I[I[I)V

    invoke-static {v1, v0, v1, v0}, Lnc8;->c([I[I[I[I)V

    invoke-static {p3, v2, p3, v2}, Lnc8;->c([I[I[I[I)V

    iget-object p0, p2, Lkb2;->d:Ljava/lang/Object;

    check-cast p0, [I

    invoke-static {v0, v1, p0}, Lnc8;->K([I[I[I)V

    iget-object p0, p2, Lkb2;->c:Ljava/lang/Object;

    check-cast p0, [I

    invoke-static {v2, p3, p0}, Lnc8;->K([I[I[I)V

    invoke-static {v0, v2, v0}, Lnc8;->K([I[I[I)V

    invoke-static {v1, p3, v1}, Lnc8;->K([I[I[I)V

    return-void
.end method

.method public static N(ZLl22;Las2;Lot9;)V
    .locals 6

    iget-object v0, p2, Las2;->a:Ljava/lang/Object;

    check-cast v0, [I

    iget-object v1, p2, Las2;->c:Ljava/io/Serializable;

    check-cast v1, [I

    iget-object v2, p2, Las2;->b:Ljava/lang/Object;

    check-cast v2, [I

    iget-object p3, p3, Lot9;->a:Ljava/lang/Object;

    check-cast p3, [I

    iget-object v3, p2, Las2;->d:Ljava/lang/Object;

    check-cast v3, [I

    iget-object p2, p2, Las2;->e:Ljava/lang/Object;

    check-cast p2, [I

    if-eqz p0, :cond_0

    move-object v4, v0

    move-object p0, v2

    goto :goto_0

    :cond_0
    move-object p0, v0

    move-object v4, v2

    :goto_0
    invoke-static {v2, v0, v2, v0}, Lnc8;->c([I[I[I[I)V

    iget-object v5, p1, Ll22;->b:Ljava/lang/Object;

    check-cast v5, [I

    invoke-static {p0, v5, p0}, Lnc8;->K([I[I[I)V

    iget-object v5, p1, Ll22;->c:Ljava/lang/Object;

    check-cast v5, [I

    invoke-static {v4, v5, v4}, Lnc8;->K([I[I[I)V

    invoke-static {v3, p2, p3}, Lnc8;->K([I[I[I)V

    iget-object p1, p1, Ll22;->d:Ljava/lang/Object;

    check-cast p1, [I

    invoke-static {p3, p1, p3}, Lnc8;->K([I[I[I)V

    invoke-static {v2, v0, p2, v3}, Lnc8;->c([I[I[I[I)V

    invoke-static {v1, p3, v4, p0}, Lnc8;->c([I[I[I[I)V

    invoke-static {v0, v2, v1}, Lnc8;->K([I[I[I)V

    invoke-static {v0, v3, v0}, Lnc8;->K([I[I[I)V

    invoke-static {v2, p2, v2}, Lnc8;->K([I[I[I)V

    return-void
.end method

.method public static O(ZLbs2;Las2;Lot9;)V
    .locals 6

    iget-object v0, p2, Las2;->a:Ljava/lang/Object;

    check-cast v0, [I

    iget-object v1, p2, Las2;->b:Ljava/lang/Object;

    check-cast v1, [I

    iget-object p3, p3, Lot9;->a:Ljava/lang/Object;

    check-cast p3, [I

    iget-object v2, p2, Las2;->c:Ljava/io/Serializable;

    check-cast v2, [I

    iget-object v3, p2, Las2;->d:Ljava/lang/Object;

    check-cast v3, [I

    iget-object p2, p2, Las2;->e:Ljava/lang/Object;

    check-cast p2, [I

    if-eqz p0, :cond_0

    move-object v4, v0

    move-object p0, v1

    goto :goto_0

    :cond_0
    move-object p0, v0

    move-object v4, v1

    :goto_0
    invoke-static {v1, v0, v1, v0}, Lnc8;->c([I[I[I[I)V

    iget-object v5, p1, Lbs2;->b:Ljava/lang/Object;

    check-cast v5, [I

    invoke-static {p0, v5, p0}, Lnc8;->K([I[I[I)V

    iget-object v5, p1, Lbs2;->c:Ljava/lang/Object;

    check-cast v5, [I

    invoke-static {v4, v5, v4}, Lnc8;->K([I[I[I)V

    invoke-static {v3, p2, p3}, Lnc8;->K([I[I[I)V

    iget-object v5, p1, Lbs2;->d:Ljava/lang/Object;

    check-cast v5, [I

    invoke-static {p3, v5, p3}, Lnc8;->K([I[I[I)V

    iget-object p1, p1, Lbs2;->e:Ljava/lang/Object;

    check-cast p1, [I

    invoke-static {v2, p1, v2}, Lnc8;->K([I[I[I)V

    invoke-static {v1, v0, p2, v3}, Lnc8;->c([I[I[I[I)V

    invoke-static {v2, p3, v4, p0}, Lnc8;->c([I[I[I[I)V

    invoke-static {v0, v1, v2}, Lnc8;->K([I[I[I)V

    invoke-static {v0, v3, v0}, Lnc8;->K([I[I[I)V

    invoke-static {v1, p2, v1}, Lnc8;->K([I[I[I)V

    return-void
.end method

.method public static P(Las2;Lkb2;)V
    .locals 3

    iget-object v0, p0, Las2;->a:Ljava/lang/Object;

    check-cast v0, [I

    iget-object v1, p1, Lkb2;->a:Ljava/lang/Object;

    check-cast v1, [I

    const/4 v2, 0x0

    invoke-static {v2, v2, v0, v1}, Lnc8;->n(II[I[I)V

    iget-object v0, p0, Las2;->b:Ljava/lang/Object;

    check-cast v0, [I

    iget-object v1, p1, Lkb2;->b:Ljava/lang/Object;

    check-cast v1, [I

    invoke-static {v2, v2, v0, v1}, Lnc8;->n(II[I[I)V

    iget-object v0, p0, Las2;->c:Ljava/io/Serializable;

    check-cast v0, [I

    iget-object v1, p1, Lkb2;->c:Ljava/lang/Object;

    check-cast v1, [I

    invoke-static {v2, v2, v0, v1}, Lnc8;->n(II[I[I)V

    iget-object v0, p0, Las2;->d:Ljava/lang/Object;

    check-cast v0, [I

    iget-object p0, p0, Las2;->e:Ljava/lang/Object;

    check-cast p0, [I

    iget-object p1, p1, Lkb2;->d:Ljava/lang/Object;

    check-cast p1, [I

    invoke-static {v0, p0, p1}, Lnc8;->K([I[I[I)V

    return-void
.end method

.method public static Q(Las2;)V
    .locals 28

    move-object/from16 v0, p0

    iget-object v1, v0, Las2;->a:Ljava/lang/Object;

    check-cast v1, [I

    iget-object v2, v0, Las2;->b:Ljava/lang/Object;

    check-cast v2, [I

    iget-object v3, v0, Las2;->c:Ljava/io/Serializable;

    check-cast v3, [I

    iget-object v4, v0, Las2;->d:Ljava/lang/Object;

    check-cast v4, [I

    iget-object v0, v0, Las2;->e:Ljava/lang/Object;

    check-cast v0, [I

    invoke-static {v1, v2, v4}, Lnc8;->b([I[I[I)V

    invoke-static {v1, v1}, Lnc8;->i0([I[I)V

    invoke-static {v2, v2}, Lnc8;->i0([I[I)V

    invoke-static {v3, v3}, Lnc8;->i0([I[I)V

    invoke-static {v3, v3, v3}, Lnc8;->b([I[I[I)V

    invoke-static {v1, v2, v0, v2}, Lnc8;->c([I[I[I[I)V

    invoke-static {v4, v4}, Lnc8;->i0([I[I)V

    invoke-static {v0, v4, v4}, Lnc8;->l0([I[I[I)V

    invoke-static {v3, v2, v1}, Lnc8;->b([I[I[I)V

    const/4 v5, 0x0

    aget v6, v1, v5

    const/4 v7, 0x1

    aget v8, v1, v7

    const/4 v9, 0x2

    aget v10, v1, v9

    const/4 v11, 0x3

    aget v12, v1, v11

    const/4 v13, 0x4

    aget v14, v1, v13

    const/4 v15, 0x5

    aget v16, v1, v15

    const/16 v17, 0x6

    aget v18, v1, v17

    const/16 v19, 0x7

    aget v20, v1, v19

    const/16 v21, 0x8

    aget v22, v1, v21

    const/16 v23, 0x9

    aget v24, v1, v23

    shr-int/lit8 v25, v8, 0x1a

    add-int v10, v10, v25

    const v25, 0x3ffffff

    and-int v8, v8, v25

    shr-int/lit8 v26, v12, 0x1a

    add-int v14, v14, v26

    and-int v12, v12, v25

    shr-int/lit8 v26, v18, 0x1a

    add-int v20, v20, v26

    and-int v18, v18, v25

    shr-int/lit8 v26, v22, 0x1a

    add-int v24, v24, v26

    and-int v22, v22, v25

    shr-int/lit8 v26, v10, 0x19

    add-int v12, v12, v26

    const v26, 0x1ffffff

    and-int v10, v10, v26

    shr-int/lit8 v27, v14, 0x19

    add-int v16, v16, v27

    and-int v14, v14, v26

    shr-int/lit8 v27, v20, 0x19

    add-int v22, v22, v27

    and-int v20, v20, v26

    shr-int/lit8 v27, v24, 0x19

    mul-int/lit8 v27, v27, 0x26

    add-int v27, v27, v6

    and-int v6, v24, v26

    shr-int/lit8 v24, v27, 0x1a

    add-int v8, v8, v24

    and-int v24, v27, v25

    shr-int/lit8 v26, v16, 0x1a

    add-int v18, v18, v26

    and-int v16, v16, v25

    shr-int/lit8 v26, v8, 0x1a

    add-int v10, v10, v26

    and-int v8, v8, v25

    shr-int/lit8 v26, v12, 0x1a

    add-int v14, v14, v26

    and-int v12, v12, v25

    shr-int/lit8 v26, v18, 0x1a

    add-int v20, v20, v26

    and-int v18, v18, v25

    shr-int/lit8 v26, v22, 0x1a

    add-int v6, v6, v26

    and-int v22, v22, v25

    aput v24, v1, v5

    aput v8, v1, v7

    aput v10, v1, v9

    aput v12, v1, v11

    aput v14, v1, v13

    aput v16, v1, v15

    aput v18, v1, v17

    aput v20, v1, v19

    aput v22, v1, v21

    aput v6, v1, v23

    invoke-static {v1, v2, v3}, Lnc8;->K([I[I[I)V

    invoke-static {v1, v4, v1}, Lnc8;->K([I[I[I)V

    invoke-static {v2, v0, v2}, Lnc8;->K([I[I[I)V

    return-void
.end method

.method public static R(Lix0;[Lbs2;Lot9;)V
    .locals 12

    new-instance v0, Lkb2;

    invoke-direct {v0}, Lkb2;-><init>()V

    iget-object v1, p0, Lix0;->b:Ljava/lang/Object;

    check-cast v1, [I

    iget-object v2, v0, Lkb2;->a:Ljava/lang/Object;

    move-object v3, v2

    check-cast v3, [I

    const/4 v4, 0x0

    invoke-static {v4, v4, v1, v3}, Lnc8;->n(II[I[I)V

    iget-object p0, p0, Lix0;->c:Ljava/lang/Object;

    check-cast p0, [I

    iget-object v3, v0, Lkb2;->b:Ljava/lang/Object;

    move-object v5, v3

    check-cast v5, [I

    invoke-static {v4, v4, p0, v5}, Lnc8;->n(II[I[I)V

    iget-object v5, v0, Lkb2;->c:Ljava/lang/Object;

    check-cast v5, [I

    invoke-static {v5}, Lnc8;->T([I)V

    iget-object v5, v0, Lkb2;->d:Ljava/lang/Object;

    move-object v6, v5

    check-cast v6, [I

    invoke-static {v1, p0, v6}, Lnc8;->K([I[I[I)V

    new-instance p0, Lkb2;

    invoke-direct {p0}, Lkb2;-><init>()V

    invoke-static {v0, v0, p0, p2}, Ljb9;->M(Lkb2;Lkb2;Lkb2;Lot9;)V

    move v1, v4

    :goto_0
    new-instance v6, Lbs2;

    invoke-direct {v6, v4}, Lbs2;-><init>(I)V

    const/16 v7, 0xa

    new-array v8, v7, [I

    iput-object v8, v6, Lbs2;->b:Ljava/lang/Object;

    new-array v9, v7, [I

    iput-object v9, v6, Lbs2;->c:Ljava/lang/Object;

    new-array v10, v7, [I

    iput-object v10, v6, Lbs2;->d:Ljava/lang/Object;

    new-array v7, v7, [I

    iput-object v7, v6, Lbs2;->e:Ljava/lang/Object;

    aput-object v6, p1, v1

    move-object v6, v3

    check-cast v6, [I

    move-object v11, v2

    check-cast v11, [I

    invoke-static {v6, v11, v9, v8}, Lnc8;->c([I[I[I[I)V

    move-object v6, v5

    check-cast v6, [I

    sget-object v8, Ljb9;->r:[I

    invoke-static {v6, v8, v10}, Lnc8;->K([I[I[I)V

    iget-object v6, v0, Lkb2;->c:Ljava/lang/Object;

    check-cast v6, [I

    invoke-static {v6, v6, v7}, Lnc8;->b([I[I[I)V

    add-int/lit8 v1, v1, 0x1

    const/4 v6, 0x4

    if-ne v1, v6, :cond_0

    return-void

    :cond_0
    invoke-static {v0, p0, v0, p2}, Ljb9;->M(Lkb2;Lkb2;Lkb2;Lot9;)V

    goto :goto_0
.end method

.method public static S()V
    .locals 19

    sget-object v1, Ljb9;->x:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    sget-object v0, Ljb9;->H:[I

    if-eqz v0, :cond_0

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    goto/16 :goto_c

    :cond_0
    const/16 v0, 0x60

    new-array v2, v0, [Lkb2;

    new-instance v3, Lot9;

    const/4 v4, 0x5

    invoke-direct {v3, v4}, Lot9;-><init>(I)V

    const/16 v4, 0xa

    new-array v5, v4, [I

    new-array v6, v4, [I

    sget-object v7, Ljb9;->f:[I

    const/4 v8, 0x0

    invoke-static {v8, v8, v7, v5}, Lnc8;->n(II[I[I)V

    sget-object v9, Ljb9;->k:[I

    invoke-static {v8, v8, v9, v6}, Lnc8;->n(II[I[I)V

    new-instance v10, Lkb2;

    invoke-direct {v10}, Lkb2;-><init>()V

    aput-object v10, v2, v8

    iget-object v11, v10, Lkb2;->a:Ljava/lang/Object;

    check-cast v11, [I

    invoke-static {v8, v8, v5, v11}, Lnc8;->n(II[I[I)V

    iget-object v11, v10, Lkb2;->b:Ljava/lang/Object;

    check-cast v11, [I

    invoke-static {v8, v8, v6, v11}, Lnc8;->n(II[I[I)V

    iget-object v11, v10, Lkb2;->c:Ljava/lang/Object;

    check-cast v11, [I

    invoke-static {v11}, Lnc8;->T([I)V

    iget-object v10, v10, Lkb2;->d:Ljava/lang/Object;

    check-cast v10, [I

    invoke-static {v5, v6, v10}, Lnc8;->K([I[I[I)V

    new-instance v5, Lkb2;

    invoke-direct {v5}, Lkb2;-><init>()V

    aget-object v6, v2, v8

    invoke-static {v6, v6, v5, v3}, Ljb9;->M(Lkb2;Lkb2;Lkb2;Lot9;)V

    const/4 v10, 0x1

    :goto_0
    const/16 v11, 0x10

    if-ge v10, v11, :cond_1

    add-int v11, v8, v10

    add-int/lit8 v12, v11, -0x1

    aget-object v12, v2, v12

    new-instance v13, Lkb2;

    invoke-direct {v13}, Lkb2;-><init>()V

    aput-object v13, v2, v11

    invoke-static {v12, v5, v13, v3}, Ljb9;->M(Lkb2;Lkb2;Lkb2;Lot9;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_1
    new-array v5, v4, [I

    new-array v10, v4, [I

    sget-object v12, Ljb9;->n:[I

    invoke-static {v8, v8, v12, v5}, Lnc8;->n(II[I[I)V

    sget-object v12, Ljb9;->p:[I

    invoke-static {v8, v8, v12, v10}, Lnc8;->n(II[I[I)V

    new-instance v12, Lkb2;

    invoke-direct {v12}, Lkb2;-><init>()V

    aput-object v12, v2, v11

    iget-object v13, v12, Lkb2;->a:Ljava/lang/Object;

    check-cast v13, [I

    invoke-static {v8, v8, v5, v13}, Lnc8;->n(II[I[I)V

    iget-object v13, v12, Lkb2;->b:Ljava/lang/Object;

    check-cast v13, [I

    invoke-static {v8, v8, v10, v13}, Lnc8;->n(II[I[I)V

    iget-object v13, v12, Lkb2;->c:Ljava/lang/Object;

    check-cast v13, [I

    invoke-static {v13}, Lnc8;->T([I)V

    iget-object v12, v12, Lkb2;->d:Ljava/lang/Object;

    check-cast v12, [I

    invoke-static {v5, v10, v12}, Lnc8;->K([I[I[I)V

    new-instance v5, Lkb2;

    invoke-direct {v5}, Lkb2;-><init>()V

    aget-object v10, v2, v11

    invoke-static {v10, v10, v5, v3}, Ljb9;->M(Lkb2;Lkb2;Lkb2;Lot9;)V

    const/4 v10, 0x1

    :goto_1
    if-ge v10, v11, :cond_2

    add-int v12, v11, v10

    add-int/lit8 v13, v12, -0x1

    aget-object v13, v2, v13

    new-instance v14, Lkb2;

    invoke-direct {v14}, Lkb2;-><init>()V

    aput-object v14, v2, v12

    invoke-static {v13, v5, v14, v3}, Ljb9;->M(Lkb2;Lkb2;Lkb2;Lot9;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_2
    new-instance v5, Las2;

    invoke-direct {v5}, Las2;-><init>()V

    iget-object v10, v5, Las2;->a:Ljava/lang/Object;

    check-cast v10, [I

    invoke-static {v8, v8, v7, v10}, Lnc8;->n(II[I[I)V

    iget-object v7, v5, Las2;->b:Ljava/lang/Object;

    check-cast v7, [I

    invoke-static {v8, v8, v9, v7}, Lnc8;->n(II[I[I)V

    iget-object v7, v5, Las2;->c:Ljava/io/Serializable;

    check-cast v7, [I

    invoke-static {v7}, Lnc8;->T([I)V

    iget-object v7, v5, Las2;->a:Ljava/lang/Object;

    check-cast v7, [I

    iget-object v9, v5, Las2;->d:Ljava/lang/Object;

    check-cast v9, [I

    invoke-static {v8, v8, v7, v9}, Lnc8;->n(II[I[I)V

    iget-object v7, v5, Las2;->b:Ljava/lang/Object;

    check-cast v7, [I

    iget-object v9, v5, Las2;->e:Ljava/lang/Object;

    check-cast v9, [I

    invoke-static {v8, v8, v7, v9}, Lnc8;->n(II[I[I)V

    const/4 v7, 0x4

    new-array v9, v7, [Lkb2;

    move v10, v8

    :goto_2
    if-ge v10, v7, :cond_3

    new-instance v12, Lkb2;

    invoke-direct {v12}, Lkb2;-><init>()V

    aput-object v12, v9, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_3
    new-instance v10, Lkb2;

    invoke-direct {v10}, Lkb2;-><init>()V

    move v13, v8

    const/16 v14, 0x20

    :goto_3
    const/16 v15, 0x8

    if-ge v13, v15, :cond_9

    add-int/lit8 v16, v14, 0x1

    const/16 v17, 0x1

    new-instance v6, Lkb2;

    invoke-direct {v6}, Lkb2;-><init>()V

    aput-object v6, v2, v14

    move v14, v8

    :goto_4
    if-ge v14, v7, :cond_6

    if-nez v14, :cond_4

    invoke-static {v5, v6}, Ljb9;->P(Las2;Lkb2;)V

    goto :goto_5

    :cond_4
    invoke-static {v5, v10}, Ljb9;->P(Las2;Lkb2;)V

    invoke-static {v6, v10, v6, v3}, Ljb9;->M(Lkb2;Lkb2;Lkb2;Lot9;)V

    :goto_5
    invoke-static {v5}, Ljb9;->Q(Las2;)V

    aget-object v7, v9, v14

    invoke-static {v5, v7}, Ljb9;->P(Las2;Lkb2;)V

    add-int v7, v13, v14

    if-eq v7, v4, :cond_5

    move/from16 v7, v17

    :goto_6
    if-ge v7, v15, :cond_5

    invoke-static {v5}, Ljb9;->Q(Las2;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    :cond_5
    add-int/lit8 v14, v14, 0x1

    const/4 v7, 0x4

    goto :goto_4

    :cond_6
    iget-object v7, v6, Lkb2;->a:Ljava/lang/Object;

    check-cast v7, [I

    invoke-static {v7, v7}, Lnc8;->L([I[I)V

    iget-object v6, v6, Lkb2;->d:Ljava/lang/Object;

    check-cast v6, [I

    invoke-static {v6, v6}, Lnc8;->L([I[I)V

    move v6, v8

    move/from16 v14, v16

    :goto_7
    const/4 v7, 0x3

    if-ge v6, v7, :cond_8

    shl-int v7, v17, v6

    move v15, v8

    :goto_8
    if-ge v15, v7, :cond_7

    new-instance v12, Lkb2;

    invoke-direct {v12}, Lkb2;-><init>()V

    aput-object v12, v2, v14

    sub-int v18, v14, v7

    aget-object v8, v2, v18

    aget-object v0, v9, v6

    invoke-static {v8, v0, v12, v3}, Ljb9;->M(Lkb2;Lkb2;Lkb2;Lot9;)V

    add-int/lit8 v15, v15, 0x1

    add-int/lit8 v14, v14, 0x1

    const/16 v0, 0x60

    const/4 v8, 0x0

    goto :goto_8

    :cond_7
    add-int/lit8 v6, v6, 0x1

    const/16 v0, 0x60

    const/4 v8, 0x0

    goto :goto_7

    :cond_8
    add-int/lit8 v13, v13, 0x1

    const/16 v0, 0x60

    const/4 v7, 0x4

    const/4 v8, 0x0

    goto :goto_3

    :cond_9
    invoke-static {v2}, Ljb9;->F([Lkb2;)V

    new-array v0, v11, [Ll22;

    sput-object v0, Ljb9;->y:[Ll22;

    const/4 v0, 0x0

    :goto_9
    if-ge v0, v11, :cond_a

    aget-object v3, v2, v0

    sget-object v5, Ljb9;->y:[Ll22;

    new-instance v6, Ll22;

    invoke-direct {v6}, Ll22;-><init>()V

    aput-object v6, v5, v0

    iget-object v5, v3, Lkb2;->a:Ljava/lang/Object;

    check-cast v5, [I

    iget-object v7, v3, Lkb2;->c:Ljava/lang/Object;

    check-cast v7, [I

    invoke-static {v5, v7, v5}, Lnc8;->K([I[I[I)V

    iget-object v5, v3, Lkb2;->b:Ljava/lang/Object;

    check-cast v5, [I

    iget-object v7, v3, Lkb2;->c:Ljava/lang/Object;

    check-cast v7, [I

    invoke-static {v5, v7, v5}, Lnc8;->K([I[I[I)V

    iget-object v5, v3, Lkb2;->b:Ljava/lang/Object;

    check-cast v5, [I

    iget-object v7, v3, Lkb2;->a:Ljava/lang/Object;

    check-cast v7, [I

    iget-object v8, v6, Ll22;->c:Ljava/lang/Object;

    check-cast v8, [I

    iget-object v9, v6, Ll22;->b:Ljava/lang/Object;

    check-cast v9, [I

    invoke-static {v5, v7, v8, v9}, Lnc8;->c([I[I[I[I)V

    iget-object v5, v3, Lkb2;->a:Ljava/lang/Object;

    check-cast v5, [I

    iget-object v3, v3, Lkb2;->b:Ljava/lang/Object;

    check-cast v3, [I

    iget-object v7, v6, Ll22;->d:Ljava/lang/Object;

    check-cast v7, [I

    invoke-static {v5, v3, v7}, Lnc8;->K([I[I[I)V

    iget-object v3, v6, Ll22;->d:Ljava/lang/Object;

    check-cast v3, [I

    sget-object v5, Ljb9;->t:[I

    invoke-static {v3, v5, v3}, Lnc8;->K([I[I[I)V

    iget-object v3, v6, Ll22;->b:Ljava/lang/Object;

    check-cast v3, [I

    invoke-static {v3}, Lnc8;->M([I)V

    iget-object v3, v6, Ll22;->c:Ljava/lang/Object;

    check-cast v3, [I

    invoke-static {v3}, Lnc8;->M([I)V

    iget-object v3, v6, Ll22;->d:Ljava/lang/Object;

    check-cast v3, [I

    invoke-static {v3}, Lnc8;->M([I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_a
    new-array v0, v11, [Ll22;

    sput-object v0, Ljb9;->G:[Ll22;

    const/4 v0, 0x0

    :goto_a
    if-ge v0, v11, :cond_b

    add-int v3, v11, v0

    aget-object v3, v2, v3

    sget-object v5, Ljb9;->G:[Ll22;

    new-instance v6, Ll22;

    invoke-direct {v6}, Ll22;-><init>()V

    aput-object v6, v5, v0

    iget-object v5, v3, Lkb2;->a:Ljava/lang/Object;

    check-cast v5, [I

    iget-object v7, v3, Lkb2;->c:Ljava/lang/Object;

    check-cast v7, [I

    invoke-static {v5, v7, v5}, Lnc8;->K([I[I[I)V

    iget-object v5, v3, Lkb2;->b:Ljava/lang/Object;

    check-cast v5, [I

    iget-object v7, v3, Lkb2;->c:Ljava/lang/Object;

    check-cast v7, [I

    invoke-static {v5, v7, v5}, Lnc8;->K([I[I[I)V

    iget-object v5, v3, Lkb2;->b:Ljava/lang/Object;

    check-cast v5, [I

    iget-object v7, v3, Lkb2;->a:Ljava/lang/Object;

    check-cast v7, [I

    iget-object v8, v6, Ll22;->c:Ljava/lang/Object;

    check-cast v8, [I

    iget-object v9, v6, Ll22;->b:Ljava/lang/Object;

    check-cast v9, [I

    invoke-static {v5, v7, v8, v9}, Lnc8;->c([I[I[I[I)V

    iget-object v5, v3, Lkb2;->a:Ljava/lang/Object;

    check-cast v5, [I

    iget-object v3, v3, Lkb2;->b:Ljava/lang/Object;

    check-cast v3, [I

    iget-object v7, v6, Ll22;->d:Ljava/lang/Object;

    check-cast v7, [I

    invoke-static {v5, v3, v7}, Lnc8;->K([I[I[I)V

    iget-object v3, v6, Ll22;->d:Ljava/lang/Object;

    check-cast v3, [I

    sget-object v5, Ljb9;->t:[I

    invoke-static {v3, v5, v3}, Lnc8;->K([I[I[I)V

    iget-object v3, v6, Ll22;->b:Ljava/lang/Object;

    check-cast v3, [I

    invoke-static {v3}, Lnc8;->M([I)V

    iget-object v3, v6, Ll22;->c:Ljava/lang/Object;

    check-cast v3, [I

    invoke-static {v3}, Lnc8;->M([I)V

    iget-object v3, v6, Ll22;->d:Ljava/lang/Object;

    check-cast v3, [I

    invoke-static {v3}, Lnc8;->M([I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_b
    const/16 v0, 0x780

    new-array v0, v0, [I

    sput-object v0, Ljb9;->H:[I

    new-array v0, v4, [I

    new-array v3, v4, [I

    new-array v4, v4, [I

    const/4 v5, 0x0

    const/16 v6, 0x60

    const/16 v12, 0x20

    :goto_b
    if-ge v12, v6, :cond_c

    aget-object v7, v2, v12

    iget-object v8, v7, Lkb2;->a:Ljava/lang/Object;

    check-cast v8, [I

    iget-object v9, v7, Lkb2;->c:Ljava/lang/Object;

    check-cast v9, [I

    invoke-static {v8, v9, v8}, Lnc8;->K([I[I[I)V

    iget-object v8, v7, Lkb2;->b:Ljava/lang/Object;

    check-cast v8, [I

    iget-object v9, v7, Lkb2;->c:Ljava/lang/Object;

    check-cast v9, [I

    invoke-static {v8, v9, v8}, Lnc8;->K([I[I[I)V

    iget-object v8, v7, Lkb2;->b:Ljava/lang/Object;

    check-cast v8, [I

    iget-object v9, v7, Lkb2;->a:Ljava/lang/Object;

    check-cast v9, [I

    invoke-static {v8, v9, v3, v0}, Lnc8;->c([I[I[I[I)V

    iget-object v8, v7, Lkb2;->a:Ljava/lang/Object;

    check-cast v8, [I

    iget-object v7, v7, Lkb2;->b:Ljava/lang/Object;

    check-cast v7, [I

    invoke-static {v8, v7, v4}, Lnc8;->K([I[I[I)V

    sget-object v7, Ljb9;->t:[I

    invoke-static {v4, v7, v4}, Lnc8;->K([I[I[I)V

    invoke-static {v0}, Lnc8;->M([I)V

    invoke-static {v3}, Lnc8;->M([I)V

    invoke-static {v4}, Lnc8;->M([I)V

    sget-object v7, Ljb9;->H:[I

    const/4 v8, 0x0

    invoke-static {v8, v5, v0, v7}, Lnc8;->n(II[I[I)V

    add-int/lit8 v7, v5, 0xa

    sget-object v9, Ljb9;->H:[I

    invoke-static {v8, v7, v3, v9}, Lnc8;->n(II[I[I)V

    add-int/lit8 v7, v5, 0x14

    sget-object v9, Ljb9;->H:[I

    invoke-static {v8, v7, v4, v9}, Lnc8;->n(II[I[I)V

    add-int/lit8 v5, v5, 0x1e

    add-int/lit8 v12, v12, 0x1

    goto :goto_b

    :cond_c
    monitor-exit v1

    return-void

    :goto_c
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public static T([B[B)V
    .locals 2

    const/16 v0, 0x20

    const/4 v1, 0x0

    invoke-static {p0, v1, p1, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget-byte p0, p1, v1

    and-int/lit16 p0, p0, 0xf8

    int-to-byte p0, p0

    aput-byte p0, p1, v1

    const/16 p0, 0x1f

    aget-byte v0, p1, p0

    and-int/lit8 v0, v0, 0x7f

    int-to-byte v0, v0

    aput-byte v0, p1, p0

    or-int/lit8 v0, v0, 0x40

    int-to-byte v0, v0

    aput-byte v0, p1, p0

    return-void
.end method

.method public static U(Landroid/os/Parcel;I)Z
    .locals 1

    const/4 v0, 0x4

    invoke-static {p0, p1, v0}, Ljb9;->n0(Landroid/os/Parcel;II)V

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static V(Landroid/os/Parcel;I)I
    .locals 1

    const/4 v0, 0x4

    invoke-static {p0, p1, v0}, Ljb9;->n0(Landroid/os/Parcel;II)V

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p0

    return p0
.end method

.method public static W(Landroid/os/Parcel;I)Ljava/lang/Integer;
    .locals 1

    invoke-static {p0, p1}, Ljb9;->Z(Landroid/os/Parcel;I)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v0, 0x4

    invoke-static {p0, p1, v0}, Ljb9;->o0(Landroid/os/Parcel;II)V

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static X(Landroid/os/Parcel;I)J
    .locals 1

    const/16 v0, 0x8

    invoke-static {p0, p1, v0}, Ljb9;->n0(Landroid/os/Parcel;II)V

    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    move-result-wide p0

    return-wide p0
.end method

.method public static Y(Landroid/os/Parcel;I)Ljava/lang/Long;
    .locals 1

    invoke-static {p0, p1}, Ljb9;->Z(Landroid/os/Parcel;I)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/16 v0, 0x8

    invoke-static {p0, p1, v0}, Ljb9;->o0(Landroid/os/Parcel;II)V

    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public static Z(Landroid/os/Parcel;I)I
    .locals 2

    const/high16 v0, -0x10000

    and-int v1, p1, v0

    if-eq v1, v0, :cond_0

    shr-int/lit8 p0, p1, 0x10

    int-to-char p0, p0

    return p0

    :cond_0
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p0

    return p0
.end method

.method public static a0(Ljava/lang/Throwable;)V
    .locals 1

    instance-of v0, p0, Ljava/lang/VirtualMachineError;

    if-nez v0, :cond_1

    instance-of v0, p0, Ljava/lang/ThreadDeath;

    if-nez v0, :cond_1

    instance-of v0, p0, Ljava/lang/InterruptedException;

    if-nez v0, :cond_1

    instance-of v0, p0, Ljava/lang/ClassCircularityError;

    if-nez v0, :cond_1

    instance-of v0, p0, Ljava/lang/ClassFormatError;

    if-nez v0, :cond_1

    instance-of v0, p0, Ljava/lang/IncompatibleClassChangeError;

    if-nez v0, :cond_1

    instance-of v0, p0, Ljava/lang/BootstrapMethodError;

    if-nez v0, :cond_1

    instance-of v0, p0, Ljava/lang/VerifyError;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    instance-of v0, p0, Ljava/lang/Error;

    if-nez v0, :cond_3

    instance-of v0, p0, Ljava/lang/RuntimeException;

    if-nez v0, :cond_2

    invoke-static {p0}, Ly5;->k(Ljava/lang/Throwable;)V

    return-void

    :cond_2
    check-cast p0, Ljava/lang/RuntimeException;

    throw p0

    :cond_3
    check-cast p0, Ljava/lang/Error;

    throw p0
.end method

.method public static b0([BLas2;)V
    .locals 22

    move-object/from16 v0, p1

    iget-object v1, v0, Las2;->e:Ljava/lang/Object;

    check-cast v1, [I

    iget-object v2, v0, Las2;->d:Ljava/lang/Object;

    check-cast v2, [I

    iget-object v3, v0, Las2;->c:Ljava/io/Serializable;

    check-cast v3, [I

    iget-object v4, v0, Las2;->b:Ljava/lang/Object;

    check-cast v4, [I

    iget-object v5, v0, Las2;->a:Ljava/lang/Object;

    check-cast v5, [I

    invoke-static {}, Ljb9;->S()V

    const/16 v6, 0x8

    new-array v7, v6, [I

    move-object/from16 v8, p0

    invoke-static {v8, v7}, Liz1;->i([B[I)V

    const/4 v8, 0x0

    aget v9, v7, v8

    not-int v9, v9

    sget-object v10, Liz1;->c:[I

    const/4 v11, 0x1

    and-int/2addr v9, v11

    neg-int v9, v9

    int-to-long v12, v9

    const-wide v14, 0xffffffffL

    and-long/2addr v12, v14

    const-wide/16 v16, 0x0

    move v9, v8

    :goto_0
    if-ge v9, v6, :cond_0

    move/from16 p0, v8

    aget v8, v7, v9

    move/from16 v18, v11

    move-wide/from16 v19, v12

    int-to-long v11, v8

    and-long/2addr v11, v14

    aget v8, v10, v9

    int-to-long v14, v8

    and-long v13, v14, v19

    add-long/2addr v11, v13

    add-long v11, v11, v16

    long-to-int v8, v11

    aput v8, v7, v9

    const/16 v8, 0x20

    ushr-long v16, v11, v8

    add-int/lit8 v9, v9, 0x1

    move/from16 v8, p0

    move/from16 v11, v18

    move-wide/from16 v12, v19

    const-wide v14, 0xffffffffL

    goto :goto_0

    :cond_0
    move/from16 p0, v8

    move/from16 v18, v11

    move v8, v6

    move/from16 v9, v18

    :goto_1
    add-int/lit8 v8, v8, -0x1

    if-ltz v8, :cond_1

    aget v10, v7, v8

    ushr-int/lit8 v11, v10, 0x1

    shl-int/lit8 v9, v9, 0x1f

    or-int/2addr v9, v11

    aput v9, v7, v8

    move v9, v10

    goto :goto_1

    :cond_1
    move/from16 v8, p0

    :goto_2
    const/4 v9, 0x7

    if-ge v8, v6, :cond_2

    aget v10, v7, v8

    const v11, 0xaa00aa

    invoke-static {v10, v11, v9}, Lw13;->d(III)I

    move-result v9

    const v10, 0xcccc

    const/16 v11, 0xe

    invoke-static {v9, v10, v11}, Lw13;->d(III)I

    move-result v9

    const v10, 0xf000f0

    const/4 v11, 0x4

    invoke-static {v9, v10, v11}, Lw13;->d(III)I

    move-result v9

    const v10, 0xff00

    invoke-static {v9, v10, v6}, Lw13;->d(III)I

    move-result v9

    aput v9, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_2
    const/16 v8, 0xa

    new-array v10, v8, [I

    new-array v11, v8, [I

    new-array v12, v8, [I

    new-array v13, v8, [I

    move/from16 v14, p0

    :goto_3
    if-ge v14, v8, :cond_3

    aput p0, v5, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_3

    :cond_3
    invoke-static {v4}, Lnc8;->T([I)V

    invoke-static {v3}, Lnc8;->T([I)V

    move/from16 v14, p0

    :goto_4
    if-ge v14, v8, :cond_4

    aput p0, v2, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    :cond_4
    invoke-static {v1}, Lnc8;->T([I)V

    const/16 v8, 0x1c

    move/from16 v14, p0

    :goto_5
    move/from16 v15, p0

    :goto_6
    if-ge v15, v6, :cond_6

    aget v16, v7, v15

    ushr-int v16, v16, v8

    ushr-int/lit8 v17, v16, 0x3

    move/from16 v19, v9

    and-int/lit8 v9, v17, 0x1

    neg-int v6, v9

    xor-int v6, v16, v6

    and-int/lit8 v6, v6, 0x7

    mul-int/lit16 v0, v15, 0xf0

    move/from16 v16, v6

    move-object/from16 v17, v7

    move/from16 v6, p0

    :goto_7
    const/16 v7, 0x8

    if-ge v6, v7, :cond_5

    xor-int v20, v6, v16

    add-int/lit8 v20, v20, -0x1

    shr-int/lit8 v7, v20, 0x1f

    move/from16 v20, v6

    sget-object v6, Ljb9;->H:[I

    invoke-static {v7, v0, v6, v10}, Lnc8;->j(II[I[I)V

    add-int/lit8 v6, v0, 0xa

    move/from16 v21, v0

    sget-object v0, Ljb9;->H:[I

    invoke-static {v7, v6, v0, v11}, Lnc8;->j(II[I[I)V

    add-int/lit8 v0, v21, 0x14

    sget-object v6, Ljb9;->H:[I

    invoke-static {v7, v0, v6, v12}, Lnc8;->j(II[I[I)V

    add-int/lit8 v0, v21, 0x1e

    add-int/lit8 v6, v20, 0x1

    goto :goto_7

    :cond_5
    xor-int v0, v14, v9

    invoke-static {v5, v0}, Lnc8;->k([II)V

    invoke-static {v2, v0}, Lnc8;->k([II)V

    invoke-static {v4, v5, v4, v5}, Lnc8;->c([I[I[I[I)V

    invoke-static {v5, v10, v5}, Lnc8;->K([I[I[I)V

    invoke-static {v4, v11, v4}, Lnc8;->K([I[I[I)V

    invoke-static {v2, v1, v13}, Lnc8;->K([I[I[I)V

    invoke-static {v13, v12, v13}, Lnc8;->K([I[I[I)V

    invoke-static {v4, v5, v1, v2}, Lnc8;->c([I[I[I[I)V

    invoke-static {v3, v13, v4, v5}, Lnc8;->c([I[I[I[I)V

    invoke-static {v5, v4, v3}, Lnc8;->K([I[I[I)V

    invoke-static {v5, v2, v5}, Lnc8;->K([I[I[I)V

    invoke-static {v4, v1, v4}, Lnc8;->K([I[I[I)V

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p1

    move v14, v9

    move-object/from16 v7, v17

    move/from16 v9, v19

    const/16 v6, 0x8

    goto :goto_6

    :cond_6
    move-object/from16 v17, v7

    move/from16 v19, v9

    add-int/lit8 v8, v8, -0x4

    if-gez v8, :cond_7

    invoke-static {v5, v14}, Lnc8;->k([II)V

    invoke-static {v2, v14}, Lnc8;->k([II)V

    return-void

    :cond_7
    invoke-static/range {p1 .. p1}, Ljb9;->Q(Las2;)V

    move-object/from16 v0, p1

    move-object/from16 v7, v17

    move/from16 v9, v19

    const/16 v6, 0x8

    goto/16 :goto_5
.end method

.method public static c0(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, "null"

    return-object p0

    :cond_0
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_1

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_2

    :try_start_0
    check-cast p0, Ljava/lang/Number;

    invoke-static {p0}, Lorg/json/JSONObject;->numberToString(Ljava/lang/Number;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Could not serialize number"

    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_2
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_4

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "true"

    return-object p0

    :cond_3
    const-string p0, "false"

    return-object p0

    :cond_4
    :try_start_1
    new-instance v0, Lorg/json/JSONStringer;

    invoke-direct {v0}, Lorg/json/JSONStringer;-><init>()V

    invoke-static {p0, v0}, Ljb9;->d0(Ljava/lang/Object;Lorg/json/JSONStringer;)V

    invoke-virtual {v0}, Lorg/json/JSONStringer;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    return-object p0

    :catch_1
    move-exception p0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Failed to serialize JSON"

    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static d0(Ljava/lang/Object;Lorg/json/JSONStringer;)V
    .locals 2

    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lorg/json/JSONStringer;->object()Lorg/json/JSONStringer;

    check-cast p0, Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1}, Ljb9;->d0(Ljava/lang/Object;Lorg/json/JSONStringer;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lorg/json/JSONStringer;->endObject()Lorg/json/JSONStringer;

    return-void

    :cond_1
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_3

    check-cast p0, Ljava/util/Collection;

    invoke-virtual {p1}, Lorg/json/JSONStringer;->array()Lorg/json/JSONStringer;

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1}, Ljb9;->d0(Ljava/lang/Object;Lorg/json/JSONStringer;)V

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lorg/json/JSONStringer;->endArray()Lorg/json/JSONStringer;

    return-void

    :cond_3
    invoke-virtual {p1, p0}, Lorg/json/JSONStringer;->value(Ljava/lang/Object;)Lorg/json/JSONStringer;

    return-void
.end method

.method public static e(I[I[I)I
    .locals 10

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0xe

    if-ge v2, v3, :cond_0

    aget v3, p1, v2

    int-to-long v3, v3

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    add-int v7, p0, v2

    aget v8, p2, v7

    int-to-long v8, v8

    and-long/2addr v5, v8

    add-long/2addr v3, v5

    add-long/2addr v3, v0

    long-to-int v0, v3

    aput v0, p2, v7

    const/16 v0, 0x20

    ushr-long v0, v3, v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    long-to-int p0, v0

    return p0
.end method

.method public static e0(Landroid/os/Parcel;I)V
    .locals 1

    invoke-static {p0, p1}, Ljb9;->Z(Landroid/os/Parcel;I)I

    move-result p1

    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method

.method public static f([II)V
    .locals 6

    int-to-long v0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    const/16 p1, 0x15

    aget v4, p0, p1

    int-to-long v4, v4

    and-long/2addr v2, v4

    add-long/2addr v0, v2

    long-to-int v2, v0

    aput v2, p0, p1

    const/16 p1, 0x20

    ushr-long/2addr v0, p1

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    const/16 p1, 0x16

    :goto_0
    const/16 v0, 0x1c

    if-ge p1, v0, :cond_2

    aget v0, p0, p1

    add-int/lit8 v0, v0, 0x1

    aput v0, p0, p1

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public static f0(Lsa1;)V
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lmp6;->a:Lmp6;

    invoke-static {}, Lmp6;->f()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lorg/swiftapps/swiftbackup/common/Const;->N(Lil0;)V

    return-void

    :cond_0
    sget-object v0, Lorg/swiftapps/swiftbackup/common/V;->INSTANCE:Lorg/swiftapps/swiftbackup/common/V;

    invoke-virtual {v0}, Lorg/swiftapps/swiftbackup/common/V;->getA()Z

    move-result v0

    if-nez v0, :cond_1

    sget v0, Lorg/swiftapps/swiftbackup/premium/PremiumActivity;->V:I

    invoke-static {p0}, Lrs9;->u(Lk28;)V

    return-void

    :cond_1
    const-class v0, Lorg/swiftapps/swiftbackup/appconfigs/list/ConfigListActivity;

    invoke-static {p0, v0}, Lai8;->q(Landroid/content/Context;Ljava/lang/Class;)V

    return-void
.end method

.method public static g0(Landroid/app/Activity;ILjava/lang/String;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lorg/swiftapps/swiftbackup/settings/SettingsDetailActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "category"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "category_title"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static h(Ljava/lang/String;Z)V
    .locals 0

    if-eqz p1, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lc6;->f(Ljava/lang/String;)V

    return-void
.end method

.method public static h0(I[I[I)I
    .locals 10

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0xe

    if-ge v2, v3, :cond_0

    add-int v3, p0, v2

    aget v4, p2, v3

    int-to-long v4, v4

    const-wide v6, 0xffffffffL

    and-long/2addr v4, v6

    aget v8, p1, v2

    int-to-long v8, v8

    and-long/2addr v6, v8

    sub-long/2addr v4, v6

    add-long/2addr v4, v0

    long-to-int v0, v4

    aput v0, p2, v3

    const/16 v0, 0x20

    shr-long v0, v4, v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    long-to-int p0, v0

    return p0
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Ljb9;->j(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    invoke-static {p1, p0}, Ljb9;->h(Ljava/lang/String;Z)V

    return-void
.end method

.method public static i0(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    instance-of v0, p0, Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    check-cast p0, Lorg/json/JSONObject;

    invoke-static {p0}, Ljb9;->j0(Lorg/json/JSONObject;)Ljava/util/HashMap;

    move-result-object p0

    return-object p0

    :cond_0
    instance-of v0, p0, Lorg/json/JSONArray;

    if-eqz v0, :cond_2

    check-cast p0, Lorg/json/JSONArray;

    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljb9;->i0(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 p0, 0x0

    :cond_3
    return-object p0
.end method

.method public static j(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lf6;->n(Ljava/lang/String;)V

    return-void
.end method

.method public static j0(Lorg/json/JSONObject;)Ljava/util/HashMap;
    .locals 4

    new-instance v0, Ljava/util/HashMap;

    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljb9;->i0(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static k(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    invoke-static {p0, p1}, Ljb9;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static k0(Landroid/os/Parcel;)I
    .locals 5

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {p0, v0}, Ljb9;->Z(Landroid/os/Parcel;I)I

    move-result v1

    int-to-char v2, v0

    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    const/16 v4, 0x4f45

    if-ne v2, v4, :cond_1

    add-int/2addr v1, v3

    if-lt v1, v3, :cond_0

    invoke-virtual {p0}, Landroid/os/Parcel;->dataSize()I

    move-result v0

    if-gt v1, v0, :cond_0

    return v1

    :cond_0
    new-instance v0, Lhp5;

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v2, v2, 0x20

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v2, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "Size read is invalid start="

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " end="

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lhp5;-><init>(Ljava/lang/String;Landroid/os/Parcel;)V

    throw v0

    :cond_1
    new-instance v1, Lhp5;

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Expected object header. Got 0x"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, p0}, Lhp5;-><init>(Ljava/lang/String;Landroid/os/Parcel;)V

    throw v1
.end method

.method public static l(Landroid/content/Context;)Lhq3;
    .locals 13

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/16 v2, 0x8

    if-lt v0, v1, :cond_0

    new-instance v0, Lfe2;

    invoke-direct {v0, v2}, Lcz4;-><init>(I)V

    goto :goto_0

    :cond_0
    new-instance v0, Lcz4;

    invoke-direct {v0, v2}, Lcz4;-><init>(I)V

    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "Package manager required to locate emoji font provider"

    invoke-static {v1, v2}, Lyc9;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Landroid/content/Intent;

    const-string v3, "androidx.content.action.LOAD_EMOJI_FONT"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->queryIntentContentProviders(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    iget-object v4, v4, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    if-eqz v4, :cond_1

    iget-object v6, v4, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v6, :cond_1

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v7, 0x1

    and-int/2addr v6, v7

    if-ne v6, v7, :cond_1

    goto :goto_1

    :cond_2
    move-object v4, v5

    :goto_1
    if-nez v4, :cond_3

    :goto_2
    move-object v6, v5

    goto :goto_4

    :cond_3
    :try_start_0
    iget-object v7, v4, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    iget-object v8, v4, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1, v8}, Lcz4;->e(Landroid/content/pm/PackageManager;Ljava/lang/String;)[Landroid/content/pm/Signature;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    array-length v2, v0

    :goto_3
    if-ge v3, v2, :cond_4

    aget-object v4, v0, v3

    invoke-virtual {v4}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_4
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    new-instance v6, Lfq3;

    const-string v9, "emojicompat-emoji-font"

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v6 .. v12}, Lfq3;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    const-string v1, "emoji2.text.DefaultEmojiConfig"

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2

    :goto_4
    if-nez v6, :cond_5

    goto :goto_5

    :cond_5
    new-instance v5, Lhq3;

    new-instance v0, Lgq3;

    invoke-direct {v0, p0, v6}, Lgq3;-><init>(Landroid/content/Context;Lfq3;)V

    invoke-direct {v5, v0}, Lgu2;-><init>(Lju2;)V

    :goto_5
    return-object v5
.end method

.method public static l0(Landroid/content/Context;Ljava/util/concurrent/Executor;Lx76;Z)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v5, p2

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    new-instance v0, Ljava/io/File;

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v8, 0x7

    const/4 v9, 0x0

    :try_start_0
    invoke-virtual {v0, v2, v9}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v10
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_12

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v11

    const-string v3, "ProfileInstaller"

    const/4 v12, 0x0

    if-nez p3, :cond_4

    new-instance v0, Ljava/io/File;

    const-string v7, "profileinstaller_profileWrittenFor_lastUpdateTime.dat"

    invoke-direct {v0, v11, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_0

    :catch_0
    move v0, v9

    goto :goto_2

    :cond_0
    :try_start_1
    new-instance v7, Ljava/io/DataInputStream;

    new-instance v14, Ljava/io/FileInputStream;

    invoke-direct {v14, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v7, v14}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    invoke-virtual {v7}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v14
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    move-wide/from16 v16, v14

    iget-wide v13, v10, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    cmp-long v0, v16, v13

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v9

    :goto_0
    if-eqz v0, :cond_2

    const/4 v7, 0x2

    invoke-interface {v5, v7, v12}, Lx76;->k(ILjava/lang/Object;)V

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v13, v0

    :try_start_4
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {v13, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v13
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    :cond_2
    :goto_2
    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Skipping profile installation for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1, v9}, La86;->c(Landroid/content/Context;Z)V

    goto/16 :goto_36

    :cond_4
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "Installing profile for "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v13, Lyc9;->l:[B

    new-instance v7, Ljava/io/File;

    new-instance v0, Ljava/io/File;

    const-string v3, "/data/misc/profiles/cur/0"

    invoke-direct {v0, v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "primary.prof"

    invoke-direct {v7, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Lsk2;

    const-string v0, "dexopt/baseline.prof"

    move-object v3, v4

    move-object/from16 v4, p1

    invoke-direct/range {v2 .. v7}, Lsk2;-><init>(Landroid/content/res/AssetManager;Ljava/util/concurrent/Executor;Lx76;Ljava/lang/String;Ljava/io/File;)V

    iget-object v4, v2, Lsk2;->c:[B

    if-nez v4, :cond_5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x3

    invoke-virtual {v2, v3, v0}, Lsk2;->b(ILjava/io/Serializable;)V

    :goto_4
    const/4 v7, 0x1

    goto/16 :goto_33

    :cond_5
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v6

    const/4 v14, 0x4

    if-eqz v6, :cond_7

    invoke-virtual {v7}, Ljava/io/File;->canWrite()Z

    move-result v6

    if-nez v6, :cond_6

    invoke-virtual {v2, v14, v12}, Lsk2;->b(ILjava/io/Serializable;)V

    goto :goto_4

    :cond_6
    const/4 v6, 0x1

    goto :goto_5

    :cond_7
    :try_start_6
    invoke-virtual {v7}, Ljava/io/File;->createNewFile()Z

    move-result v6

    if-nez v6, :cond_6

    invoke-virtual {v2, v14, v12}, Lsk2;->b(ILjava/io/Serializable;)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_4

    :catch_1
    const/4 v7, 0x1

    goto/16 :goto_32

    :goto_5
    iput-boolean v6, v2, Lsk2;->f:Z

    const/4 v6, 0x6

    :try_start_7
    invoke-virtual {v2, v3, v0}, Lsk2;->a(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v0
    :try_end_7
    .catch Ljava/io/FileNotFoundException; {:try_start_7 .. :try_end_7} :catch_3
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2

    move-object v7, v0

    goto :goto_7

    :catch_2
    move-exception v0

    invoke-interface {v5, v8, v0}, Lx76;->k(ILjava/lang/Object;)V

    goto :goto_6

    :catch_3
    move-exception v0

    invoke-interface {v5, v6, v0}, Lx76;->k(ILjava/lang/Object;)V

    :goto_6
    move-object v7, v12

    :goto_7
    const-string v15, "Invalid magic"

    const/16 v6, 0x8

    if-eqz v7, :cond_9

    :try_start_8
    invoke-static {v7, v14}, Lms8;->F(Ljava/io/InputStream;I)[B

    move-result-object v0

    invoke-static {v13, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-static {v7, v14}, Lms8;->F(Ljava/io/InputStream;I)[B

    move-result-object v0

    iget-object v9, v2, Lsk2;->e:Ljava/lang/String;

    invoke-static {v7, v0, v9}, Lyc9;->a0(Ljava/io/FileInputStream;[BLjava/lang/String;)[Ltk2;

    move-result-object v9
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_6
    .catch Ljava/lang/IllegalStateException; {:try_start_8 .. :try_end_8} :catch_5
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :try_start_9
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_4

    goto :goto_c

    :catch_4
    move-exception v0

    invoke-interface {v5, v8, v0}, Lx76;->k(ILjava/lang/Object;)V

    goto :goto_c

    :catchall_2
    move-exception v0

    move-object v1, v0

    goto :goto_d

    :catch_5
    move-exception v0

    goto :goto_8

    :catch_6
    move-exception v0

    goto :goto_a

    :cond_8
    :try_start_a
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v15}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_6
    .catch Ljava/lang/IllegalStateException; {:try_start_a .. :try_end_a} :catch_5
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :goto_8
    :try_start_b
    invoke-interface {v5, v6, v0}, Lx76;->k(ILjava/lang/Object;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    :goto_9
    :try_start_c
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_7

    goto :goto_b

    :catch_7
    move-exception v0

    invoke-interface {v5, v8, v0}, Lx76;->k(ILjava/lang/Object;)V

    goto :goto_b

    :goto_a
    :try_start_d
    invoke-interface {v5, v8, v0}, Lx76;->k(ILjava/lang/Object;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    goto :goto_9

    :goto_b
    move-object v9, v12

    :goto_c
    iput-object v9, v2, Lsk2;->g:[Ltk2;

    goto :goto_f

    :goto_d
    :try_start_e
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_8

    goto :goto_e

    :catch_8
    move-exception v0

    invoke-interface {v5, v8, v0}, Lx76;->k(ILjava/lang/Object;)V

    :goto_e
    throw v1

    :cond_9
    :goto_f
    iget-object v0, v2, Lsk2;->g:[Ltk2;

    if-eqz v0, :cond_d

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x1f

    if-lt v7, v9, :cond_d

    :try_start_f
    const-string v7, "dexopt/baseline.profm"

    invoke-virtual {v2, v3, v7}, Lsk2;->a(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v3
    :try_end_f
    .catch Ljava/io/FileNotFoundException; {:try_start_f .. :try_end_f} :catch_b
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_f .. :try_end_f} :catch_9

    if-eqz v3, :cond_b

    :try_start_10
    sget-object v7, Lyc9;->m:[B

    invoke-static {v3, v14}, Lms8;->F(Ljava/io/InputStream;I)[B

    move-result-object v9

    invoke-static {v7, v9}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-static {v3, v14}, Lms8;->F(Ljava/io/InputStream;I)[B

    move-result-object v7

    invoke-static {v3, v7, v4, v0}, Lyc9;->X(Ljava/io/FileInputStream;[B[B[Ltk2;)[Ltk2;

    move-result-object v0

    iput-object v0, v2, Lsk2;->g:[Ltk2;
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    :try_start_11
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catch Ljava/io/FileNotFoundException; {:try_start_11 .. :try_end_11} :catch_b
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_11 .. :try_end_11} :catch_9

    move-object v0, v2

    goto :goto_16

    :catch_9
    move-exception v0

    goto :goto_12

    :catch_a
    move-exception v0

    goto :goto_13

    :catch_b
    move-exception v0

    goto :goto_14

    :catchall_3
    move-exception v0

    move-object v4, v0

    goto :goto_10

    :cond_a
    :try_start_12
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v15}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    :goto_10
    :try_start_13
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_4

    goto :goto_11

    :catchall_4
    move-exception v0

    :try_start_14
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_11
    throw v4

    :cond_b
    if-eqz v3, :cond_c

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_14
    .catch Ljava/io/FileNotFoundException; {:try_start_14 .. :try_end_14} :catch_b
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_14 .. :try_end_14} :catch_9

    goto :goto_15

    :goto_12
    iput-object v12, v2, Lsk2;->g:[Ltk2;

    invoke-interface {v5, v6, v0}, Lx76;->k(ILjava/lang/Object;)V

    goto :goto_15

    :goto_13
    invoke-interface {v5, v8, v0}, Lx76;->k(ILjava/lang/Object;)V

    goto :goto_15

    :goto_14
    const/16 v3, 0x9

    invoke-interface {v5, v3, v0}, Lx76;->k(ILjava/lang/Object;)V

    :cond_c
    :goto_15
    move-object v0, v12

    :goto_16
    if-eqz v0, :cond_d

    move-object v2, v0

    :cond_d
    iget-object v3, v2, Lsk2;->b:Lx76;

    iget-object v0, v2, Lsk2;->g:[Ltk2;

    iget-object v4, v2, Lsk2;->c:[B

    const-string v5, "This device doesn\'t support aot. Did you call deviceSupportsAotProfile()?"

    if-eqz v0, :cond_11

    if-nez v4, :cond_e

    goto :goto_1c

    :cond_e
    iget-boolean v7, v2, Lsk2;->f:Z

    if-eqz v7, :cond_10

    :try_start_15
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_d
    .catch Ljava/lang/IllegalStateException; {:try_start_15 .. :try_end_15} :catch_c

    :try_start_16
    invoke-virtual {v7, v13}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v7, v4}, Ljava/io/OutputStream;->write([B)V

    invoke-static {v7, v4, v0}, Lyc9;->j0(Ljava/io/ByteArrayOutputStream;[B[Ltk2;)Z

    move-result v0

    if-nez v0, :cond_f

    const/4 v0, 0x5

    invoke-interface {v3, v0, v12}, Lx76;->k(ILjava/lang/Object;)V

    iput-object v12, v2, Lsk2;->g:[Ltk2;
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_5

    :try_start_17
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_d
    .catch Ljava/lang/IllegalStateException; {:try_start_17 .. :try_end_17} :catch_c

    goto :goto_1c

    :catch_c
    move-exception v0

    goto :goto_19

    :catch_d
    move-exception v0

    goto :goto_1a

    :catchall_5
    move-exception v0

    move-object v4, v0

    goto :goto_17

    :cond_f
    :try_start_18
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iput-object v0, v2, Lsk2;->h:[B
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_5

    :try_start_19
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_19} :catch_d
    .catch Ljava/lang/IllegalStateException; {:try_start_19 .. :try_end_19} :catch_c

    goto :goto_1b

    :goto_17
    :try_start_1a
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_6

    goto :goto_18

    :catchall_6
    move-exception v0

    :try_start_1b
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_18
    throw v4
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1b} :catch_d
    .catch Ljava/lang/IllegalStateException; {:try_start_1b .. :try_end_1b} :catch_c

    :goto_19
    invoke-interface {v3, v6, v0}, Lx76;->k(ILjava/lang/Object;)V

    goto :goto_1b

    :goto_1a
    invoke-interface {v3, v8, v0}, Lx76;->k(ILjava/lang/Object;)V

    :goto_1b
    iput-object v12, v2, Lsk2;->g:[Ltk2;

    goto :goto_1c

    :cond_10
    invoke-static {v5}, Ll0;->e(Ljava/lang/String;)V

    return-void

    :cond_11
    :goto_1c
    iget-object v0, v2, Lsk2;->h:[B

    if-nez v0, :cond_12

    const/4 v6, 0x0

    const/4 v7, 0x1

    goto/16 :goto_30

    :cond_12
    iget-boolean v3, v2, Lsk2;->f:Z

    if-eqz v3, :cond_18

    :try_start_1c
    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_1c
    .catch Ljava/io/FileNotFoundException; {:try_start_1c .. :try_end_1c} :catch_11
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_1c} :catch_10
    .catchall {:try_start_1c .. :try_end_1c} :catchall_7

    :try_start_1d
    new-instance v4, Ljava/io/FileOutputStream;

    iget-object v0, v2, Lsk2;->d:Ljava/io/File;

    invoke-direct {v4, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_12

    :try_start_1e
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v5
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_10

    :try_start_1f
    invoke-virtual {v5}, Ljava/nio/channels/FileChannel;->tryLock()Ljava/nio/channels/FileLock;

    move-result-object v6
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_e

    if-eqz v6, :cond_14

    :try_start_20
    invoke-virtual {v6}, Ljava/nio/channels/FileLock;->isValid()Z

    move-result v0

    if-eqz v0, :cond_14

    const/16 v0, 0x200

    new-array v0, v0, [B

    :goto_1d
    invoke-virtual {v3, v0}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_13

    const/4 v9, 0x0

    invoke-virtual {v4, v0, v9, v7}, Ljava/io/OutputStream;->write([BII)V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_c

    goto :goto_1d

    :cond_13
    const/4 v7, 0x1

    :try_start_21
    invoke-virtual {v2, v7, v12}, Lsk2;->b(ILjava/io/Serializable;)V
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_b

    :try_start_22
    invoke-virtual {v6}, Ljava/nio/channels/FileLock;->close()V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_a

    :try_start_23
    invoke-virtual {v5}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_9

    :try_start_24
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_8

    :try_start_25
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_25
    .catch Ljava/io/FileNotFoundException; {:try_start_25 .. :try_end_25} :catch_f
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_25} :catch_e
    .catchall {:try_start_25 .. :try_end_25} :catchall_7

    iput-object v12, v2, Lsk2;->h:[B

    iput-object v12, v2, Lsk2;->g:[Ltk2;

    move v6, v7

    goto/16 :goto_30

    :catchall_7
    move-exception v0

    goto/16 :goto_31

    :catch_e
    move-exception v0

    goto/16 :goto_2c

    :catch_f
    move-exception v0

    :goto_1e
    const/4 v3, 0x6

    goto/16 :goto_2e

    :catchall_8
    move-exception v0

    :goto_1f
    move-object v4, v0

    goto :goto_2a

    :catchall_9
    move-exception v0

    :goto_20
    move-object v5, v0

    goto :goto_28

    :catchall_a
    move-exception v0

    :goto_21
    move-object v6, v0

    goto :goto_26

    :catchall_b
    move-exception v0

    :goto_22
    move-object v9, v0

    goto :goto_24

    :cond_14
    const/4 v7, 0x1

    goto :goto_23

    :catchall_c
    move-exception v0

    const/4 v7, 0x1

    goto :goto_22

    :goto_23
    :try_start_26
    new-instance v0, Ljava/io/IOException;

    const-string v9, "Unable to acquire a lock on the underlying file channel."

    invoke-direct {v0, v9}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_b

    :goto_24
    if-eqz v6, :cond_15

    :try_start_27
    invoke-virtual {v6}, Ljava/nio/channels/FileLock;->close()V
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_d

    goto :goto_25

    :catchall_d
    move-exception v0

    :try_start_28
    invoke-virtual {v9, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_15
    :goto_25
    throw v9
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_a

    :catchall_e
    move-exception v0

    const/4 v7, 0x1

    goto :goto_21

    :goto_26
    if-eqz v5, :cond_16

    :try_start_29
    invoke-virtual {v5}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_f

    goto :goto_27

    :catchall_f
    move-exception v0

    :try_start_2a
    invoke-virtual {v6, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_16
    :goto_27
    throw v6
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_9

    :catchall_10
    move-exception v0

    const/4 v7, 0x1

    goto :goto_20

    :goto_28
    :try_start_2b
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_11

    goto :goto_29

    :catchall_11
    move-exception v0

    :try_start_2c
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_29
    throw v5
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_8

    :catchall_12
    move-exception v0

    const/4 v7, 0x1

    goto :goto_1f

    :goto_2a
    :try_start_2d
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_2d
    .catchall {:try_start_2d .. :try_end_2d} :catchall_13

    goto :goto_2b

    :catchall_13
    move-exception v0

    :try_start_2e
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2b
    throw v4
    :try_end_2e
    .catch Ljava/io/FileNotFoundException; {:try_start_2e .. :try_end_2e} :catch_f
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_2e} :catch_e
    .catchall {:try_start_2e .. :try_end_2e} :catchall_7

    :catch_10
    move-exception v0

    const/4 v7, 0x1

    goto :goto_2c

    :catch_11
    move-exception v0

    const/4 v7, 0x1

    goto :goto_1e

    :goto_2c
    :try_start_2f
    invoke-virtual {v2, v8, v0}, Lsk2;->b(ILjava/io/Serializable;)V
    :try_end_2f
    .catchall {:try_start_2f .. :try_end_2f} :catchall_7

    :goto_2d
    iput-object v12, v2, Lsk2;->h:[B

    iput-object v12, v2, Lsk2;->g:[Ltk2;

    goto :goto_2f

    :goto_2e
    :try_start_30
    invoke-virtual {v2, v3, v0}, Lsk2;->b(ILjava/io/Serializable;)V
    :try_end_30
    .catchall {:try_start_30 .. :try_end_30} :catchall_7

    goto :goto_2d

    :goto_2f
    const/4 v6, 0x0

    :goto_30
    if-eqz v6, :cond_17

    invoke-static {v10, v11}, Ljb9;->I(Landroid/content/pm/PackageInfo;Ljava/io/File;)V

    :cond_17
    move v9, v6

    goto :goto_34

    :goto_31
    iput-object v12, v2, Lsk2;->h:[B

    iput-object v12, v2, Lsk2;->g:[Ltk2;

    throw v0

    :cond_18
    invoke-static {v5}, Ll0;->e(Ljava/lang/String;)V

    return-void

    :goto_32
    invoke-virtual {v2, v14, v12}, Lsk2;->b(ILjava/io/Serializable;)V

    :goto_33
    const/4 v9, 0x0

    :goto_34
    if-eqz v9, :cond_19

    if-eqz p3, :cond_19

    move v9, v7

    goto :goto_35

    :cond_19
    const/4 v9, 0x0

    :goto_35
    invoke-static {v1, v9}, La86;->c(Landroid/content/Context;Z)V

    :goto_36
    return-void

    :catch_12
    move-exception v0

    invoke-interface {v5, v8, v0}, Lx76;->k(ILjava/lang/Object;)V

    const/4 v9, 0x0

    invoke-static {v1, v9}, La86;->c(Landroid/content/Context;Z)V

    return-void
.end method

.method public static m(Landroid/os/Parcel;I)Landroid/os/Bundle;
    .locals 2

    invoke-static {p0, p1}, Ljb9;->Z(Landroid/os/Parcel;I)I

    move-result p1

    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Landroid/os/Parcel;->readBundle()Landroid/os/Bundle;

    move-result-object v1

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-object v1
.end method

.method public static m0(II)I
    .locals 1

    if-ltz p1, :cond_3

    if-gt p1, p0, :cond_0

    return p0

    :cond_0
    shr-int/lit8 v0, p0, 0x1

    add-int/2addr p0, v0

    add-int/lit8 p0, p0, 0x1

    if-ge p0, p1, :cond_1

    add-int/lit8 p1, p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result p0

    shl-int/lit8 p0, p0, 0x1

    :cond_1
    if-gez p0, :cond_2

    const p0, 0x7fffffff

    :cond_2
    return p0

    :cond_3
    const-string p0, "cannot store more than Integer.MAX_VALUE elements"

    invoke-static {p0}, Lc6;->f(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static n(Landroid/os/Parcel;I)[B
    .locals 2

    invoke-static {p0, p1}, Ljb9;->Z(Landroid/os/Parcel;I)I

    move-result p1

    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-object v1
.end method

.method public static n0(Landroid/os/Parcel;II)V
    .locals 5

    invoke-static {p0, p1}, Ljb9;->Z(Landroid/os/Parcel;I)I

    move-result p1

    if-ne p1, p2, :cond_0

    return-void

    :cond_0
    new-instance v0, Lhp5;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v2, v2, 0x13

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v3, v2

    new-instance v2, Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v3, "Expected size "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " got "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " (0x"

    const-string p2, ")"

    invoke-static {v2, p1, v1, p2}, Leq3;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Lhp5;-><init>(Ljava/lang/String;Landroid/os/Parcel;)V

    throw v0
.end method

.method public static o(Ljava/lang/String;Ljava/lang/String;)Lwv3;
    .locals 5

    :try_start_0
    new-instance v0, Lvw3;

    new-instance v1, Lcg4;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lcg4;-><init>(I)V

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3}, Lvw3;-><init>(Lzn2;Ljava/lang/String;)V

    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_ABORT_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    new-instance v1, Lt2;

    invoke-direct {v1, v3}, Lt2;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_0
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_CONSTRAINT_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Lat1;

    invoke-direct {v1}, Lat1;-><init>()V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_1
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_DATA_CLONE_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Lja2;

    invoke-direct {v1, v3}, Lja2;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_2
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_DATA_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v4, 0x1

    if-eqz v1, :cond_3

    new-instance v1, Lt2;

    invoke-direct {v1, v4}, Lt2;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_3
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_ENCODING_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Lew2;

    invoke-direct {v1, v3}, Lew2;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_4
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_HIERARCHY_REQUEST_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance v1, Lr44;

    invoke-direct {v1, v3}, Lr44;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_5
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_IN_USE_ATTRIBUTE_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    new-instance v1, Ldb4;

    invoke-direct {v1, v3}, Ldb4;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_6
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_INVALID_CHARACTER_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    new-instance v1, Lxf4;

    invoke-direct {v1, v3}, Lxf4;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_7
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_INVALID_MODIFICATION_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    new-instance v1, Lew2;

    invoke-direct {v1, v4}, Lew2;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_8
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_INVALID_NODE_TYPE_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    new-instance v1, Lcg4;

    invoke-direct {v1, v3}, Lcg4;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_9
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_INVALID_STATE_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    new-instance v1, Lig4;

    invoke-direct {v1, v3}, Lig4;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_a
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_NAMESPACE_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    new-instance v1, Lcg4;

    invoke-direct {v1, v4}, Lcg4;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_b
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_NETWORK_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    new-instance v1, Lr44;

    invoke-direct {v1, v4}, Lr44;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_c
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_NO_MODIFICATION_ALLOWED_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    new-instance v1, Lt2;

    invoke-direct {v1, v2}, Lt2;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_d
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_NOT_ALLOWED_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    new-instance v1, Lig4;

    invoke-direct {v1, v4}, Lig4;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_e
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_NOT_FOUND_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    new-instance v1, Ldb4;

    invoke-direct {v1, v4}, Ldb4;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_f
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_NOT_READABLE_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    new-instance v1, Ljo5;

    invoke-direct {v1, v3}, Ljo5;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_10
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_NOT_SUPPORTED_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    new-instance v1, Lja2;

    invoke-direct {v1, v4}, Lja2;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_11
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_OPERATION_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    new-instance v1, Ljo5;

    invoke-direct {v1, v4}, Ljo5;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_12
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_OPT_OUT_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    new-instance v1, Lja2;

    invoke-direct {v1, v2}, Lja2;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_13
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_QUOTA_EXCEEDED_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    new-instance v1, Ljo5;

    invoke-direct {v1, v2}, Ljo5;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_14
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_READ_ONLY_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    new-instance v1, Lig4;

    invoke-direct {v1, v2}, Lig4;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto/16 :goto_0

    :cond_15
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_SECURITY_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    new-instance v1, Lxf4;

    invoke-direct {v1, v4}, Lxf4;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto :goto_0

    :cond_16
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_SYNTAX_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    new-instance v1, Lhv7;

    invoke-direct {v1, v3}, Lhv7;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto :goto_0

    :cond_17
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_TIMEOUT_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    new-instance v1, Lew2;

    invoke-direct {v1, v2}, Lew2;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto :goto_0

    :cond_18
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_TRANSACTION_INACTIVE_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    new-instance v1, Ldb4;

    invoke-direct {v1, v2}, Ldb4;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto :goto_0

    :cond_19
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_UNKNOWN_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    new-instance v1, Lcg4;

    invoke-direct {v1, v2}, Lcg4;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto :goto_0

    :cond_1a
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_VERSION_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    new-instance v1, Ldb4;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Ldb4;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    goto :goto_0

    :cond_1b
    const-string v1, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION/androidx.credentials.TYPE_WRONG_DOCUMENT_ERROR"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    new-instance v1, Lhv7;

    invoke-direct {v1, v4}, Lhv7;-><init>(I)V

    invoke-static {v1, p1, v0}, Lod2;->a(Lzn2;Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/Exception;

    move-result-object v0

    :goto_0
    check-cast v0, Lwv3;

    return-object v0

    :cond_1c
    new-instance v0, Lfs3;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    throw v0
    :try_end_0
    .catch Lfs3; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    new-instance v0, Lvv3;

    invoke-direct {v0, p1, p0}, Lvv3;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    return-object v0
.end method

.method public static o0(Landroid/os/Parcel;II)V
    .locals 5

    if-ne p1, p2, :cond_0

    return-void

    :cond_0
    new-instance v0, Lhp5;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v2, v2, 0x13

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v3, v2

    new-instance v2, Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v3, "Expected size "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " got "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " (0x"

    const-string p2, ")"

    invoke-static {v2, p1, v1, p2}, Leq3;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Lhp5;-><init>(Ljava/lang/String;Landroid/os/Parcel;)V

    throw v0
.end method

.method public static p(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;
    .locals 1

    invoke-static {p0, p1}, Ljb9;->Z(Landroid/os/Parcel;I)I

    move-result p1

    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-interface {p2, p0}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Parcelable;

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-object p2
.end method

.method public static q(Landroid/os/Parcel;I)Ljava/lang/String;
    .locals 2

    invoke-static {p0, p1}, Ljb9;->Z(Landroid/os/Parcel;I)I

    move-result p1

    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-object v1
.end method

.method public static r(Landroid/os/Parcel;I)Ljava/util/ArrayList;
    .locals 2

    invoke-static {p0, p1}, Ljb9;->Z(Landroid/os/Parcel;I)I

    move-result p1

    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v1

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-object v1
.end method

.method public static s(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;
    .locals 1

    invoke-static {p0, p1}, Ljb9;->Z(Landroid/os/Parcel;I)I

    move-result p1

    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, p2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p2

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-object p2
.end method

.method public static t(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;
    .locals 1

    invoke-static {p0, p1}, Ljb9;->Z(Landroid/os/Parcel;I)I

    move-result p1

    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, p2}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object p2

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-object p2
.end method

.method public static v([BZLix0;)Z
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/16 v2, 0x1f

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0x80

    ushr-int/lit8 v2, v2, 0x7

    iget-object v3, v1, Lix0;->c:Ljava/lang/Object;

    check-cast v3, [I

    const/4 v4, 0x0

    invoke-static {v4, v4, v0, v3}, Lnc8;->s(II[B[I)V

    const/16 v5, 0x10

    const/4 v6, 0x5

    invoke-static {v5, v6, v0, v3}, Lnc8;->s(II[B[I)V

    const/16 v0, 0x9

    aget v5, v3, v0

    const v7, 0xffffff

    and-int/2addr v5, v7

    aput v5, v3, v0

    const/16 v0, 0xa

    new-array v5, v0, [I

    new-array v7, v0, [I

    invoke-static {v3, v5}, Lnc8;->i0([I[I)V

    sget-object v3, Ljb9;->q:[I

    invoke-static {v3, v5, v7}, Lnc8;->K([I[I[I)V

    aget v3, v5, v4

    const/4 v8, 0x1

    sub-int/2addr v3, v8

    aput v3, v5, v4

    aget v3, v7, v4

    add-int/2addr v3, v8

    aput v3, v7, v4

    iget-object v1, v1, Lix0;->b:Ljava/lang/Object;

    check-cast v1, [I

    new-array v3, v0, [I

    new-array v9, v0, [I

    invoke-static {v5, v7, v3}, Lnc8;->K([I[I[I)V

    invoke-static {v7, v9}, Lnc8;->i0([I[I)V

    invoke-static {v3, v9, v3}, Lnc8;->K([I[I[I)V

    invoke-static {v9, v9}, Lnc8;->i0([I[I)V

    invoke-static {v9, v3, v9}, Lnc8;->K([I[I[I)V

    new-array v10, v0, [I

    new-array v11, v0, [I

    invoke-static {v9, v10}, Lnc8;->i0([I[I)V

    invoke-static {v9, v10, v10}, Lnc8;->K([I[I[I)V

    new-array v12, v0, [I

    invoke-static {v10, v12}, Lnc8;->i0([I[I)V

    invoke-static {v9, v12, v12}, Lnc8;->K([I[I[I)V

    const/4 v13, 0x2

    invoke-static {v13, v12, v12}, Lnc8;->h0(I[I[I)V

    invoke-static {v10, v12, v12}, Lnc8;->K([I[I[I)V

    new-array v14, v0, [I

    invoke-static {v6, v12, v14}, Lnc8;->h0(I[I[I)V

    invoke-static {v12, v14, v14}, Lnc8;->K([I[I[I)V

    new-array v15, v0, [I

    invoke-static {v6, v14, v15}, Lnc8;->h0(I[I[I)V

    invoke-static {v12, v15, v15}, Lnc8;->K([I[I[I)V

    invoke-static {v0, v15, v12}, Lnc8;->h0(I[I[I)V

    invoke-static {v14, v12, v12}, Lnc8;->K([I[I[I)V

    const/16 v6, 0x19

    invoke-static {v6, v12, v14}, Lnc8;->h0(I[I[I)V

    invoke-static {v12, v14, v14}, Lnc8;->K([I[I[I)V

    invoke-static {v6, v14, v15}, Lnc8;->h0(I[I[I)V

    invoke-static {v12, v15, v15}, Lnc8;->K([I[I[I)V

    const/16 v6, 0x32

    invoke-static {v6, v15, v12}, Lnc8;->h0(I[I[I)V

    invoke-static {v14, v12, v12}, Lnc8;->K([I[I[I)V

    const/16 v6, 0x7d

    invoke-static {v6, v12, v14}, Lnc8;->h0(I[I[I)V

    invoke-static {v12, v14, v14}, Lnc8;->K([I[I[I)V

    invoke-static {v13, v14, v12}, Lnc8;->h0(I[I[I)V

    invoke-static {v12, v9, v11}, Lnc8;->K([I[I[I)V

    invoke-static {v11, v3, v11}, Lnc8;->K([I[I[I)V

    new-array v0, v0, [I

    invoke-static {v11, v0}, Lnc8;->i0([I[I)V

    invoke-static {v0, v7, v0}, Lnc8;->K([I[I[I)V

    invoke-static {v0, v5, v10}, Lnc8;->l0([I[I[I)V

    invoke-static {v10}, Lnc8;->M([I)V

    invoke-static {v10}, Lnc8;->H([I)I

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {v4, v4, v11, v1}, Lnc8;->n(II[I[I)V

    goto :goto_0

    :cond_0
    invoke-static {v0, v5, v10}, Lnc8;->b([I[I[I)V

    invoke-static {v10}, Lnc8;->M([I)V

    invoke-static {v10}, Lnc8;->H([I)I

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Lnc8;->d:[I

    invoke-static {v11, v0, v1}, Lnc8;->K([I[I[I)V

    :goto_0
    invoke-static {v1}, Lnc8;->M([I)V

    if-ne v2, v8, :cond_1

    invoke-static {v1}, Lnc8;->H([I)I

    move-result v0

    if-eqz v0, :cond_1

    return v4

    :cond_1
    aget v0, v1, v4

    and-int/2addr v0, v8

    if-eq v2, v0, :cond_2

    move v4, v8

    :cond_2
    xor-int v0, p1, v4

    if-eqz v0, :cond_3

    invoke-static {v1, v1}, Lnc8;->L([I[I)V

    invoke-static {v1}, Lnc8;->M([I)V

    :cond_3
    return v8

    :cond_4
    return v4
.end method

.method public static w(Lke;[B)V
    .locals 4

    iget-object v0, p0, Lke;->b:Ljava/lang/Object;

    check-cast v0, [I

    const/16 v1, 0xa

    const/4 v2, 0x0

    invoke-static {v1, v2, p1, v0}, Lnc8;->x(II[B[I)V

    const/16 v1, 0xf

    const/16 v3, 0x10

    invoke-static {v1, v3, p1, v0}, Lnc8;->x(II[B[I)V

    const/16 v0, 0x1f

    aget-byte v1, p1, v0

    iget-object p0, p0, Lke;->b:Ljava/lang/Object;

    check-cast p0, [I

    aget p0, p0, v2

    and-int/lit8 p0, p0, 0x1

    shl-int/lit8 p0, p0, 0x7

    or-int/2addr p0, v1

    int-to-byte p0, p0

    aput-byte p0, p1, v0

    return-void
.end method

.method public static x(Landroid/os/Parcel;I)V
    .locals 3

    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Lhp5;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x1a

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "Overread allowed size end="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Lhp5;-><init>(Ljava/lang/String;Landroid/os/Parcel;)V

    throw v0
.end method

.method public static y([B)Lke;
    .locals 7

    new-instance v0, Lkr6;

    invoke-direct {v0}, Lkr6;-><init>()V

    const/16 v1, 0x40

    new-array v1, v1, [B

    const/4 v2, 0x0

    const/16 v3, 0x20

    invoke-virtual {v0, p0, v2, v3}, Lq15;->update([BII)V

    invoke-virtual {v0, v1, v2}, Lkr6;->doFinal([BI)I

    new-array p0, v3, [B

    invoke-static {v1, p0}, Ljb9;->T([B[B)V

    new-instance v0, Las2;

    invoke-direct {v0}, Las2;-><init>()V

    invoke-static {p0, v0}, Ljb9;->b0([BLas2;)V

    const/16 p0, 0xa

    new-array v1, p0, [I

    new-array v3, p0, [I

    iget-object v4, v0, Las2;->c:Ljava/io/Serializable;

    check-cast v4, [I

    invoke-static {v4, v3}, Lnc8;->E([I[I)V

    iget-object v4, v0, Las2;->a:Ljava/lang/Object;

    check-cast v4, [I

    invoke-static {v3, v4, v1}, Lnc8;->K([I[I[I)V

    iget-object v0, v0, Las2;->b:Ljava/lang/Object;

    check-cast v0, [I

    invoke-static {v3, v0, v3}, Lnc8;->K([I[I[I)V

    invoke-static {v1}, Lnc8;->M([I)V

    invoke-static {v3}, Lnc8;->M([I)V

    new-array v0, p0, [I

    new-array v4, p0, [I

    new-array v5, p0, [I

    invoke-static {v1, v4}, Lnc8;->i0([I[I)V

    invoke-static {v3, v5}, Lnc8;->i0([I[I)V

    invoke-static {v4, v5, v0}, Lnc8;->K([I[I[I)V

    invoke-static {v4, v5, v4}, Lnc8;->l0([I[I[I)V

    sget-object v6, Ljb9;->q:[I

    invoke-static {v0, v6, v0}, Lnc8;->K([I[I[I)V

    aget v6, v0, v2

    add-int/lit8 v6, v6, 0x1

    aput v6, v0, v2

    invoke-static {v0, v4, v0}, Lnc8;->b([I[I[I)V

    invoke-static {v0}, Lnc8;->M([I)V

    invoke-static {v5}, Lnc8;->M([I)V

    invoke-static {v0}, Lnc8;->H([I)I

    move-result v0

    invoke-static {v5}, Lnc8;->H([I)I

    move-result v4

    not-int v4, v4

    and-int/2addr v0, v4

    if-eqz v0, :cond_0

    const/16 v0, 0x14

    new-array v0, v0, [I

    invoke-static {v2, v2, v1, v0}, Lnc8;->n(II[I[I)V

    invoke-static {v2, p0, v3, v0}, Lnc8;->n(II[I[I)V

    new-instance p0, Lke;

    const/4 v1, 0x6

    invoke-direct {p0, v0, v1}, Lke;-><init>(Ljava/lang/Object;I)V

    return-object p0

    :cond_0
    invoke-static {}, Lg84;->c()V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public abstract A()I
.end method

.method public abstract B()Ljava/lang/String;
.end method

.method public abstract C()Ljava/lang/Class;
.end method

.method public abstract D()Lgc8;
.end method

.method public abstract G(Lp60;)V
.end method

.method public abstract J(I)V
.end method

.method public abstract K(Landroid/graphics/Typeface;Z)V
.end method

.method public a()V
    .locals 0

    return-void
.end method

.method public b()V
    .locals 0

    return-void
.end method

.method public abstract g(Lp60;)V
.end method

.method public abstract z(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;
.end method
