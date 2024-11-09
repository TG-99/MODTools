.class public Lmiuiviolet/widget/percentage/VolumePercentageWidget;
.super Landroid/widget/LinearLayout;
.source "VolumePercentageWidget.java"


# instance fields
.field public mAudioManager:Landroid/media/AudioManager;

.field public mContext:Landroid/content/Context;

.field public mVolumeLevel:Landroid/widget/TextView;

.field public mVolumeReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object p1, p0, Lmiuiviolet/widget/percentage/VolumePercentageWidget;->mContext:Landroid/content/Context;

    const-string p2, "audio"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/media/AudioManager;

    iput-object p2, p0, Lmiuiviolet/widget/percentage/VolumePercentageWidget;->mAudioManager:Landroid/media/AudioManager;

    new-instance p2, Lmiuiviolet/widget/percentage/VolumePercentageWidget$1;

    invoke-direct {p2, p0}, Lmiuiviolet/widget/percentage/VolumePercentageWidget$1;-><init>(Lmiuiviolet/widget/percentage/VolumePercentageWidget;)V

    iput-object p2, p0, Lmiuiviolet/widget/percentage/VolumePercentageWidget;->mVolumeReceiver:Landroid/content/BroadcastReceiver;

    iget-object p0, p0, Lmiuiviolet/widget/percentage/VolumePercentageWidget;->mVolumeReceiver:Landroid/content/BroadcastReceiver;

    new-instance p2, Landroid/content/IntentFilter;

    const-string v0, "android.media.VOLUME_CHANGED_ACTION"

    invoke-direct {p2, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0, p2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public initSoundManager()V
    .locals 4

    iget-object v0, p0, Lmiuiviolet/widget/percentage/VolumePercentageWidget;->mAudioManager:Landroid/media/AudioManager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v2

    iget-object v0, p0, Lmiuiviolet/widget/percentage/VolumePercentageWidget;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v3

    int-to-float v2, v2

    int-to-float v3, v3

    div-float/2addr v2, v3

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iget-object v0, p0, Lmiuiviolet/widget/percentage/VolumePercentageWidget;->mVolumeLevel:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onFinishInflate()V
    .locals 6

    invoke-super {p0}, Landroid/widget/LinearLayout;->onFinishInflate()V

    invoke-virtual {p0}, Lmiuiviolet/widget/percentage/VolumePercentageWidget;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v0, "volume_level"

    invoke-static {v1, v0}, Landroid/Utils/Utils;->IDtoID(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lmiuiviolet/widget/percentage/VolumePercentageWidget;->mVolumeLevel:Landroid/widget/TextView;

    invoke-virtual {p0}, Lmiuiviolet/widget/percentage/VolumePercentageWidget;->initSoundManager()V

    return-void
.end method
