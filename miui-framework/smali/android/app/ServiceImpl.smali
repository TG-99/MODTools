.class public Landroid/app/ServiceImpl;
.super Ljava/lang/Object;
.source "ServiceImpl.java"

# interfaces
.implements Landroid/app/ServiceStub;


# instance fields
.field private final mFieldInjectHelper:Leu/xiaomi/internal/inject/FieldInjectHelper;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Leu/xiaomi/internal/inject/FieldInjectHelper;->getInstance()Leu/xiaomi/internal/inject/FieldInjectHelper;

    move-result-object v0

    iput-object v0, p0, Landroid/app/ServiceImpl;->mFieldInjectHelper:Leu/xiaomi/internal/inject/FieldInjectHelper;

    return-void
.end method


# virtual methods
.method public attach(Landroid/app/Service;)V
    .registers 6

    iget-object v0, p0, Landroid/app/ServiceImpl;->mFieldInjectHelper:Leu/xiaomi/internal/inject/FieldInjectHelper;

    if-eqz v0, :cond_1c

    :try_start_4
    iget-object v0, p0, Landroid/app/ServiceImpl;->mFieldInjectHelper:Leu/xiaomi/internal/inject/FieldInjectHelper;

    invoke-virtual {p1}, Landroid/app/Service;->getApplication()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/app/Service;->getClassName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "service"

    invoke-virtual {v0, v1, v3, v2}, Leu/xiaomi/internal/inject/FieldInjectHelper;->inject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_17} :catch_18

    goto :goto_1c

    :catch_18
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1c
    :goto_1c
    return-void
.end method

.method public detachAndCleanUp(Landroid/app/Service;)V
    .registers 6

    iget-object v0, p0, Landroid/app/ServiceImpl;->mFieldInjectHelper:Leu/xiaomi/internal/inject/FieldInjectHelper;

    if-eqz v0, :cond_1c

    :try_start_4
    iget-object v0, p0, Landroid/app/ServiceImpl;->mFieldInjectHelper:Leu/xiaomi/internal/inject/FieldInjectHelper;

    invoke-virtual {p1}, Landroid/app/Service;->getApplication()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/app/Service;->getClassName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "service"

    invoke-virtual {v0, v1, v3, v2}, Leu/xiaomi/internal/inject/FieldInjectHelper;->clear(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_17} :catch_18

    goto :goto_1c

    :catch_18
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1c
    :goto_1c
    return-void
.end method
