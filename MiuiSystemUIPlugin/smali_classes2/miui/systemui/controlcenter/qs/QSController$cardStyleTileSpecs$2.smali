.class public final Lmiui/systemui/controlcenter/qs/QSController$cardStyleTileSpecs$2;
.super Lf/t/d/m;
.source ""

# interfaces
.implements Lf/t/c/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmiui/systemui/controlcenter/qs/QSController;-><init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;Landroid/os/Looper;Lcom/android/systemui/plugins/miui/qs/MiuiQSHost;Ld/a;Ld/a;Ld/a;Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;Ld/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lf/t/d/m;",
        "Lf/t/c/a<",
        "Ljava/util/List<",
        "+",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# instance fields
.field public final synthetic this$0:Lmiui/systemui/controlcenter/qs/QSController;


# direct methods
.method public constructor <init>(Lmiui/systemui/controlcenter/qs/QSController;)V
    .locals 0

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/QSController$cardStyleTileSpecs$2;->this$0:Lmiui/systemui/controlcenter/qs/QSController;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lf/t/d/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/qs/QSController$cardStyleTileSpecs$2;->invoke()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final invoke()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lmiui/systemui/controlcenter/qs/QSController$cardStyleTileSpecs$2;->this$0:Lmiui/systemui/controlcenter/qs/QSController;

    invoke-static {v0}, Lmiui/systemui/controlcenter/qs/QSController;->access$getResources(Lmiui/systemui/controlcenter/qs/QSController;)Landroid/content/res/Resources;

    move-result-object v0

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/QSController$cardStyleTileSpecs$2;->this$0:Lmiui/systemui/controlcenter/qs/QSController;

    invoke-static {p0}, Lmiui/systemui/controlcenter/qs/QSController;->access$supportMobileTilesStyle(Lmiui/systemui/controlcenter/qs/QSController;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget p0, Lmiui/systemui/controlcenter/R$array;->card_style_tiles_mobile:I

    goto :goto_0

    :cond_0
    sget p0, Lmiui/systemui/controlcenter/R$array;->card_style_tiles_wifi:I

    :goto_0
    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    const-string v0, "resources.getStringArray\u2026tyle_tiles_wifi\n        )"

    invoke-static {p0, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lf/o/e;->d([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
