.class public final Lmiui/systemui/controlcenter/panel/main/MainPanelController;
.super Lmiui/systemui/controlcenter/utils/ControlCenterViewController;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmiui/systemui/controlcenter/panel/main/MainPanelController$ScrollHelper;,
        Lmiui/systemui/controlcenter/panel/main/MainPanelController$Companion;,
        Lmiui/systemui/controlcenter/panel/main/MainPanelController$WhenMappings;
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
.field public static final Companion:Lmiui/systemui/controlcenter/panel/main/MainPanelController$Companion;

.field public static final TAG:Ljava/lang/String; = "MainPanelController"


# instance fields
.field public final distributor:Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;

.field public final expandController:Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;

.field public final gestureDispatcher:Lmiui/systemui/controlcenter/windowview/GestureDispatcher;

.field public final headerController:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;

.field public final horizontalMainPanel:Landroid/widget/LinearLayout;

.field public final leftMainPanel:Landroidx/recyclerview/widget/RecyclerView;

.field public final lifecycle:Landroidx/lifecycle/Lifecycle;

.field public final mainPanelAnimController:Lmiui/systemui/controlcenter/panel/main/MainPanelAnimController;

.field public final mainPanelOutline:Lmiui/systemui/controlcenter/panel/main/MainPanelController$mainPanelOutline$1;

.field public final modeController:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

.field public panelMargin:I

.field public panelWidth:I

.field public final qsController:Lmiui/systemui/controlcenter/qs/QSController;

.field public final rightMainPanel:Landroidx/recyclerview/widget/RecyclerView;

.field public final secondaryPanelRouter:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;",
            ">;"
        }
    .end annotation
.end field

.field public final spreadRowsAnimator:Lmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator;

.field public final touchController:Lmiui/systemui/controlcenter/panel/main/MainPanelTouchController;

.field public useSeparatedPanels:Ljava/lang/Boolean;

.field public final volumeSliderController:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;

.field public final windowViewController:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmiui/systemui/controlcenter/panel/main/MainPanelController$Companion;-><init>(Lf/t/d/g;)V

    sput-object v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->Companion:Lmiui/systemui/controlcenter/panel/main/MainPanelController$Companion;

    return-void
.end method

.method public constructor <init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/LinearLayout;Landroidx/lifecycle/Lifecycle;Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;Lmiui/systemui/controlcenter/panel/main/MainPanelAnimController;Lmiui/systemui/controlcenter/panel/main/MainPanelTouchController;Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;Ld/a;Lmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator;Lmiui/systemui/controlcenter/windowview/GestureDispatcher;Lmiui/systemui/controlcenter/qs/QSController;Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;Ld/a;)V
    .locals 16
    .param p1    # Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$WindowView;
        .end annotation
    .end param
    .param p2    # Landroidx/recyclerview/widget/RecyclerView;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$RightMainPanel;
        .end annotation
    .end param
    .param p3    # Landroidx/recyclerview/widget/RecyclerView;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$LeftMainPanel;
        .end annotation
    .end param
    .param p4    # Landroid/widget/LinearLayout;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$MainPanelContainer;
        .end annotation
    .end param
    .param p5    # Landroidx/lifecycle/Lifecycle;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$ControlCenter;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;",
            "Landroidx/recyclerview/widget/RecyclerView;",
            "Landroidx/recyclerview/widget/RecyclerView;",
            "Landroid/widget/LinearLayout;",
            "Landroidx/lifecycle/Lifecycle;",
            "Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;",
            "Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;",
            "Lmiui/systemui/controlcenter/panel/main/MainPanelAnimController;",
            "Lmiui/systemui/controlcenter/panel/main/MainPanelTouchController;",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;",
            "Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;",
            ">;",
            "Lmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator;",
            "Lmiui/systemui/controlcenter/windowview/GestureDispatcher;",
            "Lmiui/systemui/controlcenter/qs/QSController;",
            "Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    move-object/from16 v9, p10

    move-object/from16 v10, p11

    move-object/from16 v11, p12

    move-object/from16 v12, p13

    move-object/from16 v13, p14

    move-object/from16 v14, p15

    move-object/from16 v15, p16

    const-string v0, "windowView"

    move-object/from16 v15, p1

    invoke-static {v15, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "rightMainPanel"

    invoke-static {v1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "leftMainPanel"

    invoke-static {v2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "horizontalMainPanel"

    invoke-static {v3, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lifecycle"

    invoke-static {v4, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "modeController"

    invoke-static {v5, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headerController"

    invoke-static {v6, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainPanelAnimController"

    invoke-static {v7, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "touchController"

    invoke-static {v8, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "expandController"

    invoke-static {v9, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "volumeSliderController"

    invoke-static {v10, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowViewController"

    invoke-static {v11, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spreadRowsAnimator"

    invoke-static {v12, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gestureDispatcher"

    invoke-static {v13, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "qsController"

    invoke-static {v14, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "distributor"

    move-object/from16 v15, p16

    invoke-static {v15, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "secondaryPanelRouter"

    move-object/from16 v15, p17

    invoke-static {v15, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p1}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;-><init>(Landroid/view/View;)V

    move-object/from16 v0, p0

    iput-object v1, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->rightMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    iput-object v2, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->leftMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    iput-object v3, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->horizontalMainPanel:Landroid/widget/LinearLayout;

    iput-object v4, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->lifecycle:Landroidx/lifecycle/Lifecycle;

    iput-object v5, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->modeController:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    iput-object v6, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->headerController:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;

    iput-object v7, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->mainPanelAnimController:Lmiui/systemui/controlcenter/panel/main/MainPanelAnimController;

    iput-object v8, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->touchController:Lmiui/systemui/controlcenter/panel/main/MainPanelTouchController;

    iput-object v9, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->expandController:Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;

    iput-object v10, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->volumeSliderController:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;

    iput-object v11, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->windowViewController:Ld/a;

    iput-object v12, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->spreadRowsAnimator:Lmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator;

    iput-object v13, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->gestureDispatcher:Lmiui/systemui/controlcenter/windowview/GestureDispatcher;

    iput-object v14, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->qsController:Lmiui/systemui/controlcenter/qs/QSController;

    move-object/from16 v1, p16

    iput-object v1, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->distributor:Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;

    iput-object v15, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->secondaryPanelRouter:Ld/a;

    new-instance v1, Lmiui/systemui/controlcenter/panel/main/MainPanelController$mainPanelOutline$1;

    invoke-direct {v1, v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController$mainPanelOutline$1;-><init>(Lmiui/systemui/controlcenter/panel/main/MainPanelController;)V

    iput-object v1, v0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->mainPanelOutline:Lmiui/systemui/controlcenter/panel/main/MainPanelController$mainPanelOutline$1;

    return-void
.end method

.method public static final synthetic access$checkScroll(Lmiui/systemui/controlcenter/panel/main/MainPanelController;)V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->checkScroll()V

    return-void
.end method

.method public static final synthetic access$getHorizontalMainPanel$p(Lmiui/systemui/controlcenter/panel/main/MainPanelController;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->horizontalMainPanel:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method public static final synthetic access$getResources(Lmiui/systemui/controlcenter/panel/main/MainPanelController;)Landroid/content/res/Resources;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    return-object p0
.end method

.method private final checkScroll()V
    .locals 1

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->leftMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->checkScroll$scrolledToTop(Landroidx/recyclerview/widget/RecyclerView;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->rightMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->checkScroll$scrolledToTop(Landroidx/recyclerview/widget/RecyclerView;)Z

    :cond_0
    return-void
.end method

.method public static final checkScroll$scrolledToTop(Landroidx/recyclerview/widget/RecyclerView;)Z
    .locals 1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p0

    instance-of v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v0, :cond_0

    check-cast p0, Landroidx/recyclerview/widget/LinearLayoutManager;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const/4 v0, 0x0

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstCompletelyVisibleItemPosition()I

    move-result p0

    if-nez p0, :cond_2

    const/4 v0, 0x1

    :cond_2
    :goto_1
    return v0
.end method

.method public static final onCreate$lambda-1$lambda-0(Lmiui/systemui/controlcenter/panel/main/MainPanelController;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->exit()V

    return-void
.end method

.method public static final onCreate$lambda-3$lambda-2(Lmiui/systemui/controlcenter/panel/main/MainPanelController;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->exit()V

    return-void
.end method

.method private final setUseSeparatedPanels(Ljava/lang/Boolean;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->useSeparatedPanels:Ljava/lang/Boolean;

    invoke-static {p1, v0}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->useSeparatedPanels:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->horizontalMainPanel:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->leftMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lmiui/systemui/controlcenter/R$dimen;->control_center_horizontal_margin_center:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->panelMargin:I

    sget-object v0, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->leftMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    iget v2, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->panelMargin:I

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lmiui/systemui/util/CommonUtils;->setMarginEnd$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IZILjava/lang/Object;)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->horizontalMainPanel:Landroid/widget/LinearLayout;

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->leftMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    :goto_0
    return-void
.end method

.method private final updatePanelSize()V
    .locals 14

    sget-object v0, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->leftMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    iget v2, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->panelWidth:I

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lmiui/systemui/util/CommonUtils;->setLayoutSize$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IIZILjava/lang/Object;)V

    sget-object v7, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    iget-object v8, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->rightMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    iget v9, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->panelWidth:I

    const/4 v10, -0x1

    const/4 v11, 0x0

    const/4 v12, 0x4

    const/4 v13, 0x0

    invoke-static/range {v7 .. v13}, Lmiui/systemui/util/CommonUtils;->setLayoutSize$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IIZILjava/lang/Object;)V

    return-void
.end method

.method private final updatePanelStyle()V
    .locals 4

    sget-object v0, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {v0}, Lmiui/systemui/util/CommonUtils;->getIS_FOLD()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {v0}, Lmiui/systemui/util/CommonUtils;->getIS_TABLET()Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_0
    sget-object v0, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->rightMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Lmiui/systemui/util/CommonUtils;->getForceVertical()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lmiui/systemui/controlcenter/R$dimen;->control_center_force_vertical_margin_end:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lmiui/systemui/util/CommonUtils;->setMarginEnd(Landroid/view/View;IZ)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->horizontalMainPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    instance-of v1, v0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v1, :cond_4

    move-object v1, v0

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    sget-object v2, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {v2}, Lmiui/systemui/util/CommonUtils;->useAlignEndStyle()Z

    move-result v2

    if-eqz v2, :cond_3

    const v2, 0x800005

    goto :goto_1

    :cond_3
    const/16 v2, 0x11

    :goto_1
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->horizontalMainPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p0, v0}, Landroid/widget/FrameLayout;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    :goto_2
    return-void
.end method

.method private final updateResources()V
    .locals 3

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->suppressLayout(Z)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lmiui/systemui/controlcenter/R$dimen;->control_center_universal_4_rows_with_margin_size:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->panelWidth:I

    iget v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->panelWidth:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "update panel width to "

    invoke-static {v2, v0}, Lf/t/d/l;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "MainPanelController"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v2}, Lmiui/systemui/util/CommonUtils;->getInVerticalMode(Landroid/content/Context;)Z

    move-result v0

    xor-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->setUseSeparatedPanels(Ljava/lang/Boolean;)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->updatePanelStyle()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->updatePanelSize()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->updateTopPadding()V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->suppressLayout(Z)V

    return-void
.end method

.method private final updateTopPadding()V
    .locals 3

    sget-object v0, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {v0}, Lmiui/systemui/util/CommonUtils;->useAlignEndStyle()Z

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
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lmiui/systemui/controlcenter/R$dimen;->new_header_bottom_padding:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lmiui/systemui/controlcenter/R$dimen;->control_center_universal_margin:I

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string v0, "update top padding "

    invoke-static {v0, p0}, Lf/t/d/l;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "MainPanelController"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public final exit()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->modeController:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->getMode()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    move-result-object v0

    sget-object v1, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;->MODE_NORMAL:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->expandController:Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;

    const/4 v0, 0x1

    invoke-virtual {p0, v0, v0}, Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;->hidePanel(ZZ)V

    :cond_0
    return-void
.end method

.method public final exitOrHide()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->modeController:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->getMode()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    move-result-object v0

    sget-object v1, Lmiui/systemui/controlcenter/panel/main/MainPanelController$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->modeController:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    sget-object v1, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;->MODE_NORMAL:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->qsController:Lmiui/systemui/controlcenter/qs/QSController;

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/qs/QSController;->getQsListController()Ld/a;

    move-result-object p0

    invoke-interface {p0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSListController;->getTileCustomized()Z

    move-result p0

    invoke-virtual {v0, v1, p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->changeMode(Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;I)V

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->expandController:Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;

    invoke-virtual {p0, v1, v1}, Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;->hidePanel(ZZ)V

    :goto_0
    return-void
.end method

.method public final getBlockSwitchToNPV()Z
    .locals 4

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->secondaryPanelRouter:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "secondaryPanelRouter.get()"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v2, v1, v3}, Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;->isInMainPanel$default(Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->modeController:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->getMode()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    move-result-object p0

    sget-object v0, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;->MODE_NORMAL:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    if-eq p0, v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1
.end method

.method public getChildControllers()Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lmiui/systemui/controlcenter/utils/ControlCenterViewController<",
            "+",
            "Landroid/view/ViewGroup;",
            ">;>;"
        }
    .end annotation

    const/4 v0, 0x7

    new-array v0, v0, [Lmiui/systemui/controlcenter/utils/ControlCenterViewController;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->modeController:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->qsController:Lmiui/systemui/controlcenter/qs/QSController;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->distributor:Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->mainPanelAnimController:Lmiui/systemui/controlcenter/panel/main/MainPanelAnimController;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->headerController:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->spreadRowsAnimator:Lmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->touchController:Lmiui/systemui/controlcenter/panel/main/MainPanelTouchController;

    const/4 v1, 0x6

    aput-object p0, v0, v1

    invoke-static {v0}, Lf/o/k;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getChildControllers()Ljava/util/Collection;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->getChildControllers()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public final getExpandController()Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->expandController:Lmiui/systemui/controlcenter/windowview/ControlCenterExpandController;

    return-object p0
.end method

.method public final getHeaderController()Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->headerController:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;

    return-object p0
.end method

.method public final getModeController()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->modeController:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    return-object p0
.end method

.method public final getPanelMargin()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->panelMargin:I

    return p0
.end method

.method public final getPanelWidth()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->panelWidth:I

    return p0
.end method

.method public final getSpreadRowsAnimator()Lmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->spreadRowsAnimator:Lmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator;

    return-object p0
.end method

.method public final getTouchController()Lmiui/systemui/controlcenter/panel/main/MainPanelTouchController;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->touchController:Lmiui/systemui/controlcenter/panel/main/MainPanelTouchController;

    return-object p0
.end method

.method public final getTruePanelWidth()I
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->useSeparatedPanels:Ljava/lang/Boolean;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->panelWidth:I

    mul-int/lit8 v0, v0, 0x2

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->panelMargin:I

    add-int/2addr v0, p0

    goto :goto_0

    :cond_0
    iget v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->panelWidth:I

    :goto_0
    return v0
.end method

.method public final getUseSeparatedPanels()Ljava/lang/Boolean;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->useSeparatedPanels:Ljava/lang/Boolean;

    return-object p0
.end method

.method public onChildrenCreated()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->spreadRowsAnimator:Lmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator;

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->mainPanelOutline:Lmiui/systemui/controlcenter/panel/main/MainPanelController$mainPanelOutline$1;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Lmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator;->addListener(ILmiui/systemui/controlcenter/panel/main/anim/SpreadRowsAnimator$Listener;)V

    return-void
.end method

.method public onConfigurationChanged(I)V
    .locals 3

    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->orientationChanged(I)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v1, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v1, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->dimensionsChanged(I)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->updateResources()V

    sget-object p1, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {p1}, Lmiui/systemui/util/CommonUtils;->getForceVertical()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->modeController:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    sget-object v1, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;->MODE_NORMAL:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    const/4 v2, 0x2

    invoke-virtual {p1, v1, v2}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->changeMode(Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;I)V

    :cond_1
    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->scrollToTop()V

    :cond_2
    return-void
.end method

.method public onCreate()V
    .locals 6

    invoke-super {p0}, Lmiui/systemui/util/ViewController;->onCreate()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->distributor:Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;->distributePanels$default(Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;ZILjava/lang/Object;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->rightMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setItemViewCacheSize(I)V

    iget-object v4, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->distributor:Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;

    invoke-virtual {v4}, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;->getRightAdapter()Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelAdapter;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    instance-of v4, v0, Lmiui/systemui/controlcenter/widget/MainPanelRecyclerView;

    if-eqz v4, :cond_0

    move-object v4, v0

    check-cast v4, Lmiui/systemui/controlcenter/widget/MainPanelRecyclerView;

    goto :goto_0

    :cond_0
    move-object v4, v2

    :goto_0
    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    iget-object v5, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->gestureDispatcher:Lmiui/systemui/controlcenter/windowview/GestureDispatcher;

    invoke-virtual {v4, v5}, Lmiui/systemui/controlcenter/widget/MainPanelRecyclerView;->createGestureHelper(Lmiui/systemui/controlcenter/windowview/GestureDispatcher;)Lmiui/systemui/controlcenter/windowview/GestureDispatcher$GestureHelper;

    :goto_1
    new-instance v4, Lh/a/e/a/d/c;

    invoke-direct {v4, p0}, Lh/a/e/a/d/c;-><init>(Lmiui/systemui/controlcenter/panel/main/MainPanelController;)V

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Lmiui/systemui/controlcenter/panel/main/MainPanelController$ScrollHelper;

    invoke-direct {v4, p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController$ScrollHelper;-><init>(Lmiui/systemui/controlcenter/panel/main/MainPanelController;)V

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->leftMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setItemViewCacheSize(I)V

    invoke-virtual {v0}, Landroid/view/ViewGroup;->invalidateOutline()V

    iget-object v3, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->distributor:Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;

    invoke-virtual {v3}, Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;->getLeftAdapter()Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelAdapter;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    instance-of v3, v0, Lmiui/systemui/controlcenter/widget/MainPanelRecyclerView;

    if-eqz v3, :cond_2

    move-object v2, v0

    check-cast v2, Lmiui/systemui/controlcenter/widget/MainPanelRecyclerView;

    :cond_2
    if-nez v2, :cond_3

    goto :goto_2

    :cond_3
    iget-object v3, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->gestureDispatcher:Lmiui/systemui/controlcenter/windowview/GestureDispatcher;

    invoke-virtual {v2, v3}, Lmiui/systemui/controlcenter/widget/MainPanelRecyclerView;->createGestureHelper(Lmiui/systemui/controlcenter/windowview/GestureDispatcher;)Lmiui/systemui/controlcenter/windowview/GestureDispatcher$GestureHelper;

    :goto_2
    new-instance v2, Lh/a/e/a/d/a;

    invoke-direct {v2, p0}, Lh/a/e/a/d/a;-><init>(Lmiui/systemui/controlcenter/panel/main/MainPanelController;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Lmiui/systemui/controlcenter/panel/main/MainPanelController$ScrollHelper;

    invoke-direct {v2, p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController$ScrollHelper;-><init>(Lmiui/systemui/controlcenter/panel/main/MainPanelController;)V

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->horizontalMainPanel:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->rightMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->horizontalMainPanel:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->mainPanelOutline:Lmiui/systemui/controlcenter/panel/main/MainPanelController$mainPanelOutline$1;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->horizontalMainPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->updateResources()V

    return-void
.end method

.method public final onKeyEvent(Landroid/view/KeyEvent;)Ljava/lang/Boolean;
    .locals 4

    const-string v0, "event"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/16 v0, 0x52

    if-eq p1, v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->exitOrHide()V

    :goto_0
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_2
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->modeController:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->getMode()Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    move-result-object v0

    sget-object v3, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;->MODE_NORMAL:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    if-eq v0, v3, :cond_3

    return-object v1

    :cond_3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 v0, 0x18

    if-eq p1, v0, :cond_5

    const/16 v0, 0x19

    if-eq p1, v0, :cond_4

    :goto_1
    return-object v1

    :cond_4
    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->volumeSliderController:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->changeVolume(Z)V

    goto :goto_0

    :cond_5
    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->volumeSliderController:Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;

    invoke-virtual {p0, v2}, Lmiui/systemui/controlcenter/panel/main/volume/VolumeSliderController;->changeVolume(Z)V

    goto :goto_0
.end method

.method public onResume()V
    .locals 1

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->rightMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->headerController:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->asView()Landroid/widget/FrameLayout;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const-string p0, "MainPanelController"

    const-string v0, "panel is not visible when expanded."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method public onStop()V
    .locals 2

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->scrollToTop()V

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->modeController:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;

    sget-object v0, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;->MODE_NORMAL:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController;->changeMode(Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;I)V

    return-void
.end method

.method public final scrollToTop()V
    .locals 1

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->rightMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    check-cast v0, Lmiui/systemui/controlcenter/widget/MainPanelRecyclerView;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/widget/MainPanelRecyclerView;->scrollToTop()V

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->leftMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    check-cast p0, Lmiui/systemui/controlcenter/widget/MainPanelRecyclerView;

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/widget/MainPanelRecyclerView;->scrollToTop()V

    return-void
.end method

.method public final shouldDrawTransparentEdge(Landroid/view/View;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final smoothScrollToTop()Z
    .locals 1

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->rightMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    check-cast v0, Lmiui/systemui/controlcenter/widget/MainPanelRecyclerView;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/widget/MainPanelRecyclerView;->smoothScrollToTop()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/MainPanelController;->leftMainPanel:Landroidx/recyclerview/widget/RecyclerView;

    check-cast p0, Lmiui/systemui/controlcenter/widget/MainPanelRecyclerView;

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/widget/MainPanelRecyclerView;->smoothScrollToTop()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
