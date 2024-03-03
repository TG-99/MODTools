.class public Leu/xiaomi/server/InjectProviderService;
.super Leu/xiaomi/internal/inject/IInjectProvider$Stub;
.source "InjectProviderService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leu/xiaomi/server/InjectProviderService$TriggerInfo;,
        Leu/xiaomi/server/InjectProviderService$FilterInfo;
    }
.end annotation


# static fields
.field private static final INJECT_FIELDS_KEY:Ljava/lang/String; = "eu.xiaomi.module.inject.FIELDS"

.field private static final INJECT_MODULE_PACKAGE:Ljava/lang/String; = "eu.xiaomi.module.inject"

.field private static final SERVICE_NAME:Ljava/lang/String; = "xeu.inject"

.field private static final TAG:Ljava/lang/String; = "InjectProviderService"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private volatile mLoaded:Z

.field private final mTriggers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Leu/xiaomi/server/InjectProviderService$TriggerInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$mloadModule(Leu/xiaomi/server/InjectProviderService;)V
    .registers 1

    invoke-direct {p0}, Leu/xiaomi/server/InjectProviderService;->loadModule()V

    return-void
.end method

.method static bridge synthetic -$$Nest$munloadModule(Leu/xiaomi/server/InjectProviderService;)V
    .registers 1

    invoke-direct {p0}, Leu/xiaomi/server/InjectProviderService;->unloadModule()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    invoke-direct {p0}, Leu/xiaomi/internal/inject/IInjectProvider$Stub;-><init>()V

    iput-object p1, p0, Leu/xiaomi/server/InjectProviderService;->mContext:Landroid/content/Context;

    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Leu/xiaomi/server/InjectProviderService;->mTriggers:Ljava/util/Map;

    invoke-direct {p0}, Leu/xiaomi/server/InjectProviderService;->loadModule()V

    new-instance v0, Leu/xiaomi/server/InjectProviderService$1;

    invoke-direct {v0, p0}, Leu/xiaomi/server/InjectProviderService$1;-><init>(Leu/xiaomi/server/InjectProviderService;)V

    sget-object v1, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v3, v1, v2}, Lcom/android/internal/content/PackageMonitor;->register(Landroid/content/Context;Landroid/os/Looper;Landroid/os/UserHandle;Z)V

    return-void
.end method

.method private loadModule()V
    .registers 7

    const-string v0, "eu.xiaomi.module.inject"

    const-string v1, "InjectProviderService"

    iget-boolean v2, p0, Leu/xiaomi/server/InjectProviderService;->mLoaded:Z

    if-eqz v2, :cond_9

    return-void

    :cond_9
    :try_start_9
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v2

    const-wide/16 v3, 0x80

    const/4 v5, 0x0

    invoke-interface {v2, v0, v3, v4, v5}, Landroid/content/pm/IPackageManager;->getPackageInfo(Ljava/lang/String;JI)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget-object v3, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-boolean v3, v3, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-nez v3, :cond_20

    const-string v0, "Module package is disabled"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_20
    iget-object v3, p0, Leu/xiaomi/server/InjectProviderService;->mContext:Landroid/content/Context;

    invoke-virtual {v3, v0, v5}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0
    :try_end_2a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_9 .. :try_end_2a} :catch_75

    :try_start_2a
    iget-object v2, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v3, "eu.xiaomi.module.inject.FIELDS"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v0
    :try_end_38
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_2a .. :try_end_38} :catch_6e
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2a .. :try_end_38} :catch_62
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_38} :catch_60

    :try_start_38
    const-string v2, "inject-fields"

    invoke-static {v0, v2}, Lcom/android/internal/util/XmlUtils;->beginDocument(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    invoke-interface {v0}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v2

    :goto_41
    invoke-static {v0, v2}, Lcom/android/internal/util/XmlUtils;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v3

    if-eqz v3, :cond_4b

    invoke-direct {p0, v0}, Leu/xiaomi/server/InjectProviderService;->parseTrigger(Landroid/content/res/XmlResourceParser;)V
    :try_end_4a
    .catchall {:try_start_38 .. :try_end_4a} :catchall_54

    goto :goto_41

    :cond_4b
    if-eqz v0, :cond_50

    :try_start_4d
    invoke-interface {v0}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_50
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_4d .. :try_end_50} :catch_6e
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_4d .. :try_end_50} :catch_62
    .catch Ljava/io/IOException; {:try_start_4d .. :try_end_50} :catch_60

    :cond_50
    const/4 v0, 0x1

    iput-boolean v0, p0, Leu/xiaomi/server/InjectProviderService;->mLoaded:Z

    return-void

    :catchall_54
    move-exception v2

    if-eqz v0, :cond_5f

    :try_start_57
    invoke-interface {v0}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_5b

    goto :goto_5f

    :catchall_5b
    move-exception v0

    :try_start_5c
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5f
    :goto_5f
    throw v2
    :try_end_60
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_5c .. :try_end_60} :catch_6e
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5c .. :try_end_60} :catch_62
    .catch Ljava/io/IOException; {:try_start_5c .. :try_end_60} :catch_60

    :catch_60
    move-exception v0

    goto :goto_63

    :catch_62
    move-exception v0

    :goto_63
    const-string v2, "Error parsing resource XML"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object v0, p0, Leu/xiaomi/server/InjectProviderService;->mTriggers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void

    :catch_6e
    move-exception v0

    const-string v2, "Could not find resource XML"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :catch_75
    const-string v0, "Could not find module package"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private parseFields(Landroid/content/res/XmlResourceParser;Ljava/util/List;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/res/XmlResourceParser;",
            "Ljava/util/List<",
            "Leu/xiaomi/internal/inject/FieldInfo;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "class"

    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "Unexpected element: "

    const-string v2, "InjectProviderService"

    if-nez v0, :cond_25

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_25
    const-string v0, "name"

    invoke-static {p1, v0}, Lcom/android/internal/util/XmlUtils;->readStringAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_87

    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v4

    :cond_35
    :goto_35
    invoke-static {p1, v4}, Lcom/android/internal/util/XmlUtils;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v5

    if-eqz v5, :cond_87

    const-string v5, "field"

    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5c

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_35

    :cond_5c
    invoke-static {p1, v0}, Lcom/android/internal/util/XmlUtils;->readStringAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "type"

    invoke-static {p1, v6}, Lcom/android/internal/util/XmlUtils;->readStringAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "value"

    invoke-static {p1, v7}, Lcom/android/internal/util/XmlUtils;->readStringAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_35

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_35

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_35

    new-instance v8, Leu/xiaomi/internal/inject/FieldInfo;

    invoke-direct {v8, v3, v5, v6, v7}, Leu/xiaomi/internal/inject/FieldInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_35

    :cond_87
    return-void
.end method

.method private parseFilter(Landroid/content/res/XmlResourceParser;Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/res/XmlResourceParser;",
            "Ljava/util/List<",
            "Leu/xiaomi/server/InjectProviderService$FilterInfo;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "filter"

    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected element: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "InjectProviderService"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_25
    const-string v0, "type"

    invoke-static {p1, v0}, Lcom/android/internal/util/XmlUtils;->readStringAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "pattern"

    invoke-static {p1, v1}, Lcom/android/internal/util/XmlUtils;->readStringAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v3

    :goto_3a
    invoke-static {p1, v3}, Lcom/android/internal/util/XmlUtils;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v4

    if-eqz v4, :cond_44

    invoke-direct {p0, p1, v2}, Leu/xiaomi/server/InjectProviderService;->parseFields(Landroid/content/res/XmlResourceParser;Ljava/util/List;)V

    goto :goto_3a

    :cond_44
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5b

    new-instance p1, Leu/xiaomi/server/InjectProviderService$FilterInfo;

    const/4 v3, 0x0

    new-array v3, v3, [Leu/xiaomi/internal/inject/FieldInfo;

    invoke-interface {v2, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Leu/xiaomi/internal/inject/FieldInfo;

    invoke-direct {p1, v0, v1, v2}, Leu/xiaomi/server/InjectProviderService$FilterInfo;-><init>(Ljava/lang/String;Ljava/lang/String;[Leu/xiaomi/internal/inject/FieldInfo;)V

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5b
    return-void
.end method

.method private parseTrigger(Landroid/content/res/XmlResourceParser;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "trigger"

    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected element: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "InjectProviderService"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_25
    const-string v0, "name"

    invoke-static {p1, v0}, Lcom/android/internal/util/XmlUtils;->readStringAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5d

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v2

    :goto_3a
    invoke-static {p1, v2}, Lcom/android/internal/util/XmlUtils;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v3

    if-eqz v3, :cond_44

    invoke-direct {p0, p1, v1}, Leu/xiaomi/server/InjectProviderService;->parseFilter(Landroid/content/res/XmlResourceParser;Ljava/util/List;)V

    goto :goto_3a

    :cond_44
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5d

    iget-object p1, p0, Leu/xiaomi/server/InjectProviderService;->mTriggers:Ljava/util/Map;

    new-instance v2, Leu/xiaomi/server/InjectProviderService$TriggerInfo;

    const/4 v3, 0x0

    new-array v3, v3, [Leu/xiaomi/server/InjectProviderService$FilterInfo;

    invoke-interface {v1, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Leu/xiaomi/server/InjectProviderService$FilterInfo;

    invoke-direct {v2, v0, v1}, Leu/xiaomi/server/InjectProviderService$TriggerInfo;-><init>(Ljava/lang/String;[Leu/xiaomi/server/InjectProviderService$FilterInfo;)V

    invoke-interface {p1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5d
    return-void
.end method

.method public static startService(Landroid/content/Context;)V
    .registers 2

    new-instance v0, Leu/xiaomi/server/InjectProviderService;

    invoke-direct {v0, p0}, Leu/xiaomi/server/InjectProviderService;-><init>(Landroid/content/Context;)V

    const-string p0, "xeu.inject"

    invoke-static {p0, v0}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    return-void
.end method

.method private unloadModule()V
    .registers 2

    iget-boolean v0, p0, Leu/xiaomi/server/InjectProviderService;->mLoaded:Z

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    iput-boolean v0, p0, Leu/xiaomi/server/InjectProviderService;->mLoaded:Z

    iget-object v0, p0, Leu/xiaomi/server/InjectProviderService;->mTriggers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_c
    return-void
.end method


# virtual methods
.method public getFields(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Leu/xiaomi/internal/inject/FieldInfo;
    .registers 5

    iget-boolean v0, p0, Leu/xiaomi/server/InjectProviderService;->mLoaded:Z

    if-eqz v0, :cond_19

    iget-object v0, p0, Leu/xiaomi/server/InjectProviderService;->mTriggers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Leu/xiaomi/server/InjectProviderService$TriggerInfo;

    if-eqz p1, :cond_19

    invoke-virtual {p1, p2, p3}, Leu/xiaomi/server/InjectProviderService$TriggerInfo;->getFilter(Ljava/lang/String;Ljava/lang/String;)Leu/xiaomi/server/InjectProviderService$FilterInfo;

    move-result-object p1

    if-eqz p1, :cond_19

    invoke-virtual {p1}, Leu/xiaomi/server/InjectProviderService$FilterInfo;->getFields()[Leu/xiaomi/internal/inject/FieldInfo;

    move-result-object p1

    return-object p1

    :cond_19
    const/4 p1, 0x0

    return-object p1
.end method
