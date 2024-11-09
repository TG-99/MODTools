.class public final Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;
.super Lmiui/systemui/controlcenter/utils/ControlCenterViewController;
.source ""

# interfaces
.implements Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmiui/systemui/controlcenter/utils/ControlCenterViewController<",
        "Landroidx/constraintlayout/widget/ConstraintLayout;",
        ">;",
        "Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;"
    }
.end annotation

.annotation runtime Lmiui/systemui/controlcenter/dagger/ControlCenterScope;
.end annotation


# static fields
.field public static final Companion:Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$Companion;

.field public static final DATE_VIEW_RES:Ljava/lang/String; = "control_center_date_view"

.field public static final FAKE_STATUS_BAR_RES:Ljava/lang/String; = "control_center_status_bar"

.field public static final SETUP_LEGACY_HEADER:Ljava/lang/String; = "setup_legacy_header"

.field public static final TAG:Ljava/lang/String; = "LegacyHeaderViewsController"

.field public static final TARGET_LEGACY_HEADER:Ljava/lang/String; = "target_legacy_header"


# instance fields
.field public _animating:Z

.field public anim:Lmiuix/animation/IStateStyle;

.field public animCompleteAction:Lf/t/c/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lf/t/c/a<",
            "Lf/n;",
            ">;"
        }
    .end annotation
.end field

.field public animConfig:Lmiuix/animation/base/AnimConfig;

.field public dateView:Landroid/widget/TextView;

.field public final optionalFakeStatusBarViewController:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;",
            ">;"
        }
    .end annotation
.end field

.field public shown:Z

.field public statusBar:Landroid/view/View;

.field public final sysUIRes:Lmiui/systemui/util/SystemUIResourcesHelper;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$Companion;-><init>(Lf/t/d/g;)V

    sput-object v0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->Companion:Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/widget/FrameLayout;Lmiui/systemui/util/SystemUIResourcesHelper;Ljava/util/Optional;)V
    .locals 1
    .param p1    # Landroid/widget/FrameLayout;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$MainPanelHeader;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/FrameLayout;",
            "Lmiui/systemui/util/SystemUIResourcesHelper;",
            "Ljava/util/Optional<",
            "Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;",
            ">;)V"
        }
    .end annotation

    const-string v0, "mainPanelHeader"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sysUIRes"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "optionalFakeStatusBarViewController"

    invoke-static {p3, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    sget v0, Lmiui/systemui/controlcenter/R$id;->legacy_header:I

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lmiui/systemui/widget/ConstraintLayout;

    const-string v0, "mainPanelHeader.legacy_header"

    invoke-static {p1, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->sysUIRes:Lmiui/systemui/util/SystemUIResourcesHelper;

    iput-object p3, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->optionalFakeStatusBarViewController:Ljava/util/Optional;

    return-void
.end method

.method public static final synthetic access$completeAnim(Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;)V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->completeAnim()V

    return-void
.end method

.method public static final synthetic access$getAnim$p(Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;)Lmiuix/animation/IStateStyle;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->anim:Lmiuix/animation/IStateStyle;

    return-object p0
.end method

.method public static final synthetic access$getAnimConfig$p(Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;)Lmiuix/animation/base/AnimConfig;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->animConfig:Lmiuix/animation/base/AnimConfig;

    return-object p0
.end method

.method public static final synthetic access$getContext(Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;)Landroid/content/Context;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getResources(Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;)Landroid/content/res/Resources;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getShown$p(Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;)Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->shown:Z

    return p0
.end method

.method public static final synthetic access$getView(Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;)Landroidx/constraintlayout/widget/ConstraintLayout;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    return-object p0
.end method

.method public static final synthetic access$setAnim$p(Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;Lmiuix/animation/IStateStyle;)V
    .locals 0

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->anim:Lmiuix/animation/IStateStyle;

    return-void
.end method

.method public static final synthetic access$setAnimConfig$p(Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;Lmiuix/animation/base/AnimConfig;)V
    .locals 0

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->animConfig:Lmiuix/animation/base/AnimConfig;

    return-void
.end method

.method private final completeAnim()V
    .locals 2

    const-string v0, "LegacyHeaderViewsController"

    const-string v1, "completeAnim"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->_animating:Z

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->animCompleteAction:Lf/t/c/a;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Lf/t/c/a;->invoke()Ljava/lang/Object;

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->animCompleteAction:Lf/t/c/a;

    return-void
.end method

.method private final createStatusBarViews()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->optionalFakeStatusBarViewController:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->sysUIRes:Lmiui/systemui/util/SystemUIResourcesHelper;

    const-string v1, "control_center_status_bar"

    invoke-interface {v0, v1}, Lmiui/systemui/util/SystemUIResourcesHelper;->inflateLayout(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->statusBar:Landroid/view/View;

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->sysUIRes:Lmiui/systemui/util/SystemUIResourcesHelper;

    const-string v1, "control_center_date_view"

    invoke-interface {v0, v1}, Lmiui/systemui/util/SystemUIResourcesHelper;->inflateLayout(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->dateView:Landroid/widget/TextView;

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$createStatusBarViews$1;

    invoke-direct {v0, p0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$createStatusBarViews$1;-><init>(Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;)V

    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->execute(Lf/t/c/p;)V

    return-void
.end method

.method private final execute(Lf/t/c/p;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lf/t/c/p<",
            "-",
            "Landroid/view/View;",
            "-",
            "Landroid/widget/TextView;",
            "Lf/n;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->statusBar:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->dateView:Landroid/widget/TextView;

    invoke-static {}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->ccHideDate()Z

    move-result v2

    if-nez v2, :cond_cchidedate

    goto :goto_setup

    :cond_cchidedate
    const/16 v2, 0x8

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_setup
    if-nez p0, :cond_1

    return-void

    :cond_1
    invoke-interface {p1, v0, p0}, Lf/t/c/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final updateColors()V
    .locals 1

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$updateColors$1;

    invoke-direct {v0, p0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$updateColors$1;-><init>(Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;)V

    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->execute(Lf/t/c/p;)V

    return-void
.end method

.method private final updateConstraint()V
    .locals 1

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$updateConstraint$1;

    invoke-direct {v0, p0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$updateConstraint$1;-><init>(Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;)V

    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->execute(Lf/t/c/p;)V

    return-void
.end method

.method private final updateSize()V
    .locals 1

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$updateSize$1;

    invoke-direct {v0, p0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$updateSize$1;-><init>(Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;)V

    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->execute(Lf/t/c/p;)V

    return-void
.end method

.method private final updateVisibility()V
    .locals 1

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$updateVisibility$1;

    invoke-direct {v0, p0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$updateVisibility$1;-><init>(Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;)V

    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->execute(Lf/t/c/p;)V

    return-void
.end method


# virtual methods
.method public getAnimating()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->_animating:Z

    return p0
.end method

.method public final getAvailable()Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;
    .locals 3

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->statusBar:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->dateView:Landroid/widget/TextView;

    invoke-static {}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->ccHideDate()Z

    move-result v2

    if-nez v2, :cond_cchidedate

    goto :goto_setup

    :cond_cchidedate
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    :goto_setup
    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public onApplyPaddings(IIII)V
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup;->setPaddingRelative(IIII)V

    return-void
.end method

.method public onConfigurationChanged(I)V
    .locals 1

    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->orientationChanged(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->updateVisibility()V

    :cond_0
    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->dimensionsChanged(I)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->updateSize()V

    :cond_1
    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->colorsChanged(I)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->updateColors()V

    :cond_2
    return-void
.end method

.method public onCreate()V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->createStatusBarViews()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->updateConstraint()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->updateVisibility()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$onDestroy$1;

    invoke-direct {v0, p0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController$onDestroy$1;-><init>(Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;)V

    invoke-direct {p0, v0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->execute(Lf/t/c/p;)V

    return-void
.end method

.method public onExpandChange(F)V
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setTranslationY(F)V

    return-void
.end method

.method public show(ZZLf/t/c/a;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Lf/t/c/a<",
            "Lf/n;",
            ">;)V"
        }
    .end annotation

    const-string v0, "completeAction"

    invoke-static {p3, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p3, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->animCompleteAction:Lf/t/c/a;

    iget-boolean p3, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->shown:Z

    if-ne p3, p1, :cond_0

    iget-boolean p3, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->_animating:Z

    if-nez p3, :cond_0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->completeAnim()V

    return-void

    :cond_0
    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->shown:Z

    const/4 p3, 0x2

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz p2, :cond_4

    iput-boolean v3, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->_animating:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {p2, v4}, Landroid/view/ViewGroup;->setVisibility(I)V

    :cond_1
    iget-object p2, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->anim:Lmiuix/animation/IStateStyle;

    if-nez p2, :cond_2

    goto :goto_4

    :cond_2
    new-array v2, v2, [Ljava/lang/Object;

    sget-object v5, Lmiuix/animation/property/ViewProperty;->ALPHA:Lmiuix/animation/property/ViewProperty;

    aput-object v5, v2, v4

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    move v0, v1

    :goto_0
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    aput-object p1, v2, v3

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->animConfig:Lmiuix/animation/base/AnimConfig;

    aput-object p0, v2, p3

    invoke-interface {p2, v2}, Lmiuix/animation/IStateStyle;->to([Ljava/lang/Object;)Lmiuix/animation/IStateStyle;

    goto :goto_4

    :cond_4
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz p1, :cond_5

    move v5, v4

    goto :goto_1

    :cond_5
    const/4 v5, 0x4

    :goto_1
    invoke-virtual {p2, v5}, Landroid/view/ViewGroup;->setVisibility(I)V

    iget-object p2, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->anim:Lmiuix/animation/IStateStyle;

    if-nez p2, :cond_6

    goto :goto_3

    :cond_6
    new-array v2, v2, [Ljava/lang/Object;

    sget-object v5, Lmiuix/animation/property/ViewProperty;->ALPHA:Lmiuix/animation/property/ViewProperty;

    aput-object v5, v2, v4

    if-eqz p1, :cond_7

    goto :goto_2

    :cond_7
    move v0, v1

    :goto_2
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    aput-object p1, v2, v3

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->animConfig:Lmiuix/animation/base/AnimConfig;

    aput-object p1, v2, p3

    invoke-interface {p2, v2}, Lmiuix/animation/IStateStyle;->setTo([Ljava/lang/Object;)Lmiuix/animation/IStateStyle;

    :goto_3
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/LegacyHeaderController;->completeAnim()V

    :goto_4
    return-void
.end method
