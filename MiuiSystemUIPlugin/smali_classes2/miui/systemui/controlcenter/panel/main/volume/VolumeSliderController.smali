.class public final Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;
.super Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Controller;
.source ""

# interfaces
.implements Lmiui/systemui/controlcenter/panel/main/MainPanelContent;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion;,
        Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Controller<",
        "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;",
        ">;",
        "Lmiui/systemui/controlcenter/panel/main/MainPanelContent;"
    }
.end annotation

.annotation runtime Lmiui/systemui/controlcenter/dagger/ControlCenterScope;
.end annotation


# static fields
.field public static final Companion:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion;

.field public static final EXTRA_VOLUME_STREAM_TYPE:Ljava/lang/String; = "android.media.EXTRA_VOLUME_STREAM_TYPE"

.field public static final EXTRA_VOLUME_STREAM_VALUE:Ljava/lang/String; = "android.media.EXTRA_VOLUME_STREAM_VALUE"

.field public static final ICON:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion$ICON$1;

.field public static final MSG_SET_VOLUME:I = 0x2e2

.field public static final MSG_SYNC_VOLUME:I = 0x1f1a

.field public static final MSG_UPDATE_SLIDER:I = 0xb82a1

.field public static final SLIDER:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion$SLIDER$1;

.field public static final SLIDER_MAX_VALUE:I = 0xbb8

.field public static final STREAM_DEVICES_CHANGED_ACTION:Ljava/lang/String; = "android.media.STREAM_DEVICES_CHANGED_ACTION"

.field public static final STREAM_MUTE_CHANGED_ACTION:Ljava/lang/String; = "android.media.STREAM_MUTE_CHANGED_ACTION"

.field public static final SYNC_VOLUME_DELAY:J = 0x3e8L

.field public static final TAG:Ljava/lang/String; = "RecyclerVolumeSliderController"

.field public static final TYPE_VOLUME_SLIDER:I = 0xd33f5

.field public static final VOLUME_CHANGED_ACTION:Ljava/lang/String; = "android.media.VOLUME_CHANGED_ACTION"


# instance fields
.field public anim:Lmiuix/animation/IStateStyle;

.field public final animateIconParams:Lmiui/systemui/animation/drawable/VectorDrawableSetParams;

.field public animatingValue:I

.field public final audioManager$delegate:Lf/c;

.field public final bgExecutor:Lmiui/systemui/util/concurrency/DelayableExecutor;

.field public final bgHandler:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$bgHandler$1;

.field public final bgLooper:Landroid/os/Looper;

.field public final broadcastDispatcher:Lmiui/systemui/broadcast/BroadcastDispatcher;

.field public final controlCenterWindowViewController:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;",
            ">;"
        }
    .end annotation
.end field

.field public final handler:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$handler$1;

.field public final hapticFeedback:Lmiui/systemui/util/HapticFeedback;

.field public final headerController:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;",
            ">;"
        }
    .end annotation
.end field

.field public inSuperVolume:Z

.field public volatile isHeadSet:Z

.field public final itemFactory:Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder$Factory;

.field public final lifecycle:Landroidx/lifecycle/Lifecycle;

.field public final listItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;",
            ">;"
        }
    .end annotation
.end field

.field public final listener:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$listener$1;

.field public listening:Z

.field public final mainPanelController:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/MainPanelController;",
            ">;"
        }
    .end annotation
.end field

.field public muted:Z

.field public final priority:I

.field public final rightOrLeft:Z

.field public sliderMinValue:I

.field public final spanSize:I

.field public volatile streamMaxVolume:I

.field public volatile streamMinVolume:I

.field public final supportSuperVolume:Z

.field public volatile systemVolume:I

.field public tracking:Z

.field public final type:I

.field public final uiExecutor:Ljava/util/concurrent/Executor;

.field public final uiLooper:Landroid/os/Looper;

.field public volatile volumeChangedStep:I

.field public final volumeReceiver$delegate:Lf/c;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion;-><init>(Lf/t/d/g;)V

    sput-object v0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->Companion:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion;

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion$SLIDER$1;

    invoke-direct {v0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion$SLIDER$1;-><init>()V

    sput-object v0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->SLIDER:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion$SLIDER$1;

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion$ICON$1;

    invoke-direct {v0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion$ICON$1;-><init>()V

    sput-object v0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->ICON:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion$ICON$1;

    return-void
.end method

.method public constructor <init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;Landroidx/lifecycle/Lifecycle;Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder$Factory;Landroid/os/Looper;Lmiui/systemui/util/concurrency/DelayableExecutor;Landroid/os/Looper;Lmiui/systemui/broadcast/BroadcastDispatcher;Lmiui/systemui/util/HapticFeedback;Ld/a;Ljava/util/concurrent/Executor;Ld/a;Ld/a;)V
    .locals 1
    .param p1    # Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$WindowView;
        .end annotation
    .end param
    .param p2    # Landroidx/lifecycle/Lifecycle;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$ControlCenter;
        .end annotation
    .end param
    .param p4    # Landroid/os/Looper;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/Main;
        .end annotation
    .end param
    .param p5    # Lmiui/systemui/util/concurrency/DelayableExecutor;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/Background;
        .end annotation
    .end param
    .param p6    # Landroid/os/Looper;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/Background;
        .end annotation
    .end param
    .param p10    # Ljava/util/concurrent/Executor;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/Main;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;",
            "Landroidx/lifecycle/Lifecycle;",
            "Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder$Factory;",
            "Landroid/os/Looper;",
            "Lmiui/systemui/util/concurrency/DelayableExecutor;",
            "Landroid/os/Looper;",
            "Lmiui/systemui/broadcast/BroadcastDispatcher;",
            "Lmiui/systemui/util/HapticFeedback;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;",
            ">;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/MainPanelController;",
            ">;)V"
        }
    .end annotation

    const-string v0, "windowView"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lifecycle"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemFactory"

    invoke-static {p3, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uiLooper"

    invoke-static {p4, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bgExecutor"

    invoke-static {p5, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bgLooper"

    invoke-static {p6, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "broadcastDispatcher"

    invoke-static {p7, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hapticFeedback"

    invoke-static {p8, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "controlCenterWindowViewController"

    invoke-static {p9, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uiExecutor"

    invoke-static {p10, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headerController"

    invoke-static {p11, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainPanelController"

    invoke-static {p12, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Controller;-><init>(Landroid/view/View;Landroidx/lifecycle/Lifecycle;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->lifecycle:Landroidx/lifecycle/Lifecycle;

    iput-object p3, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->itemFactory:Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder$Factory;

    iput-object p4, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->uiLooper:Landroid/os/Looper;

    iput-object p5, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->bgExecutor:Lmiui/systemui/util/concurrency/DelayableExecutor;

    iput-object p6, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->bgLooper:Landroid/os/Looper;

    iput-object p7, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->broadcastDispatcher:Lmiui/systemui/broadcast/BroadcastDispatcher;

    iput-object p8, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->hapticFeedback:Lmiui/systemui/util/HapticFeedback;

    iput-object p9, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->controlCenterWindowViewController:Ld/a;

    iput-object p10, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->uiExecutor:Ljava/util/concurrent/Executor;

    iput-object p11, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->headerController:Ld/a;

    iput-object p12, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->mainPanelController:Ld/a;

    new-instance p1, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$audioManager$2;

    invoke-direct {p1, p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$audioManager$2;-><init>(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)V

    invoke-static {p1}, Lf/d;->a(Lf/t/c/a;)Lf/c;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->audioManager$delegate:Lf/c;

    new-instance p1, Lmiui/systemui/animation/drawable/VectorDrawableSetParams;

    invoke-direct {p1}, Lmiui/systemui/animation/drawable/VectorDrawableSetParams;-><init>()V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->animateIconParams:Lmiui/systemui/animation/drawable/VectorDrawableSetParams;

    invoke-static {}, Lmiui/systemui/util/CommonUtils;->supportSuperVolume()Z

    move-result p1

    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->supportSuperVolume:Z

    const/high16 p1, -0x80000000

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->systemVolume:I

    const/16 p2, 0xc8

    iput p2, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->volumeChangedStep:I

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->animatingValue:I

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->uiLooper:Landroid/os/Looper;

    new-instance p2, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$handler$1;

    invoke-direct {p2, p0, p1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$handler$1;-><init>(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;Landroid/os/Looper;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->handler:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$handler$1;

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->bgLooper:Landroid/os/Looper;

    new-instance p2, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$bgHandler$1;

    invoke-direct {p2, p0, p1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$bgHandler$1;-><init>(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;Landroid/os/Looper;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->bgHandler:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$bgHandler$1;

    new-instance p1, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$volumeReceiver$2;

    invoke-direct {p1, p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$volumeReceiver$2;-><init>(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)V

    invoke-static {p1}, Lf/d;->a(Lf/t/c/a;)Lf/c;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->volumeReceiver$delegate:Lf/c;

    new-instance p1, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$listener$1;

    invoke-direct {p1, p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$listener$1;-><init>(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->listener:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$listener$1;

    const p1, 0xd33f5

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->type:I

    const/4 p1, 0x1

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->spanSize:I

    const/16 p2, 0x20

    iput p2, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->priority:I

    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->rightOrLeft:Z

    new-array p1, p1, [Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;

    const/4 p2, 0x0

    aput-object p0, p1, p2

    invoke-static {p1}, Lf/o/k;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->listItems:Ljava/util/ArrayList;

    return-void
.end method

.method public static final synthetic access$getAnim$p(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)Lmiuix/animation/IStateStyle;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->anim:Lmiuix/animation/IStateStyle;

    return-object p0
.end method

.method public static final synthetic access$getAnimateIconParams$p(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)Lmiui/systemui/animation/drawable/VectorDrawableSetParams;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->animateIconParams:Lmiui/systemui/animation/drawable/VectorDrawableSetParams;

    return-object p0
.end method

.method public static final synthetic access$getAudioManager(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)Landroid/media/AudioManager;
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getAudioManager()Landroid/media/AudioManager;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getBgHandler$p(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$bgHandler$1;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->bgHandler:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$bgHandler$1;

    return-object p0
.end method

.method public static final synthetic access$getContext(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)Landroid/content/Context;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getSLIDER$cp()Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion$SLIDER$1;
    .locals 1

    sget-object v0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->SLIDER:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion$SLIDER$1;

    return-object v0
.end method

.method public static final synthetic access$getSlider(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$handleUpdateSlider(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->handleUpdateSlider(Z)V

    return-void
.end method

.method public static final synthetic access$setAnimatingValue$p(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;I)V
    .locals 0

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->animatingValue:I

    return-void
.end method

.method public static final synthetic access$setStreamVolume(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;I)V
    .locals 0

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->setStreamVolume(I)V

    return-void
.end method

.method public static final synthetic access$setTracking$p(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;Z)V
    .locals 0

    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->tracking:Z

    return-void
.end method

.method public static final synthetic access$syncDeviceType(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->syncDeviceType()V

    return-void
.end method

.method public static final synthetic access$syncSystemVolume(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->syncSystemVolume()V

    return-void
.end method

.method public static final synthetic access$syncVolumeRange(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->syncVolumeRange()V

    return-void
.end method

.method public static final synthetic access$updateIconProgress(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->updateIconProgress(Z)V

    return-void
.end method

.method public static final synthetic access$updateSlider(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->updateSlider()V

    return-void
.end method

.method public static final synthetic access$valueToVolume(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;I)I
    .locals 0

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->valueToVolume(I)I

    move-result p0

    return p0
.end method

.method private final checkRestrictionAndSetEnabled()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->bgExecutor:Lmiui/systemui/util/concurrency/DelayableExecutor;

    new-instance v1, Lh/a/e/a/d/o/a;

    invoke-direct {v1, p0}, Lh/a/e/a/d/o/a;-><init>(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static final checkRestrictionAndSetEnabled$lambda-1(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)V
    .locals 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->controlCenterWindowViewController:Ld/a;

    invoke-interface {v1}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;

    invoke-virtual {v1}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->getCurrentUserId()I

    move-result v1

    const-string v2, "no_adjust_volume"

    invoke-static {v0, v2, v1}, Lc/a/a/b;->a(Landroid/content/Context;Ljava/lang/String;I)Lc/a/a/a$a;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "RecyclerVolumeSliderController"

    const-string v2, "volume control is blocked, device is managed by admin!"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->uiExecutor:Ljava/util/concurrent/Executor;

    new-instance v2, Lh/a/e/a/d/o/c;

    invoke-direct {v2, p0, v0}, Lh/a/e/a/d/o/c;-><init>(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;Lc/a/a/a$a;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static final checkRestrictionAndSetEnabled$lambda-1$lambda-0(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;Lc/a/a/a$a;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;->getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->setEnforcedAdmin(Lc/a/a/a$a;)V

    :goto_0
    return-void
.end method

.method private final getAudioManager()Landroid/media/AudioManager;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->audioManager$delegate:Lf/c;

    invoke-interface {p0}, Lf/c;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    return-object p0
.end method

.method private final getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;
    .locals 1

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$SimpleController;->getHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;

    move-result-object p0

    instance-of v0, p0, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    if-eqz v0, :cond_0

    check-cast p0, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private final getTargetValue()I
    .locals 3

    iget v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->animatingValue:I

    const/4 v1, 0x0

    const/high16 v2, -0x80000000

    if-ne v0, v2, :cond_2

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object p0

    if-nez p0, :cond_0

    :goto_0
    move v0, v1

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;->getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->getValue()I

    move-result v0

    :cond_2
    :goto_1
    return v0
.end method

.method private final getVolumeReceiver()Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$volumeReceiver$2$1;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->volumeReceiver$delegate:Lf/c;

    invoke-interface {p0}, Lf/c;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$volumeReceiver$2$1;

    return-object p0
.end method

.method private final handleUpdateSlider(Z)V
    .locals 6

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->tracking:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_2

    iget v3, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->animatingValue:I

    const/high16 v4, -0x80000000

    if-eq v3, v4, :cond_2

    move v3, v1

    goto :goto_0

    :cond_2
    move v3, v2

    :goto_0
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getTargetValue()I

    move-result v4

    invoke-direct {p0, v4}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->valueToVolume(I)I

    move-result v4

    iget v5, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->systemVolume:I

    if-ne v4, v5, :cond_3

    if-eqz v3, :cond_4

    :cond_3
    iget v3, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->systemVolume:I

    invoke-direct {p0, v3}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->volumeToValue(I)I

    move-result v3

    invoke-direct {p0, v3, p1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->updateSliderValue(IZ)V

    :cond_4
    iget v3, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->streamMaxVolume:I

    if-nez v3, :cond_5

    move v3, v2

    goto :goto_1

    :cond_5
    const v4, 0x453b8000    # 3000.0f

    int-to-float v3, v3

    div-float/2addr v4, v3

    iget v3, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->streamMinVolume:I

    int-to-float v3, v3

    mul-float/2addr v4, v3

    invoke-static {v4}, Lf/u/b;->a(F)I

    move-result v3

    :goto_1
    iput v3, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->sliderMinValue:I

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;->getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    move-result-object v3

    invoke-virtual {v3}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->getMin()I

    move-result v3

    iget v4, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->sliderMinValue:I

    if-eq v3, v4, :cond_6

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;->getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    move-result-object v0

    iget v3, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->sliderMinValue:I

    invoke-virtual {v0, v3}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->setMin(I)V

    :cond_6
    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->updateIconProgress(Z)V

    const/4 p1, 0x0

    invoke-static {p0, v2, v1, p1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->updateSuperVolume$default(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;ZILjava/lang/Object;)V

    return-void
.end method

.method public static final onCreate$lambda-2(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->syncSystemVolume()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->syncVolumeRange()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->syncDeviceType()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->updateSlider()V

    return-void
.end method

.method private final setMuted(Z)V
    .locals 1

    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->muted:Z

    sget-object p1, Lmiui/systemui/animation/drawable/SVGUtilsExt;->INSTANCE:Lmiui/systemui/animation/drawable/SVGUtilsExt;

    invoke-virtual {p1}, Lmiui/systemui/animation/drawable/SVGUtilsExt;->getSupportVectorDrawableParams()Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    :cond_1
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object p1

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->muted:Z

    if-eqz p0, :cond_3

    sget p0, Lmiui/systemui/controlcenter/R$drawable;->ic_volume_slider_media_disabled:I

    goto :goto_0

    :cond_3
    sget p0, Lmiui/systemui/controlcenter/R$drawable;->ic_volume_slider_media_enabled:I

    :goto_0
    invoke-virtual {p1, p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;->setIconB(I)V

    :goto_1
    return-void
.end method

.method private final setStreamVolume(I)V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->bgHandler:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$bgHandler$1;

    const/16 v1, 0x2e2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->bgHandler:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$bgHandler$1;

    const/4 v0, 0x0

    invoke-virtual {p0, v1, p1, v0}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method private final syncDeviceType()V
    .locals 2

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getDevicesForStream(I)I

    move-result v0

    invoke-static {v0}, Lmiui/systemui/util/CommonUtils;->deviceIsHeadset(I)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v0}, Lmiui/systemui/util/CommonUtils;->deviceIsEarpiece(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    iput-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->isHeadSet:Z

    return-void
.end method

.method private final syncSystemVolume()V
    .locals 2

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    iput v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->systemVolume:I

    return-void
.end method

.method private final syncVolumeRange()V
    .locals 2

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v0

    iput v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->streamMaxVolume:I

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamMinVolume(I)I

    move-result v0

    iput v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->streamMinVolume:I

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->supportSuperVolume:Z

    if-eqz v0, :cond_0

    const/16 v0, 0xbb8

    iget v1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->streamMaxVolume:I

    div-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->volumeChangedStep:I

    :cond_0
    return-void
.end method

.method private final updateIconB()V
    .locals 4

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    sget v1, Lmiui/systemui/controlcenter/R$id;->icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lmiui/systemui/widget/ImageView;

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    sget-object v1, Lmiui/systemui/animation/drawable/SVGUtilsExt;->INSTANCE:Lmiui/systemui/animation/drawable/SVGUtilsExt;

    invoke-virtual {v1}, Lmiui/systemui/animation/drawable/SVGUtilsExt;->getSupportVectorDrawableParams()Z

    move-result v1

    if-eqz v1, :cond_6

    sget v1, Lmiui/systemui/controlcenter/R$drawable;->ic_volume_slider_animate_icon:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v2, v1, Landroid/graphics/drawable/AnimatedVectorDrawable;

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    check-cast v1, Landroid/graphics/drawable/AnimatedVectorDrawable;

    goto :goto_0

    :cond_3
    move-object v1, v3

    :goto_0
    if-nez v1, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {v1}, Lmiui/systemui/animation/drawable/SVGUtilsExt;->getAnimatorSetCompat(Landroid/graphics/drawable/AnimatedVectorDrawable;)Landroid/animation/AnimatorSet;

    move-result-object v3

    :goto_1
    if-nez v3, :cond_5

    return-void

    :cond_5
    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->animateIconParams:Lmiui/systemui/animation/drawable/VectorDrawableSetParams;

    invoke-virtual {v1}, Lmiui/systemui/animation/drawable/VectorDrawableSetParams;->clearDrawableParams()V

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->animateIconParams:Lmiui/systemui/animation/drawable/VectorDrawableSetParams;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lmiui/systemui/controlcenter/R$color;->toggle_slider_icon_color:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0xbc9

    invoke-static {v3, p0, v0, v1, v2}, Lmiui/systemui/animation/drawable/SVGUtils;->analyzeAnimator(Landroid/animation/Animator;Lmiui/systemui/animation/drawable/VectorDrawableSetParams;III)V

    :cond_6
    :goto_2
    return-void
.end method

.method private final updateIconProgress(Z)V
    .locals 7

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getTargetValue()I

    move-result v0

    iget v1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->sliderMinValue:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gt v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->setMuted(Z)V

    sget-object v0, Lmiui/systemui/animation/drawable/SVGUtilsExt;->INSTANCE:Lmiui/systemui/animation/drawable/SVGUtilsExt;

    invoke-virtual {v0}, Lmiui/systemui/animation/drawable/SVGUtilsExt;->getSupportVectorDrawableParams()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object v0

    if-nez v0, :cond_2

    goto/16 :goto_3

    :cond_2
    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;->getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    sget-object v1, Lmiui/systemui/util/MiuiMathUtils;->INSTANCE:Lmiui/systemui/util/MiuiMathUtils;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->getMin()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getMax()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getTargetValue()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v1, v4, v0, v5}, Lmiui/systemui/util/MiuiMathUtils;->lerpInv(FFF)F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v4, v0, v1

    if-nez v4, :cond_4

    move v4, v2

    goto :goto_1

    :cond_4
    move v4, v3

    :goto_1
    const v5, 0x3f2aaaab

    const v6, 0x3eaaaaab

    if-eqz v4, :cond_5

    goto :goto_2

    :cond_5
    cmpg-float v1, v0, v6

    if-gez v1, :cond_6

    move v1, v6

    goto :goto_2

    :cond_6
    cmpg-float v0, v0, v5

    if-gez v0, :cond_7

    move v1, v5

    goto :goto_2

    :cond_7
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_2
    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->anim:Lmiuix/animation/IStateStyle;

    if-nez p0, :cond_8

    goto :goto_3

    :cond_8
    const/4 v0, 0x2

    if-eqz p1, :cond_9

    new-array p1, v0, [Ljava/lang/Object;

    sget-object v0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->ICON:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion$ICON$1;

    aput-object v0, p1, v3

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, p1, v2

    invoke-interface {p0, p1}, Lmiuix/animation/IStateStyle;->to([Ljava/lang/Object;)Lmiuix/animation/IStateStyle;

    goto :goto_3

    :cond_9
    new-array p1, v0, [Ljava/lang/Object;

    sget-object v0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->ICON:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion$ICON$1;

    aput-object v0, p1, v3

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, p1, v2

    invoke-interface {p0, p1}, Lmiuix/animation/IStateStyle;->setTo([Ljava/lang/Object;)Lmiuix/animation/IStateStyle;

    :goto_3
    return-void
.end method

.method private final updateSlider()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->handler:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$handler$1;

    const v1, 0xb82a1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->handler:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$handler$1;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method private final updateSliderValue(IZ)V
    .locals 5

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p2, :cond_2

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->animatingValue:I

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->anim:Lmiuix/animation/IStateStyle;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    new-array p2, v0, [Ljava/lang/Object;

    sget-object v0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->SLIDER:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion$SLIDER$1;

    aput-object v0, p2, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p2, v2

    invoke-interface {p0, p2}, Lmiuix/animation/IStateStyle;->to([Ljava/lang/Object;)Lmiuix/animation/IStateStyle;

    goto :goto_1

    :cond_2
    iget-object p2, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->anim:Lmiuix/animation/IStateStyle;

    if-nez p2, :cond_3

    goto :goto_0

    :cond_3
    new-array v3, v2, [Lmiuix/animation/property/FloatProperty;

    sget-object v4, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->SLIDER:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion$SLIDER$1;

    aput-object v4, v3, v1

    invoke-interface {p2, v3}, Lmiuix/animation/ICancelableStyle;->cancel([Lmiuix/animation/property/FloatProperty;)V

    :goto_0
    const/high16 p2, -0x80000000

    iput p2, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->animatingValue:I

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->anim:Lmiuix/animation/IStateStyle;

    if-nez p0, :cond_4

    goto :goto_1

    :cond_4
    new-array p2, v0, [Ljava/lang/Object;

    sget-object v0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->SLIDER:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$Companion$SLIDER$1;

    aput-object v0, p2, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p2, v2

    invoke-interface {p0, p2}, Lmiuix/animation/IStateStyle;->setTo([Ljava/lang/Object;)Lmiuix/animation/IStateStyle;

    :goto_1
    return-void
.end method

.method public static synthetic updateSliderValue$default(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;IZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-direct {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->updateSliderValue(IZ)V

    return-void
.end method

.method private final updateSuperVolume(Z)V
    .locals 2

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->supportSuperVolume:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->isHeadSet:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getTargetValue()I

    move-result v0

    const/16 v1, 0xbb8

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-boolean v1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->inSuperVolume:Z

    if-eq v1, v0, :cond_2

    iput-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->inSuperVolume:Z

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1, v0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;->setTopTextVisible(Z)V

    :goto_1
    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->headerController:Ld/a;

    invoke-interface {p1}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p0

    sget v0, Lmiui/systemui/controlcenter/R$string;->super_volume_toast:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "context.getString(R.string.super_volume_toast)"

    invoke-static {p0, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->showMessage(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method

.method public static synthetic updateSuperVolume$default(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->tracking:Z

    :cond_0
    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->updateSuperVolume(Z)V

    return-void
.end method

.method private final valueToVolume(I)I
    .locals 1

    int-to-float p1, p1

    iget v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->streamMaxVolume:I

    int-to-float v0, v0

    mul-float/2addr p1, v0

    const/16 v0, 0xbb8

    int-to-float v0, v0

    div-float/2addr p1, v0

    invoke-static {p1}, Lf/u/b;->a(F)I

    move-result p1

    iget v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->streamMinVolume:I

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->streamMaxVolume:I

    invoke-static {p1, v0, p0}, Lf/x/f;->a(III)I

    move-result p0

    return p0
.end method

.method private final volumeToValue(I)I
    .locals 3

    iget v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->streamMaxVolume:I

    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    const/16 v1, 0xbb8

    int-to-float v2, v1

    mul-float/2addr p1, v2

    int-to-float v0, v0

    div-float/2addr p1, v0

    invoke-static {p1}, Lf/u/b;->a(F)I

    move-result p1

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->sliderMinValue:I

    invoke-static {p1, p0, v1}, Lf/x/f;->a(III)I

    move-result p0

    :goto_0
    return p0
.end method


# virtual methods
.method public applyPayload(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->applyPayload(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Ljava/lang/Object;)V

    return-void
.end method

.method public available(Z)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public available(ZLmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;)Z
    .locals 1

    const-string v0, "mode"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->available(Z)Z

    move-result p0

    const/4 p1, 0x0

    const/4 v0, 0x1

    if-eqz p0, :cond_2

    sget-object p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    aget p0, p0, p2

    if-eq p0, v0, :cond_1

    const/4 p2, 0x2

    if-eq p0, p2, :cond_1

    const/4 p2, 0x3

    if-ne p0, p2, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    new-instance p0, Lf/e;

    invoke-direct {p0}, Lf/e;-><init>()V

    throw p0

    :cond_1
    move p0, v0

    :goto_0
    if-eqz p0, :cond_2

    move p1, v0

    :cond_2
    return p1
.end method

.method public final changeVolume(Z)V
    .locals 6

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->tracking:Z

    if-eqz v1, :cond_1

    return-void

    :cond_1
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getTargetValue()I

    move-result v1

    if-eqz p1, :cond_2

    iget p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->volumeChangedStep:I

    goto :goto_0

    :cond_2
    iget p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->volumeChangedStep:I

    neg-int p1, p1

    :goto_0
    add-int/2addr v1, p1

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;->getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    move-result-object p1

    invoke-virtual {p1}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->getMin()I

    move-result p1

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;->getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getMax()I

    move-result v0

    invoke-static {v1, p1, v0}, Lf/x/f;->a(III)I

    move-result p1

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getTargetValue()I

    move-result v0

    if-ne p1, v0, :cond_3

    return-void

    :cond_3
    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->valueToVolume(I)I

    move-result v0

    iget v1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->streamMinVolume:I

    iget v2, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->streamMaxVolume:I

    invoke-static {v0, v1, v2}, Lf/x/f;->a(III)I

    move-result v0

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->hapticFeedback:Lmiui/systemui/util/HapticFeedback;

    iget v2, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->streamMinVolume:I

    if-le v0, v2, :cond_5

    iget v2, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->streamMaxVolume:I

    if-lt v0, v2, :cond_4

    goto :goto_1

    :cond_4
    const-string v2, "mesh_light"

    goto :goto_2

    :cond_5
    :goto_1
    const-string v2, "mesh_heavy"

    :goto_2
    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v1, v2, v3, v4, v5}, Lmiui/systemui/util/HapticFeedback$DefaultImpls;->postHapticFeedback$default(Lmiui/systemui/util/HapticFeedback;Ljava/lang/String;ZILjava/lang/Object;)V

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->updateSliderValue(IZ)V

    invoke-direct {p0, v1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->updateIconProgress(Z)V

    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->setStreamVolume(I)V

    invoke-direct {p0, v1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->updateSuperVolume(Z)V

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->bgHandler:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$bgHandler$1;

    const/16 v0, 0x1f1a

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->bgHandler:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$bgHandler$1;

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->mainPanelController:Ld/a;

    invoke-interface {p0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->smoothScrollToTop()Z

    return-void
.end method

.method public createViewHolder(Landroid/view/ViewGroup;I)Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;
    .locals 2

    const-string v0, "parent"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0xd33f5

    if-eq p2, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    invoke-static {}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->MVCCStyle()Z

    move-result v0

    if-nez v0, :cond_mvccstyle

    invoke-static {}, Lmiui/systemui/controlcenter/qs/QSController$cardStyleTileSpecs$2;->multipleTiles()Z

    move-result v0

    if-nez v0, :cond_4tiles

    const-string v0, "toggle_slider_volume_view"

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getLayoutIdentifier(Ljava/lang/String;)I

    move-result v0

    goto :goto_setup

    :cond_4tiles
    const-string v0, "toggle_slider_volume_view"

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getLayoutIdentifier(Ljava/lang/String;)I

    move-result v0

    goto :goto_setup

    :cond_mvccstyle
    invoke-static {}, Lmiui/systemui/controlcenter/qs/QSController$cardStyleTileSpecs$2;->multipleTiles()Z

    move-result v0

    if-nez v0, :cond_3tiles

    const-string v0, "toggle_slider_volume_view_v2tiles"

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getLayoutIdentifier(Ljava/lang/String;)I

    move-result v0

    goto :goto_setup

    :cond_3tiles
    const-string v0, "toggle_slider_volume_view_v3tiles"

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getLayoutIdentifier(Ljava/lang/String;)I

    move-result v0

    :goto_setup
    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    check-cast p1, Lmiui/systemui/controlcenter/widget/ToggleSliderView;

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->itemFactory:Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder$Factory;

    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder$Factory;->create(Lmiui/systemui/controlcenter/widget/ToggleSliderView;)Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object p0

    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    sget p2, Lmiui/systemui/controlcenter/R$id;->slider:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    const/16 p2, 0xbb8

    invoke-virtual {p1, p2}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->setMax(I)V

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "null cannot be cast to non-null type miui.systemui.controlcenter.widget.ToggleSliderView"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getListItems()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->listItems:Ljava/util/ArrayList;

    return-object p0
.end method

.method public bridge synthetic getListItems()Ljava/util/List;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getListItems()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public getListening()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->listening:Z

    return p0
.end method

.method public getPriority()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->priority:I

    return p0
.end method

.method public getRightOrLeft()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->rightOrLeft:Z

    return p0
.end method

.method public getSpanSize()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->spanSize:I

    return p0
.end method

.method public getType()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->type:I

    return p0
.end method

.method public moveElement(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->moveElement(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)Z

    move-result p0

    return p0
.end method

.method public onBindViewHolder()V
    .locals 3

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;->getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->listener:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$listener$1;

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->setOnChangedListener(Lcom/android/systemui/plugins/miui/controlcenter/ToggleSliderBase$Listener;)V

    :goto_0
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;->getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lmiui/systemui/controlcenter/R$string;->controls_media_title:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->setContentDescription(Ljava/lang/String;)V

    :goto_1
    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->supportSuperVolume:Z

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    sget v1, Lmiui/systemui/controlcenter/R$string;->super_volume_text:I

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;->setTopText(I)V

    :cond_5
    :goto_2
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->updateIconB()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->handleUpdateSlider(Z)V

    return-void
.end method

.method public onBindViewHolder(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V
    .locals 0
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onBindViewHolder(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V

    return-void
.end method

.method public onConfigurationChanged(I)V
    .locals 3

    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->textsChanged(I)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;->getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lmiui/systemui/controlcenter/R$string;->controls_media_title:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->setContentDescription(Ljava/lang/String;)V

    :goto_0
    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->supportSuperVolume:Z

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    sget v1, Lmiui/systemui/controlcenter/R$string;->super_volume_text:I

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;->setTopText(I)V

    :cond_3
    :goto_1
    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->colorsChanged(I)Z

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->blurChanged(I)Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_4
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->updateIconB()V

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->handleUpdateSlider(Z)V

    :cond_5
    return-void
.end method

.method public onCreate()V
    .locals 9

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    invoke-static {v0}, Lmiuix/animation/Folme;->useValue([Ljava/lang/Object;)Lmiuix/animation/IStateStyle;

    move-result-object v0

    iput-object v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->anim:Lmiuix/animation/IStateStyle;

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->bgExecutor:Lmiui/systemui/util/concurrency/DelayableExecutor;

    new-instance v1, Lh/a/e/a/d/o/b;

    invoke-direct {v1, p0}, Lh/a/e/a/d/o/b;-><init>(Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->broadcastDispatcher:Lmiui/systemui/broadcast/BroadcastDispatcher;

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getVolumeReceiver()Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$volumeReceiver$2$1;

    move-result-object v3

    new-instance v4, Landroid/content/IntentFilter;

    invoke-direct {v4}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "android.media.VOLUME_CHANGED_ACTION"

    invoke-virtual {v4, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.media.STREAM_DEVICES_CHANGED_ACTION"

    invoke-virtual {v4, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.media.STREAM_MUTE_CHANGED_ACTION"

    invoke-virtual {v4, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    sget-object v0, Lf/n;->a:Lf/n;

    iget-object v5, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->bgExecutor:Lmiui/systemui/util/concurrency/DelayableExecutor;

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x0

    invoke-static/range {v2 .. v8}, Lmiui/systemui/broadcast/BroadcastDispatcher;->registerReceiver$default(Lmiui/systemui/broadcast/BroadcastDispatcher;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/util/concurrent/Executor;Landroid/os/UserHandle;ILjava/lang/Object;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->broadcastDispatcher:Lmiui/systemui/broadcast/BroadcastDispatcher;

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getVolumeReceiver()Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController$volumeReceiver$2$1;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmiui/systemui/broadcast/BroadcastDispatcher;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x1

    new-array v0, v0, [Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    invoke-static {v0}, Lmiuix/animation/Folme;->clean([Ljava/lang/Object;)V

    return-void
.end method

.method public onExpandChange(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;F)V
    .locals 0

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onExpandChange(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;F)V

    return-void
.end method

.method public onSpreadChange(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;FFFZ)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onSpreadChange(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;FFFZ)V

    return-void
.end method

.method public onUnbindViewHolder()V
    .locals 2

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->getSlider()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;->getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->setOnChangedListener(Lcom/android/systemui/plugins/miui/controlcenter/ToggleSliderBase$Listener;)V

    :goto_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->setListening(Z)V

    return-void
.end method

.method public onUnbindViewHolder(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V
    .locals 0
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onUnbindViewHolder(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V

    return-void
.end method

.method public setListening(Z)V
    .locals 1

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->listening:Z

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->listening:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->checkRestrictionAndSetEnabled()V

    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->handleUpdateSlider(Z)V

    goto :goto_0

    :cond_1
    iput-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->tracking:Z

    :goto_0
    return-void
.end method

.method public updateConfiguration(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Landroid/content/res/Configuration;)V
    .locals 0
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    invoke-static {p0, p1, p2, p3}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->updateConfiguration(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Landroid/content/res/Configuration;)V

    return-void
.end method

.method public updateMode(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;Z)V
    .locals 0
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    invoke-static {p0, p1, p2, p3, p4}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->updateMode(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;Z)V

    return-void
.end method
