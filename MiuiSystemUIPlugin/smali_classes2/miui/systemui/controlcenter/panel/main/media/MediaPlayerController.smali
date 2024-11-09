.class public final Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;
.super Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Controller;
.source ""

# interfaces
.implements Lmiui/systemui/controlcenter/panel/main/MainPanelContent;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$MediaPlayerViewHolder;,
        Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$Companion;,
        Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Controller<",
        "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;",
        ">;",
        "Lmiui/systemui/controlcenter/panel/main/MainPanelContent;"
    }
.end annotation


# static fields
.field public static final Companion:Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$Companion;

.field public static final TYPE_MEDIA:I = 0xf76e


# instance fields
.field public final controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

.field public final listItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;",
            ">;"
        }
    .end annotation
.end field

.field public listening:Z

.field public final mediaInfoListener$delegate:Lf/c;

.field public mediaPlayerAdapter:Lmiui/systemui/controlcenter/media/MediaPlayerAdapter;

.field public final mediaPlayerAdapterOptional:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lmiui/systemui/controlcenter/media/MediaPlayerAdapter;",
            ">;"
        }
    .end annotation
.end field

.field public final priority:I

.field public final rightOrLeft:Z

.field public final secondaryPanelRouter:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;",
            ">;"
        }
    .end annotation
.end field

.field public final spanSize:I

.field public final type:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$Companion;-><init>(Lf/t/d/g;)V

    sput-object v0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->Companion:Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$Companion;

    return-void
.end method

.method public constructor <init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;Landroidx/lifecycle/Lifecycle;Ld/a;Ljava/util/Optional;Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;)V
    .locals 1
    .param p1    # Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$WindowView;
        .end annotation
    .end param
    .param p2    # Landroidx/lifecycle/Lifecycle;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$ControlCenter;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;",
            "Landroidx/lifecycle/Lifecycle;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/panel/SecondaryPanelRouter;",
            ">;",
            "Ljava/util/Optional<",
            "Lmiui/systemui/controlcenter/media/MediaPlayerAdapter;",
            ">;",
            "Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;",
            ")V"
        }
    .end annotation

    const-string v0, "windowView"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lifecycle"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "secondaryPanelRouter"

    invoke-static {p3, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mediaPlayerAdapterOptional"

    invoke-static {p4, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "controlCenterController"

    invoke-static {p5, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Controller;-><init>(Landroid/view/View;Landroidx/lifecycle/Lifecycle;)V

    iput-object p3, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->secondaryPanelRouter:Ld/a;

    iput-object p4, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->mediaPlayerAdapterOptional:Ljava/util/Optional;

    iput-object p5, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    const/4 p1, 0x1

    new-array p2, p1, [Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;

    const/4 p3, 0x0

    aput-object p0, p2, p3

    invoke-static {p2}, Lf/o/k;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p2

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->listItems:Ljava/util/List;

    new-instance p2, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$mediaInfoListener$2;

    invoke-direct {p2, p0}, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$mediaInfoListener$2;-><init>(Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;)V

    invoke-static {p2}, Lf/d;->a(Lf/t/c/a;)Lf/c;

    move-result-object p2

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->mediaInfoListener$delegate:Lf/c;

    invoke-static {}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->MVCCStyle()Z

    move-result p2

    if-eqz p2, :cond_defaultpriority

    const/16 p2, 0x34

    goto :goto_setuppriority

    :cond_defaultpriority
    const/16 p2, 0x1e

    :goto_setuppriority
    iput p2, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->priority:I

    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->rightOrLeft:Z

    const p1, 0xf76e

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->type:I

    invoke-static {}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->MVCCStyle()Z

    move-result p1

    if-eqz p1, :cond_defaultspan

    const/4 p1, 0x4

    goto :goto_setupspan

    :cond_defaultspan
    const/4 p1, 0x2

    goto :goto_setupspan

    :goto_setupspan
    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->spanSize:I

    return-void
.end method

.method public static final synthetic access$getSecondaryPanelRouter$p(Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;)Ld/a;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->secondaryPanelRouter:Ld/a;

    return-object p0
.end method

.method public static final synthetic access$getViewHolder(Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;)Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$MediaPlayerViewHolder;
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->getViewHolder()Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$MediaPlayerViewHolder;

    move-result-object p0

    return-object p0
.end method

.method private final getMediaInfoListener()Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$mediaInfoListener$2$1;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->mediaInfoListener$delegate:Lf/c;

    invoke-interface {p0}, Lf/c;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$mediaInfoListener$2$1;

    return-object p0
.end method

.method private final getViewHolder()Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$MediaPlayerViewHolder;
    .locals 1

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$SimpleController;->getHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;

    move-result-object p0

    instance-of v0, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$MediaPlayerViewHolder;

    if-eqz v0, :cond_0

    check-cast p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$MediaPlayerViewHolder;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static final onCreate$lambda-0(Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;Lmiui/systemui/controlcenter/media/MediaPlayerAdapter;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "it"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->mediaPlayerAdapter:Lmiui/systemui/controlcenter/media/MediaPlayerAdapter;

    return-void
.end method

.method private final updateIcon()V
    .locals 3

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$SimpleController;->getHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;

    move-result-object v0

    instance-of v1, v0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$MediaPlayerViewHolder;

    if-eqz v1, :cond_0

    check-cast v0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$MediaPlayerViewHolder;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    sget-object v1, Lmiui/systemui/controlcenter/utils/ControlCenterControllerCompat;->INSTANCE:Lmiui/systemui/controlcenter/utils/ControlCenterControllerCompat;

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    invoke-virtual {v1, v2}, Lmiui/systemui/controlcenter/utils/ControlCenterControllerCompat;->getCurrentUserIdCompat(Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;)I

    move-result v1

    if-nez v1, :cond_2

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    invoke-interface {p0}, Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;->isSuperPowerMode()Z

    move-result p0

    if-nez p0, :cond_2

    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    invoke-virtual {v0, p0}, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$MediaPlayerViewHolder;->setDetailAvailable(Z)V

    :goto_2
    return-void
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

    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->available(Z)Z

    move-result p0

    const/4 p1, 0x0

    const/4 v0, 0x1

    if-eqz p0, :cond_2

    sget-object p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$WhenMappings;->$EnumSwitchMapping$0:[I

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
    .locals 1

    const-string v0, "parent"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0xf76e

    if-eq p2, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    invoke-static {}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->MVCCStyle()Z

    move-result v0

    if-eqz v0, :cond_default

    const-string p2, "media_player_view_mv"

    invoke-static {p2}, Landroid/preference/SettingsHelper;->getLayoutIdentifier(Ljava/lang/String;)I

    move-result p2

    goto :goto_setup

    :cond_default
    sget p2, Lmiui/systemui/controlcenter/R$layout;->media_player_view:I

    :goto_setup
    const/4 v0, 0x0

    invoke-virtual {p0, p2, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    new-instance p1, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$MediaPlayerViewHolder;

    const-string p2, "layout"

    invoke-static {p0, p2}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, p0}, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$MediaPlayerViewHolder;-><init>(Landroid/view/View;)V

    return-object p1
.end method

.method public getListItems()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->listItems:Ljava/util/List;

    return-object p0
.end method

.method public getListening()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->listening:Z

    return p0
.end method

.method public getPriority()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->priority:I

    return p0
.end method

.method public getRightOrLeft()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->rightOrLeft:Z

    return p0
.end method

.method public getSpanSize()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->spanSize:I

    return p0
.end method

.method public getType()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->type:I

    return p0
.end method

.method public moveElement(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->moveElement(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)Z

    move-result p0

    return p0
.end method

.method public onBindViewHolder()V
    .locals 2

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->getViewHolder()Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$MediaPlayerViewHolder;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->mediaPlayerAdapter:Lmiui/systemui/controlcenter/media/MediaPlayerAdapter;

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$MediaPlayerViewHolder;->attachMediaPlayerAdapter(Lmiui/systemui/controlcenter/media/MediaPlayerAdapter;)V

    :goto_0
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->updateIcon()V

    return-void

    :cond_1
    const-string p0, "mediaPlayerAdapter"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public onBindViewHolder(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V
    .locals 0
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onBindViewHolder(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V

    return-void
.end method

.method public onCreate()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->mediaPlayerAdapterOptional:Ljava/util/Optional;

    new-instance v1, Lh/a/e/a/d/k/c;

    invoke-direct {v1, p0}, Lh/a/e/a/d/k/c;-><init>(Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->mediaPlayerAdapter:Lmiui/systemui/controlcenter/media/MediaPlayerAdapter;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->getMediaInfoListener()Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$mediaInfoListener$2$1;

    move-result-object p0

    invoke-interface {v0, p0}, Lmiui/systemui/controlcenter/media/MediaPlayerAdapter;->setMediaInfoListener(Lmiui/systemui/controlcenter/media/MediaPlayerAdapter$MediaInfoListener;)V

    return-void

    :cond_0
    const-string p0, "mediaPlayerAdapter"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public onDestroy()V
    .locals 1

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->mediaPlayerAdapter:Lmiui/systemui/controlcenter/media/MediaPlayerAdapter;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-interface {p0, v0}, Lmiui/systemui/controlcenter/media/MediaPlayerAdapter;->setMediaInfoListener(Lmiui/systemui/controlcenter/media/MediaPlayerAdapter$MediaInfoListener;)V

    return-void

    :cond_0
    const-string p0, "mediaPlayerAdapter"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v0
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

.method public onSuperPowerModeChanged(Z)V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->updateIcon()V

    return-void
.end method

.method public onUnbindViewHolder()V
    .locals 1

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->getViewHolder()Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$MediaPlayerViewHolder;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController$MediaPlayerViewHolder;->attachMediaPlayerAdapter(Lmiui/systemui/controlcenter/media/MediaPlayerAdapter;)V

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

.method public onUserSwitched(I)V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->updateIcon()V

    return-void
.end method

.method public setListening(Z)V
    .locals 1

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->listening:Z

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->listening:Z

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/media/MediaPlayerController;->mediaPlayerAdapter:Lmiui/systemui/controlcenter/media/MediaPlayerAdapter;

    if-eqz p0, :cond_1

    invoke-interface {p0, p1}, Lmiui/systemui/controlcenter/media/MediaPlayerAdapter;->setListening(Z)V

    return-void

    :cond_1
    const-string p0, "mediaPlayerAdapter"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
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
