.class public Lcom/android/VioletWallpaperBlur;
.super Landroid/widget/ImageView;
.source "VioletWallpaperBlur.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/VioletWallpaperBlur$SettingsObserver;
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Lcom/android/VioletWallpaperBlur$SettingsObserver;

    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    invoke-direct {p1, p0, p2}, Lcom/android/VioletWallpaperBlur$SettingsObserver;-><init>(Lcom/android/VioletWallpaperBlur;Landroid/os/Handler;)V

    invoke-virtual {p1}, Lcom/android/VioletWallpaperBlur$SettingsObserver;->DeclanBlurKey()V

    invoke-direct {p0}, Lcom/android/VioletWallpaperBlur;->updateBlur()V

    return-void
.end method

.method static synthetic access$000(Lcom/android/VioletWallpaperBlur;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/VioletWallpaperBlur;->updateBlur()V

    return-void
.end method

.method private updateBlur()V
    .locals 3

    invoke-virtual {p0}, Lcom/android/VioletWallpaperBlur;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "cc_wallpaper_blur_control"

    const/16 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0}, Lcom/android/VioletWallpaperBlur;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object v1

    if-eqz v0, :cond_0

    int-to-float v0, v0

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v0, v0, v2}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/VioletWallpaperBlur;->setRenderEffect(Landroid/graphics/RenderEffect;)V

    :cond_0
    invoke-virtual {v1}, Landroid/app/WallpaperManager;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/VioletWallpaperBlur;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
