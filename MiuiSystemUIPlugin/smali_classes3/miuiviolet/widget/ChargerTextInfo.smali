.class public Lmiuiviolet/widget/ChargerTextInfo;
.super Landroid/widget/TextView;
.source "ChargerTextInfo.java"


# instance fields
.field private chyoNgeeengWkwkw_ajg:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, p1}, Lmiuiviolet/widget/ChargerTextInfo;->chyoNgeeeeengNjirWkwk(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-virtual {p0, p1}, Lmiuiviolet/widget/ChargerTextInfo;->chyoNgeeeeengNjirWkwk(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {p0, p1}, Lmiuiviolet/widget/ChargerTextInfo;->chyoNgeeeeengNjirWkwk(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public chyoNgeeeeengNjirWkwk(Landroid/content/Context;)V
    .locals 2

    invoke-static {p1}, Lmiuiviolet/widget/BatteryInfo;->getChargerInfo(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lmiuiviolet/widget/ChargerTextInfo;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Lmiuiviolet/widget/ChargerTextInfo$1;

    invoke-direct {v0, p0}, Lmiuiviolet/widget/ChargerTextInfo$1;-><init>(Lmiuiviolet/widget/ChargerTextInfo;)V

    iput-object v0, p0, Lmiuiviolet/widget/ChargerTextInfo;->chyoNgeeengWkwkw_ajg:Landroid/content/BroadcastReceiver;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lmiuiviolet/widget/ChargerTextInfo;->chyoNgeeengWkwkw_ajg:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    invoke-super {p0}, Landroid/widget/TextView;->onAttachedToWindow()V

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lmiuiviolet/widget/ChargerTextInfo;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lmiuiviolet/widget/ChargerTextInfo;->chyoNgeeengWkwkw_ajg:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    invoke-super {p0}, Landroid/widget/TextView;->onDetachedFromWindow()V

    iget-object v0, p0, Lmiuiviolet/widget/ChargerTextInfo;->chyoNgeeengWkwkw_ajg:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lmiuiviolet/widget/ChargerTextInfo;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lmiuiviolet/widget/ChargerTextInfo;->chyoNgeeengWkwkw_ajg:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    return-void
.end method
