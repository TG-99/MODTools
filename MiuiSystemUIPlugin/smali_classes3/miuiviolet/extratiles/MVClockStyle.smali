.class public Lmiuiviolet/extratiles/MVClockStyle;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/android/systemui/plugins/miui/qs/MiuiQSTile;


# annotations
.annotation runtime Lcom/android/systemui/plugins/annotations/Requires;
    target = Lcom/android/systemui/plugins/miui/qs/MiuiQSTilePlugin;
    version = 0x1
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String;

.field public static final TILE_SPEC:Ljava/lang/String; = "mvclockstyle"


# instance fields
.field public mPluginContext:Landroid/content/Context;

.field public mState:Lcom/android/systemui/plugins/qs/QSTile$State;

.field public mSysuiContext:Landroid/content/Context;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-class v0, Lmiuiviolet/extratiles/MVClockStyle;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lmiuiviolet/extratiles/MVClockStyle;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmiuiviolet/extratiles/MVClockStyle;->mSysuiContext:Landroid/content/Context;

    iput-object p2, p0, Lmiuiviolet/extratiles/MVClockStyle;->mPluginContext:Landroid/content/Context;

    new-instance p1, Lcom/android/systemui/plugins/qs/QSTile$State;

    invoke-direct {p1}, Lcom/android/systemui/plugins/qs/QSTile$State;-><init>()V

    iput-object p1, p0, Lmiuiviolet/extratiles/MVClockStyle;->mState:Lcom/android/systemui/plugins/qs/QSTile$State;

    iget-object p0, p0, Lmiuiviolet/extratiles/MVClockStyle;->mState:Lcom/android/systemui/plugins/qs/QSTile$State;

    const/4 p1, 0x1

    iput p1, p0, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    return-void
.end method

.method private collapseStatusBar(Landroid/content/Context;)V
    .locals 3

    :try_start_0
    const-string p0, "statusbar"

    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "collapsePanels"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p1, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method static synthetic refreshControlCenter()V
    .locals 4

    const-string v0, "use_control_panel"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;I)I

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Landroid/preference/SettingsHelper;->putIntinSettings(Ljava/lang/String;I)V

    const/4 v3, 0x0

    const v2, 0x200

    int-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Landroid/preference/SettingsHelper;->putIntinSettings(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public addCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V
    .locals 0

    return-void
.end method

.method public composeChangeAnnouncement()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getLongClickIntent()Landroid/content/Intent;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getMetricsCategory()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getState()Lcom/android/systemui/plugins/qs/QSTile$State;
    .locals 0

    iget-object p0, p0, Lmiuiviolet/extratiles/MVClockStyle;->mState:Lcom/android/systemui/plugins/qs/QSTile$State;

    return-object p0
.end method

.method public getTileSpec()Ljava/lang/String;
    .locals 0

    const-string p0, "mvclockstyle"

    return-object p0
.end method

.method public handleClick()V
    .locals 2

    iget-object v0, p0, Lmiuiviolet/extratiles/MVClockStyle;->mPluginContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lmiuiviolet/extratiles/MVClockStyle;->collapseStatusBar(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lmiuiviolet/extratiles/MVClockStyle;->refreshState(Ljava/lang/Object;)V

    const-string v0, "miui_violet_clock_style"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;I)I

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Landroid/preference/SettingsHelper;->putIntinSettings(Ljava/lang/String;I)V

    :try_start_0
    invoke-static {}, Lmiuiviolet/extratiles/MVClockStyle;->refreshControlCenter()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public isAvailable()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public newTileState()Lcom/android/systemui/plugins/qs/QSTile$State;
    .locals 0

    iget-object p0, p0, Lmiuiviolet/extratiles/MVClockStyle;->mState:Lcom/android/systemui/plugins/qs/QSTile$State;

    return-object p0
.end method

.method public refreshState(Ljava/lang/Object;)V
    .locals 4

    iget-object p1, p0, Lmiuiviolet/extratiles/MVClockStyle;->mState:Lcom/android/systemui/plugins/qs/QSTile$State;

    const-string v0, "miui_violet_clock_style"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    iput v0, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    iget-object v0, p0, Lmiuiviolet/extratiles/MVClockStyle;->mPluginContext:Landroid/content/Context;

    const-string v1, "clock_mv"

    invoke-static {v1}, Landroid/preference/SettingsHelper;->getStringIdentifier(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->label:Ljava/lang/CharSequence;

    iget-object p1, p0, Lmiuiviolet/extratiles/MVClockStyle;->mState:Lcom/android/systemui/plugins/qs/QSTile$State;

    new-instance v0, Lmiui/systemui/quicksettings/DrawableIcon;

    iget-object v1, p0, Lmiuiviolet/extratiles/MVClockStyle;->mPluginContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "ic_qs_clock_mv"

    invoke-static {v2}, Landroid/preference/SettingsHelper;->getDrawableIdentifier(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-direct {v0, v1}, Lmiui/systemui/quicksettings/DrawableIcon;-><init>(Landroid/graphics/drawable/Drawable;)V

    iput-object v0, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->icon:Lcom/android/systemui/plugins/qs/QSTile$Icon;

    iget-object p1, p0, Lmiuiviolet/extratiles/MVClockStyle;->mState:Lcom/android/systemui/plugins/qs/QSTile$State;

    const-class v0, Landroid/widget/Switch;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->expandedAccessibilityClassName:Ljava/lang/String;

    iget-object p0, p0, Lmiuiviolet/extratiles/MVClockStyle;->mState:Lcom/android/systemui/plugins/qs/QSTile$State;

    iget-object p1, p0, Lcom/android/systemui/plugins/qs/QSTile$State;->label:Ljava/lang/CharSequence;

    iput-object p1, p0, Lcom/android/systemui/plugins/qs/QSTile$State;->contentDescription:Ljava/lang/CharSequence;

    return-void
.end method

.method public removeCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V
    .locals 0

    return-void
.end method

.method public setListening(Z)V
    .locals 0

    return-void
.end method
