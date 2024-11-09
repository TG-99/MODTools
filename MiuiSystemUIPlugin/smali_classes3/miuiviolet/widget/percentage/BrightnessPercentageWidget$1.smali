.class public Lmiuiviolet/widget/percentage/BrightnessPercentageWidget$1;
.super Landroid/content/BroadcastReceiver;
.source "BrightnessPercentageWidget.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmiuiviolet/widget/percentage/BrightnessPercentageWidget;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic this$0:Lmiuiviolet/widget/percentage/BrightnessPercentageWidget;


# direct methods
.method public constructor <init>(Lmiuiviolet/widget/percentage/BrightnessPercentageWidget;)V
    .locals 0

    iput-object p1, p0, Lmiuiviolet/widget/percentage/BrightnessPercentageWidget$1;->this$0:Lmiuiviolet/widget/percentage/BrightnessPercentageWidget;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    iget-object p0, p0, Lmiuiviolet/widget/percentage/BrightnessPercentageWidget$1;->this$0:Lmiuiviolet/widget/percentage/BrightnessPercentageWidget;

    invoke-virtual {p0}, Lmiuiviolet/widget/percentage/BrightnessPercentageWidget;->initBrightnessManager()V

    return-void
.end method