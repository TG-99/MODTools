.class public Lcom/android/VioletWallpaperBlur$SettingsObserver;
.super Landroid/database/ContentObserver;
.source "VioletWallpaperBlur.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/VioletWallpaperBlur;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "SettingsObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/VioletWallpaperBlur;


# direct methods
.method public constructor <init>(Lcom/android/VioletWallpaperBlur;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lcom/android/VioletWallpaperBlur$SettingsObserver;->this$0:Lcom/android/VioletWallpaperBlur;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public DeclanBlurKey()V
    .locals 3

    iget-object v0, p0, Lcom/android/VioletWallpaperBlur$SettingsObserver;->this$0:Lcom/android/VioletWallpaperBlur;

    invoke-virtual {v0}, Lcom/android/VioletWallpaperBlur;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "cc_wallpaper_blur_control"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method public onChange(Z)V
    .locals 0

    iget-object p1, p0, Lcom/android/VioletWallpaperBlur$SettingsObserver;->this$0:Lcom/android/VioletWallpaperBlur;

    invoke-static {p1}, Lcom/android/VioletWallpaperBlur;->access$000(Lcom/android/VioletWallpaperBlur;)V

    return-void
.end method
