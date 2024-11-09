.class public final Lmiui/systemui/controlcenter/panel/main/qs/QSListController;
.super Lmiui/systemui/controlcenter/utils/ControlCenterViewController;
.source ""

# interfaces
.implements Lmiui/systemui/controlcenter/panel/main/MainPanelContent;
.implements Lcom/android/systemui/plugins/miui/qs/MiuiQSHost$Callback;
.implements Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileStateListener;
.implements Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$OnModeChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;,
        Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerItem;,
        Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerHolder;,
        Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerTextItem;,
        Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerTextHolder;,
        Lmiui/systemui/controlcenter/panel/main/qs/QSListController$Companion;,
        Lmiui/systemui/controlcenter/panel/main/qs/QSListController$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmiui/systemui/controlcenter/utils/ControlCenterViewController<",
        "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;",
        ">;",
        "Lmiui/systemui/controlcenter/panel/main/MainPanelContent;",
        "Lcom/android/systemui/plugins/miui/qs/MiuiQSHost$Callback;",
        "Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileStateListener;",
        "Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$OnModeChangedListener;"
    }
.end annotation

.annotation runtime Lmiui/systemui/controlcenter/dagger/ControlCenterScope;
.end annotation


# static fields
.field public static final CHANGE_TILE_INTERVAL:J = 0xc8L

.field public static final Companion:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$Companion;

.field public static final MIN_TILE_COUNT:I = 0x8

.field public static final TAG:Ljava/lang/String; = "QSListController"

.field public static final WORDLESS_MODE_SETTINGS:Ljava/lang/String; = "wordless_mode"


# instance fields
.field public addedTiles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;",
            ">;"
        }
    .end annotation
.end field

.field public final bgHandler:Landroid/os/Handler;

.field public final contentResolver:Landroid/content/ContentResolver;

.field public final copiedTiles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;",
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

.field public final emptyLineDivider:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerItem;

.field public final host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

.field public lastChangeTileTime:J

.field public final lineDivider:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerItem;

.field public final mainPanelController:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/MainPanelController;",
            ">;"
        }
    .end annotation
.end field

.field public final packageTextDivider:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerTextItem;

.field public packageTiles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;",
            ">;"
        }
    .end annotation
.end field

.field public pendingMode:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

.field public final priority:I

.field public final qsCard:Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;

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

.field public final settingsObserver:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$settingsObserver$1;

.field public final sysUIContext:Landroid/content/Context;

.field public final systemTextDivider:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerTextItem;

.field public systemTiles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;",
            ">;"
        }
    .end annotation
.end field

.field public textMode:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;

.field public tileCustomized:Z

.field public final tileQueryHelper:Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper;

.field public final uiExecutor:Lmiui/systemui/util/concurrency/DelayableExecutor;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$Companion;-><init>(Lf/t/d/g;)V

    sput-object v0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->Companion:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$Companion;

    return-void
.end method

.method public constructor <init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;Landroid/content/Context;Ld/a;Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;Ld/a;Ld/a;Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper;Lmiui/systemui/util/concurrency/DelayableExecutor;Landroid/os/Handler;Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;)V
    .locals 1
    .param p1    # Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$WindowView;
        .end annotation
    .end param
    .param p2    # Landroid/content/Context;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/SystemUI;
        .end annotation
    .end param
    .param p9    # Lmiui/systemui/util/concurrency/DelayableExecutor;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/Main;
        .end annotation
    .end param
    .param p10    # Landroid/os/Handler;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/Background;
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
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/MainPanelController;",
            ">;",
            "Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;",
            "Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper;",
            "Lmiui/systemui/util/concurrency/DelayableExecutor;",
            "Landroid/os/Handler;",
            "Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;",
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

    const-string v0, "mainPanelController"

    invoke-static {p6, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "recordFactory"

    invoke-static {p7, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tileQueryHelper"

    invoke-static {p8, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uiExecutor"

    invoke-static {p9, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bgHandler"

    invoke-static {p10, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "qsCard"

    invoke-static {p11, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->sysUIContext:Landroid/content/Context;

    iput-object p3, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->qsController:Ld/a;

    iput-object p4, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

    iput-object p5, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->distributor:Ld/a;

    iput-object p6, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->mainPanelController:Ld/a;

    iput-object p7, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->recordFactory:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;

    iput-object p8, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->tileQueryHelper:Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper;

    iput-object p9, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->uiExecutor:Lmiui/systemui/util/concurrency/DelayableExecutor;

    iput-object p10, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->bgHandler:Landroid/os/Handler;

    iput-object p11, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->qsCard:Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;

    const/16 p1, 0x64

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->priority:I

    new-instance p1, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerItem;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerItem;-><init>(Z)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->lineDivider:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerItem;

    new-instance p1, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerItem;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerItem;-><init>(Z)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->emptyLineDivider:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerItem;

    new-instance p1, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerTextItem;

    sget p2, Lmiui/systemui/controlcenter/R$string;->qs_customize_divider_label_system_tiles_text:I

    invoke-direct {p1, p2}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerTextItem;-><init>(I)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->systemTextDivider:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerTextItem;

    new-instance p1, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerTextItem;

    sget p2, Lmiui/systemui/controlcenter/R$string;->qs_customize_divider_label_packages_tiles_text:I

    invoke-direct {p1, p2}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerTextItem;-><init>(I)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->packageTextDivider:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerTextItem;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->systemTiles:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->packageTiles:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->copiedTiles:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->contentResolver:Landroid/content/ContentResolver;

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->bgHandler:Landroid/os/Handler;

    new-instance p2, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$settingsObserver$1;

    invoke-direct {p2, p0, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$settingsObserver$1;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSListController;Landroid/os/Handler;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->settingsObserver:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$settingsObserver$1;

    sget-object p1, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;->NO_TEXT:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->textMode:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;

    return-void
.end method

.method public static final synthetic access$getAddedTiles$p(Lmiui/systemui/controlcenter/panel/main/qs/QSListController;)Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    return-object p0
.end method

.method public static final synthetic access$setTileCustomized$p(Lmiui/systemui/controlcenter/panel/main/qs/QSListController;Z)V
    .locals 0

    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->tileCustomized:Z

    return-void
.end method

.method public static final synthetic access$updateTextMode(Lmiui/systemui/controlcenter/panel/main/qs/QSListController;)V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->updateTextMode()V

    return-void
.end method

.method private final distributeTileInfo(Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->copiedTiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->copiedTiles:Ljava/util/ArrayList;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;

    iget-object v4, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v6}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getSpec()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;->getSpec()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_1

    :cond_1
    move-object v5, v3

    :goto_1
    check-cast v5, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    if-nez v5, :cond_b

    invoke-virtual {v2}, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;->isSystem()Z

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-eqz v4, :cond_6

    iget-object v4, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->systemTiles:Ljava/util/ArrayList;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v8}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getSpec()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2}, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;->getSpec()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    goto :goto_2

    :cond_3
    move-object v7, v3

    :goto_2
    move-object v4, v7

    check-cast v4, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    if-nez v4, :cond_4

    move-object v4, v3

    goto :goto_3

    :cond_4
    invoke-virtual {v4, v2}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->attachTileInfo(Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;)Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    :goto_3
    if-nez v4, :cond_5

    iget-object v4, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->recordFactory:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;

    invoke-static {v4, v2, v6, v5, v3}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;->create$default(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;ZILjava/lang/Object;)Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    move-result-object v4

    :cond_5
    invoke-virtual {v4, v6}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->setAdded(Z)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    iget-object v4, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->packageTiles:Ljava/util/ArrayList;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v8}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getSpec()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2}, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;->getSpec()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    goto :goto_4

    :cond_8
    move-object v7, v3

    :goto_4
    move-object v4, v7

    check-cast v4, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    if-nez v4, :cond_9

    move-object v4, v3

    goto :goto_5

    :cond_9
    invoke-virtual {v4, v2}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->attachTileInfo(Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;)Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    :goto_5
    if-nez v4, :cond_a

    iget-object v4, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->recordFactory:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;

    invoke-static {v4, v2, v6, v5, v3}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;->create$default(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;ZILjava/lang/Object;)Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    move-result-object v4

    :cond_a
    invoke-virtual {v4, v6}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->setAdded(Z)V

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_b
    invoke-virtual {v5, v2}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->attachTileInfo(Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;)Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    goto/16 :goto_0

    :cond_c
    iput-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->systemTiles:Ljava/util/ArrayList;

    iput-object v1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->packageTiles:Ljava/util/ArrayList;

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->pendingMode:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    if-nez p1, :cond_d

    return-void

    :cond_d
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->mainPanelController:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->getModeController()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->changeMode(Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;I)V

    iput-object v3, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->pendingMode:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    return-void
.end method

.method private final distributeTiles()V
    .locals 9

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

    invoke-interface {v0}, Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;->getTiles()Ljava/util/Collection;

    move-result-object v0

    const-string v1, "host.tiles"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/plugins/qs/QSTile;

    iget-object v3, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->qsController:Ld/a;

    invoke-interface {v3}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmiui/systemui/controlcenter/qs/QSController;

    invoke-virtual {v3}, Lmiui/systemui/controlcenter/qs/QSController;->getVoWifiTileSpecs()Ljava/util/List;

    move-result-object v3

    invoke-interface {v2}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->qsCard:Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;

    invoke-virtual {v2}, Lmiui/systemui/controlcenter/panel/main/qs/QSCardsController;->distributeVoWifiTiles()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v2}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->removeCallback()V

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

    invoke-interface {v2}, Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;->getTiles()Ljava/util/Collection;

    move-result-object v2

    invoke-static {v2, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/plugins/qs/QSTile;

    iget-object v4, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->qsController:Ld/a;

    invoke-interface {v4}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmiui/systemui/controlcenter/qs/QSController;

    invoke-virtual {v4}, Lmiui/systemui/controlcenter/qs/QSController;->getQsListExcludeTileSpecs()Ljava/util/ArrayList;

    move-result-object v4

    invoke-interface {v2}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_4

    goto :goto_5

    :cond_4
    iget-object v4, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v7}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getSpec()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    goto :goto_3

    :cond_6
    move-object v6, v5

    :goto_3
    check-cast v6, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    if-nez v6, :cond_7

    move-object v4, v5

    goto :goto_4

    :cond_7
    invoke-virtual {v6, v2}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->attachQSTile(Lcom/android/systemui/plugins/qs/QSTile;)Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    move-result-object v4

    :goto_4
    if-nez v4, :cond_8

    iget-object v4, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->recordFactory:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;

    const-string v6, "tile"

    invoke-static {v2, v6}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x2

    invoke-static {v4, v2, v3, v6, v5}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;->create$default(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;Lcom/android/systemui/plugins/qs/QSTile;ZILjava/lang/Object;)Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    move-result-object v5

    goto :goto_5

    :cond_8
    move-object v5, v4

    :goto_5
    if-eqz v5, :cond_3

    invoke-interface {v0, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_9
    iput-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lf/o/l;->a(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v2}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getSpec()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_a
    const-string v0, "distributeTiles "

    invoke-static {v0, v1}, Lf/t/d/l;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "QSListController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->setAdded(Z)V

    iget-object v4, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/16 v5, 0x8

    if-le v4, v5, :cond_b

    goto :goto_8

    :cond_b
    move v2, v3

    :goto_8
    invoke-virtual {v1, v2}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->setRemovable(Z)V

    goto :goto_7

    :cond_c
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->distributor:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;

    new-instance v1, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$distributeTiles$5;

    invoke-direct {v1, p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$distributeTiles$5;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSListController;)V

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;->notifyChanged(Lf/t/c/a;)V

    return-void
.end method

.method public static final moveElement$print(Lmiui/systemui/controlcenter/panel/main/qs/QSListController;)V
    .locals 2

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lf/o/l;->a(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v1}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getSpec()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const-string p0, "moveElement "

    invoke-static {p0, v0}, Lf/t/d/l;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "QSListController"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static final onTileChanged$lambda-8(Lmiui/systemui/controlcenter/panel/main/qs/QSListController;Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;)V
    .locals 5

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$tile"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v3}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getSpec()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;->getSpec()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    check-cast v1, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    if-nez v1, :cond_2

    move-object v0, v2

    goto :goto_1

    :cond_2
    invoke-virtual {v1, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->attachTileInfo(Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;)Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    move-result-object v0

    :goto_1
    if-nez v0, :cond_9

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->systemTiles:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v3}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getSpec()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;->getSpec()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_2

    :cond_4
    move-object v1, v2

    :goto_2
    check-cast v1, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    if-nez v1, :cond_5

    move-object v0, v2

    goto :goto_3

    :cond_5
    invoke-virtual {v1, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->attachTileInfo(Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;)Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    move-result-object v0

    :goto_3
    if-nez v0, :cond_9

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->packageTiles:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v1}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getSpec()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;->getSpec()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_4

    :cond_7
    move-object v0, v2

    :goto_4
    check-cast v0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    if-nez v0, :cond_8

    goto :goto_5

    :cond_8
    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->attachTileInfo(Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;)Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    :cond_9
    :goto_5
    return-void
.end method

.method public static final onTilesChanged$lambda-4(Lmiui/systemui/controlcenter/panel/main/qs/QSListController;Ljava/util/List;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$tiles"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->distributeTileInfo(Ljava/util/List;)V

    return-void
.end method

.method private final setTextMode(Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;)V
    .locals 1

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->textMode:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->textMode:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->distributor:Ld/a;

    invoke-interface {p1}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->textMode:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;

    invoke-virtual {p1, p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;->notifyChangedWithPayloads(Ljava/lang/Object;)V

    return-void
.end method

.method private final shouldChangeTile()Z
    .locals 6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->lastChangeTileTime:J

    const-wide/16 v4, 0xc8

    add-long/2addr v2, v4

    cmp-long v2, v0, v2

    if-lez v2, :cond_0

    iput-wide v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->lastChangeTileTime:J

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final updateTextMode()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->uiExecutor:Lmiui/systemui/util/concurrency/DelayableExecutor;

    new-instance v1, Lh/a/e/a/d/l/a;

    invoke-direct {v1, p0}, Lh/a/e/a/d/l/a;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSListController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static final updateTextMode$lambda-9(Lmiui/systemui/controlcenter/panel/main/qs/QSListController;)V
    .locals 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->contentResolver:Landroid/content/ContentResolver;

    const/4 v1, 0x1

    const-string v2, "wordless_mode"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_0

    sget-object v0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;->NO_TEXT:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;

    goto :goto_0

    :cond_0
    sget-object v0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;->TEXT:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;

    :goto_0
    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->setTextMode(Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;)V

    return-void
.end method


# virtual methods
.method public final addTile(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V
    .locals 4

    const-string v0, "record"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->shouldChangeTile()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->systemTiles:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->packageTiles:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->distributor:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;

    new-instance v1, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$addTile$1;

    invoke-direct {v1, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$addTile$1;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;->notifyChanged(Lf/t/c/a;)V

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v3, 0x8

    if-le v2, v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->setRemovable(Z)V

    goto :goto_0

    :cond_2
    iput-boolean v1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->tileCustomized:Z

    return-void
.end method

.method public applyPayload(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Ljava/lang/Object;)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "item"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "payload"

    invoke-static {p3, p2}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p2, p3, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;

    if-nez p2, :cond_0

    return-void

    :cond_0
    instance-of p2, p1, Lmiui/systemui/controlcenter/panel/main/qs/QSItemViewHolder;

    if-eqz p2, :cond_1

    check-cast p1, Lmiui/systemui/controlcenter/panel/main/qs/QSItemViewHolder;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->textMode:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;

    const/4 p2, 0x1

    invoke-virtual {p1, p0, p2}, Lmiui/systemui/controlcenter/panel/main/qs/QSItemViewHolder;->onTextModeChanged(Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;Z)V

    :goto_1
    return-void
.end method

.method public available(Z)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public available(ZLmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->available(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;ZLmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;)Z

    move-result p0

    return p0
.end method

.method public createViewHolder(Landroid/view/ViewGroup;I)Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;
    .locals 6

    const-string v0, "parent"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x20ce

    const/4 v1, 0x0

    if-eq p2, v0, :cond_3

    const/16 v0, 0x2105

    if-eq p2, v0, :cond_1

    const p0, 0x352ab1

    if-eq p2, p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerHolder;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lmiui/systemui/controlcenter/R$layout;->customize_divider:I

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string p2, "from(parent.context)\n   \u2026e_divider, parent, false)"

    invoke-static {p1, p2}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerHolder;-><init>(Landroid/view/View;)V

    return-object p0

    :cond_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lmiui/systemui/controlcenter/R$layout;->qs_tile_item_view:I

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    check-cast p1, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemView;

    new-instance p2, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->sysUIContext:Landroid/content/Context;

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object v0, p2

    invoke-direct/range {v0 .. v5}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;-><init>(Landroid/content/Context;Landroid/content/Context;Landroid/util/AttributeSet;ILf/t/d/g;)V

    invoke-virtual {p1, p2}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemView;->init(Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;)V

    new-instance p0, Lmiui/systemui/controlcenter/panel/main/qs/QSItemViewHolder;

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSItemViewHolder;-><init>(Lmiui/systemui/controlcenter/qs/tileview/QSItemView;)V

    return-object p0

    :cond_2
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "null cannot be cast to non-null type miui.systemui.controlcenter.qs.tileview.QSTileItemView"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerTextHolder;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lmiui/systemui/controlcenter/R$layout;->customize_divider_label:I

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string p2, "from(parent.context)\n   \u2026der_label, parent, false)"

    invoke-static {p1, p2}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerTextHolder;-><init>(Landroid/view/View;)V

    return-object p0
.end method

.method public getListItems()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->mainPanelController:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->getModeController()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    move-result-object v0

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->getMode()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    move-result-object v0

    sget-object v1, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_5

    const/4 v2, 0x2

    if-eq v0, v2, :cond_5

    const/4 v2, 0x3

    if-ne v0, v2, :cond_4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->systemTiles:Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v1

    if-nez v2, :cond_0

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->packageTiles:Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v1

    if-eqz v2, :cond_1

    :cond_0
    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->lineDivider:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerItem;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->systemTiles:Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v1

    if-eqz v2, :cond_2

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->systemTextDivider:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerTextItem;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->systemTiles:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_2
    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->systemTiles:Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v1

    if-eqz v2, :cond_3

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->packageTiles:Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v1

    if-eqz v2, :cond_3

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->emptyLineDivider:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerItem;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->packageTiles:Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/2addr v1, v2

    if-eqz v1, :cond_6

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->packageTextDivider:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$EditModeDividerTextItem;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->packageTiles:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    :cond_4
    new-instance p0, Lf/e;

    invoke-direct {p0}, Lf/e;-><init>()V

    throw p0

    :cond_5
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    :cond_6
    :goto_0
    return-object v0
.end method

.method public getPriority()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->priority:I

    return p0
.end method

.method public getRightOrLeft()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final getTileCustomized()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->tileCustomized:Z

    return p0
.end method

.method public moveElement(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)Z
    .locals 4

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-static {v0, p1}, Lf/o/s;->a(Ljava/util/List;Ljava/lang/Object;)I

    move-result p1

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-static {v0, p2}, Lf/o/s;->a(Ljava/util/List;Ljava/lang/Object;)I

    move-result p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "moveElement "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "QSListController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    if-ltz p1, :cond_6

    if-gez p2, :cond_0

    goto :goto_5

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p2, :cond_1

    move v1, v0

    goto :goto_4

    :cond_1
    if-ge p1, p2, :cond_3

    :goto_0
    if-ge p1, p2, :cond_2

    add-int/lit8 v0, p1, 0x1

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-static {v2, p1, v0}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    move p1, v0

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->distributor:Ld/a;

    invoke-interface {p1}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;

    new-instance p2, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$moveElement$1;

    invoke-direct {p2, p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$moveElement$1;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSListController;)V

    goto :goto_3

    :cond_3
    add-int/2addr p2, v1

    if-gt p2, p1, :cond_5

    :goto_1
    add-int/lit8 v0, p1, -0x1

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    add-int/lit8 v3, p1, -0x1

    invoke-static {v2, p1, v3}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    if-ne p1, p2, :cond_4

    goto :goto_2

    :cond_4
    move p1, v0

    goto :goto_1

    :cond_5
    :goto_2
    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->distributor:Ld/a;

    invoke-interface {p1}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;

    new-instance p2, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$moveElement$2;

    invoke-direct {p2, p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$moveElement$2;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSListController;)V

    :goto_3
    invoke-virtual {p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;->notifyChanged(Lf/t/c/a;)V

    invoke-static {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->moveElement$print(Lmiui/systemui/controlcenter/panel/main/qs/QSListController;)V

    :goto_4
    return v1

    :cond_6
    :goto_5
    return v0
.end method

.method public onBindViewHolder(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "item"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onBindViewHolder(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V

    instance-of p2, p1, Lmiui/systemui/controlcenter/panel/main/qs/QSItemViewHolder;

    if-eqz p2, :cond_0

    check-cast p1, Lmiui/systemui/controlcenter/panel/main/qs/QSItemViewHolder;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->textMode:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;

    const/4 p2, 0x0

    invoke-virtual {p1, p0, p2}, Lmiui/systemui/controlcenter/panel/main/qs/QSItemViewHolder;->onTextModeChanged(Lmiui/systemui/controlcenter/panel/main/qs/QSListController$TextMode;Z)V

    :goto_1
    return-void
.end method

.method public onCreate()V
    .locals 4

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->updateTextMode()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->contentResolver:Landroid/content/ContentResolver;

    const-string v1, "wordless_mode"

    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->settingsObserver:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$settingsObserver$1;

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

    invoke-interface {v0, p0}, Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;->addCallback(Lcom/android/systemui/plugins/miui/qs/MiuiQSHost$Callback;)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->distributeTiles()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->tileQueryHelper:Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper;

    invoke-virtual {v0, p0}, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper;->setListener(Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileStateListener;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->mainPanelController:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->getModeController()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->addOnModeChangedListener(Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$OnModeChangedListener;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

    invoke-interface {v0, p0}, Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;->removeCallback(Lcom/android/systemui/plugins/miui/qs/MiuiQSHost$Callback;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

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
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->copiedTiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->systemTiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->packageTiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->contentResolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->settingsObserver:Lmiui/systemui/controlcenter/panel/main/qs/QSListController$settingsObserver$1;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->mainPanelController:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->getModeController()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->removeOnModeChangedListener(Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$OnModeChangedListener;)V

    return-void
.end method

.method public onExpandChange(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;F)V
    .locals 0

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onExpandChange(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;F)V

    return-void
.end method

.method public onModeChanged()V
    .locals 7

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->mainPanelController:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->getModeController()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    move-result-object v0

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->getMode()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    move-result-object v0

    sget-object v1, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_3

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->tileCustomized:Z

    if-eqz v0, :cond_2

    const-string v0, "QSListController"

    const-string v2, "change tiles"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->tileQueryHelper:Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper;

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

    iget-object v3, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->copiedTiles:Ljava/util/ArrayList;

    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Lf/o/l;->a(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v6}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getSpec()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    new-instance v6, Ljava/util/ArrayList;

    invoke-static {v3, v5}, Lf/o/l;->a(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v6, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v5}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getSpec()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v2, v4, v6}, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper;->saveSpecs(Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;Ljava/util/List;Ljava/util/List;)V

    iput-boolean v1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->tileCustomized:Z

    :cond_2
    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->tileQueryHelper:Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper;

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper;->notifyCustomizeFinished()V

    goto :goto_2

    :cond_3
    iput-boolean v1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->tileCustomized:Z

    :goto_2
    return-void
.end method

.method public onSpreadChange(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;FFFZ)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onSpreadChange(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;FFFZ)V

    return-void
.end method

.method public onStart()V
    .locals 1

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->startListening()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onStop()V
    .locals 2

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->setListening(Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onTileChanged(Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;)V
    .locals 2

    const-string v0, "tile"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->uiExecutor:Lmiui/systemui/util/concurrency/DelayableExecutor;

    new-instance v1, Lh/a/e/a/d/l/b;

    invoke-direct {v1, p0, p1}, Lh/a/e/a/d/l/b;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSListController;Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onTilesChanged()V
    .locals 2

    const-string v0, "QSListController"

    const-string v1, "on tile changed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->distributeTiles()V

    return-void
.end method

.method public onTilesChanged(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;",
            ">;)V"
        }
    .end annotation

    const-string v0, "tiles"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->uiExecutor:Lmiui/systemui/util/concurrency/DelayableExecutor;

    new-instance v1, Lh/a/e/a/d/l/c;

    invoke-direct {v1, p0, p1}, Lh/a/e/a/d/l/c;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSListController;Ljava/util/List;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onUnbindViewHolder(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V
    .locals 0
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onUnbindViewHolder(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V

    return-void
.end method

.method public final removeTile(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V
    .locals 5

    const-string v0, "record"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->shouldChangeTile()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getTileInfo()Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_2

    :cond_1
    move v0, v2

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;->isSystem()Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v1

    :goto_0
    if-nez v0, :cond_3

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->systemTiles:Ljava/util/ArrayList;

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->packageTiles:Ljava/util/ArrayList;

    :goto_1
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->distributor:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;

    new-instance v3, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$removeTile$1;

    invoke-direct {v3, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController$removeTile$1;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V

    invoke-virtual {v0, v3}, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;->notifyChanged(Lf/t/c/a;)V

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    iget-object v3, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addedTiles:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/16 v4, 0x8

    if-le v3, v4, :cond_4

    move v3, v1

    goto :goto_3

    :cond_4
    move v3, v2

    :goto_3
    invoke-virtual {v0, v3}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->setRemovable(Z)V

    goto :goto_2

    :cond_5
    iput-boolean v1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->tileCustomized:Z

    return-void
.end method

.method public final startQuery(Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;)V
    .locals 1

    const-string v0, "mode"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->pendingMode:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->pendingMode:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->tileQueryHelper:Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper;

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

    invoke-virtual {p1, p0}, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper;->queryTiles(Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;)V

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
