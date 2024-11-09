.class public final Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;
.super Lcom/android/systemui/plugins/qs/QSIconView;
.source ""

# interfaces
.implements Lmiui/systemui/controlcenter/widget/ExpandableView;


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "UseCompatLoadingForDrawables"
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView$Companion;

.field public static final QS_ANIM_LENGTH:J = 0x12cL

.field public static final TAG:Ljava/lang/String; = "QSTileItemIconView"


# instance fields
.field public _$_findViewCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field public animationEnabled:Z

.field public animator:Landroid/animation/ObjectAnimator;

.field public customTileSize:F

.field public disabledBg:Landroid/graphics/drawable/Drawable;

.field public enabledBg:Landroid/graphics/drawable/Drawable;

.field public final icon:Lmiui/systemui/widget/ImageView;

.field public iconColor:I

.field public iconColorOff:I

.field public iconColorRestrict:I

.field public iconColorUnavailable:I

.field public isCustomTile:Z

.field public final pluginContext:Landroid/content/Context;

.field public state:Lcom/android/systemui/plugins/qs/QSTile$State;

.field public tileCornerCircle:F

.field public tileCornerSquare:F

.field public tileSize:F


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView$Companion;-><init>(Lf/t/d/g;)V

    sput-object v0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->Companion:Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 7

    const-string v0, "pluginContext"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;-><init>(Landroid/content/Context;Landroid/content/Context;Landroid/util/AttributeSet;ILf/t/d/g;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/Context;)V
    .locals 7

    const-string v0, "pluginContext"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sysUIContext"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;-><init>(Landroid/content/Context;Landroid/content/Context;Landroid/util/AttributeSet;ILf/t/d/g;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    const-string v0, "pluginContext"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sysUIContext"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p2, p3}, Lcom/android/systemui/plugins/qs/QSIconView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p2, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->_$_findViewCache:Ljava/util/Map;

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->pluginContext:Landroid/content/Context;

    new-instance p1, Lmiui/systemui/widget/ImageView;

    invoke-virtual {p0}, Lcom/android/systemui/plugins/qs/QSIconView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string p2, "context"

    invoke-static {v1, p2}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xe

    const/4 v6, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, Lmiui/systemui/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IIILf/t/d/g;)V

    sget p2, Lmiui/systemui/controlcenter/R$id;->icon:I

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setId(I)V

    sget-object p2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/plugins/qs/QSIconView;->addView(Landroid/view/View;)V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    new-instance p3, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView$icon$1$1;

    invoke-direct {p3, p0}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView$icon$1$1;-><init>(Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;)V

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    new-instance p1, Lcom/android/systemui/plugins/qs/QSTile$State;

    invoke-direct {p1}, Lcom/android/systemui/plugins/qs/QSTile$State;-><init>()V

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    iput-boolean p2, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->animationEnabled:Z

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->updateResources()V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/plugins/qs/QSIconView;->setClipToOutline(Z)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/plugins/qs/QSIconView;->setClipChildren(Z)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/content/Context;Landroid/util/AttributeSet;ILf/t/d/g;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    move-object p2, p1

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;-><init>(Landroid/content/Context;Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public static final synthetic access$getDisabledBg$p(Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;)Landroid/graphics/drawable/Drawable;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->disabledBg:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public static final synthetic access$getEnabledBg$p(Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;)Landroid/graphics/drawable/Drawable;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->enabledBg:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method private final cancelAlphaAnimation()V
    .locals 1

    iget-object v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->animator:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lf/t/d/l;->a(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->animator:Landroid/animation/ObjectAnimator;

    invoke-static {v0}, Lf/t/d/l;->a(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->removeAllListeners()V

    iget-object v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->animator:Landroid/animation/ObjectAnimator;

    invoke-static {v0}, Lf/t/d/l;->a(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->removeAllUpdateListeners()V

    const/4 v0, 0x0

    iput-object v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->animator:Landroid/animation/ObjectAnimator;

    :cond_0
    return-void
.end method

.method private final createIcon()Landroid/view/View;
    .locals 8

    new-instance v7, Lmiui/systemui/widget/ImageView;

    invoke-virtual {p0}, Lcom/android/systemui/plugins/qs/QSIconView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string p0, "context"

    invoke-static {v1, p0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xe

    const/4 v6, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lmiui/systemui/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IIILf/t/d/g;)V

    sget p0, Lmiui/systemui/controlcenter/R$id;->icon:I

    invoke-virtual {v7, p0}, Landroid/widget/ImageView;->setId(I)V

    sget-object p0, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v7, p0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    return-object v7
.end method

.method private final getActiveBackgroundDrawable(Lcom/android/systemui/plugins/qs/QSTile$State;)Landroid/graphics/drawable/Drawable;
    .locals 1

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->pluginContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    iget p1, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->activeBgColor:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const-string/jumbo p1, "sqr_tiles"

    invoke-static {p1}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_warning_sqr

    sget p1, Lmiui/systemui/controlcenter/R$drawable;->qs_background_warning:I

    goto :goto_0

    :cond_warning_sqr
    const-string p1, "qs_background_warning_sqr"

    invoke-static {p1}, Landroid/preference/SettingsHelper;->getDrawableIdentifier(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    const-string/jumbo p1, "sqr_tiles"

    invoke-static {p1}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_enabled_sqr

    sget p1, Lmiui/systemui/controlcenter/R$drawable;->qs_background_enabled:I

    goto :goto_0

    :cond_enabled_sqr
    const-string p1, "qs_background_enabled_sqr"

    invoke-static {p1}, Landroid/preference/SettingsHelper;->getDrawableIdentifier(Ljava/lang/String;)I

    move-result p1

    :goto_0
    invoke-virtual {p0, p1}, Landroid/content/res/Resources$Theme;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method private final getBackgroundDrawable(Lcom/android/systemui/plugins/qs/QSTile$State;)Landroid/graphics/drawable/Drawable;
    .locals 2

    iget v0, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->getDisabledBackgroundDrawable(Lcom/android/systemui/plugins/qs/QSTile$State;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    const-string p1, "{\n                getDis\u2026able(state)\n            }"

    :goto_0
    invoke-static {p0, p1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->getActiveBackgroundDrawable(Lcom/android/systemui/plugins/qs/QSTile$State;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    const-string p1, "{\n                getAct\u2026able(state)\n            }"

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->pluginContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const-string p1, "sqr_tiles"

    invoke-static {p1}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_unavailable_sqr

    sget p1, Lmiui/systemui/controlcenter/R$drawable;->qs_background_unavailable:I

    goto :goto_setup

    :cond_unavailable_sqr
    const-string p1, "qs_background_unavailable_sqr"

    invoke-static {p1}, Landroid/preference/SettingsHelper;->getDrawableIdentifier(Ljava/lang/String;)I

    move-result p1

    :goto_setup
    invoke-virtual {p0, p1}, Landroid/content/res/Resources$Theme;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    const-string p1, "pluginContext.theme.getD\u2026s_background_unavailable)"

    goto :goto_0

    :goto_1
    return-object p0
.end method

.method private final getDisabledBackgroundDrawable(Lcom/android/systemui/plugins/qs/QSTile$State;)Landroid/graphics/drawable/Drawable;
    .locals 1

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->pluginContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    sget-object v0, Lmiui/systemui/controlcenter/qs/tileview/QSItemView;->Companion:Lmiui/systemui/controlcenter/qs/tileview/QSItemView$Companion;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/qs/tileview/QSItemView$Companion;->isRestrictedCompat(Lcom/android/systemui/plugins/qs/QSTile$State;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string/jumbo p1, "sqr_tiles"

    invoke-static {p1}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_restricted_sqr

    sget p1, Lmiui/systemui/controlcenter/R$drawable;->qs_background_restricted:I

    goto :goto_0

    :cond_restricted_sqr
    const-string p1, "qs_background_restricted_sqr"

    invoke-static {p1}, Landroid/preference/SettingsHelper;->getDrawableIdentifier(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    const-string/jumbo p1, "sqr_tiles"

    invoke-static {p1}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_disabled_sqr

    sget p1, Lmiui/systemui/controlcenter/R$drawable;->qs_background_disabled:I

    goto :goto_0

    :cond_disabled_sqr
    const-string p1, "qs_background_disabled_sqr"

    invoke-static {p1}, Landroid/preference/SettingsHelper;->getDrawableIdentifier(Ljava/lang/String;)I

    move-result p1

    :goto_0
    invoke-virtual {p0, p1}, Landroid/content/res/Resources$Theme;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method private final getProperIconSize(Landroid/graphics/drawable/Drawable;)I
    .locals 1

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->isCustomTile:Z

    if-eqz v0, :cond_0

    iget p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->customTileSize:F

    float-to-int p0, p0

    return p0

    :cond_0
    instance-of p1, p1, Landroid/graphics/drawable/AnimatedVectorDrawable;

    if-eqz p1, :cond_1

    iget p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->tileSize:F

    goto :goto_0

    :cond_1
    iget p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->customTileSize:F

    :goto_0
    float-to-int p0, p0

    return p0
.end method

.method private final isAnimationEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->animationEnabled:Z

    return p0
.end method

.method private final setDisabledBg(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->disabledBg:Landroid/graphics/drawable/Drawable;

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/ImageView;->invalidateOutline()V

    return-void
.end method

.method private final setEnabledBg(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->enabledBg:Landroid/graphics/drawable/Drawable;

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/ImageView;->invalidateOutline()V

    return-void
.end method

.method private final shouldAnimate(IIII)Z
    .locals 1

    invoke-direct {p0}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->isAnimationEnabled()Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    if-nez p3, :cond_1

    if-ne p1, p0, :cond_1

    return v0

    :cond_1
    if-ne p3, p1, :cond_2

    if-ne p4, p2, :cond_2

    return v0

    :cond_2
    return p0

    :cond_3
    :goto_0
    return v0
.end method

.method private final startAlphaAnimation(Landroid/graphics/drawable/Drawable;I)V
    .locals 3

    invoke-direct {p0}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->cancelAlphaAnimation()V

    const/4 v0, 0x2

    new-array v0, v0, [I

    rsub-int v1, p2, 0xff

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v1, 0x1

    aput p2, v0, v1

    const-string p2, "alpha"

    invoke-static {p1, p2, v0}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object p1

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->animator:Landroid/animation/ObjectAnimator;

    iget-object p1, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->animator:Landroid/animation/ObjectAnimator;

    invoke-static {p1}, Lf/t/d/l;->a(Ljava/lang/Object;)V

    sget-object p2, Lmiui/systemui/controlcenter/Interpolators;->INSTANCE:Lmiui/systemui/controlcenter/Interpolators;

    invoke-virtual {p2}, Lmiui/systemui/controlcenter/Interpolators;->getCUBIC_EASE_OUT()Landroid/view/animation/Interpolator;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->animator:Landroid/animation/ObjectAnimator;

    invoke-static {p0}, Lf/t/d/l;->a(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method public static synthetic updateIcon$default(Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;Lcom/android/systemui/plugins/qs/QSTile$State;ZZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->updateIcon(Lcom/android/systemui/plugins/qs/QSTile$State;ZZ)V

    return-void
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->_$_findViewCache:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public _$_findCachedViewById(I)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->_$_findViewCache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_1

    invoke-virtual {p0, p1}, Lcom/android/systemui/plugins/qs/QSIconView;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    return-object v1
.end method

.method public getCornerRadius()F
    .locals 2

    const-string v0, "sqr_tiles"

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_square

    iget p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->tileCornerCircle:F

    return p0

    :cond_square
    iget p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->tileCornerSquare:F

    return p0
.end method

.method public final getIcon()Lmiui/systemui/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    return-object p0
.end method

.method public bridge synthetic getIconView()Landroid/view/View;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->getIconView()Lmiui/systemui/widget/ImageView;

    move-result-object p0

    return-object p0
.end method

.method public getIconView()Lmiui/systemui/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    return-object p0
.end method

.method public hasOverlappingRendering()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isExpandable()Z
    .locals 0

    invoke-static {p0}, Lmiui/systemui/controlcenter/widget/ExpandableView$DefaultImpls;->isExpandable(Lmiui/systemui/controlcenter/widget/ExpandableView;)Z

    move-result p0

    return p0
.end method

.method public onLayout(ZIIII)V
    .locals 0

    iget-object p1, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2, p4, p5}, Landroid/widget/ImageView;->layout(IIII)V

    invoke-virtual {p0}, Lcom/android/systemui/plugins/qs/QSIconView;->invalidateOutline()V

    return-void
.end method

.method public onSizeChanged(IIII)V
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    const/4 p3, 0x0

    invoke-virtual {p0, p3, p3, p1, p2}, Landroid/widget/ImageView;->setLeftTopRightBottom(IIII)V

    return-void
.end method

.method public setAnimationEnabled(Z)V
    .locals 0

    return-void
.end method

.method public setCornerRadius(F)V
    .locals 3

    iget-object v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->enabledBg:Landroid/graphics/drawable/Drawable;

    instance-of v1, v0, Landroid/graphics/drawable/GradientDrawable;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    :goto_1
    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->disabledBg:Landroid/graphics/drawable/Drawable;

    instance-of v0, p0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v0, :cond_2

    move-object v2, p0

    check-cast v2, Landroid/graphics/drawable/GradientDrawable;

    :cond_2
    if-nez v2, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v2, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    :goto_2
    return-void
.end method

.method public setIcon(Lcom/android/systemui/plugins/qs/QSTile$State;Z)V
    .locals 0

    return-void
.end method

.method public setIsCustomTile(Z)V
    .locals 0

    iput-boolean p1, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->isCustomTile:Z

    return-void
.end method

.method public final updateIcon(Lcom/android/systemui/plugins/qs/QSTile$State;ZZ)V
    .locals 9

    iput-object p1, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->iconSupplier:Ljava/util/function/Supplier;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/plugins/qs/QSTile$Icon;

    :goto_0
    if-nez v0, :cond_2

    iget-object v0, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->icon:Lcom/android/systemui/plugins/qs/QSTile$Icon;

    if-nez v0, :cond_2

    return-void

    :cond_2
    if-eqz p2, :cond_3

    invoke-virtual {p0}, Lcom/android/systemui/plugins/qs/QSIconView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/systemui/plugins/qs/QSTile$Icon;->getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    goto :goto_1

    :cond_3
    sget-object v2, Lmiui/systemui/controlcenter/qs/tileview/QSItemView;->Companion:Lmiui/systemui/controlcenter/qs/tileview/QSItemView$Companion;

    invoke-virtual {p0}, Lcom/android/systemui/plugins/qs/QSIconView;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "context"

    invoke-static {v3, v4}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v0, v3}, Lmiui/systemui/controlcenter/qs/tileview/QSItemView$Companion;->getInvisibleDrawableCompat(Lcom/android/systemui/plugins/qs/QSTile$Icon;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    :goto_1
    iget-object v3, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    sget v4, Lmiui/systemui/controlcenter/R$id;->qs_icon_state_tag:I

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    iget-object v4, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    sget v5, Lmiui/systemui/controlcenter/R$id;->qs_icon_state_bg_color_tag:I

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->getTag(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    iget-object v5, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    sget v6, Lmiui/systemui/controlcenter/R$id;->qs_icon_state_restrict_tag:I

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->getTag(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    if-nez p3, :cond_6

    iget p3, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    if-nez v3, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ne v6, p3, :cond_6

    iget-object p3, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    sget v6, Lmiui/systemui/controlcenter/R$id;->qs_icon_tag:I

    invoke-virtual {p3, v6}, Landroid/widget/ImageView;->getTag(I)Ljava/lang/Object;

    move-result-object p3

    invoke-static {v0, p3}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_6

    iget p3, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->activeBgColor:I

    if-nez v4, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ne v6, p3, :cond_6

    sget-object p3, Lmiui/systemui/controlcenter/qs/tileview/QSItemView;->Companion:Lmiui/systemui/controlcenter/qs/tileview/QSItemView$Companion;

    invoke-virtual {p3, p1}, Lmiui/systemui/controlcenter/qs/tileview/QSItemView$Companion;->isRestrictedCompat(Lcom/android/systemui/plugins/qs/QSTile$State;)Z

    move-result p3

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-static {v5, p3}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_6

    return-void

    :cond_6
    :goto_2
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    const/4 p3, 0x0

    invoke-virtual {v2, p3}, Landroid/graphics/drawable/Drawable;->setAutoMirrored(Z)V

    iget v5, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    const/4 v6, 0x1

    const/4 v7, 0x2

    if-eqz v5, :cond_a

    if-eq v5, v6, :cond_8

    if-eq v5, v7, :cond_7

    goto :goto_4

    :cond_7
    iget v5, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->iconColor:I

    goto :goto_3

    :cond_8
    sget-object v5, Lmiui/systemui/controlcenter/qs/tileview/QSItemView;->Companion:Lmiui/systemui/controlcenter/qs/tileview/QSItemView$Companion;

    invoke-virtual {v5, p1}, Lmiui/systemui/controlcenter/qs/tileview/QSItemView$Companion;->isRestrictedCompat(Lcom/android/systemui/plugins/qs/QSTile$State;)Z

    move-result v5

    if-eqz v5, :cond_9

    iget v5, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->iconColorRestrict:I

    goto :goto_3

    :cond_9
    iget v5, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->iconColorOff:I

    goto :goto_3

    :cond_a
    iget v5, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->iconColorUnavailable:I

    :goto_3
    invoke-virtual {v2, v5}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    :goto_4
    const-string v5, "drawable"

    invoke-static {v2, v5}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->getProperIconSize(Landroid/graphics/drawable/Drawable;)I

    move-result v5

    if-nez v3, :cond_b

    const/4 v3, -0x1

    goto :goto_5

    :cond_b
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_5
    if-nez v4, :cond_c

    move v4, p3

    goto :goto_6

    :cond_c
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :goto_6
    if-eqz p2, :cond_d

    iget p2, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    iget v8, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->activeBgColor:I

    invoke-direct {p0, p2, v8, v3, v4}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->shouldAnimate(IIII)Z

    move-result p2

    if-eqz p2, :cond_d

    move p2, v6

    goto :goto_7

    :cond_d
    move p2, p3

    :goto_7
    instance-of v3, v2, Landroid/graphics/drawable/AnimatedVectorDrawable;

    if-eqz v3, :cond_e

    move-object v4, v2

    check-cast v4, Landroid/graphics/drawable/AnimatedVectorDrawable;

    goto :goto_8

    :cond_e
    move-object v4, v1

    :goto_8
    if-nez v4, :cond_f

    goto :goto_9

    :cond_f
    invoke-virtual {v4}, Landroid/graphics/drawable/AnimatedVectorDrawable;->isRunning()Z

    move-result v8

    if-nez v8, :cond_10

    invoke-virtual {v4}, Landroid/graphics/drawable/AnimatedVectorDrawable;->start()V

    :cond_10
    :goto_9
    const/16 v4, 0x11

    if-eqz p2, :cond_12

    iget p2, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    if-ne p2, v7, :cond_11

    const/16 p2, 0xff

    goto :goto_a

    :cond_11
    move p2, p3

    :goto_a
    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->getDisabledBackgroundDrawable(Lcom/android/systemui/plugins/qs/QSTile$State;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-direct {p0, v1}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->setDisabledBg(Landroid/graphics/drawable/Drawable;)V

    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->getActiveBackgroundDrawable(Lcom/android/systemui/plugins/qs/QSTile$State;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-direct {p0, v1}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->setEnabledBg(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/graphics/drawable/LayerDrawable;

    const/4 v3, 0x3

    new-array v3, v3, [Landroid/graphics/drawable/Drawable;

    iget-object v8, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->disabledBg:Landroid/graphics/drawable/Drawable;

    aput-object v8, v3, p3

    iget-object p3, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->enabledBg:Landroid/graphics/drawable/Drawable;

    aput-object p3, v3, v6

    aput-object v2, v3, v7

    invoke-direct {v1, v3}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v7, v4}, Landroid/graphics/drawable/LayerDrawable;->setLayerGravity(II)V

    invoke-virtual {v1, v7, v5, v5}, Landroid/graphics/drawable/LayerDrawable;->setLayerSize(III)V

    iget-object p3, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Lcom/android/systemui/plugins/qs/QSIconView;->invalidateOutline()V

    iget-object p3, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->enabledBg:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0, p3, p2}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->startAlphaAnimation(Landroid/graphics/drawable/Drawable;I)V

    goto :goto_c

    :cond_12
    invoke-direct {p0}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->cancelAlphaAnimation()V

    if-eqz v3, :cond_13

    move-object v1, v2

    check-cast v1, Landroid/graphics/drawable/AnimatedVectorDrawable;

    :cond_13
    if-nez v1, :cond_14

    goto :goto_b

    :cond_14
    invoke-virtual {v1}, Landroid/graphics/drawable/AnimatedVectorDrawable;->stop()V

    :goto_b
    invoke-direct {p0, p1}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->getBackgroundDrawable(Lcom/android/systemui/plugins/qs/QSTile$State;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-direct {p0, p2}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->setEnabledBg(Landroid/graphics/drawable/Drawable;)V

    iget-object p2, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->enabledBg:Landroid/graphics/drawable/Drawable;

    invoke-static {p2, v2, v4}, Lmiui/systemui/util/DrawableUtils;->combine(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p2

    const-string p3, "combine(enabledBg, drawable, Gravity.CENTER)"

    invoke-static {p2, p3}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v6, v5, v5}, Landroid/graphics/drawable/LayerDrawable;->setLayerSize(III)V

    iget-object p3, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_c
    iget-object p2, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    sget p3, Lmiui/systemui/controlcenter/R$id;->qs_icon_tag:I

    invoke-virtual {p2, p3, v0}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    iget-object p2, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    sget p3, Lmiui/systemui/controlcenter/R$id;->qs_icon_state_tag:I

    iget v0, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    iget-object p2, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    sget p3, Lmiui/systemui/controlcenter/R$id;->qs_icon_state_bg_color_tag:I

    iget v0, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->activeBgColor:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    iget-object p0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->icon:Lmiui/systemui/widget/ImageView;

    sget p2, Lmiui/systemui/controlcenter/R$id;->qs_icon_state_restrict_tag:I

    sget-object p3, Lmiui/systemui/controlcenter/qs/tileview/QSItemView;->Companion:Lmiui/systemui/controlcenter/qs/tileview/QSItemView$Companion;

    invoke-virtual {p3, p1}, Lmiui/systemui/controlcenter/qs/tileview/QSItemView$Companion;->isRestrictedCompat(Lcom/android/systemui/plugins/qs/QSTile$State;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    return-void
.end method

.method public updateResources()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->pluginContext:Landroid/content/Context;

    sget v1, Lmiui/systemui/controlcenter/R$color;->qs_icon_enabled_color:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    iput v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->iconColor:I

    iget-object v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->pluginContext:Landroid/content/Context;

    sget v1, Lmiui/systemui/controlcenter/R$color;->qs_icon_disabled_color:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    iput v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->iconColorOff:I

    iget-object v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->pluginContext:Landroid/content/Context;

    sget v1, Lmiui/systemui/controlcenter/R$color;->qs_icon_unavailable_color:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    iput v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->iconColorUnavailable:I

    iget-object v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->pluginContext:Landroid/content/Context;

    sget v1, Lmiui/systemui/controlcenter/R$color;->qs_icon_restrict_color:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    iput v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->iconColorRestrict:I

    iget-object v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->pluginContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lmiui/systemui/controlcenter/R$dimen;->qs_tile_item_icon_inner_size:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    iput v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->customTileSize:F

    iget-object v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->pluginContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lmiui/systemui/controlcenter/R$dimen;->control_center_universal_1_row_size:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    iput v1, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->tileCornerCircle:F

    const-string v1, "qs_tile_universal_corner_radius"

    invoke-static {v1}, Landroid/preference/SettingsHelper;->getDimenIdentifier(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    iput v1, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->tileCornerSquare:F

    const-string v1, "qs_tile_item_icon_inner_size_mv"

    invoke-static {v1}, Landroid/preference/SettingsHelper;->getDimenIdentifier(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    iput v0, p0, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->tileSize:F

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->getCornerRadius()F

    move-result v0

    invoke-virtual {p0, v0}, Lmiui/systemui/controlcenter/qs/tileview/QSTileItemIconView;->setCornerRadius(F)V

    return-void
.end method
