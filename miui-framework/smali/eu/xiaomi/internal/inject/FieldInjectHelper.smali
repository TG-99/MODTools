.class public Leu/xiaomi/internal/inject/FieldInjectHelper;
.super Ljava/lang/Object;
.source "FieldInjectHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leu/xiaomi/internal/inject/FieldInjectHelper$SingletonHolder;,
        Leu/xiaomi/internal/inject/FieldInjectHelper$ValueHolder;
    }
.end annotation


# static fields
.field private static final SERVICE_NAME:Ljava/lang/String; = "xeu.inject"

.field private static final TAG:Ljava/lang/String; = "FieldInjectHelper"


# instance fields
.field private final mCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/reflect/Field;",
            "Leu/xiaomi/internal/inject/FieldInjectHelper$ValueHolder;",
            ">;"
        }
    .end annotation
.end field

.field private mProvider:Leu/xiaomi/internal/inject/IInjectProvider;


# direct methods
.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Leu/xiaomi/internal/inject/FieldInjectHelper;->mCache:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Leu/xiaomi/internal/inject/FieldInjectHelper-IA;)V
    .registers 2

    invoke-direct {p0}, Leu/xiaomi/internal/inject/FieldInjectHelper;-><init>()V

    return-void
.end method

.method public static getInstance()Leu/xiaomi/internal/inject/FieldInjectHelper;
    .registers 1

    invoke-static {}, Leu/xiaomi/internal/inject/FieldInjectHelper$SingletonHolder;->-$$Nest$sfgetINSTANCE()Leu/xiaomi/internal/inject/FieldInjectHelper;

    move-result-object v0

    return-object v0
.end method

.method private getProvider()Leu/xiaomi/internal/inject/IInjectProvider;
    .registers 2

    iget-object v0, p0, Leu/xiaomi/internal/inject/FieldInjectHelper;->mProvider:Leu/xiaomi/internal/inject/IInjectProvider;

    if-nez v0, :cond_10

    const-string v0, "xeu.inject"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Leu/xiaomi/internal/inject/IInjectProvider$Stub;->asInterface(Landroid/os/IBinder;)Leu/xiaomi/internal/inject/IInjectProvider;

    move-result-object v0

    iput-object v0, p0, Leu/xiaomi/internal/inject/FieldInjectHelper;->mProvider:Leu/xiaomi/internal/inject/IInjectProvider;

    :cond_10
    iget-object v0, p0, Leu/xiaomi/internal/inject/FieldInjectHelper;->mProvider:Leu/xiaomi/internal/inject/IInjectProvider;

    return-object v0
.end method


# virtual methods
.method public declared-synchronized clear(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    monitor-enter p0

    :try_start_1
    invoke-direct {p0}, Leu/xiaomi/internal/inject/FieldInjectHelper;->getProvider()Leu/xiaomi/internal/inject/IInjectProvider;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Leu/xiaomi/internal/inject/IInjectProvider;->getFields(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Leu/xiaomi/internal/inject/FieldInfo;

    move-result-object p1
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_9} :catch_81
    .catchall {:try_start_1 .. :try_end_9} :catchall_7f

    if-eqz p1, :cond_7d

    :try_start_b
    array-length p2, p1

    const/4 p3, 0x0

    move v0, p3

    :goto_e
    if-ge v0, p2, :cond_7d

    aget-object v1, p1, v0

    invoke-virtual {v1}, Leu/xiaomi/internal/inject/FieldInfo;->getField()Ljava/lang/reflect/Field;

    move-result-object v1

    if-eqz v1, :cond_7a

    iget-object v2, p0, Leu/xiaomi/internal/inject/FieldInjectHelper;->mCache:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Leu/xiaomi/internal/inject/FieldInjectHelper$ValueHolder;

    if-eqz v2, :cond_7a

    invoke-virtual {v2}, Leu/xiaomi/internal/inject/FieldInjectHelper$ValueHolder;->decrementCounter()I

    move-result v3
    :try_end_26
    .catchall {:try_start_b .. :try_end_26} :catchall_7f

    if-gtz v3, :cond_7a

    :try_start_28
    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v3

    monitor-enter v3
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_2d} :catch_43
    .catchall {:try_start_28 .. :try_end_2d} :catchall_7f

    const/4 v4, 0x1

    :try_start_2e
    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v2}, Leu/xiaomi/internal/inject/FieldInjectHelper$ValueHolder;->getValue()Ljava/lang/Object;

    move-result-object v2

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_39
    .catchall {:try_start_2e .. :try_end_39} :catchall_3b

    :try_start_39
    monitor-exit v3

    goto :goto_73

    :catchall_3b
    move-exception v2

    move v4, p3

    :goto_3d
    monitor-exit v3
    :try_end_3e
    .catchall {:try_start_39 .. :try_end_3e} :catchall_41

    :try_start_3e
    throw v2
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_3f} :catch_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_7f

    :catch_3f
    move-exception v2

    goto :goto_45

    :catchall_41
    move-exception v2

    goto :goto_3d

    :catch_43
    move-exception v2

    move v4, p3

    :goto_45
    :try_start_45
    const-string v3, "FieldInjectHelper"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Error restoring field "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " in "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_73
    if-eqz v4, :cond_7a

    iget-object v2, p0, Leu/xiaomi/internal/inject/FieldInjectHelper;->mCache:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7a
    .catchall {:try_start_45 .. :try_end_7a} :catchall_7f

    :cond_7a
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_7d
    monitor-exit p0

    return-void

    :catchall_7f
    move-exception p1

    goto :goto_8b

    :catch_81
    move-exception p1

    :try_start_82
    const-string p2, "FieldInjectHelper"

    const-string p3, "Failed to get fields for injection."

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_89
    .catchall {:try_start_82 .. :try_end_89} :catchall_7f

    monitor-exit p0

    return-void

    :goto_8b
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized inject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    monitor-enter p0

    :try_start_1
    invoke-direct {p0}, Leu/xiaomi/internal/inject/FieldInjectHelper;->getProvider()Leu/xiaomi/internal/inject/IInjectProvider;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Leu/xiaomi/internal/inject/IInjectProvider;->getFields(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Leu/xiaomi/internal/inject/FieldInfo;

    move-result-object p1
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_9} :catch_99
    .catchall {:try_start_1 .. :try_end_9} :catchall_97

    if-eqz p1, :cond_95

    :try_start_b
    array-length p2, p1

    const/4 p3, 0x0

    move v0, p3

    :goto_e
    if-ge v0, p2, :cond_95

    aget-object v1, p1, v0

    invoke-virtual {v1}, Leu/xiaomi/internal/inject/FieldInfo;->getField()Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v1}, Leu/xiaomi/internal/inject/FieldInfo;->getValue()Ljava/lang/Object;

    move-result-object v1
    :try_end_1a
    .catchall {:try_start_b .. :try_end_1a} :catchall_97

    if-eqz v2, :cond_91

    if-eqz v1, :cond_91

    const/4 v3, 0x0

    :try_start_1f
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v4

    monitor-enter v4
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_24} :catch_47
    .catchall {:try_start_1f .. :try_end_24} :catchall_97

    const/4 v5, 0x1

    :try_start_25
    invoke-virtual {v2, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_2c
    .catchall {:try_start_25 .. :try_end_2c} :catchall_3f

    :try_start_2c
    invoke-static {v1, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_36

    invoke-virtual {v2, v3, v1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_35
    .catchall {:try_start_2c .. :try_end_35} :catchall_3b

    goto :goto_37

    :cond_36
    move v5, p3

    :goto_37
    :try_start_37
    monitor-exit v4
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_39

    goto :goto_78

    :catchall_39
    move-exception v1

    goto :goto_3d

    :catchall_3b
    move-exception v1

    move v5, p3

    :goto_3d
    move-object v3, v6

    goto :goto_41

    :catchall_3f
    move-exception v1

    move v5, p3

    :goto_41
    :try_start_41
    monitor-exit v4
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_45

    :try_start_42
    throw v1
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_43} :catch_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_97

    :catch_43
    move-exception v1

    goto :goto_49

    :catchall_45
    move-exception v1

    goto :goto_41

    :catch_47
    move-exception v1

    move v5, p3

    :goto_49
    :try_start_49
    const-string v4, "FieldInjectHelper"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Error injecting field "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " in "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v6, v3

    :goto_78
    if-eqz v5, :cond_91

    iget-object v1, p0, Leu/xiaomi/internal/inject/FieldInjectHelper;->mCache:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Leu/xiaomi/internal/inject/FieldInjectHelper$ValueHolder;

    if-nez v1, :cond_8e

    new-instance v1, Leu/xiaomi/internal/inject/FieldInjectHelper$ValueHolder;

    invoke-direct {v1, v6}, Leu/xiaomi/internal/inject/FieldInjectHelper$ValueHolder;-><init>(Ljava/lang/Object;)V

    iget-object v3, p0, Leu/xiaomi/internal/inject/FieldInjectHelper;->mCache:Ljava/util/Map;

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8e
    invoke-virtual {v1}, Leu/xiaomi/internal/inject/FieldInjectHelper$ValueHolder;->incrementCounter()I
    :try_end_91
    .catchall {:try_start_49 .. :try_end_91} :catchall_97

    :cond_91
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_e

    :cond_95
    monitor-exit p0

    return-void

    :catchall_97
    move-exception p1

    goto :goto_a3

    :catch_99
    move-exception p1

    :try_start_9a
    const-string p2, "FieldInjectHelper"

    const-string p3, "Failed to get fields for injection."

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_a1
    .catchall {:try_start_9a .. :try_end_a1} :catchall_97

    monitor-exit p0

    return-void

    :goto_a3
    monitor-exit p0

    throw p1
.end method
