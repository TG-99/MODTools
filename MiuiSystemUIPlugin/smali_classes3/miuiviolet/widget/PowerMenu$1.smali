.class Lmiuiviolet/widget/PowerMenu$1;
.super Ljava/lang/Object;
.source "PowerMenu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmiuiviolet/widget/PowerMenu;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmiuiviolet/widget/PowerMenu;


# direct methods
.method constructor <init>(Lmiuiviolet/widget/PowerMenu;)V
    .locals 0

    iput-object p1, p0, Lmiuiviolet/widget/PowerMenu$1;->this$0:Lmiuiviolet/widget/PowerMenu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lmiuiviolet/widget/PowerMenu$1;->this$0:Lmiuiviolet/widget/PowerMenu;

    invoke-static {v0}, Lmiuiviolet/widget/PowerMenu;->access$000(Lmiuiviolet/widget/PowerMenu;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    return-void
.end method
