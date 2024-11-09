.class public final Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;
.super Lmiui/systemui/controlcenter/utils/ControlCenterViewController;
.source ""

# interfaces
.implements Lmiui/systemui/controlcenter/panel/main/MainPanelContent;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController$VoWifiCallback;,
        Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmiui/systemui/controlcenter/utils/ControlCenterViewController<",
        "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;",
        ">;",
        "Lmiui/systemui/controlcenter/panel/main/MainPanelContent;"
    }
.end annotation

.annotation runtime Lmiui/systemui/controlcenter/dagger/ControlCenterScope;
.end annotation


# instance fields
.field public final cardRecords:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;",
            ">;"
        }
    .end annotation
.end field

.field public final cardTiles:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/android/systemui/plugins/qs/QSTile;",
            ">;"
        }
    .end annotation
.end field

.field public final distributor:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;",
            ">;"
        }
    .end annotation
.end field

.field public final host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

.field public final layoutInflater$delegate:Lf/c;

.field public final priority:I

.field public final qsController:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/qs/QSController;",
            ">;"
        }
    .end annotation
.end field

.field public final recordFactory:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;

.field public final rightOrLeft:Z

.field public showVoWifiTiles:Z

.field public final sysUIContext:Landroid/content/Context;

.field public final voWifiRecords:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;",
            ">;"
        }
    .end annotation
.end field

.field public final voWifiTiles:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/android/systemui/plugins/qs/QSTile;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;Landroid/content/Context;Ld/a;Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;Ld/a;Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;)V
    .locals 1
    .param p1    # Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$WindowView;
        .end annotation
    .end param
    .param p2    # Landroid/content/Context;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/SystemUI;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;",
            "Landroid/content/Context;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/qs/QSController;",
            ">;",
            "Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;",
            ">;",
            "Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;",
            ")V"
        }
    .end annotation

    const-string v0, "windowView"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sysUIContext"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "qsController"

    invoke-static {p3, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "host"

    invoke-static {p4, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "distributor"

    invoke-static {p5, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "recordFactory"

    invoke-static {p6, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->sysUIContext:Landroid/content/Context;

    iput-object p3, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->qsController:Ld/a;

    iput-object p4, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

    iput-object p5, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->distributor:Ld/a;

    iput-object p6, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->recordFactory:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;

    const/16 p1, 0x14

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->priority:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->rightOrLeft:Z

    new-instance p1, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController$layoutInflater$2;

    invoke-direct {p1, p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController$layoutInflater$2;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;)V

    invoke-static {p1}, Lf/d;->a(Lf/t/c/a;)Lf/c;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->layoutInflater$delegate:Lf/c;

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->voWifiRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->voWifiTiles:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->cardRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->cardTiles:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method

.method public static final synthetic access$getContext(Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;)Landroid/content/Context;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method private final checkVoWifiTiles(Z)V
    .locals 3

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->voWifiTiles:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v2}, Lcom/android/systemui/plugins/qs/QSTile;->isAvailable()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->showVoWifiTiles:Z

    if-eq v0, v1, :cond_2

    iput-boolean v1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->showVoWifiTiles:Z

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->distributeTiles()V

    :cond_2
    return-void
.end method

.method public static synthetic checkVoWifiTiles$default(Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;ZILjava/lang/Object;)V
    .locals 0

    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_0

    move p1, p3

    :cond_0
    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->checkVoWifiTiles(Z)V

    return-void
.end method

.method private final clearCardTiles()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->cardRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v1}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->removeCallback()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->cardRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->cardTiles:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v1}, Lcom/android/systemui/plugins/qs/QSTile;->removeCallbacks()V

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->cardTiles:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    return-void
.end method

.method private final clearVoWifiTiles()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->voWifiRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v1}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->removeCallback()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->voWifiRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->voWifiTiles:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v1}, Lcom/android/systemui/plugins/qs/QSTile;->removeCallbacks()V

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->voWifiTiles:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    return-void
.end method

.method private final createCardTiles()V
    .locals 7

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->clearCardTiles()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

    invoke-interface {v0}, Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;->getQsFactories()Ljava/util/ArrayList;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/plugins/qs/QSFactory;

    :goto_0
    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->cardTiles:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->qsController:Ld/a;

    invoke-interface {v2}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmiui/systemui/controlcenter/qs/QSController;

    invoke-virtual {v2}, Lmiui/systemui/controlcenter/qs/QSController;->getCardStyleTileSpecs()Ljava/util/List;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Lf/o/l;->a(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v0, v5, v6}, Lcom/android/systemui/plugins/qs/QSFactory;->createTile(Ljava/lang/String;Z)Lcom/android/systemui/plugins/qs/QSTile;

    move-result-object v6

    invoke-interface {v6, v5}, Lcom/android/systemui/plugins/qs/QSTile;->setTileSpec(Ljava/lang/String;)V

    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v5

    invoke-interface {v6, v5}, Lcom/android/systemui/plugins/qs/QSTile;->userSwitch(I)V

    invoke-interface {v6}, Lcom/android/systemui/plugins/qs/QSTile;->refreshState()V

    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-virtual {v1, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->cardRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->cardTiles:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v1, v4}, Lf/o/l;->a(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/plugins/qs/QSTile;

    iget-object v4, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->recordFactory:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;

    const-string v5, "it"

    invoke-static {v3, v5}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v3, v6}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;->create(Lcom/android/systemui/plugins/qs/QSTile;Z)Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->cardRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->addCallback()V

    goto :goto_3

    :cond_4
    return-void
.end method

.method private final createVoWifiTiles()V
    .locals 8

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->clearVoWifiTiles()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

    invoke-interface {v0}, Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;->getQsFactories()Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/plugins/qs/QSFactory;

    :goto_0
    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->voWifiTiles:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v3, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->qsController:Ld/a;

    invoke-interface {v3}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmiui/systemui/controlcenter/qs/QSController;

    invoke-virtual {v3}, Lmiui/systemui/controlcenter/qs/QSController;->getVoWifiTileSpecs()Ljava/util/List;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Lf/o/l;->a(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v0, v6, v7}, Lcom/android/systemui/plugins/qs/QSFactory;->createTile(Ljava/lang/String;Z)Lcom/android/systemui/plugins/qs/QSTile;

    move-result-object v7

    invoke-interface {v7, v6}, Lcom/android/systemui/plugins/qs/QSTile;->setTileSpec(Ljava/lang/String;)V

    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v6

    invoke-interface {v7, v6}, Lcom/android/systemui/plugins/qs/QSTile;->userSwitch(I)V

    invoke-interface {v7}, Lcom/android/systemui/plugins/qs/QSTile;->refreshState()V

    new-instance v6, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController$createVoWifiTiles$1$1$1;

    invoke-direct {v6, p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController$createVoWifiTiles$1$1$1;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;)V

    invoke-interface {v7, v6}, Lcom/android/systemui/plugins/qs/QSTile;->addCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    invoke-interface {v4, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-virtual {v2, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->voWifiRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->voWifiTiles:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v2, v5}, Lf/o/l;->a(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/plugins/qs/QSTile;

    iget-object v5, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->recordFactory:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;

    const-string v6, "it"

    invoke-static {v4, v6}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v4, v7}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;->create(Lcom/android/systemui/plugins/qs/QSTile;Z)Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    invoke-virtual {v0, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-direct {p0, v1}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->checkVoWifiTiles(Z)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->voWifiRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->addCallback()V

    goto :goto_3

    :cond_4
    return-void
.end method

.method private final distributeTiles()V
    .locals 1

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->distributor:Ld/a;

    invoke-interface {p0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;

    sget-object v0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController$distributeTiles$1;->INSTANCE:Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController$distributeTiles$1;

    invoke-virtual {p0, v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;->notifyChanged(Lf/t/c/a;)V

    return-void
.end method

.method private final getLayoutInflater()Landroid/view/LayoutInflater;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->layoutInflater$delegate:Lf/c;

    invoke-interface {p0}, Lf/c;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/LayoutInflater;

    return-object p0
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

    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->available(Z)Z

    move-result p0

    const/4 p1, 0x0

    const/4 v0, 0x1

    if-eqz p0, :cond_2

    sget-object p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController$WhenMappings;->$EnumSwitchMapping$0:[I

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
    .locals 7

    const-string v0, "parent"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x8e1

    if-eq p2, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p2

    invoke-static {}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->MVCCStyle()Z

    move-result v6

    if-nez v6, :cond_mvccstyle

    invoke-static {}, Lmiui/systemui/controlcenter/qs/QSController$cardStyleTileSpecs$2;->multipleTiles()Z

    move-result v6

    if-nez v6, :cond_4tiles

    sget v0, Lmiui/systemui/controlcenter/R$layout;->qs_card_item_view:I

    goto :goto_setup

    :cond_4tiles
    sget v0, Lmiui/systemui/controlcenter/R$layout;->qs_card_item_view:I

    goto :goto_setup

    :cond_mvccstyle
    invoke-static {}, Lmiui/systemui/controlcenter/qs/QSController$cardStyleTileSpecs$2;->multipleTiles()Z

    move-result v6

    if-nez v6, :cond_3tiles

    sget v0, Lmiui/systemui/controlcenter/R$layout;->qs_card_item_view:I

    goto :goto_setup

    :cond_3tiles
    const-string v0, "qs_card_item_view_3tiles"

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getLayoutIdentifier(Ljava/lang/String;)I

    move-result v0

    :goto_setup
    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    check-cast p1, Lmiui/systemui/controlcenter/qs/tileview/QSCardItemView;

    new-instance p2, Lmiui/systemui/controlcenter/qs/tileview/QSCardItemIconView;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v0, "context"

    invoke-static {v1, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->sysUIContext:Landroid/content/Context;

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object v0, p2

    invoke-direct/range {v0 .. v5}, Lmiui/systemui/controlcenter/qs/tileview/QSCardItemIconView;-><init>(Landroid/content/Context;Landroid/content/Context;Landroid/util/AttributeSet;ILf/t/d/g;)V

    invoke-virtual {p1, p2}, Lmiui/systemui/controlcenter/qs/tileview/QSCardItemView;->init(Lmiui/systemui/controlcenter/qs/tileview/QSCardItemIconView;)V

    new-instance p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardViewHolder;

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardViewHolder;-><init>(Lmiui/systemui/controlcenter/qs/tileview/QSItemView;)V

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "null cannot be cast to non-null type miui.systemui.controlcenter.qs.tileview.QSCardItemView"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final distributeVoWifiTiles()V
    .locals 1

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->showVoWifiTiles:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->createVoWifiTiles()V

    :cond_0
    return-void
.end method

.method public getListItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;",
            ">;"
        }
    .end annotation

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->showVoWifiTiles:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->voWifiRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->cardRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0, p0}, Lf/o/s;->d(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->cardRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    :goto_0
    return-object p0
.end method

.method public getPriority()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->priority:I

    return p0
.end method

.method public getRightOrLeft()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->rightOrLeft:Z

    return p0
.end method

.method public moveElement(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->moveElement(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)Z

    move-result p0

    return p0
.end method

.method public onBindViewHolder(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V
    .locals 0
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onBindViewHolder(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V

    return-void
.end method

.method public onCreate()V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->createVoWifiTiles()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->createCardTiles()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->distributeTiles()V

    return-void
.end method

.method public onDestroy()V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->clearVoWifiTiles()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->clearCardTiles()V

    return-void
.end method

.method public onExpandChange(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;F)V
    .locals 0

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onExpandChange(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;F)V

    return-void
.end method

.method public onResume()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->voWifiRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v1}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->startMarquee()V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->cardRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->startMarquee()V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public onSpreadChange(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;FFFZ)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onSpreadChange(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;FFFZ)V

    return-void
.end method

.method public onStart()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->voWifiRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v1}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->startListening()V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->cardRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->startListening()V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public onStop()V
    .locals 3

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->voWifiRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v1, v2}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->setListening(Z)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->cardRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v0, v2}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->setListening(Z)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public onUnbindViewHolder(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V
    .locals 0
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onUnbindViewHolder(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V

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
