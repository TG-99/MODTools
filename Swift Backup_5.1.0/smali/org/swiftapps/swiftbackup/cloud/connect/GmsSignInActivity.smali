.class public final Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;
.super Lil0;
.source "r8-map-id-1bff7581625143effd57ac0798e0b9b336d7bf32101928a795c6093adf9a91d0"


# static fields
.field public static final synthetic N:I


# instance fields
.field public final K:Ll90;

.field public final L:Lgv7;

.field public final M:Lgv7;


# direct methods
.method public constructor <init>()V
    .locals 6

    invoke-direct {p0}, Lil0;-><init>()V

    new-instance v0, Lms;

    const/16 v1, 0xa

    invoke-direct {v0, p0, v1}, Lms;-><init>(Lil0;I)V

    new-instance v1, Ll90;

    const-class v2, Lgz3;

    invoke-static {v2}, Lph6;->a(Ljava/lang/Class;)Ln81;

    move-result-object v2

    new-instance v3, Lns;

    const/16 v4, 0xc

    invoke-direct {v3, p0, v4}, Lns;-><init>(Lil0;I)V

    new-instance v4, Lz20;

    const/4 v5, 0x7

    invoke-direct {v4, p0, v5}, Lz20;-><init>(Lil0;I)V

    invoke-direct {v1, v2, v3, v0, v4}, Ll90;-><init>(Ln81;Lbt3;Lbt3;Lbt3;)V

    iput-object v1, p0, Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;->K:Ll90;

    new-instance v0, Lkn3;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lkn3;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lgv7;

    invoke-direct {v1, v0}, Lgv7;-><init>(Lbt3;)V

    iput-object v1, p0, Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;->L:Lgv7;

    new-instance v0, Lmo3;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lmo3;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lgv7;

    invoke-direct {v1, v0}, Lgv7;-><init>(Lbt3;)V

    iput-object v1, p0, Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;->M:Lgv7;

    return-void
.end method

.method public static final N(Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;)Lzv3;
    .locals 3

    sget-object p0, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->a()Lorg/swiftapps/swiftbackup/SwiftApp;

    move-result-object p0

    const-string v2, "default_web_client_id"

    invoke-static {v2}, Landroid/preference/SettingsHelper;->getStringIdentifier(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lbx3;

    invoke-direct {v0, p0}, Lbx3;-><init>(Ljava/lang/String;)V

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lzv3;

    invoke-static {p0}, Lel1;->v1(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lzv3;-><init>(Ljava/util/List;Z)V

    return-object v0
.end method

.method public static final O(Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;Lao;)V
    .locals 9

    instance-of v0, p1, Lu62;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p1, Lao;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    const-string v2, "com.google.android.libraries.identity.googleid.TYPE_GOOGLE_ID_TOKEN_CREDENTIAL"

    invoke-static {v0, v2}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    :try_start_0
    iget-object p1, p1, Lao;->b:Ljava/lang/Object;

    check-cast p1, Landroid/os/Bundle;

    invoke-static {p1}, Li6;->a(Landroid/os/Bundle;)Lp04;

    move-result-object p1

    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;->P()Lgz3;

    move-result-object v0

    iget-object p1, p1, Lp04;->c:Ljava/lang/String;

    if-eqz p1, :cond_2

    invoke-static {p1}, Lnq7;->j0(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    new-instance v2, Lqz3;

    const/4 v3, 0x0

    invoke-direct {v2, p1, v3}, Lqz3;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v0, Lgz3;->f:Lgv7;

    invoke-virtual {p1}, Lgv7;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ld45;

    new-instance v3, Lpx;

    const/16 v4, 0x9

    invoke-direct {v3, v0, v4}, Lpx;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/google/firebase/auth/FirebaseAuth;->getInstance()Lcom/google/firebase/auth/FirebaseAuth;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/google/firebase/auth/FirebaseAuth;->d(Ld80;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v2, Liq0;

    invoke-direct {v2, p1, v3}, Liq0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void

    :cond_2
    :goto_0
    iget-object p1, v0, Lgz3;->i:Lix6;

    sget-object v0, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v0

    const v2, 0x7f13007f

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lix6;->k(Ljava/lang/Object;)V
    :try_end_0
    .catch Lq04; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :goto_1
    move-object v5, p1

    goto :goto_2

    :catch_0
    move-exception v0

    move-object p1, v0

    goto :goto_1

    :goto_2
    sget-object v2, Lvr6;->INSTANCE:Lvr6;

    invoke-virtual {p0}, Lk28;->r()Ljava/lang/String;

    move-result-object v3

    const/16 v7, 0x8

    const/4 v8, 0x0

    const-string v4, "Failed to parse Google ID token"

    const/4 v6, 0x0

    invoke-static/range {v2 .. v8}, Lvr6;->e$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lvr6$a;ILjava/lang/Object;)V

    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;->P()Lgz3;

    move-result-object p0

    invoke-virtual {v5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Lgz3;->j(Ljava/lang/String;Z)V

    return-void

    :cond_3
    :goto_3
    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;->P()Lgz3;

    move-result-object p0

    const-string p1, "Unsupported Google credential"

    invoke-virtual {p0, p1, v1}, Lgz3;->j(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public final D()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final bridge synthetic F()Lqo0;
    .locals 0

    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;->P()Lgz3;

    move-result-object p0

    return-object p0
.end method

.method public final P()Lgz3;
    .locals 0

    iget-object p0, p0, Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;->K:Ll90;

    invoke-virtual {p0}, Ll90;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lgz3;

    return-object p0
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/16 v0, 0x7d4

    if-ne p1, v0, :cond_1

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setResult(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setResult(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_1
    :goto_0
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/u;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 8

    invoke-super {p0, p1}, Lil0;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;->P()Lgz3;

    move-result-object p1

    iget-object v0, p0, Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;->M:Lgv7;

    invoke-virtual {v0}, Lgv7;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iget-boolean v1, p1, Lgz3;->e:Z

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p1, Lgz3;->e:Z

    sget-object v1, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Ler8;->a:Ljava/util/WeakHashMap;

    invoke-static {}, Landroid/webkit/WebView;->getCurrentWebViewPackage()Landroid/content/pm/PackageInfo;

    move-result-object v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :try_start_0
    const-string v3, "android.webkit.WebViewUpdateService"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getCurrentWebViewPackageName"

    invoke-virtual {v3, v4, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v4, 0x0

    :try_start_1
    invoke-virtual {v1, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :goto_0
    if-eqz v2, :cond_5

    iget-object v1, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    iget-object v2, v1, Landroid/content/pm/ApplicationInfo;->name:Ljava/lang/String;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const-string v3, "Name="

    const-string v4, ", Package="

    invoke-static {v3, v2, v4, v1}, Ldj7;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lvr6;->INSTANCE:Lvr6;

    iget-object v3, p1, La55;->b:Ljava/lang/String;

    const-string v4, "WebView: "

    invoke-virtual {v4, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lvr6;->i$default(Lvr6;Ljava/lang/String;Ljava/lang/String;Lvr6$a;ILjava/lang/Object;)V

    sget-object v2, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    invoke-static {}, Lorg/swiftapps/swiftbackup/SwiftApp$Companion;->c()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/google/firebase/FirebaseApp;->getApps(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {}, Lcom/google/firebase/crashlytics/FirebaseCrashlytics;->getInstance()Lcom/google/firebase/crashlytics/FirebaseCrashlytics;

    move-result-object v2

    const-string v3, "WebView"

    invoke-virtual {v2, v3, v1}, Lcom/google/firebase/crashlytics/FirebaseCrashlytics;->setCustomKey(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_1
    const/16 v1, 0x3eb

    sget-object v2, Lbe8;->a:Lbe8;

    if-eq v0, v1, :cond_8

    const/16 v1, 0x7d4

    if-eq v0, v1, :cond_7

    const/16 v1, 0xbbd

    if-eq v0, v1, :cond_6

    goto :goto_2

    :cond_6
    iget-object p1, p1, Lgz3;->l:Lix6;

    invoke-virtual {p1, v2}, Lix6;->k(Ljava/lang/Object;)V

    goto :goto_2

    :cond_7
    iget-object p1, p1, Lgz3;->k:Lix6;

    invoke-virtual {p1, v2}, Lix6;->k(Ljava/lang/Object;)V

    goto :goto_2

    :cond_8
    iget-object p1, p1, Lgz3;->j:Lix6;

    invoke-virtual {p1, v2}, Lix6;->k(Ljava/lang/Object;)V

    :goto_2
    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;->P()Lgz3;

    move-result-object p1

    iget-object p1, p1, Lgz3;->j:Lix6;

    new-instance v0, Lzs;

    const/4 v1, 0x7

    invoke-direct {v0, p0, v1}, Lzs;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Ly20;

    const/4 v2, 0x3

    invoke-direct {v1, v2, v0}, Ly20;-><init>(ILmt3;)V

    invoke-virtual {p1, p0, v1}, Lix6;->e(Lfu4;Les5;)V

    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;->P()Lgz3;

    move-result-object p1

    iget-object p1, p1, Lgz3;->k:Lix6;

    new-instance v0, Llm;

    const/16 v1, 0xa

    invoke-direct {v0, p0, v1}, Llm;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Ly20;

    invoke-direct {v1, v2, v0}, Ly20;-><init>(ILmt3;)V

    invoke-virtual {p1, p0, v1}, Lix6;->e(Lfu4;Les5;)V

    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;->P()Lgz3;

    move-result-object p1

    iget-object p1, p1, Lgz3;->l:Lix6;

    new-instance v0, Lw20;

    const/16 v1, 0xe

    invoke-direct {v0, p0, v1}, Lw20;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Ly20;

    invoke-direct {v1, v2, v0}, Ly20;-><init>(ILmt3;)V

    invoke-virtual {p1, p0, v1}, Lix6;->e(Lfu4;Les5;)V

    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;->P()Lgz3;

    move-result-object p1

    iget-object p1, p1, Lgz3;->g:Lix6;

    new-instance v0, Lc7;

    const/16 v1, 0x12

    invoke-direct {v0, p0, v1}, Lc7;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Ly20;

    invoke-direct {v1, v2, v0}, Ly20;-><init>(ILmt3;)V

    invoke-virtual {p1, p0, v1}, Lix6;->e(Lfu4;Les5;)V

    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;->P()Lgz3;

    move-result-object p1

    iget-object p1, p1, Lgz3;->i:Lix6;

    new-instance v0, Ld7;

    const/16 v1, 0xd

    invoke-direct {v0, p0, v1}, Ld7;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Ly20;

    invoke-direct {v1, v2, v0}, Ly20;-><init>(ILmt3;)V

    invoke-virtual {p1, p0, v1}, Lix6;->e(Lfu4;Les5;)V

    invoke-virtual {p0}, Lorg/swiftapps/swiftbackup/cloud/connect/GmsSignInActivity;->P()Lgz3;

    move-result-object p1

    iget-object p1, p1, Lgz3;->h:Lix6;

    new-instance v0, Le7;

    const/16 v1, 0xf

    invoke-direct {v0, p0, v1}, Le7;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Ly20;

    invoke-direct {v1, v2, v0}, Ly20;-><init>(ILmt3;)V

    invoke-virtual {p1, p0, v1}, Lix6;->e(Lfu4;Les5;)V

    return-void
.end method
