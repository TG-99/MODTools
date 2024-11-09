.class public final Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;
.super Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Controller;
.source ""

# interfaces
.implements Lmiui/systemui/controlcenter/panel/main/MainPanelContent;


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "UseCompatLoadingForDrawables"
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$DeviceControlEntryViewHolder;,
        Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$Companion;,
        Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$WhenMappings;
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
.field public static final Companion:Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$Companion;

.field public static final TAG:Ljava/lang/String; = "DeviceControlsEntryController"

.field public static final TYPE_DEVICE_CONTROLS:I = 0x28b8dd


# instance fields
.field public availableInKeyguard:Z

.field public availableOfSettings:Z

.field public final bgHandler:Landroid/os/Handler;

.field public final controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

.field public currentDCEntryInfo:Lmiui/systemui/devicecontrols/DCEntryInfo;

.field public final dcEntryInfoCallback:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Lmiui/systemui/devicecontrols/DCEntryInfo;",
            ">;"
        }
    .end annotation
.end field

.field public deviceControlListening:Z

.field public final deviceControlsPresenter:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lmiui/systemui/devicecontrols/DeviceControlsPresenter;",
            ">;"
        }
    .end annotation
.end field

.field public inKeyguard:Z

.field public final listItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;",
            ">;"
        }
    .end annotation
.end field

.field public final mainExecutor:Ljava/util/concurrent/Executor;

.field public final mainPanelContentDistributor:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;",
            ">;"
        }
    .end annotation
.end field

.field public final miLinkAvailableCallback:Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$miLinkAvailableCallback$1;

.field public final miLinkController:Lmiui/systemui/util/MiLinkController;

.field public final priority:I

.field public final rightOrLeft:Z

.field public final secondaryPanelRouter:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;",
            ">;"
        }
    .end annotation
.end field

.field public settingsObserver:Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$settingsObserver$1;

.field public final spanSize:I

.field public final statusBarStateChangeListener:Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$statusBarStateChangeListener$1;

.field public final statusBarStateController:Lcom/android/systemui/plugins/statusbar/StatusBarStateController;

.field public final type:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$Companion;-><init>(Lf/t/d/g;)V

    sput-object v0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->Companion:Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$Companion;

    return-void
.end method

.method public constructor <init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;Landroidx/lifecycle/Lifecycle;Landroid/os/Handler;Ljava/util/concurrent/Executor;Ld/a;Ljava/util/Optional;Lcom/android/systemui/plugins/statusbar/StatusBarStateController;Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;Ld/a;Lmiui/systemui/util/MiLinkController;)V
    .locals 1
    .param p1    # Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$WindowView;
        .end annotation
    .end param
    .param p2    # Landroidx/lifecycle/Lifecycle;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$ControlCenter;
        .end annotation
    .end param
    .param p3    # Landroid/os/Handler;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/Background;
        .end annotation
    .end param
    .param p4    # Ljava/util/concurrent/Executor;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/Main;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;",
            "Landroidx/lifecycle/Lifecycle;",
            "Landroid/os/Handler;",
            "Ljava/util/concurrent/Executor;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;",
            ">;",
            "Ljava/util/Optional<",
            "Lmiui/systemui/devicecontrols/DeviceControlsPresenter;",
            ">;",
            "Lcom/android/systemui/plugins/statusbar/StatusBarStateController;",
            "Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;",
            ">;",
            "Lmiui/systemui/util/MiLinkController;",
            ")V"
        }
    .end annotation

    const-string v0, "windowView"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lifecycle"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bgHandler"

    invoke-static {p3, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainExecutor"

    invoke-static {p4, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "secondaryPanelRouter"

    invoke-static {p5, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceControlsPresenter"

    invoke-static {p6, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "statusBarStateController"

    invoke-static {p7, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "controlCenterController"

    invoke-static {p8, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainPanelContentDistributor"

    invoke-static {p9, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "miLinkController"

    invoke-static {p10, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Controller;-><init>(Landroid/view/View;Landroidx/lifecycle/Lifecycle;)V

    iput-object p3, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->bgHandler:Landroid/os/Handler;

    iput-object p4, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->mainExecutor:Ljava/util/concurrent/Executor;

    iput-object p5, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->secondaryPanelRouter:Ld/a;

    iput-object p6, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->deviceControlsPresenter:Ljava/util/Optional;

    iput-object p7, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->statusBarStateController:Lcom/android/systemui/plugins/statusbar/StatusBarStateController;

    iput-object p8, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    iput-object p9, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->mainPanelContentDistributor:Ld/a;

    iput-object p10, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->miLinkController:Lmiui/systemui/util/MiLinkController;

    new-instance p1, Lmiui/systemui/devicecontrols/DCEntryInfo;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lmiui/systemui/devicecontrols/DCEntryInfo;-><init>(Z)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->currentDCEntryInfo:Lmiui/systemui/devicecontrols/DCEntryInfo;

    iput-boolean p2, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->availableInKeyguard:Z

    iput-boolean p2, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->availableOfSettings:Z

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->statusBarStateController:Lcom/android/systemui/plugins/statusbar/StatusBarStateController;

    invoke-static {p1}, Lmiui/systemui/util/CommonUtils;->isLocked(Lcom/android/systemui/plugins/statusbar/StatusBarStateController;)Z

    move-result p1

    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->inKeyguard:Z

    new-instance p1, Lh/a/e/a/d/i/b;

    invoke-direct {p1, p0}, Lh/a/e/a/d/i/b;-><init>(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->dcEntryInfoCallback:Ljava/util/function/Consumer;

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->bgHandler:Landroid/os/Handler;

    new-instance p3, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$settingsObserver$1;

    invoke-direct {p3, p0, p1}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$settingsObserver$1;-><init>(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;Landroid/os/Handler;)V

    iput-object p3, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->settingsObserver:Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$settingsObserver$1;

    new-instance p1, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$statusBarStateChangeListener$1;

    invoke-direct {p1, p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$statusBarStateChangeListener$1;-><init>(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->statusBarStateChangeListener:Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$statusBarStateChangeListener$1;

    new-instance p1, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$miLinkAvailableCallback$1;

    invoke-direct {p1, p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$miLinkAvailableCallback$1;-><init>(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->miLinkAvailableCallback:Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$miLinkAvailableCallback$1;

    new-array p1, p2, [Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;

    const/4 p2, 0x0

    aput-object p0, p1, p2

    invoke-static {p1}, Lf/o/k;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->listItems:Ljava/util/ArrayList;

    const/16 p1, 0x32

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->priority:I

    const p1, 0x28b8dd

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->type:I

    const/4 p1, 0x4

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->spanSize:I

    return-void
.end method

.method public static final _set_deviceControlListening_$lambda-1(ZLmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;Lmiui/systemui/devicecontrols/DeviceControlsPresenter;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "it"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->dcEntryInfoCallback:Ljava/util/function/Consumer;

    if-eqz p0, :cond_0

    invoke-interface {p2, p1}, Lmiui/systemui/devicecontrols/DeviceControlsPresenter;->addDCEntryInfoCallback(Ljava/util/function/Consumer;)V

    goto :goto_0

    :cond_0
    invoke-interface {p2, p1}, Lmiui/systemui/devicecontrols/DeviceControlsPresenter;->removeDCEntryInfoCallback(Ljava/util/function/Consumer;)V

    :goto_0
    invoke-interface {p2, p0}, Lmiui/systemui/devicecontrols/DeviceControlsPresenter;->setListening(Z)V

    return-void
.end method

.method public static final synthetic access$checkAvailable(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)Z
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->checkAvailable()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getContext(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)Landroid/content/Context;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getCurrentDCEntryInfo$p(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)Lmiui/systemui/devicecontrols/DCEntryInfo;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->currentDCEntryInfo:Lmiui/systemui/devicecontrols/DCEntryInfo;

    return-object p0
.end method

.method public static final synthetic access$getInKeyguard$p(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->inKeyguard:Z

    return p0
.end method

.method public static final synthetic access$getSecondaryPanelRouter$p(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)Ld/a;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->secondaryPanelRouter:Ld/a;

    return-object p0
.end method

.method public static final synthetic access$setDeviceControlListening(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->setDeviceControlListening(Z)V

    return-void
.end method

.method public static final synthetic access$setInKeyguard$p(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;Z)V
    .locals 0

    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->inKeyguard:Z

    return-void
.end method

.method public static final synthetic access$updateAvailableInKeyguard(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->updateAvailableInKeyguard()V

    return-void
.end method

.method public static final synthetic access$updateAvailableOfSettings(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->updateAvailableOfSettings()V

    return-void
.end method

.method private final checkAvailable()Z
    .locals 3

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    invoke-interface {v0}, Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;->isSuperPowerMode()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    sget-object v0, Lmiui/systemui/controlcenter/utils/ControlCenterControllerCompat;->INSTANCE:Lmiui/systemui/controlcenter/utils/ControlCenterControllerCompat;

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    invoke-virtual {v0, v2}, Lmiui/systemui/controlcenter/utils/ControlCenterControllerCompat;->getCurrentUserIdCompat(Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;)I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->availableOfSettings:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->availableInKeyguard:Z

    if-nez v0, :cond_1

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->inKeyguard:Z

    if-nez p0, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    :goto_0
    return v1
.end method

.method public static final dcEntryInfoCallback$lambda-0(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;Lmiui/systemui/devicecontrols/DCEntryInfo;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dcEntryInfo"

    invoke-static {p1, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->updateInfo(Lmiui/systemui/devicecontrols/DCEntryInfo;)V

    return-void
.end method

.method public static final onBindViewHolder$lambda-7(Landroid/view/View;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public static final onCreate$lambda-2(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;Lmiui/systemui/devicecontrols/DeviceControlsPresenter;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "it"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lmiui/systemui/controlcenter/utils/ControlCenterControllerCompat;->INSTANCE:Lmiui/systemui/controlcenter/utils/ControlCenterControllerCompat;

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    invoke-virtual {v0, p0}, Lmiui/systemui/controlcenter/utils/ControlCenterControllerCompat;->isGrayBlurDimCompat(Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;)Z

    move-result p0

    invoke-interface {p1, p0}, Lmiui/systemui/devicecontrols/DeviceControlsPresenter;->create(Z)V

    return-void
.end method

.method private final postNotifyChanged()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->mainExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Lh/a/e/a/d/i/f;

    invoke-direct {v1, p0}, Lh/a/e/a/d/i/f;-><init>(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static final postNotifyChanged$lambda-5(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)V
    .locals 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->mainPanelContentDistributor:Ld/a;

    invoke-interface {p0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;

    const-string v0, ""

    invoke-static {p0, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;->distributePanels$default(Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;ZILjava/lang/Object;)V

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;->handleNotifyChanged()V

    return-void
.end method

.method private final setDeviceControlListening(Z)V
    .locals 3

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->deviceControlListening:Z

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->deviceControlListening:Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->availableOfSettings:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->availableInKeyguard:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->inKeyguard:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->currentDCEntryInfo:Lmiui/systemui/devicecontrols/DCEntryInfo;

    invoke-virtual {v1}, Lmiui/systemui/devicecontrols/DCEntryInfo;->getAvailable()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DeviceControlsEntryController"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->postNotifyChanged()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->deviceControlsPresenter:Ljava/util/Optional;

    new-instance v1, Lh/a/e/a/d/i/a;

    invoke-direct {v1, p1, p0}, Lh/a/e/a/d/i/a;-><init>(ZLmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private final updateAvailableInKeyguard()V
    .locals 2

    sget-object v0, Lmiui/systemui/util/SmartDeviceUtils;->INSTANCE:Lmiui/systemui/util/SmartDeviceUtils;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmiui/systemui/util/SmartDeviceUtils;->isLockScreenDeviceControl(Landroid/content/Context;)Z

    move-result v0

    iget-boolean v1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->availableInKeyguard:Z

    if-eq v0, v1, :cond_0

    iput-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->availableInKeyguard:Z

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->checkAvailable()Z

    move-result v0

    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->setDeviceControlListening(Z)V

    :cond_0
    return-void
.end method

.method private final updateAvailableOfSettings()V
    .locals 2

    sget-object v0, Lmiui/systemui/util/SmartDeviceUtils;->INSTANCE:Lmiui/systemui/util/SmartDeviceUtils;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmiui/systemui/util/SmartDeviceUtils;->getSmartDeviceControl(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-boolean v1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->availableOfSettings:Z

    if-eq v0, v1, :cond_1

    iput-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->availableOfSettings:Z

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->checkAvailable()Z

    move-result v0

    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->setDeviceControlListening(Z)V

    :cond_1
    return-void
.end method

.method private final updateInfo(Lmiui/systemui/devicecontrols/DCEntryInfo;)V
    .locals 5

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->currentDCEntryInfo:Lmiui/systemui/devicecontrols/DCEntryInfo;

    invoke-virtual {v0}, Lmiui/systemui/devicecontrols/DCEntryInfo;->getAvailable()Z

    move-result v0

    invoke-virtual {p1}, Lmiui/systemui/devicecontrols/DCEntryInfo;->getAvailable()Z

    move-result v1

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->currentDCEntryInfo:Lmiui/systemui/devicecontrols/DCEntryInfo;

    invoke-virtual {v1}, Lmiui/systemui/devicecontrols/DCEntryInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {p1}, Lmiui/systemui/devicecontrols/DCEntryInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    invoke-static {v1, v3}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v1, v2

    iget-object v3, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->currentDCEntryInfo:Lmiui/systemui/devicecontrols/DCEntryInfo;

    invoke-virtual {v3}, Lmiui/systemui/devicecontrols/DCEntryInfo;->getAppLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lmiui/systemui/devicecontrols/DCEntryInfo;->getAppLabel()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    xor-int/2addr v2, v3

    if-nez v0, :cond_1

    if-nez v1, :cond_1

    if-eqz v2, :cond_2

    :cond_1
    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->currentDCEntryInfo:Lmiui/systemui/devicecontrols/DCEntryInfo;

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->mainExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Lh/a/e/a/d/i/c;

    invoke-direct {v1, v0, p0}, Lh/a/e/a/d/i/c;-><init>(ZLmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)V

    invoke-interface {p1, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_2
    return-void
.end method

.method public static final updateInfo$lambda-6(ZLmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    invoke-direct {p1}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->postNotifyChanged()V

    :cond_0
    invoke-virtual {p1}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->onBindViewHolder()V

    return-void
.end method


# virtual methods
.method public applyPayload(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->applyPayload(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Ljava/lang/Object;)V

    return-void
.end method

.method public available(Z)Z
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->checkAvailable()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->currentDCEntryInfo:Lmiui/systemui/devicecontrols/DCEntryInfo;

    invoke-virtual {p0}, Lmiui/systemui/devicecontrols/DCEntryInfo;->getAvailable()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public available(ZLmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;)Z
    .locals 1

    const-string v0, "mode"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->available(Z)Z

    move-result p0

    const/4 p1, 0x0

    const/4 v0, 0x1

    if-eqz p0, :cond_2

    sget-object p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$WhenMappings;->$EnumSwitchMapping$0:[I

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

.method public createViewHolder(Landroid/view/ViewGroup;I)Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;
    .locals 2

    const-string v0, "parent"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x28b8dd

    if-eq p2, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance p2, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$DeviceControlEntryViewHolder;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    sget v0, Lmiui/systemui/controlcenter/R$layout;->device_controls_entry:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    const-string p1, "from(context).inflate(R.\u2026ols_entry, parent, false)"

    invoke-static {p0, p1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p2, p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$DeviceControlEntryViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method public getListItems()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->listItems:Ljava/util/ArrayList;

    return-object p0
.end method

.method public bridge synthetic getListItems()Ljava/util/List;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->getListItems()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public getPriority()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->priority:I

    return p0
.end method

.method public getRightOrLeft()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->rightOrLeft:Z

    return p0
.end method

.method public getSpanSize()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->spanSize:I

    return p0
.end method

.method public getType()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->type:I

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

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$SimpleController;->getHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;

    move-result-object v0

    instance-of v1, v0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$DeviceControlEntryViewHolder;

    if-eqz v1, :cond_0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$DeviceControlEntryViewHolder;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->currentDCEntryInfo:Lmiui/systemui/devicecontrols/DCEntryInfo;

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$DeviceControlEntryViewHolder;->attachToDCEntryInfo(Lmiui/systemui/devicecontrols/DCEntryInfo;)V

    :goto_1
    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$SimpleController;->getHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    sget-object v1, Lmiui/systemui/util/OnClickListenerEx;->INSTANCE:Lmiui/systemui/util/OnClickListenerEx;

    new-instance v2, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$onBindViewHolder$1;

    invoke-direct {v2, p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$onBindViewHolder$1;-><init>(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)V

    invoke-virtual {v1, v0, v2}, Lmiui/systemui/util/OnClickListenerEx;->setOnClickListenerEx(Landroid/view/View;Lf/t/c/l;)V

    :goto_2
    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$SimpleController;->getHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;

    move-result-object p0

    if-nez p0, :cond_4

    goto :goto_3

    :cond_4
    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-nez p0, :cond_5

    goto :goto_3

    :cond_5
    sget-object v0, Lh/a/e/a/d/i/d;->a:Lh/a/e/a/d/i/d;

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :goto_3
    return-void
.end method

.method public onBindViewHolder(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V
    .locals 0
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onBindViewHolder(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V

    return-void
.end method

.method public onCreate()V
    .locals 4

    invoke-super {p0}, Lmiui/systemui/util/ViewController;->onCreate()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->deviceControlsPresenter:Ljava/util/Optional;

    new-instance v1, Lh/a/e/a/d/i/e;

    invoke-direct {v1, p0}, Lh/a/e/a/d/i/e;-><init>(Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->statusBarStateController:Lcom/android/systemui/plugins/statusbar/StatusBarStateController;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->statusBarStateChangeListener:Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$statusBarStateChangeListener$1;

    invoke-interface {v0, v1}, Lcom/android/systemui/plugins/statusbar/StatusBarStateController;->addCallback(Lcom/android/systemui/plugins/statusbar/StatusBarStateController$StateListener;)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lmiui/systemui/util/SmartDeviceUtils;->INSTANCE:Lmiui/systemui/util/SmartDeviceUtils;

    invoke-virtual {v1}, Lmiui/systemui/util/SmartDeviceUtils;->getURI_DEVICE_CONTROL()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->settingsObserver:Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$settingsObserver$1;

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    sget-object v1, Lmiui/systemui/util/SmartDeviceUtils;->INSTANCE:Lmiui/systemui/util/SmartDeviceUtils;

    invoke-virtual {v1}, Lmiui/systemui/util/SmartDeviceUtils;->getURI_LOCKSCREEN_DEVICE_CONTROL()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->settingsObserver:Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$settingsObserver$1;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->miLinkController:Lmiui/systemui/util/MiLinkController;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->miLinkAvailableCallback:Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$miLinkAvailableCallback$1;

    invoke-virtual {v0, v1}, Lmiui/systemui/util/MiLinkController;->addCallback(Lmiui/systemui/util/MiLinkController$Callback;)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->updateAvailableOfSettings()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->updateAvailableInKeyguard()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->checkAvailable()Z

    move-result v0

    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->setDeviceControlListening(Z)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->postNotifyChanged()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    invoke-super {p0}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;->onDestroy()V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->settingsObserver:Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$settingsObserver$1;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->statusBarStateController:Lcom/android/systemui/plugins/statusbar/StatusBarStateController;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->statusBarStateChangeListener:Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$statusBarStateChangeListener$1;

    invoke-interface {v0, v1}, Lcom/android/systemui/plugins/statusbar/StatusBarStateController;->removeCallback(Lcom/android/systemui/plugins/statusbar/StatusBarStateController$StateListener;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->miLinkController:Lmiui/systemui/util/MiLinkController;

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->miLinkAvailableCallback:Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController$miLinkAvailableCallback$1;

    invoke-virtual {v0, p0}, Lmiui/systemui/util/MiLinkController;->removeCallback(Lmiui/systemui/util/MiLinkController$Callback;)V

    return-void
.end method

.method public onExpandChange(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;F)V
    .locals 0

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onExpandChange(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;F)V

    return-void
.end method

.method public onResume()V
    .locals 4

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lmiui/systemui/controlcenter/events/ControlCenterEventTracker;->Companion:Lmiui/systemui/controlcenter/events/ControlCenterEventTracker$Companion;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x0

    iget-object v3, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->currentDCEntryInfo:Lmiui/systemui/devicecontrols/DCEntryInfo;

    invoke-virtual {v3}, Lmiui/systemui/devicecontrols/DCEntryInfo;->getAppLabel()Ljava/lang/String;

    move-result-object v3

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->currentDCEntryInfo:Lmiui/systemui/devicecontrols/DCEntryInfo;

    invoke-virtual {p0}, Lmiui/systemui/devicecontrols/DCEntryInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {v0, v1, v2, v3, p0}, Lmiui/systemui/controlcenter/events/ControlCenterEventTracker$Companion;->trackSmartHomeExposeEvent(IZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSpreadChange(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;FFFZ)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onSpreadChange(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;FFFZ)V

    return-void
.end method

.method public onUnbindViewHolder()V
    .locals 1

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$SimpleController;->getHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_0
    return-void
.end method

.method public onUnbindViewHolder(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V
    .locals 0
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onUnbindViewHolder(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V

    return-void
.end method

.method public onUserSwitched(I)V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->checkAvailable()Z

    move-result p1

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/devicecontrol/DeviceControlsEntryController;->setDeviceControlListening(Z)V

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
