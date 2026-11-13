.class public final Lorg/swiftapps/swiftbackup/SwiftApp;
.super Lbin/mt/signature/ApkSignatureKillerEx;
.source "r8-map-id-1bff7581625143effd57ac0798e0b9b336d7bf32101928a795c6093adf9a91d0"

# interfaces
.implements La45;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/swiftapps/swiftbackup/SwiftApp$Companion;
    }
.end annotation


# static fields
.field public static final d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

.field public static e:Lorg/swiftapps/swiftbackup/SwiftApp;

.field public static final f:Lgv7;


# instance fields
.field public final a:Lex6;

.field public final b:Lgv7;

.field public final c:Lgv7;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    new-instance v0, Ljx;

    const/16 v1, 0x17

    invoke-direct {v0, v1}, Ljx;-><init>(I)V

    new-instance v1, Lgv7;

    invoke-direct {v1, v0}, Lgv7;-><init>(Lbt3;)V

    sput-object v1, Lorg/swiftapps/swiftbackup/SwiftApp;->f:Lgv7;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    new-instance v0, Lex6;

    invoke-direct {v0}, Lzy4;-><init>()V

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lex6;->k(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/swiftapps/swiftbackup/SwiftApp;->a:Lex6;

    new-instance v0, Lzk;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lzk;-><init>(I)V

    new-instance v1, Lgv7;

    invoke-direct {v1, v0}, Lgv7;-><init>(Lbt3;)V

    iput-object v1, p0, Lorg/swiftapps/swiftbackup/SwiftApp;->b:Lgv7;

    new-instance v0, Lfl;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Lfl;-><init>(I)V

    new-instance v1, Lgv7;

    invoke-direct {v1, v0}, Lgv7;-><init>(Lbt3;)V

    iput-object v1, p0, Lorg/swiftapps/swiftbackup/SwiftApp;->c:Lgv7;

    return-void
.end method

.method public static final a(Lorg/swiftapps/swiftbackup/SwiftApp;)V
    .locals 8

    const-class v0, Landroid/app/ActivityManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {v0, v1, v2, v2}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_6

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lx5;->d(Ljava/lang/Object;)Landroid/app/ApplicationExitInfo;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/ApplicationExitInfo;->getProcessName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_2

    :cond_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    move-object v0, v1

    goto :goto_1

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    invoke-static {v0}, Lx5;->d(Ljava/lang/Object;)Landroid/app/ApplicationExitInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v2

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lx5;->d(Ljava/lang/Object;)Landroid/app/ApplicationExitInfo;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v5

    cmp-long v7, v2, v5

    if-gez v7, :cond_5

    move-object v0, v4

    move-wide v2, v5

    :cond_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_4

    :goto_1
    invoke-static {v0}, Lx5;->d(Ljava/lang/Object;)Landroid/app/ApplicationExitInfo;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :goto_2
    sget-object v2, Lvr6;->INSTANCE:Lvr6;

    invoke-static {p0}, Lyc9;->g0(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "slogLastExitInfo: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x4

    const/4 v7, 0x0

    const-string v3, "SwiftApp"

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    :cond_6
    move-object p0, v1

    :goto_3
    if-eqz p0, :cond_c

    sget-object v0, Le10;->a:Ljava/util/Set;

    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v0

    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Le10;->a:Ljava/util/Set;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    const/16 v4, 0xd

    if-ne v0, v4, :cond_7

    if-eqz v2, :cond_7

    const-string v0, "MemoryLimiter:AnonSwap"

    const/4 v4, 0x1

    invoke-static {v2, v0, v4}, Lnq7;->Z(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-ne v0, v4, :cond_7

    const-string v0, "MemoryLimiter:AnonSwap detected; previous backup/restore may have been killed by Android\'s per-app memory limiter."

    goto :goto_4

    :cond_7
    move-object v0, v1

    :goto_4
    :try_start_1
    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getProcessStateSummary()[B

    move-result-object v2

    if-eqz v2, :cond_8

    new-instance v4, Ljava/lang/String;

    sget-object v5, Lf51;->a:Ljava/nio/charset/Charset;

    invoke-direct {v4, v2, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_5

    :catch_0
    :cond_8
    move-object v4, v1

    :goto_5
    if-eqz v0, :cond_9

    const-string v2, "\n"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_9
    move-object v0, v1

    :goto_6
    if-nez v0, :cond_a

    const-string v0, ""

    :cond_a
    sget-object v2, Lvr6;->INSTANCE:Lvr6;

    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Last exit details, "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ", description="

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", stateSummary="

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6, v4, v0}, Ldj7;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lvr6$a;->YELLOW:Lvr6$a;

    if-nez v3, :cond_b

    move-object v1, v0

    :cond_b
    const-string v0, "SwiftApp"

    invoke-virtual {v2, v0, p0, v1}, Lvr6;->i(Ljava/lang/String;Ljava/lang/String;Lvr6$a;)V

    :cond_c
    return-void
.end method

.method public static final b()Lorg/swiftapps/swiftbackup/SwiftApp;
    .locals 1

    sget-object v0, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-virtual {v0}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->b()Lorg/swiftapps/swiftbackup/SwiftApp;

    move-result-object v0

    return-object v0
.end method

.method public static final b(Lorg/swiftapps/swiftbackup/SwiftApp;)V
    .locals 9

    const-class v0, Landroid/app/ActivityManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    :try_start_0
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getHistoricalProcessStartReasons(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lf6;->c(Ljava/lang/Object;)Landroid/app/ApplicationStartInfo;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/ApplicationStartInfo;->getProcessName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_1

    :cond_1
    move-object v3, v2

    :goto_0
    invoke-static {v3}, Lf6;->c(Ljava/lang/Object;)Landroid/app/ApplicationStartInfo;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    sget-object v3, Lvr6;->INSTANCE:Lvr6;

    invoke-static {p0}, Lyc9;->g0(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "slogStartupInfo: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x4

    const/4 v8, 0x0

    const-string v4, "SwiftApp"

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    :cond_2
    move-object p0, v2

    :goto_2
    if-eqz p0, :cond_8

    sget-object v0, Lvr6;->INSTANCE:Lvr6;

    invoke-virtual {p0}, Landroid/app/ApplicationStartInfo;->getReason()I

    move-result v3

    const-string v4, "UNKNOWN"

    packed-switch v3, :pswitch_data_0

    move-object v3, v4

    goto :goto_3

    :pswitch_0
    const-string v3, "START ACTIVITY"

    goto :goto_3

    :pswitch_1
    const-string v3, "SERVICE"

    goto :goto_3

    :pswitch_2
    const-string v3, "PUSH"

    goto :goto_3

    :pswitch_3
    const-string v3, "OTHER"

    goto :goto_3

    :pswitch_4
    const-string v3, "LAUNCHER RECENTS"

    goto :goto_3

    :pswitch_5
    const-string v3, "LAUNCHER"

    goto :goto_3

    :pswitch_6
    const-string v3, "JOB"

    goto :goto_3

    :pswitch_7
    const-string v3, "CONTENT PROVIDER"

    goto :goto_3

    :pswitch_8
    const-string v3, "BROADCAST"

    goto :goto_3

    :pswitch_9
    const-string v3, "BOOT COMPLETE"

    goto :goto_3

    :pswitch_a
    const-string v3, "BACKUP"

    goto :goto_3

    :pswitch_b
    const-string v3, "ALARM"

    :goto_3
    invoke-virtual {p0}, Landroid/app/ApplicationStartInfo;->getStartType()I

    move-result v5

    if-eqz v5, :cond_6

    if-eq v5, v1, :cond_5

    const/4 v1, 0x2

    if-eq v5, v1, :cond_4

    const/4 v1, 0x3

    if-eq v5, v1, :cond_3

    goto :goto_4

    :cond_3
    const-string v4, "HOT"

    goto :goto_4

    :cond_4
    const-string v4, "WARM"

    goto :goto_4

    :cond_5
    const-string v4, "COLD"

    goto :goto_4

    :cond_6
    const-string v4, "UNSET"

    :goto_4
    invoke-virtual {p0}, Landroid/app/ApplicationStartInfo;->wasForceStopped()Z

    move-result v1

    const-string v5, ", startType="

    const-string v6, ", wasForceStopped="

    const-string v7, "ApplicationStartInfo: startReason="

    invoke-static {v7, v3, v5, v4, v6}, Lu48;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lvr6$a;->YELLOW:Lvr6$a;

    invoke-virtual {p0}, Landroid/app/ApplicationStartInfo;->wasForceStopped()Z

    move-result p0

    if-eqz p0, :cond_7

    move-object v2, v3

    :cond_7
    const-string p0, "SwiftApp"

    invoke-virtual {v0, p0, v1, v2}, Lvr6;->i(Ljava/lang/String;Ljava/lang/String;Lvr6$a;)V

    :cond_8
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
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


# virtual methods
.method public final c(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Exiting: reason=("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SwiftApp"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lorg/swiftapps/swiftbackup/common/Const;->x(Landroid/content/Context;)V

    const/4 p0, 0x1

    invoke-static {p1, p0}, Lorg/swiftapps/swiftbackup/common/Const;->g(Ljava/lang/String;Z)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final native getGoogleAuthAndroidClientId()Ljava/lang/String;
.end method

.method public final native getGoogleAuthWebClientId()Ljava/lang/String;
.end method

.method public final native isLocalNetworkTcpBlockedByPermission(Ljava/lang/String;II)Z
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-super {p0, p1}, Landroid/app/Application;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-static {}, Lb67;->e()Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Config changed. Locales: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LocaleManager"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Lj05;->c(Landroid/os/LocaleList;)V

    return-void
.end method

.method public final onCreate()V
    .locals 15

    invoke-static {p0}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;)Lcom/google/firebase/FirebaseApp;

    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    const-string v0, "SwiftApp"

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sput-object p0, Lorg/swiftapps/swiftbackup/SwiftApp;->e:Lorg/swiftapps/swiftbackup/SwiftApp;

    sget v0, Lb67;->a:I

    invoke-static {}, Lorg/swiftapps/swiftbackup/common/NotificationHelper;->d()Landroid/app/NotificationManager;

    move-result-object v0

    invoke-static {}, Lorg/swiftapps/swiftbackup/common/NotificationHelper;->f()Ljava/util/Locale;

    move-result-object v1

    new-instance v2, Landroid/app/NotificationChannel;

    const-string v3, "backup_restore_channel"

    const v4, 0x7f130093

    invoke-static {v4, v1}, Lorg/swiftapps/swiftbackup/common/NotificationHelper;->a(ILjava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    invoke-direct {v2, v3, v4, v5}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    invoke-virtual {v0, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    new-instance v2, Landroid/app/NotificationChannel;

    const-string v4, "normal_channel"

    const v6, 0x7f1303d5

    invoke-static {v6, v1}, Lorg/swiftapps/swiftbackup/common/NotificationHelper;->a(ILjava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v4, v6, v5}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v2, v3}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    invoke-virtual {v0, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    new-instance v2, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v2}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v4, 0x4

    invoke-virtual {v2, v4}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    const/4 v4, 0x5

    invoke-virtual {v2, v4}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v2

    new-instance v4, Landroid/app/NotificationChannel;

    const-string v6, "task_completion_channel_success"

    const v7, 0x7f130569

    invoke-static {v7, v1}, Lorg/swiftapps/swiftbackup/common/NotificationHelper;->a(ILjava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x3

    invoke-direct {v4, v6, v7, v8}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-static {}, Lorg/swiftapps/swiftbackup/common/NotificationHelper;->e()Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v4, v6, v2}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    invoke-virtual {v4, v3}, Landroid/app/NotificationChannel;->setBypassDnd(Z)V

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    invoke-virtual {v4, v3}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    invoke-virtual {v0, v4}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    new-instance v4, Landroid/app/NotificationChannel;

    const-string v7, "task_completion_channel_error"

    const v9, 0x7f130568

    invoke-static {v9, v1}, Lorg/swiftapps/swiftbackup/common/NotificationHelper;->a(ILjava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v4, v7, v9, v8}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-static {}, Lorg/swiftapps/swiftbackup/common/NotificationHelper;->b()Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v4, v7, v2}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    invoke-virtual {v4, v3}, Landroid/app/NotificationChannel;->setBypassDnd(Z)V

    invoke-virtual {v4, v6}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    invoke-virtual {v4, v3}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    invoke-virtual {v0, v4}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    new-instance v4, Landroid/app/NotificationChannel;

    const-string v7, "task_completion_channel_silent"

    const v9, 0x7f130567

    invoke-static {v9, v1}, Lorg/swiftapps/swiftbackup/common/NotificationHelper;->a(ILjava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v7, v1, v5}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v4, v6}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    invoke-virtual {v4, v3}, Landroid/app/NotificationChannel;->setBypassDnd(Z)V

    invoke-virtual {v4, v3}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    invoke-virtual {v0, v4}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    new-instance v1, Landroid/app/NotificationChannel;

    const-string v4, "crash_error_channel"

    const-string v7, "Crash notification"

    invoke-direct {v1, v4, v7, v8}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-static {}, Lorg/swiftapps/swiftbackup/common/NotificationHelper;->b()Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v1, v4, v2}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    invoke-virtual {v1, v3}, Landroid/app/NotificationChannel;->setBypassDnd(Z)V

    invoke-virtual {v1, v6}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    invoke-virtual {v1, v3}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    invoke-static {}, Lorg/swiftapps/swiftbackup/common/NotificationHelper;->d()Landroid/app/NotificationManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/NotificationManager;->cancelAll()V

    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    new-instance v1, Lxs7;

    invoke-direct {v1, p0, v0}, Lxs7;-><init>(Lorg/swiftapps/swiftbackup/SwiftApp;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    sget-boolean v0, Lcz4;->e:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_preferences"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sput-object v0, Lcz4;->f:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sput-object v0, Lcz4;->k:Landroid/content/SharedPreferences$Editor;

    sput-boolean v6, Lcz4;->e:Z

    :goto_0
    invoke-static {}, Lbs4;->b()V

    sget-object v1, Lmp6;->a:Lmp6;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lmp6;->d:Lex0;

    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->setDefaultBuilder(Lmd7;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit v1

    invoke-static {p0}, Lj05;->d(Lorg/swiftapps/swiftbackup/SwiftApp;)V

    const-string v0, "native-lib"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    sget-object v0, Ld45;->b:Ld45;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Ld45;->a:Ljava/util/LinkedHashSet;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-boolean v0, Lgg3;->i:Z

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    sput-boolean v6, Lgg3;->i:Z

    sget-object v0, Lgg3;->j:Lzc2;

    sget-object v1, Lgg3;->k:Lcg3;

    invoke-virtual {v0, v1}, Lzc2;->c(Laj8;)V

    :goto_1
    new-instance v0, Ljz4;

    invoke-direct {v0}, Landroid/content/BroadcastReceiver;-><init>()V

    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const/16 v2, 0x3e7

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->setPriority(I)V

    const-string v2, "package"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    const-string v2, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lorg/swiftapps/swiftbackup/common/Const;->C(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    sget-object v2, Lkc2;->a:Lkc2;

    monitor-enter v2

    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lkc2;->d()Ljava/util/List;

    move-result-object v3

    invoke-static {v0, v1, v3}, Lkc2;->a(JLjava/util/List;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-static {v4, v0, v1}, Lkc2;->e(Ljava/util/ArrayList;J)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lkc2;->g(Ljava/util/List;)V

    sget-object v7, Lvr6;->INSTANCE:Lvr6;

    const-string v8, "DataSyncFgsRuntimeLedger"

    const-string v9, "Closed stale dataSync FGS sessions from previous process"

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lvr6;->w$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_3

    :catch_0
    move-exception v0

    move-object v10, v0

    :try_start_2
    sget-object v7, Lvr6;->INSTANCE:Lvr6;

    const-string v8, "DataSyncFgsRuntimeLedger"

    const-string v9, "Failed to reconcile dataSync FGS ledger on app launch"

    const/16 v12, 0x8

    const/4 v13, 0x0

    const/4 v11, 0x0

    invoke-static/range {v7 .. v13}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lvr6$a;ILjava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_2
    :goto_2
    monitor-exit v2

    sget-object v0, Lzn4;->a:Lzn4;

    new-instance v0, Lys7;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lys7;-><init>(Lorg/swiftapps/swiftbackup/SwiftApp;Ljv1;)V

    invoke-static {v1, v0}, Lzn4;->b(Lqh4;Lqt3;)Lbl7;

    sget-object p0, Lnq5;->i:Ljq5;

    new-instance p0, Liq5;

    invoke-direct {p0, v5, v1}, Lws7;-><init>(ILjv1;)V

    invoke-static {v1, p0}, Lzn4;->b(Lqh4;Lqt3;)Lbl7;

    sget-boolean p0, Lq63;->d:Z

    sget-object p0, Lvr6;->INSTANCE:Lvr6;

    new-instance p0, Ln63;

    invoke-direct {p0, v6}, Ln63;-><init>(I)V

    sput-object p0, Lcy0;->b:Lrt3;

    sget-object v9, Lh70;->a:Lh70;

    new-instance v7, Lg70;

    const-class v10, Lh70;

    const-string v11, "trashDirFor"

    const-string v12, "trashDirFor(Lorg/swiftapps/filesystem/File;)Lorg/swiftapps/filesystem/File;"

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v8, 0x1

    invoke-direct/range {v7 .. v14}, Lg70;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    sput-object v7, Lm70;->b:Lg70;

    const-string p0, "SwiftApp"

    const-string v0, "init() complete"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Lzs7;

    invoke-direct {p0, v5, v1}, Lws7;-><init>(ILjv1;)V

    invoke-static {v1, p0}, Lzn4;->b(Lqh4;Lqt3;)Lbl7;

    new-instance p0, Landroid/os/StrictMode$VmPolicy$Builder;

    invoke-direct {p0}, Landroid/os/StrictMode$VmPolicy$Builder;-><init>()V

    invoke-virtual {p0}, Landroid/os/StrictMode$VmPolicy$Builder;->build()Landroid/os/StrictMode$VmPolicy;

    move-result-object p0

    invoke-static {p0}, Landroid/os/StrictMode;->setVmPolicy(Landroid/os/StrictMode$VmPolicy;)V

    return-void

    :goto_3
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0

    :catchall_1
    move-exception v0

    move-object p0, v0

    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0
.end method
