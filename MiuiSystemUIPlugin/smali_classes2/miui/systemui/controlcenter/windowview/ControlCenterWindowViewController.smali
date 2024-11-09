.class public final Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;
.super Lmiui/systemui/util/ViewController;
.source ""

# interfaces
.implements Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterWindowView;
.implements Landroid/hardware/display/DisplayManager$DisplayListener;
.implements Lmiui/systemui/autodensity/AutoDensityController$OnDensityChangeListener;
.implements Lmiui/systemui/Dumpable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$OnUserUnlockedListener;,
        Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$Companion;,
        Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmiui/systemui/util/ViewController<",
        "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;",
        ">;",
        "Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterWindowView;",
        "Landroid/hardware/display/DisplayManager$DisplayListener;",
        "Lmiui/systemui/autodensity/AutoDensityController$OnDensityChangeListener;",
        "Lmiui/systemui/Dumpable;"
    }
.end annotation

.annotation runtime Lmiui/systemui/controlcenter/dagger/ControlCenterScope;
.end annotation


# static fields
.field public static final Companion:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$Companion;

.field public static final FOLD_SECOND_DISPLAY:I = 0x1

.field public static final LOW_GPU:Z = false

.field public static final REAR_DISPLAY:I = 0x2

.field public static final STATE_UNAVAILABLE:I = -0x1

.field public static final TAG:Ljava/lang/String; = "ControlCenterWindowViewController"

.field public static final VELOCITY_UNIT:I = 0x3e8


# instance fields
.field public final autoDensityController:Lmiui/systemui/autodensity/AutoDensityController;

.field public final bgExecutor:Ljava/util/concurrent/Executor;

.field public final blurController:Lmiui/systemui/controlcenter/windowview/BlurController;

.field public final boostSystemUIRunnable:Lf/t/c/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lf/t/c/a<",
            "Lf/n;",
            ">;"
        }
    .end annotation
.end field

.field public final broadcastDispatcher:Lmiui/systemui/broadcast/BroadcastDispatcher;

.field public final childControllers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lmiui/systemui/controlcenter/utils/ControlCenterViewController<",
            "*>;>;"
        }
    .end annotation
.end field

.field public configuration:Landroid/content/res/Configuration;

.field public final controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

.field public final controlCenterEventTracker:Lmiui/systemui/controlcenter/events/ControlCenterEventTracker;

.field public final customizePanelController:Lmiui/systemui/controlcenter/panel/customize/CustomizePanelController;

.field public final detailPanelController:Lmiui/systemui/controlcenter/panel/detail/DetailPanelController;

.field public final displayManager:Landroid/hardware/display/DisplayManager;

.field public final expandController:Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;

.field public final expandListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterWindowView$OnExpandChangeListener;",
            ">;>;"
        }
    .end annotation
.end field

.field public expandState:I

.field public final gestureDispatcher:Lmiui/systemui/controlcenter/windowview/GestureDispatcher;

.field public final lifecycle:Landroidx/lifecycle/Lifecycle;

.field public final lifecycleObserver:Landroidx/lifecycle/LifecycleEventObserver;

.field public final mainHandler:Landroid/os/Handler;

.field public final mainPanelController:Lmiui/systemui/controlcenter/panel/main/MainPanelController;

.field public maxVelocity:F

.field public final onScreenshotListener:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$onScreenshotListener$1;

.field public rawScreenHeight:I

.field public rawScreenWidth:I

.field public screenHeight:I

.field public screenWidth:I

.field public final screenshot:Lmiui/systemui/controlcenter/windowview/ControlCenterScreenshot;

.field public final secondaryPanelRouter:Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;

.field public final statusBarStateController:Lcom/android/systemui/plugins/statusbar/StatusBarStateController;

.field public touchSlop:I

.field public final transparentEdgeController:Lmiui/systemui/controlcenter/windowview/TransparentEdgeController;

.field public final userManager:Landroid/os/UserManager;

.field public final userTracker:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userTracker$1;

.field public final userUnlockReceiver:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userUnlockReceiver$1;

.field public userUnlocked:Z

.field public final userUnlockedListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$OnUserUnlockedListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$Companion;-><init>(Lf/t/d/g;)V

    sput-object v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->Companion:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$Companion;

    return-void
.end method

.method public constructor <init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;Landroidx/lifecycle/Lifecycle;Lmiui/systemui/broadcast/BroadcastDispatcher;Ljava/util/concurrent/Executor;Landroid/os/Handler;Lmiui/systemui/controlcenter/windowview/ControlCenterScreenshot;Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;Lmiui/systemui/controlcenter/windowview/TransparentEdgeController;Lmiui/systemui/controlcenter/panel/main/MainPanelController;Lmiui/systemui/controlcenter/windowview/BlurController;Lmiui/systemui/controlcenter/windowview/GestureDispatcher;Lmiui/systemui/controlcenter/panel/customize/CustomizePanelController;Lmiui/systemui/controlcenter/panel/detail/DetailPanelController;Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;Landroid/os/UserManager;Lcom/android/systemui/plugins/statusbar/StatusBarStateController;Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;Lmiui/systemui/autodensity/AutoDensityController;Lmiui/systemui/controlcenter/events/ControlCenterEventTracker;)V
    .locals 16
    .param p2    # Landroidx/lifecycle/Lifecycle;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$ControlCenter;
        .end annotation
    .end param
    .param p4    # Ljava/util/concurrent/Executor;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/Background;
        .end annotation
    .end param
    .param p5    # Landroid/os/Handler;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/Main;
        .end annotation
    .end param

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    move-object/from16 v14, p14

    move-object/from16 v15, p15

    move-object/from16 v0, p16

    const-string v0, "view"

    invoke-static {v1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lifecycle"

    invoke-static {v2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "broadcastDispatcher"

    invoke-static {v3, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bgExecutor"

    invoke-static {v4, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainHandler"

    invoke-static {v5, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenshot"

    invoke-static {v6, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "expandController"

    invoke-static {v7, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transparentEdgeController"

    invoke-static {v8, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainPanelController"

    invoke-static {v9, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "blurController"

    invoke-static {v10, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gestureDispatcher"

    invoke-static {v11, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "customizePanelController"

    invoke-static {v12, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "detailPanelController"

    invoke-static {v13, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "secondaryPanelRouter"

    invoke-static {v14, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "userManager"

    invoke-static {v15, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "statusBarStateController"

    move-object/from16 v1, p16

    invoke-static {v1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "controlCenterController"

    move-object/from16 v1, p17

    invoke-static {v1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "autoDensityController"

    move-object/from16 v1, p18

    invoke-static {v1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "controlCenterEventTracker"

    move-object/from16 v1, p19

    invoke-static {v1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p1}, Lmiui/systemui/util/ViewController;-><init>(Landroid/view/View;)V

    move-object/from16 v0, p0

    move-object/from16 v1, p16

    iput-object v2, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->lifecycle:Landroidx/lifecycle/Lifecycle;

    iput-object v3, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->broadcastDispatcher:Lmiui/systemui/broadcast/BroadcastDispatcher;

    iput-object v4, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->bgExecutor:Ljava/util/concurrent/Executor;

    iput-object v5, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->mainHandler:Landroid/os/Handler;

    iput-object v6, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->screenshot:Lmiui/systemui/controlcenter/windowview/ControlCenterScreenshot;

    iput-object v7, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandController:Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;

    iput-object v8, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->transparentEdgeController:Lmiui/systemui/controlcenter/windowview/TransparentEdgeController;

    iput-object v9, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->mainPanelController:Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    iput-object v10, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->blurController:Lmiui/systemui/controlcenter/windowview/BlurController;

    iput-object v11, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->gestureDispatcher:Lmiui/systemui/controlcenter/windowview/GestureDispatcher;

    iput-object v12, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->customizePanelController:Lmiui/systemui/controlcenter/panel/customize/CustomizePanelController;

    iput-object v13, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->detailPanelController:Lmiui/systemui/controlcenter/panel/detail/DetailPanelController;

    iput-object v14, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->secondaryPanelRouter:Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;

    iput-object v15, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userManager:Landroid/os/UserManager;

    iput-object v1, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->statusBarStateController:Lcom/android/systemui/plugins/statusbar/StatusBarStateController;

    move-object/from16 v1, p17

    move-object/from16 v2, p18

    iput-object v1, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    iput-object v2, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->autoDensityController:Lmiui/systemui/autodensity/AutoDensityController;

    move-object/from16 v1, p19

    iput-object v1, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->controlCenterEventTracker:Lmiui/systemui/controlcenter/events/ControlCenterEventTracker;

    const/16 v1, 0xa

    new-array v1, v1, [Lmiui/systemui/controlcenter/utils/ControlCenterViewController;

    iget-object v2, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->controlCenterEventTracker:Lmiui/systemui/controlcenter/events/ControlCenterEventTracker;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->screenshot:Lmiui/systemui/controlcenter/windowview/ControlCenterScreenshot;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iget-object v2, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandController:Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    iget-object v2, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->transparentEdgeController:Lmiui/systemui/controlcenter/windowview/TransparentEdgeController;

    const/4 v3, 0x3

    aput-object v2, v1, v3

    iget-object v2, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->mainPanelController:Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    const/4 v3, 0x4

    aput-object v2, v1, v3

    iget-object v2, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->blurController:Lmiui/systemui/controlcenter/windowview/BlurController;

    const/4 v3, 0x5

    aput-object v2, v1, v3

    iget-object v2, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->gestureDispatcher:Lmiui/systemui/controlcenter/windowview/GestureDispatcher;

    const/4 v3, 0x6

    aput-object v2, v1, v3

    iget-object v2, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->customizePanelController:Lmiui/systemui/controlcenter/panel/customize/CustomizePanelController;

    const/4 v3, 0x7

    aput-object v2, v1, v3

    iget-object v2, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->detailPanelController:Lmiui/systemui/controlcenter/panel/detail/DetailPanelController;

    const/16 v3, 0x8

    aput-object v2, v1, v3

    iget-object v2, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->secondaryPanelRouter:Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;

    const/16 v3, 0x9

    aput-object v2, v1, v3

    invoke-static {v1}, Lf/o/k;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->childControllers:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandListeners:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userUnlockedListeners:Ljava/util/ArrayList;

    invoke-virtual/range {p0 .. p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/display/DisplayManager;

    iput-object v1, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->displayManager:Landroid/hardware/display/DisplayManager;

    iget-object v1, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->broadcastDispatcher:Lmiui/systemui/broadcast/BroadcastDispatcher;

    new-instance v2, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userTracker$1;

    invoke-direct {v2, v1}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userTracker$1;-><init>(Lmiui/systemui/broadcast/BroadcastDispatcher;)V

    iput-object v2, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userTracker:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userTracker$1;

    new-instance v1, Lh/a/e/e/k;

    move-object/from16 v2, p1

    invoke-direct {v1, v0, v2}, Lh/a/e/e/k;-><init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;)V

    iput-object v1, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->lifecycleObserver:Landroidx/lifecycle/LifecycleEventObserver;

    new-instance v1, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$boostSystemUIRunnable$1;

    invoke-direct {v1, v0, v2}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$boostSystemUIRunnable$1;-><init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;)V

    iput-object v1, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->boostSystemUIRunnable:Lf/t/c/a;

    new-instance v1, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$onScreenshotListener$1;

    invoke-direct {v1, v0, v2}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$onScreenshotListener$1;-><init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;)V

    iput-object v1, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->onScreenshotListener:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$onScreenshotListener$1;

    new-instance v1, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userUnlockReceiver$1;

    invoke-direct {v1, v0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userUnlockReceiver$1;-><init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)V

    iput-object v1, v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userUnlockReceiver:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userUnlockReceiver$1;

    return-void
.end method

.method public static final synthetic access$getControlCenterController$p(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    return-object p0
.end method

.method public static final synthetic access$getLifecycle$p(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)Landroidx/lifecycle/Lifecycle;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->lifecycle:Landroidx/lifecycle/Lifecycle;

    return-object p0
.end method

.method public static final synthetic access$getMainHandler$p(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public static final synthetic access$getUserUnlockedListeners$p(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userUnlockedListeners:Ljava/util/ArrayList;

    return-object p0
.end method

.method public static final synthetic access$setUserUnlocked$p(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;Z)V
    .locals 0

    iput-boolean p1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userUnlocked:Z

    return-void
.end method

.method private final checkUserUnlocked()V
    .locals 2

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userUnlocked:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->bgExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Lh/a/e/e/d;

    invoke-direct {v1, p0}, Lh/a/e/e/d;-><init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public static final checkUserUnlocked$lambda-15(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userManager:Landroid/os/UserManager;

    invoke-virtual {v0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lh/a/e/e/c;

    invoke-direct {v1, p0}, Lh/a/e/e/c;-><init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public static final checkUserUnlocked$lambda-15$lambda-14(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userUnlocked:Z

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userUnlockedListeners:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$OnUserUnlockedListener;

    invoke-interface {v0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$OnUserUnlockedListener;->onUserUnlocked()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final getThemeRes()I
    .locals 1

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lmiui/systemui/controlcenter/utils/ControlCenterUtils;->getBackgroundBlurOpenedInDefaultTheme(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget p0, Lmiui/systemui/controlcenter/R$style;->ControlCenter_Blend:I

    goto :goto_1

    :cond_0
    sget-object v0, Lmiui/systemui/controlcenter/utils/ControlCenterControllerCompat;->INSTANCE:Lmiui/systemui/controlcenter/utils/ControlCenterControllerCompat;

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    invoke-virtual {v0, p0}, Lmiui/systemui/controlcenter/utils/ControlCenterControllerCompat;->isGrayBlurDimCompat(Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;)Z

    move-result p0

    if-nez p0, :cond_2

    sget-object p0, Lmiui/systemui/util/ThemeUtils;->INSTANCE:Lmiui/systemui/util/ThemeUtils;

    invoke-virtual {p0}, Lmiui/systemui/util/ThemeUtils;->getDefaultPluginTheme()Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    sget p0, Lmiui/systemui/controlcenter/R$style;->ControlCenter_Legacy:I

    goto :goto_1

    :cond_2
    :goto_0
    sget p0, Lmiui/systemui/controlcenter/R$style;->ControlCenter:I

    :goto_1
    return p0
.end method

.method public static final lifecycleObserver$lambda-9(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V
    .locals 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$view"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$noName_0"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "event"

    invoke-static {p3, p2}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p2, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result p3

    aget p2, p2, p3

    const/4 p3, 0x0

    const/4 v0, 0x1

    if-eq p2, v0, :cond_9

    const/4 v1, 0x2

    if-eq p2, v1, :cond_5

    const/4 v1, 0x3

    if-eq p2, v1, :cond_4

    const/4 v1, 0x4

    if-eq p2, v1, :cond_2

    const/4 p1, 0x5

    if-eq p2, p1, :cond_0

    goto/16 :goto_7

    :cond_0
    invoke-virtual {p0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->onDestroy()V

    iget-object p1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->childControllers:Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;

    invoke-virtual {p2}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;->dispatchDestroy()V

    goto :goto_0

    :cond_1
    invoke-direct {p0, p3}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->notifyExpandChanged(I)V

    goto/16 :goto_7

    :cond_2
    iget-object p2, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->childControllers:Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;

    invoke-virtual {v1}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;->dispatchStop()V

    goto :goto_1

    :cond_3
    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->suppressLayout(Z)V

    iget-object p2, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->boostSystemUIRunnable:Lf/t/c/a;

    new-instance v0, Lh/a/e/e/l;

    invoke-direct {v0, p2}, Lh/a/e/e/l;-><init>(Lf/t/c/a;)V

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object p1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    invoke-interface {p1}, Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;->trimMemory()V

    invoke-direct {p0, p3}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->notifyExpandChanged(I)V

    invoke-direct {p0, p3}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->sendStateChangedBroadcast(Z)V

    goto/16 :goto_7

    :cond_4
    invoke-direct {p0, v1}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->notifyExpandChanged(I)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->childControllers:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;

    invoke-virtual {p1}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;->dispatchPause()V

    goto :goto_2

    :cond_5
    iget-object p2, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->childControllers:Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_6

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;

    invoke-virtual {p3}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;->dispatchResume()V

    goto :goto_3

    :cond_6
    iget-object p2, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->boostSystemUIRunnable:Lf/t/c/a;

    new-instance p3, Lh/a/e/e/i;

    invoke-direct {p3, p2}, Lh/a/e/e/i;-><init>(Lf/t/c/a;)V

    invoke-virtual {p1, p3}, Landroid/widget/FrameLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-direct {p0, v1}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->notifyExpandChanged(I)V

    iget-object p1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    invoke-interface {p1}, Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;->isNCSwitching()Z

    move-result p1

    if-eqz p1, :cond_7

    sget-object p1, Lmiui/systemui/controlcenter/events/ControlCenterEventTracker;->Companion:Lmiui/systemui/controlcenter/events/ControlCenterEventTracker$Companion;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget p2, p2, Landroid/content/res/Configuration;->orientation:I

    const-string p3, "\u901a\u77e5\u4e2d\u5fc3\u5207\u6362"

    :goto_4
    invoke-virtual {p1, p2, p3}, Lmiui/systemui/controlcenter/events/ControlCenterEventTracker$Companion;->trackControlCenterOpenEvent(ILjava/lang/String;)V

    goto :goto_5

    :cond_7
    iget-object p1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->statusBarStateController:Lcom/android/systemui/plugins/statusbar/StatusBarStateController;

    invoke-interface {p1}, Lcom/android/systemui/plugins/statusbar/StatusBarStateController;->getState()I

    move-result p1

    if-eqz p1, :cond_8

    sget-object p1, Lmiui/systemui/controlcenter/events/ControlCenterEventTracker;->Companion:Lmiui/systemui/controlcenter/events/ControlCenterEventTracker$Companion;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget p2, p2, Landroid/content/res/Configuration;->orientation:I

    const-string p3, "\u9501\u5c4f\u4e0b\u62c9"

    goto :goto_4

    :cond_8
    sget-object p1, Lmiui/systemui/controlcenter/events/ControlCenterEventTracker;->Companion:Lmiui/systemui/controlcenter/events/ControlCenterEventTracker$Companion;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget p2, p2, Landroid/content/res/Configuration;->orientation:I

    const-string p3, "\u975e\u9501\u5c4f\u4e0b\u62c9"

    goto :goto_4

    :goto_5
    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->sendStateChangedBroadcast(Z)V

    goto :goto_7

    :cond_9
    iget-object p2, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->boostSystemUIRunnable:Lf/t/c/a;

    invoke-interface {p2}, Lf/t/c/a;->invoke()Ljava/lang/Object;

    invoke-virtual {p1, p3}, Landroid/widget/FrameLayout;->suppressLayout(Z)V

    iget-object p2, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->childControllers:Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_6
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;

    invoke-virtual {p3}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;->dispatchStart()V

    goto :goto_6

    :cond_a
    iget-object p2, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->boostSystemUIRunnable:Lf/t/c/a;

    new-instance p3, Lh/a/e/e/b;

    invoke-direct {p3, p2}, Lh/a/e/e/b;-><init>(Lf/t/c/a;)V

    invoke-virtual {p1, p3}, Landroid/widget/FrameLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object p2, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->boostSystemUIRunnable:Lf/t/c/a;

    new-instance p3, Lh/a/e/e/g;

    invoke-direct {p3, p2}, Lh/a/e/e/g;-><init>(Lf/t/c/a;)V

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, p3, v1, v2}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->notifyExpandChanged(I)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->checkUserUnlocked()V

    :cond_b
    :goto_7
    return-void
.end method

.method public static final lifecycleObserver$lambda-9$lambda-1(Lf/t/c/a;)V
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Lf/t/c/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public static final lifecycleObserver$lambda-9$lambda-2(Lf/t/c/a;)V
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Lf/t/c/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public static final lifecycleObserver$lambda-9$lambda-4(Lf/t/c/a;)V
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Lf/t/c/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public static final lifecycleObserver$lambda-9$lambda-7(Lf/t/c/a;)V
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Lf/t/c/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final notifyExpandChanged(I)V
    .locals 2

    iget v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandState:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "expand state changed from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ControlCenterWindowViewController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iput p1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandState:I

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandListeners:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-string v0, "expandListeners.iterator()"

    invoke-static {p0, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterWindowView$OnExpandChangeListener;

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x3

    if-nez p1, :cond_3

    invoke-interface {v0, v1}, Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterWindowView$OnExpandChangeListener;->onExpandChanged(I)V

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterWindowView$OnExpandChangeListener;->onExpandChanged(I)V

    goto :goto_0

    :cond_3
    if-eq p1, v1, :cond_1

    invoke-interface {v0, p1}, Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterWindowView$OnExpandChangeListener;->onExpandChanged(I)V

    goto :goto_0

    :cond_4
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_5
    return-void
.end method

.method public static final onCreate$lambda-11(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userTracker:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userTracker$1;

    invoke-virtual {p0}, Lmiui/systemui/settings/CurrentUserTracker;->startTracking()V

    return-void
.end method

.method public static final onCreate$lambda-12(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;Landroid/view/View;)V
    .locals 3

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->lifecycle:Landroidx/lifecycle/Lifecycle;

    invoke-virtual {p1}, Landroidx/lifecycle/Lifecycle;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object p1

    sget-object v0, Landroidx/lifecycle/Lifecycle$State;->RESUMED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->secondaryPanelRouter:Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {p1, v0, v2, v1}, Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;->isInMainPanel$default(Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->mainPanelController:Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->exit()V

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandController:Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;

    invoke-virtual {p0, v2, v2}, Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;->hidePanel(ZZ)V

    :goto_0
    return-void
.end method

.method public static final onDestroy$lambda-16(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userTracker:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userTracker$1;

    invoke-virtual {p0}, Lmiui/systemui/settings/CurrentUserTracker;->stopTracking()V

    return-void
.end method

.method static synthetic refreshControlCenter()V
    .locals 4

    const-string v0, "use_control_panel"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;I)I

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Landroid/preference/SettingsHelper;->putIntinSettings(Ljava/lang/String;I)V

    const/4 v3, 0x0

    const v2, 0x200

    int-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Landroid/preference/SettingsHelper;->putIntinSettings(Ljava/lang/String;I)V

    return-void
.end method

.method private final sendStateChangedBroadcast(Z)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "MissingPermission"
        }
    .end annotation

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p0

    new-instance v0, Landroid/content/Intent;

    const-string v1, "miui.systemui.controlcenter.STATE_CHANGED_ACTION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "expand"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    sget-object v0, Landroid/os/UserHandle;->OWNER:Landroid/os/UserHandle;

    const-string v1, "miui.systemui.permission.CONTROL_CENTER_STATE"

    invoke-virtual {p0, p1, v0, v1}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    return-void
.end method

.method private final updateBackgroundBlurMode()V
    .locals 2

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lmiui/systemui/controlcenter/utils/ControlCenterUtils;->getBackgroundBlurOpenedInDefaultTheme(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-static {v0, v1}, Lmiui/systemui/util/MiBlurCompat;->setPassWindowBlurEnabledCompat(Landroid/view/View;Z)Z

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lmiui/systemui/util/MiBlurCompat;->setMiBackgroundBlurModeCompat(Landroid/view/View;I)Z

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v1}, Lmiui/systemui/util/MiBlurCompat;->setMiViewBlurModeCompat(Landroid/view/View;I)V

    return-void
.end method

.method private final updatePanelContentDescription()V
    .locals 2

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lmiui/systemui/controlcenter/R$string;->qs_control_header_tiles_title:I

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setAccessibilityPaneTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private final updateResources()V
    .locals 3

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget v0, v0, Landroid/content/res/Configuration;->screenLayout:I

    sget-object v1, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    and-int/lit8 v0, v0, 0xf

    const/4 v2, 0x3

    if-lt v0, v2, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Lmiui/systemui/util/CommonUtils;->setUSING_LARGE_SCREEN(Z)V

    sget-object v0, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {v0}, Lmiui/systemui/util/CommonUtils;->getUSING_LARGE_SCREEN()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "using Large Screen: "

    invoke-static {v1, v0}, Lf/t/d/l;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "CommonUtils"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->maxVelocity:F

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    invoke-virtual {p0, v0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->setTouchSlop(I)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->updateScreenHeight()V

    return-void
.end method

.method private final updateScreenHeight()V
    .locals 3

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->displayManager:Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget v0, v1, Landroid/graphics/Point;->x:I

    iget v2, v1, Landroid/graphics/Point;->y:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->rawScreenWidth:I

    iget v0, v1, Landroid/graphics/Point;->x:I

    iget v2, v1, Landroid/graphics/Point;->y:I

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->rawScreenHeight:I

    iget v0, v1, Landroid/graphics/Point;->x:I

    iput v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->screenWidth:I

    iget v0, v1, Landroid/graphics/Point;->y:I

    iput v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->screenHeight:I

    return-void
.end method


# virtual methods
.method public addOnExpandChangeListener(Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterWindowView$OnExpandChangeListener;)V
    .locals 3

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v1, "expandListeners.iterator()"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterWindowView$OnExpandChangeListener;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    if-ne v2, p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_3
    if-nez v1, :cond_4

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandListeners:Ljava/util/ArrayList;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    return-void
.end method

.method public final addOnUserUnlockedListener(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$OnUserUnlockedListener;)V
    .locals 1

    const-string v0, "listener"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userUnlockedListeners:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public asView()Landroid/view/View;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public destroy()V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "destroy window view "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " caused by removed by window manager."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ControlCenterWindowViewController"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;->destroy()V

    return-void
.end method

.method public final dispatchDump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 1

    const-string v0, "pw"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "args"

    invoke-static {p3, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->childControllers:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;

    invoke-virtual {v0, p1, p2, p3}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 0

    const-string p0, "pw"

    invoke-static {p2, p0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "args"

    invoke-static {p3, p0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final getBlurController()Lmiui/systemui/controlcenter/windowview/BlurController;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->blurController:Lmiui/systemui/controlcenter/windowview/BlurController;

    return-object p0
.end method

.method public final getCurrentUserId()I
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userTracker:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userTracker$1;

    invoke-virtual {p0}, Lmiui/systemui/settings/CurrentUserTracker;->getCurrentUserId()I

    move-result p0

    return p0
.end method

.method public final getCustomizePanelController()Lmiui/systemui/controlcenter/panel/customize/CustomizePanelController;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->customizePanelController:Lmiui/systemui/controlcenter/panel/customize/CustomizePanelController;

    return-object p0
.end method

.method public final getDetailPanelController()Lmiui/systemui/controlcenter/panel/detail/DetailPanelController;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->detailPanelController:Lmiui/systemui/controlcenter/panel/detail/DetailPanelController;

    return-object p0
.end method

.method public final getExpandController()Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandController:Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;

    return-object p0
.end method

.method public getExpandState()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandState:I

    return p0
.end method

.method public final getGestureDispatcher()Lmiui/systemui/controlcenter/windowview/GestureDispatcher;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->gestureDispatcher:Lmiui/systemui/controlcenter/windowview/GestureDispatcher;

    return-object p0
.end method

.method public final getLifecycle()Landroidx/lifecycle/Lifecycle;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->lifecycle:Landroidx/lifecycle/Lifecycle;

    return-object p0
.end method

.method public final getMainPanelController()Lmiui/systemui/controlcenter/panel/main/MainPanelController;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->mainPanelController:Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    return-object p0
.end method

.method public final getMaxVelocity()F
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->maxVelocity:F

    return p0
.end method

.method public final getRawScreenHeight()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->rawScreenHeight:I

    return p0
.end method

.method public final getRawScreenWidth()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->rawScreenWidth:I

    return p0
.end method

.method public final getScreenHeight()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->screenHeight:I

    return p0
.end method

.method public final getScreenWidth()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->screenWidth:I

    return p0
.end method

.method public final getScreenshot()Lmiui/systemui/controlcenter/windowview/ControlCenterScreenshot;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->screenshot:Lmiui/systemui/controlcenter/windowview/ControlCenterScreenshot;

    return-object p0
.end method

.method public final getSecondaryPanelRouter()Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->secondaryPanelRouter:Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;

    return-object p0
.end method

.method public getThemeBackgroundView()Landroid/view/View;
    .locals 1

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;

    sget v0, Lmiui/systemui/controlcenter/R$id;->theme_background:I

    invoke-virtual {p0, v0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;->_$_findCachedViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lmiui/systemui/widget/View;

    return-object p0
.end method

.method public final getTouchSlop()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->touchSlop:I

    return p0
.end method

.method public final getTransparentEdgeController()Lmiui/systemui/controlcenter/windowview/TransparentEdgeController;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->transparentEdgeController:Lmiui/systemui/controlcenter/windowview/TransparentEdgeController;

    return-object p0
.end method

.method public final getUserUnlocked()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userUnlocked:Z

    return p0
.end method

.method public goneWhenCollapsed()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public handleMotionEvent(Landroid/view/MotionEvent;Z)Z
    .locals 1

    if-nez p2, :cond_0

    const-string p2, "ControlCenterWindowViewController"

    const-string v0, "all events should be external, received a external false event."

    invoke-static {p2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;->handleMotionEvent(Landroid/view/MotionEvent;Z)Z

    move-result p0

    return p0
.end method

.method public hidePanel(ZZ)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hidePanel "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ControlCenterWindowViewController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandController:Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;

    invoke-virtual {p0, p1, p2}, Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;->hidePanel(ZZ)V

    return-void
.end method

.method public init()V
    .locals 1

    invoke-super {p0}, Lmiui/systemui/util/ViewController;->init()V

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->childControllers:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;->dispatchCreate()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final isCollapsed()Z
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandState:I

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final onApplyWindowInsets(Landroid/view/WindowInsets;)V
    .locals 1

    const-string v0, "insets"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->childControllers:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;->dispatchApplyWindowInsets(Landroid/view/WindowInsets;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 4

    invoke-direct {p0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->updateResources()V

    if-nez p1, :cond_0

    return-void

    :cond_0
    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    iget-object v1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->configuration:Landroid/content/res/Configuration;

    const/4 v2, 0x0

    if-eqz v1, :cond_7

    invoke-virtual {v0, v1, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->update(Landroid/content/res/Configuration;Landroid/content/res/Configuration;)I

    move-result p1

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ContextThemeWrapper;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/view/ContextThemeWrapper;

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-direct {p0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->getThemeRes()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/ContextThemeWrapper;->getThemeResId()I

    move-result v3

    if-eq v3, v1, :cond_3

    invoke-virtual {v0, v2}, Landroid/view/ContextThemeWrapper;->setTheme(Landroid/content/res/Resources$Theme;)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->getThemeRes()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/ContextThemeWrapper;->setTheme(I)V

    :cond_3
    :goto_1
    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->childControllers:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;

    invoke-virtual {v1, p1}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;->dispatchConfigurationChanged(I)V

    goto :goto_2

    :cond_4
    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->textsChanged(I)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->updatePanelContentDescription()V

    :cond_5
    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->blurChanged(I)Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-direct {p0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->updateBackgroundBlurMode()V

    :cond_6
    return-void

    :cond_7
    const-string p0, "configuration"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;Z)V
    .locals 0

    const-string p2, "config"

    invoke-static {p1, p2}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onCreate()V
    .locals 9

    new-instance v0, Landroid/content/res/Configuration;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->configuration:Landroid/content/res/Configuration;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->getThemeRes()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->setTheme(I)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->updateResources()V

    new-instance v4, Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.USER_UNLOCKED"

    invoke-direct {v4, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v0, "my.intent.action.REFRESH_PLUGIN"

    invoke-virtual {v4, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v2, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->broadcastDispatcher:Lmiui/systemui/broadcast/BroadcastDispatcher;

    iget-object v3, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userUnlockReceiver:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userUnlockReceiver$1;

    iget-object v5, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->bgExecutor:Ljava/util/concurrent/Executor;

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x0

    invoke-static/range {v2 .. v8}, Lmiui/systemui/broadcast/BroadcastDispatcher;->registerReceiver$default(Lmiui/systemui/broadcast/BroadcastDispatcher;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/util/concurrent/Executor;Landroid/os/UserHandle;ILjava/lang/Object;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->bgExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Lh/a/e/e/n;

    invoke-direct {v1, p0}, Lh/a/e/e/n;-><init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->checkUserUnlocked()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->lifecycle:Landroidx/lifecycle/Lifecycle;

    iget-object v1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->lifecycleObserver:Landroidx/lifecycle/LifecycleEventObserver;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->displayManager:Landroid/hardware/display/DisplayManager;

    iget-object v1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->screenshot:Lmiui/systemui/controlcenter/windowview/ControlCenterScreenshot;

    iget-object v1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->onScreenshotListener:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$onScreenshotListener$1;

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/windowview/ControlCenterScreenshot;->addOnScreenshotListener(Lmiui/systemui/controlcenter/windowview/ControlCenterScreenshot$OnScreenshotListener;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->autoDensityController:Lmiui/systemui/autodensity/AutoDensityController;

    invoke-interface {v0, p0}, Lmiui/systemui/autodensity/AutoDensityController;->addOnDensityChangeListener(Lmiui/systemui/autodensity/AutoDensityController$OnDensityChangeListener;)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;

    new-instance v1, Lh/a/e/e/j;

    invoke-direct {v1, p0}, Lh/a/e/e/j;-><init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->updatePanelContentDescription()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->updateBackgroundBlurMode()V

    return-void
.end method

.method public final onDestroy()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->autoDensityController:Lmiui/systemui/autodensity/AutoDensityController;

    invoke-interface {v0, p0}, Lmiui/systemui/autodensity/AutoDensityController;->removeOnDensityChangeListener(Lmiui/systemui/autodensity/AutoDensityController$OnDensityChangeListener;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->lifecycle:Landroidx/lifecycle/Lifecycle;

    iget-object v1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->lifecycleObserver:Landroidx/lifecycle/LifecycleEventObserver;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/Lifecycle;->removeObserver(Landroidx/lifecycle/LifecycleObserver;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->bgExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Lh/a/e/e/h;

    invoke-direct {v1, p0}, Lh/a/e/e/h;-><init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->displayManager:Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, p0}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->screenshot:Lmiui/systemui/controlcenter/windowview/ControlCenterScreenshot;

    iget-object v1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->onScreenshotListener:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$onScreenshotListener$1;

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/windowview/ControlCenterScreenshot;->removeOnScreenshotListener(Lmiui/systemui/controlcenter/windowview/ControlCenterScreenshot$OnScreenshotListener;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->broadcastDispatcher:Lmiui/systemui/broadcast/BroadcastDispatcher;

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userUnlockReceiver:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userUnlockReceiver$1;

    invoke-virtual {v0, p0}, Lmiui/systemui/broadcast/BroadcastDispatcher;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public onDisplayAdded(I)V
    .locals 0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "on display added "

    invoke-static {p1, p0}, Lf/t/d/l;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "ControlCenterWindowViewController"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDisplayChanged(I)V
    .locals 2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "on display changed "

    invoke-static {v1, v0}, Lf/t/d/l;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ControlCenterWindowViewController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    sget-object p1, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {p1}, Lmiui/systemui/util/CommonUtils;->getIS_FOLD()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandController:Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;

    const/4 p1, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v1, v1, p1, v0}, Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;->hidePanel$default(Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;ZZILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onDisplayRemoved(I)V
    .locals 0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "on display removed "

    invoke-static {p1, p0}, Lf/t/d/l;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "ControlCenterWindowViewController"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onUserSwitched(I)V
    .locals 1

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getInited()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->childControllers:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;->dispatchUserSwitched(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public recreateOnConfigChanged()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public refreshAllTiles()V
    .locals 0

    return-void
.end method

.method public removeOnExpandChangeListener(Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterWindowView$OnExpandChangeListener;)V
    .locals 1

    if-nez p1, :cond_0

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandListeners:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    goto :goto_1

    :cond_0
    const/4 v0, 0x3

    invoke-interface {p1, v0}, Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterWindowView$OnExpandChangeListener;->onExpandChanged(I)V

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterWindowView$OnExpandChangeListener;->onExpandChanged(I)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandListeners:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-string v0, "expandListeners.iterator()"

    invoke-static {p0, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterWindowView$OnExpandChangeListener;

    if-eqz v0, :cond_2

    if-ne v0, p1, :cond_1

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method public final removeOnUserUnlockedListener(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$OnUserUnlockedListener;)V
    .locals 1

    const-string v0, "listener"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->userUnlockedListeners:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public setSuperPowerMode(Z)V
    .locals 2

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getInited()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->childControllers:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;

    invoke-virtual {v1, p1}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;->dispatchSuperPowerModeChanged(Z)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->getThemeBackgroundView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_2

    goto :goto_2

    :cond_2
    if-eqz p1, :cond_3

    const/4 p1, 0x4

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    return-void
.end method

.method public final setTouchSlop(I)V
    .locals 0

    iput p1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->touchSlop:I

    return-void
.end method

.method public showDataUsage()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public showDeviceMonitoringDialog()V
    .locals 0

    return-void
.end method

.method public showPanel(ZZ)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "showPanel "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ControlCenterWindowViewController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->expandController:Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;

    invoke-virtual {p0, p1, p2}, Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;->showPanel(ZZ)V

    return-void
.end method

.method public final updateTransEdge(FF)V
    .locals 1

    iget-object v0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->transparentEdgeController:Lmiui/systemui/controlcenter/windowview/TransparentEdgeController;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/windowview/TransparentEdgeController;->updateHeaderHeight(F)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->transparentEdgeController:Lmiui/systemui/controlcenter/windowview/TransparentEdgeController;

    invoke-virtual {p0, p2}, Lmiui/systemui/controlcenter/windowview/TransparentEdgeController;->updateHeaderEdgeDistance(F)V

    return-void
.end method
