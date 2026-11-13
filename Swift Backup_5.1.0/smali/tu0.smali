.class public abstract Ltu0;
.super Ljava/lang/Object;
.source "r8-map-id-1bff7581625143effd57ac0798e0b9b336d7bf32101928a795c6093adf9a91d0"


# static fields
.field public static final a:[I

.field public static final b:[I

.field public static final c:[I

.field public static final d:[I

.field public static final e:[I

.field public static final f:[I

.field public static final g:Lhx0;

.field public static final h:[B

.field public static final i:Lma2;

.field public static j:Z = false

.field public static k:Ljava/lang/reflect/Method; = null

.field public static l:Z = false

.field public static m:Ljava/lang/reflect/Field;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Ltu0;->a:[I

    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Ltu0;->b:[I

    const/16 v0, 0xe

    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Ltu0;->c:[I

    const v0, 0x1010003

    const v1, 0x1010405

    const v2, 0x101051e

    filled-new-array {v0, v1, v2}, [I

    move-result-object v1

    sput-object v1, Ltu0;->d:[I

    const v1, 0x1010199

    filled-new-array {v1}, [I

    move-result-object v1

    sput-object v1, Ltu0;->e:[I

    const v1, 0x10101cd

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Ltu0;->f:[I

    new-instance v0, Lhx0;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lhx0;-><init>(I)V

    sput-object v0, Ltu0;->g:Lhx0;

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Ltu0;->h:[B

    new-instance v0, Lma2;

    const/16 v1, 0x17

    invoke-direct {v0, v1}, Lma2;-><init>(I)V

    sput-object v0, Ltu0;->i:Lma2;

    return-void

    nop

    :array_0
    .array-data 4
        0x1010003
        0x1010121
        0x1010155
        0x1010159
        0x101031f
        0x10103ea
        0x10103fb
        0x1010402
        0x1010403
    .end array-data

    :array_1
    .array-data 4
        0x1010003
        0x10101b5
        0x10101b6
        0x1010324
        0x1010325
        0x1010326
        0x101045a
        0x101045b
    .end array-data

    :array_2
    .array-data 4
        0x1010003
        0x1010404
        0x1010405
        0x1010406
        0x1010407
        0x1010408
        0x1010409
        0x101040a
        0x101040b
        0x101040c
        0x101040d
        0x10104cb
        0x10104cc
        0x101051e
    .end array-data
.end method

.method public static A([JJ)Lqy6;
    .locals 24

    move-object/from16 v0, p0

    array-length v1, v0

    const/16 v2, 0x9

    if-lt v1, v2, :cond_0

    new-instance v3, Lqy6;

    const/4 v1, 0x0

    aget-wide v4, v0, v1

    const/4 v1, 0x1

    aget-wide v6, v0, v1

    const/4 v1, 0x2

    aget-wide v8, v0, v1

    const/4 v1, 0x3

    aget-wide v10, v0, v1

    const/4 v1, 0x4

    aget-wide v12, v0, v1

    const/4 v1, 0x5

    aget-wide v14, v0, v1

    const/4 v1, 0x6

    aget-wide v16, v0, v1

    const/4 v1, 0x7

    aget-wide v18, v0, v1

    const/16 v1, 0x8

    aget-wide v20, v0, v1

    move-wide/from16 v22, p1

    invoke-direct/range {v3 .. v23}, Lqy6;-><init>(JJJJJJJJJJ)V

    return-object v3

    :cond_0
    array-length v0, v0

    const-string v1, "Invalid native SBA create result length: "

    invoke-static {v0, v1}, Lfz5;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lf6;->g(Ljava/lang/Object;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public static B(Lcom/swiftapps/sba/internal/tar/SbaTarEntryInfo;)Lz17;
    .locals 13

    new-instance v0, Lz17;

    invoke-virtual {p0}, Lcom/swiftapps/sba/internal/tar/SbaTarEntryInfo;->getEntryType()Lb27;

    move-result-object v1

    sget-object v2, Lb27;->Directory:Lb27;

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/swiftapps/sba/internal/tar/SbaTarEntryInfo;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [C

    const/16 v3, 0x2f

    const/4 v4, 0x0

    aput-char v3, v2, v4

    invoke-static {v1, v2}, Lnq7;->K0(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/swiftapps/sba/internal/tar/SbaTarEntryInfo;->getName()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {p0}, Lcom/swiftapps/sba/internal/tar/SbaTarEntryInfo;->getEntryType()Lb27;

    move-result-object v2

    sget-object v3, Ldy6;->a:[I

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v2, v3, v2

    packed-switch v2, :pswitch_data_0

    invoke-static {}, Lq;->j()V

    const/4 p0, 0x0

    return-object p0

    :pswitch_0
    sget-object v2, Lc27;->Other:Lc27;

    goto :goto_1

    :pswitch_1
    sget-object v2, Lc27;->BlockDevice:Lc27;

    goto :goto_1

    :pswitch_2
    sget-object v2, Lc27;->CharacterDevice:Lc27;

    goto :goto_1

    :pswitch_3
    sget-object v2, Lc27;->Fifo:Lc27;

    goto :goto_1

    :pswitch_4
    sget-object v2, Lc27;->Hardlink:Lc27;

    goto :goto_1

    :pswitch_5
    sget-object v2, Lc27;->SymbolicLink:Lc27;

    goto :goto_1

    :pswitch_6
    sget-object v2, Lc27;->Directory:Lc27;

    goto :goto_1

    :pswitch_7
    sget-object v2, Lc27;->File:Lc27;

    :goto_1
    invoke-virtual {p0}, Lcom/swiftapps/sba/internal/tar/SbaTarEntryInfo;->getLinkName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/swiftapps/sba/internal/tar/SbaTarEntryInfo;->getMode()I

    move-result v4

    invoke-virtual {p0}, Lcom/swiftapps/sba/internal/tar/SbaTarEntryInfo;->getSize()J

    move-result-wide v5

    invoke-virtual {p0}, Lcom/swiftapps/sba/internal/tar/SbaTarEntryInfo;->getRealSize()J

    move-result-wide v7

    invoke-virtual {p0}, Lcom/swiftapps/sba/internal/tar/SbaTarEntryInfo;->getMtimeMs()J

    move-result-wide v9

    invoke-virtual {p0}, Lcom/swiftapps/sba/internal/tar/SbaTarEntryInfo;->getSparse()Z

    move-result v11

    invoke-virtual {p0}, Lcom/swiftapps/sba/internal/tar/SbaTarEntryInfo;->getXattrNames()[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lx50;->z0([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    invoke-direct/range {v0 .. v12}, Lz17;-><init>(Ljava/lang/String;Lc27;Ljava/lang/String;IJJJZLjava/util/List;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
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

.method public static C(Ljava/lang/String;)V
    .locals 4

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0, p0, v0}, Ldj7;->q(Ljava/util/Locale;Ljava/lang/String;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "/"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "\\"

    invoke-static {p0, v1, v2}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x2

    if-lt v1, v3, :cond_0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x3a

    if-ne v1, v3, :cond_0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isLetter(C)Z

    move-result v1

    if-nez v1, :cond_6

    :cond_0
    const/16 v1, 0x2f

    invoke-static {p0, v1}, Lnq7;->a0(Ljava/lang/CharSequence;C)Z

    move-result v1

    const-string v3, "Nested APKS archive entry is not allowed: "

    if-nez v1, :cond_5

    const/16 v1, 0x5c

    invoke-static {p0, v1}, Lnq7;->a0(Ljava/lang/CharSequence;C)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, ".."

    invoke-static {p0, v1, v2}, Lnq7;->Z(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, ".apk"

    invoke-static {v0, v1, v2}, Luq7;->O(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {v0}, Ltu0;->n(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "icon.png"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "Unsupported APKS archive entry: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lf6;->g(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-void

    :cond_3
    const-string v0, "Unsafe APKS archive entry is not allowed: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lf6;->g(Ljava/lang/Object;)V

    return-void

    :cond_4
    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lf6;->g(Ljava/lang/Object;)V

    return-void

    :cond_5
    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lf6;->g(Ljava/lang/Object;)V

    return-void

    :cond_6
    const-string v0, "Absolute APKS archive entry is not allowed: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lf6;->g(Ljava/lang/Object;)V

    return-void

    :cond_7
    const-string p0, "Blank APKS archive entry"

    invoke-static {p0}, Lc6;->f(Ljava/lang/String;)V

    return-void
.end method

.method public static final D(JLqt3;Lkv1;)Ljava/lang/Object;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-lez v0, :cond_0

    new-instance v0, Lh48;

    invoke-direct {v0, p0, p1, p3}, Lh48;-><init>(JLkv1;)V

    iget-object p0, v0, Lw57;->f:Ljv1;

    invoke-interface {p0}, Ljv1;->getContext()Lox1;

    move-result-object p0

    invoke-static {p0}, Lyc9;->u(Lox1;)Lqg2;

    move-result-object p0

    iget-wide v1, v0, Lh48;->k:J

    iget-object p1, v0, Lo3;->e:Lox1;

    invoke-interface {p0, v1, v2, v0, p1}, Lqg2;->b(JLh48;Lox1;)Lin2;

    move-result-object p0

    new-instance p1, Lkn2;

    invoke-direct {p1, p0}, Lkn2;-><init>(Lin2;)V

    const/4 p0, 0x1

    invoke-static {v0, p0, p1}, Lsz8;->G(Loh4;ZLsh4;)Lin2;

    const/4 p0, 0x0

    invoke-static {v0, p0, v0, p2}, Lxx3;->A(Lw57;ZLw57;Lqt3;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Lg48;

    const-string p1, "Timed out immediately"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lg48;-><init>(Ljava/lang/String;Lh48;)V

    throw p0
.end method

.method public static E(Ljava/lang/String;)I
    .locals 9

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x80

    if-ge v3, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    move v3, v0

    :goto_1
    if-ge v2, v0, :cond_6

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x800

    if-ge v4, v5, :cond_1

    rsub-int/lit8 v4, v4, 0x7f

    ushr-int/lit8 v4, v4, 0x1f

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    move v6, v1

    :goto_2
    if-ge v2, v4, :cond_5

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ge v7, v5, :cond_2

    rsub-int/lit8 v7, v7, 0x7f

    ushr-int/lit8 v7, v7, 0x1f

    add-int/2addr v6, v7

    goto :goto_3

    :cond_2
    add-int/lit8 v6, v6, 0x2

    const v8, 0xd800

    if-gt v8, v7, :cond_4

    const v8, 0xdfff

    if-gt v7, v8, :cond_4

    invoke-static {p0, v2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v7

    const/high16 v8, 0x10000

    if-lt v7, v8, :cond_3

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_3
    new-instance v0, Lr89;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unpaired surrogate at index "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Lr89; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    add-int/2addr v3, v6

    goto :goto_4

    :catch_0
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    array-length p0, p0

    return p0

    :cond_6
    :goto_4
    if-lt v3, v0, :cond_7

    return v3

    :cond_7
    int-to-long v2, v3

    const-wide v4, 0x100000000L

    add-long/2addr v2, v4

    const-string p0, "UTF-8 length does not fit in int: "

    invoke-static {v2, v3, p0}, Lu48;->l(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lc6;->f(Ljava/lang/String;)V

    return v1
.end method

.method public static F(Ljava/lang/String;[BII)I
    .locals 11

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int v1, p2, p3

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x80

    if-ge v3, v0, :cond_0

    add-int v5, v3, p2

    if-ge v5, v1, :cond_0

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ge v6, v4, :cond_0

    int-to-byte v4, v6

    aput-byte v4, p1, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    if-ne v3, v0, :cond_1

    add-int/2addr p2, v0

    return p2

    :cond_1
    add-int v5, p2, v3

    :goto_1
    if-ge v3, v0, :cond_d

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ge v6, v4, :cond_2

    if-ge v5, v1, :cond_2

    add-int/lit8 v7, v5, 0x1

    int-to-byte v6, v6

    aput-byte v6, p1, v5

    move v5, v7

    goto/16 :goto_2

    :cond_2
    const/16 v7, 0x800

    if-ge v6, v7, :cond_3

    add-int/lit8 v7, v1, -0x2

    if-gt v5, v7, :cond_3

    add-int/lit8 v7, v5, 0x1

    ushr-int/lit8 v8, v6, 0x6

    or-int/lit16 v8, v8, 0x3c0

    int-to-byte v8, v8

    aput-byte v8, p1, v5

    add-int/lit8 v5, v5, 0x2

    and-int/lit8 v6, v6, 0x3f

    or-int/2addr v6, v4

    int-to-byte v6, v6

    aput-byte v6, p1, v7

    goto :goto_2

    :cond_3
    const v7, 0xdfff

    const v8, 0xd800

    if-lt v6, v8, :cond_4

    if-ge v7, v6, :cond_5

    :cond_4
    add-int/lit8 v9, v1, -0x3

    if-gt v5, v9, :cond_5

    add-int/lit8 v7, v5, 0x1

    ushr-int/lit8 v8, v6, 0xc

    or-int/lit16 v8, v8, 0x1e0

    int-to-byte v8, v8

    aput-byte v8, p1, v5

    add-int/lit8 v8, v5, 0x2

    ushr-int/lit8 v9, v6, 0x6

    and-int/lit8 v9, v9, 0x3f

    or-int/2addr v9, v4

    int-to-byte v9, v9

    aput-byte v9, p1, v7

    add-int/lit8 v5, v5, 0x3

    and-int/lit8 v6, v6, 0x3f

    or-int/2addr v6, v4

    int-to-byte v6, v6

    aput-byte v6, p1, v8

    goto :goto_2

    :cond_5
    add-int/lit8 v9, v1, -0x4

    const-string v10, "Not enough space in output buffer to encode UTF-8 string"

    if-gt v5, v9, :cond_9

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v7

    if-eq v3, v7, :cond_7

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Character;->isSurrogatePair(CC)Z

    move-result v8

    if-nez v8, :cond_6

    goto :goto_3

    :cond_6
    invoke-static {v6, v7}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v6

    add-int/lit8 v7, v5, 0x1

    ushr-int/lit8 v8, v6, 0x12

    or-int/lit16 v8, v8, 0xf0

    int-to-byte v8, v8

    aput-byte v8, p1, v5

    add-int/lit8 v8, v5, 0x2

    ushr-int/lit8 v9, v6, 0xc

    and-int/lit8 v9, v9, 0x3f

    or-int/2addr v9, v4

    int-to-byte v9, v9

    aput-byte v9, p1, v7

    add-int/lit8 v7, v5, 0x3

    ushr-int/lit8 v9, v6, 0x6

    and-int/lit8 v9, v9, 0x3f

    or-int/2addr v9, v4

    int-to-byte v9, v9

    aput-byte v9, p1, v8

    add-int/lit8 v5, v5, 0x4

    and-int/lit8 v6, v6, 0x3f

    or-int/2addr v6, v4

    int-to-byte v6, v6

    aput-byte v6, p1, v7

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    :cond_7
    :goto_3
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    array-length v0, p0

    sub-int/2addr v0, p2

    if-gt v0, p3, :cond_8

    array-length p3, p0

    invoke-static {p0, v2, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length p0, p0

    :goto_4
    add-int/2addr p2, p0

    return p2

    :cond_8
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p0, v10}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    if-gt v8, v6, :cond_c

    if-gt v6, v7, :cond_c

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eq v3, v0, :cond_a

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Character;->isSurrogatePair(CC)Z

    move-result v0

    if-nez v0, :cond_c

    :cond_a
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    array-length v0, p0

    sub-int/2addr v0, p2

    if-gt v0, p3, :cond_b

    array-length p3, p0

    invoke-static {p0, v2, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length p0, p0

    goto :goto_4

    :cond_b
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p0, v10}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_c
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p0, v10}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_d
    return v5
.end method

.method public static G([BII)Ljava/lang/String;
    .locals 10

    if-nez p2, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    or-int v0, p1, p2

    array-length v1, p0

    sub-int/2addr v1, p1

    sub-int/2addr v1, p2

    or-int/2addr v0, v1

    if-ltz v0, :cond_f

    add-int v0, p1, p2

    new-array p2, p2, [C

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge p1, v0, :cond_1

    aget-byte v3, p0, p1

    if-ltz v3, :cond_1

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 v4, v2, 0x1

    int-to-char v3, v3

    aput-char v3, p2, v2

    move v2, v4

    goto :goto_0

    :cond_1
    :goto_1
    if-ge p1, v0, :cond_e

    add-int/lit8 v3, p1, 0x1

    aget-byte v4, p0, p1

    if-ltz v4, :cond_3

    add-int/lit8 p1, v2, 0x1

    int-to-char v4, v4

    aput-char v4, p2, v2

    :goto_2
    if-ge v3, v0, :cond_2

    aget-byte v2, p0, v3

    if-ltz v2, :cond_2

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v4, p1, 0x1

    int-to-char v2, v2

    aput-char v2, p2, p1

    move p1, v4

    goto :goto_2

    :cond_2
    move v2, p1

    move p1, v3

    goto :goto_1

    :cond_3
    const/16 v5, -0x20

    if-ge v4, v5, :cond_6

    if-ge v3, v0, :cond_5

    add-int/lit8 p1, p1, 0x2

    aget-byte v3, p0, v3

    add-int/lit8 v5, v2, 0x1

    const/16 v6, -0x3e

    if-lt v4, v6, :cond_4

    invoke-static {v3}, Lcy0;->M(B)Z

    move-result v6

    if-nez v6, :cond_4

    and-int/lit8 v4, v4, 0x1f

    shl-int/lit8 v4, v4, 0x6

    and-int/lit8 v3, v3, 0x3f

    or-int/2addr v3, v4

    int-to-char v3, v3

    aput-char v3, p2, v2

    move v2, v5

    goto :goto_1

    :cond_4
    invoke-static {}, Lp79;->c()Lp79;

    move-result-object p0

    throw p0

    :cond_5
    invoke-static {}, Lp79;->c()Lp79;

    move-result-object p0

    throw p0

    :cond_6
    const/16 v6, -0x10

    if-ge v4, v6, :cond_b

    add-int/lit8 v6, v0, -0x1

    if-ge v3, v6, :cond_a

    add-int/lit8 v6, p1, 0x2

    aget-byte v3, p0, v3

    add-int/lit8 p1, p1, 0x3

    aget-byte v6, p0, v6

    add-int/lit8 v7, v2, 0x1

    invoke-static {v3}, Lcy0;->M(B)Z

    move-result v8

    if-nez v8, :cond_9

    const/16 v8, -0x60

    if-ne v4, v5, :cond_7

    if-lt v3, v8, :cond_9

    :cond_7
    const/16 v5, -0x13

    if-ne v4, v5, :cond_8

    if-ge v3, v8, :cond_9

    :cond_8
    invoke-static {v6}, Lcy0;->M(B)Z

    move-result v5

    if-nez v5, :cond_9

    and-int/lit8 v4, v4, 0xf

    shl-int/lit8 v4, v4, 0xc

    and-int/lit8 v3, v3, 0x3f

    shl-int/lit8 v3, v3, 0x6

    or-int/2addr v3, v4

    and-int/lit8 v4, v6, 0x3f

    or-int/2addr v3, v4

    int-to-char v3, v3

    aput-char v3, p2, v2

    move v2, v7

    goto/16 :goto_1

    :cond_9
    invoke-static {}, Lp79;->c()Lp79;

    move-result-object p0

    throw p0

    :cond_a
    invoke-static {}, Lp79;->c()Lp79;

    move-result-object p0

    throw p0

    :cond_b
    add-int/lit8 v5, v0, -0x2

    if-ge v3, v5, :cond_d

    add-int/lit8 v5, p1, 0x2

    aget-byte v3, p0, v3

    add-int/lit8 v6, p1, 0x3

    aget-byte v5, p0, v5

    add-int/lit8 p1, p1, 0x4

    aget-byte v6, p0, v6

    add-int/lit8 v7, v2, 0x1

    invoke-static {v3}, Lcy0;->M(B)Z

    move-result v8

    if-nez v8, :cond_c

    shl-int/lit8 v8, v4, 0x1c

    add-int/lit8 v9, v3, 0x70

    add-int/2addr v9, v8

    shr-int/lit8 v8, v9, 0x1e

    if-nez v8, :cond_c

    invoke-static {v5}, Lcy0;->M(B)Z

    move-result v8

    if-nez v8, :cond_c

    invoke-static {v6}, Lcy0;->M(B)Z

    move-result v8

    if-nez v8, :cond_c

    and-int/lit8 v4, v4, 0x7

    shl-int/lit8 v4, v4, 0x12

    and-int/lit8 v3, v3, 0x3f

    shl-int/lit8 v3, v3, 0xc

    or-int/2addr v3, v4

    and-int/lit8 v4, v5, 0x3f

    shl-int/lit8 v4, v4, 0x6

    or-int/2addr v3, v4

    and-int/lit8 v4, v6, 0x3f

    or-int/2addr v3, v4

    ushr-int/lit8 v4, v3, 0xa

    const v5, 0xd7c0

    add-int/2addr v4, v5

    int-to-char v4, v4

    aput-char v4, p2, v2

    and-int/lit16 v3, v3, 0x3ff

    const v4, 0xdc00

    add-int/2addr v3, v4

    int-to-char v3, v3

    aput-char v3, p2, v7

    add-int/lit8 v2, v2, 0x2

    goto/16 :goto_1

    :cond_c
    invoke-static {}, Lp79;->c()Lp79;

    move-result-object p0

    throw p0

    :cond_d
    invoke-static {}, Lp79;->c()Lp79;

    move-result-object p0

    throw p0

    :cond_e
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, p2, v1, v2}, Ljava/lang/String;-><init>([CII)V

    return-object p0

    :cond_f
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    array-length p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "buffer length=%d, index=%d, size=%d"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final H(Lvm9;)Lrm9;
    .locals 10

    const-string v0, "Unidentifiable major type: "

    :try_start_0
    invoke-virtual {p0}, Lvm9;->h()Lsm9;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v1, :cond_10

    :try_start_1
    iget-byte v2, v1, Lsm9;->b:B

    iget-byte v1, v1, Lsm9;->a:B
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    const/16 v3, -0x80

    const-wide/16 v4, 0x3e8

    const/4 v6, 0x0

    if-eq v1, v3, :cond_d

    const/16 v3, -0x60

    if-eq v1, v3, :cond_6

    const/16 v3, -0x40

    if-eq v1, v3, :cond_5

    const/16 v3, -0x20

    if-eq v1, v3, :cond_4

    if-eqz v1, :cond_2

    const/16 v3, 0x20

    if-eq v1, v3, :cond_2

    const/16 v3, 0x40

    if-eq v1, v3, :cond_1

    const/16 v3, 0x60

    if-ne v1, v3, :cond_0

    :try_start_2
    invoke-virtual {p0, v3}, Lvm9;->q(B)V

    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0}, Lvm9;->u()[B

    move-result-object p0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    :try_start_3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    int-to-long v3, p0

    invoke-static {v2, v3, v4}, Ltu0;->J(BJ)V

    new-instance p0, Lmm9;

    invoke-direct {p0, v0}, Lmm9;-><init>(Ljava/lang/String;)V

    return-object p0

    :catch_0
    move-exception p0

    goto/16 :goto_5

    :cond_0
    new-instance p0, Ldm9;

    shr-int/lit8 v1, v1, 0x5

    and-int/lit8 v1, v1, 0x7

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1

    :cond_1
    :try_start_4
    invoke-virtual {p0, v3}, Lvm9;->q(B)V

    invoke-virtual {p0}, Lvm9;->u()[B

    move-result-object p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    :try_start_5
    array-length v0, p0

    int-to-long v3, v0

    invoke-static {v2, v3, v4}, Ltu0;->J(BJ)V

    new-instance v1, Lam9;

    invoke-static {p0, v0}, Lwk9;->l([BI)Lwk9;

    move-result-object p0

    invoke-direct {v1, p0}, Lam9;-><init>(Lwk9;)V

    return-object v1

    :cond_2
    invoke-virtual {p0}, Lvm9;->b()J

    move-result-wide v0

    const-wide/16 v3, 0x0

    cmp-long p0, v0, v3

    if-lez p0, :cond_3

    move-wide v3, v0

    goto :goto_0

    :cond_3
    not-long v3, v0

    :goto_0
    invoke-static {v2, v3, v4}, Ltu0;->J(BJ)V

    new-instance p0, Lgm9;

    invoke-direct {p0, v0, v1}, Lgm9;-><init>(J)V

    return-object p0

    :cond_4
    invoke-virtual {p0}, Lvm9;->j()Z

    move-result p0

    new-instance v0, Lxl9;

    invoke-direct {v0, p0}, Lxl9;-><init>(Z)V

    return-object v0

    :cond_5
    new-instance p0, Ldm9;

    const-string v0, "Tags are currently unsupported"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    invoke-virtual {p0}, Lvm9;->g()J

    move-result-wide v0

    cmp-long v3, v0, v4

    if-gtz v3, :cond_c

    invoke-static {v2, v0, v1}, Ltu0;->J(BJ)V

    long-to-int v2, v0

    new-array v3, v2, [Lib;

    const/4 v4, 0x0

    move v5, v6

    :goto_1
    int-to-long v7, v5

    cmp-long v7, v7, v0

    if-gez v7, :cond_9

    invoke-static {p0}, Ltu0;->H(Lvm9;)Lrm9;

    move-result-object v7

    if-eqz v4, :cond_8

    invoke-interface {v7, v4}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v8

    if-lez v8, :cond_7

    goto :goto_2

    :cond_7
    new-instance p0, Lrl9;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_1

    :try_start_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Keys in CBOR Map not in strictly ascending natural order:\nPrevious key: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nCurrent key: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_0

    :try_start_7
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    :goto_2
    new-instance v4, Lib;

    invoke-static {p0}, Ltu0;->H(Lvm9;)Lrm9;

    move-result-object v8

    const/16 v9, 0x11

    invoke-direct {v4, v9, v7, v8}, Lib;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    aput-object v4, v3, v5

    add-int/lit8 v5, v5, 0x1

    move-object v4, v7

    goto :goto_1

    :cond_9
    new-instance p0, Ljava/util/TreeMap;

    invoke-direct {p0}, Ljava/util/TreeMap;-><init>()V

    :goto_3
    if-ge v6, v2, :cond_b

    aget-object v0, v3, v6
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_1

    :try_start_8
    iget-object v1, v0, Lib;->b:Ljava/lang/Object;

    check-cast v1, Lrm9;
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_0

    :try_start_9
    invoke-virtual {p0, v1}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_1

    if-nez v1, :cond_a

    :try_start_a
    iget-object v1, v0, Lib;->b:Ljava/lang/Object;

    check-cast v1, Lrm9;

    iget-object v0, v0, Lib;->c:Ljava/lang/Object;

    check-cast v0, Lrm9;
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_0

    :try_start_b
    invoke-virtual {p0, v1, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_a
    new-instance p0, Lrl9;

    const-string v0, "Attempted to add duplicate key to canonical CBOR Map."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_b
    new-instance v0, Lkm9;

    invoke-static {p0}, Ldc9;->b(Ljava/util/TreeMap;)Ldc9;

    move-result-object p0

    invoke-direct {v0, p0}, Lkm9;-><init>(Ldc9;)V

    return-object v0

    :cond_c
    new-instance p0, Ldm9;

    const-string v0, "Parser being asked to read a large CBOR map"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_d
    invoke-virtual {p0}, Lvm9;->a()J

    move-result-wide v0

    cmp-long v3, v0, v4

    if-gtz v3, :cond_f

    invoke-static {v2, v0, v1}, Ltu0;->J(BJ)V

    long-to-int v2, v0

    new-array v2, v2, [Lrm9;

    :goto_4
    int-to-long v3, v6

    cmp-long v3, v3, v0

    if-gez v3, :cond_e

    invoke-static {p0}, Ltu0;->H(Lvm9;)Lrm9;

    move-result-object v3

    aput-object v3, v2, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_e
    new-instance p0, Lvl9;

    invoke-static {v2}, Lib9;->C([Ljava/lang/Object;)Lid9;

    move-result-object v0

    invoke-direct {p0, v0}, Lvl9;-><init>(Lid9;)V

    return-object p0

    :cond_f
    new-instance p0, Ldm9;

    const-string v0, "Parser being asked to read a large CBOR array"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_b} :catch_1

    :catch_1
    move-exception p0

    :goto_5
    new-instance v0, Ldm9;

    invoke-direct {v0, p0}, Ldm9;-><init>(Ljava/lang/Exception;)V

    throw v0

    :cond_10
    new-instance p0, Ldm9;

    const-string v0, "Parser being asked to parse an empty input stream"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_2
    move-exception p0

    new-instance v0, Ldm9;

    invoke-direct {v0, p0}, Ldm9;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public static I([BII)Z
    .locals 6

    :goto_0
    if-ge p1, p2, :cond_0

    aget-byte v0, p0, p1

    if-ltz v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    if-lt p1, p2, :cond_1

    goto :goto_2

    :cond_1
    :goto_1
    if-lt p1, p2, :cond_2

    :goto_2
    const/4 p0, 0x1

    return p0

    :cond_2
    add-int/lit8 v0, p1, 0x1

    aget-byte v1, p0, p1

    if-gez v1, :cond_b

    const/16 v2, -0x20

    const/16 v3, -0x41

    if-ge v1, v2, :cond_4

    if-lt v0, p2, :cond_3

    goto :goto_3

    :cond_3
    const/16 v2, -0x3e

    if-lt v1, v2, :cond_a

    add-int/lit8 p1, p1, 0x2

    aget-byte v0, p0, v0

    if-le v0, v3, :cond_1

    goto :goto_3

    :cond_4
    const/16 v4, -0x10

    if-ge v1, v4, :cond_8

    add-int/lit8 v4, p2, -0x1

    if-lt v0, v4, :cond_5

    goto :goto_3

    :cond_5
    add-int/lit8 v4, p1, 0x2

    aget-byte v0, p0, v0

    if-gt v0, v3, :cond_a

    const/16 v5, -0x60

    if-ne v1, v2, :cond_6

    if-lt v0, v5, :cond_a

    :cond_6
    const/16 v2, -0x13

    if-ne v1, v2, :cond_7

    if-ge v0, v5, :cond_a

    :cond_7
    add-int/lit8 p1, p1, 0x3

    aget-byte v0, p0, v4

    if-le v0, v3, :cond_1

    goto :goto_3

    :cond_8
    add-int/lit8 v2, p2, -0x2

    if-lt v0, v2, :cond_9

    goto :goto_3

    :cond_9
    add-int/lit8 v2, p1, 0x2

    aget-byte v0, p0, v0

    if-gt v0, v3, :cond_a

    shl-int/lit8 v1, v1, 0x1c

    add-int/lit8 v0, v0, 0x70

    add-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0x1e

    if-nez v0, :cond_a

    add-int/lit8 v0, p1, 0x3

    aget-byte v1, p0, v2

    if-gt v1, v3, :cond_a

    add-int/lit8 p1, p1, 0x4

    aget-byte v0, p0, v0

    if-le v0, v3, :cond_1

    :cond_a
    :goto_3
    const/4 p0, 0x0

    return p0

    :cond_b
    move p1, v0

    goto :goto_1
.end method

.method public static final J(BJ)V
    .locals 3

    const-string v0, "Integer value "

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-wide v1, 0x100000000L

    cmp-long p0, p1, v1

    if-ltz p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Lrl9;

    const-string v1, " after add info could have been represented in 0-4 additional bytes, but used 8"

    invoke-static {v0, v1, p1, p2}, Lfz5;->m(Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_1
    const-wide/32 v1, 0x10000

    cmp-long p0, p1, v1

    if-ltz p0, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Lrl9;

    const-string v1, " after add info could have been represented in 0-2 additional bytes, but used 4"

    invoke-static {v0, v1, p1, p2}, Lfz5;->m(Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_2
    const-wide/16 v1, 0x100

    cmp-long p0, p1, v1

    if-ltz p0, :cond_2

    goto :goto_0

    :cond_2
    new-instance p0, Lrl9;

    const-string v1, " after add info could have been represented in 0-1 additional bytes, but used 2"

    invoke-static {v0, v1, p1, p2}, Lfz5;->m(Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_3
    const-wide/16 v1, 0x18

    cmp-long p0, p1, v1

    if-ltz p0, :cond_3

    :goto_0
    return-void

    :cond_3
    new-instance p0, Lrl9;

    const-string v1, " after add info could have been represented in 0 additional bytes, but used 1"

    invoke-static {v0, v1, p1, p2}, Lfz5;->m(Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_data_0
    .packed-switch 0x18
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static a(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;
    .locals 2

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-class v0, Ltu0;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Class;

    move-result-object v1

    invoke-static {v0, v1, p1}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/io/File;Ljava/io/File;)V
    .locals 7

    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_5

    const-string p1, "Failed to close SBA output parent directory: "

    const-string v0, "Failed to sync SBA output parent directory: "

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    sget v3, Landroid/system/OsConstants;->O_RDONLY:I

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/system/Os;->open(Ljava/lang/String;II)Ljava/io/FileDescriptor;

    move-result-object v2
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {v2}, Landroid/system/Os;->fsync(Ljava/io/FileDescriptor;)V
    :try_end_1
    .catch Landroid/system/ErrnoException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_1

    :try_start_2
    invoke-static {v2}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V
    :try_end_2
    .catch Landroid/system/ErrnoException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    new-instance v1, Ljava/io/IOException;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v1, v2

    goto :goto_3

    :catch_1
    move-exception v1

    goto :goto_0

    :catchall_1
    move-exception v0

    goto :goto_3

    :catch_2
    move-exception v2

    move-object v6, v2

    move-object v2, v1

    move-object v1, v6

    :goto_0
    :try_start_3
    new-instance v3, Ljava/io/IOException;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v2, :cond_0

    :try_start_4
    invoke-static {v2}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V
    :try_end_4
    .catch Landroid/system/ErrnoException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_1

    :catch_3
    move-exception v0

    new-instance v1, Ljava/io/IOException;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v3, v1}, Lyc9;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :cond_0
    :goto_1
    move-object v1, v3

    :cond_1
    :goto_2
    if-nez v1, :cond_2

    return-void

    :cond_2
    throw v1

    :goto_3
    if-eqz v1, :cond_3

    :try_start_5
    invoke-static {v1}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V
    :try_end_5
    .catch Landroid/system/ErrnoException; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_4

    :catch_4
    move-exception v1

    new-instance v2, Ljava/io/IOException;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    :goto_4
    throw v0

    :cond_4
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SBA output parent is not a directory: "

    invoke-static {p1, p0}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ly5;->m(Ljava/lang/String;)V

    return-void

    :cond_5
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SBA output path has no parent: "

    invoke-static {p1, p0}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ly5;->m(Ljava/lang/String;)V

    return-void

    :cond_6
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Failed to move temporary SBA archive to final path: "

    invoke-static {p1, p0}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ly5;->m(Ljava/lang/String;)V

    return-void
.end method

.method public static c(Landroid/content/Context;I)I
    .locals 1

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static d(Ljava/io/File;Ljava/util/ArrayList;Lf27;Lcy0;Lzv1;Ljava/lang/String;JLny6;Lh07;Lmt3;Z)Lky6;
    .locals 15

    move-object/from16 v5, p4

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p8 .. p8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide/16 v0, 0x0

    cmp-long v0, p6, v0

    const/4 v1, 0x0

    if-ltz v0, :cond_8

    sget-object v0, Lvy6;->m:Lvy6;

    invoke-virtual {v5, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v6, v1

    goto :goto_0

    :cond_0
    instance-of v0, v5, Luy6;

    if-eqz v0, :cond_7

    move-object v0, v5

    check-cast v0, Luy6;

    iget-object v0, v0, Luy6;->m:[C

    array-length v2, v0

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([CI)[C

    move-result-object v0

    move-object v6, v0

    :goto_0
    const/4 v14, 0x0

    :try_start_0
    instance-of v0, v5, Luy6;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/swiftapps/sba/SbaLibaegisCryptoNative;->a:Lcom/swiftapps/sba/SbaLibaegisCryptoNative;

    invoke-virtual {v0}, Lcom/swiftapps/sba/SbaLibaegisCryptoNative;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const-string p0, "SBA AEGIS encryption backend is not available"

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_4

    :cond_2
    :goto_1
    invoke-static {p0}, Ltu0;->g(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    if-nez p5, :cond_3

    const-string v0, ""

    move-object v7, v0

    :goto_2
    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-wide/from16 v10, p6

    move-object/from16 v9, p8

    move-object/from16 v12, p9

    move-object/from16 v13, p10

    move/from16 v8, p11

    goto :goto_3

    :cond_3
    move-object/from16 v7, p5

    goto :goto_2

    :goto_3
    invoke-static/range {v1 .. v13}, Ltu0;->f(Ljava/io/File;Ljava/util/ArrayList;Lf27;Lcy0;Lzv1;[CLjava/lang/String;ZLny6;JLh07;Lmt3;)V

    new-instance v2, Lz07;

    invoke-direct {v2, v1}, Lz07;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v2}, Lz07;->A()Lky6;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v2}, Lz07;->close()V

    invoke-static {v1, p0}, Ltu0;->b(Ljava/io/File;Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v6, :cond_4

    array-length p0, v6

    invoke-static {v6, v14, p0, v14}, Ljava/util/Arrays;->fill([CIIC)V

    :cond_4
    return-object v0

    :catchall_1
    move-exception v0

    move-object p0, v0

    :try_start_3
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    move-exception v0

    :try_start_4
    invoke-static {v2, p0}, Lrs9;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :goto_4
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_5
    if-eqz v6, :cond_6

    array-length v0, v6

    invoke-static {v6, v14, v0, v14}, Ljava/util/Arrays;->fill([CIIC)V

    :cond_6
    throw p0

    :cond_7
    invoke-static {}, Lq;->j()V

    return-object v1

    :cond_8
    move-wide/from16 v10, p6

    const-string p0, "SBA progress update interval must be >= 0 ms: "

    invoke-static {v10, v11, p0}, Lu48;->l(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lf6;->g(Ljava/lang/Object;)V

    return-object v1
.end method

.method public static e(Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;)Ln60;
    .locals 28

    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_48

    iget-object v2, v0, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->c:Lj1;

    iget-object v3, v0, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->e:Lu;

    iget-object v4, v0, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->b:Lya;

    iget-object v5, v4, Lya;->a:Lf1;

    iget-object v4, v4, Lya;->b:Lb0;

    sget-object v6, Lbw5;->a:Lf1;

    invoke-virtual {v5, v6}, Lq1;->s(Lq1;)Z

    move-result v6

    if-eqz v6, :cond_0

    new-instance v1, Ldw6;

    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    invoke-static {v4}, Ltv6;->k(Ljava/lang/Object;)Ltv6;

    move-result-object v2

    invoke-static {v2}, Lfi8;->e(Ltv6;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ldw6;-><init>(Ljava/lang/String;[B)V

    return-object v1

    :cond_0
    sget-object v6, Lbw5;->b:Lf1;

    invoke-virtual {v5, v6}, Lq1;->s(Lq1;)Z

    move-result v6

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v6, :cond_2

    new-instance v1, Lnj5;

    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    array-length v2, v0

    div-int/2addr v2, v7

    new-array v3, v2, [S

    :goto_0
    if-eq v8, v2, :cond_1

    mul-int/lit8 v4, v8, 0x2

    aget-byte v5, v0, v4

    and-int/lit16 v5, v5, 0xff

    add-int/2addr v4, v9

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v4, v5

    int-to-short v4, v4

    aput-short v4, v3, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_1
    invoke-direct {v1, v3}, Lnj5;-><init>([S)V

    return-object v1

    :cond_2
    sget-object v6, Ltv5;->a:Lf1;

    invoke-virtual {v5, v6}, Lq1;->s(Lq1;)Z

    move-result v6

    const/16 v10, 0x40

    const/4 v11, 0x4

    if-eqz v6, :cond_7

    new-instance v0, Lp82;

    iget-object v2, v2, Lj1;->a:[B

    invoke-direct {v0, v2}, Lj1;-><init>([B)V

    array-length v4, v2

    if-ne v4, v10, :cond_3

    goto :goto_1

    :cond_3
    invoke-static {v2}, Lfi8;->b([B)Z

    move-result v4

    if-nez v4, :cond_4

    aget-byte v4, v2, v8

    if-ne v4, v11, :cond_4

    invoke-static {v2}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v1

    :cond_4
    if-eqz v1, :cond_5

    invoke-static {v1}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    :cond_5
    :goto_1
    iget-object v0, v0, Lj1;->a:[B

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Lu;->C()[B

    move-result-object v1

    array-length v2, v0

    invoke-static {v0, v11, v2}, Lms8;->t([BII)[B

    move-result-object v0

    invoke-static {v0}, Lm24;->a(Ljava/lang/Object;)Lm24;

    move-result-object v0

    invoke-static {v1}, Ln24;->a(Ljava/lang/Object;)Ln24;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v0

    :cond_6
    array-length v1, v0

    invoke-static {v0, v11, v1}, Lms8;->t([BII)[B

    move-result-object v0

    invoke-static {v0}, Lm24;->a(Ljava/lang/Object;)Lm24;

    move-result-object v0

    return-object v0

    :cond_7
    sget-object v6, Lvg0;->d:Lf1;

    invoke-virtual {v5, v6}, Lf1;->F(Lf1;)Z

    move-result v6

    const-string v12, "unrecognized version"

    const/4 v13, 0x3

    if-nez v6, :cond_42

    sget-object v6, Lvg0;->O:Lf1;

    invoke-virtual {v5, v6}, Lf1;->F(Lf1;)Z

    move-result v6

    if-eqz v6, :cond_8

    goto/16 :goto_13

    :cond_8
    sget-object v6, Lfi8;->L:Ljava/util/HashMap;

    invoke-virtual {v6, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_c

    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lrr6;

    new-instance v3, Lp82;

    iget-object v2, v2, Lj1;->a:[B

    invoke-direct {v3, v2}, Lj1;-><init>([B)V

    iget-object v4, v0, Lrr6;->a:Lpr6;

    invoke-interface {v4}, Lpr6;->getN()I

    move-result v4

    mul-int/2addr v4, v11

    array-length v5, v2

    if-ne v5, v4, :cond_9

    goto :goto_2

    :cond_9
    invoke-static {v2}, Lfi8;->b([B)Z

    move-result v4

    if-nez v4, :cond_a

    aget-byte v4, v2, v8

    if-ne v4, v11, :cond_a

    invoke-static {v2}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v1

    :cond_a
    if-eqz v1, :cond_b

    invoke-static {v1}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v3

    :cond_b
    :goto_2
    new-instance v1, Lsr6;

    iget-object v2, v3, Lj1;->a:[B

    invoke-direct {v1, v0, v2}, Lsr6;-><init>(Lrr6;[B)V

    return-object v1

    :cond_c
    sget-object v6, Lvg0;->b0:Lf1;

    invoke-virtual {v5, v6}, Lf1;->F(Lf1;)Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    sget-object v1, Lfi8;->h:Ljava/util/HashMap;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg06;

    new-instance v2, Lh06;

    invoke-direct {v2, v1, v0}, Lh06;-><init>(Lg06;[B)V

    return-object v2

    :cond_d
    sget-object v6, Lvg0;->H0:Lf1;

    invoke-virtual {v5, v6}, Lf1;->F(Lf1;)Z

    move-result v6

    const/4 v14, 0x7

    const/4 v15, 0x6

    const/4 v10, 0x5

    if-eqz v6, :cond_11

    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    if-eqz v0, :cond_10

    new-instance v2, Lty0;

    invoke-static {v0}, Lv1;->B(Ljava/lang/Object;)Lv1;

    move-result-object v0

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0, v8}, Lv1;->C(I)Lb0;

    move-result-object v3

    invoke-static {v3}, Lt0;->x(Ljava/lang/Object;)Lt0;

    move-result-object v3

    invoke-virtual {v3}, Lt0;->C()I

    move-result v3

    iput v3, v2, Lty0;->a:I

    if-nez v3, :cond_f

    invoke-virtual {v0, v9}, Lv1;->C(I)Lb0;

    move-result-object v1

    invoke-static {v1}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v1

    iget-object v1, v1, Lj1;->a:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v1

    iput-object v1, v2, Lty0;->b:[B

    invoke-virtual {v0, v7}, Lv1;->C(I)Lb0;

    move-result-object v1

    invoke-static {v1}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v1

    iget-object v1, v1, Lj1;->a:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v1

    iput-object v1, v2, Lty0;->c:[B

    invoke-virtual {v0, v13}, Lv1;->C(I)Lb0;

    move-result-object v1

    invoke-static {v1}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v1

    iget-object v1, v1, Lj1;->a:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v1

    iput-object v1, v2, Lty0;->d:[B

    invoke-virtual {v0, v11}, Lv1;->C(I)Lb0;

    move-result-object v1

    invoke-static {v1}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v1

    iget-object v1, v1, Lj1;->a:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v1

    iput-object v1, v2, Lty0;->e:[B

    invoke-virtual {v0, v10}, Lv1;->C(I)Lb0;

    move-result-object v1

    invoke-static {v1}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v1

    iget-object v1, v1, Lj1;->a:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v1

    iput-object v1, v2, Lty0;->f:[B

    invoke-virtual {v0}, Lv1;->size()I

    move-result v1

    if-ne v1, v14, :cond_e

    invoke-virtual {v0, v15}, Lv1;->C(I)Lb0;

    move-result-object v0

    invoke-static {v0}, Lvy0;->k(Lb0;)Lvy0;

    move-result-object v0

    iput-object v0, v2, Lty0;->k:Lvy0;

    :cond_e
    move-object v1, v2

    goto :goto_3

    :cond_f
    invoke-static {v12}, Lc6;->f(Ljava/lang/String;)V

    return-object v1

    :cond_10
    :goto_3
    sget-object v0, Lfi8;->n:Ljava/util/HashMap;

    invoke-virtual {v0, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lsy0;

    new-instance v2, Luy0;

    iget-object v0, v1, Lty0;->b:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v4

    iget-object v0, v1, Lty0;->c:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v5

    iget-object v0, v1, Lty0;->d:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v6

    iget-object v0, v1, Lty0;->e:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v7

    iget-object v0, v1, Lty0;->f:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v8

    invoke-direct/range {v2 .. v8}, Luy0;-><init>(Lsy0;[B[B[B[B[B)V

    return-object v2

    :cond_11
    sget-object v6, Lvg0;->S0:Lf1;

    invoke-virtual {v5, v6}, Lf1;->F(Lf1;)Z

    move-result v6

    if-eqz v6, :cond_12

    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    sget-object v1, Lfi8;->j:Ljava/util/HashMap;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lqs3;

    new-instance v2, Lrs3;

    invoke-direct {v2, v1, v9}, Lei0;-><init>(Ljava/lang/Object;Z)V

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v0

    iput-object v0, v2, Lrs3;->c:[B

    return-object v2

    :cond_12
    sget-object v6, Lvg0;->Z0:Lf1;

    invoke-virtual {v5, v6}, Lf1;->F(Lf1;)Z

    move-result v6

    if-eqz v6, :cond_13

    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    sget-object v1, Lfi8;->l:Ljava/util/HashMap;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbr6;

    new-instance v2, Lcr6;

    invoke-direct {v2, v1, v9}, Lei0;-><init>(Ljava/lang/Object;Z)V

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v0

    iput-object v0, v2, Lcr6;->c:[B

    return-object v2

    :cond_13
    sget-object v6, Lvg0;->s1:Lf1;

    invoke-virtual {v5, v6}, Lf1;->F(Lf1;)Z

    move-result v6

    if-eqz v6, :cond_14

    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    sget-object v1, Lfi8;->r:Ljava/util/HashMap;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lxj5;

    new-instance v2, Lyj5;

    invoke-direct {v2, v1, v0}, Lyj5;-><init>(Lxj5;[B)V

    return-object v2

    :cond_14
    sget-object v6, Lpj5;->L:Lf1;

    invoke-virtual {v5, v6}, Lq1;->s(Lq1;)Z

    move-result v6

    const-string v12, "invalid "

    move/from16 v17, v14

    const-string v14, "inconsistent "

    move-object/from16 v18, v1

    const-string v1, " private key"

    if-nez v6, :cond_39

    sget-object v6, Lpj5;->M:Lf1;

    invoke-virtual {v5, v6}, Lq1;->s(Lq1;)Z

    move-result v6

    if-nez v6, :cond_39

    sget-object v6, Lpj5;->N:Lf1;

    invoke-virtual {v5, v6}, Lq1;->s(Lq1;)Z

    move-result v6

    if-eqz v6, :cond_15

    goto/16 :goto_10

    :cond_15
    sget-object v6, Lvg0;->C1:Lf1;

    invoke-virtual {v5, v6}, Lf1;->F(Lf1;)Z

    move-result v6

    if-eqz v6, :cond_16

    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    invoke-static {v0}, Lv1;->B(Ljava/lang/Object;)Lv1;

    move-result-object v0

    sget-object v1, Lfi8;->v:Ljava/util/HashMap;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v15, v1

    check-cast v15, Luj5;

    new-instance v14, Lvj5;

    invoke-virtual {v0, v8}, Lv1;->C(I)Lb0;

    move-result-object v1

    invoke-static {v1}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v1

    iget-object v1, v1, Lj1;->a:[B

    invoke-virtual {v0, v9}, Lv1;->C(I)Lb0;

    move-result-object v2

    invoke-static {v2}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v2

    iget-object v2, v2, Lj1;->a:[B

    invoke-virtual {v0, v7}, Lv1;->C(I)Lb0;

    move-result-object v3

    invoke-static {v3}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v3

    iget-object v3, v3, Lj1;->a:[B

    invoke-virtual {v0, v13}, Lv1;->C(I)Lb0;

    move-result-object v0

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    move-object/from16 v19, v0

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    invoke-direct/range {v14 .. v19}, Lvj5;-><init>(Luj5;[B[B[B[B)V

    return-object v14

    :cond_16
    sget-object v6, Lvg0;->J1:Lf1;

    invoke-virtual {v5, v6}, Lf1;->F(Lf1;)Z

    move-result v6

    if-eqz v6, :cond_17

    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    invoke-static {v0}, Lv1;->B(Ljava/lang/Object;)Lv1;

    move-result-object v0

    sget-object v1, Lfi8;->x:Ljava/util/HashMap;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v15, v1

    check-cast v15, Lov6;

    new-instance v14, Lpv6;

    invoke-virtual {v0, v8}, Lv1;->C(I)Lb0;

    move-result-object v1

    invoke-static {v1}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v1

    iget-object v1, v1, Lj1;->a:[B

    invoke-virtual {v0, v9}, Lv1;->C(I)Lb0;

    move-result-object v2

    invoke-static {v2}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v2

    iget-object v2, v2, Lj1;->a:[B

    invoke-virtual {v0, v7}, Lv1;->C(I)Lb0;

    move-result-object v3

    invoke-static {v3}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v3

    iget-object v3, v3, Lj1;->a:[B

    invoke-virtual {v0, v13}, Lv1;->C(I)Lb0;

    move-result-object v4

    invoke-static {v4}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v4

    iget-object v4, v4, Lj1;->a:[B

    invoke-virtual {v0, v11}, Lv1;->C(I)Lb0;

    move-result-object v0

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    move-object/from16 v20, v0

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    invoke-direct/range {v14 .. v20}, Lpv6;-><init>(Lov6;[B[B[B[B[B)V

    return-object v14

    :cond_17
    sget-object v6, Lfi8;->J:Ljava/util/HashMap;

    invoke-virtual {v6, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_1f

    new-instance v0, Lp82;

    iget-object v2, v2, Lj1;->a:[B

    invoke-direct {v0, v2}, Lj1;-><init>([B)V

    const/16 v4, 0x20

    array-length v7, v2

    if-ne v7, v4, :cond_18

    goto :goto_4

    :cond_18
    invoke-static {v2}, Lfi8;->c([B)Lq1;

    move-result-object v2

    instance-of v4, v2, Lj1;

    if-eqz v4, :cond_19

    invoke-static {v2}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    goto :goto_4

    :cond_19
    instance-of v4, v2, Lv1;

    if-eqz v4, :cond_1a

    invoke-static {v2}, Lv1;->B(Ljava/lang/Object;)Lv1;

    move-result-object v0

    :cond_1a
    :goto_4
    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lh45;

    if-eqz v3, :cond_1b

    invoke-static {v2, v3}, Lfb6;->b(Lh45;Lu;)Lj45;

    move-result-object v3

    goto :goto_5

    :cond_1b
    move-object/from16 v3, v18

    :goto_5
    instance-of v4, v0, Lj1;

    if-eqz v4, :cond_1c

    new-instance v1, Li45;

    check-cast v0, Lj1;

    iget-object v0, v0, Lj1;->a:[B

    invoke-direct {v1, v2, v0, v3}, Li45;-><init>(Lh45;[BLj45;)V

    return-object v1

    :cond_1c
    instance-of v4, v0, Lv1;

    if-eqz v4, :cond_1e

    check-cast v0, Lv1;

    invoke-virtual {v0, v8}, Lv1;->C(I)Lb0;

    move-result-object v4

    invoke-static {v4}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v4

    iget-object v4, v4, Lj1;->a:[B

    invoke-virtual {v0, v9}, Lv1;->C(I)Lb0;

    move-result-object v0

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    new-instance v5, Li45;

    invoke-direct {v5, v2, v4, v3}, Li45;-><init>(Lh45;[BLj45;)V

    invoke-virtual {v5}, Li45;->getEncoded()[B

    move-result-object v3

    invoke-static {v3, v0}, Lms8;->r([B[B)Z

    move-result v0

    if-eqz v0, :cond_1d

    return-object v5

    :cond_1d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v2, Lh45;->b:Ljava/lang/String;

    invoke-static {v0, v2, v1}, Ldj7;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lc6;->f(Ljava/lang/String;)V

    return-object v18

    :cond_1e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v2, Lh45;->b:Ljava/lang/String;

    invoke-static {v0, v2, v1}, Ldj7;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lc6;->f(Ljava/lang/String;)V

    return-object v18

    :cond_1f
    sget-object v1, Lvg0;->t0:Lf1;

    invoke-virtual {v5, v1}, Lq1;->s(Lq1;)Z

    move-result v1

    if-nez v1, :cond_33

    sget-object v1, Lvg0;->u0:Lf1;

    invoke-virtual {v5, v1}, Lq1;->s(Lq1;)Z

    move-result v1

    if-nez v1, :cond_33

    sget-object v1, Lvg0;->v0:Lf1;

    invoke-virtual {v5, v1}, Lq1;->s(Lq1;)Z

    move-result v1

    if-eqz v1, :cond_20

    goto/16 :goto_f

    :cond_20
    sget-object v1, Lvg0;->r0:Lf1;

    invoke-virtual {v5, v1}, Lq1;->s(Lq1;)Z

    move-result v1

    if-nez v1, :cond_32

    sget-object v1, Lvg0;->s0:Lf1;

    invoke-virtual {v5, v1}, Lq1;->s(Lq1;)Z

    move-result v1

    if-eqz v1, :cond_21

    goto/16 :goto_e

    :cond_21
    sget-object v1, Lvg0;->p0:Lf1;

    invoke-virtual {v5, v1}, Lq1;->s(Lq1;)Z

    move-result v1

    if-nez v1, :cond_31

    sget-object v1, Lvg0;->q0:Lf1;

    invoke-virtual {v5, v1}, Lq1;->s(Lq1;)Z

    move-result v1

    if-eqz v1, :cond_22

    goto/16 :goto_d

    :cond_22
    sget-object v1, Lvg0;->Q1:Lf1;

    invoke-virtual {v5, v1}, Lf1;->F(Lf1;)Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    sget-object v1, Lfi8;->B:Ljava/util/HashMap;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfi0;

    iget v2, v1, Lfi0;->b:I

    iget v3, v1, Lfi0;->b:I

    add-int/lit8 v2, v2, 0x7

    div-int/lit8 v2, v2, 0x8

    invoke-static {v0, v8, v2}, Lms8;->t([BII)[B

    move-result-object v2

    add-int/lit8 v4, v3, 0x7

    div-int/lit8 v4, v4, 0x8

    add-int/lit8 v5, v3, 0x7

    div-int/lit8 v5, v5, 0x8

    mul-int/2addr v5, v7

    invoke-static {v0, v4, v5}, Lms8;->t([BII)[B

    move-result-object v4

    add-int/lit8 v3, v3, 0x7

    div-int/lit8 v3, v3, 0x8

    mul-int/2addr v3, v7

    array-length v5, v0

    invoke-static {v0, v3, v5}, Lms8;->t([BII)[B

    move-result-object v0

    new-instance v3, Lgi0;

    invoke-direct {v3, v1, v9}, Lei0;-><init>(Ljava/lang/Object;Z)V

    invoke-static {v2}, Lms8;->k([B)[B

    move-result-object v1

    iput-object v1, v3, Lgi0;->c:[B

    invoke-static {v4}, Lms8;->k([B)[B

    move-result-object v1

    iput-object v1, v3, Lgi0;->d:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v0

    iput-object v0, v3, Lgi0;->e:[B

    return-object v3

    :cond_23
    sget-object v1, Lvg0;->U1:Lf1;

    invoke-virtual {v5, v1}, Lf1;->F(Lf1;)Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    sget-object v1, Lfi8;->D:Ljava/util/HashMap;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lj24;

    new-instance v2, Lk24;

    invoke-direct {v2, v1, v0}, Lk24;-><init>(Lj24;[B)V

    return-object v2

    :cond_24
    sget-object v1, Lvg0;->z0:Lf1;

    invoke-virtual {v5, v1}, Lf1;->F(Lf1;)Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    sget-object v1, Lfi8;->F:Ljava/util/HashMap;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lre6;

    new-instance v2, Lse6;

    invoke-direct {v2, v1, v0}, Lse6;-><init>(Lre6;[B)V

    return-object v2

    :cond_25
    sget-object v1, Lbw5;->c:Lf1;

    invoke-virtual {v5, v1}, Lq1;->s(Lq1;)Z

    move-result v1

    const-string v2, "ClassNotFoundException processing BDS state: "

    if-eqz v1, :cond_29

    invoke-static {v4}, Lhx8;->k(Ljava/lang/Object;)Lhx8;

    move-result-object v1

    iget-object v3, v1, Lhx8;->c:Lya;

    iget-object v3, v3, Lya;->a:Lf1;

    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    if-eqz v0, :cond_26

    new-instance v4, Lsx8;

    invoke-static {v0}, Lv1;->B(Ljava/lang/Object;)Lv1;

    move-result-object v0

    invoke-direct {v4, v0}, Lsx8;-><init>(Lv1;)V

    goto :goto_6

    :cond_26
    move-object/from16 v4, v18

    :goto_6
    :try_start_0
    new-instance v0, Lvg6;

    new-instance v5, Lrx8;

    iget v1, v1, Lhx8;->b:I

    invoke-static {v3}, Lfi8;->a(Lf1;)Lhl2;

    move-result-object v6

    invoke-direct {v5, v1, v6}, Lrx8;-><init>(ILhl2;)V

    invoke-direct {v0, v5}, Lvg6;-><init>(Lrx8;)V

    iget v1, v4, Lsx8;->b:I

    iget-object v5, v4, Lsx8;->n:[B

    iput v1, v0, Lvg6;->a:I

    iget-object v1, v4, Lsx8;->c:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v1

    invoke-static {v1}, Ljd4;->g([B)[B

    move-result-object v1

    iput-object v1, v0, Lvg6;->d:Ljava/lang/Object;

    iget-object v1, v4, Lsx8;->d:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v1

    invoke-static {v1}, Ljd4;->g([B)[B

    move-result-object v1

    iput-object v1, v0, Lvg6;->e:Ljava/lang/Object;

    iget-object v1, v4, Lsx8;->e:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v1

    invoke-static {v1}, Ljd4;->g([B)[B

    move-result-object v1

    iput-object v1, v0, Lvg6;->f:Ljava/lang/Object;

    iget-object v1, v4, Lsx8;->f:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v1

    invoke-static {v1}, Ljd4;->g([B)[B

    move-result-object v1

    iput-object v1, v0, Lvg6;->g:Ljava/lang/Object;

    iget v1, v4, Lsx8;->a:I

    if-eqz v1, :cond_27

    iget v1, v4, Lsx8;->k:I

    iput v1, v0, Lvg6;->b:I

    goto :goto_7

    :catch_0
    move-exception v0

    goto :goto_8

    :cond_27
    :goto_7
    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v1

    if-eqz v1, :cond_28

    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v1

    const-class v4, Llh0;

    invoke-static {v1, v4}, Ljd4;->l([BLjava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llh0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Llh0;

    invoke-direct {v4, v1, v3}, Llh0;-><init>(Llh0;Lf1;)V

    iput-object v4, v0, Lvg6;->h:Ljava/lang/Object;

    :cond_28
    new-instance v1, Ltx8;

    invoke-direct {v1, v0}, Ltx8;-><init>(Lvg6;)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :goto_8
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lc6;->k(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v18

    :cond_29
    sget-object v1, Lbw5;->d:Lf1;

    invoke-virtual {v5, v1}, Lq1;->s(Lq1;)Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-static {v4}, Ljx8;->k(Ljava/lang/Object;)Ljx8;

    move-result-object v1

    iget-object v3, v1, Ljx8;->d:Lya;

    iget-object v3, v3, Lya;->a:Lf1;

    :try_start_1
    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    if-eqz v0, :cond_2a

    new-instance v4, Llx8;

    invoke-static {v0}, Lv1;->B(Ljava/lang/Object;)Lv1;

    move-result-object v0

    invoke-direct {v4, v0}, Llx8;-><init>(Lv1;)V

    goto :goto_9

    :cond_2a
    move-object/from16 v4, v18

    :goto_9
    new-instance v0, Lmx8;

    new-instance v5, Lkx8;

    iget v6, v1, Ljx8;->b:I

    iget v1, v1, Ljx8;->c:I

    invoke-static {v3}, Lfi8;->a(Lf1;)Lhl2;

    move-result-object v7

    invoke-direct {v5, v6, v1, v7}, Lkx8;-><init>(IILhl2;)V

    invoke-direct {v0, v5}, Lmx8;-><init>(Lkx8;)V

    iget-wide v7, v4, Llx8;->b:J

    iget-object v1, v4, Llx8;->n:[B

    iput-wide v7, v0, Lmx8;->b:J

    iget-object v5, v4, Llx8;->d:[B

    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v5

    invoke-static {v5}, Ljd4;->g([B)[B

    move-result-object v5

    iput-object v5, v0, Lmx8;->d:[B

    iget-object v5, v4, Llx8;->e:[B

    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v5

    invoke-static {v5}, Ljd4;->g([B)[B

    move-result-object v5

    iput-object v5, v0, Lmx8;->e:[B

    iget-object v5, v4, Llx8;->f:[B

    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v5

    invoke-static {v5}, Ljd4;->g([B)[B

    move-result-object v5

    iput-object v5, v0, Lmx8;->f:[B

    iget-object v5, v4, Llx8;->k:[B

    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v5

    invoke-static {v5}, Ljd4;->g([B)[B

    move-result-object v5

    iput-object v5, v0, Lmx8;->g:[B

    iget v5, v4, Llx8;->a:I

    if-eqz v5, :cond_2b

    iget-wide v4, v4, Llx8;->c:J

    iput-wide v4, v0, Lmx8;->c:J

    goto :goto_a

    :catch_1
    move-exception v0

    goto :goto_c

    :cond_2b
    :goto_a
    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v4

    if-eqz v4, :cond_2d

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v1

    const-class v4, Lmh0;

    invoke-static {v1, v4}, Ljd4;->l([BLjava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmh0;

    invoke-virtual {v1, v3}, Lmh0;->a(Lf1;)Lmh0;

    move-result-object v1

    iget-wide v3, v1, Lmh0;->b:J

    const-wide/16 v7, 0x0

    cmp-long v3, v3, v7

    if-nez v3, :cond_2c

    new-instance v3, Lmh0;

    const-wide/16 v4, 0x1

    shl-long v6, v4, v6

    sub-long/2addr v6, v4

    invoke-direct {v3, v1, v6, v7}, Lmh0;-><init>(Lmh0;J)V

    iput-object v3, v0, Lmx8;->h:Lmh0;

    goto :goto_b

    :cond_2c
    iput-object v1, v0, Lmx8;->h:Lmh0;

    :cond_2d
    :goto_b
    new-instance v1, Lnx8;

    invoke-direct {v1, v0}, Lnx8;-><init>(Lmx8;)V
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    return-object v1

    :goto_c
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lc6;->k(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v18

    :cond_2e
    sget-object v1, Lvg0;->Y1:Lf1;

    invoke-virtual {v5, v1}, Lf1;->F(Lf1;)Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    sget-object v1, Lfi8;->N:Ljava/util/HashMap;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lm95;

    new-instance v2, Ln95;

    invoke-direct {v2, v1, v0}, Ln95;-><init>(Lm95;[B)V

    return-object v2

    :cond_2f
    sget-object v1, Lvg0;->d2:Lf1;

    invoke-virtual {v5, v1}, Lf1;->F(Lf1;)Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    sget-object v1, Lfi8;->P:Ljava/util/HashMap;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lti7;

    new-instance v2, Lui7;

    invoke-direct {v2, v1, v0}, Lui7;-><init>(Lti7;[B)V

    return-object v2

    :cond_30
    const-string v0, "algorithm identifier in private key not recognised"

    invoke-static {v0}, Lg84;->h(Ljava/lang/String;)V

    return-object v18

    :cond_31
    :goto_d
    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    invoke-static {v0}, Ll33;->k(Lq1;)Ll33;

    move-result-object v0

    sget-object v1, Lfi8;->t:Ljava/util/HashMap;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lk33;

    new-instance v2, Lm33;

    iget-object v1, v0, Ll33;->b:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v4

    iget-object v1, v0, Ll33;->c:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v5

    iget-object v1, v0, Ll33;->d:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v6

    iget-object v0, v0, Ll33;->e:Ln33;

    iget-object v7, v0, Ln33;->a:[B

    invoke-direct/range {v2 .. v7}, Lm33;-><init>(Lk33;[B[B[B[B)V

    return-object v2

    :cond_32
    :goto_e
    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    invoke-static {v0}, Ll33;->k(Lq1;)Ll33;

    move-result-object v0

    sget-object v1, Lfi8;->t:Ljava/util/HashMap;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lk33;

    new-instance v2, Lm33;

    iget-object v1, v0, Ll33;->b:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v4

    iget-object v1, v0, Ll33;->c:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v5

    iget-object v1, v0, Ll33;->d:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v6

    iget-object v0, v0, Ll33;->e:Ln33;

    iget-object v7, v0, Ln33;->a:[B

    invoke-direct/range {v2 .. v7}, Lm33;-><init>(Lk33;[B[B[B[B)V

    return-object v2

    :cond_33
    :goto_f
    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    sget-object v1, Lfi8;->z:Ljava/util/HashMap;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lol2;

    instance-of v2, v0, Lv1;

    if-eqz v2, :cond_36

    invoke-static {v0}, Lv1;->B(Ljava/lang/Object;)Lv1;

    move-result-object v0

    invoke-virtual {v0, v8}, Lv1;->C(I)Lb0;

    move-result-object v2

    invoke-static {v2}, Lt0;->x(Ljava/lang/Object;)Lt0;

    move-result-object v2

    invoke-virtual {v2}, Lt0;->C()I

    move-result v2

    if-nez v2, :cond_35

    if-eqz v3, :cond_34

    invoke-static {v1, v3}, Lab6;->b(Lol2;Lu;)Lql2;

    move-result-object v2

    new-instance v19, Lpl2;

    invoke-virtual {v0, v9}, Lv1;->C(I)Lb0;

    move-result-object v3

    invoke-static {v3}, Lu;->B(Ljava/lang/Object;)Lu;

    move-result-object v3

    invoke-virtual {v3}, Lu;->C()[B

    move-result-object v21

    invoke-virtual {v0, v7}, Lv1;->C(I)Lb0;

    move-result-object v3

    invoke-static {v3}, Lu;->B(Ljava/lang/Object;)Lu;

    move-result-object v3

    invoke-virtual {v3}, Lu;->C()[B

    move-result-object v22

    invoke-virtual {v0, v13}, Lv1;->C(I)Lb0;

    move-result-object v3

    invoke-static {v3}, Lu;->B(Ljava/lang/Object;)Lu;

    move-result-object v3

    invoke-virtual {v3}, Lu;->C()[B

    move-result-object v23

    invoke-virtual {v0, v11}, Lv1;->C(I)Lb0;

    move-result-object v3

    invoke-static {v3}, Lu;->B(Ljava/lang/Object;)Lu;

    move-result-object v3

    invoke-virtual {v3}, Lu;->C()[B

    move-result-object v24

    invoke-virtual {v0, v10}, Lv1;->C(I)Lb0;

    move-result-object v3

    invoke-static {v3}, Lu;->B(Ljava/lang/Object;)Lu;

    move-result-object v3

    invoke-virtual {v3}, Lu;->C()[B

    move-result-object v25

    invoke-virtual {v0, v15}, Lv1;->C(I)Lb0;

    move-result-object v0

    invoke-static {v0}, Lu;->B(Ljava/lang/Object;)Lu;

    move-result-object v0

    invoke-virtual {v0}, Lu;->C()[B

    move-result-object v26

    iget-object v0, v2, Lql2;->d:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v27

    move-object/from16 v20, v1

    invoke-direct/range {v19 .. v27}, Lpl2;-><init>(Lol2;[B[B[B[B[B[B[B)V

    return-object v19

    :cond_34
    move-object/from16 v20, v1

    new-instance v19, Lpl2;

    invoke-virtual {v0, v9}, Lv1;->C(I)Lb0;

    move-result-object v1

    invoke-static {v1}, Lu;->B(Ljava/lang/Object;)Lu;

    move-result-object v1

    invoke-virtual {v1}, Lu;->C()[B

    move-result-object v21

    invoke-virtual {v0, v7}, Lv1;->C(I)Lb0;

    move-result-object v1

    invoke-static {v1}, Lu;->B(Ljava/lang/Object;)Lu;

    move-result-object v1

    invoke-virtual {v1}, Lu;->C()[B

    move-result-object v22

    invoke-virtual {v0, v13}, Lv1;->C(I)Lb0;

    move-result-object v1

    invoke-static {v1}, Lu;->B(Ljava/lang/Object;)Lu;

    move-result-object v1

    invoke-virtual {v1}, Lu;->C()[B

    move-result-object v23

    invoke-virtual {v0, v11}, Lv1;->C(I)Lb0;

    move-result-object v1

    invoke-static {v1}, Lu;->B(Ljava/lang/Object;)Lu;

    move-result-object v1

    invoke-virtual {v1}, Lu;->C()[B

    move-result-object v24

    invoke-virtual {v0, v10}, Lv1;->C(I)Lb0;

    move-result-object v1

    invoke-static {v1}, Lu;->B(Ljava/lang/Object;)Lu;

    move-result-object v1

    invoke-virtual {v1}, Lu;->C()[B

    move-result-object v25

    invoke-virtual {v0, v15}, Lv1;->C(I)Lb0;

    move-result-object v0

    invoke-static {v0}, Lu;->B(Ljava/lang/Object;)Lu;

    move-result-object v0

    invoke-virtual {v0}, Lu;->C()[B

    move-result-object v26

    const/16 v27, 0x0

    invoke-direct/range {v19 .. v27}, Lpl2;-><init>(Lol2;[B[B[B[B[B[B[B)V

    return-object v19

    :cond_35
    const-string v0, "unknown private key version: "

    invoke-static {v2, v0}, Lfz5;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ly5;->m(Ljava/lang/String;)V

    return-object v18

    :cond_36
    instance-of v2, v0, Lp82;

    if-eqz v2, :cond_38

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    if-eqz v3, :cond_37

    invoke-static {v1, v3}, Lab6;->b(Lol2;Lu;)Lql2;

    move-result-object v2

    new-instance v3, Lpl2;

    invoke-direct {v3, v1, v0, v2}, Lpl2;-><init>(Lol2;[BLql2;)V

    return-object v3

    :cond_37
    new-instance v2, Lpl2;

    move-object/from16 v3, v18

    invoke-direct {v2, v1, v0, v3}, Lpl2;-><init>(Lol2;[BLql2;)V

    return-object v2

    :cond_38
    move-object/from16 v3, v18

    const-string v0, "not supported"

    invoke-static {v0}, Ly5;->m(Ljava/lang/String;)V

    return-object v3

    :cond_39
    :goto_10
    new-instance v0, Lp82;

    iget-object v2, v2, Lj1;->a:[B

    invoke-direct {v0, v2}, Lj1;-><init>([B)V

    array-length v4, v2

    const/16 v6, 0x40

    if-ne v4, v6, :cond_3a

    goto :goto_11

    :cond_3a
    invoke-static {v2}, Lfi8;->c([B)Lq1;

    move-result-object v2

    instance-of v4, v2, Lj1;

    if-eqz v4, :cond_3b

    invoke-static {v2}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    goto :goto_11

    :cond_3b
    instance-of v4, v2, Lv1;

    if-eqz v4, :cond_3c

    invoke-static {v2}, Lv1;->B(Ljava/lang/Object;)Lv1;

    move-result-object v0

    :cond_3c
    :goto_11
    sget-object v2, Lfi8;->H:Ljava/util/HashMap;

    invoke-virtual {v2, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lo45;

    if-eqz v3, :cond_3e

    :try_start_2
    invoke-virtual {v3}, Lu;->C()[B

    move-result-object v4

    invoke-static {v4}, Lq1;->t([B)Lq1;

    move-result-object v4

    instance-of v5, v4, Lv1;

    if-eqz v5, :cond_3d

    invoke-static {v4}, Lv1;->B(Ljava/lang/Object;)Lv1;

    move-result-object v4

    new-instance v5, Lr45;

    invoke-virtual {v4, v8}, Lv1;->C(I)Lb0;

    move-result-object v6

    invoke-static {v6}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v6

    iget-object v6, v6, Lj1;->a:[B

    invoke-virtual {v4, v9}, Lv1;->C(I)Lb0;

    move-result-object v4

    invoke-static {v4}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v4

    iget-object v4, v4, Lj1;->a:[B

    invoke-direct {v5, v2, v6, v4}, Lr45;-><init>(Lo45;[B[B)V

    goto :goto_12

    :cond_3d
    invoke-static {v4}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v4

    iget-object v4, v4, Lj1;->a:[B

    new-instance v5, Lr45;

    invoke-direct {v5, v2, v4}, Lr45;-><init>(Lo45;[B)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_12

    :catch_2
    new-instance v4, Lr45;

    invoke-virtual {v3}, Lu;->C()[B

    move-result-object v3

    invoke-direct {v4, v2, v3}, Lr45;-><init>(Lo45;[B)V

    move-object v5, v4

    goto :goto_12

    :cond_3e
    const/4 v5, 0x0

    :goto_12
    instance-of v3, v0, Lj1;

    if-eqz v3, :cond_3f

    new-instance v1, Lp45;

    check-cast v0, Lj1;

    iget-object v0, v0, Lj1;->a:[B

    invoke-direct {v1, v2, v0, v5}, Lp45;-><init>(Lo45;[BLr45;)V

    return-object v1

    :cond_3f
    instance-of v3, v0, Lv1;

    if-eqz v3, :cond_41

    check-cast v0, Lv1;

    invoke-virtual {v0, v8}, Lv1;->C(I)Lb0;

    move-result-object v3

    invoke-static {v3}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v3

    iget-object v3, v3, Lj1;->a:[B

    invoke-virtual {v0, v9}, Lv1;->C(I)Lb0;

    move-result-object v0

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    new-instance v4, Lp45;

    invoke-direct {v4, v2, v3, v5}, Lp45;-><init>(Lo45;[BLr45;)V

    invoke-virtual {v4}, Lp45;->getEncoded()[B

    move-result-object v3

    invoke-static {v3, v0}, Lms8;->r([B[B)Z

    move-result v0

    if-eqz v0, :cond_40

    return-object v4

    :cond_40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v2, Lo45;->a:Ljava/lang/String;

    invoke-static {v0, v2, v1}, Ldj7;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lc6;->f(Ljava/lang/String;)V

    const/16 v18, 0x0

    return-object v18

    :cond_41
    const/16 v18, 0x0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v2, Lo45;->a:Ljava/lang/String;

    invoke-static {v0, v2, v1}, Ldj7;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lc6;->f(Ljava/lang/String;)V

    return-object v18

    :cond_42
    :goto_13
    sget-object v1, Lfi8;->p:Ljava/util/HashMap;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v20, v1

    check-cast v20, Law6;

    invoke-virtual {v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;->l()Lq1;

    move-result-object v0

    instance-of v1, v0, Lv1;

    if-eqz v1, :cond_47

    new-instance v1, Lvv6;

    invoke-static {v0}, Lv1;->B(Ljava/lang/Object;)Lv1;

    move-result-object v0

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0, v8}, Lv1;->C(I)Lb0;

    move-result-object v2

    invoke-static {v2}, Lt0;->x(Ljava/lang/Object;)Lt0;

    move-result-object v2

    invoke-virtual {v2}, Lt0;->C()I

    move-result v2

    iput v2, v1, Lvv6;->a:I

    if-nez v2, :cond_46

    invoke-virtual {v0, v9}, Lv1;->C(I)Lb0;

    move-result-object v2

    invoke-static {v2}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v2

    iget-object v2, v2, Lj1;->a:[B

    invoke-static {v2}, Lms8;->k([B)[B

    move-result-object v2

    iput-object v2, v1, Lvv6;->b:[B

    invoke-virtual {v0, v7}, Lv1;->C(I)Lb0;

    move-result-object v2

    invoke-static {v2}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v2

    iget-object v2, v2, Lj1;->a:[B

    invoke-static {v2}, Lms8;->k([B)[B

    move-result-object v2

    iput-object v2, v1, Lvv6;->c:[B

    invoke-virtual {v0}, Lv1;->size()I

    move-result v2

    if-ne v2, v11, :cond_45

    invoke-virtual {v0, v13}, Lv1;->C(I)Lb0;

    move-result-object v0

    instance-of v2, v0, Lwv6;

    if-eqz v2, :cond_43

    check-cast v0, Lwv6;

    goto :goto_14

    :cond_43
    if-eqz v0, :cond_44

    new-instance v2, Lwv6;

    invoke-static {v0}, Lv1;->B(Ljava/lang/Object;)Lv1;

    move-result-object v0

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0, v8}, Lv1;->C(I)Lb0;

    move-result-object v3

    invoke-static {v3}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v3

    iget-object v3, v3, Lj1;->a:[B

    invoke-static {v3}, Lms8;->k([B)[B

    move-result-object v3

    iput-object v3, v2, Lwv6;->a:[B

    invoke-virtual {v0, v9}, Lv1;->C(I)Lb0;

    move-result-object v0

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v0

    iput-object v0, v2, Lwv6;->b:[B

    move-object v0, v2

    goto :goto_14

    :cond_44
    const/4 v0, 0x0

    :goto_14
    iput-object v0, v1, Lvv6;->d:Lwv6;

    :cond_45
    iget-object v0, v1, Lvv6;->d:Lwv6;

    new-instance v19, Lbw6;

    iget-object v2, v1, Lvv6;->b:[B

    invoke-static {v2}, Lms8;->k([B)[B

    move-result-object v21

    iget-object v1, v1, Lvv6;->c:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v22

    iget-object v1, v0, Lwv6;->a:[B

    invoke-static {v1}, Lms8;->k([B)[B

    move-result-object v23

    iget-object v0, v0, Lwv6;->b:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v24

    invoke-direct/range {v19 .. v24}, Lbw6;-><init>(Law6;[B[B[B[B)V

    return-object v19

    :cond_46
    invoke-static {v12}, Lc6;->f(Ljava/lang/String;)V

    const/16 v18, 0x0

    return-object v18

    :cond_47
    move-object/from16 v1, v20

    new-instance v2, Lbw6;

    invoke-static {v0}, Lj1;->x(Ljava/lang/Object;)Lj1;

    move-result-object v0

    iget-object v0, v0, Lj1;->a:[B

    invoke-direct {v2, v1, v0}, Lbw6;-><init>(Law6;[B)V

    return-object v2

    :cond_48
    move-object/from16 v18, v1

    const-string v0, "keyInfo array null"

    invoke-static {v0}, Lc6;->f(Ljava/lang/String;)V

    return-object v18
.end method

.method public static f(Ljava/io/File;Ljava/util/ArrayList;Lf27;Lcy0;Lzv1;[CLjava/lang/String;ZLny6;JLh07;Lmt3;)V
    .locals 36

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move/from16 v3, p7

    move-object/from16 v4, p8

    move-wide/from16 v5, p9

    move-object/from16 v7, p11

    sget-object v8, Lf51;->a:Ljava/nio/charset/Charset;

    move-object/from16 v9, p6

    invoke-virtual {v9, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v8, v12

    const-string v9, " bytes"

    const/high16 v10, 0x100000

    if-gt v8, v10, :cond_2f

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    new-array v11, v8, [Ljava/lang/String;

    const/4 v14, 0x0

    :goto_0
    if-ge v14, v8, :cond_1

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ley6;

    iget-object v15, v15, Ley6;->a:Ljava/lang/String;

    invoke-static {v15}, Liz1;->A(Ljava/lang/String;)V

    sget-object v10, Lf51;->a:Ljava/nio/charset/Charset;

    invoke-virtual {v15, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v13, v10

    move-object/from16 v17, v11

    const v11, 0xffff

    if-gt v13, v11, :cond_0

    aput-object v15, v17, v14

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v11, v17

    const/high16 v10, 0x100000

    goto :goto_0

    :cond_0
    array-length v0, v10

    const-string v1, "Entry name too large: "

    invoke-static {v0, v1, v9}, Lxs1;->h(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lf6;->g(Ljava/lang/Object;)V

    return-void

    :cond_1
    move-object/from16 v17, v11

    invoke-static/range {v17 .. v17}, Lx50;->A0([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->size()I

    move-result v9

    if-ne v9, v8, :cond_2e

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    new-array v13, v8, [[B

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v8, :cond_2

    aget-object v10, v17, v9

    sget-object v11, Lf51;->a:Ljava/nio/charset/Charset;

    invoke-virtual {v10, v11}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aput-object v10, v13, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    new-array v14, v8, [Ljava/lang/String;

    const/4 v9, 0x0

    :goto_2
    if-ge v9, v8, :cond_5

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ley6;

    iget-object v10, v10, Ley6;->b:Ljava/io/File;

    if-nez v3, :cond_4

    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v11

    if-eqz v11, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v10}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Source path does not exist: "

    invoke-static {v1, v0}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lf6;->g(Ljava/lang/Object;)V

    return-void

    :cond_4
    :goto_3
    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v14, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    new-array v15, v8, [I

    const/4 v9, 0x0

    :goto_4
    const/4 v10, 0x1

    if-ge v9, v8, :cond_d

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v11, v18

    check-cast v11, Ley6;

    iget-boolean v11, v11, Ley6;->c:Z

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v18, Lb07;->a:[I

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Enum;->ordinal()I

    move-result v20

    move/from16 v21, v8

    aget v8, v18, v20

    if-eq v8, v10, :cond_8

    const/4 v10, 0x2

    if-eq v8, v10, :cond_7

    const/4 v10, 0x3

    if-ne v8, v10, :cond_6

    goto :goto_5

    :cond_6
    invoke-static {}, Lq;->j()V

    return-void

    :cond_7
    :goto_5
    new-instance v8, Le27;

    const/4 v10, 0x1

    invoke-direct {v8, v11, v10, v10, v3}, Le27;-><init>(ZZZZ)V

    goto :goto_6

    :cond_8
    new-instance v8, Le27;

    const/4 v10, 0x0

    invoke-direct {v8, v11, v10, v10, v3}, Le27;-><init>(ZZZZ)V

    :goto_6
    iget-boolean v10, v8, Le27;->a:Z

    if-eqz v10, :cond_9

    const/16 v10, 0x8

    goto :goto_7

    :cond_9
    const/4 v10, 0x0

    :goto_7
    iget-boolean v11, v8, Le27;->b:Z

    if-eqz v11, :cond_a

    or-int/lit8 v10, v10, 0x1

    :cond_a
    iget-boolean v11, v8, Le27;->c:Z

    if-eqz v11, :cond_b

    or-int/lit8 v10, v10, 0x4

    :cond_b
    iget-boolean v8, v8, Le27;->d:Z

    if-eqz v8, :cond_c

    or-int/lit8 v10, v10, 0x10

    :cond_c
    aput v10, v15, v9

    add-int/lit8 v9, v9, 0x1

    move/from16 v8, v21

    goto :goto_4

    :cond_d
    move/from16 v18, v10

    const/4 v10, 0x2

    const/16 v17, 0x3

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-array v8, v3, [[Ljava/lang/String;

    const/4 v9, 0x0

    :goto_8
    if-ge v9, v3, :cond_f

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v10, v19

    check-cast v10, Ley6;

    iget-object v10, v10, Ley6;->d:Ljava/util/List;

    move/from16 p7, v3

    if-eqz v10, :cond_e

    const/4 v11, 0x0

    new-array v3, v11, [Ljava/lang/String;

    invoke-interface {v10, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    move-object v11, v3

    check-cast v11, [Ljava/lang/String;

    goto :goto_9

    :cond_e
    const/4 v11, 0x0

    :goto_9
    aput-object v11, v8, v9

    add-int/lit8 v9, v9, 0x1

    move/from16 v3, p7

    const/4 v10, 0x2

    goto :goto_8

    :cond_f
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-array v9, v3, [[Ljava/lang/String;

    const/4 v10, 0x0

    :goto_a
    if-ge v10, v3, :cond_11

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ley6;

    iget-object v11, v11, Ley6;->e:Ljava/util/List;

    move/from16 p7, v3

    move-object/from16 v19, v8

    if-eqz v11, :cond_10

    const/4 v3, 0x0

    new-array v8, v3, [Ljava/lang/String;

    invoke-interface {v11, v8}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    goto :goto_b

    :cond_10
    const/4 v3, 0x0

    :goto_b
    aput-object v3, v9, v10

    add-int/lit8 v10, v10, 0x1

    move/from16 v3, p7

    move-object/from16 v8, v19

    goto :goto_a

    :cond_11
    move-object/from16 v19, v8

    sget-object v3, Loy6;->j:Loy6;

    invoke-static {v1, v3}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_12

    const/4 v10, 0x0

    goto :goto_c

    :cond_12
    instance-of v8, v1, Lpy6;

    if-eqz v8, :cond_2d

    move/from16 v10, v18

    :goto_c
    invoke-static {v1, v3}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    const/4 v3, 0x0

    goto :goto_d

    :cond_13
    instance-of v3, v1, Lpy6;

    if-eqz v3, :cond_2c

    move-object v3, v1

    check-cast v3, Lpy6;

    iget v3, v3, Lpy6;->j:I

    :goto_d
    sget-object v8, Lvy6;->m:Lvy6;

    invoke-static {v2, v8}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    const-wide/16 v21, 0x0

    if-eqz v8, :cond_14

    move/from16 p7, v3

    move-object/from16 v25, v9

    move-wide/from16 v2, v21

    const/4 v8, 0x0

    goto :goto_e

    :cond_14
    instance-of v2, v2, Luy6;

    if-eqz v2, :cond_2b

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v23

    if-eqz p5, :cond_2a

    const/16 v2, 0x10

    new-array v8, v2, [B

    new-array v11, v2, [B

    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v2, v8}, Ljava/security/SecureRandom;->nextBytes([B)V

    invoke-virtual {v2, v11}, Ljava/security/SecureRandom;->nextBytes([B)V

    const/16 v29, 0x1

    const/16 v30, 0x20

    const/16 v27, 0x3

    const/16 v28, 0x4000

    move-object/from16 v25, p5

    move-object/from16 v26, v8

    :try_start_0
    invoke-static/range {v25 .. v30}, Lsy6;->a([C[BIIII)[B

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    move/from16 p7, v3

    :try_start_1
    sget-object v3, Ll27;->Aegis256:Ll27;

    invoke-static {v3, v2, v8, v11}, Lsy6;->d(Ll27;[B[B[B)[B

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-object/from16 v25, v9

    :try_start_2
    new-instance v9, Lcy6;

    invoke-direct {v9, v2, v3, v8, v11}, Lcy6;-><init>([B[B[B[B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long v2, v2, v23

    move-object v8, v9

    :goto_e
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    if-eqz v9, :cond_15

    invoke-virtual {v9}, Ljava/io/File;->mkdirs()Z

    :cond_15
    const-string v9, "before native SBA create"

    invoke-static {v4, v9}, Lx13;->S(Lny6;Ljava/lang/String;)V

    if-eqz v7, :cond_17

    cmp-long v9, v5, v21

    if-gtz v9, :cond_16

    goto :goto_f

    :cond_16
    new-instance v9, Lg27;

    invoke-direct {v9, v7, v5, v6}, Lg27;-><init>(Lh07;J)V

    move-object/from16 v26, v9

    goto :goto_10

    :cond_17
    :goto_f
    move-object/from16 v26, v7

    :goto_10
    sget-object v27, Li07;->Create:Li07;

    sget-object v28, Ll07;->Entry:Ll07;

    sget-object v29, Lm07;->Started:Lm07;

    const/16 v33, 0x0

    const/16 v34, 0x38

    const/16 v30, 0x0

    const-wide/16 v31, 0x0

    invoke-static/range {v26 .. v34}, Lx13;->l(Lh07;Li07;Ll07;Lm07;Ljava/lang/String;JLjava/lang/Long;I)V

    move-object/from16 v7, v26

    move-object/from16 v5, v27

    move-object/from16 v6, v28

    :try_start_3
    sget-object v9, Lcom/swiftapps/sba/SbaArchiveNative;->a:Lcom/swiftapps/sba/SbaArchiveNative;

    if-eqz v8, :cond_18

    const/4 v11, 0x2

    goto :goto_11

    :cond_18
    move/from16 v11, v18

    :goto_11
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v8, :cond_19

    const/16 v21, 0x4

    move/from16 v35, v18

    move/from16 v18, v10

    move v10, v11

    move-object/from16 v11, v20

    move/from16 v20, v21

    move/from16 v21, v35

    goto :goto_12

    :cond_19
    move/from16 v21, v18

    move/from16 v18, v10

    move v10, v11

    move-object/from16 v11, v20

    const/16 v20, 0x0

    :goto_12
    move/from16 v22, v21

    if-eqz v8, :cond_1a

    goto :goto_13

    :cond_1a
    const/16 v21, 0x0

    :goto_13
    if-eqz v8, :cond_1b

    move/from16 v35, v22

    move/from16 v22, v17

    move/from16 v17, v35

    goto :goto_14

    :cond_1b
    move/from16 v17, v22

    const/16 v22, 0x0

    :goto_14
    if-eqz v8, :cond_1c

    const/16 v23, 0x4000

    goto :goto_15

    :cond_1c
    const/16 v23, 0x0

    :goto_15
    if-eqz v8, :cond_1d

    move/from16 v24, v17

    goto :goto_16

    :cond_1d
    const/16 v24, 0x0

    :goto_16
    move/from16 v26, v17

    move-object/from16 v17, v25

    if-eqz v8, :cond_1e

    const/high16 v25, 0x100000

    goto :goto_17

    :cond_1e
    const/16 v25, 0x0

    :goto_17
    if-eqz v8, :cond_1f

    goto :goto_18

    :cond_1f
    const/16 v26, 0x0

    :goto_18
    if-eqz v8, :cond_20

    const/16 v16, 0x20

    move/from16 v27, v16

    goto :goto_19

    :cond_20
    const/16 v27, 0x0

    :goto_19
    if-eqz v8, :cond_21

    move-object/from16 p4, v5

    iget-object v5, v8, Lcy6;->b:Ljava/lang/Object;

    check-cast v5, [B

    move-object/from16 v28, v5

    goto :goto_1b

    :goto_1a
    move-object/from16 v1, p0

    goto/16 :goto_20

    :cond_21
    move-object/from16 p4, v5

    const/16 v28, 0x0

    :goto_1b
    if-eqz v8, :cond_22

    iget-object v5, v8, Lcy6;->c:Ljava/lang/Object;

    check-cast v5, [B

    move-object/from16 v29, v5

    goto :goto_1c

    :cond_22
    const/16 v29, 0x0

    :goto_1c
    if-eqz v8, :cond_23

    iget-object v5, v8, Lcy6;->d:Ljava/lang/Object;

    check-cast v5, [B

    move-object/from16 v30, v5

    goto :goto_1d

    :cond_23
    const/16 v30, 0x0

    :goto_1d
    if-eqz v8, :cond_24

    iget-object v5, v8, Lcy6;->e:Ljava/lang/Object;

    check-cast v5, [B

    move-object/from16 v31, v5

    goto :goto_1e

    :cond_24
    const/16 v31, 0x0

    :goto_1e
    new-instance v5, Lby6;

    invoke-direct {v5, v8, v1, v0}, Lby6;-><init>(Lcy6;Lcy0;Ljava/util/ArrayList;)V

    invoke-static {v7, v4, v5}, Lx13;->Q(Lh07;Lny6;Lrt3;)Lvq;

    move-result-object v32

    move-object/from16 v16, v19

    move/from16 v19, p7

    invoke-virtual/range {v9 .. v32}, Lcom/swiftapps/sba/SbaArchiveNative;->createArchive(ILjava/lang/String;[B[[B[Ljava/lang/String;[I[[Ljava/lang/String;[[Ljava/lang/String;IIIIIIIIII[B[B[B[BLcom/swiftapps/sba/internal/progress/SbaNativeProgressListener;)[J

    move-result-object v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v8, :cond_25

    move-object/from16 v1, p0

    :try_start_4
    invoke-virtual {v8, v1}, Lcy6;->h(Ljava/io/File;)V

    goto :goto_1f

    :catchall_0
    move-exception v0

    goto :goto_21

    :catch_0
    move-exception v0

    goto :goto_20

    :cond_25
    move-object/from16 v1, p0

    :goto_1f
    invoke-static {v0, v2, v3}, Ltu0;->A([JJ)Lqy6;

    move-result-object v0

    move-object/from16 v2, p12

    invoke-interface {v2, v0}, Lmt3;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v8, :cond_26

    invoke-virtual {v8}, Lcy6;->e()V

    :cond_26
    sget-object v29, Lm07;->Completed:Lm07;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v31

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v33

    const/16 v34, 0x8

    const/16 v30, 0x0

    move-object/from16 v27, p4

    move-object/from16 v28, v6

    move-object/from16 v26, v7

    invoke-static/range {v26 .. v34}, Lx13;->l(Lh07;Li07;Ll07;Lm07;Ljava/lang/String;JLjava/lang/Long;I)V

    sget-object v28, Ll07;->Finalize:Ll07;

    const/16 v33, 0x0

    const/16 v34, 0x38

    const-wide/16 v31, 0x0

    invoke-static/range {v26 .. v34}, Lx13;->l(Lh07;Li07;Ll07;Lm07;Ljava/lang/String;JLjava/lang/Long;I)V

    return-void

    :catch_1
    move-exception v0

    goto :goto_1a

    :goto_20
    :try_start_5
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to create native SBA archive \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lw13;->t(Ljava/io/IOException;Ljava/lang/String;)Lyy6;

    move-result-object v0

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :goto_21
    if-eqz v8, :cond_27

    invoke-virtual {v8}, Lcy6;->e()V

    :cond_27
    throw v0

    :catchall_1
    move-exception v0

    goto :goto_23

    :catchall_2
    move-exception v0

    :goto_22
    const/4 v3, 0x0

    goto :goto_23

    :catchall_3
    move-exception v0

    move-object/from16 v8, v26

    const/4 v2, 0x0

    goto :goto_22

    :goto_23
    if-eqz v2, :cond_28

    array-length v1, v2

    const/4 v10, 0x0

    invoke-static {v2, v10, v1, v10}, Ljava/util/Arrays;->fill([BIIB)V

    goto :goto_24

    :cond_28
    const/4 v10, 0x0

    :goto_24
    if-eqz v3, :cond_29

    array-length v1, v3

    invoke-static {v3, v10, v1, v10}, Ljava/util/Arrays;->fill([BIIB)V

    :cond_29
    const/16 v1, 0x10

    invoke-static {v8, v10, v1, v10}, Ljava/util/Arrays;->fill([BIIB)V

    invoke-static {v11, v10, v1, v10}, Ljava/util/Arrays;->fill([BIIB)V

    throw v0

    :cond_2a
    const-string v0, "Required value was null."

    invoke-static {v0}, Lc6;->f(Ljava/lang/String;)V

    return-void

    :cond_2b
    invoke-static {}, Lq;->j()V

    return-void

    :cond_2c
    invoke-static {}, Lq;->j()V

    return-void

    :cond_2d
    invoke-static {}, Lq;->j()V

    return-void

    :cond_2e
    const-string v0, "Duplicate SBA entry name"

    invoke-static {v0}, Lc6;->f(Ljava/lang/String;)V

    return-void

    :cond_2f
    array-length v0, v12

    const-string v1, "SBA archive metadata too large: "

    invoke-static {v0, v1, v9}, Lxs1;->h(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lf6;->g(Ljava/lang/Object;)V

    return-void
.end method

.method public static g(Ljava/io/File;)Ljava/io/File;
    .locals 10

    invoke-virtual {p0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Failed to create SBA output parent directory: "

    invoke-static {v0, p0}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ly5;->m(Ljava/lang/String;)V

    return-object v2

    :cond_1
    :goto_0
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-eqz p0, :cond_4

    const/4 p0, 0x0

    :goto_1
    const/16 v3, 0x64

    if-ge p0, v3, :cond_3

    new-instance v3, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v7

    const-string v8, "."

    const-string v9, ".tmp-"

    invoke-static {v8, v4, v5, v6, v9}, Lu48;->o(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z

    move-result v4

    if-eqz v4, :cond_2

    return-object v3

    :cond_2
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Failed to allocate temporary SBA output file beside "

    invoke-static {v0, p0}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ly5;->m(Ljava/lang/String;)V

    return-object v2

    :cond_4
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SBA output parent is not a directory: "

    invoke-static {v0, p0}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ly5;->m(Ljava/lang/String;)V

    return-object v2

    :cond_5
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SBA output path has no parent: "

    invoke-static {v0, p0}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ly5;->m(Ljava/lang/String;)V

    return-object v2
.end method

.method public static h(Landroid/view/View;Landroid/view/KeyEvent;)Z
    .locals 4

    sget-object v0, Ldl8;->a:Ljava/util/WeakHashMap;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    goto/16 :goto_1

    :cond_0
    sget-object v0, Lcl8;->d:Ljava/util/ArrayList;

    const v0, 0x7f0a04ab

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcl8;

    const/4 v3, 0x0

    if-nez v1, :cond_1

    new-instance v1, Lcl8;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v3, v1, Lcl8;->a:Ljava/util/WeakHashMap;

    iput-object v3, v1, Lcl8;->b:Landroid/util/SparseArray;

    iput-object v3, v1, Lcl8;->c:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_1
    iget-object p0, v1, Lcl8;->c:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p1, :cond_2

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p0, v1, Lcl8;->c:Ljava/lang/ref/WeakReference;

    iget-object p0, v1, Lcl8;->b:Landroid/util/SparseArray;

    if-nez p0, :cond_3

    new-instance p0, Landroid/util/SparseArray;

    invoke-direct {p0}, Landroid/util/SparseArray;-><init>()V

    iput-object p0, v1, Lcl8;->b:Landroid/util/SparseArray;

    :cond_3
    iget-object p0, v1, Lcl8;->b:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0

    if-ltz v0, :cond_4

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->removeAt(I)V

    :cond_4
    if-nez v3, :cond_5

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v3, p0

    check-cast v3, Ljava/lang/ref/WeakReference;

    :cond_5
    if-eqz v3, :cond_8

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_7

    const p1, 0x7f0a04ac

    invoke-virtual {p0, p1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v1

    if-gez p1, :cond_6

    goto :goto_0

    :cond_6
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Le6;->d()V

    return v2

    :cond_7
    :goto_0
    return v1

    :cond_8
    :goto_1
    return v2
.end method

.method public static i(Lmo4;Landroid/view/View;Landroid/view/Window$Callback;Landroid/view/KeyEvent;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    goto/16 :goto_4

    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_1

    invoke-interface {p0, p3}, Lmo4;->superDispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :cond_1
    instance-of v1, p2, Landroid/app/Activity;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_9

    check-cast p2, Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->onUserInteraction()V

    invoke-virtual {p2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/Window;->hasFeature(I)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p2}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    const/16 v4, 0x52

    if-ne v1, v4, :cond_5

    if-eqz p1, :cond_5

    sget-boolean v1, Ltu0;->j:Z

    if-nez v1, :cond_2

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v4, "onMenuKeyEvent"

    const-class v5, Landroid/view/KeyEvent;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Ltu0;->k:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    sput-boolean v3, Ltu0;->j:Z

    :cond_2
    sget-object v1, Ltu0;->k:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_4

    :try_start_1
    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, p1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_4
    :goto_0
    if-eqz v0, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {p0, p3}, Landroid/view/Window;->superDispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_1

    :cond_6
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, p3}, Ldl8;->c(Landroid/view/View;Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_1

    :cond_7
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->getKeyDispatcherState()Landroid/view/KeyEvent$DispatcherState;

    move-result-object v2

    :cond_8
    invoke-virtual {p3, p2, v2, p2}, Landroid/view/KeyEvent;->dispatch(Landroid/view/KeyEvent$Callback;Landroid/view/KeyEvent$DispatcherState;Ljava/lang/Object;)Z

    move-result v3

    :goto_1
    return v3

    :cond_9
    instance-of v1, p2, Landroid/app/Dialog;

    if-eqz v1, :cond_10

    check-cast p2, Landroid/app/Dialog;

    sget-boolean p0, Ltu0;->l:Z

    if-nez p0, :cond_a

    :try_start_2
    const-class p0, Landroid/app/Dialog;

    const-string p1, "mOnKeyListener"

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    sput-object p0, Ltu0;->m:Ljava/lang/reflect/Field;

    invoke-virtual {p0, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    sput-boolean v3, Ltu0;->l:Z

    :cond_a
    sget-object p0, Ltu0;->m:Ljava/lang/reflect/Field;

    if-eqz p0, :cond_b

    :try_start_3
    invoke-virtual {p0, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/DialogInterface$OnKeyListener;
    :try_end_3
    .catch Ljava/lang/IllegalAccessException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_2

    :catch_3
    :cond_b
    move-object p0, v2

    :goto_2
    if-eqz p0, :cond_c

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-interface {p0, p2, p1, p3}, Landroid/content/DialogInterface$OnKeyListener;->onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_c

    goto :goto_3

    :cond_c
    invoke-virtual {p2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, p3}, Landroid/view/Window;->superDispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_d

    goto :goto_3

    :cond_d
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, p3}, Ldl8;->c(Landroid/view/View;Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_e

    goto :goto_3

    :cond_e
    if-eqz p0, :cond_f

    invoke-virtual {p0}, Landroid/view/View;->getKeyDispatcherState()Landroid/view/KeyEvent$DispatcherState;

    move-result-object v2

    :cond_f
    invoke-virtual {p3, p2, v2, p2}, Landroid/view/KeyEvent;->dispatch(Landroid/view/KeyEvent$Callback;Landroid/view/KeyEvent$DispatcherState;Ljava/lang/Object;)Z

    move-result v3

    :goto_3
    return v3

    :cond_10
    if-eqz p1, :cond_11

    invoke-static {p1, p3}, Ldl8;->c(Landroid/view/View;Landroid/view/KeyEvent;)Z

    move-result p1

    if-nez p1, :cond_12

    :cond_11
    invoke-interface {p0, p3}, Lmo4;->superDispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_13

    :cond_12
    return v3

    :cond_13
    :goto_4
    return v0
.end method

.method public static j(Landroid/content/Context;F)I
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method public static k(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Lf27;[CLjava/util/List;JLny6;Lh07;Lmt3;Z)V
    .locals 12

    move-object/from16 v0, p4

    const-string v1, "SBA entryName is required when archive contains "

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p8 .. p8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    array-length v3, v0

    invoke-static {v0, v3}, Ljava/util/Arrays;->copyOf([CI)[C

    move-result-object v0

    move-object v5, v0

    goto :goto_0

    :cond_0
    move-object v5, v2

    :goto_0
    const/4 v11, 0x0

    :try_start_0
    new-instance v3, Lb17;

    move-object v4, p3

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    move-object/from16 v6, p9

    move/from16 v10, p11

    invoke-direct/range {v3 .. v10}, Lb17;-><init>(Lf27;[CLh07;JLny6;Z)V

    new-instance p3, Lz07;

    invoke-direct {p3, p0, v3}, Lz07;-><init>(Ljava/io/File;Lb17;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez p2, :cond_1

    :try_start_1
    invoke-virtual {p3}, Lz07;->j()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_2

    invoke-static {p2}, Lel1;->k1(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lxy6;

    iget-object p2, p0, Lxy6;->a:Ljava/lang/String;

    :cond_1
    move-object/from16 p0, p5

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_2

    :cond_2
    new-instance p1, Lqz6;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " entries: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :goto_1
    invoke-virtual {p3, p2, p1, p0}, Lz07;->h(Ljava/lang/String;Ljava/io/File;Ljava/util/List;)Lzy6;

    move-result-object p0

    move-object/from16 p1, p10

    invoke-interface {p1, p0}, Lmt3;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p3}, Lz07;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v5, :cond_3

    array-length p0, v5

    invoke-static {v5, v11, p0, v11}, Ljava/util/Arrays;->fill([CIIC)V

    :cond_3
    return-void

    :catchall_1
    move-exception v0

    move-object p0, v0

    goto :goto_3

    :goto_2
    :try_start_3
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    move-exception v0

    move-object p1, v0

    :try_start_4
    invoke-static {p3, p0}, Lrs9;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :goto_3
    if-eqz v5, :cond_4

    array-length p1, v5

    invoke-static {v5, v11, p1, v11}, Ljava/util/Arrays;->fill([CIIC)V

    :cond_4
    throw p0
.end method

.method public static l(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;Lq63;)J
    .locals 9

    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v0

    const-wide v2, 0x100000000L

    cmp-long v0, v0, v2

    const-wide/16 v4, 0x0

    const-string v1, "APKS archive entry is too large: "

    if-gtz v0, :cond_2

    const/high16 v0, 0x40000

    new-array v0, v0, [B

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    sget-boolean v6, Lq63;->d:Z

    const/4 v6, 0x1

    invoke-virtual {p2, v6}, Lq63;->F(Z)Ljava/io/OutputStream;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    :try_start_1
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-gez v6, :cond_0

    :try_start_2
    invoke-interface {p2}, Ljava/io/Closeable;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    return-wide v4

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_0
    int-to-long v7, v6

    add-long/2addr v4, v7

    cmp-long v7, v4, v2

    if-gtz v7, :cond_1

    const/4 v7, 0x0

    :try_start_3
    invoke-virtual {p2, v0, v7, v6}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :catchall_1
    move-exception p1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_1
    :try_start_4
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    :try_start_5
    invoke-static {p2, p1}, Lrs9;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :goto_2
    :try_start_6
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    move-exception p2

    invoke-static {p0, p1}, Lrs9;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2

    :cond_2
    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lxs1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lf6;->g(Ljava/lang/Object;)V

    return-wide v4
.end method

.method public static m(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 8

    sget v0, Ljq7;->a:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_0

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v4

    if-nez v4, :cond_2

    move v0, v2

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :goto_1
    new-array v3, v2, [Ljava/lang/Object;

    if-nez v0, :cond_a

    move-object v0, p0

    :goto_2
    if-eqz v0, :cond_5

    :try_start_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v4

    invoke-static {v4}, Ljava/lang/reflect/Modifier;->isPublic(I)Z

    move-result v4

    if-eqz v4, :cond_3

    move v4, v1

    goto :goto_3

    :cond_3
    move v4, v2

    :goto_3
    if-nez v4, :cond_4

    invoke-virtual {v3, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    return-object v3

    :catch_0
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_2

    :cond_5
    sget-object v0, Lx81;->a:Ljava/util/HashMap;

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-static {p0, v0}, Lx81;->a(Ljava/lang/Class;Ljava/util/LinkedHashSet;)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    :catch_1
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Class;

    :try_start_1
    invoke-virtual {v4, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    if-nez v3, :cond_6

    move v5, v1

    goto :goto_5

    :cond_6
    move v5, v2

    :goto_5
    const-string v6, "Reference to field %s is ambiguous relative to %s; a matching field exists on two or more implemented interfaces."

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object v7

    if-eqz v5, :cond_7

    move-object v3, v4

    goto :goto_4

    :cond_7
    new-instance v4, Ljava/lang/IllegalArgumentException;

    invoke-static {v7}, Lod2;->o(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    goto :goto_6

    :cond_8
    invoke-static {v6, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    :goto_6
    invoke-direct {v4, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_1

    :cond_9
    return-object v3

    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {v3}, Lod2;->o(Ljava/lang/Object;)Z

    move-result p1

    const-string v0, "The field name must not be blank/empty"

    if-eqz p1, :cond_b

    goto :goto_7

    :cond_b
    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_7
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static n(Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0, p0, v0}, Ldj7;->q(Ljava/util/Locale;Ljava/lang/String;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "meta.sai_v2.json"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "meta.swiftbackup_v1.json"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static o(C)Z
    .locals 1

    const/16 v0, 0x20

    if-eq p0, v0, :cond_1

    const/16 v0, 0x9

    if-eq p0, v0, :cond_1

    const/16 v0, 0xd

    if-eq p0, v0, :cond_1

    const/16 v0, 0xa

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static p(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;
    .locals 3

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    const/4 v1, 0x6

    const/16 v2, 0x3a

    invoke-static {v2, v0, v1, p0}, Lnq7;->g0(CIILjava/lang/CharSequence;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-object p0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static q(Ljava/lang/String;)Ljava/lang/Long;
    .locals 4

    invoke-static {p0}, Lnq7;->H0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/time/Instant;->parse(Ljava/lang/CharSequence;)Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v2, Lbn6;

    invoke-direct {v2, v0}, Lbn6;-><init>(Ljava/lang/Throwable;)V

    move-object v0, v2

    :goto_0
    invoke-static {v0}, Len6;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_5

    :cond_1
    :try_start_1
    invoke-static {p0}, Ljava/time/OffsetDateTime;->parse(Ljava/lang/CharSequence;)Ljava/time/OffsetDateTime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/OffsetDateTime;->toInstant()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    new-instance v2, Lbn6;

    invoke-direct {v2, v0}, Lbn6;-><init>(Ljava/lang/Throwable;)V

    move-object v0, v2

    :goto_1
    invoke-static {v0}, Len6;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v2

    if-nez v2, :cond_2

    goto :goto_4

    :cond_2
    :try_start_2
    sget-object v0, Ljava/time/format/DateTimeFormatter;->RFC_1123_DATE_TIME:Ljava/time/format/DateTimeFormatter;

    invoke-static {p0, v0}, Ljava/time/ZonedDateTime;->parse(Ljava/lang/CharSequence;Ljava/time/format/DateTimeFormatter;)Ljava/time/ZonedDateTime;

    move-result-object p0

    invoke-interface {p0}, Ljava/time/chrono/ChronoZonedDateTime;->toInstant()Ljava/time/Instant;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p0

    new-instance v0, Lbn6;

    invoke-direct {v0, p0}, Lbn6;-><init>(Ljava/lang/Throwable;)V

    move-object p0, v0

    :goto_2
    nop

    instance-of v0, p0, Lbn6;

    if-eqz v0, :cond_3

    goto :goto_3

    :cond_3
    move-object v1, p0

    :goto_3
    move-object v0, v1

    check-cast v0, Ljava/lang/Long;

    :goto_4
    check-cast v0, Ljava/lang/Long;

    :goto_5
    check-cast v0, Ljava/lang/Long;

    return-object v0
.end method

.method public static r(Ljava/lang/String;)Lni1;
    .locals 12

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-instance p0, Lni1;

    invoke-direct {p0, v1, v1}, Lni1;-><init>(Ljava/lang/Long;Ljava/lang/Long;)V

    return-object p0

    :cond_0
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lorg/xmlpull/v1/XmlPullParserFactory;->setNamespaceAware(Z)V

    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    new-instance v3, Ljava/io/StringReader;

    invoke-direct {v3, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v3}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    const/4 p0, 0x0

    move v5, p0

    move-object v3, v1

    move-object v4, v3

    :cond_1
    :goto_0
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v6

    if-eq v6, v2, :cond_c

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v6

    const/4 v7, 0x2

    const-string v8, "prop"

    if-eq v6, v7, :cond_3

    const/4 v7, 0x3

    if-eq v6, v7, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {v0}, Ltu0;->p(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    move v5, p0

    goto :goto_0

    :cond_3
    invoke-static {v0}, Ltu0;->p(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v7

    const v9, -0x46ea4cee

    const-wide/16 v10, 0x0

    if-eq v7, v9, :cond_9

    const v9, -0xbcccf30

    if-eq v7, v9, :cond_6

    const v9, 0x34a363

    if-eq v7, v9, :cond_4

    goto :goto_0

    :cond_4
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    goto :goto_0

    :cond_5
    move v5, v2

    goto :goto_0

    :cond_6
    const-string v7, "quota-used-bytes"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    goto :goto_0

    :cond_7
    if-eqz v5, :cond_1

    invoke-static {v0}, Ltu0;->t(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Luq7;->Y(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    if-eqz v3, :cond_8

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    cmp-long v6, v6, v10

    if-ltz v6, :cond_8

    goto :goto_0

    :cond_8
    move-object v3, v1

    goto :goto_0

    :cond_9
    const-string v7, "quota-available-bytes"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a

    goto :goto_0

    :cond_a
    if-eqz v5, :cond_1

    invoke-static {v0}, Ltu0;->t(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Luq7;->Y(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    if-eqz v4, :cond_b

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    cmp-long v6, v6, v10

    if-ltz v6, :cond_b

    goto :goto_0

    :cond_b
    move-object v4, v1

    goto/16 :goto_0

    :cond_c
    if-eqz v3, :cond_d

    if-eqz v4, :cond_d

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    add-long/2addr v4, v0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :cond_d
    new-instance p0, Lni1;

    invoke-direct {p0, v3, v1}, Lni1;-><init>(Ljava/lang/Long;Ljava/lang/Long;)V

    return-object p0
.end method

.method public static s(Ljava/lang/String;)Ljava/util/List;
    .locals 17

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {p0 .. p0}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lov2;->a:Lov2;

    return-object v0

    :cond_0
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/xmlpull/v1/XmlPullParserFactory;->setNamespaceAware(Z)V

    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    new-instance v2, Ljava/io/StringReader;

    move-object/from16 v3, p0

    invoke-direct {v2, v3}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, v3

    move-object v6, v4

    move-object v7, v6

    :cond_1
    :goto_0
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v8

    if-eq v8, v1, :cond_20

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v8

    const-string v9, "propstat"

    const-string v10, "response"

    const-string v11, "prop"

    const/4 v12, 0x2

    if-eq v8, v12, :cond_16

    const/4 v12, 0x3

    if-eq v8, v12, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {v0}, Ltu0;->p(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v12

    const v13, -0x3b2bbfc9

    if-eq v12, v13, :cond_c

    const v9, -0x1448ebbf

    if-eq v12, v9, :cond_4

    const v9, 0x34a363

    if-eq v12, v9, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    move v5, v3

    goto :goto_0

    :cond_4
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5

    goto :goto_0

    :cond_5
    if-eqz v7, :cond_b

    iget-object v8, v7, Lxq8;->a:Ljava/lang/String;

    if-eqz v8, :cond_a

    invoke-static {v8}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_6

    move-object v11, v8

    goto :goto_1

    :cond_6
    move-object v11, v4

    :goto_1
    if-nez v11, :cond_7

    goto :goto_4

    :cond_7
    new-instance v10, Lqq8;

    const/16 v8, 0x3f

    invoke-static {v11, v8}, Lnq7;->D0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v8

    new-array v9, v1, [C

    const/16 v12, 0x2f

    aput-char v12, v9, v3

    invoke-static {v8, v9}, Lnq7;->K0(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v12}, Lnq7;->B0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_8

    goto :goto_2

    :cond_8
    move-object v9, v4

    :goto_2
    if-nez v9, :cond_9

    goto :goto_3

    :cond_9
    move-object v8, v9

    :goto_3
    const-string v9, "+"

    const-string v12, "%2B"

    invoke-static {v8, v9, v12}, Luq7;->T(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v9}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v13, v7, Lxq8;->b:Z

    iget-object v14, v7, Lxq8;->c:Ljava/lang/Long;

    iget-object v15, v7, Lxq8;->d:Ljava/lang/Long;

    iget-object v7, v7, Lxq8;->e:Ljava/lang/Long;

    move-object/from16 v16, v7

    invoke-direct/range {v10 .. v16}, Lqq8;-><init>(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;)V

    goto :goto_5

    :cond_a
    :goto_4
    move-object v10, v4

    :goto_5
    if-eqz v10, :cond_b

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b
    move-object v7, v4

    goto/16 :goto_0

    :cond_c
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_d

    goto/16 :goto_0

    :cond_d
    if-eqz v6, :cond_15

    iget-object v8, v6, Lwq8;->a:Ljava/lang/String;

    if-eqz v8, :cond_f

    const-string v9, " 200 "

    invoke-static {v8, v9, v3}, Lnq7;->Z(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-ne v8, v1, :cond_e

    goto :goto_6

    :cond_e
    iget-object v8, v6, Lwq8;->a:Ljava/lang/String;

    if-eqz v8, :cond_15

    const-string v9, " 200 OK"

    invoke-static {v8, v9, v3}, Luq7;->O(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-ne v8, v1, :cond_15

    :cond_f
    :goto_6
    if-eqz v7, :cond_15

    iget-boolean v8, v7, Lxq8;->b:Z

    if-nez v8, :cond_11

    iget-boolean v8, v6, Lwq8;->b:Z

    if-eqz v8, :cond_10

    goto :goto_7

    :cond_10
    move v8, v3

    goto :goto_8

    :cond_11
    :goto_7
    move v8, v1

    :goto_8
    iput-boolean v8, v7, Lxq8;->b:Z

    iget-object v8, v6, Lwq8;->c:Ljava/lang/Long;

    if-nez v8, :cond_12

    iget-object v8, v7, Lxq8;->c:Ljava/lang/Long;

    :cond_12
    iput-object v8, v7, Lxq8;->c:Ljava/lang/Long;

    iget-object v8, v6, Lwq8;->d:Ljava/lang/Long;

    if-nez v8, :cond_13

    iget-object v8, v7, Lxq8;->d:Ljava/lang/Long;

    :cond_13
    iput-object v8, v7, Lxq8;->d:Ljava/lang/Long;

    iget-object v6, v6, Lwq8;->e:Ljava/lang/Long;

    if-nez v6, :cond_14

    iget-object v6, v7, Lxq8;->e:Ljava/lang/Long;

    :cond_14
    iput-object v6, v7, Lxq8;->e:Ljava/lang/Long;

    :cond_15
    move-object v6, v4

    goto/16 :goto_0

    :cond_16
    invoke-static {v0}, Ltu0;->p(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v12

    sparse-switch v12, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v9, "creationdate"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_17

    goto/16 :goto_0

    :cond_17
    if-eqz v5, :cond_1

    if-eqz v6, :cond_1

    invoke-static {v0}, Ltu0;->t(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ltu0;->q(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v8

    iput-object v8, v6, Lwq8;->d:Ljava/lang/Long;

    goto/16 :goto_0

    :sswitch_1
    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_18

    goto/16 :goto_0

    :cond_18
    move v5, v1

    goto/16 :goto_0

    :sswitch_2
    const-string v9, "href"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_19

    goto/16 :goto_0

    :cond_19
    if-eqz v7, :cond_1

    invoke-static {v0}, Ltu0;->t(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Lxq8;->a:Ljava/lang/String;

    goto/16 :goto_0

    :sswitch_3
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1a

    goto/16 :goto_0

    :cond_1a
    new-instance v7, Lxq8;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    iput-object v4, v7, Lxq8;->a:Ljava/lang/String;

    iput-boolean v3, v7, Lxq8;->b:Z

    iput-object v4, v7, Lxq8;->c:Ljava/lang/Long;

    iput-object v4, v7, Lxq8;->d:Ljava/lang/Long;

    iput-object v4, v7, Lxq8;->e:Ljava/lang/Long;

    goto/16 :goto_0

    :sswitch_4
    const-string v9, "status"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1b

    goto/16 :goto_0

    :cond_1b
    if-eqz v6, :cond_1

    invoke-static {v0}, Ltu0;->t(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v6, Lwq8;->a:Ljava/lang/String;

    goto/16 :goto_0

    :sswitch_5
    const-string v9, "getlastmodified"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1c

    goto/16 :goto_0

    :cond_1c
    if-eqz v5, :cond_1

    if-eqz v6, :cond_1

    invoke-static {v0}, Ltu0;->t(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ltu0;->q(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v8

    iput-object v8, v6, Lwq8;->e:Ljava/lang/Long;

    goto/16 :goto_0

    :sswitch_6
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1d

    goto/16 :goto_0

    :cond_1d
    new-instance v6, Lwq8;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    iput-object v4, v6, Lwq8;->a:Ljava/lang/String;

    iput-boolean v3, v6, Lwq8;->b:Z

    iput-object v4, v6, Lwq8;->c:Ljava/lang/Long;

    iput-object v4, v6, Lwq8;->d:Ljava/lang/Long;

    iput-object v4, v6, Lwq8;->e:Ljava/lang/Long;

    goto/16 :goto_0

    :sswitch_7
    const-string v9, "getcontentlength"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1e

    goto/16 :goto_0

    :cond_1e
    if-eqz v5, :cond_1

    if-eqz v6, :cond_1

    invoke-static {v0}, Ltu0;->t(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Luq7;->Y(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v8

    iput-object v8, v6, Lwq8;->c:Ljava/lang/Long;

    goto/16 :goto_0

    :sswitch_8
    const-string v9, "collection"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1f

    goto/16 :goto_0

    :cond_1f
    if-eqz v5, :cond_1

    if-eqz v6, :cond_1

    iput-boolean v1, v6, Lwq8;->b:Z

    goto/16 :goto_0

    :cond_20
    return-object v2

    nop

    :sswitch_data_0
    .sparse-switch
        -0x67ca5162 -> :sswitch_8
        -0x5bdf02f7 -> :sswitch_7
        -0x3b2bbfc9 -> :sswitch_6
        -0x37ef224b -> :sswitch_5
        -0x3532300e -> :sswitch_4
        -0x1448ebbf -> :sswitch_3
        0x30ff2b -> :sswitch_2
        0x34a363 -> :sswitch_1
        0x5e8fd70d -> :sswitch_0
    .end sparse-switch
.end method

.method public static t(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;
    .locals 4

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    :cond_0
    :goto_0
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_3

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x3

    if-eq v2, v3, :cond_2

    const/4 v3, 0x4

    if-eq v2, v3, :cond_1

    const/4 v3, 0x5

    if-eq v2, v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v2

    if-ne v2, v0, :cond_0

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnq7;->H0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnq7;->H0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static u(Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    const-class v0, Landroid/app/ActivityManager;

    invoke-static {v0, p0}, Ltu0;->m(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    new-instance v0, Lri8;

    invoke-direct {v0, p0}, Lri8;-><init>([Ljava/lang/Object;)V

    invoke-static {v1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result p0

    invoke-static {p0}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result p0

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    if-eqz p0, :cond_2

    invoke-virtual {v1}, Ljava/lang/reflect/AccessibleObject;->isAccessible()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/reflect/AccessibleObject;->isAccessible()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result p0

    invoke-static {p0}, Ljava/lang/reflect/Modifier;->isPublic(I)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getModifiers()I

    move-result p0

    and-int/lit8 p0, p0, 0x7

    if-nez p0, :cond_1

    const/4 p0, 0x1

    :try_start_0
    invoke-virtual {v1, p0}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    const/4 p0, 0x0

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {v0}, Lod2;->o(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "The field \'%s\' is not static"

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-direct {p0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static v(F)I
    .locals 1

    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    :cond_0
    const-string p0, "Cannot round NaN value."

    invoke-static {p0}, Lc6;->f(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static w(D)J
    .locals 1

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    return-wide p0

    :cond_0
    const-string p0, "Cannot round NaN value."

    invoke-static {p0}, Lc6;->f(Ljava/lang/String;)V

    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method public static x(Landroid/content/Context;)Landroid/app/Activity;
    .locals 1

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    :cond_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ltu0;->x(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static y(Lil0;Ljava/lang/String;Lmt3;)V
    .locals 7

    sget-object v0, Lorg/swiftapps/swiftbackup/common/V;->INSTANCE:Lorg/swiftapps/swiftbackup/common/V;

    invoke-virtual {v0}, Lorg/swiftapps/swiftbackup/common/V;->getA()Z

    move-result v0

    if-nez v0, :cond_0

    sget p1, Lorg/swiftapps/swiftbackup/premium/PremiumActivity;->V:I

    invoke-static {p0}, Lrs9;->u(Lk28;)V

    return-void

    :cond_0
    new-instance v0, Lj75;

    invoke-direct {v0, p0}, Lj75;-><init>(Lil0;)V

    iget-object v1, v0, Lj75;->d:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/material/textfield/TextInputEditText;

    const/4 v2, 0x0

    const/16 v3, 0x1e

    if-eqz p1, :cond_1

    invoke-static {p1}, Lnq7;->H0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-static {v3, v4}, Lnq7;->G0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lnq7;->H0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_1

    invoke-static {v4}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    :cond_1
    move-object v4, v2

    :goto_0
    iget-object v5, v0, Lj75;->c:Ljava/lang/Object;

    check-cast v5, Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {v5, v3}, Lcom/google/android/material/textfield/TextInputLayout;->setCounterMaxLength(I)V

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Lcom/google/android/material/textfield/TextInputLayout;->setEndIconMode(I)V

    new-instance v5, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {v5, v3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    filled-new-array {v5}, [Landroid/text/InputFilter$LengthFilter;

    move-result-object v3

    check-cast v3, [Landroid/text/InputFilter;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    :goto_1
    iget-object v3, v0, Lj75;->b:Ljava/lang/Object;

    check-cast v3, Landroid/widget/TextView;

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_4

    goto :goto_2

    :cond_4
    const v4, 0x7f130213

    goto :goto_3

    :cond_5
    :goto_2
    const v4, 0x7f130028

    :goto_3
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    new-instance v3, Lhv1;

    const v4, 0x7f140160

    invoke-direct {v3, p0, v4}, Lhv1;-><init>(Landroid/content/Context;I)V

    new-instance v5, Ls35;

    invoke-direct {v5, p0, v4, v3, v2}, Ls35;-><init>(Lio1;ILhv1;Ljava/lang/Float;)V

    iget-object p0, v0, Lj75;->a:Ljava/lang/Object;

    check-cast p0, Lke;

    iget-object p0, p0, Lke;->b:Ljava/lang/Object;

    check-cast p0, Landroidx/core/widget/NestedScrollView;

    iget-object v2, v5, Lva;->b:Ljava/lang/Object;

    check-cast v2, Lra;

    iput-object p0, v2, Lra;->s:Landroid/view/View;

    invoke-virtual {v5}, Ls35;->m()Lwa;

    move-result-object p0

    iget-object v2, v0, Lj75;->e:Ljava/lang/Object;

    check-cast v2, Lcom/google/android/material/button/MaterialButton;

    new-instance v3, Lko5;

    invoke-direct {v3, p1, v0, p2, p0}, Lko5;-><init>(Ljava/lang/String;Lj75;Lmt3;Lwa;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {p1, v0}, Lj75;->b(Ljava/lang/String;Lj75;)V

    new-instance v2, Lm52;

    const/4 v3, 0x1

    invoke-direct {v2, v3, p1, v0}, Lm52;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object p1, v0, Lj75;->f:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/material/button/MaterialButton;

    new-instance v1, Lm51;

    const/4 v2, 0x4

    invoke-direct {v1, v2, p2, p0}, Lm51;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, v0, Lj75;->k:Ljava/lang/Object;

    check-cast p1, Landroid/widget/ImageView;

    new-instance p2, Lh00;

    const/16 v0, 0x8

    invoke-direct {p2, p0, v0}, Lh00;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static z(ILc33;)Ll22;
    .locals 6

    new-instance v1, Lf36;

    invoke-direct {v1, p0}, Lf36;-><init>(I)V

    new-instance v0, Ll22;

    const/4 v4, 0x2

    const/4 v5, 0x0

    sget-object v3, Ltu0;->g:Lhx0;

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Ll22;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    return-object v0
.end method
