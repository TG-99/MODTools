.class public final Lmiui/systemui/controlcenter/qs/QSController;
.super Lmiui/systemui/controlcenter/utils/ControlCenterViewController;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmiui/systemui/controlcenter/qs/QSController$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmiui/systemui/controlcenter/utils/ControlCenterViewController<",
        "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;",
        ">;"
    }
.end annotation

.annotation runtime Lmiui/systemui/controlcenter/dagger/ControlCenterScope;
.end annotation


# static fields
.field public static final ANNOUNCE_FOR_ACCESSIBILITY:I = 0x2

.field public static final Companion:Lmiui/systemui/controlcenter/qs/QSController$Companion;

.field public static final EDIT_SPEC:Ljava/lang/String; = "edit"

.field public static final LOW_END_DEVICE:Z

.field public static final PAD_SHARE_NETWORK_ENABLED:Z

.field public static final SHOW_DETAIL:I = 0x1

.field public static final SHOW_EDIT:I = 0x3e9

.field public static final TAG:Ljava/lang/String; = "QSController"

.field public static final TILE_SPEC_BLUETOOTH:Ljava/lang/String; = "bt"

.field public static final TILE_SPEC_WIFI:Ljava/lang/String; = "wifi"


# instance fields
.field public final _longClickToDetail$delegate:Lf/c;

.field public final cardStyleTileSpecs$delegate:Lf/c;

.field public final configCellularSharedSupport$delegate:Lf/c;

.field public final controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

.field public final detail:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/detail/DetailPanelController;",
            ">;"
        }
    .end annotation
.end field

.field public final detailCallback:Lmiui/systemui/controlcenter/qs/QSController$detailCallback$1;

.field public detailRecord:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

.field public final handler:Lmiui/systemui/controlcenter/qs/QSController$handler$1;

.field public final headerController:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;",
            ">;"
        }
    .end annotation
.end field

.field public final host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

.field public final isSystemUISupportShareNetwork$delegate:Lf/c;

.field public final qsListController:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/qs/QSListController;",
            ">;"
        }
    .end annotation
.end field

.field public final qsListEndExcludeTileSpecs$delegate:Lf/c;

.field public final qsListExcludeTileSpecs$delegate:Lf/c;

.field public final qsListStartExcludeTileSpecs$delegate:Lf/c;

.field public final secondaryPanelRouter:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;",
            ">;"
        }
    .end annotation
.end field

.field public final voWifiTileSpecs$delegate:Lf/c;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lmiui/systemui/controlcenter/qs/QSController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmiui/systemui/controlcenter/qs/QSController$Companion;-><init>(Lf/t/d/g;)V

    sput-object v0, Lmiui/systemui/controlcenter/qs/QSController;->Companion:Lmiui/systemui/controlcenter/qs/QSController$Companion;

    sget-boolean v0, Lmiui/util/DeviceLevel;->IS_MIUI_LITE_VERSION:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    sget-boolean v0, Lmiui/os/Build;->IS_MIUI_LITE_VERSION:Z

    if-nez v0, :cond_1

    sget-object v0, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {v0}, Lmiui/systemui/util/CommonUtils;->getMIUI_LITE_V2()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    :goto_1
    sput-boolean v0, Lmiui/systemui/controlcenter/qs/QSController;->LOW_END_DEVICE:Z

    sget-object v0, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {v0}, Lmiui/systemui/util/CommonUtils;->getIS_TABLET()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z

    if-nez v0, :cond_2

    sget-boolean v0, Lmiui/systemui/controlcenter/qs/QSController;->LOW_END_DEVICE:Z

    if-nez v0, :cond_2

    move v1, v2

    :cond_2
    sput-boolean v1, Lmiui/systemui/controlcenter/qs/QSController;->PAD_SHARE_NETWORK_ENABLED:Z

    return-void
.end method

.method public constructor <init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;Landroid/os/Looper;Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;Ld/a;Ld/a;Ld/a;Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;Ld/a;)V
    .locals 1
    .param p1    # Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$WindowView;
        .end annotation
    .end param
    .param p2    # Landroid/os/Looper;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/Main;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;",
            "Landroid/os/Looper;",
            "Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;",
            ">;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/detail/DetailPanelController;",
            ">;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/qs/QSListController;",
            ">;",
            "Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;",
            ">;)V"
        }
    .end annotation

    const-string v0, "windowView"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainLooper"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "host"

    invoke-static {p3, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "secondaryPanelRouter"

    invoke-static {p4, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "detail"

    invoke-static {p5, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "qsListController"

    invoke-static {p6, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "controlCenterController"

    invoke-static {p7, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headerController"

    invoke-static {p8, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;-><init>(Landroid/view/View;)V

    iput-object p3, p0, Lmiui/systemui/controlcenter/qs/QSController;->host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

    iput-object p4, p0, Lmiui/systemui/controlcenter/qs/QSController;->secondaryPanelRouter:Ld/a;

    iput-object p5, p0, Lmiui/systemui/controlcenter/qs/QSController;->detail:Ld/a;

    iput-object p6, p0, Lmiui/systemui/controlcenter/qs/QSController;->qsListController:Ld/a;

    iput-object p7, p0, Lmiui/systemui/controlcenter/qs/QSController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    iput-object p8, p0, Lmiui/systemui/controlcenter/qs/QSController;->headerController:Ld/a;

    new-instance p1, Lmiui/systemui/controlcenter/qs/QSController$handler$1;

    invoke-direct {p1, p2, p0}, Lmiui/systemui/controlcenter/qs/QSController$handler$1;-><init>(Landroid/os/Looper;Lmiui/systemui/controlcenter/qs/QSController;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/QSController;->handler:Lmiui/systemui/controlcenter/qs/QSController$handler$1;

    new-instance p1, Lmiui/systemui/controlcenter/qs/QSController$configCellularSharedSupport$2;

    invoke-direct {p1, p0}, Lmiui/systemui/controlcenter/qs/QSController$configCellularSharedSupport$2;-><init>(Lmiui/systemui/controlcenter/qs/QSController;)V

    invoke-static {p1}, Lf/d;->a(Lf/t/c/a;)Lf/c;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/QSController;->configCellularSharedSupport$delegate:Lf/c;

    new-instance p1, Lmiui/systemui/controlcenter/qs/QSController$isSystemUISupportShareNetwork$2;

    invoke-direct {p1, p0}, Lmiui/systemui/controlcenter/qs/QSController$isSystemUISupportShareNetwork$2;-><init>(Lmiui/systemui/controlcenter/qs/QSController;)V

    invoke-static {p1}, Lf/d;->a(Lf/t/c/a;)Lf/c;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/QSController;->isSystemUISupportShareNetwork$delegate:Lf/c;

    new-instance p1, Lmiui/systemui/controlcenter/qs/QSController$cardStyleTileSpecs$2;

    invoke-direct {p1, p0}, Lmiui/systemui/controlcenter/qs/QSController$cardStyleTileSpecs$2;-><init>(Lmiui/systemui/controlcenter/qs/QSController;)V

    invoke-static {p1}, Lf/d;->a(Lf/t/c/a;)Lf/c;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/QSController;->cardStyleTileSpecs$delegate:Lf/c;

    new-instance p1, Lmiui/systemui/controlcenter/qs/QSController$voWifiTileSpecs$2;

    invoke-direct {p1, p0}, Lmiui/systemui/controlcenter/qs/QSController$voWifiTileSpecs$2;-><init>(Lmiui/systemui/controlcenter/qs/QSController;)V

    invoke-static {p1}, Lf/d;->a(Lf/t/c/a;)Lf/c;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/QSController;->voWifiTileSpecs$delegate:Lf/c;

    sget-object p1, Lmiui/systemui/controlcenter/qs/QSController$qsListEndExcludeTileSpecs$2;->INSTANCE:Lmiui/systemui/controlcenter/qs/QSController$qsListEndExcludeTileSpecs$2;

    invoke-static {p1}, Lf/d;->a(Lf/t/c/a;)Lf/c;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/QSController;->qsListEndExcludeTileSpecs$delegate:Lf/c;

    new-instance p1, Lmiui/systemui/controlcenter/qs/QSController$qsListStartExcludeTileSpecs$2;

    invoke-direct {p1, p0}, Lmiui/systemui/controlcenter/qs/QSController$qsListStartExcludeTileSpecs$2;-><init>(Lmiui/systemui/controlcenter/qs/QSController;)V

    invoke-static {p1}, Lf/d;->a(Lf/t/c/a;)Lf/c;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/QSController;->qsListStartExcludeTileSpecs$delegate:Lf/c;

    new-instance p1, Lmiui/systemui/controlcenter/qs/QSController$qsListExcludeTileSpecs$2;

    invoke-direct {p1, p0}, Lmiui/systemui/controlcenter/qs/QSController$qsListExcludeTileSpecs$2;-><init>(Lmiui/systemui/controlcenter/qs/QSController;)V

    invoke-static {p1}, Lf/d;->a(Lf/t/c/a;)Lf/c;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/QSController;->qsListExcludeTileSpecs$delegate:Lf/c;

    new-instance p1, Lmiui/systemui/controlcenter/qs/QSController$_longClickToDetail$2;

    invoke-direct {p1, p0}, Lmiui/systemui/controlcenter/qs/QSController$_longClickToDetail$2;-><init>(Lmiui/systemui/controlcenter/qs/QSController;)V

    invoke-static {p1}, Lf/d;->a(Lf/t/c/a;)Lf/c;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/QSController;->_longClickToDetail$delegate:Lf/c;

    new-instance p1, Lmiui/systemui/controlcenter/qs/QSController$detailCallback$1;

    invoke-direct {p1, p0}, Lmiui/systemui/controlcenter/qs/QSController$detailCallback$1;-><init>(Lmiui/systemui/controlcenter/qs/QSController;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/QSController;->detailCallback:Lmiui/systemui/controlcenter/qs/QSController$detailCallback$1;

    return-void
.end method

.method public static final synthetic access$getContext(Lmiui/systemui/controlcenter/qs/QSController;)Landroid/content/Context;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getDetailRecord$p(Lmiui/systemui/controlcenter/qs/QSController;)Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->detailRecord:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    return-object p0
.end method

.method public static final synthetic access$getHost$p(Lmiui/systemui/controlcenter/qs/QSController;)Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

    return-object p0
.end method

.method public static final synthetic access$getResources(Lmiui/systemui/controlcenter/qs/QSController;)Landroid/content/res/Resources;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$handleShowDetail(Lmiui/systemui/controlcenter/qs/QSController;ZLmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lmiui/systemui/controlcenter/qs/QSController;->handleShowDetail(ZLmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V

    return-void
.end method

.method public static final synthetic access$setDetailRecord$p(Lmiui/systemui/controlcenter/qs/QSController;Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V
    .locals 0

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/QSController;->detailRecord:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    return-void
.end method

.method public static final synthetic access$supportMobileTilesStyle(Lmiui/systemui/controlcenter/qs/QSController;)Z
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/qs/QSController;->supportMobileTilesStyle()Z

    move-result p0

    return p0
.end method

.method private final getConfigCellularSharedSupport()Z
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->configCellularSharedSupport$delegate:Lf/c;

    invoke-interface {p0}, Lf/c;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private final get_longClickToDetail()Z
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->_longClickToDetail$delegate:Lf/c;

    invoke-interface {p0}, Lf/c;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private final handleShowDetail(ZLmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleShowDetail "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lmiui/systemui/controlcenter/qs/QSController;->detailRecord:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "QSController"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v3, v0, Lmiui/systemui/controlcenter/qs/QSController;->detailRecord:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    if-nez v3, :cond_0

    if-nez v1, :cond_0

    return-void

    :cond_0
    iget-object v3, v0, Lmiui/systemui/controlcenter/qs/QSController;->detailRecord:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_1

    move v3, v4

    goto :goto_0

    :cond_1
    move v3, v5

    :goto_0
    if-ne v3, v1, :cond_2

    iget-object v3, v0, Lmiui/systemui/controlcenter/qs/QSController;->detailRecord:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    if-ne v3, v2, :cond_2

    return-void

    :cond_2
    invoke-virtual/range {p2 .. p2}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getTile()Lcom/android/systemui/plugins/qs/QSTile;

    move-result-object v3

    const/4 v6, 0x0

    if-nez v3, :cond_3

    move-object v3, v6

    goto :goto_1

    :cond_3
    invoke-interface {v3}, Lcom/android/systemui/plugins/qs/QSTile;->getDetailAdapter()Lcom/android/systemui/plugins/qs/DetailAdapter;

    move-result-object v3

    :goto_1
    if-nez v3, :cond_4

    if-eqz v1, :cond_4

    return-void

    :cond_4
    invoke-virtual/range {p2 .. p2}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getTile()Lcom/android/systemui/plugins/qs/QSTile;

    move-result-object v3

    if-nez v3, :cond_5

    goto :goto_2

    :cond_5
    invoke-interface {v3, v1}, Lcom/android/systemui/plugins/qs/QSTile;->setDetailListening(Z)V

    :goto_2
    invoke-virtual/range {p2 .. p2}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getSpec()Ljava/lang/String;

    move-result-object v3

    const-string v7, "bt"

    invoke-static {v3, v7}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    goto :goto_3

    :cond_6
    const-string v4, "wifi"

    invoke-static {v3, v4}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    :goto_3
    move v10, v4

    if-eqz v1, :cond_7

    move-object v3, v2

    goto :goto_4

    :cond_7
    move-object v3, v6

    :goto_4
    iput-object v3, v0, Lmiui/systemui/controlcenter/qs/QSController;->detailRecord:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    if-eqz v1, :cond_c

    iget-object v1, v0, Lmiui/systemui/controlcenter/qs/QSController;->secondaryPanelRouter:Ld/a;

    invoke-interface {v1}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v1

    const-string v3, "secondaryPanelRouter.get()"

    invoke-static {v1, v3}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;

    iget-object v3, v0, Lmiui/systemui/controlcenter/qs/QSController;->detail:Ld/a;

    invoke-interface {v3}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v3

    const-string v4, "detail.get()"

    invoke-static {v3, v4}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter$SecondaryPanel;

    new-instance v4, Lmiui/systemui/controlcenter/panel/detail/DetailPanelController$DetailAdapterWrapper;

    invoke-virtual/range {p2 .. p2}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getTile()Lcom/android/systemui/plugins/qs/QSTile;

    move-result-object v7

    if-nez v7, :cond_8

    goto :goto_5

    :cond_8
    invoke-interface {v7}, Lcom/android/systemui/plugins/qs/QSTile;->getDetailAdapter()Lcom/android/systemui/plugins/qs/DetailAdapter;

    move-result-object v6

    :goto_5
    move-object v8, v6

    invoke-virtual/range {p2 .. p2}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Base;->getHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;

    move-result-object v6

    if-eqz v6, :cond_b

    move-object v9, v6

    check-cast v9, Lmiui/systemui/controlcenter/panel/detail/DetailPanelAnimator$FromView;

    invoke-virtual/range {p2 .. p2}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Base;->getHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;

    move-result-object v2

    if-nez v2, :cond_9

    :goto_6
    move v11, v5

    goto :goto_7

    :cond_9
    invoke-virtual {v2}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;->getOwner()Lmiui/systemui/controlcenter/panel/main/MainPanelContent;

    move-result-object v2

    if-nez v2, :cond_a

    goto :goto_6

    :cond_a
    invoke-interface {v2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent;->getRightOrLeft()Z

    move-result v5

    goto :goto_6

    :goto_7
    iget-object v12, v0, Lmiui/systemui/controlcenter/qs/QSController;->detailCallback:Lmiui/systemui/controlcenter/qs/QSController$detailCallback$1;

    const/4 v13, 0x0

    const/16 v14, 0x20

    const/4 v15, 0x0

    move-object v7, v4

    invoke-direct/range {v7 .. v15}, Lmiui/systemui/controlcenter/panel/detail/DetailPanelController$DetailAdapterWrapper;-><init>(Lcom/android/systemui/plugins/qs/DetailAdapter;Lmiui/systemui/controlcenter/panel/detail/DetailPanelAnimator$FromView;ZZLmiui/systemui/controlcenter/panel/detail/DetailPanelController$DetailCallback;ZILf/t/d/g;)V

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0xc

    const/16 v17, 0x0

    move-object v11, v1

    move-object v12, v3

    move-object v13, v4

    invoke-static/range {v11 .. v17}, Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;->routeTo$default(Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter$SecondaryPanel;Ljava/lang/Object;ZZILjava/lang/Object;)V

    goto :goto_8

    :cond_b
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type miui.systemui.controlcenter.panel.detail.DetailPanelAnimator.FromView"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    iget-object v0, v0, Lmiui/systemui/controlcenter/qs/QSController;->secondaryPanelRouter:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;->routeToMain()V

    :goto_8
    return-void
.end method

.method private final isSystemUISupportShareNetwork()Z
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->isSystemUISupportShareNetwork$delegate:Lf/c;

    invoke-interface {p0}, Lf/c;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static final showMessage$lambda-0(Lmiui/systemui/controlcenter/qs/QSController;Ljava/lang/CharSequence;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$msg"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->headerController:Ld/a;

    invoke-interface {p0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;

    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->showMessage(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private final supportMobileTilesStyle()Z
    .locals 3

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->isDataCapable()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    sget-boolean v0, Lmiui/systemui/controlcenter/qs/QSController;->PAD_SHARE_NETWORK_ENABLED:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    :cond_1
    invoke-direct {p0}, Lmiui/systemui/controlcenter/qs/QSController;->getConfigCellularSharedSupport()Z

    move-result v0

    const-string v2, "QSController"

    if-nez v0, :cond_2

    const-string p0, "supportMobileTilesStyle configCellularSharedSupport false"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_2
    invoke-direct {p0}, Lmiui/systemui/controlcenter/qs/QSController;->isSystemUISupportShareNetwork()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "supportMobileTilesStyle isSystemUISupportShareNetwork "

    invoke-static {v1, v0}, Lf/t/d/l;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lmiui/systemui/controlcenter/qs/QSController;->isSystemUISupportShareNetwork()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final addTile(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V
    .locals 1

    const-string v0, "record"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->qsListController:Ld/a;

    invoke-interface {p0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;

    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->addTile(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V

    return-void
.end method

.method public final fireScanStateChanged(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;Z)V
    .locals 1

    const-string v0, "record"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/qs/QSController;->detailRecord:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    if-ne p1, v0, :cond_0

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->detail:Ld/a;

    invoke-interface {p0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/panel/detail/DetailPanelController;

    invoke-virtual {p0, p2}, Lmiui/systemui/controlcenter/panel/detail/DetailPanelController;->onScanStateChanged(Z)V

    :cond_0
    return-void
.end method

.method public final fireScanStateChanged(Z)V
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->detail:Ld/a;

    invoke-interface {p0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/panel/detail/DetailPanelController;

    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/panel/detail/DetailPanelController;->onScanStateChanged(Z)V

    return-void
.end method

.method public final fireToggleStateChanged(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;Z)V
    .locals 1

    const-string v0, "record"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/qs/QSController;->detailRecord:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;

    if-ne p1, v0, :cond_0

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->detail:Ld/a;

    invoke-interface {p0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/panel/detail/DetailPanelController;

    invoke-virtual {p0, p2}, Lmiui/systemui/controlcenter/panel/detail/DetailPanelController;->onToggleStateChanged(Z)V

    :cond_0
    return-void
.end method

.method public final getCardStyleTileSpecs()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->cardStyleTileSpecs$delegate:Lf/c;

    invoke-interface {p0}, Lf/c;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public final getLongClickToDetail()Z
    .locals 1

    invoke-direct {p0}, Lmiui/systemui/controlcenter/qs/QSController;->get_longClickToDetail()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    invoke-interface {p0}, Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;->isSuperPowerMode()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final getQsListController()Ld/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/qs/QSListController;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->qsListController:Ld/a;

    return-object p0
.end method

.method public final getQsListEndExcludeTileSpecs()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->qsListEndExcludeTileSpecs$delegate:Lf/c;

    invoke-interface {p0}, Lf/c;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public final getQsListExcludeTileSpecs()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->qsListExcludeTileSpecs$delegate:Lf/c;

    invoke-interface {p0}, Lf/c;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public final getQsListStartExcludeTileSpecs()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->qsListStartExcludeTileSpecs$delegate:Lf/c;

    invoke-interface {p0}, Lf/c;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public final getVoWifiTileSpecs()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->voWifiTileSpecs$delegate:Lf/c;

    invoke-interface {p0}, Lf/c;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public final removeTile(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V
    .locals 1

    const-string v0, "record"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->qsListController:Ld/a;

    invoke-interface {p0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;

    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->removeTile(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V

    return-void
.end method

.method public final showDetail(ZLmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V
    .locals 2

    const-string v0, "record"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController;->handler:Lmiui/systemui/controlcenter/qs/QSController$handler$1;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v1, p1, v0, p2}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public final showMessage(Ljava/lang/CharSequence;)V
    .locals 2

    const-string v0, "msg"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/qs/QSController;->handler:Lmiui/systemui/controlcenter/qs/QSController$handler$1;

    new-instance v1, Lh/a/e/c/a;

    invoke-direct {v1, p0, p1}, Lh/a/e/c/a;-><init>(Lmiui/systemui/controlcenter/qs/QSController;Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
