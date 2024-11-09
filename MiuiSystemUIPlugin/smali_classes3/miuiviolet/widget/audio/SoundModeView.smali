.class public Lmiuiviolet/widget/audio/SoundModeView;
.super Landroid/widget/RelativeLayout;
.source "SoundModeView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmiuiviolet/widget/audio/SoundModeView$OnModeChangeListener;
    }
.end annotation


# static fields
.field public static final MODE_MUTE:I = 0x1

.field public static final MODE_SOUND:I = 0x2

.field public static final MODE_VIBRATE:I


# instance fields
.field private activeBackground:Landroid/view/View;

.field private audioManager:Landroid/media/AudioManager;

.field private buttonMute:Landroid/widget/ImageView;

.field private buttonSound:Landroid/widget/ImageView;

.field private buttonVibrate:Landroid/widget/ImageView;

.field private currentMode:I

.field private modeChangeListener:Lmiuiviolet/widget/audio/SoundModeView$OnModeChangeListener;

.field private modeChangeReceiver:Landroid/content/BroadcastReceiver;

.field private vibrator:Landroid/os/Vibrator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x2

    iput v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->currentMode:I

    invoke-direct {p0, p1}, Lmiuiviolet/widget/audio/SoundModeView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x2

    iput p2, p0, Lmiuiviolet/widget/audio/SoundModeView;->currentMode:I

    invoke-direct {p0, p1}, Lmiuiviolet/widget/audio/SoundModeView;->init(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lmiuiviolet/widget/audio/SoundModeView;)V
    .locals 0

    invoke-direct {p0}, Lmiuiviolet/widget/audio/SoundModeView;->setInitialMode()V

    return-void
.end method

.method private animState(Landroid/view/View;F)V
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x64

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private getViewMarginLeft(Landroid/view/View;)I
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    iget p1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private getViewMarginTop(Landroid/view/View;)I
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    iget p1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private hapticFeedback(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    return-void
.end method

.method private init(Landroid/content/Context;)V
    .locals 1

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->audioManager:Landroid/media/AudioManager;

    const-string v0, "vibrator"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Vibrator;

    iput-object p1, p0, Lmiuiviolet/widget/audio/SoundModeView;->vibrator:Landroid/os/Vibrator;

    return-void
.end method

.method private performActionForMode(I)V
    .locals 2

    iget-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->audioManager:Landroid/media/AudioManager;

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eqz p1, :cond_2

    if-eq p1, v1, :cond_1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setRingerMode(I)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->setRingerMode(I)V

    goto :goto_0

    :cond_2
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setRingerMode(I)V

    :goto_0
    return-void

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "AudioManager not initialized."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private registerModeChangeReceiver(Landroid/content/Context;)V
    .locals 2

    new-instance v0, Lmiuiviolet/widget/audio/SoundModeView$1;

    invoke-direct {v0, p0}, Lmiuiviolet/widget/audio/SoundModeView$1;-><init>(Lmiuiviolet/widget/audio/SoundModeView;)V

    iput-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->modeChangeReceiver:Landroid/content/BroadcastReceiver;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.media.RINGER_MODE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lmiuiviolet/widget/audio/SoundModeView;->modeChangeReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private setInitialMode()V
    .locals 2

    iget-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0, v1}, Lmiuiviolet/widget/audio/SoundModeView;->switchMode(I)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lmiuiviolet/widget/audio/SoundModeView;->switchMode(I)V

    goto :goto_0

    :cond_2
    invoke-direct {p0, v1}, Lmiuiviolet/widget/audio/SoundModeView;->switchMode(I)V

    :goto_0
    return-void
.end method

.method private switchMode(I)V
    .locals 3

    iput p1, p0, Lmiuiviolet/widget/audio/SoundModeView;->currentMode:I

    iget-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonVibrate:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setSelected(Z)V

    iget-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonMute:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setSelected(Z)V

    iget-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonSound:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setSelected(Z)V

    iget-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonVibrate:Landroid/widget/ImageView;

    const v1, 0x3f333333    # 0.7f

    invoke-direct {p0, v0, v1}, Lmiuiviolet/widget/audio/SoundModeView;->animState(Landroid/view/View;F)V

    iget-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonMute:Landroid/widget/ImageView;

    invoke-direct {p0, v0, v1}, Lmiuiviolet/widget/audio/SoundModeView;->animState(Landroid/view/View;F)V

    iget-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonSound:Landroid/widget/ImageView;

    invoke-direct {p0, v0, v1}, Lmiuiviolet/widget/audio/SoundModeView;->animState(Landroid/view/View;F)V

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x1

    if-eqz p1, :cond_2

    if-eq p1, v1, :cond_1

    const/4 v2, 0x2

    if-eq p1, v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonSound:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setSelected(Z)V

    iget-object v1, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonSound:Landroid/widget/ImageView;

    invoke-direct {p0, v1}, Lmiuiviolet/widget/audio/SoundModeView;->updateBackgroundPosition(Landroid/view/View;)V

    iget-object v1, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonSound:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lmiuiviolet/widget/audio/SoundModeView;->animState(Landroid/view/View;F)V

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonMute:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setSelected(Z)V

    iget-object v1, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonMute:Landroid/widget/ImageView;

    invoke-direct {p0, v1}, Lmiuiviolet/widget/audio/SoundModeView;->updateBackgroundPosition(Landroid/view/View;)V

    iget-object v1, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonMute:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lmiuiviolet/widget/audio/SoundModeView;->animState(Landroid/view/View;F)V

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonVibrate:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setSelected(Z)V

    iget-object v1, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonVibrate:Landroid/widget/ImageView;

    invoke-direct {p0, v1}, Lmiuiviolet/widget/audio/SoundModeView;->updateBackgroundPosition(Landroid/view/View;)V

    iget-object v1, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonVibrate:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lmiuiviolet/widget/audio/SoundModeView;->animState(Landroid/view/View;F)V

    :goto_0
    invoke-direct {p0, p1}, Lmiuiviolet/widget/audio/SoundModeView;->performActionForMode(I)V

    iget-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->modeChangeListener:Lmiuiviolet/widget/audio/SoundModeView$OnModeChangeListener;

    if-eqz v0, :cond_3

    invoke-interface {v0, p1}, Lmiuiviolet/widget/audio/SoundModeView$OnModeChangeListener;->onModeChanged(I)V

    :cond_3
    return-void
.end method

.method private updateBackgroundPosition(Landroid/view/View;)V
    .locals 4

    invoke-direct {p0, p1}, Lmiuiviolet/widget/audio/SoundModeView;->getViewMarginLeft(Landroid/view/View;)I

    move-result v0

    invoke-direct {p0, p1}, Lmiuiviolet/widget/audio/SoundModeView;->getViewMarginTop(Landroid/view/View;)I

    move-result v1

    iget-object v2, p0, Lmiuiviolet/widget/audio/SoundModeView;->activeBackground:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result v3

    int-to-float v0, v0

    add-float/2addr v3, v0

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->x(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result p1

    int-to-float v1, v1

    add-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->y(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x96

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method


# virtual methods
.method public getCurrentMode()I
    .locals 1

    iget v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->currentMode:I

    return v0
.end method

.method public synthetic lambda$onFinishInflate$0$why-chyo-view-audio-SoundModeView(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lmiuiviolet/widget/audio/SoundModeView;->switchMode(I)V

    iget-object p1, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonVibrate:Landroid/widget/ImageView;

    invoke-direct {p0, p1}, Lmiuiviolet/widget/audio/SoundModeView;->hapticFeedback(Landroid/view/View;)V

    return-void
.end method

.method public synthetic lambda$onFinishInflate$1$why-chyo-view-audio-SoundModeView(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lmiuiviolet/widget/audio/SoundModeView;->switchMode(I)V

    iget-object p1, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonMute:Landroid/widget/ImageView;

    invoke-direct {p0, p1}, Lmiuiviolet/widget/audio/SoundModeView;->hapticFeedback(Landroid/view/View;)V

    return-void
.end method

.method public synthetic lambda$onFinishInflate$2$why-chyo-view-audio-SoundModeView(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lmiuiviolet/widget/audio/SoundModeView;->switchMode(I)V

    iget-object p1, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonSound:Landroid/widget/ImageView;

    invoke-direct {p0, p1}, Lmiuiviolet/widget/audio/SoundModeView;->hapticFeedback(Landroid/view/View;)V

    return-void
.end method

.method public synthetic lambda$onFinishInflate$3$why-chyo-view-audio-SoundModeView()V
    .locals 1

    iget-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonSound:Landroid/widget/ImageView;

    invoke-direct {p0, v0}, Lmiuiviolet/widget/audio/SoundModeView;->updateBackgroundPosition(Landroid/view/View;)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    invoke-virtual {p0}, Lmiuiviolet/widget/audio/SoundModeView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lmiuiviolet/widget/audio/SoundModeView;->registerModeChangeReceiver(Landroid/content/Context;)V

    invoke-direct {p0}, Lmiuiviolet/widget/audio/SoundModeView;->setInitialMode()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    iget-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->modeChangeReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lmiuiviolet/widget/audio/SoundModeView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lmiuiviolet/widget/audio/SoundModeView;->modeChangeReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    return-void
.end method

.method protected onFinishInflate()V
    .locals 2

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onFinishInflate()V

    invoke-virtual {p0}, Lmiuiviolet/widget/audio/SoundModeView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "id/button_vibrate"

    invoke-static {v0, v1}, Landroid/Utils/IdentifierUtils;->getResources(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lmiuiviolet/widget/audio/SoundModeView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonVibrate:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lmiuiviolet/widget/audio/SoundModeView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "id/button_mute"

    invoke-static {v0, v1}, Landroid/Utils/IdentifierUtils;->getResources(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lmiuiviolet/widget/audio/SoundModeView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonMute:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lmiuiviolet/widget/audio/SoundModeView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "id/button_sound"

    invoke-static {v0, v1}, Landroid/Utils/IdentifierUtils;->getResources(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lmiuiviolet/widget/audio/SoundModeView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonSound:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lmiuiviolet/widget/audio/SoundModeView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "id/chyo_view"

    invoke-static {v0, v1}, Landroid/Utils/IdentifierUtils;->getResources(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lmiuiviolet/widget/audio/SoundModeView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->activeBackground:Landroid/view/View;

    iget-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonVibrate:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonMute:Landroid/widget/ImageView;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonSound:Landroid/widget/ImageView;

    if-eqz v1, :cond_0

    new-instance v1, Lmiuiviolet/widget/audio/SoundModeView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lmiuiviolet/widget/audio/SoundModeView$$ExternalSyntheticLambda0;-><init>(Lmiuiviolet/widget/audio/SoundModeView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonMute:Landroid/widget/ImageView;

    new-instance v1, Lmiuiviolet/widget/audio/SoundModeView$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lmiuiviolet/widget/audio/SoundModeView$$ExternalSyntheticLambda1;-><init>(Lmiuiviolet/widget/audio/SoundModeView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lmiuiviolet/widget/audio/SoundModeView;->buttonSound:Landroid/widget/ImageView;

    new-instance v1, Lmiuiviolet/widget/audio/SoundModeView$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lmiuiviolet/widget/audio/SoundModeView$$ExternalSyntheticLambda2;-><init>(Lmiuiviolet/widget/audio/SoundModeView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lmiuiviolet/widget/audio/SoundModeView$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lmiuiviolet/widget/audio/SoundModeView$$ExternalSyntheticLambda3;-><init>(Lmiuiviolet/widget/audio/SoundModeView;)V

    invoke-virtual {p0, v0}, Lmiuiviolet/widget/audio/SoundModeView;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "null view kampret, cek id nya dah lengkap blom :v (button_vibrate, button_mute, button_sound dan chyo_view)"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setOnModeChangeListener(Lmiuiviolet/widget/audio/SoundModeView$OnModeChangeListener;)V
    .locals 0

    iput-object p1, p0, Lmiuiviolet/widget/audio/SoundModeView;->modeChangeListener:Lmiuiviolet/widget/audio/SoundModeView$OnModeChangeListener;

    return-void
.end method
