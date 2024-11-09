.class public final Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userUnlockReceiver$1;
.super Landroid/content/BroadcastReceiver;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;-><init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;Landroidx/lifecycle/Lifecycle;Lmiui/systemui/broadcast/BroadcastDispatcher;Ljava/util/concurrent/Executor;Landroid/os/Handler;Lmiui/systemui/controlcenter/windowview/ControlCenterScreenshot;Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;Lmiui/systemui/controlcenter/windowview/TransparentEdgeController;Lmiui/systemui/controlcenter/panel/main/MainPanelController;Lmiui/systemui/controlcenter/windowview/BlurController;Lmiui/systemui/controlcenter/windowview/GestureDispatcher;Lmiui/systemui/controlcenter/panel/customize/CustomizePanelController;Lmiui/systemui/controlcenter/panel/detail/DetailPanelController;Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;Landroid/os/UserManager;Lcom/android/systemui/plugins/statusbar/StatusBarStateController;Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;Lmiui/systemui/autodensity/AutoDensityController;Lmiui/systemui/controlcenter/events/ControlCenterEventTracker;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic this$0:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;


# direct methods
.method public constructor <init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)V
    .locals 0

    iput-object p1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userUnlockReceiver$1;->this$0:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public static final onReceive$lambda-1(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->access$setUserUnlocked$p(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;Z)V

    invoke-static {p0}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->access$getUserUnlockedListeners$p(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)Ljava/util/ArrayList;

    move-result-object p0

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


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "my.intent.action.REFRESH_PLUGIN"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    iget-object p1, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userUnlockReceiver$1;->this$0:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;

    if-eqz v2, :cond_0

    :try_start_0
    invoke-static {}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->refreshControlCenter()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    goto :goto_0

    :cond_0
    invoke-static {p1}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->access$getMainHandler$p(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController$userUnlockReceiver$1;->this$0:Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;

    new-instance p2, Lh/a/e/e/m;

    invoke-direct {p2, p0}, Lh/a/e/e/m;-><init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method
