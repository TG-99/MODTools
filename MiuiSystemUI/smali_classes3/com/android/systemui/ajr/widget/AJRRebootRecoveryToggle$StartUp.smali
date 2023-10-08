.class Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;
.super Landroid/os/AsyncTask;
.source "AJRRebootRecoveryToggle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x22
    name = "StartUp"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/String;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field suAvailable:Z

.field private final this$0:Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle;


# direct methods
.method public constructor <init>(Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle;)V
    .locals 5

    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    invoke-direct {v3}, Landroid/os/AsyncTask;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;->this$0:Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle;

    move-object v3, v0

    const/4 v4, 0x0

    check-cast v4, Landroid/content/Context;

    iput-object v4, v3, Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;->context:Landroid/content/Context;

    move-object v3, v0

    const/4 v4, 0x0

    iput-boolean v4, v3, Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;->suAvailable:Z

    return-void
.end method

.method static access$0(Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;)Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle;
    .locals 4

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;->this$0:Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method protected bridge doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    move-object v4, v1

    check-cast v4, [Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;->doInBackground([Ljava/lang/String;)Ljava/lang/Void;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/Void;
    .locals 7
    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v5, v0

    invoke-static {}, Leu/chainfire/libsuperuser/Shell$SU;->available()Z

    move-result v6

    iput-boolean v6, v5, Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;->suAvailable:Z

    move-object v5, v0

    iget-boolean v5, v5, Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;->suAvailable:Z

    if-eqz v5, :cond_0

    move-object v5, v1

    const/4 v6, 0x0

    aget-object v5, v5, v6

    move-object v3, v5

    move-object v5, v3

    const-string v6, "reboot_recovery"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_0

    const-string v5, "reboot recovery"

    invoke-static {v5}, Leu/chainfire/libsuperuser/Shell$SU;->run(Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    :cond_0
    const/4 v5, 0x0

    check-cast v5, Ljava/lang/Void;

    move-object v0, v5

    return-object v0
.end method

.method public setContext(Landroid/content/Context;)Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;
    .locals 5

    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;->context:Landroid/content/Context;

    move-object v3, v0

    move-object v0, v3

    return-object v0
.end method
