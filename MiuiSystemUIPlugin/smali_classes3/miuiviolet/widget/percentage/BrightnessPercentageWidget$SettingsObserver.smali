.class public Lmiuiviolet/widget/percentage/BrightnessPercentageWidget$SettingsObserver;
.super Landroid/database/ContentObserver;
.source "BrightnessPercentageWidget.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmiuiviolet/widget/percentage/BrightnessPercentageWidget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SettingsObserver"
.end annotation


# instance fields
.field public final synthetic this$0:Lmiuiviolet/widget/percentage/BrightnessPercentageWidget;


# direct methods
.method public constructor <init>(Lmiuiviolet/widget/percentage/BrightnessPercentageWidget;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lmiuiviolet/widget/percentage/BrightnessPercentageWidget$SettingsObserver;->this$0:Lmiuiviolet/widget/percentage/BrightnessPercentageWidget;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public observe()V
    .locals 4

    iget-object v0, p0, Lmiuiviolet/widget/percentage/BrightnessPercentageWidget$SettingsObserver;->this$0:Lmiuiviolet/widget/percentage/BrightnessPercentageWidget;

    invoke-static {}, Landroid/preference/SettingsHelper;->createContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "screen_brightness"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-virtual {v0, v1, v2, p0, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    return-void
.end method

.method public onChange(Z)V
    .locals 0

    iget-object p1, p0, Lmiuiviolet/widget/percentage/BrightnessPercentageWidget$SettingsObserver;->this$0:Lmiuiviolet/widget/percentage/BrightnessPercentageWidget;

    invoke-virtual {p1}, Lmiuiviolet/widget/percentage/BrightnessPercentageWidget;->initBrightnessManager()V

    return-void
.end method
