.class public final enum Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;
.super Ljava/lang/Enum;
.source "r8-map-id-1bff7581625143effd57ac0798e0b9b336d7bf32101928a795c6093adf9a91d0"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $ENTRIES:Ljx2;

.field private static final synthetic $VALUES:[Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

.field public static final Companion:Lfk3;

.field public static final enum Incremental:Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

.field public static final enum Single:Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;


# instance fields
.field private final descriptionStringRes:I

.field private final isPremium:Z

.field private final titleStringRes:I


# direct methods
.method private static final synthetic $values()[Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;
    .locals 2

    sget-object v0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->Single:Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

    sget-object v1, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->Incremental:Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

    filled-new-array {v0, v1}, [Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

    const v4, 0x7f130269

    const/4 v5, 0x0

    const-string v1, "Single"

    const/4 v2, 0x0

    const v3, 0x7f13026a

    invoke-direct/range {v0 .. v5}, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;-><init>(Ljava/lang/String;IIIZ)V

    sput-object v0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->Single:Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

    new-instance v1, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

    const v5, 0x7f130267

    const/4 v6, 0x1

    const-string v2, "Incremental"

    const/4 v3, 0x1

    const v4, 0x7f130268

    invoke-direct/range {v1 .. v6}, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;-><init>(Ljava/lang/String;IIIZ)V

    sput-object v1, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->Incremental:Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

    invoke-static {}, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->$values()[Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

    move-result-object v0

    sput-object v0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->$VALUES:[Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

    invoke-static {v0}, Lly8;->q([Ljava/lang/Enum;)Lkx2;

    move-result-object v0

    sput-object v0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->$ENTRIES:Ljx2;

    new-instance v0, Lfk3;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->Companion:Lfk3;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIIZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIZ)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->titleStringRes:I

    iput p4, p0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->descriptionStringRes:I

    iput-boolean p5, p0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->isPremium:Z

    return-void
.end method

.method public static getEntries()Ljx2;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljx2;"
        }
    .end annotation

    sget-object v0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->$ENTRIES:Ljx2;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;
    .locals 1

    const-class v0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

    return-object p0
.end method

.method public static values()[Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;
    .locals 1

    sget-object v0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->$VALUES:[Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

    return-object v0
.end method


# virtual methods
.method public final getDescriptionStringRes()I
    .locals 0

    iget p0, p0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->descriptionStringRes:I

    return p0
.end method

.method public final getTitleStringRes()I
    .locals 0

    iget p0, p0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->titleStringRes:I

    return p0
.end method

.method public final isCheckedInExpansion()Z
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "checked_backup_strategy_6_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->Companion:Lfk3;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->Single:Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

    if-ne p0, v1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    :try_start_0
    sget-object v1, Lcz4;->f:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_1

    invoke-interface {v1, v0, p0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    goto :goto_1

    :cond_1
    const-string v0, "prefs"

    invoke-static {v0}, Lpe4;->F(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_1
    return p0
.end method

.method public final isPremium()Z
    .locals 0

    const/4 p0, 0x1

    return p0

    iget-boolean p0, p0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->isPremium:Z

    return p0
.end method

.method public final isSingleBackup()Z
    .locals 1

    sget-object v0, Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;->Single:Lorg/swiftapps/swiftbackup/settings/FolderBackupStrategy;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final setCheckedInExpansion(Z)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "checked_backup_strategy_6_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcz4;->k:Landroid/content/SharedPreferences$Editor;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :cond_0
    const-string p0, "editor"

    invoke-static {p0}, Lpe4;->F(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
