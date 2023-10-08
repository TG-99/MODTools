.class public Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle;
.super Landroid/widget/Button;
.source "AJRRebootRecoveryToggle.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, v0

    move-object v5, v1

    move-object v6, v2

    invoke-direct {v4, v5, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    move-object v4, v0

    move-object v5, v0

    invoke-virtual {v4, v5}, Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string/jumbo v5, "vibrator"

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Vibrator;

    const-wide/16 v5, 0xfa

    invoke-virtual {v4, v5, v6}, Landroid/os/Vibrator;->vibrate(J)V

    move-object v0, p0

    move-object v1, p1

    new-instance v3, Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;

    move-object v8, v3

    move-object v3, v8

    move-object v4, v8

    move-object v5, v0

    invoke-direct {v4, v5}, Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;-><init>(Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle;)V

    move-object v4, v1

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;->setContext(Landroid/content/Context;)Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    move-object v8, v4

    move-object v4, v8

    move-object v5, v8

    const/4 v6, 0x0

    const-string v7, "reboot_recovery"

    aput-object v7, v5, v6

    invoke-virtual {v3, v4}, Lcom/android/systemui/ajr/widget/AJRRebootRecoveryToggle$StartUp;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v3

    return-void
.end method
