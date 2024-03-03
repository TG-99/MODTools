.class Lmv/pif/server/InjectProviderService$1;
.super Lcom/android/internal/content/PackageMonitor;
.source "InjectProviderService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmv/pif/server/InjectProviderService;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmv/pif/server/InjectProviderService;


# direct methods
.method constructor <init>(Lmv/pif/server/InjectProviderService;)V
    .registers 2

    iput-object p1, p0, Lmv/pif/server/InjectProviderService$1;->this$0:Lmv/pif/server/InjectProviderService;

    invoke-direct {p0}, Lcom/android/internal/content/PackageMonitor;-><init>()V

    return-void
.end method


# virtual methods
.method public onPackageAdded(Ljava/lang/String;I)V
    .registers 3

    const-string p2, "mv.PIF.module"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lmv/pif/server/InjectProviderService$1;->this$0:Lmv/pif/server/InjectProviderService;

    invoke-static {p1}, Lmv/pif/server/InjectProviderService;->-$$Nest$mloadModule(Lmv/pif/server/InjectProviderService;)V

    :cond_d
    return-void
.end method

.method public onPackageModified(Ljava/lang/String;)V
    .registers 3

    const-string v0, "mv.PIF.module"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    iget-object p1, p0, Lmv/pif/server/InjectProviderService$1;->this$0:Lmv/pif/server/InjectProviderService;

    invoke-static {p1}, Lmv/pif/server/InjectProviderService;->-$$Nest$munloadModule(Lmv/pif/server/InjectProviderService;)V

    iget-object p1, p0, Lmv/pif/server/InjectProviderService$1;->this$0:Lmv/pif/server/InjectProviderService;

    invoke-static {p1}, Lmv/pif/server/InjectProviderService;->-$$Nest$mloadModule(Lmv/pif/server/InjectProviderService;)V

    :cond_12
    return-void
.end method

.method public onPackageRemoved(Ljava/lang/String;I)V
    .registers 3

    const-string p2, "mv.PIF.module"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lmv/pif/server/InjectProviderService$1;->this$0:Lmv/pif/server/InjectProviderService;

    invoke-static {p1}, Lmv/pif/server/InjectProviderService;->-$$Nest$munloadModule(Lmv/pif/server/InjectProviderService;)V

    :cond_d
    return-void
.end method
