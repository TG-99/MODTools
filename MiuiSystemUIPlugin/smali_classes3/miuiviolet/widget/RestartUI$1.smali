.class Lmiuiviolet/widget/RestartUI$1;
.super Ljava/lang/Object;
.source "PowerMenu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmiuiviolet/widget/RestartUI;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmiuiviolet/widget/RestartUI;


# direct methods
.method constructor <init>(Lmiuiviolet/widget/RestartUI;)V
    .locals 0

    iput-object p1, p0, Lmiuiviolet/widget/RestartUI$1;->this$0:Lmiuiviolet/widget/RestartUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lmiuiviolet/widget/RestartUI$1;->this$0:Lmiuiviolet/widget/RestartUI;

    invoke-static {v0}, Lmiuiviolet/widget/RestartUI;->access$000(Lmiuiviolet/widget/RestartUI;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    return-void
.end method
