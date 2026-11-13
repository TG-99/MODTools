.class public final Lorg/swiftapps/swiftbackup/common/V;
.super Ljava/lang/Object;
.source "r8-map-id-1bff7581625143effd57ac0798e0b9b336d7bf32101928a795c6093adf9a91d0"


# static fields
.field public static final INSTANCE:Lorg/swiftapps/swiftbackup/common/V;

.field private static final logTag:Ljava/lang/String;

.field private static vp:Z

.field private static final z$delegate:Los4;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lorg/swiftapps/swiftbackup/common/V;

    invoke-direct {v0}, Lorg/swiftapps/swiftbackup/common/V;-><init>()V

    sput-object v0, Lorg/swiftapps/swiftbackup/common/V;->INSTANCE:Lorg/swiftapps/swiftbackup/common/V;

    const-string v0, "V"

    sput-object v0, Lorg/swiftapps/swiftbackup/common/V;->logTag:Ljava/lang/String;

    new-instance v0, Lq9;

    const/16 v1, 0x11

    invoke-direct {v0, v1}, Lq9;-><init>(I)V

    new-instance v1, Lgv7;

    invoke-direct {v1, v0}, Lgv7;-><init>(Lbt3;)V

    sput-object v1, Lorg/swiftapps/swiftbackup/common/V;->z$delegate:Los4;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final _get_a_$lambda$0()Z
    .locals 3

    sget-object v0, Lorg/swiftapps/swiftbackup/common/V;->INSTANCE:Lorg/swiftapps/swiftbackup/common/V;

    invoke-virtual {v0}, Lorg/swiftapps/swiftbackup/common/V;->getZ()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "f4s6woi0e98"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static final _get_non_$lambda$0(Ljava/lang/String;)Lorg/swiftapps/swiftbackup/anonymous/MFirebaseUser;
    .locals 2

    sget-object v0, Lw14;->a:Lgv7;

    invoke-static {}, Lw14;->c()Lcom/google/gson/a;

    move-result-object v0

    const-class v1, Lorg/swiftapps/swiftbackup/anonymous/MFirebaseUser;

    invoke-virtual {v0, p0, v1}, Lcom/google/gson/a;->c(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/swiftapps/swiftbackup/anonymous/MFirebaseUser;

    return-object p0
.end method

.method private static final _set_non_$lambda$0$0(Lorg/swiftapps/swiftbackup/anonymous/MFirebaseUser;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lw14;->a:Lgv7;

    invoke-static {}, Lw14;->c()Lcom/google/gson/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/google/gson/a;->i(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic a()Z
    .locals 1

    invoke-static {}, Lorg/swiftapps/swiftbackup/common/V;->_get_a_$lambda$0()Z

    move-result v0

    return v0
.end method

.method public static synthetic b()Landroid/content/SharedPreferences;
    .locals 1

    invoke-static {}, Lorg/swiftapps/swiftbackup/common/V;->z_delegate$lambda$0()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private final isUseSecurePreferences()Z
    .locals 2

    const-string p0, "use_alt_preferences"

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcz4;->f:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_0

    invoke-interface {v1, p0, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    goto :goto_0

    :cond_0
    const-string p0, "prefs"

    invoke-static {p0}, Lpe4;->F(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return v0
.end method

.method private final setUseSecurePreferences(Z)V
    .locals 1

    sget-object p0, Lcz4;->k:Landroid/content/SharedPreferences$Editor;

    if-eqz p0, :cond_0

    const-string v0, "use_alt_preferences"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :cond_0
    const-string p0, "editor"

    invoke-static {p0}, Lpe4;->F(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private static final z_delegate$lambda$0()Landroid/content/SharedPreferences;
    .locals 7

    sget-object v0, Lorg/swiftapps/swiftbackup/common/V;->INSTANCE:Lorg/swiftapps/swiftbackup/common/V;

    invoke-direct {v0}, Lorg/swiftapps/swiftbackup/common/V;->isUseSecurePreferences()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lorg/swiftapps/swiftbackup/common/V;->z_delegate$lambda$0$getSecurePreferences()Lf67;

    move-result-object v0

    return-object v0

    :cond_0
    :try_start_0
    invoke-static {}, Lorg/swiftapps/swiftbackup/common/V;->z_delegate$lambda$0$getEncryptedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    sget-object v1, Lvr6;->INSTANCE:Lvr6;

    sget-object v2, Lorg/swiftapps/swiftbackup/common/V;->logTag:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lio4;->b(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "Failed keystore init: "

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    invoke-static {}, Lorg/swiftapps/swiftbackup/common/V;->z_delegate$lambda$0$getSecurePreferences()Lf67;

    move-result-object v0

    sget-object v1, Lorg/swiftapps/swiftbackup/common/V;->INSTANCE:Lorg/swiftapps/swiftbackup/common/V;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lorg/swiftapps/swiftbackup/common/V;->setUseSecurePreferences(Z)V

    return-object v0
.end method

.method private static final z_delegate$lambda$0$getEncryptedPreferences()Landroid/content/SharedPreferences;
    .locals 7

    sget-object v0, Lkw2;->e:Ljava/nio/charset/Charset;

    sget-object v0, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v0

    const-string v1, "esprefs"

    sget-object v2, Lkw2;->f:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {}, Lus2;->B()Lty3;

    move-result-object v1

    sget-object v3, Ll48;->a:Ljava/security/SecureRandom;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "__androidx_security_crypto_encrypted_prefs_key_keyset__"

    sget-object v4, Lj48;->AES_SIV:Lj48;

    invoke-static {v0, v3, v1, v4}, Ll48;->a(Landroid/content/SharedPreferences;Ljava/lang/String;Lty3;Lj48;)Lk48;

    move-result-object v3

    const-string v4, "__androidx_security_crypto_encrypted_prefs_value_keyset__"

    sget-object v5, Lj48;->AES_GCM:Lj48;

    invoke-static {v0, v4, v1, v5}, Ll48;->a(Landroid/content/SharedPreferences;Ljava/lang/String;Lty3;Lj48;)Lk48;

    move-result-object v1

    new-instance v4, Lkw2;

    new-instance v5, Lvk9;

    const/16 v6, 0x11

    invoke-direct {v5, v3, v6}, Lvk9;-><init>(Ljava/lang/Object;I)V

    new-instance v3, Ll39;

    invoke-direct {v3, v1}, Ll39;-><init>(Lk48;)V

    invoke-direct {v4, v0, v5, v3}, Lkw2;-><init>(Landroid/content/SharedPreferences;Lvk9;Ll39;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    return-object v4

    :catchall_0
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method private static final z_delegate$lambda$0$getSecurePreferences()Lf67;
    .locals 6

    new-instance v0, Lf67;

    sget-object v1, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v1

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->d()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const-string v2, ""

    :cond_0
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v3, v0, Lf67;->a:Landroid/content/SharedPreferences;

    const/4 v4, 0x0

    if-nez v3, :cond_2

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    invoke-virtual {v1, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    :goto_0
    iput-object v3, v0, Lf67;->a:Landroid/content/SharedPreferences;

    :cond_2
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    :try_start_0
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1}, Lf67;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-static {v2, v1}, Lja;->d(Ljava/lang/String;[B)Lia;

    move-result-object v1

    invoke-virtual {v1}, Lia;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lf67;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lf67;->a:Landroid/content/SharedPreferences;

    invoke-interface {v2, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    invoke-static {}, Lja;->c()V

    const-string v2, "AES"

    invoke-static {v2}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object v2

    const/16 v3, 0x80

    invoke-virtual {v2, v3}, Ljavax/crypto/KeyGenerator;->init(I)V

    invoke-virtual {v2}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object v2

    invoke-static {}, Lja;->c()V

    new-instance v3, Ljava/security/SecureRandom;

    invoke-direct {v3}, Ljava/security/SecureRandom;-><init>()V

    const/16 v4, 0x20

    new-array v4, v4, [B

    invoke-virtual {v3, v4}, Ljava/security/SecureRandom;->nextBytes([B)V

    new-instance v3, Ljavax/crypto/spec/SecretKeySpec;

    const-string v5, "HmacSHA256"

    invoke-direct {v3, v4, v5}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance v4, Lia;

    invoke-direct {v4, v2, v3}, Lia;-><init>(Ljavax/crypto/SecretKey;Ljavax/crypto/spec/SecretKeySpec;)V

    iput-object v4, v0, Lf67;->b:Lia;

    iget-object v2, v0, Lf67;->a:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-virtual {v4}, Lia;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "f67"

    const-string v2, "Key not committed to prefs"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_3
    invoke-static {v2}, Lja;->e(Ljava/lang/String;)Lia;

    move-result-object v1

    iput-object v1, v0, Lf67;->b:Lia;

    :cond_4
    :goto_1
    iget-object v1, v0, Lf67;->b:Lia;

    if-eqz v1, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Ljava/security/GeneralSecurityException;

    const-string v1, "Problem generating Key"

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_6
    :try_start_1
    invoke-virtual {v0, v1}, Lf67;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-static {v2, v1}, Lja;->d(Ljava/lang/String;[B)Lia;

    move-result-object v1

    iput-object v1, v0, Lf67;->b:Lia;
    :try_end_1
    .catch Ljava/security/GeneralSecurityException; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    :catch_1
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public final getA()Z
    .locals 1

    new-instance p0, Ljx;

    const/16 v0, 0x19

    invoke-direct {p0, v0}, Ljx;-><init>(I)V

    :try_start_0
    invoke-virtual {p0}, Ljx;->invoke()Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    :goto_0
    check-cast p0, Ljava/lang/Boolean;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_1

    :cond_0
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public final getB()Ljava/lang/Integer;
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/common/V;->getZ()Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "sdlnerg304gn;29"

    const/4 v2, -0x1

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-ne p0, v2, :cond_0

    return-object v0

    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v0
.end method

.method public final getC()Ljava/lang/Boolean;
    .locals 2

    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/common/V;->getZ()Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "xy399302nidlxowdkkeng"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public final getG()Z
    .locals 2

    const-string p0, "8475d34h4k"

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcz4;->f:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_0

    invoke-interface {v1, p0, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    goto :goto_0

    :cond_0
    const-string p0, "prefs"

    invoke-static {p0}, Lpe4;->F(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return v0
.end method

.method public final getNon()Lorg/swiftapps/swiftbackup/anonymous/MFirebaseUser;
    .locals 2

    const-string p0, "456987168448"

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcz4;->f:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_0

    invoke-interface {v1, p0, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, "prefs"

    invoke-static {p0}, Lpe4;->F(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-object p0, v0

    :goto_0
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    :try_start_1
    invoke-static {p0}, Lorg/swiftapps/swiftbackup/common/V;->_get_non_$lambda$0(Ljava/lang/String;)Lorg/swiftapps/swiftbackup/anonymous/MFirebaseUser;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_2
    :goto_1
    return-object v0
.end method

.method public final getT()Z
    .locals 2

    const-string p0, "392ksm94502"

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcz4;->f:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_0

    invoke-interface {v1, p0, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    goto :goto_0

    :cond_0
    const-string p0, "prefs"

    invoke-static {p0}, Lpe4;->F(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return v0
.end method

.method public final getV()J
    .locals 2

    const-string p0, "9s1vek93j"

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcz4;->f:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_0

    invoke-interface {v1, p0, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, "prefs"

    invoke-static {p0}, Lpe4;->F(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-object p0, v0

    :goto_0
    if-eqz p0, :cond_1

    invoke-static {p0}, Luq7;->Y(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    :cond_1
    invoke-static {v0}, Lio4;->h(Ljava/lang/Long;)J

    move-result-wide v0

    return-wide v0
.end method

.method public final getVp()Z
    .locals 0

    sget-boolean p0, Lorg/swiftapps/swiftbackup/common/V;->vp:Z

    return p0
.end method

.method public final getZ()Landroid/content/SharedPreferences;
    .locals 0

    sget-object p0, Lorg/swiftapps/swiftbackup/common/V;->z$delegate:Los4;

    invoke-interface {p0}, Los4;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/SharedPreferences;

    return-object p0
.end method

.method public final setA(Z)V
    .locals 1

    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/common/V;->getZ()Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "f4s6woi0e98"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setB(Ljava/lang/Integer;)V
    .locals 1

    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/common/V;->getZ()Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    const-string v0, "sdlnerg304gn;29"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setC(Ljava/lang/Boolean;)V
    .locals 1

    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/common/V;->getZ()Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const-string v0, "xy399302nidlxowdkkeng"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setG(Z)V
    .locals 1

    sget-object p0, Lcz4;->k:Landroid/content/SharedPreferences$Editor;

    if-eqz p0, :cond_0

    const-string v0, "8475d34h4k"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :cond_0
    const-string p0, "editor"

    invoke-static {p0}, Lpe4;->F(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final setNon(Lorg/swiftapps/swiftbackup/anonymous/MFirebaseUser;)V
    .locals 1

    const/4 p0, 0x0

    if-eqz p1, :cond_0

    :try_start_0
    invoke-static {p1}, Lorg/swiftapps/swiftbackup/common/V;->_set_non_$lambda$0$0(Lorg/swiftapps/swiftbackup/anonymous/MFirebaseUser;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_0
    move-object p1, p0

    :goto_0
    sget-object v0, Lcz4;->k:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_1

    const-string p0, "456987168448"

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void

    :cond_1
    const-string p1, "editor"

    invoke-static {p1}, Lpe4;->F(Ljava/lang/String;)V

    throw p0
.end method

.method public final setT(Z)V
    .locals 1

    sget-object p0, Lcz4;->k:Landroid/content/SharedPreferences$Editor;

    if-eqz p0, :cond_0

    const-string v0, "392ksm94502"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :cond_0
    const-string p0, "editor"

    invoke-static {p0}, Lpe4;->F(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final setV(J)V
    .locals 0

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcz4;->k:Landroid/content/SharedPreferences$Editor;

    if-eqz p1, :cond_0

    const-string p2, "9s1vek93j"

    invoke-interface {p1, p2, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :cond_0
    const-string p0, "editor"

    invoke-static {p0}, Lpe4;->F(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final setVp(Z)V
    .locals 0

    sput-boolean p1, Lorg/swiftapps/swiftbackup/common/V;->vp:Z

    return-void
.end method
