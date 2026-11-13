.class public final Lc64;
.super Lqo0;
.source "r8-map-id-1bff7581625143effd57ac0798e0b9b336d7bf32101928a795c6093adf9a91d0"


# static fields
.field public static final l:Lix6;

.field public static final m:Lix6;


# instance fields
.field public final e:Lgv7;

.field public final f:Lz54;

.field public final g:La64;

.field public final h:Lgv7;

.field public i:Lts1;

.field public final j:Lgv7;

.field public final k:Lix6;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lix6;

    invoke-direct {v0}, Lix6;-><init>()V

    sput-object v0, Lc64;->l:Lix6;

    new-instance v0, Lix6;

    invoke-direct {v0}, Lix6;-><init>()V

    sput-object v0, Lc64;->m:Lix6;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Lqo0;-><init>()V

    new-instance v0, Ljx;

    const/16 v1, 0xb

    invoke-direct {v0, v1}, Ljx;-><init>(I)V

    new-instance v1, Lgv7;

    invoke-direct {v1, v0}, Lgv7;-><init>(Lbt3;)V

    iput-object v1, p0, Lc64;->e:Lgv7;

    new-instance v0, La64;

    invoke-direct {v0, p0}, La64;-><init>(Lc64;)V

    iput-object v0, p0, Lc64;->g:La64;

    new-instance v2, Lzj;

    const/16 v3, 0x9

    invoke-direct {v2, v3}, Lzj;-><init>(I)V

    new-instance v3, Lgv7;

    invoke-direct {v3, v2}, Lgv7;-><init>(Lbt3;)V

    iput-object v3, p0, Lc64;->h:Lgv7;

    new-instance v2, Lb7;

    const/16 v3, 0x13

    invoke-direct {v2, v3}, Lb7;-><init>(I)V

    new-instance v3, Lgv7;

    invoke-direct {v3, v2}, Lgv7;-><init>(Lbt3;)V

    iput-object v3, p0, Lc64;->j:Lgv7;

    new-instance v2, Lix6;

    invoke-direct {v2}, Lix6;-><init>()V

    iput-object v2, p0, Lc64;->k:Lix6;

    sget-object v2, Lorg/swiftapps/swiftbackup/common/V;->INSTANCE:Lorg/swiftapps/swiftbackup/common/V;

    invoke-virtual {v2}, Lorg/swiftapps/swiftbackup/common/V;->getA()Z

    move-result v2

    invoke-virtual {p0, v2}, Lc64;->j(Z)V

    new-instance v2, Lz54;

    invoke-direct {v2, p0}, Lz54;-><init>(Lc64;)V

    iput-object v2, p0, Lc64;->f:Lz54;

    invoke-virtual {v1}, Lgv7;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lzc2;

    invoke-virtual {v1, v2}, Lzc2;->c(Laj8;)V

    sget-object v1, Llz3;->d:Llz3;

    sget-object v2, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v2

    sget v3, Lmz3;->a:I

    invoke-virtual {v1, v2, v3}, Lmz3;->c(Landroid/content/Context;I)I

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lwq0;->b:Lex6;

    invoke-virtual {v1, v0}, Lzy4;->f(Les5;)V

    goto :goto_0

    :cond_0
    new-instance v0, Llf;

    const/16 v1, 0x17

    invoke-direct {v0, p0, v1}, Llf;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Lzn4;->c(Lbt3;)V

    :goto_0
    sget-object v0, Ltb1;->a:Ltb1;

    const-string v0, "setup_cloud_first_startup"

    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Lcz4;->f:Landroid/content/SharedPreferences;

    if-eqz v2, :cond_1

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    const-string v0, "prefs"

    invoke-static {v0}, Lpe4;->F(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-object v0, v1

    :goto_1
    const/4 v2, 0x1

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    move v0, v2

    :goto_3
    xor-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sget-object v2, Lc64;->l:Lix6;

    invoke-virtual {v2, v0}, Lix6;->k(Ljava/lang/Object;)V

    sget-object v0, Lzn4;->a:Lzn4;

    new-instance v0, Lmg1;

    const/4 v2, 0x2

    invoke-direct {v0, p0, v1, v2}, Lmg1;-><init>(Ljava/lang/Object;Ljv1;I)V

    invoke-static {v1, v0}, Lzn4;->b(Lqh4;Lqt3;)Lbl7;

    return-void
.end method


# virtual methods
.method public final b()V
    .locals 2

    sget-object v0, Lwq0;->a:Lwq0;

    sget-object v0, Lwq0;->b:Lex6;

    iget-object v1, p0, Lc64;->g:La64;

    invoke-virtual {v0, v1}, Lzy4;->j(Les5;)V

    sget-object v0, Lre3;->a:Lzc2;

    iget-object v0, p0, Lc64;->e:Lgv7;

    invoke-virtual {v0}, Lgv7;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lzc2;

    iget-object v1, p0, Lc64;->f:Lz54;

    invoke-static {v0, v1}, Lre3;->n(Lzc2;Laj8;)V

    iget-object v0, p0, Lc64;->h:Lgv7;

    invoke-virtual {v0}, Lgv7;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lzc2;

    iget-object v1, p0, Lc64;->i:Lts1;

    invoke-static {v0, v1}, Lre3;->n(Lzc2;Laj8;)V

    invoke-super {p0}, La55;->b()V

    return-void
.end method

.method public final declared-synchronized j(Z)V
    .locals 3

    monitor-enter p0

    :try_start_0
    sget-object v0, Lorg/swiftapps/swiftbackup/common/V;->INSTANCE:Lorg/swiftapps/swiftbackup/common/V;

    invoke-virtual {v0, p1}, Lorg/swiftapps/swiftbackup/common/V;->setA(Z)V

    invoke-static {}, Lo37;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    sget-object v0, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->a()Lorg/swiftapps/swiftbackup/SwiftApp;

    move-result-object v0

    iget-object v0, v0, Lorg/swiftapps/swiftbackup/SwiftApp;->c:Lgv7;

    invoke-virtual {v0}, Lgv7;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/swiftapps/swiftbackup/jobs/AlarmReceiver;

    invoke-virtual {v0}, Lorg/swiftapps/swiftbackup/jobs/AlarmReceiver;->c()V

    goto :goto_0

    :cond_0
    const-string v0, "KEY_SCHEDULE_ENABLED"

    sget-object v1, Lcz4;->k:Landroid/content/SharedPreferences$Editor;

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v0, 0x1

    invoke-static {v0}, Lrs9;->s(Z)V

    sget-object v0, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->a()Lorg/swiftapps/swiftbackup/SwiftApp;

    move-result-object v0

    iget-object v0, v0, Lorg/swiftapps/swiftbackup/SwiftApp;->c:Lgv7;

    invoke-virtual {v0}, Lgv7;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/swiftapps/swiftbackup/jobs/AlarmReceiver;

    invoke-virtual {v0}, Lorg/swiftapps/swiftbackup/jobs/AlarmReceiver;->a()V

    :goto_0
    invoke-static {p1}, Lrs9;->s(Z)V

    sget-object v0, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->a()Lorg/swiftapps/swiftbackup/SwiftApp;

    move-result-object v0

    iget-object v0, v0, Lorg/swiftapps/swiftbackup/SwiftApp;->a:Lex6;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lex6;->k(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_1
    :try_start_1
    const-string p1, "editor"

    invoke-static {p1}, Lpe4;->F(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1

    :goto_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
