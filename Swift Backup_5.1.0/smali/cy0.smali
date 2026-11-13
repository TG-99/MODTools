.class public abstract Lcy0;
.super Ljava/lang/Object;
.source "r8-map-id-1bff7581625143effd57ac0798e0b9b336d7bf32101928a795c6093adf9a91d0"

# interfaces
.implements Lhw5;


# static fields
.field public static final a:Lxd;

.field public static b:Lrt3;

.field public static final c:Lq34;

.field public static final d:Lma2;

.field public static final e:Llv1;

.field public static final f:Ly53;

.field public static final g:Ly53;

.field public static final h:Ly53;

.field public static final i:[Ly53;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 17

    new-instance v0, Lxd;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcy0;->a:Lxd;

    new-instance v0, Ln63;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ln63;-><init>(I)V

    sput-object v0, Lcy0;->b:Lrt3;

    new-instance v0, Lq34;

    const/16 v1, 0xb

    invoke-direct {v0, v1}, Lq34;-><init>(I)V

    sput-object v0, Lcy0;->c:Lq34;

    new-instance v0, Lma2;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lma2;-><init>(I)V

    sput-object v0, Lcy0;->d:Lma2;

    new-instance v0, Llv1;

    const/16 v1, 0x13

    invoke-direct {v0, v1}, Llv1;-><init>(I)V

    sput-object v0, Lcy0;->e:Llv1;

    new-instance v2, Ly53;

    const-string v0, "GET_CREDENTIAL"

    const-wide/16 v3, 0x1

    invoke-direct {v2, v0, v3, v4}, Ly53;-><init>(Ljava/lang/String;J)V

    sput-object v2, Lcy0;->f:Ly53;

    new-instance v0, Ly53;

    const-string v1, "CREDENTIAL_REGISTRY"

    invoke-direct {v0, v1, v3, v4}, Ly53;-><init>(Ljava/lang/String;J)V

    new-instance v1, Ly53;

    const-string v5, "CLEAR_REGISTRY"

    const-wide/16 v6, 0x2

    invoke-direct {v1, v5, v6, v7}, Ly53;-><init>(Ljava/lang/String;J)V

    new-instance v5, Ly53;

    const-string v6, "CLEAR_CREATION_OPTIONS"

    invoke-direct {v5, v6, v3, v4}, Ly53;-><init>(Ljava/lang/String;J)V

    new-instance v6, Ly53;

    const-string v7, "CLEAR_CREDENTIAL_STATE"

    invoke-direct {v6, v7, v3, v4}, Ly53;-><init>(Ljava/lang/String;J)V

    sput-object v6, Lcy0;->g:Ly53;

    new-instance v7, Ly53;

    const-string v8, "CREATE_CREDENTIAL"

    const-wide/16 v9, 0x3

    invoke-direct {v7, v8, v9, v10}, Ly53;-><init>(Ljava/lang/String;J)V

    sput-object v7, Lcy0;->h:Ly53;

    new-instance v8, Ly53;

    const-string v11, "REGISTER_CREATION_OPTIONS"

    invoke-direct {v8, v11, v3, v4}, Ly53;-><init>(Ljava/lang/String;J)V

    new-instance v11, Ly53;

    const-string v12, "REGISTER_EXPORT"

    invoke-direct {v11, v12, v3, v4}, Ly53;-><init>(Ljava/lang/String;J)V

    new-instance v12, Ly53;

    const-string v13, "IMPORT_CREDENTIALS"

    invoke-direct {v12, v13, v3, v4}, Ly53;-><init>(Ljava/lang/String;J)V

    move-object v13, v11

    new-instance v11, Ly53;

    const-string v14, "SIGNAL_CREDENTIAL_STATE"

    invoke-direct {v11, v14, v3, v4}, Ly53;-><init>(Ljava/lang/String;J)V

    move-object v14, v12

    new-instance v12, Ly53;

    const-string v15, "CLEAR_EXPORT"

    invoke-direct {v12, v15, v3, v4}, Ly53;-><init>(Ljava/lang/String;J)V

    move-object v3, v13

    new-instance v13, Ly53;

    const-string v4, "IMPORT_CREDENTIALS_FOR_DEVICE_SETUP"

    invoke-direct {v13, v4, v9, v10}, Ly53;-><init>(Ljava/lang/String;J)V

    move-object v4, v14

    new-instance v14, Ly53;

    const-string v15, "EXPORT_CREDENTIALS_TO_DEVICE_SETUP"

    invoke-direct {v14, v15, v9, v10}, Ly53;-><init>(Ljava/lang/String;J)V

    new-instance v15, Ly53;

    move-object/from16 v16, v0

    const-string v0, "GET_CREDENTIAL_TRANSFER_CAPABILITIES"

    invoke-direct {v15, v0, v9, v10}, Ly53;-><init>(Ljava/lang/String;J)V

    move-object v9, v3

    move-object v10, v4

    move-object/from16 v3, v16

    move-object v4, v1

    filled-new-array/range {v2 .. v15}, [Ly53;

    move-result-object v0

    sput-object v0, Lcy0;->i:[Ly53;

    return-void
.end method

.method public static A(Lq63;Ljava/lang/String;Lo93;Z)Ljava/util/List;
    .locals 4

    invoke-virtual {p0}, Lq63;->n()Lorg/swiftapps/filesystem/File$FileType;

    move-result-object v0

    instance-of v0, v0, Lorg/swiftapps/filesystem/File$FileType$JavaFile;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    sget-object v0, Lo93;->NORMAL:Lo93;

    if-eq p2, v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lq63;->n()Lorg/swiftapps/filesystem/File$FileType;

    move-result-object v0

    invoke-virtual {v0}, Lorg/swiftapps/filesystem/File$FileType;->getFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    array-length v1, v0

    if-nez v1, :cond_2

    sget-object v0, Lrv2;->a:Lrv2;

    goto :goto_0

    :cond_2
    new-instance v1, Lw50;

    invoke-direct {v1, v0}, Lw50;-><init>([Ljava/lang/Object;)V

    move-object v0, v1

    :goto_0
    new-instance v1, Lsh;

    const/4 v2, 0x5

    invoke-direct {v1, v2}, Lsh;-><init>(I)V

    new-instance v2, Lme3;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3, v1}, Lme3;-><init>(Lf77;ZLmt3;)V

    new-instance v0, Lcz;

    const/16 v1, 0x8

    invoke-direct {v0, p0, v1}, Lcz;-><init>(Ljava/lang/Object;I)V

    new-instance p0, Lq98;

    invoke-direct {p0, v2, v0}, Lq98;-><init>(Lf77;Lmt3;)V

    if-eqz p3, :cond_3

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lh77;->B0(Lf77;I)Lf77;

    move-result-object p0

    invoke-static {p0}, Lh77;->C0(Lf77;)Ljava/util/List;

    move-result-object v1

    goto :goto_1

    :cond_3
    invoke-static {p0}, Lh77;->C0(Lf77;)Ljava/util/List;

    move-result-object v1

    :cond_4
    :goto_1
    if-eqz v1, :cond_5

    return-object v1

    :cond_5
    invoke-static {p1}, Ljr7;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p3, :cond_6

    const-string p3, " -print -quit"

    goto :goto_2

    :cond_6
    const-string p3, " -print"

    :goto_2
    const-string v0, " ! -path "

    const-string v1, " ! -name \'.fuse*\'"

    const-string v2, "find "

    invoke-static {v2, p0, v0, p0, v1}, Lu48;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Liz1;->z(Ljava/lang/String;Lo93;)Lub;

    move-result-object p0

    invoke-virtual {p0}, Lub;->a()Z

    move-result p2

    if-eqz p2, :cond_9

    iget-object p0, p0, Lub;->b:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_7
    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object p3, p2

    check-cast p3, Ljava/lang/String;

    invoke-static {p3}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_7

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_8
    return-object p1

    :cond_9
    new-instance p0, Ljr7;

    invoke-direct {p0, p1}, Ljr7;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcy0;->z(Ljr7;)Ljava/util/ArrayList;

    move-result-object p0

    new-instance p1, Ljava/util/ArrayList;

    const/16 p2, 0xa

    invoke-static {p0, p2}, Lhl1;->G0(Ljava/lang/Iterable;I)I

    move-result p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljr7;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_a
    return-object p1
.end method

.method public static B(Ljava/lang/String;)V
    .locals 1

    const-string v0, "DirectoryCleaner"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static C([D[[D)[D
    .locals 17

    const/4 v0, 0x0

    aget-wide v1, p0, v0

    aget-object v3, p1, v0

    aget-wide v4, v3, v0

    mul-double/2addr v4, v1

    const/4 v6, 0x1

    aget-wide v7, p0, v6

    aget-wide v9, v3, v6

    mul-double/2addr v9, v7

    add-double/2addr v9, v4

    const/4 v4, 0x2

    aget-wide v11, p0, v4

    aget-wide v13, v3, v4

    mul-double/2addr v13, v11

    add-double/2addr v13, v9

    aget-object v3, p1, v6

    aget-wide v9, v3, v0

    mul-double/2addr v9, v1

    aget-wide v15, v3, v6

    mul-double/2addr v15, v7

    add-double/2addr v15, v9

    aget-wide v9, v3, v4

    mul-double/2addr v9, v11

    add-double/2addr v9, v15

    aget-object v3, p1, v4

    aget-wide v15, v3, v0

    mul-double/2addr v1, v15

    aget-wide v15, v3, v6

    mul-double/2addr v7, v15

    add-double/2addr v7, v1

    aget-wide v1, v3, v4

    mul-double/2addr v11, v1

    add-double/2addr v11, v7

    const/4 v1, 0x3

    new-array v1, v1, [D

    aput-wide v13, v1, v0

    aput-wide v9, v1, v6

    aput-wide v11, v1, v4

    return-object v1
.end method

.method public static D(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v0, 0x2f

    const/16 v1, 0x5c

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, ":\\\\"

    const-string v2, "\\"

    invoke-static {p0, v0, v2}, Luq7;->T(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [C

    const/4 v2, 0x0

    aput-char v1, v0, v2

    invoke-static {p0, v0}, Lnq7;->I0(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final E(Ljava/io/InputStream;)[B
    .locals 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p0}, Ljava/io/InputStream;->available()I

    move-result v1

    const/16 v2, 0x2000

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    invoke-static {p0, v0, v2}, Lcy0;->j(Ljava/io/InputStream;Ljava/io/OutputStream;I)J

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public static final F(Ldd1;Ljava/lang/String;)Ldd1;
    .locals 4

    invoke-static {}, Ldd1;->getEntries()Ljx2;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ldd1;

    invoke-virtual {v3}, Ldd1;->getConstant()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    check-cast v1, Ldd1;

    if-eqz p0, :cond_2

    if-eqz v1, :cond_2

    if-eq p0, v1, :cond_2

    return-object v2

    :cond_2
    if-nez p0, :cond_3

    return-object v1

    :cond_3
    return-object p0
.end method

.method public static G(I)I
    .locals 4

    int-to-long v0, p0

    const-wide/32 v2, -0x3361d2af

    mul-long/2addr v0, v2

    long-to-int p0, v0

    const/16 v0, 0xf

    invoke-static {p0, v0}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result p0

    int-to-long v0, p0

    const-wide/32 v2, 0x1b873593

    mul-long/2addr v0, v2

    long-to-int p0, v0

    return p0
.end method

.method public static H(Ljava/lang/Object;)I
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    :goto_0
    invoke-static {p0}, Lcy0;->G(I)I

    move-result p0

    return p0
.end method

.method public static final I(Ljava/lang/CharSequence;Ljava/lang/String;)Lc12;
    .locals 3

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "android.credentials.CreateCredentialException.TYPE_NO_CREATE_OPTIONS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Lf12;

    invoke-direct {p1, p0}, Lf12;-><init>(Ljava/lang/CharSequence;)V

    return-object p1

    :sswitch_1
    const-string v0, "android.credentials.CreateCredentialException.TYPE_INTERRUPTED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, Le12;

    invoke-direct {p1, p0}, Le12;-><init>(Ljava/lang/CharSequence;)V

    return-object p1

    :sswitch_2
    const-string v0, "android.credentials.CreateCredentialException.TYPE_UNKNOWN"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    new-instance p1, Ll12;

    invoke-direct {p1, p0}, Ll12;-><init>(Ljava/lang/CharSequence;)V

    return-object p1

    :sswitch_3
    const-string v0, "androidx.credentials.TYPE_CREATE_CREDENTIAL_PROVIDER_CONFIGURATION_EXCEPTION"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    new-instance p1, Lg12;

    invoke-direct {p1, p0}, Lg12;-><init>(Ljava/lang/CharSequence;)V

    return-object p1

    :sswitch_4
    const-string v0, "androidx.credentials.TYPE_CREATE_CREDENTIAL_UNSUPPORTED_EXCEPTION"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    new-instance p1, Lm12;

    invoke-direct {p1, p0}, Lm12;-><init>(Ljava/lang/CharSequence;)V

    return-object p1

    :sswitch_5
    const-string v0, "android.credentials.CreateCredentialException.TYPE_USER_CANCELED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    :goto_0
    const-string v0, "androidx.credentials.TYPE_CREATE_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_7

    sget v2, Ld22;->c:I

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_5
    const/4 p0, 0x0

    :goto_1
    :try_start_0
    invoke-static {p1, v0, v1}, Lnq7;->Z(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    sget v0, Ld22;->c:I

    invoke-static {p1, p0}, Ljd4;->k(Ljava/lang/String;Ljava/lang/String;)Lc12;

    move-result-object p0

    return-object p0

    :cond_6
    new-instance v0, Lfs3;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    throw v0
    :try_end_0
    .catch Lfs3; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    new-instance v0, Lb12;

    invoke-direct {v0, p0, p1}, Lb12;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    return-object v0

    :cond_7
    new-instance v0, Lb12;

    invoke-direct {v0, p0, p1}, Lb12;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    return-object v0

    :cond_8
    new-instance p1, La12;

    invoke-direct {p1, p0}, La12;-><init>(Ljava/lang/CharSequence;)V

    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7a828535 -> :sswitch_5
        -0x458a486e -> :sswitch_4
        -0x22966b75 -> :sswitch_3
        0x4e7e62e8 -> :sswitch_2
        0x7cba5de0 -> :sswitch_1
        0x7f1271b7 -> :sswitch_0
    .end sparse-switch
.end method

.method public static final J(Ljava/lang/CharSequence;Ljava/lang/String;)Lwv3;
    .locals 3

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "androidx.credentials.TYPE_GET_CREDENTIAL_PROVIDER_CONFIGURATION_EXCEPTION"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Lyv3;

    invoke-direct {p1, p0}, Lyv3;-><init>(Ljava/lang/CharSequence;)V

    return-object p1

    :sswitch_1
    const-string v0, "android.credentials.GetCredentialException.TYPE_NO_CREDENTIAL"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, Lan5;

    invoke-direct {p1, p0}, Lan5;-><init>(Ljava/lang/CharSequence;)V

    return-object p1

    :sswitch_2
    const-string v0, "android.credentials.GetCredentialException.TYPE_USER_CANCELED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    new-instance p1, Lsv3;

    invoke-direct {p1, p0}, Lsv3;-><init>(Ljava/lang/CharSequence;)V

    return-object p1

    :sswitch_3
    const-string v0, "android.credentials.GetCredentialException.TYPE_INTERRUPTED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    new-instance p1, Lxv3;

    invoke-direct {p1, p0}, Lxv3;-><init>(Ljava/lang/CharSequence;)V

    return-object p1

    :sswitch_4
    const-string v0, "androidx.credentials.TYPE_GET_CREDENTIAL_UNSUPPORTED_EXCEPTION"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    new-instance p1, Ldw3;

    invoke-direct {p1, p0}, Ldw3;-><init>(Ljava/lang/CharSequence;)V

    return-object p1

    :sswitch_5
    const-string v0, "android.credentials.GetCredentialException.TYPE_UNKNOWN"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    :goto_0
    const-string v0, "androidx.credentials.TYPE_GET_PUBLIC_KEY_CREDENTIAL_DOM_EXCEPTION"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_7

    sget v2, Lvw3;->b:I

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_5
    const/4 p0, 0x0

    :goto_1
    :try_start_0
    invoke-static {p1, v0, v1}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    sget v0, Lvw3;->b:I

    invoke-static {p1, p0}, Ljb9;->o(Ljava/lang/String;Ljava/lang/String;)Lwv3;

    move-result-object p0

    return-object p0

    :cond_6
    new-instance v0, Lfs3;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    throw v0
    :try_end_0
    .catch Lfs3; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    new-instance v0, Lvv3;

    invoke-direct {v0, p0, p1}, Lvv3;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    return-object v0

    :cond_7
    new-instance v0, Lvv3;

    invoke-direct {v0, p0, p1}, Lvv3;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    return-object v0

    :cond_8
    new-instance p1, Lcw3;

    invoke-direct {p1, p0}, Lcw3;-><init>(Ljava/lang/CharSequence;)V

    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x2e8eeb80 -> :sswitch_5
        -0x1853f64c -> :sswitch_4
        -0x2b57c88 -> :sswitch_3
        0x229a9a63 -> :sswitch_2
        0x256cf16b -> :sswitch_1
        0x5f03f929 -> :sswitch_0
    .end sparse-switch
.end method

.method public static K([BI)[B
    .locals 2

    const/4 v0, 0x0

    array-length v1, p0

    invoke-static {p0, v0, v1}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Lq48;->c(Ljava/nio/ByteBuffer;)Lq48;

    move-result-object v0

    iget v1, v0, Lq48;->a:I

    invoke-virtual {p0}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result p0

    if-nez p0, :cond_1

    if-ne v1, p1, :cond_0

    invoke-virtual {v0}, Lq48;->b()[B

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Lvk0;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Expected tag: %02x, got %02x"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    const-string p0, "Extra data remaining"

    invoke-static {p0}, Lc6;->f(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static L(Ldh9;)Ljava/lang/String;
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldh9;->f()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ldh9;->f()I

    move-result v2

    if-ge v1, v2, :cond_4

    invoke-virtual {p0, v1}, Ldh9;->c(I)B

    move-result v2

    const/16 v3, 0x22

    if-eq v2, v3, :cond_3

    const/16 v3, 0x27

    if-eq v2, v3, :cond_2

    const/16 v3, 0x5c

    if-eq v2, v3, :cond_1

    packed-switch v2, :pswitch_data_0

    const/16 v4, 0x20

    if-lt v2, v4, :cond_0

    const/16 v4, 0x7e

    if-gt v2, v4, :cond_0

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    ushr-int/lit8 v3, v2, 0x6

    and-int/lit8 v3, v3, 0x3

    add-int/lit8 v3, v3, 0x30

    int-to-char v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    ushr-int/lit8 v3, v2, 0x3

    and-int/lit8 v3, v3, 0x7

    add-int/lit8 v3, v3, 0x30

    int-to-char v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v2, v2, 0x7

    add-int/lit8 v2, v2, 0x30

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :pswitch_0
    const-string v2, "\\r"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :pswitch_1
    const-string v2, "\\f"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :pswitch_2
    const-string v2, "\\v"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :pswitch_3
    const-string v2, "\\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :pswitch_4
    const-string v2, "\\t"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :pswitch_5
    const-string v2, "\\b"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :pswitch_6
    const-string v2, "\\a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    const-string v2, "\\\\"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_2
    const-string v2, "\\\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_3
    const-string v2, "\\\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static M(B)Z
    .locals 1

    const/16 v0, -0x41

    if-le p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static e(Lq63;)V
    .locals 19

    move-object/from16 v1, p0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ldm2;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3}, Ldm2;-><init>(Lq63;Ljv1;)V

    new-instance v4, Li77;

    invoke-direct {v4, v0}, Li77;-><init>(Lqt3;)V

    invoke-static {v4}, Lh77;->x0(Lf77;)Lmn2;

    move-result-object v0

    invoke-virtual {v0}, Lmn2;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    move-object v0, v4

    check-cast v0, Lv3;

    invoke-virtual {v0}, Lv3;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v0}, Lv3;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo93;

    :try_start_0
    invoke-static {v1, v0}, Lcy0;->h(Lq63;Lo93;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    sget-boolean v0, Lq63;->d:Z

    const-string v0, "Failed cleaning directory at "

    invoke-static {v1, v0}, Lxs1;->i(Lq63;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcy0;->b:Lrt3;

    const-string v6, "DirectoryCleaner"

    invoke-interface {v5, v6, v4, v3}, Lrt3;->a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget v4, Lcom/topjohnwu/superuser/Shell;->UNKNOWN:I

    invoke-static {}, Lk55;->j()Lzd7;

    move-result-object v4

    invoke-virtual {v4}, Lcom/topjohnwu/superuser/Shell;->isRoot()Z

    move-result v4

    const/16 v5, 0xa

    const-string v7, ": "

    const/4 v8, 0x0

    if-eqz v4, :cond_b

    new-instance v4, Ljr7;

    invoke-virtual {v1}, Lq63;->v()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v4, v9}, Ljr7;-><init>(Ljava/lang/String;)V

    const-string v9, "[ -d @@ ]"

    invoke-virtual {v4, v9}, Ljr7;->b(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-static {}, Lk55;->j()Lzd7;

    move-result-object v10

    invoke-virtual {v10}, Lcom/topjohnwu/superuser/Shell;->isRoot()Z

    move-result v10

    if-eqz v10, :cond_1

    sget-object v10, Lo93;->ROOT:Lo93;

    goto :goto_1

    :cond_1
    sget-object v10, Lqe7;->a:Lgv7;

    invoke-static {}, Lle7;->f()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-static {}, Lqe7;->b()Z

    move-result v10

    if-eqz v10, :cond_8

    sget-object v10, Lo93;->SHIZUKU:Lo93;

    :goto_1
    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v11}, Ljr7;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, " ! -path "

    const-string v13, " -print"

    const-string v14, "find "

    invoke-static {v14, v11, v12, v11, v13}, Leq3;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v10}, Liz1;->z(Ljava/lang/String;Lo93;)Lub;

    move-result-object v10

    invoke-virtual {v10}, Lub;->a()Z

    move-result v11

    if-nez v11, :cond_2

    invoke-static {v4}, Lcy0;->z(Ljr7;)Ljava/util/ArrayList;

    move-result-object v4

    goto/16 :goto_5

    :cond_2
    iget-object v4, v10, Lub;->b:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_3

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v10, v5}, Lhl1;->G0(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v4, v11}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    new-instance v12, Ljr7;

    invoke-direct {v12, v11}, Ljr7;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_5
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_6
    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Ljr7;

    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v13, ".fuse"

    invoke-static {v12, v13, v8}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v12

    if-nez v12, :cond_6

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_7
    move-object v4, v10

    goto :goto_5

    :cond_8
    invoke-static {v4}, Lcy0;->z(Ljr7;)Ljava/util/ArrayList;

    move-result-object v4

    :goto_5
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v10, v8

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_b

    add-int/lit8 v10, v10, 0x1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljr7;

    sget-boolean v12, Lq63;->d:Z

    invoke-virtual {v11}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v9}, Ljr7;->b(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_9

    const-string v11, "/"

    goto :goto_7

    :cond_9
    const-string v11, ""

    :goto_7
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "Remnant #"

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    sget-object v12, Lcy0;->b:Lrt3;

    invoke-interface {v12, v6, v11, v3}, Lrt3;->a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_a
    const-string v0, "listRecursive: Not a directory \'"

    const-string v1, "\'"

    invoke-static {v4, v1, v0}, Lf6;->h(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_b
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v9, v8

    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const-string v11, "Error#"

    if-eqz v10, :cond_d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v12, v9, 0x1

    if-ltz v9, :cond_c

    check-cast v10, Ljava/lang/Exception;

    sget-boolean v13, Lq63;->d:Z

    invoke-static {v9, v11}, Lfz5;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    sget-object v11, Lcy0;->b:Lrt3;

    invoke-interface {v11, v6, v9, v10}, Lrt3;->a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v9, v12

    goto :goto_8

    :cond_c
    invoke-static {}, Lfl1;->F0()V

    throw v3

    :cond_d
    new-instance v13, Ljava/util/ArrayList;

    invoke-static {v2, v5}, Lhl1;->G0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v13, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v5, v8, 0x1

    if-ltz v8, :cond_10

    check-cast v4, Ljava/lang/Exception;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_f

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_e

    goto :goto_a

    :cond_e
    invoke-static {v6, v7, v4}, Ldj7;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :cond_f
    :goto_a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v8, v5

    goto :goto_9

    :cond_10
    invoke-static {}, Lfl1;->F0()V

    throw v3

    :cond_11
    const/16 v17, 0x0

    const/16 v18, 0x3f

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v13 .. v18}, Lel1;->Y0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lmt3;I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/RuntimeException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ". ERRORS: "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public static f(Lq63;)V
    .locals 0

    invoke-static {p0}, Lcy0;->e(Lq63;)V

    return-void
.end method

.method public static g(Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lq63;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lq63;-><init>(Ljava/lang/String;I)V

    invoke-static {v0}, Lcy0;->e(Lq63;)V

    return-void
.end method

.method public static h(Lq63;Lo93;)V
    .locals 13

    sget-boolean v0, Lq63;->d:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cleanDirWithShell: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcy0;->B(Ljava/lang/String;)V

    invoke-virtual {p0}, Lq63;->j()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lq63;->v()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Directory doesn\'t exist at "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcy0;->B(Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object v0, Lcm2;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    const/4 v3, 0x3

    if-ne v0, v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {}, Lq;->j()V

    return-void

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lq63;->v()Ljava/lang/String;

    move-result-object v0

    const-string v3, "/storage/emulated/"

    invoke-static {v0, v3, v1}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "/storage/emulated/0/"

    invoke-static {v0, v4, v1}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_4

    new-instance v4, Ljava/io/File;

    const-string v5, "/data/media/"

    invoke-static {v0, v3, v5}, Luq7;->T(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lq63;->v()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lzv1;->r(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_4
    :goto_1
    invoke-static {v0, p1}, Lcy0;->i(Ljava/lang/String;Lo93;)Lub;

    move-result-object v3

    invoke-static {p0, v0, p1, v2}, Lcy0;->A(Lq63;Ljava/lang/String;Lo93;Z)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    goto/16 :goto_8

    :cond_5
    invoke-static {p0, v0, p1, v1}, Lcy0;->A(Lq63;Ljava/lang/String;Lo93;Z)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    const/4 v9, 0x0

    const/16 v10, 0x3f

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lel1;->Y0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lmt3;I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " remnants: "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcy0;->B(Ljava/lang/String;)V

    new-instance v4, Ljr7;

    invoke-direct {v4, v0}, Ljr7;-><init>(Ljava/lang/String;)V

    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v5, v7}, Lhl1;->G0(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v6, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    new-instance v10, Ljr7;

    invoke-direct {v10, v9}, Ljr7;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_6
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_7
    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Ljr7;

    const-string v11, "[ -f @@ ]"

    invoke-virtual {v10, v11}, Ljr7;->b(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_7

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_8
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const-string v9, "rm -rf @@"

    const-string v10, "\'"

    if-eqz v8, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljr7;

    sget-boolean v11, Lq63;->d:Z

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Deleting remnant file \'"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcy0;->B(Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Ljr7;->b(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_9

    goto :goto_4

    :cond_9
    const-string p0, "Unable to delete remnant file \'"

    invoke-static {v8, v10, p0}, Lf6;->h(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_a
    new-instance v6, Ljava/util/ArrayList;

    invoke-static {v5, v7}, Lhl1;->G0(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    new-instance v8, Ljr7;

    invoke-direct {v8, v7}, Ljr7;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_b
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_c
    :goto_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Ljr7;

    const-string v11, "[ -d @@ ]"

    invoke-virtual {v8, v11}, Ljr7;->b(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_c

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_d
    new-instance v6, Lxg;

    const/4 v7, 0x5

    invoke-direct {v6, v7}, Lxg;-><init>(I)V

    invoke-static {v5, v6}, Lel1;->n1(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljr7;

    sget-boolean v7, Lq63;->d:Z

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Deleting remnant dir \'"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcy0;->B(Ljava/lang/String;)V

    invoke-virtual {v6, v9}, Ljr7;->b(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_e

    goto :goto_7

    :cond_e
    const-string p0, "Unable to delete remnant dir \'"

    invoke-static {v6, v10, p0}, Lf6;->h(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_f
    invoke-static {v0, p1}, Lcy0;->i(Ljava/lang/String;Lo93;)Lub;

    move-result-object v0

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, v5, p1, v2}, Lcy0;->A(Lq63;Ljava/lang/String;Lo93;Z)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_10

    :goto_8
    return-void

    :cond_10
    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, v2, p1, v1}, Lcy0;->A(Lq63;Ljava/lang/String;Lo93;Z)Ljava/util/List;

    move-result-object v5

    iget-object p0, v3, Lub;->b:Ljava/lang/Object;

    move-object v6, p0

    check-cast v6, Ljava/util/List;

    const/4 v10, 0x0

    const/16 v11, 0x3f

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lel1;->Y0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lmt3;I)Ljava/lang/String;

    move-result-object p0

    iget-object p1, v0, Lub;->b:Ljava/lang/Object;

    move-object v6, p1

    check-cast v6, Ljava/util/List;

    invoke-static/range {v6 .. v11}, Lel1;->Y0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lmt3;I)Ljava/lang/String;

    move-result-object p1

    const/16 v10, 0x3f

    const/4 v6, 0x0

    invoke-static/range {v5 .. v10}, Lel1;->Y0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lmt3;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed cleaning dir \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "\'. First output: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ". Last output: "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ". Remnants: "

    invoke-static {v1, p1, p0, v0}, Leq3;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lg84;->h(Ljava/lang/String;)V

    return-void
.end method

.method public static final i(Ljava/lang/String;Lo93;)Lub;
    .locals 3

    invoke-static {p0}, Ljr7;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "/.[!.]* "

    const-string v1, "/..?* "

    const-string v2, "rm -rf "

    invoke-static {v2, p0, v0, p0, v1}, Lu48;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/*"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Liz1;->z(Ljava/lang/String;Lo93;)Lub;

    move-result-object p0

    return-object p0
.end method

.method public static final j(Ljava/io/InputStream;Ljava/io/OutputStream;I)J
    .locals 5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-array p2, p2, [B

    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const-wide/16 v1, 0x0

    :goto_0
    if-ltz v0, :cond_0

    const/4 v3, 0x0

    invoke-virtual {p1, p2, v3, v0}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v3, v0

    add-long/2addr v1, v3

    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    goto :goto_0

    :cond_0
    return-wide v1
.end method

.method public static synthetic k(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 1

    const/16 v0, 0x2000

    invoke-static {p0, p1, v0}, Lcy0;->j(Ljava/io/InputStream;Ljava/io/OutputStream;I)J

    return-void
.end method

.method public static l(Ln60;Lx1;)Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;
    .locals 46

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v0, Ldw6;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    check-cast v0, Ldw6;

    new-instance v1, Lya;

    sget-object v2, Lbw5;->a:Lf1;

    new-instance v4, Ltv6;

    iget-object v5, v0, Luv6;->b:Ljava/lang/String;

    invoke-static {v5}, Lfi8;->d(Ljava/lang/String;)Lya;

    move-result-object v5

    invoke-direct {v4, v5}, Ltv6;-><init>(Lya;)V

    invoke-direct {v1, v2, v4}, Lya;-><init>(Lf1;Ly0;)V

    new-instance v2, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v4, Lp82;

    iget-object v0, v0, Ldw6;->c:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v0

    invoke-direct {v4, v0}, Lj1;-><init>([B)V

    invoke-direct {v2, v1, v4, v3, v3}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v2

    :cond_0
    instance-of v2, v0, Lnj5;

    const/16 v4, 0x8

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v2, :cond_2

    check-cast v0, Lnj5;

    new-instance v1, Lya;

    sget-object v2, Lbw5;->b:Lf1;

    invoke-direct {v1, v2}, Lya;-><init>(Lf1;)V

    iget-object v0, v0, Lnj5;->b:[S

    invoke-static {v0}, Lms8;->l([S)[S

    move-result-object v0

    array-length v2, v0

    mul-int/2addr v2, v5

    new-array v2, v2, [B

    :goto_0
    array-length v5, v0

    if-eq v7, v5, :cond_1

    aget-short v5, v0, v7

    mul-int/lit8 v8, v7, 0x2

    int-to-byte v9, v5

    aput-byte v9, v2, v8

    add-int/2addr v8, v6

    ushr-int/2addr v5, v4

    int-to-byte v5, v5

    aput-byte v5, v2, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_1
    new-instance v0, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v4, Lp82;

    invoke-direct {v4, v2}, Lj1;-><init>([B)V

    invoke-direct {v0, v1, v4, v3, v3}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v0

    :cond_2
    instance-of v2, v0, Lqp4;

    if-eqz v2, :cond_3

    check-cast v0, Lqp4;

    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {v2, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v2, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v2, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v2, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    :try_start_0
    invoke-virtual {v0}, Lqp4;->getEncoded()[B

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {v4, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v4, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v4, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v4, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v0}, Lqp4;->f()Lrp4;

    move-result-object v0

    :try_start_1
    invoke-virtual {v0}, Lrp4;->b()[B

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    new-instance v3, Lya;

    sget-object v4, Ltv5;->a:Lf1;

    invoke-direct {v3, v4}, Lya;-><init>(Lf1;)V

    new-instance v4, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v5, Lp82;

    invoke-direct {v5, v2}, Lj1;-><init>([B)V

    invoke-direct {v4, v3, v5, v1, v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v4

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Le6;->i(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v3

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Le6;->i(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v3

    :cond_3
    instance-of v2, v0, Lm24;

    if-eqz v2, :cond_5

    move-object v2, v0

    check-cast v2, Lm24;

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iget v4, v2, Lm24;->b:I

    ushr-int/lit8 v5, v4, 0x18

    int-to-byte v5, v5

    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    ushr-int/lit8 v5, v4, 0x10

    int-to-byte v5, v5

    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    ushr-int/lit8 v5, v4, 0x8

    int-to-byte v5, v5

    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    int-to-byte v4, v4

    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    :try_start_2
    invoke-virtual {v2}, Lm24;->getEncoded()[B

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/io/OutputStream;->write([B)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iget v5, v2, Lm24;->b:I

    ushr-int/lit8 v6, v5, 0x18

    int-to-byte v6, v6

    invoke-virtual {v4, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    ushr-int/lit8 v6, v5, 0x10

    int-to-byte v6, v6

    invoke-virtual {v4, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    ushr-int/lit8 v6, v5, 0x8

    int-to-byte v6, v6

    invoke-virtual {v4, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    int-to-byte v5, v5

    invoke-virtual {v4, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    monitor-enter v2

    :try_start_3
    iget-object v5, v2, Lm24;->d:Ljava/util/List;

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lqp4;

    invoke-virtual {v5}, Lqp4;->f()Lrp4;

    move-result-object v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v5, :cond_4

    monitor-exit v2

    :try_start_4
    invoke-virtual {v5}, Lrp4;->b()[B

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/io/OutputStream;->write([B)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    new-instance v3, Lya;

    sget-object v4, Ltv5;->a:Lf1;

    invoke-direct {v3, v4}, Lya;-><init>(Lf1;)V

    new-instance v4, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v5, Lp82;

    invoke-direct {v5, v0}, Lj1;-><init>([B)V

    invoke-direct {v4, v3, v5, v1, v2}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v4

    :catch_2
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Le6;->i(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v3

    :cond_4
    :try_start_5
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "lmsPublicKey"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw v0

    :catch_3
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Le6;->i(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v3

    :cond_5
    instance-of v2, v0, Lbw6;

    if-eqz v2, :cond_6

    check-cast v0, Lbw6;

    new-instance v2, Lya;

    iget-object v3, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v3, Law6;

    sget-object v4, Lfi8;->o:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf1;

    invoke-direct {v2, v3}, Lya;-><init>(Lf1;)V

    new-instance v3, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v4, Lp82;

    invoke-virtual {v0}, Lbw6;->getEncoded()[B

    move-result-object v5

    invoke-direct {v4, v5}, Lj1;-><init>([B)V

    iget-object v0, v0, Lbw6;->d:Lw00;

    iget-object v5, v0, Lw00;->b:Ljava/lang/Object;

    check-cast v5, [B

    iget-object v0, v0, Lw00;->c:Ljava/lang/Object;

    check-cast v0, [B

    invoke-static {v5, v0}, Lms8;->p([B[B)[B

    move-result-object v0

    invoke-direct {v3, v2, v4, v1, v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v3

    :cond_6
    instance-of v2, v0, Lsr6;

    if-eqz v2, :cond_7

    check-cast v0, Lsr6;

    new-instance v2, Lya;

    iget-object v4, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v4, Lrr6;

    sget-object v5, Lfi8;->K:Ljava/util/HashMap;

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lf1;

    invoke-direct {v2, v4}, Lya;-><init>(Lf1;)V

    new-instance v4, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    iget-object v5, v0, Lsr6;->c:Lnr6;

    iget-object v6, v5, Lnr6;->b:[B

    iget-object v5, v5, Lnr6;->c:[B

    iget-object v0, v0, Lsr6;->d:Loe;

    iget-object v7, v0, Loe;->b:Ljava/lang/Object;

    check-cast v7, [B

    iget-object v0, v0, Loe;->c:Ljava/lang/Object;

    check-cast v0, [B

    filled-new-array {v6, v5, v7, v0}, [[B

    move-result-object v0

    invoke-static {v0}, Lms8;->q([[B)[B

    move-result-object v0

    invoke-direct {v4, v2, v0, v1, v3}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;[BLx1;[B)V

    return-object v4

    :cond_7
    instance-of v2, v0, Lh06;

    if-eqz v2, :cond_8

    check-cast v0, Lh06;

    iget-object v2, v0, Lh06;->c:[B

    invoke-static {v2}, Lms8;->k([B)[B

    move-result-object v2

    new-instance v4, Lya;

    iget-object v0, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v0, Lg06;

    sget-object v5, Lfi8;->g:Ljava/util/HashMap;

    invoke-virtual {v5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf1;

    invoke-direct {v4, v0}, Lya;-><init>(Lf1;)V

    new-instance v0, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v5, Lp82;

    invoke-direct {v5, v2}, Lj1;-><init>([B)V

    invoke-direct {v0, v4, v5, v1, v3}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v0

    :cond_8
    instance-of v2, v0, Luy0;

    if-eqz v2, :cond_43

    check-cast v0, Luy0;

    new-instance v2, Lya;

    iget-object v11, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v11, Lsy0;

    sget-object v12, Lfi8;->m:Ljava/util/HashMap;

    invoke-virtual {v12, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lf1;

    invoke-direct {v2, v11}, Lya;-><init>(Lf1;)V

    new-instance v11, Lvy0;

    iget-object v12, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v12, Lsy0;

    iget-object v12, v12, Lsy0;->c:Lqy0;

    iget-object v13, v0, Luy0;->c:[B

    iget v14, v12, Lqy0;->c:I

    iget v15, v12, Lqy0;->a:I

    const-wide/16 v16, 0x1

    iget-boolean v8, v12, Lqy0;->i:Z

    iget v9, v12, Lqy0;->e:I

    if-eqz v8, :cond_9

    div-int/lit8 v18, v15, 0x8

    add-int/lit8 v19, v9, -0x1

    div-int/lit8 v19, v19, 0x8

    sub-int v18, v18, v19

    mul-int v18, v18, v9

    move/from16 v10, v18

    const/16 v18, 0x4

    goto :goto_1

    :cond_9
    const/16 v18, 0x4

    iget v10, v12, Lqy0;->f:I

    mul-int/2addr v10, v9

    div-int/2addr v10, v4

    :goto_1
    new-array v10, v10, [B

    shl-int v3, v6, v14

    move/from16 v20, v6

    new-array v6, v3, [S

    move/from16 v21, v4

    new-array v4, v3, [I

    div-int/lit8 v5, v15, 0x8

    mul-int/lit8 v23, v3, 0x4

    add-int v7, v23, v5

    move-object/from16 p0, v4

    new-array v4, v7, [B

    add-int/lit8 v25, v7, -0x20

    move-object/from16 v26, v6

    iget v6, v12, Lqy0;->d:I

    sub-int v25, v25, v6

    sub-int v25, v25, v23

    new-instance v6, Llr6;

    move/from16 v23, v8

    const/16 v8, 0x100

    invoke-direct {v6, v8}, Llr6;-><init>(I)V

    const/16 v8, 0x40

    invoke-virtual {v6, v8}, Lgo4;->a(B)V

    const/16 v8, 0x20

    const/4 v1, 0x0

    invoke-virtual {v6, v13, v1, v8}, Lgo4;->update([BII)V

    invoke-virtual {v6, v4, v1, v7}, Llr6;->l([BII)V

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v3, :cond_a

    mul-int/lit8 v6, v1, 0x4

    add-int v6, v6, v25

    invoke-static {v4, v6}, Lxx3;->r([BI)I

    move-result v6

    aput v6, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_a
    iget v1, v12, Lqy0;->g:I

    iget-object v4, v12, Lqy0;->h:Lsz8;

    iget v6, v12, Lqy0;->b:I

    add-int/lit8 v7, v6, 0x1

    new-array v7, v7, [S

    aput-short v20, v7, v6

    const/4 v8, 0x0

    :goto_3
    if-ge v8, v6, :cond_b

    mul-int/lit8 v28, v8, 0x2

    add-int/lit8 v29, v28, 0x28

    move-object/from16 v30, v7

    aget-byte v7, v13, v29

    and-int/lit16 v7, v7, 0xff

    add-int/lit8 v28, v28, 0x29

    move/from16 v29, v7

    aget-byte v7, v13, v28

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v7, v7, 0x8

    or-int v7, v29, v7

    int-to-short v7, v7

    and-int/2addr v7, v1

    int-to-short v7, v7

    aput-short v7, v30, v8

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v7, v30

    goto :goto_3

    :cond_b
    move-object/from16 v30, v7

    new-array v7, v3, [J

    const/4 v8, 0x0

    :goto_4
    if-ge v8, v3, :cond_c

    const/16 v28, 0x1f

    aget v13, p0, v8

    move-object/from16 v31, v10

    move-object/from16 v29, v11

    int-to-long v10, v13

    aput-wide v10, v7, v8

    shl-long v10, v10, v28

    aput-wide v10, v7, v8

    move-wide/from16 v32, v10

    int-to-long v10, v8

    or-long v10, v32, v10

    aput-wide v10, v7, v8

    const-wide v32, 0x7fffffffffffffffL

    and-long v10, v10, v32

    aput-wide v10, v7, v8

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v11, v29

    move-object/from16 v10, v31

    goto :goto_4

    :cond_c
    move-object/from16 v31, v10

    move-object/from16 v29, v11

    const/16 v28, 0x1f

    const/4 v10, 0x2

    if-ge v3, v10, :cond_e

    :cond_d
    move-object/from16 v38, v7

    const/16 p0, 0x3f

    goto/16 :goto_d

    :cond_e
    move/from16 v10, v20

    :goto_5
    sub-int v11, v3, v10

    if-ge v10, v11, :cond_f

    add-int/2addr v10, v10

    goto :goto_5

    :cond_f
    move v11, v10

    :goto_6
    if-lez v11, :cond_d

    const/16 p0, 0x3f

    const/4 v13, 0x0

    :goto_7
    sub-int v8, v3, v11

    if-ge v13, v8, :cond_11

    and-int v8, v13, v11

    if-nez v8, :cond_10

    add-int v8, v13, v11

    aget-wide v32, v7, v8

    aget-wide v34, v7, v13

    sub-long v36, v32, v34

    move-object/from16 v38, v7

    move/from16 v39, v8

    ushr-long v7, v36, p0

    neg-long v7, v7

    xor-long v32, v34, v32

    and-long v7, v7, v32

    xor-long v32, v34, v7

    aput-wide v32, v38, v13

    aget-wide v32, v38, v39

    xor-long v7, v32, v7

    aput-wide v7, v38, v39

    goto :goto_8

    :cond_10
    move-object/from16 v38, v7

    :goto_8
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v7, v38

    goto :goto_7

    :cond_11
    move-object/from16 v38, v7

    move v8, v10

    const/4 v7, 0x0

    :goto_9
    if-le v8, v11, :cond_15

    :goto_a
    sub-int v13, v3, v8

    if-ge v7, v13, :cond_14

    and-int v13, v7, v11

    if-nez v13, :cond_13

    add-int v13, v7, v11

    aget-wide v32, v38, v13

    move/from16 v34, v7

    move v7, v8

    :goto_b
    if-le v7, v11, :cond_12

    add-int v35, v34, v7

    aget-wide v36, v38, v35

    sub-long v39, v36, v32

    move/from16 v42, v7

    move/from16 v41, v8

    ushr-long v7, v39, p0

    neg-long v7, v7

    xor-long v39, v32, v36

    and-long v7, v7, v39

    xor-long v32, v32, v7

    xor-long v7, v36, v7

    aput-wide v7, v38, v35

    ushr-int/lit8 v7, v42, 0x1

    move/from16 v8, v41

    goto :goto_b

    :cond_12
    move/from16 v41, v8

    aput-wide v32, v38, v13

    goto :goto_c

    :cond_13
    move/from16 v34, v7

    move/from16 v41, v8

    :goto_c
    add-int/lit8 v7, v34, 0x1

    move/from16 v8, v41

    goto :goto_a

    :cond_14
    move/from16 v34, v7

    move/from16 v41, v8

    ushr-int/lit8 v8, v41, 0x1

    goto :goto_9

    :cond_15
    ushr-int/lit8 v11, v11, 0x1

    move-object/from16 v7, v38

    goto :goto_6

    :goto_d
    move/from16 v7, v20

    :goto_e
    if-ge v7, v3, :cond_17

    add-int/lit8 v8, v7, -0x1

    aget-wide v10, v38, v8

    shr-long v10, v10, v28

    aget-wide v32, v38, v7

    shr-long v32, v32, v28

    cmp-long v8, v10, v32

    if-nez v8, :cond_16

    :goto_f
    move-object/from16 v3, v31

    goto/16 :goto_34

    :cond_16
    add-int/lit8 v7, v7, 0x1

    goto :goto_e

    :cond_17
    new-array v7, v15, [S

    const/4 v8, 0x0

    :goto_10
    if-ge v8, v3, :cond_18

    aget-wide v10, v38, v8

    move-object v13, v7

    move/from16 v28, v8

    int-to-long v7, v1

    and-long/2addr v7, v10

    long-to-int v7, v7

    int-to-short v7, v7

    aput-short v7, v26, v28

    add-int/lit8 v8, v28, 0x1

    move-object v7, v13

    goto :goto_10

    :cond_18
    move-object v13, v7

    const/4 v1, 0x0

    :goto_11
    if-ge v1, v15, :cond_1a

    aget-short v3, v26, v1

    and-int/lit16 v7, v3, 0xff

    shl-int/lit8 v7, v7, 0x8

    const v8, 0xff00

    and-int/2addr v3, v8

    shr-int/lit8 v3, v3, 0x8

    or-int/2addr v3, v7

    int-to-short v3, v3

    and-int/lit16 v7, v3, 0xf0f

    shl-int/lit8 v7, v7, 0x4

    const v8, 0xf0f0

    and-int/2addr v3, v8

    shr-int/lit8 v3, v3, 0x4

    or-int/2addr v3, v7

    int-to-short v3, v3

    and-int/lit16 v7, v3, 0x3333

    const/16 v22, 0x2

    shl-int/lit8 v7, v7, 0x2

    const v8, 0xcccc

    and-int/2addr v3, v8

    shr-int/lit8 v3, v3, 0x2

    or-int/2addr v3, v7

    int-to-short v3, v3

    and-int/lit16 v7, v3, 0x5555

    shl-int/lit8 v7, v7, 0x1

    const v8, 0xaaaa

    and-int/2addr v3, v8

    shr-int/lit8 v3, v3, 0x1

    or-int/2addr v3, v7

    int-to-short v3, v3

    const/16 v7, 0xc

    if-ne v14, v7, :cond_19

    shr-int/lit8 v3, v3, 0x4

    :goto_12
    int-to-short v3, v3

    goto :goto_13

    :cond_19
    shr-int/lit8 v3, v3, 0x3

    goto :goto_12

    :goto_13
    aput-short v3, v13, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :cond_1a
    new-array v1, v15, [S

    const/4 v3, 0x0

    :goto_14
    if-ge v3, v15, :cond_1c

    aget-short v7, v13, v3

    aget-short v8, v30, v6

    add-int/lit8 v10, v6, -0x1

    :goto_15
    if-ltz v10, :cond_1b

    invoke-virtual {v4, v8, v7}, Lsz8;->D(SS)S

    move-result v8

    aget-short v11, v30, v10

    xor-int/2addr v8, v11

    int-to-short v8, v8

    add-int/lit8 v10, v10, -0x1

    goto :goto_15

    :cond_1b
    aput-short v8, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    :cond_1c
    const/4 v3, 0x0

    :goto_16
    if-ge v3, v15, :cond_1d

    aget-short v7, v1, v3

    invoke-virtual {v4, v7}, Lsz8;->C(S)S

    move-result v7

    aput-short v7, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    :cond_1d
    const/4 v10, 0x2

    new-array v3, v10, [I

    aput v5, v3, v20

    const/16 v24, 0x0

    aput v9, v3, v24

    sget-object v7, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[B

    move/from16 v7, v24

    :goto_17
    if-ge v7, v9, :cond_1f

    move/from16 v8, v24

    :goto_18
    if-ge v8, v5, :cond_1e

    aget-object v10, v3, v7

    aput-byte v24, v10, v8

    add-int/lit8 v8, v8, 0x1

    const/16 v24, 0x0

    goto :goto_18

    :cond_1e
    add-int/lit8 v7, v7, 0x1

    const/16 v24, 0x0

    goto :goto_17

    :cond_1f
    const/4 v7, 0x0

    :goto_19
    if-ge v7, v6, :cond_23

    const/4 v8, 0x0

    :goto_1a
    if-ge v8, v15, :cond_21

    const/4 v10, 0x0

    :goto_1b
    if-ge v10, v14, :cond_20

    add-int/lit8 v11, v8, 0x7

    aget-short v11, v1, v11

    ushr-int/2addr v11, v10

    and-int/lit8 v11, v11, 0x1

    int-to-byte v11, v11

    shl-int/lit8 v11, v11, 0x1

    int-to-byte v11, v11

    add-int/lit8 v18, v8, 0x6

    aget-short v18, v1, v18

    ushr-int v18, v18, v10

    and-int/lit8 v18, v18, 0x1

    or-int v11, v11, v18

    int-to-byte v11, v11

    shl-int/lit8 v11, v11, 0x1

    int-to-byte v11, v11

    add-int/lit8 v18, v8, 0x5

    aget-short v18, v1, v18

    ushr-int v18, v18, v10

    and-int/lit8 v18, v18, 0x1

    or-int v11, v11, v18

    int-to-byte v11, v11

    shl-int/lit8 v11, v11, 0x1

    int-to-byte v11, v11

    add-int/lit8 v18, v8, 0x4

    aget-short v18, v1, v18

    ushr-int v18, v18, v10

    and-int/lit8 v18, v18, 0x1

    or-int v11, v11, v18

    int-to-byte v11, v11

    shl-int/lit8 v11, v11, 0x1

    int-to-byte v11, v11

    add-int/lit8 v18, v8, 0x3

    aget-short v18, v1, v18

    ushr-int v18, v18, v10

    and-int/lit8 v18, v18, 0x1

    or-int v11, v11, v18

    int-to-byte v11, v11

    shl-int/lit8 v11, v11, 0x1

    int-to-byte v11, v11

    add-int/lit8 v18, v8, 0x2

    aget-short v18, v1, v18

    ushr-int v18, v18, v10

    and-int/lit8 v18, v18, 0x1

    or-int v11, v11, v18

    int-to-byte v11, v11

    shl-int/lit8 v11, v11, 0x1

    int-to-byte v11, v11

    add-int/lit8 v18, v8, 0x1

    aget-short v18, v1, v18

    ushr-int v18, v18, v10

    and-int/lit8 v18, v18, 0x1

    or-int v11, v11, v18

    int-to-byte v11, v11

    shl-int/lit8 v11, v11, 0x1

    int-to-byte v11, v11

    aget-short v18, v1, v8

    ushr-int v18, v18, v10

    and-int/lit8 v18, v18, 0x1

    or-int v11, v11, v18

    int-to-byte v11, v11

    mul-int v18, v7, v14

    add-int v18, v18, v10

    aget-object v18, v3, v18

    div-int/lit8 v28, v8, 0x8

    aput-byte v11, v18, v28

    add-int/lit8 v10, v10, 0x1

    goto :goto_1b

    :cond_20
    add-int/lit8 v8, v8, 0x8

    goto :goto_1a

    :cond_21
    const/4 v8, 0x0

    :goto_1c
    if-ge v8, v15, :cond_22

    aget-short v10, v1, v8

    aget-short v11, v13, v8

    invoke-virtual {v4, v10, v11}, Lsz8;->D(SS)S

    move-result v10

    aput-short v10, v1, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_1c

    :cond_22
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_19

    :cond_23
    const/4 v1, 0x0

    :goto_1d
    if-ge v1, v9, :cond_3e

    ushr-int/lit8 v7, v1, 0x3

    and-int/lit8 v6, v1, 0x7

    iget-boolean v8, v12, Lqy0;->j:Z

    if-eqz v8, :cond_37

    add-int/lit8 v8, v9, -0x20

    if-ne v1, v8, :cond_37

    const/16 v10, 0x40

    new-array v11, v10, [J

    const/16 v10, 0x20

    new-array v13, v10, [J

    const/16 v14, 0x9

    const/16 v18, 0x7

    new-array v4, v14, [B

    div-int/lit8 v14, v8, 0x8

    rem-int/lit8 v30, v8, 0x8

    if-eqz v23, :cond_26

    move-object/from16 v32, v3

    const/4 v3, 0x0

    :goto_1e
    if-ge v3, v10, :cond_27

    move/from16 v33, v3

    const/4 v10, 0x0

    :goto_1f
    const/16 v3, 0x9

    if-ge v10, v3, :cond_24

    add-int v3, v8, v33

    aget-object v3, v32, v3

    add-int v34, v14, v10

    aget-byte v3, v3, v34

    aput-byte v3, v4, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_1f

    :cond_24
    move/from16 v10, v21

    const/4 v3, 0x0

    :goto_20
    if-ge v3, v10, :cond_25

    aget-byte v10, v4, v3

    and-int/lit16 v10, v10, 0xff

    shr-int v10, v10, v30

    add-int/lit8 v34, v3, 0x1

    aget-byte v35, v4, v34

    rsub-int/lit8 v36, v30, 0x8

    shl-int v35, v35, v36

    or-int v10, v10, v35

    int-to-byte v10, v10

    aput-byte v10, v4, v3

    move/from16 v3, v34

    const/16 v10, 0x8

    goto :goto_20

    :cond_25
    const/4 v3, 0x0

    invoke-static {v4, v3}, Lxx3;->t([BI)J

    move-result-wide v34

    aput-wide v34, v11, v33

    add-int/lit8 v3, v33, 0x1

    const/16 v10, 0x20

    const/16 v21, 0x8

    goto :goto_1e

    :cond_26
    move-object/from16 v32, v3

    const/4 v3, 0x0

    :goto_21
    if-ge v3, v10, :cond_27

    add-int v25, v8, v3

    aget-object v10, v32, v25

    invoke-static {v10, v14}, Lxx3;->t([BI)J

    move-result-wide v34

    aput-wide v34, v11, v3

    add-int/lit8 v3, v3, 0x1

    const/16 v10, 0x20

    goto :goto_21

    :cond_27
    const/4 v3, 0x0

    const/16 v10, 0x20

    :goto_22
    if-ge v3, v10, :cond_2e

    aget-wide v33, v11, v3

    add-int/lit8 v35, v3, 0x1

    move/from16 v37, v6

    move/from16 v36, v7

    move-wide/from16 v6, v33

    move/from16 v33, v3

    move/from16 v3, v35

    :goto_23
    if-ge v3, v10, :cond_28

    aget-wide v38, v11, v3

    or-long v6, v6, v38

    add-int/lit8 v3, v3, 0x1

    const/16 v10, 0x20

    goto :goto_23

    :cond_28
    const-wide/16 v38, 0x0

    cmp-long v3, v6, v38

    if-nez v3, :cond_29

    goto/16 :goto_f

    :cond_29
    not-long v6, v6

    const-wide v40, 0x101010101010101L

    const/4 v3, 0x0

    :goto_24
    const/16 v10, 0x8

    if-ge v3, v10, :cond_2a

    ushr-long v42, v6, v3

    and-long v40, v40, v42

    add-long v38, v38, v40

    add-int/lit8 v3, v3, 0x1

    goto :goto_24

    :cond_2a
    const-wide v6, 0x808080808080808L

    and-long v6, v38, v6

    ushr-long v40, v6, v20

    or-long v6, v6, v40

    const/16 v22, 0x2

    ushr-long v40, v6, v22

    or-long v6, v6, v40

    const/16 v10, 0x8

    ushr-long v40, v38, v10

    and-long v42, v40, v6

    add-long v38, v38, v42

    move-wide/from16 v44, v38

    move-wide/from16 v38, v6

    move-wide/from16 v6, v44

    const/4 v3, 0x2

    :goto_25
    if-ge v3, v10, :cond_2b

    ushr-long v42, v38, v10

    and-long v38, v38, v42

    ushr-long v40, v40, v10

    and-long v42, v40, v38

    add-long v6, v6, v42

    add-int/lit8 v3, v3, 0x1

    const/16 v10, 0x8

    goto :goto_25

    :cond_2b
    long-to-int v3, v6

    and-int/lit16 v3, v3, 0xff

    int-to-long v6, v3

    aput-wide v6, v13, v33

    move/from16 v6, v35

    :goto_26
    const/16 v10, 0x20

    if-ge v6, v10, :cond_2c

    aget-wide v38, v11, v33

    shr-long v40, v38, v3

    and-long v40, v40, v16

    sub-long v40, v40, v16

    aget-wide v42, v11, v6

    and-long v40, v42, v40

    xor-long v38, v38, v40

    aput-wide v38, v11, v33

    add-int/lit8 v6, v6, 0x1

    goto :goto_26

    :cond_2c
    move/from16 v6, v35

    :goto_27
    if-ge v6, v10, :cond_2d

    aget-wide v38, v11, v6

    shr-long v40, v38, v3

    move v10, v6

    and-long v6, v40, v16

    neg-long v6, v6

    aget-wide v40, v11, v33

    and-long v6, v40, v6

    xor-long v6, v38, v6

    aput-wide v6, v11, v10

    add-int/lit8 v6, v10, 0x1

    const/16 v10, 0x20

    goto :goto_27

    :cond_2d
    move/from16 v3, v35

    move/from16 v7, v36

    move/from16 v6, v37

    goto/16 :goto_22

    :cond_2e
    move/from16 v37, v6

    move/from16 v36, v7

    const/4 v3, 0x0

    :goto_28
    if-ge v3, v10, :cond_30

    add-int/lit8 v6, v3, 0x1

    move v7, v6

    :goto_29
    const/16 v10, 0x40

    if-ge v7, v10, :cond_2f

    add-int v11, v8, v3

    aget-short v10, v26, v11

    add-int v33, v8, v7

    aget-short v34, v26, v33

    move/from16 v35, v3

    xor-int v3, v10, v34

    move/from16 v38, v11

    move-object/from16 v34, v12

    int-to-long v11, v3

    int-to-short v3, v7

    move/from16 v39, v6

    move/from16 v40, v7

    aget-wide v6, v13, v35

    long-to-int v6, v6

    int-to-short v6, v6

    xor-int/2addr v3, v6

    int-to-long v6, v3

    sub-long v6, v6, v16

    ushr-long v6, v6, p0

    neg-long v6, v6

    and-long/2addr v6, v11

    int-to-long v10, v10

    xor-long/2addr v10, v6

    long-to-int v3, v10

    int-to-short v3, v3

    aput-short v3, v26, v38

    aget-short v3, v26, v33

    int-to-long v10, v3

    xor-long/2addr v6, v10

    long-to-int v3, v6

    int-to-short v3, v3

    aput-short v3, v26, v33

    add-int/lit8 v7, v40, 0x1

    move-object/from16 v12, v34

    move/from16 v3, v35

    move/from16 v6, v39

    goto :goto_29

    :cond_2f
    move/from16 v39, v6

    move/from16 v3, v39

    const/16 v10, 0x20

    goto :goto_28

    :cond_30
    move-object/from16 v34, v12

    const/4 v3, 0x0

    :goto_2a
    if-ge v3, v9, :cond_38

    if-eqz v23, :cond_33

    const/4 v6, 0x0

    const/16 v7, 0x9

    :goto_2b
    if-ge v6, v7, :cond_31

    aget-object v8, v32, v3

    add-int v10, v14, v6

    aget-byte v8, v8, v10

    aput-byte v8, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_2b

    :cond_31
    const/4 v6, 0x0

    :goto_2c
    const/16 v10, 0x8

    if-ge v6, v10, :cond_32

    aget-byte v8, v4, v6

    and-int/lit16 v8, v8, 0xff

    shr-int v8, v8, v30

    add-int/lit8 v10, v6, 0x1

    aget-byte v11, v4, v10

    rsub-int/lit8 v12, v30, 0x8

    shl-int/2addr v11, v12

    or-int/2addr v8, v11

    int-to-byte v8, v8

    aput-byte v8, v4, v6

    move v6, v10

    goto :goto_2c

    :cond_32
    const/4 v6, 0x0

    invoke-static {v4, v6}, Lxx3;->t([BI)J

    move-result-wide v10

    goto :goto_2d

    :cond_33
    const/16 v7, 0x9

    aget-object v6, v32, v3

    invoke-static {v6, v14}, Lxx3;->t([BI)J

    move-result-wide v10

    :goto_2d
    const/4 v6, 0x0

    :goto_2e
    const/16 v8, 0x20

    if-ge v6, v8, :cond_34

    shr-long v38, v10, v6

    aget-wide v7, v13, v6

    long-to-int v7, v7

    shr-long v40, v10, v7

    xor-long v38, v38, v40

    and-long v38, v38, v16

    shl-long v7, v38, v7

    xor-long/2addr v7, v10

    shl-long v10, v38, v6

    xor-long/2addr v10, v7

    add-int/lit8 v6, v6, 0x1

    const/16 v7, 0x9

    goto :goto_2e

    :cond_34
    if-eqz v23, :cond_35

    const/4 v6, 0x0

    invoke-static {v6, v10, v11, v4}, Lg67;->E(IJ[B)V

    aget-object v6, v32, v3

    add-int/lit8 v7, v14, 0x8

    aget-byte v8, v6, v7

    and-int/lit16 v8, v8, 0xff

    ushr-int v8, v8, v30

    shl-int v8, v8, v30

    aget-byte v10, v4, v18

    and-int/lit16 v10, v10, 0xff

    rsub-int/lit8 v11, v30, 0x8

    ushr-int/2addr v10, v11

    or-int/2addr v8, v10

    int-to-byte v8, v8

    aput-byte v8, v6, v7

    const/16 v24, 0x0

    aget-byte v7, v4, v24

    and-int/lit16 v7, v7, 0xff

    shl-int v7, v7, v30

    aget-byte v8, v6, v14

    and-int/lit16 v8, v8, 0xff

    shl-int/2addr v8, v11

    ushr-int/2addr v8, v11

    or-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, v6, v14

    move/from16 v6, v18

    move/from16 v7, v20

    :goto_2f
    if-lt v6, v7, :cond_36

    aget-object v7, v32, v3

    add-int v8, v14, v6

    aget-byte v10, v4, v6

    and-int/lit16 v10, v10, 0xff

    shl-int v10, v10, v30

    add-int/lit8 v12, v6, -0x1

    aget-byte v12, v4, v12

    and-int/lit16 v12, v12, 0xff

    ushr-int/2addr v12, v11

    or-int/2addr v10, v12

    int-to-byte v10, v10

    aput-byte v10, v7, v8

    add-int/lit8 v6, v6, -0x1

    const/4 v7, 0x1

    goto :goto_2f

    :cond_35
    aget-object v6, v32, v3

    invoke-static {v14, v10, v11, v6}, Lg67;->E(IJ[B)V

    :cond_36
    add-int/lit8 v3, v3, 0x1

    const/16 v20, 0x1

    goto/16 :goto_2a

    :cond_37
    move-object/from16 v32, v3

    move/from16 v37, v6

    move/from16 v36, v7

    move-object/from16 v34, v12

    :cond_38
    add-int/lit8 v3, v1, 0x1

    move v4, v3

    :goto_30
    if-ge v4, v9, :cond_3a

    aget-object v6, v32, v1

    aget-byte v6, v6, v36

    aget-object v7, v32, v4

    aget-byte v7, v7, v36

    xor-int/2addr v6, v7

    int-to-byte v6, v6

    shr-int v6, v6, v37

    int-to-byte v6, v6

    const/16 v20, 0x1

    and-int/lit8 v6, v6, 0x1

    int-to-byte v6, v6

    neg-int v6, v6

    int-to-byte v6, v6

    const/4 v7, 0x0

    :goto_31
    if-ge v7, v5, :cond_39

    aget-object v8, v32, v1

    aget-byte v10, v8, v7

    aget-object v11, v32, v4

    aget-byte v11, v11, v7

    and-int/2addr v11, v6

    xor-int/2addr v10, v11

    int-to-byte v10, v10

    aput-byte v10, v8, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_31

    :cond_39
    add-int/lit8 v4, v4, 0x1

    goto :goto_30

    :cond_3a
    aget-object v4, v32, v1

    aget-byte v4, v4, v36

    shr-int v4, v4, v37

    const/16 v20, 0x1

    and-int/lit8 v4, v4, 0x1

    if-nez v4, :cond_3b

    goto/16 :goto_f

    :cond_3b
    const/4 v4, 0x0

    :goto_32
    if-ge v4, v9, :cond_3d

    if-eq v4, v1, :cond_3c

    aget-object v6, v32, v4

    aget-byte v6, v6, v36

    shr-int v6, v6, v37

    int-to-byte v6, v6

    and-int/lit8 v6, v6, 0x1

    int-to-byte v6, v6

    neg-int v6, v6

    int-to-byte v6, v6

    const/4 v7, 0x0

    :goto_33
    if-ge v7, v5, :cond_3c

    aget-object v8, v32, v4

    aget-byte v10, v8, v7

    aget-object v11, v32, v1

    aget-byte v11, v11, v7

    and-int/2addr v11, v6

    xor-int/2addr v10, v11

    int-to-byte v10, v10

    aput-byte v10, v8, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_33

    :cond_3c
    add-int/lit8 v4, v4, 0x1

    const/16 v20, 0x1

    goto :goto_32

    :cond_3d
    move v1, v3

    move-object/from16 v3, v32

    move-object/from16 v12, v34

    move/from16 v7, v36

    const/16 v20, 0x1

    const/16 v21, 0x8

    goto/16 :goto_1d

    :cond_3e
    move-object/from16 v32, v3

    const/16 v18, 0x7

    if-eqz v23, :cond_42

    rem-int/lit8 v1, v9, 0x8

    if-nez v1, :cond_40

    aget-object v1, v32, v7

    const/16 v20, 0x1

    add-int/lit8 v9, v9, -0x1

    const/16 v21, 0x8

    div-int/lit8 v9, v9, 0x8

    move-object/from16 v3, v31

    const/4 v6, 0x0

    invoke-static {v1, v9, v3, v6, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_3f
    :goto_34
    move-object/from16 v1, v29

    goto :goto_38

    :cond_40
    move-object/from16 v3, v31

    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_35
    const/16 v20, 0x1

    const/16 v21, 0x8

    if-ge v4, v9, :cond_3f

    add-int/lit8 v7, v9, -0x1

    div-int/lit8 v7, v7, 0x8

    :goto_36
    add-int/lit8 v8, v5, -0x1

    if-ge v7, v8, :cond_41

    add-int/lit8 v8, v6, 0x1

    aget-object v10, v32, v4

    aget-byte v11, v10, v7

    and-int/lit16 v11, v11, 0xff

    ushr-int/2addr v11, v1

    add-int/lit8 v7, v7, 0x1

    aget-byte v10, v10, v7

    rsub-int/lit8 v12, v1, 0x8

    shl-int/2addr v10, v12

    or-int/2addr v10, v11

    int-to-byte v10, v10

    aput-byte v10, v3, v6

    move v6, v8

    const/16 v20, 0x1

    goto :goto_36

    :cond_41
    add-int/lit8 v8, v6, 0x1

    aget-object v10, v32, v4

    aget-byte v7, v10, v7

    and-int/lit16 v7, v7, 0xff

    ushr-int/2addr v7, v1

    int-to-byte v7, v7

    aput-byte v7, v3, v6

    add-int/lit8 v4, v4, 0x1

    move v6, v8

    goto :goto_35

    :cond_42
    move-object/from16 v3, v31

    sub-int/2addr v15, v9

    add-int/lit8 v15, v15, 0x7

    const/16 v21, 0x8

    div-int/lit8 v15, v15, 0x8

    const/4 v1, 0x0

    :goto_37
    if-ge v1, v9, :cond_3f

    aget-object v4, v32, v1

    div-int/lit8 v5, v9, 0x8

    mul-int v6, v15, v1

    invoke-static {v4, v5, v3, v6, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_37

    :goto_38
    invoke-direct {v1, v3}, Lvy0;-><init>([B)V

    new-instance v3, Lty0;

    iget-object v4, v0, Luy0;->c:[B

    const/4 v6, 0x0

    const/16 v10, 0x20

    invoke-static {v4, v6, v10}, Lms8;->t([BII)[B

    move-result-object v4

    iget-object v5, v0, Luy0;->c:[B

    const/16 v6, 0x28

    invoke-static {v5, v10, v6}, Lms8;->t([BII)[B

    move-result-object v5

    iget-object v7, v0, Luy0;->c:[B

    iget-object v8, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v8, Lsy0;

    iget v8, v8, Lsy0;->b:I

    const/16 v22, 0x2

    mul-int/lit8 v8, v8, 0x2

    add-int/2addr v8, v6

    invoke-static {v7, v6, v8}, Lms8;->t([BII)[B

    move-result-object v7

    iget-object v8, v0, Luy0;->c:[B

    iget-object v9, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v9, Lsy0;

    iget v9, v9, Lsy0;->b:I

    mul-int/lit8 v9, v9, 0x2

    add-int/2addr v9, v6

    array-length v6, v8

    const/16 v25, 0x20

    add-int/lit8 v6, v6, -0x20

    invoke-static {v8, v9, v6}, Lms8;->t([BII)[B

    move-result-object v6

    iget-object v0, v0, Luy0;->c:[B

    array-length v8, v0

    add-int/lit8 v8, v8, -0x20

    array-length v9, v0

    invoke-static {v0, v8, v9}, Lms8;->t([BII)[B

    move-result-object v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    const/4 v8, 0x0

    iput v8, v3, Lty0;->a:I

    invoke-static {v4}, Lms8;->k([B)[B

    move-result-object v4

    iput-object v4, v3, Lty0;->b:[B

    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v4

    iput-object v4, v3, Lty0;->c:[B

    invoke-static {v7}, Lms8;->k([B)[B

    move-result-object v4

    iput-object v4, v3, Lty0;->d:[B

    invoke-static {v6}, Lms8;->k([B)[B

    move-result-object v4

    iput-object v4, v3, Lty0;->e:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v0

    iput-object v0, v3, Lty0;->f:[B

    iput-object v1, v3, Lty0;->k:Lvy0;

    new-instance v0, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    move-object/from16 v1, p1

    const/4 v4, 0x0

    invoke-direct {v0, v2, v3, v1, v4}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v0

    :cond_43
    const-wide/16 v16, 0x1

    const/16 v18, 0x4

    instance-of v2, v0, Ltx8;

    if-eqz v2, :cond_46

    check-cast v0, Ltx8;

    new-instance v2, Lya;

    sget-object v3, Lbw5;->c:Lf1;

    new-instance v4, Lhx8;

    iget-object v5, v0, Ltx8;->c:Lrx8;

    iget v5, v5, Lrx8;->b:I

    iget-object v6, v0, Luv6;->b:Ljava/lang/String;

    invoke-static {v6}, Lfi8;->f(Ljava/lang/String;)Lya;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lhx8;-><init>(ILya;)V

    invoke-direct {v2, v3, v4}, Lya;-><init>(Lf1;Ly0;)V

    new-instance v3, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    invoke-virtual {v0}, Ltx8;->getEncoded()[B

    move-result-object v4

    iget-object v0, v0, Ltx8;->c:Lrx8;

    iget v5, v0, Lrx8;->f:I

    iget v0, v0, Lrx8;->b:I

    move/from16 v6, v18

    invoke-static {v4, v6}, Ljd4;->c([BI)J

    move-result-wide v7

    long-to-int v10, v7

    int-to-long v7, v10

    invoke-static {v0, v7, v8}, Ljd4;->u(IJ)Z

    move-result v7

    if-eqz v7, :cond_45

    invoke-static {v4, v6, v5}, Ljd4;->o([BII)[B

    move-result-object v11

    add-int/2addr v6, v5

    invoke-static {v4, v6, v5}, Ljd4;->o([BII)[B

    move-result-object v12

    add-int/2addr v6, v5

    invoke-static {v4, v6, v5}, Ljd4;->o([BII)[B

    move-result-object v13

    add-int/2addr v6, v5

    invoke-static {v4, v6, v5}, Ljd4;->o([BII)[B

    move-result-object v14

    add-int/2addr v6, v5

    array-length v5, v4

    sub-int/2addr v5, v6

    invoke-static {v4, v6, v5}, Ljd4;->o([BII)[B

    move-result-object v15

    :try_start_6
    const-class v4, Llh0;

    invoke-static {v15, v4}, Ljd4;->l([BLjava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Llh0;
    :try_end_6
    .catch Ljava/lang/ClassNotFoundException; {:try_start_6 .. :try_end_6} :catch_4

    iget v4, v4, Llh0;->r:I

    const/16 v20, 0x1

    shl-int v0, v20, v0

    add-int/lit8 v0, v0, -0x1

    new-instance v9, Lsx8;

    if-eq v4, v0, :cond_44

    move/from16 v16, v4

    invoke-direct/range {v9 .. v16}, Lsx8;-><init>(I[B[B[B[B[BI)V

    :goto_39
    const/4 v4, 0x0

    goto :goto_3a

    :cond_44
    invoke-direct/range {v9 .. v15}, Lsx8;-><init>(I[B[B[B[B[B)V

    goto :goto_39

    :goto_3a
    invoke-direct {v3, v2, v9, v1, v4}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v3

    :catch_4
    move-exception v0

    const/4 v4, 0x0

    const-string v1, "cannot parse BDS: "

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lc6;->k(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v4

    :cond_45
    const/4 v4, 0x0

    const-string v0, "index out of bounds"

    invoke-static {v0}, Lc6;->f(Ljava/lang/String;)V

    return-object v4

    :cond_46
    instance-of v2, v0, Lnx8;

    if-eqz v2, :cond_49

    check-cast v0, Lnx8;

    new-instance v2, Lya;

    sget-object v3, Lbw5;->d:Lf1;

    new-instance v4, Ljx8;

    iget-object v5, v0, Lnx8;->c:Lkx8;

    iget v6, v5, Lkx8;->c:I

    iget v5, v5, Lkx8;->d:I

    iget-object v7, v0, Luv6;->b:Ljava/lang/String;

    invoke-static {v7}, Lfi8;->f(Ljava/lang/String;)Lya;

    move-result-object v7

    invoke-direct {v4, v6, v5, v7}, Ljx8;-><init>(IILya;)V

    invoke-direct {v2, v3, v4}, Lya;-><init>(Lf1;Ly0;)V

    new-instance v3, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    invoke-virtual {v0}, Lnx8;->getEncoded()[B

    move-result-object v4

    iget-object v0, v0, Lnx8;->c:Lkx8;

    iget-object v5, v0, Lkx8;->b:Lrx8;

    iget v5, v5, Lrx8;->f:I

    iget v0, v0, Lkx8;->c:I

    add-int/lit8 v6, v0, 0x7

    const/16 v21, 0x8

    div-int/lit8 v6, v6, 0x8

    invoke-static {v4, v6}, Ljd4;->c([BI)J

    move-result-wide v7

    long-to-int v7, v7

    int-to-long v9, v7

    invoke-static {v0, v9, v10}, Ljd4;->u(IJ)Z

    move-result v7

    if-eqz v7, :cond_48

    invoke-static {v4, v6, v5}, Ljd4;->o([BII)[B

    move-result-object v23

    add-int/2addr v6, v5

    invoke-static {v4, v6, v5}, Ljd4;->o([BII)[B

    move-result-object v24

    add-int/2addr v6, v5

    invoke-static {v4, v6, v5}, Ljd4;->o([BII)[B

    move-result-object v25

    add-int/2addr v6, v5

    invoke-static {v4, v6, v5}, Ljd4;->o([BII)[B

    move-result-object v14

    add-int/2addr v6, v5

    array-length v5, v4

    sub-int/2addr v5, v6

    invoke-static {v4, v6, v5}, Ljd4;->o([BII)[B

    move-result-object v15

    :try_start_7
    const-class v4, Lmh0;

    invoke-static {v15, v4}, Ljd4;->l([BLjava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmh0;
    :try_end_7
    .catch Ljava/lang/ClassNotFoundException; {:try_start_7 .. :try_end_7} :catch_5

    iget-wide v4, v4, Lmh0;->b:J

    shl-long v6, v16, v0

    sub-long v6, v6, v16

    cmp-long v0, v4, v6

    if-eqz v0, :cond_47

    new-instance v20, Llx8;

    move-wide/from16 v28, v4

    move-wide/from16 v21, v9

    move-object/from16 v26, v14

    move-object/from16 v27, v15

    invoke-direct/range {v20 .. v29}, Llx8;-><init>(J[B[B[B[B[BJ)V

    move-object/from16 v8, v20

    :goto_3b
    const/4 v4, 0x0

    goto :goto_3c

    :cond_47
    move-wide/from16 v21, v9

    new-instance v8, Llx8;

    move-object/from16 v11, v23

    move-object/from16 v12, v24

    move-object/from16 v13, v25

    invoke-direct/range {v8 .. v15}, Llx8;-><init>(J[B[B[B[B[B)V

    goto :goto_3b

    :goto_3c
    invoke-direct {v3, v2, v8, v1, v4}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v3

    :catch_5
    move-exception v0

    const/4 v4, 0x0

    const-string v1, "cannot parse BDSStateMap: "

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lc6;->k(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v4

    :cond_48
    const/4 v4, 0x0

    const-string v0, "index out of bounds"

    invoke-static {v0}, Lc6;->f(Ljava/lang/String;)V

    return-object v4

    :cond_49
    instance-of v2, v0, Lrs3;

    if-eqz v2, :cond_4a

    check-cast v0, Lrs3;

    iget-object v2, v0, Lrs3;->c:[B

    invoke-static {v2}, Lms8;->k([B)[B

    move-result-object v2

    new-instance v3, Lya;

    iget-object v0, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v0, Lqs3;

    sget-object v4, Lfi8;->i:Ljava/util/HashMap;

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf1;

    invoke-direct {v3, v0}, Lya;-><init>(Lf1;)V

    new-instance v0, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v4, Lp82;

    invoke-direct {v4, v2}, Lj1;-><init>([B)V

    const/4 v2, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v0

    :cond_4a
    instance-of v2, v0, Lcr6;

    if-eqz v2, :cond_4b

    check-cast v0, Lcr6;

    iget-object v2, v0, Lcr6;->c:[B

    invoke-static {v2}, Lms8;->k([B)[B

    move-result-object v2

    new-instance v3, Lya;

    iget-object v0, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v0, Lbr6;

    sget-object v4, Lfi8;->k:Ljava/util/HashMap;

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf1;

    invoke-direct {v3, v0}, Lya;-><init>(Lf1;)V

    new-instance v0, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v4, Lp82;

    invoke-direct {v4, v2}, Lj1;-><init>([B)V

    const/4 v2, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v0

    :cond_4b
    instance-of v2, v0, Lyj5;

    if-eqz v2, :cond_4c

    check-cast v0, Lyj5;

    iget-object v2, v0, Lyj5;->c:[B

    invoke-static {v2}, Lms8;->k([B)[B

    move-result-object v2

    new-instance v3, Lya;

    iget-object v0, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v0, Lxj5;

    sget-object v4, Lfi8;->q:Ljava/util/HashMap;

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf1;

    invoke-direct {v3, v0}, Lya;-><init>(Lf1;)V

    new-instance v0, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v4, Lp82;

    invoke-direct {v4, v2}, Lj1;-><init>([B)V

    const/4 v2, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v0

    :cond_4c
    instance-of v2, v0, Lm33;

    if-eqz v2, :cond_4d

    check-cast v0, Lm33;

    new-instance v2, Lya;

    iget-object v3, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v3, Lk33;

    sget-object v4, Lfi8;->s:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf1;

    invoke-direct {v2, v3}, Lya;-><init>(Lf1;)V

    new-instance v3, Ln33;

    iget-object v4, v0, Lm33;->c:[B

    invoke-static {v4}, Lms8;->k([B)[B

    move-result-object v4

    invoke-direct {v3, v4}, Ln33;-><init>([B)V

    new-instance v4, Ll33;

    iget-object v5, v0, Lm33;->d:[B

    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v5

    iget-object v6, v0, Lm33;->e:[B

    invoke-static {v6}, Lms8;->k([B)[B

    move-result-object v6

    iget-object v0, v0, Lm33;->f:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    const/4 v8, 0x0

    iput v8, v4, Ll33;->a:I

    iput-object v5, v4, Ll33;->b:[B

    iput-object v6, v4, Ll33;->c:[B

    iput-object v0, v4, Ll33;->d:[B

    iput-object v3, v4, Ll33;->e:Ln33;

    new-instance v0, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    const/4 v3, 0x0

    invoke-direct {v0, v2, v4, v1, v3}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v0

    :cond_4d
    instance-of v2, v0, Lp45;

    if-eqz v2, :cond_50

    check-cast v0, Lp45;

    new-instance v2, Lya;

    iget-object v3, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v3, Lo45;

    sget-object v4, Lfi8;->G:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf1;

    invoke-direct {v2, v3}, Lya;-><init>(Lf1;)V

    iget v3, v0, Lp45;->p:I

    const/4 v7, 0x1

    if-ne v3, v7, :cond_4e

    new-instance v3, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v4, Lw82;

    new-instance v5, Lp82;

    iget-object v0, v0, Lp45;->n:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v0

    invoke-direct {v5, v0}, Lj1;-><init>([B)V

    const/16 v0, 0x80

    const/4 v6, 0x0

    const/4 v10, 0x2

    invoke-direct {v4, v10, v0, v6, v5}, Lq2;-><init>(IIILb0;)V

    const/4 v5, 0x0

    invoke-direct {v3, v2, v4, v1, v5}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v3

    :cond_4e
    const/4 v5, 0x0

    const/4 v10, 0x2

    if-ne v3, v10, :cond_4f

    new-instance v3, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v4, Lp82;

    invoke-virtual {v0}, Lp45;->getEncoded()[B

    move-result-object v0

    invoke-direct {v4, v0}, Lj1;-><init>([B)V

    invoke-direct {v3, v2, v4, v1, v5}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v3

    :cond_4f
    new-instance v3, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    iget-object v4, v0, Lp45;->n:[B

    invoke-static {v4}, Lms8;->k([B)[B

    move-result-object v4

    invoke-virtual {v0}, Lp45;->getEncoded()[B

    move-result-object v0

    invoke-static {v4, v0}, Lcy0;->u([B[B)Lt82;

    move-result-object v0

    invoke-direct {v3, v2, v0, v1, v5}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v3

    :cond_50
    instance-of v2, v0, Lvj5;

    const/4 v3, -0x1

    if-eqz v2, :cond_51

    check-cast v0, Lvj5;

    new-instance v2, Lc0;

    invoke-direct {v2}, Lc0;-><init>()V

    new-instance v4, Lp82;

    iget-object v5, v0, Lvj5;->c:[B

    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v5

    invoke-direct {v4, v5}, Lj1;-><init>([B)V

    invoke-virtual {v2, v4}, Lc0;->a(Lb0;)V

    new-instance v4, Lp82;

    iget-object v5, v0, Lvj5;->d:[B

    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v5

    invoke-direct {v4, v5}, Lj1;-><init>([B)V

    invoke-virtual {v2, v4}, Lc0;->a(Lb0;)V

    new-instance v4, Lp82;

    iget-object v5, v0, Lvj5;->e:[B

    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v5

    invoke-direct {v4, v5}, Lj1;-><init>([B)V

    invoke-virtual {v2, v4}, Lc0;->a(Lb0;)V

    new-instance v4, Lp82;

    iget-object v5, v0, Lvj5;->f:[B

    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v5

    invoke-direct {v4, v5}, Lj1;-><init>([B)V

    invoke-virtual {v2, v4}, Lc0;->a(Lb0;)V

    new-instance v4, Lya;

    iget-object v0, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v0, Luj5;

    sget-object v5, Lfi8;->u:Ljava/util/HashMap;

    invoke-virtual {v5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf1;

    invoke-direct {v4, v0}, Lya;-><init>(Lf1;)V

    new-instance v0, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v5, Lt82;

    invoke-direct {v5, v2}, Lv1;-><init>(Lc0;)V

    iput v3, v5, Lt82;->c:I

    const/4 v2, 0x0

    invoke-direct {v0, v4, v5, v1, v2}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v0

    :cond_51
    instance-of v2, v0, Lpv6;

    if-eqz v2, :cond_52

    check-cast v0, Lpv6;

    new-instance v2, Lc0;

    invoke-direct {v2}, Lc0;-><init>()V

    new-instance v4, Lp82;

    iget-object v5, v0, Lpv6;->c:[B

    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v5

    invoke-direct {v4, v5}, Lj1;-><init>([B)V

    invoke-virtual {v2, v4}, Lc0;->a(Lb0;)V

    new-instance v4, Lp82;

    iget-object v5, v0, Lpv6;->d:[B

    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v5

    invoke-direct {v4, v5}, Lj1;-><init>([B)V

    invoke-virtual {v2, v4}, Lc0;->a(Lb0;)V

    new-instance v4, Lp82;

    iget-object v5, v0, Lpv6;->e:[B

    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v5

    invoke-direct {v4, v5}, Lj1;-><init>([B)V

    invoke-virtual {v2, v4}, Lc0;->a(Lb0;)V

    new-instance v4, Lp82;

    iget-object v5, v0, Lpv6;->f:[B

    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v5

    invoke-direct {v4, v5}, Lj1;-><init>([B)V

    invoke-virtual {v2, v4}, Lc0;->a(Lb0;)V

    new-instance v4, Lp82;

    iget-object v5, v0, Lpv6;->k:[B

    invoke-static {v5}, Lms8;->k([B)[B

    move-result-object v5

    invoke-direct {v4, v5}, Lj1;-><init>([B)V

    invoke-virtual {v2, v4}, Lc0;->a(Lb0;)V

    new-instance v4, Lya;

    iget-object v0, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v0, Lov6;

    sget-object v5, Lfi8;->w:Ljava/util/HashMap;

    invoke-virtual {v5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf1;

    invoke-direct {v4, v0}, Lya;-><init>(Lf1;)V

    new-instance v0, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v5, Lt82;

    invoke-direct {v5, v2}, Lv1;-><init>(Lc0;)V

    iput v3, v5, Lt82;->c:I

    const/4 v2, 0x0

    invoke-direct {v0, v4, v5, v1, v2}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v0

    :cond_52
    instance-of v2, v0, Li45;

    if-eqz v2, :cond_55

    check-cast v0, Li45;

    new-instance v2, Lya;

    iget-object v3, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v3, Lh45;

    sget-object v4, Lfi8;->I:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf1;

    invoke-direct {v2, v3}, Lya;-><init>(Lf1;)V

    iget v3, v0, Li45;->r:I

    const/4 v7, 0x1

    if-ne v3, v7, :cond_53

    new-instance v3, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v4, Lw82;

    new-instance v5, Lp82;

    iget-object v0, v0, Li45;->q:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v0

    invoke-direct {v5, v0}, Lj1;-><init>([B)V

    const/4 v6, 0x0

    invoke-direct {v4, v6, v6, v5}, Lq2;-><init>(ZILb0;)V

    invoke-direct {v3, v2, v4, v1}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Lq1;Lx1;)V

    return-object v3

    :cond_53
    const/4 v10, 0x2

    if-ne v3, v10, :cond_54

    new-instance v3, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v4, Lp82;

    invoke-virtual {v0}, Li45;->getEncoded()[B

    move-result-object v0

    invoke-direct {v4, v0}, Lp82;-><init>([B)V

    invoke-direct {v3, v2, v4, v1}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Lq1;Lx1;)V

    return-object v3

    :cond_54
    new-instance v3, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    iget-object v4, v0, Li45;->q:[B

    invoke-static {v4}, Lms8;->k([B)[B

    move-result-object v4

    invoke-virtual {v0}, Li45;->getEncoded()[B

    move-result-object v0

    invoke-static {v4, v0}, Lcy0;->u([B[B)Lt82;

    move-result-object v0

    invoke-direct {v3, v2, v0, v1}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Lq1;Lx1;)V

    return-object v3

    :cond_55
    instance-of v2, v0, Lpl2;

    if-eqz v2, :cond_56

    check-cast v0, Lpl2;

    new-instance v2, Lya;

    iget-object v3, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v3, Lol2;

    sget-object v4, Lfi8;->y:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf1;

    invoke-direct {v2, v3}, Lya;-><init>(Lf1;)V

    new-instance v3, Lql2;

    iget-object v4, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v4, Lol2;

    iget-object v5, v0, Lpl2;->c:[B

    iget-object v6, v0, Lpl2;->p:[B

    invoke-direct {v3, v4, v5, v6}, Lql2;-><init>(Lol2;[B[B)V

    new-instance v4, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v5, Lp82;

    iget-object v6, v0, Lpl2;->c:[B

    iget-object v7, v0, Lpl2;->d:[B

    iget-object v8, v0, Lpl2;->e:[B

    iget-object v9, v0, Lpl2;->f:[B

    iget-object v10, v0, Lpl2;->k:[B

    iget-object v11, v0, Lpl2;->n:[B

    filled-new-array/range {v6 .. v11}, [[B

    move-result-object v0

    invoke-static {v0}, Lms8;->q([[B)[B

    move-result-object v0

    invoke-direct {v5, v0}, Lp82;-><init>([B)V

    iget-object v0, v3, Lql2;->c:[B

    iget-object v3, v3, Lql2;->d:[B

    invoke-static {v0, v3}, Lms8;->p([B[B)[B

    move-result-object v0

    invoke-direct {v4, v2, v5, v1, v0}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Ly0;Lx1;[B)V

    return-object v4

    :cond_56
    instance-of v2, v0, Lgi0;

    if-eqz v2, :cond_57

    check-cast v0, Lgi0;

    new-instance v2, Lya;

    iget-object v3, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v3, Lfi0;

    sget-object v4, Lfi8;->A:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf1;

    invoke-direct {v2, v3}, Lya;-><init>(Lf1;)V

    invoke-virtual {v0}, Lgi0;->getEncoded()[B

    move-result-object v0

    new-instance v3, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v4, Lp82;

    invoke-direct {v4, v0}, Lp82;-><init>([B)V

    invoke-direct {v3, v2, v4, v1}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Lq1;Lx1;)V

    return-object v3

    :cond_57
    instance-of v2, v0, Lk24;

    if-eqz v2, :cond_58

    check-cast v0, Lk24;

    new-instance v2, Lya;

    iget-object v3, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v3, Lj24;

    sget-object v4, Lfi8;->C:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf1;

    invoke-direct {v2, v3}, Lya;-><init>(Lf1;)V

    iget-object v0, v0, Lk24;->c:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v0

    new-instance v3, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v4, Lp82;

    invoke-direct {v4, v0}, Lp82;-><init>([B)V

    invoke-direct {v3, v2, v4, v1}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Lq1;Lx1;)V

    return-object v3

    :cond_58
    instance-of v2, v0, Lse6;

    if-eqz v2, :cond_59

    check-cast v0, Lse6;

    new-instance v2, Lya;

    iget-object v3, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v3, Lre6;

    sget-object v4, Lfi8;->E:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf1;

    invoke-direct {v2, v3}, Lya;-><init>(Lf1;)V

    invoke-virtual {v0}, Lse6;->getEncoded()[B

    move-result-object v0

    new-instance v3, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v4, Lp82;

    invoke-direct {v4, v0}, Lp82;-><init>([B)V

    invoke-direct {v3, v2, v4, v1}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Lq1;Lx1;)V

    return-object v3

    :cond_59
    instance-of v2, v0, Ln95;

    if-eqz v2, :cond_5a

    check-cast v0, Ln95;

    new-instance v2, Lya;

    iget-object v3, v0, Lei0;->b:Ljava/lang/Object;

    check-cast v3, Lm95;

    sget-object v4, Lfi8;->M:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf1;

    invoke-direct {v2, v3}, Lya;-><init>(Lf1;)V

    iget-object v0, v0, Ln95;->c:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v0

    new-instance v3, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v4, Lp82;

    invoke-direct {v4, v0}, Lp82;-><init>([B)V

    invoke-direct {v3, v2, v4, v1}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Lq1;Lx1;)V

    return-object v3

    :cond_5a
    instance-of v2, v0, Lui7;

    if-eqz v2, :cond_5b

    check-cast v0, Lui7;

    new-instance v2, Lya;

    iget-object v3, v0, Lui7;->c:Lti7;

    sget-object v4, Lfi8;->O:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf1;

    invoke-direct {v2, v3}, Lya;-><init>(Lf1;)V

    iget-object v0, v0, Lui7;->b:[B

    invoke-static {v0}, Lms8;->k([B)[B

    move-result-object v0

    new-instance v3, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;

    new-instance v4, Lp82;

    invoke-direct {v4, v0}, Lp82;-><init>([B)V

    invoke-direct {v3, v2, v4, v1}, Lorg/bouncycastle/asn1/pkcs/PrivateKeyInfo;-><init>(Lya;Lq1;Lx1;)V

    return-object v3

    :cond_5b
    const-string v0, "key parameters not recognized"

    invoke-static {v0}, Ly5;->m(Ljava/lang/String;)V

    const/16 v19, 0x0

    return-object v19
.end method

.method public static final m(Lej5;)Lmx6;
    .locals 7

    iget-object p0, p0, Ln22;->a:Ljava/util/LinkedHashMap;

    sget-object v0, Lcy0;->c:Lq34;

    invoke-virtual {p0, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwx6;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    sget-object v2, Lcy0;->d:Lma2;

    invoke-virtual {p0, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lzl8;

    if-eqz v2, :cond_8

    sget-object v3, Lcy0;->e:Llv1;

    invoke-virtual {p0, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    sget-object v4, Lg67;->f:Lnh4;

    invoke-virtual {p0, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_7

    invoke-interface {v0}, Lwx6;->getSavedStateRegistry()Lot9;

    move-result-object v0

    invoke-virtual {v0}, Lot9;->e()Lux6;

    move-result-object v0

    instance-of v4, v0, Lrx6;

    if-eqz v4, :cond_0

    check-cast v0, Lrx6;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_6

    invoke-static {v2}, Lcy0;->w(Lzl8;)Lsx6;

    move-result-object v2

    iget-object v2, v2, Lsx6;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmx6;

    if-nez v4, :cond_5

    invoke-virtual {v0}, Lrx6;->b()V

    iget-object v4, v0, Lrx6;->c:Landroid/os/Bundle;

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v4, p0}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v4, p0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v5

    if-nez v5, :cond_3

    const/4 v5, 0x0

    new-array v6, v5, [Lpw5;

    invoke-static {v6, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Lpw5;

    invoke-static {v5}, Ljd4;->b([Lpw5;)Landroid/os/Bundle;

    move-result-object v5

    :cond_3
    invoke-virtual {v4, p0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/os/BaseBundle;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    iput-object v1, v0, Lrx6;->c:Landroid/os/Bundle;

    :cond_4
    move-object v1, v5

    :goto_1
    invoke-static {v1, v3}, Ljm1;->k(Landroid/os/Bundle;Landroid/os/Bundle;)Lmx6;

    move-result-object v0

    invoke-interface {v2, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_5
    return-object v4

    :cond_6
    const-string p0, "enableSavedStateHandles() wasn\'t called prior to createSavedStateHandle() call"

    invoke-static {p0}, Ll0;->e(Ljava/lang/String;)V

    return-object v1

    :cond_7
    const-string p0, "CreationExtras must have a value by `VIEW_MODEL_KEY`"

    invoke-static {p0}, Lc6;->f(Ljava/lang/String;)V

    return-object v1

    :cond_8
    const-string p0, "CreationExtras must have a value by `VIEW_MODEL_STORE_OWNER_KEY`"

    invoke-static {p0}, Lc6;->f(Ljava/lang/String;)V

    return-object v1

    :cond_9
    const-string p0, "CreationExtras must have a value by `SAVED_STATE_REGISTRY_OWNER_KEY`"

    invoke-static {p0}, Lc6;->f(Ljava/lang/String;)V

    return-object v1
.end method

.method public static n([B)Ljava/util/ArrayList;
    .locals 2

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    invoke-virtual {p0}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lq48;->c(Ljava/nio/ByteBuffer;)Lq48;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static o([B)Ljava/util/LinkedHashMap;
    .locals 3

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    :goto_0
    invoke-virtual {p0}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lq48;->c(Ljava/nio/ByteBuffer;)Lq48;

    move-result-object v1

    iget v2, v1, Lq48;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1}, Lq48;->b()[B

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static p(Ljava/lang/String;)[B
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/16 v0, 0xb

    invoke-static {p0, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    return-object p0
.end method

.method public static final q(Lwx6;)V
    .locals 3

    invoke-interface {p0}, Lfu4;->getLifecycle()Lhu4;

    move-result-object v0

    iget-object v0, v0, Lhu4;->d:Lst4;

    sget-object v1, Lst4;->b:Lst4;

    if-eq v0, v1, :cond_1

    sget-object v1, Lst4;->c:Lst4;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, "Failed requirement."

    invoke-static {p0}, Lc6;->f(Ljava/lang/String;)V

    return-void

    :cond_1
    :goto_0
    invoke-interface {p0}, Lwx6;->getSavedStateRegistry()Lot9;

    move-result-object v0

    invoke-virtual {v0}, Lot9;->e()Lux6;

    move-result-object v0

    if-nez v0, :cond_2

    new-instance v0, Lrx6;

    invoke-interface {p0}, Lwx6;->getSavedStateRegistry()Lot9;

    move-result-object v1

    move-object v2, p0

    check-cast v2, Lzl8;

    invoke-direct {v0, v1, v2}, Lrx6;-><init>(Lot9;Lzl8;)V

    invoke-interface {p0}, Lwx6;->getSavedStateRegistry()Lot9;

    move-result-object v1

    const-string v2, "androidx.lifecycle.internal.SavedStateHandlesProvider"

    invoke-virtual {v1, v2, v0}, Lot9;->h(Ljava/lang/String;Lux6;)V

    invoke-interface {p0}, Lfu4;->getLifecycle()Lhu4;

    move-result-object p0

    new-instance v1, Lnx6;

    invoke-direct {v1, v0}, Lnx6;-><init>(Lrx6;)V

    invoke-virtual {p0, v1}, Lhu4;->a(Leu4;)V

    :cond_2
    return-void
.end method

.method public static r(Ljava/util/List;)[B
    .locals 4

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq48;

    invoke-virtual {v1}, Lq48;->a()[B

    move-result-object v1

    const/4 v2, 0x0

    array-length v3, v1

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public static s(Ljava/util/LinkedHashMap;)[B
    .locals 4

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    new-instance v2, Lq48;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-direct {v2, v1, v3}, Lq48;-><init>([BI)V

    invoke-virtual {v2}, Lq48;->a()[B

    move-result-object v1

    const/4 v2, 0x0

    array-length v3, v1

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public static t([B)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/16 v0, 0xb

    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static u([B[B)Lt82;
    .locals 2

    new-instance v0, Lc0;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lc0;-><init>(I)V

    new-instance v1, Lp82;

    invoke-direct {v1, p0}, Lj1;-><init>([B)V

    invoke-virtual {v0, v1}, Lc0;->a(Lb0;)V

    new-instance p0, Lp82;

    invoke-direct {p0, p1}, Lj1;-><init>([B)V

    invoke-virtual {v0, p0}, Lc0;->a(Lb0;)V

    new-instance p0, Lt82;

    invoke-direct {p0, v0}, Lv1;-><init>(Lc0;)V

    const/4 p1, -0x1

    iput p1, p0, Lt82;->c:I

    return-object p0
.end method

.method public static v(Ln60;)[B
    .locals 2

    iget-boolean v0, p0, Ln60;->a:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    :try_start_0
    invoke-static {p0}, Lpe4;->i(Ln60;)Lorg/bouncycastle/asn1/x509/SubjectPublicKeyInfo;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {p0}, Ly0;->i()[B

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p0

    :catch_0
    return-object v1

    :cond_0
    const-string p0, "private key found"

    invoke-static {p0}, Lc6;->f(Ljava/lang/String;)V

    return-object v1
.end method

.method public static final w(Lzl8;)Lsx6;
    .locals 3

    new-instance v0, Lqx6;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    instance-of v1, p0, Lw24;

    if-eqz v1, :cond_0

    move-object v1, p0

    check-cast v1, Lw24;

    invoke-interface {v1}, Lw24;->getDefaultViewModelCreationExtras()Lej5;

    move-result-object v1

    goto :goto_0

    :cond_0
    sget-object v1, Lm22;->b:Lm22;

    :goto_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p0}, Lzl8;->getViewModelStore()Lyl8;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Llj3;

    invoke-direct {v2, p0, v0, v1}, Llj3;-><init>(Lyl8;Lwl8;Ln22;)V

    const-class p0, Lsx6;

    invoke-static {p0}, Lph6;->a(Ljava/lang/Class;)Ln81;

    move-result-object p0

    const-string v0, "androidx.lifecycle.internal.SavedStateHandlesVM"

    invoke-virtual {v2, p0, v0}, Llj3;->b(Ln81;Ljava/lang/String;)Ltl8;

    move-result-object p0

    check-cast p0, Lsx6;

    return-object p0
.end method

.method public static x(Ljava/lang/String;)Z
    .locals 4

    sget-object v0, Ljr8;->a:Lve;

    sget-object v0, Lbf;->c:Ljava/util/HashSet;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lbf;

    iget-object v3, v2, Lbf;->a:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_5

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbf;

    invoke-virtual {v0}, Lbf;->a()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Lbf;->b()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_3
    const/4 p0, 0x1

    return p0

    :cond_4
    return v2

    :cond_5
    const-string v0, "Unknown feature "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lg84;->h(Ljava/lang/String;)V

    return v2
.end method

.method public static z(Ljr7;)Ljava/util/ArrayList;
    .locals 7

    const-string v0, "[ -d @@ ]"

    invoke-virtual {p0, v0}, Ljr7;->b(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljr7;->f()[Ljr7;

    move-result-object p0

    const/4 v2, 0x0

    if-eqz p0, :cond_1

    array-length v3, p0

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, p0, v4

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5, v0}, Ljr7;->b(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-static {v5}, Lcy0;->z(Ljr7;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljr7;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, ".fuse"

    invoke-static {v3, v4, v2}, Luq7;->V(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    return-object p0

    :cond_4
    const-string v0, "listRecursive: Not a directory \'"

    const-string v1, "\'"

    invoke-static {p0, v1, v0}, Lf6;->h(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public abstract b(Ljava/lang/annotation/Annotation;)Lcy0;
.end method

.method public abstract c()Ls79;
.end method

.method public abstract d()Lee;
.end method

.method public abstract y(Ljava/lang/annotation/Annotation;)Z
.end method
