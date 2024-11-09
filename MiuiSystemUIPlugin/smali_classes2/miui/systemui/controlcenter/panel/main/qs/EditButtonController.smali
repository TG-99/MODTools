.class public final Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;
.super Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$SimpleController;
.source ""

# interfaces
.implements Lmiui/systemui/controlcenter/panel/main/MainPanelContent;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController$EditButtonViewHolder;,
        Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController$Companion;,
        Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$SimpleController<",
        "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;",
        ">;",
        "Lmiui/systemui/controlcenter/panel/main/MainPanelContent;"
    }
.end annotation

.annotation runtime Lmiui/systemui/controlcenter/dagger/ControlCenterScope;
.end annotation


# static fields
.field public static final Companion:Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController$Companion;

.field public static final TYPE_EDIT:I = 0xd14


# instance fields
.field public final bgHandler:Landroid/os/Handler;

.field public final controlCenterController:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;",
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

.field public final listItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;",
            ">;"
        }
    .end annotation
.end field

.field public final priority:I

.field public final qsListController:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/qs/QSListController;",
            ">;"
        }
    .end annotation
.end field

.field public final rightOrLeft:Z

.field public final spanSize:I

.field public final type:I

.field public final uiExecutor:Lmiui/systemui/util/concurrency/DelayableExecutor;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController$Companion;-><init>(Lf/t/d/g;)V

    sput-object v0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->Companion:Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController$Companion;

    return-void
.end method

.method public constructor <init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;Ld/a;Landroid/os/Handler;Lmiui/systemui/util/concurrency/DelayableExecutor;Ld/a;Ld/a;)V
    .locals 1
    .param p1    # Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$WindowView;
        .end annotation
    .end param
    .param p3    # Landroid/os/Handler;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/Background;
        .end annotation
    .end param
    .param p4    # Lmiui/systemui/util/concurrency/DelayableExecutor;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/Main;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/MainPanelContentDistributor;",
            ">;",
            "Landroid/os/Handler;",
            "Lmiui/systemui/util/concurrency/DelayableExecutor;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/main/qs/QSListController;",
            ">;",
            "Ld/a<",
            "Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;",
            ">;)V"
        }
    .end annotation

    const-string v0, "windowView"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "distributor"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bgHandler"

    invoke-static {p3, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uiExecutor"

    invoke-static {p4, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "qsListController"

    invoke-static {p5, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "controlCenterController"

    invoke-static {p6, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$SimpleController;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->distributor:Ld/a;

    iput-object p3, p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->bgHandler:Landroid/os/Handler;

    iput-object p4, p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->uiExecutor:Lmiui/systemui/util/concurrency/DelayableExecutor;

    iput-object p5, p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->qsListController:Ld/a;

    iput-object p6, p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->controlCenterController:Ld/a;

    invoke-static {}, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->MVClockStyle()Z

    move-result p1

    if-eqz p1, :cond_default

    const/16 p1, 0x12

    goto :goto_setup

    :cond_default
    const/16 p1, 0x12

    :goto_setup
    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->priority:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->rightOrLeft:Z

    new-array p1, p1, [Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;

    const/4 p2, 0x0

    aput-object p0, p1, p2

    invoke-static {p1}, Lf/o/k;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->listItems:Ljava/util/ArrayList;

    const/16 p1, 0xd14

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->type:I

    const/4 p1, 0x4

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->spanSize:I

    return-void
.end method

.method public static final synthetic access$getQsListController$p(Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;)Ld/a;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->qsListController:Ld/a;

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

    if-nez p1, :cond_0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->controlCenterController:Ld/a;

    invoke-interface {p0}, Ld/a;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    invoke-interface {p0}, Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;->isSuperPowerMode()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    :goto_0
    return p0
.end method

.method public available(ZLmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;)Z
    .locals 1

    const-string v0, "mode"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->available(Z)Z

    move-result p0

    const/4 p1, 0x1

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    sget-object p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    aget p0, p0, p2

    if-eq p0, p1, :cond_2

    const/4 p2, 0x2

    if-eq p0, p2, :cond_1

    const/4 p2, 0x3

    if-ne p0, p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Lf/e;

    invoke-direct {p0}, Lf/e;-><init>()V

    throw p0

    :cond_1
    :goto_0
    move p0, v0

    goto :goto_1

    :cond_2
    move p0, p1

    :goto_1
    if-eqz p0, :cond_3

    goto :goto_2

    :cond_3
    move p1, v0

    :goto_2
    return p1
.end method

.method public createViewHolder(Landroid/view/ViewGroup;I)Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;
    .locals 2

    const-string v0, "parent"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0xd14

    if-eq p2, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance p2, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController$EditButtonViewHolder;

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    invoke-static {}, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->MVClockStyle()Z

    move-result v0

    if-eqz v0, :cond_default

    const-string v0, "qs_customize_button_mv_large"

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getLayoutIdentifier(Ljava/lang/String;)I

    move-result v0

    goto :goto_setup

    :cond_default
    const-string v0, "qs_customize_button_mv_small"

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getLayoutIdentifier(Ljava/lang/String;)I

    move-result v0

    :goto_setup
    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    const-string p1, "from(context).inflate(R.\u2026ze_button, parent, false)"

    invoke-static {p0, p1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p2, p0}, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController$EditButtonViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method public getListItems()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->listItems:Ljava/util/ArrayList;

    return-object p0
.end method

.method public bridge synthetic getListItems()Ljava/util/List;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->getListItems()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public getPriority()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->priority:I

    return p0
.end method

.method public getRightOrLeft()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getSpanSize()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->spanSize:I

    return p0
.end method

.method public getType()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;->type:I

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

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    sget v1, Lmiui/systemui/controlcenter/R$id;->touch_container:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lmiui/systemui/widget/LinearLayout;

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    sget-object v1, Lmiui/systemui/util/OnClickListenerEx;->INSTANCE:Lmiui/systemui/util/OnClickListenerEx;

    new-instance v2, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController$onBindViewHolder$1;

    invoke-direct {v2, p0}, Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController$onBindViewHolder$1;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/EditButtonController;)V

    invoke-virtual {v1, v0, v2}, Lmiui/systemui/util/OnClickListenerEx;->setOnClickListenerEx(Landroid/view/View;Lf/t/c/l;)V

    :goto_0
    return-void
.end method

.method public onBindViewHolder(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V
    .locals 0
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onBindViewHolder(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V

    return-void
.end method

.method public onExpandChange(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;F)V
    .locals 0

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onExpandChange(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;F)V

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
    sget v0, Lmiui/systemui/controlcenter/R$id;->touch_container:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lmiui/systemui/widget/LinearLayout;

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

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

.method public static MVClockStyle()Z
    .locals 2

    const-string v0, "miui_violet_clock_style"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method
