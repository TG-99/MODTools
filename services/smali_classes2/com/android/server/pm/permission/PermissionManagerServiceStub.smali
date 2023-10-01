.class public Lcom/android/server/pm/permission/PermissionManagerServiceStub;
.super Ljava/lang/Object;
.source "PermissionManagerServiceStub.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get()Lcom/android/server/pm/permission/PermissionManagerServiceStub;
    .registers 1

    const-class v0, Lcom/android/server/pm/permission/PermissionManagerServiceStub;

    invoke-static {v0}, Lcom/miui/base/MiuiStubUtil;->getImpl(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/permission/PermissionManagerServiceStub;

    return-object v0
.end method


# virtual methods
.method public isAllowedAccessDeviceIdentifiers(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x1

    return v0
.end method

.method public isNeedUpdatePermissions(Landroid/content/pm/PackageManagerInternal;Ljava/lang/String;[I[I)Z
    .registers 6

    const/4 v0, 0x1

    return v0
.end method

.method public isTrustedSystemSignature([Landroid/content/pm/Signature;Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    return v0
.end method

.method public onAppPermFlagsModified(Ljava/lang/String;Ljava/lang/String;IIIIZ)V
    .registers 8

    return-void
.end method

.method public onAppRuntimePermStateModified(Ljava/lang/String;Ljava/lang/String;ZIIZ)V
    .registers 7

    return-void
.end method
