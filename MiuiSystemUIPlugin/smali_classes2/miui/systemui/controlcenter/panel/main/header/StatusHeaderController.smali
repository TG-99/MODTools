.class public final Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;
.super Lmiui/systemui/controlcenter/utils/ControlCenterViewController;
.source ""

# interfaces
.implements Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$HeaderViewsController;


# annotations
.annotation build Landroidx/annotation/RequiresApi;
    value = 0x22
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController$Companion;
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
.field public static final Companion:Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController$Companion;

.field public static final TAG:Ljava/lang/String; = "RealStatusHeaderController"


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

.field public carrierTextCallback:Lcom/android/systemui/plugins/miui/statusbar/MiuiCarrierTextController$CarrierTextListener;

.field public dateView:Landroid/view/View;

.field public fakeStatusBarViewController:Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;

.field public final fakeStatusHeaderController:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;",
            ">;"
        }
    .end annotation
.end field

.field public hasPromptInfo:Z

.field public miuiPromptInfo:Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$MiuiPromptInfo;

.field public final optionalFakeStatusBarViewController:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;",
            ">;"
        }
    .end annotation
.end field

.field public privacyCallback:Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$MiuiPrivacyCallback;

.field public promptInfo:Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$AndroidPromptInfo;

.field public shown:Z

.field public statusBarIcons:Landroid/view/View;

.field public final sysUIContext:Landroid/content/Context;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController$Companion;-><init>(Lf/t/d/g;)V

    sput-object v0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->Companion:Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/widget/FrameLayout;Ljava/util/Optional;Landroid/content/Context;Ld/a;)V
    .locals 1
    .param p1    # Landroid/widget/FrameLayout;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$MainPanelHeader;
        .end annotation
    .end param
    .param p3    # Landroid/content/Context;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/SystemUI;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/FrameLayout;",
            "Ljava/util/Optional<",
            "Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;",
            ">;",
            "Landroid/content/Context;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;",
            ">;)V"
        }
    .end annotation

    const-string v0, "mainPanelHeader"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "optionalFakeStatusBarViewController"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sysUIContext"

    invoke-static {p3, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fakeStatusHeaderController"

    invoke-static {p4, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    sget v0, Lmiui/systemui/controlcenter/R$id;->status_header:I

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lmiui/systemui/widget/ConstraintLayout;

    const-string v0, "mainPanelHeader.status_header"

    invoke-static {p1, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/utils/ControlCenterViewController;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->optionalFakeStatusBarViewController:Ljava/util/Optional;

    iput-object p3, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->sysUIContext:Landroid/content/Context;

    iput-object p4, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->fakeStatusHeaderController:Ld/a;

    return-void
.end method

.method public static final synthetic access$completeAnim(Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;)V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->completeAnim()V

    return-void
.end method

.method private final adjustCarrierOrPrompt()V
    .locals 9

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->promptInfo:Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$AndroidPromptInfo;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->miuiPromptInfo:Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$MiuiPromptInfo;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    :goto_1
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v4, Lmiui/systemui/controlcenter/R$id;->privacy_container:I

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lmiui/systemui/widget/ConstraintLayout;

    const/16 v4, 0x8

    if-nez v3, :cond_2

    goto :goto_3

    :cond_2
    if-eqz v0, :cond_3

    move v5, v2

    goto :goto_2

    :cond_3
    move v5, v4

    :goto_2
    invoke-virtual {v3, v5}, Landroid/view/ViewGroup;->setVisibility(I)V

    :goto_3
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v3

    if-eqz v0, :cond_4

    sget-object v0, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v0, v5}, Lmiui/systemui/util/CommonUtils;->getInVerticalMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_4

    :cond_4
    move v4, v2

    :goto_4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->miuiPromptInfo:Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$MiuiPromptInfo;

    const/4 v3, 0x0

    if-nez v0, :cond_5

    move-object v0, v3

    goto/16 :goto_6

    :cond_5
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v5, Lmiui/systemui/controlcenter/R$id;->icon_dot:I

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lmiui/systemui/widget/ImageView;

    invoke-virtual {v4}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    instance-of v5, v4, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v5, :cond_6

    move-object v3, v4

    check-cast v3, Landroid/graphics/drawable/GradientDrawable;

    :cond_6
    if-nez v3, :cond_7

    goto :goto_5

    :cond_7
    invoke-interface {v0}, Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$MiuiPromptInfo;->getControlCenterDotColor()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :goto_5
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v4, Lmiui/systemui/controlcenter/R$id;->privacy_text:I

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lmiui/systemui/widget/TextView;

    invoke-interface {v0}, Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$MiuiPromptInfo;->getMiuiContentDescription()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-interface {v0}, Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$MiuiPromptInfo;->getMiuiType()[I

    move-result-object v3

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v5, Lmiui/systemui/controlcenter/R$id;->icon_camera:I

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lmiui/systemui/widget/ImageView;

    invoke-static {v3, v2}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->adjustCarrierOrPrompt$lambda-21$visible([II)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v5, Lmiui/systemui/controlcenter/R$id;->icon_mic:I

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lmiui/systemui/widget/ImageView;

    invoke-static {v3, v1}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->adjustCarrierOrPrompt$lambda-21$visible([II)I

    move-result v1

    invoke-virtual {v4, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v4, Lmiui/systemui/controlcenter/R$id;->icon_location:I

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lmiui/systemui/widget/ImageView;

    const/4 v4, 0x2

    invoke-static {v3, v4}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->adjustCarrierOrPrompt$lambda-21$visible([II)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v4, Lmiui/systemui/controlcenter/R$id;->icon_screen:I

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lmiui/systemui/widget/ImageView;

    const/4 v4, 0x3

    invoke-static {v3, v4}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->adjustCarrierOrPrompt$lambda-21$visible([II)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v3, Lmiui/systemui/controlcenter/R$id;->icon_dot:I

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lmiui/systemui/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_6
    if-nez v0, :cond_8

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->promptInfo:Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$AndroidPromptInfo;

    :cond_8
    iget-object v4, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->statusBarIcons:Landroid/view/View;

    if-nez v4, :cond_9

    goto :goto_8

    :cond_9
    sget-object v3, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v3, v0}, Lmiui/systemui/util/CommonUtils;->getInVerticalMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_7

    :cond_a
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lmiui/systemui/controlcenter/R$dimen;->header_privacy_container_margin_start:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    :goto_7
    move v5, v2

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lmiui/systemui/util/CommonUtils;->setMarginEnd$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IZILjava/lang/Object;)V

    :goto_8
    return-void
.end method

.method public static final adjustCarrierOrPrompt$lambda-21$visible([II)I
    .locals 2

    const/16 v0, 0x8

    if-nez p0, :cond_0

    return v0

    :cond_0
    array-length v1, p0

    if-ge p1, v1, :cond_2

    if-gez p1, :cond_1

    goto :goto_0

    :cond_1
    aget p0, p0, p1

    const/4 p1, 0x1

    if-ne p0, p1, :cond_2

    const/4 v0, 0x0

    :cond_2
    :goto_0
    return v0
.end method

.method private final completeAnim()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->_animating:Z

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->animCompleteAction:Lf/t/c/a;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Lf/t/c/a;->invoke()Ljava/lang/Object;

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->animCompleteAction:Lf/t/c/a;

    return-void
.end method

.method private final createStatusBarViews()V
    .locals 5

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->fakeStatusBarViewController:Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto/16 :goto_0

    :cond_0
    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->sysUIContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    invoke-interface {v0}, Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;->getControlCenterDateViewRes()I

    move-result v3

    invoke-virtual {v2, v3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    sget v4, Lmiui/systemui/controlcenter/R$id;->header_date:I

    invoke-virtual {v3, v4}, Landroid/view/View;->setId(I)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v4, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iput-object v3, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->dateView:Landroid/view/View;

    invoke-interface {v0}, Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;->getControlCenterStatusBarIconsRes()I

    move-result v3

    invoke-virtual {v2, v3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    sget v2, Lmiui/systemui/controlcenter/R$id;->header_status_bar_icons:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setId(I)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iput-object v1, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->statusBarIcons:Landroid/view/View;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lmiui/systemui/controlcenter/R$layout;->privacy_container:I

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v2, Lmiui/systemui/controlcenter/R$id;->header_carrier_view:I

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/widget/FocusedTextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v2, Lmiui/systemui/controlcenter/R$id;->privacy_container:I

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lmiui/systemui/widget/ConstraintLayout;

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->setVisibility(I)V

    new-instance v2, Lh/a/e/a/d/j/e;

    invoke-direct {v2, v0, v1}, Lh/a/e/a/d/j/e;-><init>(Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;Lmiui/systemui/widget/ConstraintLayout;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x1

    new-array v2, v1, [Landroid/view/View;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v2}, Lmiuix/animation/Folme;->useAt([Landroid/view/View;)Lmiuix/animation/IFolme;

    move-result-object v2

    invoke-interface {v2}, Lmiuix/animation/IFolme;->state()Lmiuix/animation/IStateStyle;

    move-result-object v2

    iput-object v2, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->anim:Lmiuix/animation/IStateStyle;

    new-instance v2, Lmiuix/animation/base/AnimConfig;

    invoke-direct {v2}, Lmiuix/animation/base/AnimConfig;-><init>()V

    new-array v1, v1, [Lmiuix/animation/listener/TransitionListener;

    new-instance v3, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController$createStatusBarViews$1$4;

    invoke-direct {v3, p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController$createStatusBarViews$1$4;-><init>(Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;)V

    aput-object v3, v1, v4

    invoke-virtual {v2, v1}, Lmiuix/animation/base/AnimConfig;->addListeners([Lmiuix/animation/listener/TransitionListener;)Lmiuix/animation/base/AnimConfig;

    move-result-object v1

    iput-object v1, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->animConfig:Lmiuix/animation/base/AnimConfig;

    :goto_0
    if-nez v0, :cond_1

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v0, Lmiui/systemui/controlcenter/R$id;->header_carrier_view:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/widget/FocusedTextView;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public static final createStatusBarViews$lambda-11$lambda-10$lambda-9(Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;Lmiui/systemui/widget/ConstraintLayout;Landroid/view/View;)V
    .locals 0

    const-string p2, "$this_apply"

    invoke-static {p0, p2}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;->getMiuiPrivacyController()Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController;->onPrivacyClick(Landroid/view/View;)V

    return-void
.end method

.method public static final onCreate$lambda-2(Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "it"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->fakeStatusBarViewController:Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;

    new-instance p1, Lh/a/e/a/d/j/h;

    invoke-direct {p1, p0}, Lh/a/e/a/d/j/h;-><init>(Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->carrierTextCallback:Lcom/android/systemui/plugins/miui/statusbar/MiuiCarrierTextController$CarrierTextListener;

    new-instance p1, Lh/a/e/a/d/j/a;

    invoke-direct {p1, p0}, Lh/a/e/a/d/j/a;-><init>(Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->privacyCallback:Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$MiuiPrivacyCallback;

    return-void
.end method

.method public static final onCreate$lambda-2$lambda-0(Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;Ljava/lang/String;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_carrier_view:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/widget/FocusedTextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->adjustCarrierOrPrompt()V

    return-void
.end method

.method public static final onCreate$lambda-2$lambda-1(Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$MiuiPromptInfo;Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$AndroidPromptInfo;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->miuiPromptInfo:Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$MiuiPromptInfo;

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->promptInfo:Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$AndroidPromptInfo;

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->adjustCarrierOrPrompt()V

    return-void
.end method

.method private final updateConstraint()V
    .locals 13

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->fakeStatusBarViewController:Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroidx/constraintlayout/widget/ConstraintSet;

    invoke-direct {v0}, Landroidx/constraintlayout/widget/ConstraintSet;-><init>()V

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_status_bar_icons:I

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainWidth(II)V

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_status_bar_icons:I

    invoke-virtual {v0, v1, v2}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainHeight(II)V

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_carrier_view:I

    invoke-virtual {v0, v1, v2}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainWidth(II)V

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_carrier_view:I

    invoke-virtual {v0, v1, v2}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainHeight(II)V

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_date:I

    invoke-virtual {v0, v1, v2}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainWidth(II)V

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_date:I

    invoke-virtual {v0, v1, v2}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainHeight(II)V

    sget v1, Lmiui/systemui/controlcenter/R$id;->privacy_container:I

    invoke-virtual {v0, v1, v2}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainWidth(II)V

    sget v1, Lmiui/systemui/controlcenter/R$id;->privacy_container:I

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lmiui/systemui/controlcenter/R$dimen;->header_privacy_container_height:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainHeight(II)V

    sget-object v1, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lmiui/systemui/util/CommonUtils;->getInVerticalMode(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/4 v9, 0x7

    const/4 v4, 0x3

    const/4 v10, 0x0

    const/4 v5, 0x4

    if-eqz v1, :cond_1

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_status_bar_icons:I

    invoke-virtual {v0, v1, v5, v10, v5}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_carrier_view:I

    sget v6, Lmiui/systemui/controlcenter/R$id;->header_status_bar_icons:I

    invoke-virtual {v0, v1, v4, v6, v4}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_carrier_view:I

    sget v4, Lmiui/systemui/controlcenter/R$id;->header_status_bar_icons:I

    invoke-virtual {v0, v1, v5, v4, v5}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v7, 0x7

    new-array v8, v3, [I

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_carrier_view:I

    aput v1, v8, v10

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_status_bar_icons:I

    aput v1, v8, v2

    const/4 v11, 0x0

    const/4 v12, 0x1

    move-object v1, v0

    move v2, v4

    move v3, v5

    move v4, v6

    move v5, v7

    move-object v6, v8

    move-object v7, v11

    move v8, v12

    invoke-virtual/range {v1 .. v8}, Landroidx/constraintlayout/widget/ConstraintSet;->createHorizontalChainRtl(IIII[I[FI)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lmiui/systemui/controlcenter/R$dimen;->header_carrier_vertical_mode_margin_bottom:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    sget v2, Lmiui/systemui/controlcenter/R$id;->header_date:I

    const/4 v3, 0x4

    sget v4, Lmiui/systemui/controlcenter/R$id;->header_status_bar_icons:I

    const/4 v5, 0x3

    move-object v1, v0

    move v6, v7

    invoke-virtual/range {v1 .. v6}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIIII)V

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_date:I

    invoke-virtual {v0, v1, v9, v10, v9}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    sget v2, Lmiui/systemui/controlcenter/R$id;->privacy_container:I

    sget v4, Lmiui/systemui/controlcenter/R$id;->header_status_bar_icons:I

    move-object v1, v0

    invoke-virtual/range {v1 .. v6}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIIII)V

    sget v1, Lmiui/systemui/controlcenter/R$id;->privacy_container:I

    invoke-virtual {v0, v1, v9, v10, v9}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    goto :goto_0

    :cond_1
    sget v1, Lmiui/systemui/controlcenter/R$id;->header_status_bar_icons:I

    invoke-virtual {v0, v1, v5, v10, v5}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_carrier_view:I

    sget v6, Lmiui/systemui/controlcenter/R$id;->header_status_bar_icons:I

    invoke-virtual {v0, v1, v4, v6, v4}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_carrier_view:I

    sget v6, Lmiui/systemui/controlcenter/R$id;->header_status_bar_icons:I

    invoke-virtual {v0, v1, v5, v6, v5}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    sget v1, Lmiui/systemui/controlcenter/R$id;->privacy_container:I

    sget v6, Lmiui/systemui/controlcenter/R$id;->header_status_bar_icons:I

    invoke-virtual {v0, v1, v4, v6, v4}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_carrier_view:I

    sget v4, Lmiui/systemui/controlcenter/R$id;->header_status_bar_icons:I

    invoke-virtual {v0, v1, v5, v4, v5}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    sget v1, Lmiui/systemui/controlcenter/R$id;->privacy_container:I

    invoke-virtual {v0, v1, v9, v10, v9}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    const/4 v4, 0x0

    const/4 v5, 0x6

    sget v6, Lmiui/systemui/controlcenter/R$id;->privacy_container:I

    const/4 v7, 0x6

    new-array v8, v3, [I

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_carrier_view:I

    aput v1, v8, v10

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_status_bar_icons:I

    aput v1, v8, v2

    const/4 v9, 0x0

    const/4 v10, 0x1

    move-object v1, v0

    move v2, v4

    move v3, v5

    move v4, v6

    move v5, v7

    move-object v6, v8

    move-object v7, v9

    move v8, v10

    invoke-virtual/range {v1 .. v8}, Landroidx/constraintlayout/widget/ConstraintSet;->createHorizontalChainRtl(IIII[I[FI)V

    :goto_0
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0, p0}, Landroidx/constraintlayout/widget/ConstraintSet;->applyTo(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    return-void
.end method

.method private final updateDimens()V
    .locals 12

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->fakeStatusBarViewController:Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lmiui/systemui/controlcenter/R$dimen;->header_privacy_container_height:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    sget-object v2, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    sget v0, Lmiui/systemui/controlcenter/R$id;->privacy_container:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lmiui/systemui/widget/ConstraintLayout;

    const-string v0, "privacy_container"

    invoke-static {v3, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lmiui/systemui/util/CommonUtils;->setLayoutHeight$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IZILjava/lang/Object;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lmiui/systemui/controlcenter/R$dimen;->header_privacy_container_padding_horizontal:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sget-object v2, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    sget v1, Lmiui/systemui/controlcenter/R$id;->start_space:I

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Landroid/widget/Space;

    const-string v1, "start_space"

    invoke-static {v3, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    move v4, v0

    invoke-static/range {v2 .. v7}, Lmiui/systemui/util/CommonUtils;->setLayoutWidth$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IZILjava/lang/Object;)V

    sget-object v2, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    sget v1, Lmiui/systemui/controlcenter/R$id;->end_space:I

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Landroid/widget/Space;

    const-string v1, "end_space"

    invoke-static {v3, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static/range {v2 .. v7}, Lmiui/systemui/util/CommonUtils;->setLayoutWidth$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IZILjava/lang/Object;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lmiui/systemui/controlcenter/R$dimen;->header_privacy_container_icon_size:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sget-object v2, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    sget v1, Lmiui/systemui/controlcenter/R$id;->icon_screen:I

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lmiui/systemui/widget/ImageView;

    const-string v1, "icon_screen"

    invoke-static {v3, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v7, 0x4

    const/4 v8, 0x0

    move v4, v0

    move v5, v0

    invoke-static/range {v2 .. v8}, Lmiui/systemui/util/CommonUtils;->setLayoutSize$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IIZILjava/lang/Object;)V

    sget-object v2, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    sget v1, Lmiui/systemui/controlcenter/R$id;->icon_camera:I

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lmiui/systemui/widget/ImageView;

    const-string v1, "icon_camera"

    invoke-static {v3, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static/range {v2 .. v8}, Lmiui/systemui/util/CommonUtils;->setLayoutSize$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IIZILjava/lang/Object;)V

    sget-object v2, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    sget v1, Lmiui/systemui/controlcenter/R$id;->icon_mic:I

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lmiui/systemui/widget/ImageView;

    const-string v1, "icon_mic"

    invoke-static {v3, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static/range {v2 .. v8}, Lmiui/systemui/util/CommonUtils;->setLayoutSize$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IIZILjava/lang/Object;)V

    sget-object v2, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    sget v1, Lmiui/systemui/controlcenter/R$id;->icon_location:I

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lmiui/systemui/widget/ImageView;

    const-string v1, "icon_location"

    invoke-static {v3, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static/range {v2 .. v8}, Lmiui/systemui/util/CommonUtils;->setLayoutSize$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IIZILjava/lang/Object;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lmiui/systemui/controlcenter/R$dimen;->header_privacy_container_text_horizontal_margin:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sget-object v2, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    sget v1, Lmiui/systemui/controlcenter/R$id;->privacy_text:I

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lmiui/systemui/widget/TextView;

    const-string v1, "privacy_text"

    invoke-static {v3, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    move v4, v0

    invoke-static/range {v2 .. v7}, Lmiui/systemui/util/CommonUtils;->setMarginStart$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IZILjava/lang/Object;)V

    sget-object v2, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    sget v3, Lmiui/systemui/controlcenter/R$id;->privacy_text:I

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lmiui/systemui/widget/TextView;

    invoke-static {v3, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static/range {v2 .. v7}, Lmiui/systemui/util/CommonUtils;->setMarginEnd$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IZILjava/lang/Object;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lmiui/systemui/controlcenter/R$dimen;->header_privacy_container_dot_size:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    sget-object v2, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    sget v0, Lmiui/systemui/controlcenter/R$id;->icon_dot:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lmiui/systemui/widget/ImageView;

    const-string v0, "icon_dot"

    invoke-static {v3, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v7, 0x4

    move v4, v5

    invoke-static/range {v2 .. v8}, Lmiui/systemui/util/CommonUtils;->setLayoutSize$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IIZILjava/lang/Object;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lmiui/systemui/controlcenter/R$dimen;->header_privacy_container_dot_margin:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    sget-object v3, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    sget v1, Lmiui/systemui/controlcenter/R$id;->icon_dot:I

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p0

    move-object v4, p0

    check-cast v4, Lmiui/systemui/widget/ImageView;

    invoke-static {v4, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v9, 0x0

    const/16 v10, 0x10

    const/4 v11, 0x0

    move v5, v8

    move v6, v8

    move v7, v8

    invoke-static/range {v3 .. v11}, Lmiui/systemui/util/CommonUtils;->setMargins$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IIIIZILjava/lang/Object;)V

    return-void
.end method

.method private final updateTextAppearance()V
    .locals 3

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->dateView:Landroid/view/View;

    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->ccHideDate()Z

    move-result v2

    if-nez v2, :cond_cchide

    sget v2, Lmiui/systemui/controlcenter/R$style;->TextAppearance_Header_Text:I

    goto :goto_setup

    :cond_cchide
    sget v2, Lmiui/systemui/controlcenter/R$style;->TextAppearance_Header_SubTitle:I

    :goto_setup
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    :goto_1
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v0, Lmiui/systemui/controlcenter/R$id;->header_carrier_view:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/widget/FocusedTextView;

    sget v0, Lmiui/systemui/controlcenter/R$style;->TextAppearance_Header_Text:I

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextAppearance(I)V

    return-void
.end method

.method private final updateVisibility()V
    .locals 2

    sget-object v0, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmiui/systemui/util/CommonUtils;->getInVerticalMode(Landroid/content/Context;)Z

    move-result v0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->dateView:Landroid/view/View;

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    return-void
.end method


# virtual methods
.method public getAnimating()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->_animating:Z

    return p0
.end method

.method public final getAvailable()Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;
    .locals 1

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->fakeStatusBarViewController:Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final getPromptIcon()Landroid/view/View;
    .locals 1

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v0, Lmiui/systemui/controlcenter/R$id;->icon_dot:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lmiui/systemui/widget/ImageView;

    return-object p0
.end method

.method public final getStatusBarIcons()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->statusBarIcons:Landroid/view/View;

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

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->updateConstraint()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->updateVisibility()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->adjustCarrierOrPrompt()V

    :cond_0
    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->textAppearanceChanged(I)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->updateTextAppearance()V

    :cond_1
    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->dimensionsChanged(I)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->updateDimens()V

    :cond_2
    return-void
.end method

.method public onCreate()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->optionalFakeStatusBarViewController:Ljava/util/Optional;

    new-instance v1, Lh/a/e/a/d/j/j;

    invoke-direct {v1, p0}, Lh/a/e/a/d/j/j;-><init>(Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->createStatusBarViews()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->updateDimens()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->updateTextAppearance()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->updateConstraint()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->updateVisibility()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->adjustCarrierOrPrompt()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    const/4 v0, 0x0

    iput-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->dateView:Landroid/view/View;

    iput-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->statusBarIcons:Landroid/view/View;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->anim:Lmiuix/animation/IStateStyle;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Lmiuix/animation/IStateContainer;->clean()V

    :goto_0
    iput-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->anim:Lmiuix/animation/IStateStyle;

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->animConfig:Lmiuix/animation/base/AnimConfig;

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Lmiuix/animation/base/AnimConfig;->clear()V

    :goto_1
    iput-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->animConfig:Lmiuix/animation/base/AnimConfig;

    const/4 v0, 0x1

    new-array v0, v0, [Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 v1, 0x0

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    aput-object p0, v0, v1

    invoke-static {v0}, Lmiuix/animation/Folme;->clean([Ljava/lang/Object;)V

    return-void
.end method

.method public onExpandChange(F)V
    .locals 2

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v1, Lmiui/systemui/controlcenter/R$id;->header_carrier_view:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/widget/FocusedTextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTranslationY(F)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->dateView:Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationY(F)V

    :goto_0
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v1, Lmiui/systemui/controlcenter/R$id;->privacy_background:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationY(F)V

    :goto_1
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v1, Lmiui/systemui/controlcenter/R$id;->icon_camera:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lmiui/systemui/widget/ImageView;

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setTranslationY(F)V

    :goto_2
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v1, Lmiui/systemui/controlcenter/R$id;->icon_mic:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lmiui/systemui/widget/ImageView;

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setTranslationY(F)V

    :goto_3
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v1, Lmiui/systemui/controlcenter/R$id;->icon_location:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lmiui/systemui/widget/ImageView;

    if-nez v0, :cond_4

    goto :goto_4

    :cond_4
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setTranslationY(F)V

    :goto_4
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v1, Lmiui/systemui/controlcenter/R$id;->icon_screen:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lmiui/systemui/widget/ImageView;

    if-nez v0, :cond_5

    goto :goto_5

    :cond_5
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setTranslationY(F)V

    :goto_5
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v1, Lmiui/systemui/controlcenter/R$id;->privacy_text:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lmiui/systemui/widget/TextView;

    if-nez v0, :cond_6

    goto :goto_6

    :cond_6
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTranslationY(F)V

    :goto_6
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->fakeStatusHeaderController:Ld/a;

    invoke-interface {v0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/header/FakeStatusHeaderController;->getShown()Z

    move-result v0

    if-nez v0, :cond_9

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->statusBarIcons:Landroid/view/View;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    goto :goto_7

    :cond_7
    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationY(F)V

    :goto_7
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    sget v0, Lmiui/systemui/controlcenter/R$id;->icon_dot:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lmiui/systemui/widget/ImageView;

    if-nez p0, :cond_8

    goto :goto_8

    :cond_8
    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setTranslationX(F)V

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setTranslationY(F)V

    :cond_9
    :goto_8
    return-void
.end method

.method public onStart()V
    .locals 4

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->fakeStatusBarViewController:Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->getStatusBarIcons()Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Lcom/android/systemui/plugins/miui/statusbar/ControlCenterStatusBarView;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    check-cast v1, Lcom/android/systemui/plugins/miui/statusbar/ControlCenterStatusBarView;

    goto :goto_0

    :cond_1
    move-object v1, v3

    :goto_0
    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lcom/android/systemui/plugins/miui/statusbar/ControlCenterStatusBarView;->setListening(Z)V

    :goto_1
    invoke-interface {v0}, Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;->getMiuiCarrierTextController()Lcom/android/systemui/plugins/miui/statusbar/MiuiCarrierTextController;

    move-result-object v1

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->carrierTextCallback:Lcom/android/systemui/plugins/miui/statusbar/MiuiCarrierTextController$CarrierTextListener;

    if-eqz v2, :cond_4

    invoke-interface {v1, v2}, Lcom/android/systemui/plugins/miui/statusbar/MiuiCarrierTextController;->addCallback(Lcom/android/systemui/plugins/miui/statusbar/MiuiCarrierTextController$CarrierTextListener;)V

    invoke-interface {v0}, Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;->getMiuiPrivacyController()Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController;

    move-result-object v0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->privacyCallback:Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$MiuiPrivacyCallback;

    if-eqz p0, :cond_3

    invoke-interface {v0, p0}, Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController;->addPrivacyCallback(Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$MiuiPrivacyCallback;)V

    :goto_2
    return-void

    :cond_3
    const-string p0, "privacyCallback"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_4
    const-string p0, "carrierTextCallback"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3
.end method

.method public onStop()V
    .locals 4

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->fakeStatusBarViewController:Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->getStatusBarIcons()Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Lcom/android/systemui/plugins/miui/statusbar/ControlCenterStatusBarView;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    check-cast v1, Lcom/android/systemui/plugins/miui/statusbar/ControlCenterStatusBarView;

    goto :goto_0

    :cond_1
    move-object v1, v3

    :goto_0
    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Lcom/android/systemui/plugins/miui/statusbar/ControlCenterStatusBarView;->setListening(Z)V

    :goto_1
    invoke-interface {v0}, Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;->getMiuiCarrierTextController()Lcom/android/systemui/plugins/miui/statusbar/MiuiCarrierTextController;

    move-result-object v1

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->carrierTextCallback:Lcom/android/systemui/plugins/miui/statusbar/MiuiCarrierTextController$CarrierTextListener;

    if-eqz v2, :cond_4

    invoke-interface {v1, v2}, Lcom/android/systemui/plugins/miui/statusbar/MiuiCarrierTextController;->removeCallback(Lcom/android/systemui/plugins/miui/statusbar/MiuiCarrierTextController$CarrierTextListener;)V

    invoke-interface {v0}, Lcom/android/systemui/plugins/miui/controlcenter/FakeStatusBarViewController;->getMiuiPrivacyController()Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController;

    move-result-object v0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->privacyCallback:Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$MiuiPrivacyCallback;

    if-eqz p0, :cond_3

    invoke-interface {v0, p0}, Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController;->removePrivacyCallback(Lcom/android/systemui/plugins/miui/statusbar/MiuiPrivacyController$MiuiPrivacyCallback;)V

    :goto_2
    return-void

    :cond_3
    const-string p0, "privacyCallback"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_4
    const-string p0, "carrierTextCallback"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3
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

    iput-object p3, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->animCompleteAction:Lf/t/c/a;

    iget-boolean p3, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->shown:Z

    if-ne p3, p1, :cond_0

    iget-boolean p3, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->_animating:Z

    if-nez p3, :cond_0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->completeAnim()V

    return-void

    :cond_0
    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->shown:Z

    const/4 p3, 0x2

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz p2, :cond_6

    iput-boolean v4, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->_animating:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getView()Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {p2, v3}, Landroid/view/ViewGroup;->setVisibility(I)V

    :cond_1
    iget-object p2, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->anim:Lmiuix/animation/IStateStyle;

    if-nez p2, :cond_2

    goto :goto_5

    :cond_2
    new-array v2, v2, [Ljava/lang/Object;

    sget-object v5, Lmiuix/animation/property/ViewProperty;->ALPHA:Lmiuix/animation/property/ViewProperty;

    aput-object v5, v2, v3

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    move v0, v1

    :goto_0
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v2, v4

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->animConfig:Lmiuix/animation/base/AnimConfig;

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_2

    :cond_4
    if-eqz p1, :cond_5

    sget-object p1, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->Companion:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$Companion;

    invoke-virtual {p1}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$Companion;->getShowEase()Lmiuix/animation/utils/EaseManager$EaseStyle;

    move-result-object p1

    goto :goto_1

    :cond_5
    sget-object p1, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController;->Companion:Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$Companion;

    invoke-virtual {p1}, Lmiui/systemui/controlcenter/panel/main/header/MainPanelHeaderController$Companion;->getHideEase()Lmiuix/animation/utils/EaseManager$EaseStyle;

    move-result-object p1

    :goto_1
    invoke-virtual {p0, p1}, Lmiuix/animation/base/AnimConfig;->setEase(Lmiuix/animation/utils/EaseManager$EaseStyle;)Lmiuix/animation/base/AnimConfig;

    move-result-object p0

    :goto_2
    aput-object p0, v2, p3

    invoke-interface {p2, v2}, Lmiuix/animation/IStateStyle;->to([Ljava/lang/Object;)Lmiuix/animation/IStateStyle;

    goto :goto_5

    :cond_6
    iget-object p2, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->anim:Lmiuix/animation/IStateStyle;

    if-nez p2, :cond_7

    goto :goto_4

    :cond_7
    new-array v2, v2, [Ljava/lang/Object;

    sget-object v5, Lmiuix/animation/property/ViewProperty;->ALPHA:Lmiuix/animation/property/ViewProperty;

    aput-object v5, v2, v3

    if-eqz p1, :cond_8

    goto :goto_3

    :cond_8
    move v0, v1

    :goto_3
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    aput-object p1, v2, v4

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->animConfig:Lmiuix/animation/base/AnimConfig;

    aput-object p1, v2, p3

    invoke-interface {p2, v2}, Lmiuix/animation/IStateStyle;->setTo([Ljava/lang/Object;)Lmiuix/animation/IStateStyle;

    :goto_4
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/StatusHeaderController;->completeAnim()V

    :goto_5
    return-void
.end method

.method public static ccHideDate()Z
    .locals 1

    const-string v0, "cc_header_hide_date"

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;)I

    move-result v0

    return v0
.end method
