.class public final Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;
.super Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Base;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Factory;,
        Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Companion;
    }
.end annotation


# static fields
.field public static final CALLBACK_TYPE_CARD:I = 0x8e1

.field public static final CALLBACK_TYPE_TILE:I = 0x2105

.field public static final Companion:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Companion;

.field public static final ITEM_TYPE_CARD:I = 0x8e1

.field public static final ITEM_TYPE_TILE:I = 0x2105

.field public static final MSG_UPDATE_CUSTOMIZE_STATE:I = 0x4647a

.field public static final MSG_UPDATE_STATE:I = 0x131cb

.field public static final SPAN_SIZE_CARD:I = 0x2

.field public static final SPAN_SIZE_TILE:I = 0x1

.field public static final TAG:Ljava/lang/String; = "QSRecord"


# instance fields
.field public added:Z

.field public final callback$delegate:Lf/c;

.field public final clickAction:Lf/t/c/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lf/t/c/l<",
            "Landroid/view/View;",
            "Lf/n;",
            ">;"
        }
    .end annotation
.end field

.field public final context:Landroid/content/Context;

.field public final handler:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$handler$1;

.field public final hapticFeedback:Lmiui/systemui/util/HapticFeedback;

.field public final host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

.field public final isCard:Z

.field public listening:Z

.field public final longClickAction:Lf/t/c/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lf/t/c/l<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final markClickAction:Lf/t/c/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lf/t/c/l<",
            "Landroid/view/View;",
            "Lf/n;",
            ">;"
        }
    .end annotation
.end field

.field public mode:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

.field public final qsController:Lmiui/systemui/controlcenter/qs/QSController;

.field public removable:Z

.field public final secondaryClickAction:Lf/t/c/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lf/t/c/l<",
            "Landroid/view/View;",
            "Lf/n;",
            ">;"
        }
    .end annotation
.end field

.field public final spanSize:I

.field public final spec:Ljava/lang/String;

.field public final tag:Ljava/lang/String;

.field public tile:Lcom/android/systemui/plugins/qs/QSTile;

.field public tileInfo:Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;

.field public final type:I

.field public final uiLooper:Landroid/os/Looper;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Companion;-><init>(Lf/t/d/g;)V

    sput-object v0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->Companion:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$Companion;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZLcom/android/systemui/plugins/miui/qs/MiuiQSHost;Landroid/content/Context;Lmiui/systemui/controlcenter/qs/QSController;Landroidx/lifecycle/Lifecycle;Lmiui/systemui/util/HapticFeedback;Landroid/os/Looper;)V
    .locals 0

    invoke-direct {p0, p6}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Base;-><init>(Landroidx/lifecycle/Lifecycle;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->spec:Ljava/lang/String;

    iput-boolean p2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->isCard:Z

    iput-object p3, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

    iput-object p4, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->context:Landroid/content/Context;

    iput-object p5, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->qsController:Lmiui/systemui/controlcenter/qs/QSController;

    iput-object p7, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->hapticFeedback:Lmiui/systemui/util/HapticFeedback;

    iput-object p8, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->uiLooper:Landroid/os/Looper;

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->spec:Ljava/lang/String;

    const-string p2, "QSRecord "

    invoke-static {p2, p1}, Lf/t/d/l;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->tag:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->removable:Z

    iget-object p2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->uiLooper:Landroid/os/Looper;

    new-instance p3, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$handler$1;

    invoke-direct {p3, p0, p2}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$handler$1;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;Landroid/os/Looper;)V

    iput-object p3, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->handler:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$handler$1;

    new-instance p2, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$callback$2;

    invoke-direct {p2, p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$callback$2;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V

    invoke-static {p2}, Lf/d;->a(Lf/t/c/a;)Lf/c;

    move-result-object p2

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->callback$delegate:Lf/c;

    new-instance p2, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$clickAction$1;

    invoke-direct {p2, p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$clickAction$1;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->clickAction:Lf/t/c/l;

    new-instance p2, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$longClickAction$1;

    invoke-direct {p2, p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$longClickAction$1;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->longClickAction:Lf/t/c/l;

    new-instance p2, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$secondaryClickAction$1;

    invoke-direct {p2, p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$secondaryClickAction$1;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->secondaryClickAction:Lf/t/c/l;

    new-instance p2, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$markClickAction$1;

    invoke-direct {p2, p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$markClickAction$1;-><init>(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->markClickAction:Lf/t/c/l;

    sget-object p2, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;->MODE_NORMAL:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->mode:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    iget-boolean p2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->isCard:Z

    if-eqz p2, :cond_0

    const/16 p2, 0x8e1

    goto :goto_0

    :cond_0
    const/16 p2, 0x2105

    :goto_0
    iput p2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->type:I

    iget-boolean p2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->isCard:Z

    if-eqz p2, :cond_1

    invoke-static {}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->MVCCStyle()Z

    move-result p1

    if-eqz p1, :cond_default

    const/4 p1, 0x4

    goto :goto_setup

    :cond_default
    const/4 p1, 0x2

    goto :goto_setup

    :cond_1
    :goto_setup
    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->spanSize:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;ZLcom/android/systemui/plugins/miui/qs/MiuiQSHost;Landroid/content/Context;Lmiui/systemui/controlcenter/qs/QSController;Landroidx/lifecycle/Lifecycle;Lmiui/systemui/util/HapticFeedback;Landroid/os/Looper;Lf/t/d/g;)V
    .locals 0

    invoke-direct/range {p0 .. p8}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;-><init>(Ljava/lang/String;ZLcom/android/systemui/plugins/miui/qs/MiuiQSHost;Landroid/content/Context;Lmiui/systemui/controlcenter/qs/QSController;Landroidx/lifecycle/Lifecycle;Lmiui/systemui/util/HapticFeedback;Landroid/os/Looper;)V

    return-void
.end method

.method public static final synthetic access$getContext$p(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getHandler$p(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$handler$1;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->handler:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$handler$1;

    return-object p0
.end method

.method public static final synthetic access$getHapticFeedback$p(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)Lmiui/systemui/util/HapticFeedback;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->hapticFeedback:Lmiui/systemui/util/HapticFeedback;

    return-object p0
.end method

.method public static final synthetic access$getHost$p(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->host:Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;

    return-object p0
.end method

.method public static final synthetic access$getMarkClickAction$p(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)Lf/t/c/l;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->markClickAction:Lf/t/c/l;

    return-object p0
.end method

.method public static final synthetic access$getMode$p(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->mode:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    return-object p0
.end method

.method public static final synthetic access$getQsController$p(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)Lmiui/systemui/controlcenter/qs/QSController;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->qsController:Lmiui/systemui/controlcenter/qs/QSController;

    return-object p0
.end method

.method public static final synthetic access$getTag$p(Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->tag:Ljava/lang/String;

    return-object p0
.end method

.method private final getCallback()Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$callback$2$1;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->callback$delegate:Lf/c;

    invoke-interface {p0}, Lf/c;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$callback$2$1;

    return-object p0
.end method

.method private final setMode(Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;)V
    .locals 1

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->mode:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->mode:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    iget-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->mode:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    sget-object v0, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;->MODE_NORMAL:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    if-ne p1, v0, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->setListening(Z)V

    return-void
.end method

.method private final updateDraggable()V
    .locals 2

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Base;->getHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-boolean v1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->isCard:Z

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->added:Z

    if-eqz v1, :cond_1

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->mode:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    sget-object v1, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;->MODE_NORMAL:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    if-eq p0, v1, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {v0, p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;->setDraggable(Z)V

    :goto_1
    return-void
.end method


# virtual methods
.method public final addCallback()V
    .locals 1

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getCallback()Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$callback$2$1;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/systemui/plugins/qs/QSTile;->addCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    :goto_0
    return-void
.end method

.method public final attachQSTile(Lcom/android/systemui/plugins/qs/QSTile;)Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;
    .locals 5

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    if-ne v0, p1, :cond_0

    return-object p0

    :cond_0
    const/4 v1, 0x0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v0, p0, v1}, Lcom/android/systemui/plugins/qs/QSTile;->setListening(Ljava/lang/Object;Z)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getCallback()Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$callback$2$1;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/android/systemui/plugins/qs/QSTile;->removeCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    :goto_0
    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getCallback()Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$callback$2$1;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/android/systemui/plugins/qs/QSTile;->addCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getListening()Z

    move-result v0

    invoke-interface {p1, p0, v0}, Lcom/android/systemui/plugins/qs/QSTile;->setListening(Ljava/lang/Object;Z)V

    :goto_1
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->handler:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$handler$1;

    const v2, 0x131cb

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->handler:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$handler$1;

    const/4 v3, 0x1

    if-nez p1, :cond_4

    :cond_3
    move v3, v1

    goto :goto_2

    :cond_4
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->isConnected()Z

    move-result v4

    if-ne v4, v3, :cond_3

    :goto_2
    if-nez p1, :cond_5

    const/4 p1, 0x0

    goto :goto_3

    :cond_5
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->getState()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object p1

    :goto_3
    invoke-virtual {v0, v2, v3, v1, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-object p0
.end method

.method public final attachTileInfo(Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;)Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;
    .locals 3

    const-string v0, "tileInfo"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->tag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "attachTileInfo "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;->getSpec()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;->getState()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->tileInfo:Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;

    if-ne v0, p1, :cond_0

    return-object p0

    :cond_0
    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->tileInfo:Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->handler:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$handler$1;

    const v1, 0x4647a

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->handler:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$handler$1;

    invoke-virtual {p1}, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;->getState()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-object p0
.end method

.method public final getAdded()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->added:Z

    return p0
.end method

.method public getListening()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->listening:Z

    return p0
.end method

.method public final getRemovable()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->removable:Z

    return p0
.end method

.method public getSpanSize()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->spanSize:I

    return p0
.end method

.method public final getSpec()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->spec:Ljava/lang/String;

    return-object p0
.end method

.method public final getTile()Lcom/android/systemui/plugins/qs/QSTile;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    return-object p0
.end method

.method public final getTileInfo()Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->tileInfo:Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;

    return-object p0
.end method

.method public final getTileView()Lmiui/systemui/controlcenter/qs/tileview/QSItemView;
    .locals 2

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Base;->getHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    :goto_0
    instance-of v1, p0, Lmiui/systemui/controlcenter/qs/tileview/QSItemView;

    if-eqz v1, :cond_1

    move-object v0, p0

    check-cast v0, Lmiui/systemui/controlcenter/qs/tileview/QSItemView;

    :cond_1
    return-object v0
.end method

.method public getType()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->type:I

    return p0
.end method

.method public final isCard()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->isCard:Z

    return p0
.end method

.method public onBindViewHolder()V
    .locals 6

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getTileView()Lmiui/systemui/controlcenter/qs/tileview/QSItemView;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->clickAction:Lf/t/c/l;

    iget-object v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->secondaryClickAction:Lf/t/c/l;

    iget-object v3, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->markClickAction:Lf/t/c/l;

    iget-object v4, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->longClickAction:Lf/t/c/l;

    invoke-interface {v0, v1, v2, v3, v4}, Lmiui/systemui/controlcenter/qs/tileview/QSItemView;->attachListeners(Lf/t/c/l;Lf/t/c/l;Lf/t/c/l;Lf/t/c/l;)V

    :goto_0
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->handler:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$handler$1;

    const v1, 0x131cb

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->handler:Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$handler$1;

    const v1, 0x4647a

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getTileView()Lmiui/systemui/controlcenter/qs/tileview/QSItemView;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    iget-boolean v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->added:Z

    invoke-interface {v0, v2, v1}, Lmiui/systemui/controlcenter/qs/tileview/QSItemView;->updateAdded(ZZ)V

    :goto_1
    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getTileView()Lmiui/systemui/controlcenter/qs/tileview/QSItemView;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    iget-boolean v2, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->removable:Z

    invoke-interface {v0, v2, v1}, Lmiui/systemui/controlcenter/qs/tileview/QSItemView;->updateRemovable(ZZ)V

    :goto_2
    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getTileView()Lmiui/systemui/controlcenter/qs/tileview/QSItemView;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_3

    goto :goto_5

    :cond_3
    iget-object v3, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    if-nez v3, :cond_4

    move-object v3, v2

    goto :goto_3

    :cond_4
    invoke-interface {v3}, Lcom/android/systemui/plugins/qs/QSTile;->getState()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object v3

    :goto_3
    iget-object v4, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    const/4 v5, 0x1

    if-nez v4, :cond_6

    :cond_5
    move v5, v1

    goto :goto_4

    :cond_6
    invoke-interface {v4}, Lcom/android/systemui/plugins/qs/QSTile;->isConnected()Z

    move-result v4

    if-ne v4, v5, :cond_5

    :goto_4
    invoke-interface {v0, v3, v5, v1}, Lmiui/systemui/controlcenter/qs/tileview/QSItemView;->updateState(Lcom/android/systemui/plugins/qs/QSTile$State;ZZ)V

    :goto_5
    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getTileView()Lmiui/systemui/controlcenter/qs/tileview/QSItemView;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_7

    :cond_7
    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->tileInfo:Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;

    if-nez p0, :cond_8

    goto :goto_6

    :cond_8
    invoke-virtual {p0}, Lmiui/systemui/controlcenter/qs/customize/TileQueryHelper$TileInfo;->getState()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object v2

    :goto_6
    invoke-interface {v0, v2, v1}, Lmiui/systemui/controlcenter/qs/tileview/QSItemView;->updateCustomizeState(Lcom/android/systemui/plugins/qs/QSTile$State;Z)V

    :goto_7
    return-void
.end method

.method public onUnbindViewHolder()V
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getTileView()Lmiui/systemui/controlcenter/qs/tileview/QSItemView;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Lmiui/systemui/controlcenter/qs/tileview/QSItemView;->detachListeners()V

    :goto_0
    return-void
.end method

.method public onViewAttachedToWindow()V
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->startListening()V

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->startMarquee()V

    return-void
.end method

.method public final removeCallback()V
    .locals 1

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getCallback()Lmiui/systemui/controlcenter/panel/main/qs/QSRecord$callback$2$1;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/systemui/plugins/qs/QSTile;->removeCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    :goto_0
    return-void
.end method

.method public final setAdded(Z)V
    .locals 2

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->added:Z

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->added:Z

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getTileView()Lmiui/systemui/controlcenter/qs/tileview/QSItemView;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Lmiui/systemui/controlcenter/qs/tileview/QSItemView;->updateAdded(ZZ)V

    :goto_0
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->updateDraggable()V

    return-void
.end method

.method public setListening(Z)V
    .locals 3

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->listening:Z

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->tag:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "set listening to "

    invoke-static {v2, v1}, Lf/t/d/l;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->listening:Z

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v0, p0, p1}, Lcom/android/systemui/plugins/qs/QSTile;->setListening(Ljava/lang/Object;Z)V

    :goto_0
    return-void
.end method

.method public final setRemovable(Z)V
    .locals 1

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->removable:Z

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->removable:Z

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getTileView()Lmiui/systemui/controlcenter/qs/tileview/QSItemView;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    invoke-interface {p0, p1, v0}, Lmiui/systemui/controlcenter/qs/tileview/QSItemView;->updateRemovable(ZZ)V

    :goto_0
    return-void
.end method

.method public final startListening()V
    .locals 3

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Base;->getHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;->getAttached$miui_controlcenter_release()Z

    move-result v0

    if-ne v0, v2, :cond_1

    move v1, v2

    :cond_1
    :goto_0
    if-eqz v1, :cond_2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->mode:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    sget-object v1, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;->MODE_NORMAL:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    if-ne v0, v1, :cond_2

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Base;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/Lifecycle;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object v0

    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->STARTED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0, v2}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->setListening(Z)V

    :cond_2
    return-void
.end method

.method public final startMarquee()V
    .locals 3

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Base;->getHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;->getAttached$miui_controlcenter_release()Z

    move-result v0

    if-ne v0, v2, :cond_1

    move v1, v2

    :cond_1
    :goto_0
    if-eqz v1, :cond_3

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->mode:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    sget-object v1, Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;->MODE_NORMAL:Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;

    if-ne v0, v1, :cond_3

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Base;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/Lifecycle;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object v0

    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->RESUMED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->getTileView()Lmiui/systemui/controlcenter/qs/tileview/QSItemView;

    move-result-object p0

    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {p0}, Lmiui/systemui/controlcenter/qs/tileview/QSItemView;->startMarquee()V

    :cond_3
    :goto_1
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->spec:Ljava/lang/String;

    return-object p0
.end method

.method public updateMode(Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;Z)V
    .locals 0

    const-string p2, "mode"

    invoke-static {p1, p2}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->setMode(Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->updateDraggable()V

    return-void
.end method

.method public static MVCCStyle()Z
    .locals 2

    const-string v0, "miui_violet_cc_style"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method
