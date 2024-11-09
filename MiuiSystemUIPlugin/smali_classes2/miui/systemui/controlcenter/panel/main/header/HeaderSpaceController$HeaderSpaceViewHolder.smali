.class public final Lmiui/systemui/controlcenter/panel/main/header/HeaderSpaceController$HeaderSpaceViewHolder;
.super Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmiui/systemui/controlcenter/panel/main/header/HeaderSpaceController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "HeaderSpaceViewHolder"
.end annotation


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;-><init>(Landroid/view/View;)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/HeaderSpaceController$HeaderSpaceViewHolder;->updateHeight()V

    return-void
.end method

.method private final updateHeight()V
    .locals 6

    sget-object v0, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const-string v2, "itemView"

    invoke-static {v1, v2}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {v2}, Lmiui/systemui/util/CommonUtils;->getForceVertical()Z

    move-result v2

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-eqz v2, :cond_0

    sget v2, Lmiui/systemui/controlcenter/R$dimen;->new_header_force_vertical_height:I

    goto :goto_0

    :cond_0
    invoke-static {}, Lmiui/systemui/controlcenter/panel/main/header/HeaderSpaceController$HeaderSpaceViewHolder;->customHeaderHeight()Z

    move-result v2

    if-eqz v2, :cond_default

    goto :goto_setup

    :cond_default
    sget v2, Lmiui/systemui/controlcenter/R$dimen;->new_header_height:I

    :goto_0
    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    move v2, p0

    :goto_setup
    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lmiui/systemui/util/CommonUtils;->setLayoutHeight$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IZILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(I)V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/header/HeaderSpaceController$HeaderSpaceViewHolder;->updateHeight()V

    return-void
.end method

.method public static customHeaderHeight()Z
    .locals 2

    const-string v0, "new_header_height"

    const/16 v1, 0x5a

    invoke-static {v0, v1}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x4031999a    # 2.775f

    mul-float v0, v0, v1

    float-to-int v0, v0

    return v0
.end method
