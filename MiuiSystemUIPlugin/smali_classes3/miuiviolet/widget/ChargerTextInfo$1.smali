.class Lmiuiviolet/widget/ChargerTextInfo$1;
.super Landroid/content/BroadcastReceiver;
.source "ChargerTextInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmiuiviolet/widget/ChargerTextInfo;->chyoNgeeeeengNjirWkwk(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmiuiviolet/widget/ChargerTextInfo;


# direct methods
.method constructor <init>(Lmiuiviolet/widget/ChargerTextInfo;)V
    .locals 0

    iput-object p1, p0, Lmiuiviolet/widget/ChargerTextInfo$1;->this$0:Lmiuiviolet/widget/ChargerTextInfo;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    const-string v0, "status"

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    const/4 v0, 0x2

    if-eq p2, v0, :cond_1

    const/4 v0, 0x5

    if-ne p2, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p2, 0x1

    :goto_1
    if-eqz p2, :cond_2

    iget-object p2, p0, Lmiuiviolet/widget/ChargerTextInfo$1;->this$0:Lmiuiviolet/widget/ChargerTextInfo;

    invoke-static {p1}, Lmiuiviolet/widget/BatteryInfo;->getChargerInfo(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lmiuiviolet/widget/ChargerTextInfo;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_2
    iget-object p1, p0, Lmiuiviolet/widget/ChargerTextInfo$1;->this$0:Lmiuiviolet/widget/ChargerTextInfo;

    const-string p2, ""

    invoke-virtual {p1, p2}, Lmiuiviolet/widget/ChargerTextInfo;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    return-void
.end method
