.class public Lmiuiviolet/widget/RestartUI;
.super Landroid/widget/ImageView;
.source "PowerMenu.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-direct {p0}, Lmiuiviolet/widget/RestartUI;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0}, Lmiuiviolet/widget/RestartUI;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0}, Lmiuiviolet/widget/RestartUI;->init()V

    return-void
.end method

.method static synthetic access$000(Lmiuiviolet/widget/RestartUI;)V
    .locals 0

    invoke-direct {p0}, Lmiuiviolet/widget/RestartUI;->chyoNgeeeeeeeeeeeeeengWkwkwkwkwkwk()V

    return-void
.end method

.method private chyoNgeeeeeeeeeeeeeengWkwkwkwkwkwk()V
    .locals 1

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method private init()V
    .locals 1

    new-instance v0, Lmiuiviolet/widget/RestartUI$1;

    invoke-direct {v0, p0}, Lmiuiviolet/widget/RestartUI$1;-><init>(Lmiuiviolet/widget/RestartUI;)V

    invoke-virtual {p0, v0}, Lmiuiviolet/widget/RestartUI;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
