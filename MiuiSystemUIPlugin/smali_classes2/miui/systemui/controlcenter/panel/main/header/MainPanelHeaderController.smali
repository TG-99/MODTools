.class public final Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;
.super Lmiui/systemui/controlcenter/utils/ControlCenterViewController;
.source ""

# interfaces
.implements Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$OnModeChangedListener;
.implements Landroidx/lifecycle/LifecycleOwner;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;,
        Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$Companion;,
        Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmiui/systemui/controlcenter/utils/ControlCenterViewController<",
        "Landroid/widget/FrameLayout;",
        ">;",
        "Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$OnModeChangedListener;",
        "Landroidx/lifecycle/LifecycleOwner;"
    }
.end annotation

.annotation runtime Lmiui/systemui/controlcenter/dagger/ControlCenterScope;
.end annotation


# static fields
.field public static final Companion:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$Companion;

.field public static final TAG:Ljava/lang/String; = "MainPanelHeaderController"

.field public static final hideEase:Lmiuix/animation/utils/EaseManager$EaseStyle;

.field public static final showEase:Lmiuix/animation/utils/EaseManager$EaseStyle;


# instance fields
.field public final animQueue:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;",
            ">;"
        }
    .end annotation
.end field

.field public final childControllers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lmiui/systemui/controlcenter/utils/ControlCenterViewController<",
            "*>;>;"
        }
    .end annotation
.end field

.field public current:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;

.field public final fakeStatusHeaderController:Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;

.field public final headerEditModeController:Lmiui/systemui/controlcenter/panel/main/header/CustomizeHeaderController;

.field public headerHeight:I

.field public final headerMsgController:Lmiui/systemui/controlcenter/panel/main/header/MessageHeaderController;

.field public final headerViewsController:Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;

.field public final hideMsgCallback:Ljava/lang/Runnable;

.field public final legacyHeaderViewsController:Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;

.field public final lifecycle:Landroidx/lifecycle/LifecycleRegistry;

.field public final mainPanelController:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/MainPanelController;",
            ">;"
        }
    .end annotation
.end field

.field public final mirrorLifecycle:Landroidx/lifecycle/Lifecycle;

.field public final mirrorObserver:Landroidx/lifecycle/LifecycleEventObserver;

.field public pendingMsg:Ljava/lang/CharSequence;

.field public final rowController:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator;",
            ">;"
        }
    .end annotation
.end field

.field public final rowListener:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$rowListener$1;

.field public showCompleteAction:Lf/t/c/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lf/t/c/a<",
            "Lf/n;",
            ">;"
        }
    .end annotation
.end field

.field public final uiHandler:Landroid/os/Handler;

.field public final viewControllers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;",
            ">;"
        }
    .end annotation
.end field

.field public final windowViewController:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;",
            ">;"
        }
    .end annotation
.end field

.field public final windowViewLifecycle:Landroidx/lifecycle/Lifecycle;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$Companion;-><init>(Lf/t/d/g;)V

    sput-object v0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->Companion:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$Companion;

    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    const/4 v2, -0x2

    invoke-static {v2, v1}, Lmiuix/animation/utils/EaseManager;->getStyle(I[F)Lmiuix/animation/utils/EaseManager$EaseStyle;

    move-result-object v1

    sput-object v1, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->showEase:Lmiuix/animation/utils/EaseManager$EaseStyle;

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    invoke-static {v2, v0}, Lmiuix/animation/utils/EaseManager;->getStyle(I[F)Lmiuix/animation/utils/EaseManager$EaseStyle;

    move-result-object v0

    sput-object v0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->hideEase:Lmiuix/animation/utils/EaseManager$EaseStyle;

    return-void

    nop

    :array_0
    .array-data 4
        0x3f733333    # 0.95f
        0x3e99999a    # 0.3f
    .end array-data

    :array_1
    .array-data 4
        0x3f733333    # 0.95f
        0x3e3851ec    # 0.18f
    .end array-data
.end method

.method public constructor <init>(Landroid/widget/FrameLayout;Landroid/os/Handler;Landroidx/lifecycle/Lifecycle;Landroidx/lifecycle/Lifecycle;Ld/a;Ld/a;Ld/a;Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;Lmiui/systemui/controlcenter/panel/main/header/CustomizeHeaderController;Lmiui/systemui/controlcenter/panel/main/header/MessageHeaderController;)V
    .locals 1
    .param p1    # Landroid/widget/FrameLayout;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$MainPanelHeader;
        .end annotation
    .end param
    .param p2    # Landroid/os/Handler;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/Main;
        .end annotation
    .end param
    .param p3    # Landroidx/lifecycle/Lifecycle;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$ControlCenter;
        .end annotation
    .end param
    .param p4    # Landroidx/lifecycle/Lifecycle;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$Mirror;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/FrameLayout;",
            "Landroid/os/Handler;",
            "Landroidx/lifecycle/Lifecycle;",
            "Landroidx/lifecycle/Lifecycle;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/MainPanelController;",
            ">;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;",
            ">;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator;",
            ">;",
            "Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;",
            "Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;",
            "Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;",
            "Lmiui/systemui/controlcenter/panel/main/header/CustomizeHeaderController;",
            "Lmiui/systemui/controlcenter/panel/main/header/MessageHeaderController;",
            ")V"
        }
    .end annotation

    const-string v0, "mainPanelHeader"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uiHandler"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowViewLifecycle"

    invoke-static {p3, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mirrorLifecycle"

    invoke-static {p4, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainPanelController"

    invoke-static {p5, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowViewController"

    invoke-static {p6, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "rowController"

    invoke-static {p7, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fakeStatusHeaderController"

    invoke-static {p8, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headerViewsController"

    invoke-static {p9, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "legacyHeaderViewsController"

    invoke-static {p10, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headerEditModeController"

    invoke-static {p11, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headerMsgController"

    invoke-static {p12, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->uiHandler:Landroid/os/Handler;

    iput-object p3, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->windowViewLifecycle:Landroidx/lifecycle/Lifecycle;

    iput-object p4, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->mirrorLifecycle:Landroidx/lifecycle/Lifecycle;

    iput-object p5, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->mainPanelController:Ld/a;

    iput-object p6, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->windowViewController:Ld/a;

    iput-object p7, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->rowController:Ld/a;

    iput-object p8, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->fakeStatusHeaderController:Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;

    iput-object p9, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->headerViewsController:Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;

    iput-object p10, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->legacyHeaderViewsController:Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;

    iput-object p11, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->headerEditModeController:Lmiui/systemui/controlcenter/panel/main/header/CustomizeHeaderController;

    iput-object p12, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->headerMsgController:Lmiui/systemui/controlcenter/panel/main/header/MessageHeaderController;

    const/4 p1, 0x5

    new-array p1, p1, [Lmiui/systemui/controlcenter/utils/ControlCenterViewController;

    iget-object p2, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->fakeStatusHeaderController:Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;

    const/4 p3, 0x0

    aput-object p2, p1, p3

    iget-object p2, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->headerViewsController:Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;

    const/4 p3, 0x1

    aput-object p2, p1, p3

    iget-object p2, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->legacyHeaderViewsController:Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;

    const/4 p3, 0x2

    aput-object p2, p1, p3

    iget-object p2, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->headerEditModeController:Lmiui/systemui/controlcenter/panel/main/header/CustomizeHeaderController;

    const/4 p3, 0x3

    aput-object p2, p1, p3

    iget-object p2, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->headerMsgController:Lmiui/systemui/controlcenter/panel/main/header/MessageHeaderController;

    const/4 p3, 0x4

    aput-object p2, p1, p3

    invoke-static {p1}, Lf/o/k;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->childControllers:Ljava/util/ArrayList;

    new-instance p1, Landroidx/lifecycle/LifecycleRegistry;

    invoke-direct {p1, p0}, Landroidx/lifecycle/LifecycleRegistry;-><init>(Landroidx/lifecycle/LifecycleOwner;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->getChildControllers()Ljava/util/ArrayList;

    move-result-object p1

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;

    instance-of p4, p3, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;

    if-eqz p4, :cond_1

    check-cast p3, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;

    goto :goto_1

    :cond_1
    const/4 p3, 0x0

    :goto_1
    if-eqz p3, :cond_0

    invoke-interface {p2, p3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->viewControllers:Ljava/util/List;

    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->animQueue:Landroid/util/ArraySet;

    new-instance p1, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$rowListener$1;

    invoke-direct {p1, p0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$rowListener$1;-><init>(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->rowListener:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$rowListener$1;

    new-instance p1, Lh/a/e/a/d/j/b;

    invoke-direct {p1, p0}, Lh/a/e/a/d/j/b;-><init>(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->mirrorObserver:Landroidx/lifecycle/LifecycleEventObserver;

    new-instance p1, Lh/a/e/a/d/j/c;

    invoke-direct {p1, p0}, Lh/a/e/a/d/j/c;-><init>(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->hideMsgCallback:Ljava/lang/Runnable;

    return-void
.end method

.method public static final synthetic access$getHideEase$cp()Lmiuix/animation/utils/EaseManager$EaseStyle;
    .locals 1

    sget-object v0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->hideEase:Lmiuix/animation/utils/EaseManager$EaseStyle;

    return-object v0
.end method

.method public static final synthetic access$getShowEase$cp()Lmiuix/animation/utils/EaseManager$EaseStyle;
    .locals 1

    sget-object v0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->showEase:Lmiuix/animation/utils/EaseManager$EaseStyle;

    return-object v0
.end method

.method public static final synthetic access$getViewControllers$p(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->viewControllers:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$performAnimComplete(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;)V
    .locals 0

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->performAnimComplete(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;)V

    return-void
.end method

.method private final changeTarget(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;Z)V
    .locals 4

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->uiHandler:Landroid/os/Handler;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->hideMsgCallback:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->current:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;

    if-ne v0, p1, :cond_1

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;

    invoke-virtual {v0}, Landroidx/lifecycle/LifecycleRegistry;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object v0

    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;

    if-ne v0, v1, :cond_1

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->showCompleteAction:Lf/t/c/a;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Lf/t/c/a;->invoke()Ljava/lang/Object;

    :goto_0
    const/4 p1, 0x0

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->showCompleteAction:Lf/t/c/a;

    return-void

    :cond_1
    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->current:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->animQueue:Landroid/util/ArraySet;

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->viewControllers:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->current:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;

    const/4 v0, 0x1

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    new-instance v1, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$changeTarget$1$1;

    invoke-direct {v1, p0, p1}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$changeTarget$1$1;-><init>(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;)V

    invoke-interface {p1, v0, p2, v1}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;->show(ZZLf/t/c/a;)V

    :goto_1
    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->viewControllers:Ljava/util/List;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->current:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;

    invoke-static {v1, v2}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const/4 v2, 0x0

    new-instance v3, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$changeTarget$2$1;

    invoke-direct {v3, p0, v1}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$changeTarget$2$1;-><init>(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;)V

    invoke-interface {v1, v2, p2, v3}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;->show(ZZLf/t/c/a;)V

    goto :goto_2

    :cond_4
    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->animQueue:Landroid/util/ArraySet;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    xor-int/2addr p1, v0

    if-eqz p1, :cond_5

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;

    sget-object p1, Landroidx/lifecycle/Lifecycle$State;->STARTED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {p0, p1}, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V

    :cond_5
    return-void
.end method

.method public static synthetic changeTarget$default(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x1

    :cond_0
    invoke-direct {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->changeTarget(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;Z)V

    return-void
.end method

.method private final getTargetToHide(Z)Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;
    .locals 0

    if-eqz p1, :cond_0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->fakeStatusHeaderController:Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;->getAvailable()Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static synthetic getTargetToHide$default(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;ZILjava/lang/Object;)Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;
    .locals 0

    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_0

    move p1, p3

    :cond_0
    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->getTargetToHide(Z)Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;

    move-result-object p0

    return-object p0
.end method

.method private final getTargetToShow()Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->mainPanelController:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->getModeController()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    move-result-object v0

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->getMode()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    move-result-object v0

    sget-object v1, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->headerViewsController:Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->getAvailable()Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->legacyHeaderViewsController:Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->getAvailable()Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->headerEditModeController:Lmiui/systemui/controlcenter/panel/main/header/CustomizeHeaderController;

    :cond_1
    :goto_0
    return-object v0
.end method

.method private final handleShowMessage(Ljava/lang/CharSequence;)V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->headerMsgController:Lmiui/systemui/controlcenter/panel/main/header/MessageHeaderController;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/panel/main/header/MessageHeaderController;->changeMsg(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->headerMsgController:Lmiui/systemui/controlcenter/panel/main/header/MessageHeaderController;

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->changeTarget(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;Z)V

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->uiHandler:Landroid/os/Handler;

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->hideMsgCallback:Ljava/lang/Runnable;

    const-wide/16 v0, 0xbb8

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static final hideMsgCallback$lambda-2(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->current:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->getTargetToShow()Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->changeTarget(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;Z)V

    :cond_0
    return-void
.end method

.method public static final mirrorObserver$lambda-1(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$noName_0"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "event"

    invoke-static {p2, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p1, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    aget p1, p1, p2

    const/4 p2, 0x1

    if-eq p1, p2, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->windowViewLifecycle:Landroidx/lifecycle/Lifecycle;

    invoke-virtual {p1}, Landroidx/lifecycle/Lifecycle;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object p1

    sget-object v0, Landroidx/lifecycle/Lifecycle$State;->RESUMED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->getTargetToShow()Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-direct {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->changeTarget(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;Z)V

    :cond_2
    :goto_1
    return-void
.end method

.method public static final onCreate$lambda-3(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;Landroid/view/View;)V
    .locals 1

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->mainPanelController:Ld/a;

    invoke-interface {p1}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    invoke-virtual {p1}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->getModeController()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    move-result-object p1

    invoke-virtual {p1}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->getMode()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    move-result-object p1

    sget-object v0, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;->MODE_NORMAL:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    if-ne p1, v0, :cond_0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->mainPanelController:Ld/a;

    invoke-interface {p0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->getExpandController()Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1, p1}, Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;->hidePanel(ZZ)V

    :cond_0
    return-void
.end method

.method private final performAnimComplete(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;)V
    .locals 1

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->animQueue:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->animQueue:Landroid/util/ArraySet;

    invoke-virtual {p1}, Landroid/util/ArraySet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;

    sget-object p1, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {p0, p1}, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V

    :cond_0
    return-void
.end method

.method public static synthetic show$default(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;ZZZILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p5, p4, 0x2

    const/4 v0, 0x1

    if-eqz p5, :cond_0

    move p2, v0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    move p3, v0

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->show(ZZZ)V

    return-void
.end method

.method private final updateContainerSize()V
    .locals 7

    sget-object v0, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {v0}, Lmiui/systemui/util/CommonUtils;->getForceVertical()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lmiui/systemui/controlcenter/R$dimen;->new_header_force_vertical_height:I

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {}, Lmiui/systemui/controlcenter/panel/main/header/HeaderSpaceController$HeaderSpaceViewHolder;->customHeaderHeight()Z

    move-result v1

    if-eqz v1, :cond_default

    move v0, v1

    goto :goto_setup

    :cond_default
    sget v1, Lmiui/systemui/controlcenter/R$dimen;->new_header_height:I

    :goto_0
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    :goto_setup
    iput v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->headerHeight:I

    sget-object v1, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v2

    iget v3, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->headerHeight:I

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lmiui/systemui/util/CommonUtils;->setLayoutHeight$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IZILjava/lang/Object;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->mainPanelController:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->getTruePanelWidth()I

    move-result v0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lmiui/systemui/controlcenter/R$dimen;->new_header_inside_horizontal_padding:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lmiui/systemui/controlcenter/R$dimen;->control_center_universal_margin:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    add-int/2addr v1, v2

    sget-object v2, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {v2}, Lmiui/systemui/util/CommonUtils;->getForceVertical()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lmiui/systemui/controlcenter/R$dimen;->control_center_force_vertical_margin_end:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iget-object v3, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->windowViewController:Ld/a;

    invoke-interface {v3}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;

    invoke-virtual {v3}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->getScreenWidth()I

    move-result v3

    sub-int/2addr v3, v0

    sub-int/2addr v3, v2

    add-int/2addr v3, v1

    add-int/2addr v2, v1

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->windowViewController:Ld/a;

    invoke-interface {v2}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;

    invoke-virtual {v2}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->getScreenWidth()I

    move-result v2

    sub-int/2addr v2, v0

    div-int/lit8 v2, v2, 0x2

    add-int v3, v2, v1

    move v2, v3

    :goto_1
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lmiui/systemui/controlcenter/R$dimen;->new_header_bottom_padding:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->viewControllers:Ljava/util/List;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;

    const/4 v4, 0x0

    invoke-interface {v1, v3, v4, v2, v0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;->onApplyPaddings(IIII)V

    goto :goto_2

    :cond_2
    return-void
.end method


# virtual methods
.method public final asView()Landroid/widget/FrameLayout;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/FrameLayout;

    return-object p0
.end method

.method public final getAnimating()Z
    .locals 1

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;

    invoke-virtual {p0}, Landroidx/lifecycle/LifecycleRegistry;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object p0

    sget-object v0, Landroidx/lifecycle/Lifecycle$State;->STARTED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result p0

    return p0
.end method

.method public getChildControllers()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lmiui/systemui/controlcenter/utils/ControlCenterViewController<",
            "*>;>;"
        }
    .end annotation

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->childControllers:Ljava/util/ArrayList;

    return-object p0
.end method

.method public bridge synthetic getChildControllers()Ljava/util/Collection;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->getChildControllers()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public final getHeaderHeight()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->headerHeight:I

    return p0
.end method

.method public bridge synthetic getLifecycle()Landroidx/lifecycle/Lifecycle;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->getLifecycle()Landroidx/lifecycle/LifecycleRegistry;

    move-result-object p0

    return-object p0
.end method

.method public getLifecycle()Landroidx/lifecycle/LifecycleRegistry;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;

    return-object p0
.end method

.method public onChildrenCreated()V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {p0, v1, v2, v0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->getTargetToHide$default(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;ZILjava/lang/Object;)Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {p0, v2, v1, v3, v0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->changeTarget$default(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;ZILjava/lang/Object;)V

    return-void
.end method

.method public onConfigurationChanged(I)V
    .locals 1

    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->dimensionsChanged(I)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->orientationChanged(I)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->updateContainerSize()V

    :cond_1
    return-void
.end method

.method public onCreate()V
    .locals 3

    invoke-super {p0}, Lmiui/systemui/util/ViewController;->onCreate()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->updateContainerSize()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->mainPanelController:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->getModeController()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->addOnModeChangedListener(Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$OnModeChangedListener;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->rowController:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->rowListener:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$rowListener$1;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Lmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator;->addListener(ILmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator$Listener;)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    new-instance v1, Lh/a/e/a/d/j/i;

    invoke-direct {v1, p0}, Lh/a/e/a/d/j/i;-><init>(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->mirrorLifecycle:Landroidx/lifecycle/Lifecycle;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->mirrorObserver:Landroidx/lifecycle/LifecycleEventObserver;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;

    sget-object v0, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->rowController:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->rowListener:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$rowListener$1;

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator;->removeListener(Lmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator$Listener;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->mainPanelController:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->getModeController()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->removeOnModeChangedListener(Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$OnModeChangedListener;)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->mirrorLifecycle:Landroidx/lifecycle/Lifecycle;

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->mirrorObserver:Landroidx/lifecycle/LifecycleEventObserver;

    invoke-virtual {v0, p0}, Landroidx/lifecycle/Lifecycle;->removeObserver(Landroidx/lifecycle/LifecycleObserver;)V

    return-void
.end method

.method public onModeChanged()V
    .locals 2

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->getTargetToShow()Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->changeTarget(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;Z)V

    return-void
.end method

.method public onResume()V
    .locals 3

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->pendingMsg:Ljava/lang/CharSequence;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->mainPanelController:Ld/a;

    invoke-interface {v1}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    invoke-virtual {v1}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->getModeController()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    move-result-object v1

    invoke-virtual {v1}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->getMode()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    move-result-object v1

    sget-object v2, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;->MODE_NORMAL:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    if-ne v1, v2, :cond_1

    invoke-virtual {p0, v0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->showMessage(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->pendingMsg:Ljava/lang/CharSequence;

    return-void
.end method

.method public onStart()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->fakeStatusHeaderController:Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->changeTarget(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;Z)V

    return-void
.end method

.method public onStop()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->pendingMsg:Ljava/lang/CharSequence;

    return-void
.end method

.method public final show(ZZZ)V
    .locals 0

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->getTargetToShow()Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-direct {p0, p3}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->getTargetToHide(Z)Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;

    move-result-object p1

    :goto_0
    invoke-direct {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->changeTarget(Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;Z)V

    return-void
.end method

.method public final showMessage(Ljava/lang/CharSequence;)V
    .locals 1

    const-string v0, "msg"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->current:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->handleShowMessage(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
